/* How it works:
 * The shuttle arrives at CentCom dock and calls sell(), which recursively loops through all the shuttle contents that are unanchored.
 *
 * Each object in the loop is checked for applies_to() of various export datums, except the invalid ones.
*/

/* The rule in figuring out item export cost:
 * Export cost of goods in the shipping crate must be always equal or lower than:
 * packcage cost - crate cost - manifest cost
 * Crate cost is 500cr for a regular plasteel crate and 100cr for a large wooden one. Manifest cost is always 200cr.
 * This is to avoid easy cargo points dupes.
 *
 * Credit dupes that require a lot of manual work shouldn't be removed, unless they yield too much profit for too little work.
 * For example, if some player buys metal and glass sheets and uses them to make and sell reinforced glass:
 *
 * 100 glass + 50 metal -> 100 reinforced glass
 * (1500cr -> 1600cr)
 * then the player gets the profit from selling his own wasted time.
*/

// Simple holder datum to pass export results around
/datum/export_report
	var/list/exported_atoms = list()	//names of atoms sold/deleted by export
	var/list/total_amount = list()		//export instance => total count of sold objects of its type, only exists if any were sold
	var/list/total_value = list()		//export instance => total value of sold objects

/atom/movable
	var/sellprice = 0 //sanitize this somewhere so it cant be decimals
	var/static_price = FALSE
	var/looted = FALSE
	var/worn_out = FALSE
	var/no_loot_taint = FALSE
	var/no_scavenged_prefix = FALSE //anti metagaming check. If TRUE, the item will not show "scavenged" in its examine + name text.
	/// An item spawned via the handle_special_items_retrieval proc, that is not triumph
	var/special_item = FALSE

/atom/movable/proc/randomize_price()
	if(sellprice)
		if(!static_price)
			var/na = max(round(sellprice * 0.13, 1), 1)
			sellprice = max(rand(sellprice-na, sellprice+na), 1)
	return sellprice

/atom/movable/proc/get_real_price()
	if (special_item)
		return 0
	if(isitem(src))
		var/obj/item/as_item = src
		if(as_item.item_quality == ITEM_QUALITY_GIFT)
			return 0
	if(sellprice == initial(sellprice))
		randomize_price()
	if(!static_price && !sellprice && initial(sellprice) == 0)
		var/derived = GLOB.derived_sellprices?[type]
		if(!derived)
			derived = lookup_derived_subtype_price(type)
		if(derived)
			sellprice = max(1, round(derived, 1))
			randomize_price()
	if(worn_out)
		return max(1, round(sellprice * WORN_SELL_MULT))
	if(looted)
		return max(1, round(sellprice * LOOTED_SELL_MULT))
	return sellprice

/proc/lookup_derived_subtype_price(typepath)
	if(!GLOB.derived_sellprices)
		return 0
	var/parent_path = typepath
	while(parent_path)
		parent_path = type2parent(parent_path)
		if(!parent_path)
			return 0
		var/parent_price = GLOB.derived_sellprices[parent_path]
		if(parent_price)
			return parent_price

/// Only exact result paths get tagged during the recipe walk, so variants with no recipe of
/// their own (NPC-only crossbows, relic tiers) fall back to their parent's category.
/proc/get_derived_category(typepath)
	if(!GLOB.derived_categories)
		return null
	var/cat = GLOB.derived_categories[typepath]
	if(cat)
		return cat
	var/parent_path = typepath
	while(parent_path)
		parent_path = type2parent(parent_path)
		if(!parent_path)
			return null
		cat = GLOB.derived_categories[parent_path]
		if(cat)
			return cat

// For appraisal purposes only - calculates total value including contents
// Used by SEEPRICES trait for examining containers
/atom/movable/proc/appraise_price()
	var/total_sellprice = 0
	if(length(src.contents))
		for(var/obj/item/I in src.contents)
			if(I)
				total_sellprice += I.appraise_price()
		return total_sellprice + get_real_price()
	else
		return get_real_price()

/atom/movable/proc/pre_sell()
	return

/atom/movable/proc/on_sold()
	return

// external_report works as "transaction" object, pass same one in if you're doing more than one export in single go
/proc/export_item_and_contents(atom/movable/AM, allowed_categories = EXPORT_CARGO, apply_elastic = TRUE, delete_unsold = FALSE, dry_run=FALSE, datum/export_report/external_report)
	if(!GLOB.exports_list.len)
		setupExports()

	var/list/contents = AM.GetAllContents()

	var/datum/export_report/report = external_report
	if(!report) //If we don't have any longer transaction going on
		report = new

	var/newbudget = 0
	// We go backwards, so it'll be innermost objects sold first
	for(var/i in reverseRange(contents))
		var/atom/movable/thing = i
		var/sold = FALSE
		if(QDELETED(thing))
			continue
