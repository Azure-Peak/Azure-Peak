/obj/item/roguemachine/navigator
	name = "navigator"
	desc = "A machine that attracts the attention of trading balloons."
	icon = 'icons/roguetown/misc/machines.dmi'
	icon_state = "ballooner"
	density = TRUE
	blade_dulling = DULLING_BASH
	var/next_airlift
	max_integrity = 0
	anchored = TRUE
	w_class = WEIGHT_CLASS_GIGANTIC
	/// A fixed tax on all items sold ballon lost to the void. Used for blackmarket
	var/fixed_tax = 0
	var/grants_passive_favor = TRUE
	var/accepts_unmintable = FALSE
	var/motto = "NAVIGATOR - Your goods, airborne."
	var/pay_taxes = TRUE
	var/pay_merchant_share = TRUE
	var/list/profit_id = list("Merchant", "Shophand")
	var/duty_collected_here = 0
	var/duty_evaded_here = 0.
	var/levy_collected_here = 0
	var/is_bm_export = FALSE
	/// Throttle for player-initiated market refresh actions; 5 seconds between refreshes per machine.
	var/last_market_refresh = 0

/obj/item/roguemachine/navigator/examine()
	. = ..()
	var/export_time = NAVIGATOR_EXPORT_TIME
	#ifdef LOCALTEST
	export_time = NAVIGATOR_EXPORT_TIME_TESTING
	#endif
	. += span_notice("This machine attracts trading balloons every [DisplayTimeText(export_time)]. Goods are sucked into the air, and mammon is dropped once tax is taken.")

/obj/item/roguemachine/navigator/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Drop items on the tiles around the navigator. Trading balloons arrive periodically and lift the goods away. They leave mammon in change on this tile.")
	if(fixed_tax > 0)
		. += span_info("This navigator takes a fixed handler's fee of [fixed_tax * 100]% before any export duty.")
	else
		. += span_info("The Crown's export duty is applied to the payout at the prevailing rate.")
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		if(H.job in profit_id)
			. += span_info("Export duty: <b>[pay_taxes ? "PAYING" : "DODGING"]</b>. Merchant's levy: <b>[pay_merchant_share ? "COLLECTING" : "WAIVED"]</b>.")

/obj/item/roguemachine/navigator/smuggler
	name = "battered navigator"
	desc = "A crudely repaired navigator bolted to the hull of a leaky boat. It stinks of brine and contraband."
	motto = "NAVIGA??R - - ████ ██████ █████████ - FREEDOM OF TRANSACTION.."
	fixed_tax = NAVIGATOR_SMUGGLER_FEE
	pay_taxes = FALSE
	pay_merchant_share = FALSE
	grants_passive_favor = FALSE
	accepts_unmintable = TRUE
	is_bm_export = TRUE

/obj/item/roguemachine/navigator/private
	name = "private navigator"
	desc = "A navigator kept under the Merchant's own roof."
	motto = "NAVIGATOR - Proprietor's berth."
	pay_taxes = TRUE
	pay_merchant_share = FALSE

/obj/item/roguemachine/navigator/smuggler/examine(mob/user)
	. = ..()
	. += span_notice("The rates here are disastrous. A facilitator from the bathhouse nearby brings them up to 100%.")
	. += span_notice("Goods that cannot be sold at the legitimate market can be sold here.")
	if(fixed_tax <= 0)
		. += span_notice("A facilitator is present. Current handler's fee: [fixed_tax * 100]%.")
	else
		. += span_warning("No facilitator present. Current handler's fee: [fixed_tax * 100]%.")

/obj/item/roguemachine/navigator/smuggler/process()
	if(!anchored)
		return TRUE
	if(world.time > next_airlift)
		var/bath_nearby = FALSE
		for(var/mob/living/carbon/human/H in range(NAVIGATOR_SMUGGLER_FACILITATOR_RANGE, src))
			var/is_bath_person = (H.job in GLOB.bathhouse_positions) || HAS_TRAIT(H, TRAIT_AGENT_BATHHOUSE)
			if(H.stat != DEAD && is_bath_person)
				bath_nearby = TRUE
				break
		fixed_tax = bath_nearby ? 0.0 : NAVIGATOR_SMUGGLER_FEE
	return ..()

