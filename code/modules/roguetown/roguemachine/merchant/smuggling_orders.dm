/proc/get_smuggled_drug_name(path)
	if(path == /obj/item/reagent_containers/powder/moondust_purest)
		return "purified moondust"
	var/obj/item/drug = path
	return initial(drug.name)

/datum/smuggling_order
	var/list/wanted = list()
	var/expires_at = 0
	var/deposit_paid = 0
	var/seized = FALSE
	var/region
	var/obj/item/smuggling_order/paper
	var/obj/structure/flora/roguetree/stump/smuggler/stump

/datum/smuggling_order/Destroy()
	if(paper)
		paper.order = null
		QDEL_NULL(paper)
	if(stump)
		stump.order = null
		QDEL_NULL(stump)
	return ..()

/datum/smuggling_order/proc/describe()
	var/list/parts = list()
	for(var/path in wanted)
		parts += "[wanted[path]] [get_smuggled_drug_name(path)]"
	return english_list(parts)

/datum/smuggling_order/proc/get_drug_pay(path)
	var/static/list/region_mults = SMUGGLING_REGION_PAY_MULTS
	var/obj/item/reagent_containers/drug = path
	return round(initial(drug.smuggling_value) * (region_mults[region] || 1), 1)

/datum/smuggling_order/proc/get_total_pay()
	. = 0
	for(var/path in wanted)
		. += wanted[path] * get_drug_pay(path)

/datum/smuggling_order/proc/get_deposit()
	return CEILING(get_total_pay() * SMUGGLING_DEPOSIT_RATE, 1)

/datum/smuggling_order/proc/get_minutes_left()
	return max(0, CEILING((expires_at - world.time) / (1 MINUTES), 1))

/datum/smuggling_order/proc/find_drugs(mob/carrier, for_delivery)
	var/list/found = list()
	var/list/counts = list()
	for(var/obj/item/reagent_containers/drug in carrier.GetAllContents())
		if(counts[drug.type] >= wanted[drug.type])
			continue
		if(for_delivery && ((drug.flags_1 & HOARDMASTER_SPAWNED_1) || drug.GetComponent(/datum/component/unsellable)))
			continue
		counts[drug.type]++
		found += drug
	return found

/datum/smuggling_order/proc/get_wanted_count()
	. = 0
	for(var/path in wanted)
		. += wanted[path]

/datum/smuggling_order/proc/roll_region()
	var/list/regions = list()
	for(var/obj/effect/landmark/quest_spawner/landmark as anything in GLOB.quest_landmarks_list)
		if(landmark.region && landmark.region != THREAT_REGION_UNDERDARK)
			regions |= landmark.region
	if(length(regions))
		region = pick(regions)

/datum/smuggling_order/proc/place_stump()
	var/list/landmarks = list()
	for(var/obj/effect/landmark/quest_spawner/landmark as anything in GLOB.quest_landmarks_list)
		if(region && landmark.region == region)
			landmarks += landmark
	if(!length(landmarks))
		return FALSE
	var/obj/effect/landmark/quest_spawner/picked = pick(landmarks)
	stump = new(picked.get_safe_spawn_turf())
	stump.order = src
	return TRUE

