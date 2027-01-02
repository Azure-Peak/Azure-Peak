/obj/structure/roguemachine/churchvendor
	name = "Holy See Requisitions"
	desc = "A gilded apparatus used to contact the Holy See, offering sanctioned equipment and provisions to the Church, shipped from Grenzelhoft. Its services are reserved for the faithful."
	icon = 'icons/roguetown/misc/machines.dmi'
	icon_state = "goldvendor" //this sprite has been sitting around in machines.dmi and isn't actually used anywhere else
	density = FALSE
	anchored = TRUE
	max_integrity = 0

/obj/structure/roguemachine/churchvendor/proc/get_categories()
	var/static/list/categories
	if(!categories)
		var/list/new_categories = list()
		var/datum/church_devotion_path/undivided = GLOB.church_devotion.paths["undivided"]
		for(var/category_type in subtypesof(/datum/church_requisition_category))
			var/datum/church_requisition_category/category = new category_type
			if(!istext(category.id) || !length(category.id) || !istext(category.name) || !length(category.name) || !istext(category.locked_message) || !length(category.locked_message) || !isnum(category.order) || !istext(category.required_upgrade) || !undivided.upgrades[category.required_upgrade] || new_categories[category.id])
				CRASH("Invalid or duplicate church requisition category: [category_type]")
			new_categories[category.id] = category
		categories = new_categories
	return categories

/obj/structure/roguemachine/churchvendor/proc/get_catalog()
	var/static/list/catalog
	if(!catalog)
		var/list/new_catalog = list()
		var/list/categories = get_categories()
		var/datum/church_devotion_path/undivided = GLOB.church_devotion.paths["undivided"]
		for(var/requisition_type in subtypesof(/datum/church_requisition))
			var/datum/church_requisition/requisition = new requisition_type
			if(!istext(requisition.id) || !length(requisition.id) || !istext(requisition.name) || !length(requisition.name) || !istext(requisition.category) || !categories[requisition.category] || !isnum(requisition.cost) || requisition.cost <= 0 || !isnum(requisition.quantity) || requisition.quantity < 1 || requisition.quantity != round(requisition.quantity) || !ispath(requisition.item_type, /obj/item) || (requisition.required_upgrade && (!istext(requisition.required_upgrade) || !undivided.upgrades[requisition.required_upgrade])) || new_catalog[requisition.id])
				CRASH("Invalid or duplicate church requisition: [requisition_type]")
			new_catalog[requisition.id] = requisition
		catalog = new_catalog
	return catalog

/obj/structure/roguemachine/churchvendor/ui_state(mob/user)
	return GLOB.human_adjacent_state

/obj/structure/roguemachine/churchvendor/attack_hand(mob/living/user)
	. = ..()
	if(.)
		return
	user.changeNext_move(CLICK_CD_FAST)
	ui_interact(user)

/obj/structure/roguemachine/churchvendor/ui_interact(mob/user, datum/tgui/ui)
	if(!is_church_member(user))
		to_chat(user, span_warning("Only members of the Church may use these requisitions."))
		return
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "ChurchVendor", name)
		ui.open()