/obj/item/roguemachine/navigator/proc/get_market_saturation(category)
	if(!SSmerchant_trade || !category)
		return 1
	return SSmerchant_trade.get_saturation_factor(category)

/obj/item/roguemachine/navigator/proc/get_market_demand(category)
	if(!SSmerchant_trade || !category)
		return 1
	return SSmerchant_trade.get_demand_multiplier(category)

/obj/item/roguemachine/navigator/proc/credit_pool(category, base_price)
	if(!SSmerchant_trade || !category || base_price <= 0)
		return
	SSmerchant_trade.pool_consumed[category] = (SSmerchant_trade.pool_consumed[category] || 0) + base_price
	SSmerchant_trade.lifetime_pool_credited[category] = (SSmerchant_trade.lifetime_pool_credited[category] || 0) + base_price
	var/demand = SSmerchant_trade.pending_ship_demand[category] || 0
	var/drain = min(demand, base_price)
	if(drain > 0)
		SSmerchant_trade.pending_ship_demand[category] = demand - drain
		SSmerchant_trade.pending_ship_demand_satisfied[category] = (SSmerchant_trade.pending_ship_demand_satisfied[category] || 0) + drain

/obj/item/roguemachine/navigator/smuggler/get_market_saturation(category)
	if(!SSmerchant_trade || !category)
		return 1
	return SSmerchant_trade.get_bm_saturation_factor(category)

/obj/item/roguemachine/navigator/smuggler/get_market_demand(category)
	if(!SSmerchant_trade || !category)
		return 1
	return SSmerchant_trade.get_bm_demand_multiplier(category)

/obj/item/roguemachine/navigator/smuggler/credit_pool(category, base_price)
	if(!SSmerchant_trade || !category || base_price <= 0)
		return
	SSmerchant_trade.bm_pool_consumed[category] = (SSmerchant_trade.bm_pool_consumed[category] || 0) + base_price
	SSmerchant_trade.lifetime_bm_pool_credited[category] = (SSmerchant_trade.lifetime_bm_pool_credited[category] || 0) + base_price

/obj/structure/roguemachine/balloon_pad
	name = ""
	desc = ""
	icon = 'icons/roguetown/misc/machines.dmi'
	icon_state = ""
	density = FALSE
	layer = BELOW_OBJ_LAYER
	anchored = TRUE

/obj/item/roguemachine/navigator/attack_hand(mob/living/user)
	if(!anchored)
		return ..()
	user.changeNext_move(CLICK_CD_INTENTCAP)
	ui_interact(user)

/obj/item/roguemachine/navigator/attack_right(mob/user)
	if(!anchored)
		return ..()
	ui_interact(user)

/obj/item/roguemachine/navigator/ui_state(mob/user)
	return GLOB.human_adjacent_state

/obj/item/roguemachine/navigator/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "Navigator")
		ui.open()

/obj/item/roguemachine/navigator/ui_data(mob/user)
	return build_navigator_data(user)

/obj/item/roguemachine/navigator/ui_static_data(mob/user)
	var/list/data = list()
	data["motto"] = motto
	data["is_smuggler"] = FALSE
	data["market_data"] = build_navigator_market_data()
	return data

/obj/item/roguemachine/navigator/proc/build_navigator_data(mob/user)
	var/list/data = list()
	var/remaining = max(0, next_airlift - world.time)
	data["next_airlift_seconds"] = round(remaining / 10)
	var/is_prop = FALSE
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		is_prop = (H.job in profit_id)
	data["is_proprietor"] = is_prop
	data["is_readable"] = user ? user.can_read(src, TRUE) : TRUE
	data["handler_fee_percent"] = round(fixed_tax * 100)
	data["duty_rate"] = SStreasury ? SStreasury.get_tax_rate(TAX_CATEGORY_EXPORT_DUTY) : 0
	data["pay_taxes"] = pay_taxes
	data["levy_rate"] = SSmerchant_trade ? SSmerchant_trade.navigator_levy_percent : 0
	data["pay_merchant_share"] = pay_merchant_share
	data["duty_collected_here"] = duty_collected_here
	data["duty_evaded_here"] = duty_evaded_here
	data["levy_collected_here"] = levy_collected_here
	data["facilitator_present"] = FALSE
	return data