/datum/smuggling_order/proc/deliver(mob/living/user)
	if(length(find_drugs(user, TRUE)) < get_wanted_count())
		to_chat(user, span_warning("You need to carry all of the drugs on the order: [describe()]. Drugs bought from a vendor do not count."))
		return
	user.visible_message(span_warning("[user] starts stuffing something into [stump]!"), span_notice("You start stuffing the drugs into [stump]."))
	if(!do_after(user, SMUGGLING_DELIVERY_TIME, target = stump))
		return
	if(QDELETED(src))
		return
	var/list/drugs = find_drugs(user, TRUE)
	if(length(drugs) < get_wanted_count())
		return
	for(var/obj/item/drug as anything in drugs)
		record_material_flow(MATERIAL_FLOW_OUT, MATERIAL_SOURCE_BLACK_MARKET, drug.type, 1, 0)
		qdel(drug)
	var/total_pay = get_total_pay()
	var/share = round(total_pay * SMUGGLING_BATHHOUSE_SHARE)
	SStreasury.mint(SStreasury.bathhouse_fund, share, "Smuggling order", null, LEDGER_BATHHOUSE_MARGIN_IN)
	SSBMtreasury.add_hoard_log("payout", "Smuggling order", share)
	SStreasury.mint(SStreasury.bathhouse_fund, deposit_paid, "Smuggling deposit returned", null, LEDGER_BATHHOUSE_MARGIN_IN)
	SSBMtreasury.add_hoard_log("payout", "Smuggling deposit returned", deposit_paid)
	deposit_paid = 0
	record_round_statistic(STATS_SMUGGLING_ORDERS_DELIVERED)
	record_round_statistic(STATS_SMUGGLING_PAID_TO_CARRIERS, total_pay - share)
	record_round_statistic(STATS_SMUGGLING_PAID_TO_BATHHOUSE, share)
	record_round_statistic(STATS_TRADE_VALUE_EXPORTED_BM, total_pay)
	SSBMtreasury.count_smuggling_delivery(region)
	log_game("[key_name(user)] delivered a smuggling order of [describe()] for [total_pay]m at [AREACOORD(user)].")
	budget2change(total_pay - share, user)
	to_chat(user, span_notice("You deliver the order and find [total_pay - share] mammons in [stump]. [share] mammons go to the Bathhouse."))
	SSBMtreasury.close_smuggling_order(src)

/datum/smuggling_order/proc/seize(mob/living/user, obj/structure/roguemachine/headeater/machine)
	var/list/drugs = find_drugs(user, FALSE)
	if(!length(drugs))
		to_chat(user, span_warning("You need to carry the drugs on the order as well as the order."))
		return
	var/value = 0
	for(var/obj/item/reagent_containers/drug as anything in drugs)
		value += get_drug_pay(drug.type)
		qdel(drug)
	var/gross = round(value * ILLEGAL_DRUG_SEIZURE_RATE)
	var/net = machine.payout(user, gross)
	seized = TRUE
	record_round_statistic(STATS_SMUGGLING_ORDERS_SEIZED)
	record_round_statistic(STATS_SMUGGLING_PAID_FOR_SEIZURES, gross)
	log_game("[key_name(user)] turned in a smuggling order with [length(drugs)] drugs for [net]m.")
	to_chat(user, span_notice("[machine] consumes the order and [length(drugs)] drugs. It credits [net] mammons to your account."))
	SSBMtreasury.close_smuggling_order(src)

/obj/item/smuggling_order
	name = "smuggling order"
	desc = "A hand-written order."
	icon = 'icons/roguetown/items/misc.dmi'
	icon_state = "contractsigned"
	w_class = WEIGHT_CLASS_TINY
	resistance_flags = FLAMMABLE
	max_integrity = 50
	grid_width = 32
	grid_height = 32
	var/datum/smuggling_order/order

/obj/item/smuggling_order/Destroy()
	if(order)
		order.paper = null
		SSBMtreasury.close_smuggling_order(order)
		order = null
	return ..()

/obj/item/smuggling_order/examine(mob/user)
	. = ..()
	if(!order)
		return
	. += span_info("Deliver [order.describe()] to the marked tree stump in [order.region].")
	. += span_info("Pays [order.get_total_pay()] mammons. [SMUGGLING_BATHHOUSE_SHARE * 100]% of it goes to the Bathhouse.")
	. += span_info("The stump is [get_stump_direction(user)].")
	. += span_warning("[order.get_minutes_left()] minutes left.")