/obj/structure/roguemachine/churchvendor/ui_data(mob/user)
	var/list/items = list()
	var/list/catalog = get_catalog()
	var/list/categories = get_categories()
	var/list/category_data = list()
	var/datum/church_devotion_path/undivided = GLOB.church_devotion.paths["undivided"]
	for(var/category_id in categories)
		var/datum/church_requisition_category/category = categories[category_id]
		category_data += list(list(
			"id" = category.id,
			"name" = category.name,
			"order" = category.order,
			"locked_message" = category.locked_message,
			"unlocked" = GLOB.church_devotion.has_undivided_upgrade(category.required_upgrade),
		))
	for(var/id in catalog)
		var/datum/church_requisition/entry = catalog[id]
		var/datum/church_requisition_category/category = categories[entry.category]
		var/requirement_id = category.required_upgrade
		if(entry.required_upgrade && GLOB.church_devotion.has_undivided_upgrade(category.required_upgrade))
			requirement_id = entry.required_upgrade
		var/datum/church_devotion_upgrade/required = undivided.upgrades[requirement_id]
		items += list(list(
			"id" = entry.id,
			"name" = entry.name,
			"category" = entry.category,
			"cost" = entry.cost,
			"quantity" = entry.quantity,
			"requirement" = required.name,
			"unlocked" = GLOB.church_devotion.has_undivided_upgrade(category.required_upgrade) && (!entry.required_upgrade || GLOB.church_devotion.has_undivided_upgrade(entry.required_upgrade)),
		))
	return list(
		"divine_favor" = floor(GLOB.church_favor.favor * 10) / 10,
		"unlocked" = GLOB.church_devotion.has_undivided_upgrade("requisitions"),
		"categories" = category_data,
		"items" = items,
		"purchase_history" = GLOB.church_favor.requisition_history,
	)

/obj/structure/roguemachine/churchvendor/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(. || !ui || ui.status != UI_INTERACTIVE || ui_status(ui.user, state) != UI_INTERACTIVE)
		return FALSE
	if(action != "purchase")
		return FALSE
	var/mob/user = ui.user
	if(!is_church_member(user))
		to_chat(user, span_warning("Only members of the Church may use these requisitions."))
		return FALSE
	if(!GLOB.church_devotion.has_undivided_upgrade("requisitions"))
		to_chat(user, span_warning("Divine Requisitions has not been unlocked."))
		return FALSE
	var/id = params["id"]
	var/list/catalog = get_catalog()
	var/datum/church_requisition/entry = istext(id) ? catalog[id] : null
	var/list/categories = get_categories()
	var/datum/church_requisition_category/category = entry ? categories[entry.category] : null
	if(!entry || !category || !GLOB.church_devotion.has_undivided_upgrade(category.required_upgrade) || (entry.required_upgrade && !GLOB.church_devotion.has_undivided_upgrade(entry.required_upgrade)))
		to_chat(user, span_warning("That requisition is unavailable."))
		return FALSE
	var/list/destinations = list()
	for(var/turf/open/floor/destination in get_area_turfs(/area/rogue/indoors/town/church/import))
		destinations += destination
	if(!length(destinations))
		to_chat(user, span_warning("The Church's import area has no delivery floor."))
		return FALSE
	var/cost = entry.cost
	if(!GLOB.church_favor.spend(cost))
		to_chat(user, span_warning("The Church does not have enough divine favor."))
		return FALSE
	var/turf/destination = pick(destinations)
	var/item_type = entry.item_type
	var/list/deliveries = list()
	for(var/i in 1 to entry.quantity)
		var/obj/item/delivery = new item_type(destination)
		if(QDELETED(delivery) || delivery.loc != destination)
			if(!QDELETED(delivery))
				qdel(delivery)
			for(var/obj/item/spawned in deliveries)
				qdel(spawned)
			GLOB.church_favor.add(cost, "GRENZELHOFT - REQUISITION REFUND", count_as_earned = FALSE)
			to_chat(user, span_warning("The requisition could not be delivered. Divine favor has been refunded."))
			return FALSE
		ADD_TRAIT(delivery, TRAIT_CHURCH_IMPORTED, TRAIT_GENERIC)
		deliveries += delivery
	var/delivery_name = entry.quantity > 1 ? "[entry.name] (x[entry.quantity])" : entry.name
	GLOB.church_favor.requisition_history.Insert(1, list(list(
		"id" = length(GLOB.church_favor.requisition_history) + 1,
		"buyer" = user.name,
		"item" = delivery_name,
		"cost" = cost,
		"day" = max(1, GLOB.dayspassed),
		"time" = station_time_timestamp("hh:mm"),
	)))
	to_chat(user, span_notice("[delivery_name] has been delivered to the Church's import area."))
	return TRUE