/obj/item/roguemachine/navigator/proc/build_navigator_market_data()
	var/list/data = list(
		"categories" = list(),
		"pop_snapshot" = 0,
		"category_count" = 0,
	)
	if(!SSmerchant_trade)
		return data
	data["pop_snapshot"] = SSmerchant_trade.pool_pop_snapshot
	var/list/rows = list()
	for(var/cat in SSmerchant_trade.pool_capacity)
		var/cap = SSmerchant_trade.pool_capacity[cat] || 0
		var/consumed = SSmerchant_trade.pool_consumed[cat] || 0
		var/fill_ratio = cap > 0 ? min(1, consumed / cap) : 0
		var/refused = SSmerchant_trade.get_saturation_factor(cat) <= 0
		var/demand_mult = SSmerchant_trade.get_demand_multiplier(cat)
		var/pending = SSmerchant_trade.pending_ship_demand[cat] || 0
		rows += list(list(
			"category" = cat,
			"capacity" = cap,
			"consumed" = consumed,
			"fill_ratio" = fill_ratio,
			"refused" = refused,
			"demand_mult" = demand_mult,
			"pending_ship_demand" = pending,
		))
	data["categories"] = rows
	data["category_count"] = length(rows)
	data["theme_dispatch"] = build_market_theme_dispatch(SSmerchant_trade.pool_theme_jitters)
	data["realm_demand_matrix"] = SSmerchant_trade.build_realm_demand_matrix()
	data["all_buckets"] = all_navigator_buckets()
	return data

/obj/item/roguemachine/navigator/smuggler/ui_static_data(mob/user)
	var/list/data = ..()
	data["is_smuggler"] = TRUE
	return data

/obj/item/roguemachine/navigator/smuggler/build_navigator_data(mob/user)
	var/list/data = ..()
	data["duty_rate"] = 0
	data["pay_taxes"] = FALSE
	data["duty_collected_here"] = 0
	data["duty_evaded_here"] = 0
	data["facilitator_present"] = (fixed_tax <= 0)
	return data

/obj/item/roguemachine/navigator/smuggler/build_navigator_market_data()
	var/list/data = list(
		"categories" = list(),
		"pop_snapshot" = 0,
		"category_count" = 0,
	)
	if(!SSmerchant_trade)
		return data
	data["pop_snapshot"] = SSmerchant_trade.pool_pop_snapshot
	var/list/rows = list()
	for(var/cat in SSmerchant_trade.bm_pool_capacity)
		var/cap = SSmerchant_trade.bm_pool_capacity[cat] || 0
		var/consumed = SSmerchant_trade.bm_pool_consumed[cat] || 0
		var/fill_ratio = cap > 0 ? min(1, consumed / cap) : 0
		var/refused = SSmerchant_trade.get_bm_saturation_factor(cat) <= 0
		rows += list(list(
			"category" = cat,
			"capacity" = cap,
			"consumed" = consumed,
			"fill_ratio" = fill_ratio,
			"refused" = refused,
			"demand_mult" = 1.0,
			"pending_ship_demand" = 0,
		))
	data["categories"] = rows
	data["category_count"] = length(rows)
	data["realm_demand_matrix"] = SSmerchant_trade.build_realm_demand_matrix()
	data["all_buckets"] = all_navigator_buckets()
	return data