/obj/item/smuggling_order/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Carry all of the drugs and use this on the stump to get paid. Anyone can deliver it.")
	. += span_info("Smuggling order will cost [SMUGGLING_DEPOSIT_RATE * 100]% of its pay in deposit, which is lost if the order is turned in or seized or failed.")
	. += span_info("Each day, the first [SMUGGLING_QUIET_ORDERS_PER_DAY] finished smuggling orders will not raise threat. Each one after that will raise the threat in its region by [SMUGGLING_THREAT_BANDS] band, and the Steward, Clerk and Duke will be warned by letter.")
	. += span_info("The garrison and the retinue can use this on the HEADEATER with the drugs on them, for [ILLEGAL_DRUG_SEIZURE_RATE * 100]% of the pay.")

/obj/item/smuggling_order/attack_self(mob/user)
	user.examinate(src)

/obj/item/smuggling_order/proc/get_stump_direction(mob/user)
	var/turf/here = get_turf(user)
	var/turf/there = get_turf(order.stump)
	if(!here || !there)
		return "somewhere"
	var/dx = there.x - here.x
	var/dy = there.y - here.y
	. = "[round(sqrt(dx * dx + dy * dy))] paces to the [get_precise_direction_between(here, there) || "unknown direction"]"
	if(there.z != here.z)
		. += ", [abs(there.z - here.z)] level\s [there.z > here.z ? "above" : "below"] you"

/obj/structure/flora/roguetree/stump/smuggler
	resistance_flags = INDESTRUCTIBLE
	var/datum/smuggling_order/order

/obj/structure/flora/roguetree/stump/smuggler/Destroy()
	if(order)
		order.stump = null
		order = null
	return ..()

/obj/structure/flora/roguetree/stump/smuggler/examine(mob/user)
	. = ..()
	. += span_notice("It is marked.")

/obj/structure/flora/roguetree/stump/smuggler/attackby(obj/item/used, mob/living/user, params)
	var/obj/item/smuggling_order/paper = used
	if(!istype(paper))
		return ..()
	if(!order || paper.order != order)
		to_chat(user, span_warning("This is the wrong stump."))
		return TRUE
	order.deliver(user)
	return TRUE

GLOBAL_LIST_INIT(smuggling_letter_roles, list(
	"Steward",
	"Clerk",
	"Grand Duke",
))

/datum/controller/subsystem/BMtreasury/proc/get_smuggling_deliveries_today()
	return smuggling_delivery_day == ECONOMY_DAY ? smuggling_deliveries : 0

/datum/controller/subsystem/BMtreasury/proc/count_smuggling_delivery(region)
	smuggling_deliveries = get_smuggling_deliveries_today() + 1
	smuggling_delivery_day = ECONOMY_DAY
	if(smuggling_deliveries <= SMUGGLING_QUIET_ORDERS_PER_DAY)
		return
	var/datum/threat_region/threat = SSregionthreat.get_region(region)
	if(!threat)
		return
	threat.increase_latent_ambush(SMUGGLING_THREAT_BANDS * THREAT_POINTS_PER_BAND)
	if(!length(smuggling_letter_regions))
		addtimer(CALLBACK(src, PROC_REF(send_smuggling_letters)), SMUGGLING_LETTER_DELAY)
	smuggling_letter_regions |= region

/datum/controller/subsystem/BMtreasury/proc/send_smuggling_letters()
	var/regions = english_list(smuggling_letter_regions)
	smuggling_letter_regions.Cut()
	for(var/mob/living/carbon/human/recipient in GLOB.human_list)
		if(recipient.stat == DEAD || !(recipient.job in GLOB.smuggling_letter_roles))
			continue
		var/obj/item/paper/letter = new
		letter.info = "Wardens have reported more than the usual drug smuggling activities in [regions], and it is affecting the region's security."
		if(!deliver_mail(letter, recipient.real_name, "the Wardens", "smuggling report"))
			qdel(letter)

/datum/controller/subsystem/BMtreasury/proc/tick_smuggling_orders()
	for(var/datum/smuggling_order/order as anything in smuggling_orders.Copy())
		if(world.time >= order.expires_at)
			close_smuggling_order(order)
	var/added = 0
	while(length(smuggling_orders) < SMUGGLING_ORDER_SLOTS && world.time >= next_smuggling_order)
		add_smuggling_order()
		added++
	if(added)
		send_ooc_note("[added] new smuggling order\s on the BRASSFACE.", job = GLOB.bathhouse_positions)