//		for(var/datum/export/E in GLOB.exports_list)
//			if(!E)
//				continue
//			if(E.applies_to(thing, allowed_categories, apply_elastic))
//				sold = E.sell_object(thing, report, dry_run, allowed_categories , apply_elastic)
//				report.exported_atoms += " [thing.name]"
//				break
		var/real_price = thing.get_real_price()
		if(real_price > 0)
			newbudget += real_price
			report.total_value[thing] += real_price
			report.total_amount[thing] += 1
			report.exported_atoms += " [thing.name]"
			sold = TRUE
			break
		if(!dry_run && (sold || delete_unsold))
			if(ismob(thing))
				thing.investigate_log("deleted through cargo export",INVESTIGATE_CARGO)
			qdel(thing)

	return newbudget

/datum/export
	var/unit_name = ""				// Unit name. Only used in "Received [total_amount] [name]s [message]." message
	var/message = ""
	var/cost = 100					// Cost of item, in cargo credits. Must not alow for infinite price dupes, see above.
	var/k_elasticity = 1/30			//coefficient used in marginal price calculation that roughly corresponds to the inverse of price elasticity, or "quantity elasticity"
	var/list/export_types = list()	// Type of the exported object. If none, the export datum is considered base type.
	var/include_subtypes = TRUE		// Set to FALSE to make the datum apply only to a strict type.
	var/list/exclude_types = list()	// Types excluded from export

	//cost includes elasticity, this does not.
	var/init_cost

	//All these need to be present in export call parameter for this to apply.
	var/export_category = EXPORT_CARGO

/datum/export/New()
	..()
	SSprocessing.processing += src
	init_cost = cost
	export_types = typecacheof(export_types)
	exclude_types = typecacheof(exclude_types)

/datum/export/Destroy()
	SSprocessing.processing -= src
	return ..()

/datum/export/process()
	..()
	cost *= NUM_E**(k_elasticity * (1/30))
	if(cost > init_cost)
		cost = init_cost

// Checks the cost. 0 cost items are skipped in export.
/datum/export/proc/get_cost(obj/O, allowed_categories = NONE, apply_elastic = TRUE)
	var/amount = get_amount(O)
	if(apply_elastic)
		if(k_elasticity!=0)
			return round((cost/k_elasticity) * (1 - NUM_E**(-1 * k_elasticity * amount)))	//anti-derivative of the marginal cost function
		else
			return round(cost * amount)	//alternative form derived from L'Hopital to avoid division by 0
	else
		return round(init_cost * amount)

// Checks the amount of exportable in object. Credits in the bill, sheets in the stack, etc.
// Usually acts as a multiplier for a cost, so item that has 0 amount will be skipped in export.
/datum/export/proc/get_amount(obj/O)
	return 1

// Checks if the item is fit for export datum.
/datum/export/proc/applies_to(obj/O, allowed_categories = NONE, apply_elastic = TRUE)
	if((allowed_categories & export_category) != export_category)
		return FALSE
	if(!include_subtypes && !(O.type in export_types))
		return FALSE
	if(include_subtypes && (!is_type_in_typecache(O, export_types) || is_type_in_typecache(O, exclude_types)))
		return FALSE
	if(!get_cost(O, allowed_categories , apply_elastic))
		return FALSE
	if(O.flags_1 & HOLOGRAM_1)
		return FALSE
	return TRUE

// Called only once, when the object is actually sold by the datum.
// Adds item's cost and amount to the current export cycle.
// get_cost, get_amount and applies_to do not neccesary mean a successful sale.
/datum/export/proc/sell_object(obj/O, datum/export_report/report, dry_run = TRUE, allowed_categories = EXPORT_CARGO , apply_elastic = TRUE)
	var/the_cost = get_cost(O, allowed_categories , apply_elastic)
	var/amount = get_amount(O)

	if(amount <=0 || the_cost <=0)
		return FALSE

	report.total_value[src] += the_cost

	report.total_amount[src] += amount

	if(!dry_run)
		if(apply_elastic)
			cost *= NUM_E**(-1*k_elasticity*amount)		//marginal cost modifier
		SSblackbox.record_feedback("nested tally", "export_sold_cost", 1, list("[O.type]", "[the_cost]"))
	return TRUE

// Total printout for the cargo console.
// Called before the end of current export cycle.
// It must always return something if the datum adds or removes any credts.
/datum/export/proc/total_printout(datum/export_report/ex, notes = TRUE)
	if(!ex.total_amount[src] || !ex.total_value[src])
		return ""

	var/total_value = ex.total_value[src]
	var/total_amount = ex.total_amount[src]

	var/msg = "[total_value] credits: Received [total_amount] "
	if(total_value > 0)
		msg = "+" + msg

	if(unit_name)
		msg += unit_name
		if(total_amount > 1)
			msg += "s"
		if(message)
			msg += " "

	if(message)
		msg += message

	msg += "."
	return msg

GLOBAL_LIST_EMPTY(exports_list)

/proc/setupExports()
	for(var/subtype in subtypesof(/datum/export))
		var/datum/export/E = new subtype
		if(E.export_types && E.export_types.len) // Exports without a type are invalid/base types
			GLOB.exports_list += E