/obj/item/roguemachine/navigator/ui_act(action, list/params)
	. = ..()
	if(.)
		return
	var/mob/living/carbon/human/H = usr
	if(!istype(H))
		return TRUE
	if(!H.canUseTopic(src, BE_CLOSE))
		return TRUE
	if(action == "help")
		open_economy_guidebook(H, "Merchant", /datum/book_entry/treasury_merchant/navigator)
		return TRUE
	if(action == "refresh_market")
		if(world.time < last_market_refresh + MARKET_REFRESH_COOLDOWN)
			to_chat(H, span_warning("You just refreshed. Wait a moment."))
			return TRUE
		last_market_refresh = world.time
		update_static_data(H)
		return TRUE
	if(!(H.job in profit_id))
		to_chat(H, span_warning("Only the Merchant or Shophand can change the Navigator's toll."))
		return TRUE
	switch(action)
		if("toggle_duty")
			pay_taxes = !pay_taxes
			to_chat(H, span_notice("The Navigator's toll clasp clicks. Export duty: <b>[pay_taxes ? "PAYING" : "DODGING"]</b>."))
			playsound(loc, 'sound/misc/gold_misc.ogg', 80, FALSE, -1)
			return TRUE
		if("toggle_levy")
			pay_merchant_share = !pay_merchant_share
			to_chat(H, span_notice("The Navigator's toll clasp clicks. Merchant's levy: <b>[pay_merchant_share ? "COLLECTING" : "WAIVED"]</b>."))
			playsound(loc, 'sound/misc/gold_misc.ogg', 80, FALSE, -1)
			return TRUE

/obj/item/roguemachine/navigator/update_icon()
	if(!anchored)
		w_class = WEIGHT_CLASS_BULKY
		set_light(0)
		return
	w_class = WEIGHT_CLASS_GIGANTIC
	set_light(2, 2, 2, l_color = "#1b7bf1")

/obj/item/roguemachine/navigator/Initialize(mapload)
	. = ..()
	if(anchored)
		START_PROCESSING(SSroguemachine, src)
	update_icon()
	for(var/X in GLOB.alldirs)
		var/T = get_step(src, X)
		if(!T)
			continue
		new /obj/structure/roguemachine/balloon_pad(T)
	if(SSmerchant_trade)
		SSmerchant_trade.register_market_watcher(src)

/obj/item/roguemachine/navigator/Destroy()
	STOP_PROCESSING(SSroguemachine, src)
	set_light(0)
	if(SSmerchant_trade)
		SSmerchant_trade.unregister_market_watcher(src)
	return ..()