/datum/controller/subsystem/BMtreasury/proc/add_smuggling_order()
	var/list/max_amounts = SMUGGLING_ORDER_MAX_AMOUNTS
	var/list/choices = list()
	for(var/path in max_amounts)
		choices += path
	var/list/times_wanted = list()
	for(var/datum/smuggling_order/other as anything in smuggling_orders)
		for(var/path in other.wanted)
			times_wanted[path]++
			if(times_wanted[path] >= SMUGGLING_ORDERS_PER_DRUG)
				choices -= path
	var/datum/smuggling_order/order = new
	var/list/fresh_choices = choices - last_smuggled_drugs
	for(var/i in 1 to SMUGGLING_ORDER_GOODS)
		var/path = pick(length(fresh_choices) ? fresh_choices : choices)
		choices -= path
		fresh_choices.Cut()
		var/max_amount = max_amounts[path]
		order.wanted[path] = rand(CEILING(max_amount / 2, 1), max_amount)
	order.roll_region()
	order.expires_at = world.time + SMUGGLING_ORDER_DURATION
	smuggling_orders += order

/datum/controller/subsystem/BMtreasury/proc/close_smuggling_order(datum/smuggling_order/order)
	if(order.deposit_paid)
		record_round_statistic(STATS_SMUGGLING_DEPOSITS_LOST, order.deposit_paid)
		if(!order.seized)
			record_round_statistic(STATS_SMUGGLING_ORDERS_FAILED)
	last_smuggled_drugs = order.wanted.Copy()
	smuggling_orders -= order
	next_smuggling_order = world.time + SMUGGLING_ORDER_COOLDOWN
	qdel(order)

/datum/controller/subsystem/BMtreasury/proc/take_smuggling_order(index, mob/living/user)
	if(index < 1 || index > length(smuggling_orders))
		return
	var/datum/smuggling_order/order = smuggling_orders[index]
	if(order.paper)
		return
	var/deposit = order.get_deposit()
	if(SStreasury.bathhouse_fund.balance < deposit)
		to_chat(user, span_warning("The Bathhouse Fund needs [deposit] mammons for the deposit."))
		return
	if(!order.place_stump())
		to_chat(user, span_warning("There is nowhere to deliver this order."))
		return
	SStreasury.burn(SStreasury.bathhouse_fund, deposit, "Smuggling deposit", LEDGER_BATHHOUSE_MARGIN_IN)
	order.deposit_paid = deposit
	record_round_statistic(STATS_SMUGGLING_ORDERS_TAKEN)
	add_hoard_log("deposit", "Smuggling deposit paid", deposit, user.real_name)
	order.expires_at = world.time + SMUGGLING_ORDER_RUN_DURATION
	order.paper = new(get_turf(user))
	order.paper.order = order
	user.put_in_hands(order.paper)
	log_game("[key_name(user)] took a smuggling order of [order.describe()] to [order.region].")

/datum/controller/subsystem/BMtreasury/proc/build_smuggling_order_rows()
	var/list/rows = list()
	for(var/datum/smuggling_order/order as anything in smuggling_orders)
		var/list/goods = list()
		for(var/path in order.wanted)
			goods += list(list(
				"name" = get_smuggled_drug_name(path),
				"wanted" = order.wanted[path],
				"pay" = order.get_drug_pay(path),
			))
		var/total_pay = order.get_total_pay()
		rows += list(list(
			"goods" = goods,
			"total_pay" = total_pay,
			"deposit" = order.get_deposit(),
			"share" = round(total_pay * SMUGGLING_BATHHOUSE_SHARE),
			"region" = order.region,
			"taken" = order.paper ? TRUE : FALSE,
			"minutes_left" = order.get_minutes_left(),
		))
	return rows