/obj/item/roguemachine/navigator/process()
	if(!anchored)
		return TRUE
	var/export_time = NAVIGATOR_EXPORT_TIME
	#ifdef LOCALTEST
		export_time = NAVIGATOR_EXPORT_TIME_TESTING
	#endif
	if(world.time > next_airlift)
		next_airlift = world.time + export_time
		var/play_sound = FALSE
		var/refused_announced = FALSE
		var/quality_announced = FALSE
		var/list/penalty_categories = list()
		var/list/boost_categories = list()
		for(var/D in GLOB.alldirs)
			var/budgie = 0
			var/turf/T = get_step(src, D)
			if(!T)
				continue
			var/obj/structure/roguemachine/balloon_pad/E = locate() in T
			if(!E)
				continue
			for(var/obj/I in T)
				if(I.anchored || !isturf(I.loc) || HAS_TRAIT(I, TRAIT_RELIC) || istype(I, /obj/item/roguecoin)|| istype(I, /obj/structure/handcart))
					continue
				if(isitem(I))
					var/obj/item/IT = I
					if(IT.is_important)
						continue
					if(IT.atc_sealed || IT.stockpile_stamp_applies())
						continue
					if(IT.unmintable && !accepts_unmintable)
						continue
					if(IT.GetComponent(/datum/component/unsellable))
						continue
					if(IT.item_quality == ITEM_QUALITY_GIFT)
						continue
					var/obj/item/reagent_containers/drug = IT
					if(istype(drug) && drug.illegal_drug && !is_bm_export)
						if(!refused_announced)
							refused_announced = TRUE
							I.visible_message(span_warning("The balloon refuses [I]. It is illegal."))
						continue
				var/base_price = I.get_real_price()
				var/category = get_derived_category(I.type) || ITEM_CAT_MISCELLANEOUS
				var/bucket = get_navigator_bucket_for_item(I, category)
				if(bucket == NAVIGATOR_BUCKET_MISCELLANEOUS)
					if(GLOB.bulk_trade_item_types && GLOB.bulk_trade_item_types[I.type])
						if(!refused_announced)
							refused_announced = TRUE
							I.visible_message(span_warning("The balloon refuses [I]. Sell bulk goods to the ships at the fulfillment crate."))
						continue
					log_admin("[src] (navigator) exported [I] ([I.type]) categorized as Miscellaneous at [AREACOORD(src)] for [base_price] base price.")
				var/refusal_msg = get_navigator_refusal_message(bucket)
				if(refusal_msg)
					if(!refused_announced)
						refused_announced = TRUE
						I.visible_message(span_warning(refusal_msg))
					continue
				var/saturation_mult = get_market_saturation(bucket)
				var/demand_mult = get_market_demand(bucket)
				var/prize = round(base_price * saturation_mult * demand_mult * (1 - fixed_tax))
				if(prize >= 1)
					play_sound=TRUE
					budgie += prize
					credit_pool(bucket, base_price)
					record_material_flow(MATERIAL_FLOW_OUT, is_bm_export ? MATERIAL_SOURCE_BLACK_MARKET : MATERIAL_SOURCE_FOREIGN_EXPORT, I.type, 1, prize)
					I.visible_message(span_warning("[I] is sucked into the air!"))
					if(bucket)
						if(saturation_mult < 0.6 && !(bucket in penalty_categories))
							penalty_categories += bucket
						if(demand_mult > 1.15 && !(bucket in boost_categories))
							boost_categories += bucket
					if(!quality_announced && isitem(I))
						var/obj/item/QI = I
						if(QI.has_item_quality && QI.item_quality != ITEM_QUALITY_STANDARD)
							var/jab = navigator_quality_jab(QI.item_quality)
							if(jab)
								quality_announced = TRUE
								say(jab)
								visible_message(span_info("[src] says, \"[jab]\""))
					qdel(I)
				else if(base_price > 0)
					if(!refused_announced)
						refused_announced = TRUE
						I.visible_message(span_warning("The balloon refuses [I]. That warehouse is full."))
			for(var/mob/living/simple_animal/animal in T)
				var/datum/component/domestic_animal/domestic = animal.GetComponent(/datum/component/domestic_animal)
				if(!domestic || !domestic.profile.export_price || animal.ckey || animal.stat == DEAD)
					continue
				if(animal.ssaddle || animal.bbarding || animal.ccaparison || animal.has_buckled_mobs())
					continue
				var/blocker = domestic.sale_blocker()
				if(blocker)
					if(!refused_announced)
						refused_announced = TRUE
						animal.visible_message(span_warning("The balloon refuses [animal]. It [blocker]."))
					continue
				if(get_market_saturation(NAVIGATOR_BUCKET_MOUNTS) <= 0)
					if(!refused_announced)
						refused_announced = TRUE
						animal.visible_message(span_warning("The balloon refuses [animal]. That warehouse is full."))
					continue
				var/base_price = domestic.profile.export_price * domestic.count
				var/prize = round(base_price * (1 - fixed_tax))
				if(prize < 1)
					continue
				play_sound = TRUE
				budgie += prize
				credit_pool(NAVIGATOR_BUCKET_MOUNTS, base_price)
				record_material_flow(MATERIAL_FLOW_OUT, is_bm_export ? MATERIAL_SOURCE_BLACK_MARKET : MATERIAL_SOURCE_FOREIGN_EXPORT, animal.type, domestic.count, prize)
				animal.visible_message(span_warning("[animal] is sucked into the air!"))
				qdel(animal)
			budgie = round(budgie)
			record_round_statistic(is_bm_export ? STATS_TRADE_VALUE_EXPORTED_BM : STATS_TRADE_VALUE_EXPORTED, budgie)
			if(budgie > 0)
				play_sound = TRUE
				settle_export(budgie, T, D)
		if(play_sound)
			playsound(src.loc, 'sound/misc/hiss.ogg', 100, FALSE, -1)
		if(length(penalty_categories))
			visible_message(span_warning("The balloon brings word of a glut. Prices on [english_list(penalty_categories)] are down."))
		if(length(boost_categories))
			visible_message(span_notice("The balloon brings word of eager buyers. Prices on [english_list(boost_categories)] are up."))

/obj/item/roguemachine/navigator/proc/settle_export(gross, turf/payout_turf, payout_dir)
	var/duty_rate = SStreasury.get_tax_rate(TAX_CATEGORY_EXPORT_DUTY)
	var/levy_pct = SSmerchant_trade ? SSmerchant_trade.navigator_levy_percent : 0
	var/levy = pay_merchant_share ? round(gross * levy_pct / 100) : 0
	var/duty_on_gross = round(gross * duty_rate)
	var/duty_on_levy = round(levy * duty_rate)
	var/total_duty = duty_on_gross + duty_on_levy
	var/producer_net = gross - levy - (pay_taxes ? duty_on_gross : 0)
	if(producer_net < 0)
		producer_net = 0
	var/merchant_net = levy - (pay_taxes ? duty_on_levy : 0)
	if(merchant_net < 0)
		merchant_net = 0
	if(pay_taxes)
		if(duty_on_gross > 0)
			SStreasury.mint(SStreasury.discretionary_fund, duty_on_gross, "[TAX_CATEGORY_EXPORT_DUTY] ([src.name])", null, LEDGER_CROWN_REV_EXPORT_DUTY)
			SStreasury.apply_concordat_tithe(gross, TAX_CATEGORY_EXPORT_DUTY, "[src.name]")
		if(duty_on_levy > 0)
			SStreasury.mint(SStreasury.discretionary_fund, duty_on_levy, "[TAX_CATEGORY_EXPORT_DUTY] (levy income, [src.name])", null, LEDGER_CROWN_REV_EXPORT_DUTY)
			SStreasury.apply_concordat_tithe(levy, TAX_CATEGORY_EXPORT_DUTY, "levy income ([src.name])")
		if(total_duty > 0)
			record_round_statistic(STATS_TAXES_COLLECTED, total_duty)
			record_round_statistic(STATS_REVENUE_EXPORT_DUTY, total_duty)
			duty_collected_here += total_duty
			if(SSmerchant_trade)
				SSmerchant_trade.merchant_levy_taxed += duty_on_levy
	else
		if(total_duty > 0)
			record_round_statistic(STATS_TAXES_EVADED, total_duty)
			duty_evaded_here += total_duty
	if(merchant_net > 0)
		SStreasury.mint(SStreasury.merchant_fund, merchant_net, "Merchant's levy ([src.name])", null, LEDGER_MERCHANT_LEVY_IN)
		levy_collected_here += merchant_net
		if(SSmerchant_trade)
			SSmerchant_trade.merchant_levy_collected += merchant_net
			SSmerchant_trade.log_fund_movement("Navigator levy ([src.name])", merchant_net)
	if(gross > 0 && SSmerchant_trade && grants_passive_favor)
		var/passive = round(gross * FAVOR_PASSIVE_TRADE_FRACTION)
		SSmerchant_trade.adjust_merchant_favor(passive)
		SSmerchant_trade.favor_from_navigator += passive
	var/turf/producer_turf = payout_turf || get_turf(src)
	if(producer_net > 0)
		budget2change(producer_net, custom_turf = producer_turf)
	var/list/parts = list("[gross] gross")
	if(levy > 0)
		parts += "[levy] merchant"
	if(pay_taxes && total_duty > 0)
		parts += "[total_duty] taxed"
	if(fixed_tax > 0)
		parts += "[round(fixed_tax * 100)]% handler skim"
	parts += "[producer_net] net"
	var/tile_label = payout_dir ? "[dir2text(payout_dir)] - " : ""
	visible_message(span_info("[src] chimes: \"[tile_label][parts.Join(", ")].\""))
