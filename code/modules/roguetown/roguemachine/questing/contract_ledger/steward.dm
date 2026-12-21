/proc/get_commission_bonus_pay_mult(level)
	switch(level)
		if(COMMISSION_BONUS_PAY_LIGHT)
			return COMMISSION_BONUS_PAY_LIGHT_MULT
		if(COMMISSION_BONUS_PAY_FULL)
			return COMMISSION_BONUS_PAY_MULT
	return 1.0

/proc/get_commission_bonus_pay_label(level)
	switch(level)
		if(COMMISSION_BONUS_PAY_LIGHT)
			return "light bonus pay"
		if(COMMISSION_BONUS_PAY_FULL)
			return "bonus pay"
	return ""

/obj/structure/roguemachine/contractledger/proc/build_active_writ_regions()
	var/list/out = list()
	for(var/datum/blockade/B as anything in GLOB.active_blockades)
		var/datum/quest/kill/blockade_defense/Q = B.active_quest_ref?.resolve()
		if(!istype(Q) || QDELETED(Q))
			continue
		out += B.get_name()
	for(var/datum/threat_region/TR as anything in SSregionthreat.threat_regions)
		var/datum/quest/kill/blockade_defense/Q = TR.active_hoard_recovery_ref?.resolve()
		if(!istype(Q) || QDELETED(Q) || Q.failed || Q.complete)
			continue
		out += TR.region_name
	return out

/obj/structure/roguemachine/contractledger/proc/draw_commission_funds(list/draws, reason)
	var/list/drawn = list()
	for(var/list/draw as anything in draws)
		if(!SStreasury.burn(draw["fund"], draw["amount"], reason, SStreasury.commitment_account(draw["fund"])))
			refund_commission_draws(drawn, "[reason] - refund (draft refused)")
			return FALSE
		drawn += list(draw)
		if(draw["fund"] == SStreasury.burgher_pledge_fund)
			record_round_statistic(STATS_PLEDGE_CONSUMED, draw["amount"])
	return TRUE

/obj/structure/roguemachine/contractledger/proc/refund_commission_draws(list/draws, reason)
	for(var/list/draw as anything in draws)
		SStreasury.mint(draw["fund"], draw["amount"], reason, null, SStreasury.commitment_account(draw["fund"]))
		if(draw["fund"] == SStreasury.burgher_pledge_fund)
			record_round_statistic(STATS_PLEDGE_CONSUMED, -draw["amount"])

/obj/structure/roguemachine/contractledger/proc/attach_commission_draws(datum/quest/Q, list/draws)
	for(var/list/draw as anything in draws)
		Q.add_funding(draw["fund"], draw["amount"])

/obj/structure/roguemachine/contractledger/proc/apply_commission_terms(datum/quest/Q, list/params, cost, list/draws, funding, is_directive, bonus_pay_level, region_name, in_hands)
	attach_commission_draws(Q, draws)
	var/bonus_mult = get_commission_bonus_pay_mult(bonus_pay_level)
	if(bonus_mult != 1.0)
		Q.reward_bonus_mult *= bonus_mult
		Q.reward_amount = round(Q.reward_amount * bonus_mult)
	if(is_directive)
		Q.reward_amount = 0
		Q.is_directive = TRUE
		directives_issued_today++
	var/levy_exempt = (!is_directive && params["levy_exempt"]) ? TRUE : FALSE
	if(levy_exempt)
		Q.levy_exempt = TRUE
	var/list/log_entry = list(
		"title" = Q.get_title() || Q.quest_type,
		"type" = Q.quest_type,
		"region" = region_name,
		"cost" = cost,
		"in_hands" = in_hands,
		"levy_exempt" = levy_exempt,
		"bonus_pay_level" = bonus_pay_level,
		"funding" = funding,
		"day" = GLOB.dayspassed,
	)
	SStreasury.defense_log += list(log_entry)
	Q.issue_log_entry = log_entry
	playsound(src, 'sound/misc/coindispense.ogg', 60, FALSE, -1)
	return levy_exempt

/obj/structure/roguemachine/contractledger/proc/commission_source_label(is_directive, list/draws)
	if(is_directive)
		return "as a Request"
	var/list/names = list()
	for(var/list/draw as anything in draws)
		var/datum/fund/fund = draw["fund"]
		names += (fund == SStreasury.burgher_pledge_fund) ? "the Pledge" : fund.name
	return "from [english_list(names)]"

/obj/structure/roguemachine/contractledger/proc/build_region_scales_by_type()
	var/list/out = list()
	for(var/qtype in GLOB.quest_prototypes)
		var/datum/quest/proto = GLOB.quest_prototypes[qtype]
		if(!proto.defense_cost && !proto.rumor_cost)
			continue
		var/list/scales = list()
		for(var/datum/threat_region/TR as anything in SSregionthreat.threat_regions)
			scales[TR.region_name] = proto.region_scale(TR)
		out[qtype] = scales
	return out

/obj/structure/roguemachine/contractledger/proc/add_defense_types(list/data)
	var/list/costs = list()
	var/list/regions_by_type = list()
	for(var/qtype in GLOB.quest_prototypes)
		var/datum/quest/proto = GLOB.quest_prototypes[qtype]
		if(!proto.defense_cost)
			continue
		costs[qtype] = proto.defense_cost
		regions_by_type[qtype] = proto.get_defense_regions()
	data["defense_costs"] = costs
	data["defense_regions_by_type"] = regions_by_type

/obj/structure/roguemachine/contractledger/proc/build_blockade_region_labels()
	var/list/out = list()
	for(var/datum/blockade/B as anything in GLOB.active_blockades)
		var/datum/threat_region/TR = B.get_threat_region()
		var/label = "[B.get_name()]: [B.get_region_names()]"
		out[B.get_name()] = TR ? "[label] ([TR.region_name])" : label
	return out

/obj/structure/roguemachine/contractledger/proc/build_writ_base_pay()
	var/list/blockades = list()
	for(var/datum/blockade/B as anything in GLOB.active_blockades)
		var/datum/threat_region/TR = B.get_threat_region()
		blockades[B.get_name()] = BLOCKADE_SCROLL_REWARD + (TR ? TR.blockade_travel_fee : 0)
	var/list/hoards = list()
	for(var/datum/threat_region/TR as anything in SSregionthreat.threat_regions)
		hoards[TR.region_name] = BLOCKADE_SCROLL_REWARD + TR.blockade_travel_fee
	. = list()
	.[QUEST_BLOCKADE_DEFENSE] = blockades
	.[QUEST_HOARD_RECOVERY] = hoards

/obj/structure/roguemachine/contractledger/proc/commission_defense_from_tgui(mob/user, list/params)
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/steward = user
	var/access = commission_access(steward)
	if(!access)
		return
	if(!steward.Adjacent(src))
		return
	if(SSticker.current_state != GAME_STATE_PLAYING)
		to_chat(steward, span_warning("The Ledger is not yet open."))
		return

	var/chosen_type = params["type"]
	var/datum/quest/chosen_proto = GLOB.quest_prototypes[chosen_type]
	if(!chosen_proto?.defense_cost)
		to_chat(steward, span_warning("The Crown doesn't issue that kind of contract."))
		return

	var/is_alderman_acting = access == COMMISSION_ACCESS_ALDERMAN
	var/pledge_only = access != COMMISSION_ACCESS_FULL

	var/funding = params["funding"] || "pledge"
	if(pledge_only && funding != "pledge")
		to_chat(steward, span_warning(is_alderman_acting ? "As Alderman, you can't use the Treasury or issue Requests." : "As a Crown Official who is not the Steward, Grand Duke or Regent, you can't use the Treasury or issue Requests."))
		return
	if(pledge_only)
		params["levy_exempt"] = null

	var/cost = chosen_proto.defense_cost
	var/bonus_pay_level = CLAMP(text2num("[params["bonus_pay_level"]]") || COMMISSION_BONUS_PAY_NONE, COMMISSION_BONUS_PAY_NONE, COMMISSION_BONUS_PAY_FULL)
	if(funding == "directive")
		bonus_pay_level = COMMISSION_BONUS_PAY_NONE
	var/bonus_mult = get_commission_bonus_pay_mult(bonus_pay_level)
	if(bonus_mult != 1.0)
		cost = round(cost * bonus_mult)
	var/datum/fund/source_fund
	var/is_directive = FALSE
	switch(funding)
		if("pledge")
			if(!SStreasury.burgher_pledge_fund)
				to_chat(steward, span_warning("The Burghers have not made their pledge yet. Use the Treasury or a Request."))
				return
			source_fund = SStreasury.burgher_pledge_fund
		if("crown")
			if(!SStreasury.discretionary_fund)
				to_chat(steward, span_warning("The Treasury isn't open yet."))
				return
			source_fund = SStreasury.discretionary_fund
		if("directive")
			refresh_directive_quota()
			if(directives_issued_today >= COMMISSION_REQUESTS_PER_DAY)
				to_chat(steward, span_warning("You have used all [COMMISSION_REQUESTS_PER_DAY] of today's Requests."))
				return
			is_directive = TRUE
			cost = 0
		else
			to_chat(steward, span_warning("Unknown funding source."))
			return

	var/list/draws = list()
	if(source_fund && cost > 0)
		var/topup_share = 0
		if(source_fund == SStreasury.burgher_pledge_fund && source_fund.balance < cost && params["crown_topup"] && !pledge_only)
			if(!SStreasury.discretionary_fund)
				to_chat(steward, span_warning("The Treasury isn't open yet."))
				return
			topup_share = cost - max(0, source_fund.balance)
			if(SStreasury.discretionary_fund.balance < topup_share)
				to_chat(steward, span_warning("The Treasury can't cover the shortfall. Need [topup_share]m, have [format_mammon(SStreasury.discretionary_fund.balance)]m."))
				return
			funding = "pledge_topup"
		else if(source_fund.balance < cost)
			to_chat(steward, span_warning("Insufficient [source_fund.name]. Need [cost]m, have [format_mammon(source_fund.balance)]m."))
			return
		if(cost > topup_share)
			draws += list(list("fund" = source_fund, "amount" = cost - topup_share))
		if(topup_share > 0)
			draws += list(list("fund" = SStreasury.discretionary_fund, "amount" = topup_share))

	if(is_alderman_acting)
		if(!SScity_assembly.can_consume_defense(cost))
			to_chat(steward, span_warning("Your defense warrant can't cover this contract. You have [SScity_assembly.current_warrant.defense_remaining]p left."))
			return

	if(chosen_type == QUEST_BLOCKADE_DEFENSE)
		commission_blockade_defense(steward, params, cost, draws, funding, is_directive, bonus_pay_level, is_alderman_acting)
		return

	if(chosen_type == QUEST_HOARD_RECOVERY)
		commission_hoard_recovery(steward, params, cost, draws, funding, is_directive, bonus_pay_level, is_alderman_acting)
		return

	var/region_name = params["region"]
	var/datum/threat_region/chosen_region
	for(var/datum/threat_region/TR as anything in SSregionthreat.threat_regions)
		if(TR.region_name == region_name && TR.allows_quest_type(chosen_type))
			chosen_region = TR
			break
	if(!chosen_region)
		to_chat(steward, span_warning("That region does not host contracts of this sort."))
		return

	if(!draw_commission_funds(draws, "Defense contract ([chosen_type] in [chosen_region.region_name])"))
		to_chat(steward, span_warning("The payment didn't go through."))
		return
	if(is_alderman_acting && cost > 0)
		SScity_assembly.consume_defense(cost, steward, "[chosen_type] defense contract in [chosen_region.region_name]")
	var/in_hands = params["in_hands"] ? TRUE : FALSE
	if(is_directive)
		in_hands = TRUE
	var/proclaimed = (params["proclaimed"] && !is_directive) ? TRUE : FALSE
	var/datum/quest/dispatched = SSquestpool.issue_player_quest(chosen_type, QUEST_SOURCE_DEFENSE, chosen_region, null, in_hands, steward, proclaimed)
	if(!dispatched)
		refund_commission_draws(draws, "Defense contract refund (landmark failure)")
		// Restore the Alderman's warrant too - it was consumed above but the commission never issued.
		if(is_alderman_acting && cost > 0)
			SScity_assembly.refund_defense(cost, steward, "[chosen_type] defense contract refund (landmark failure)")
		SSquestpool.log_event("defense_refund", "landmark failure [chosen_type] in [chosen_region.region_name] refunded [cost]m")
		to_chat(steward, span_warning("No landmark could take that contract. Your funds are refunded."))
		return
	dispatched.guild_cut_rate = 0
	dispatched.shows_commission_seal = TRUE
	if(is_alderman_acting && cost > 0)
		dispatched.warrant_consumed = cost
	var/levy_exempt = apply_commission_terms(dispatched, params, cost, draws, funding, is_directive, bonus_pay_level, chosen_region.region_name, in_hands)
	var/bonus_label_text = get_commission_bonus_pay_label(bonus_pay_level)
	SSquestpool.log_event("defense_issue", "[steward.real_name] commissioned [dispatched.quest_difficulty] [chosen_type] in [chosen_region.region_name] for [cost]m ([funding])[levy_exempt ? " (levy-exempt)" : ""][bonus_label_text ? " ([bonus_label_text])" : ""][dispatched.proclaimed ? " (proclaimed)" : ""][in_hands ? " (in hand)" : ""]")
	var/source_label = commission_source_label(is_directive, draws)
	var/bonus_label =bonus_label_text ? " - <i>[bonus_label_text]</i>" : ""
	var/proclaimed_label = dispatched.proclaimed ? " - <i>proclaimed</i>" : ""
	if(in_hands)
		to_chat(steward, span_notice("Contract issued [source_label] and placed in your hand: <b>[dispatched.title || dispatched.quest_type]</b> in [chosen_region.region_name][levy_exempt ? " - <i>levy exempt</i>" : ""][bonus_label][proclaimed_label]."))
	else
		to_chat(steward, span_notice("Contract posted [source_label]: <b>[dispatched.title || dispatched.quest_type]</b> in [chosen_region.region_name][levy_exempt ? " - <i>levy exempt</i>" : ""][bonus_label][proclaimed_label]."))

/obj/structure/roguemachine/contractledger/proc/commission_blockade_defense(mob/living/carbon/human/steward, list/params, cost, list/draws, funding, is_directive,bonus_pay_level = COMMISSION_BONUS_PAY_NONE, is_alderman_acting = FALSE)
	var/region_name = params["region"]
	var/datum/blockade/chosen
	for(var/datum/blockade/B as anything in GLOB.active_blockades)
		if(B.get_name() == region_name)
			chosen = B
			break
	if(!chosen)
		to_chat(steward, span_warning("That road is not currently blockaded."))
		return
	if(chosen.has_active_scroll())
		to_chat(steward, span_warning("A scroll is already in circulation for that blockade."))
		return
	if(!draw_commission_funds(draws, "Blockade defense scroll ([region_name])"))
		to_chat(steward, span_warning("The payment didn't go through."))
		return
	var/proclaimed = (params["proclaimed"] && !is_directive) ? TRUE : FALSE
	var/datum/quest/kill/blockade_defense/Q = SSquestpool.issue_blockade_defense_quest(chosen, steward, proclaimed)
	if(!Q)
		refund_commission_draws(draws, "Blockade defense scroll refund (issue failure)")
		SSquestpool.log_event("defense_refund", "landmark failure blockade [region_name] refunded [cost]m")
		to_chat(steward, span_warning("No landmark could take that scroll. Your funds are refunded."))
		return
	if(is_alderman_acting && cost > 0 && SScity_assembly.consume_defense(cost, steward, "blockade defense scroll ([region_name])"))
		Q.warrant_consumed = cost
	var/levy_exempt = apply_commission_terms(Q, params, cost, draws, funding, is_directive, bonus_pay_level, region_name, TRUE)
	var/bonus_label_text = get_commission_bonus_pay_label(bonus_pay_level)
	SSquestpool.log_event("defense_issue", "[steward.real_name] commissioned blockade defense on [region_name] (faction [Q.faction_id]) for [cost]m ([funding])[levy_exempt ? " (levy-exempt)" : ""][bonus_label_text ? " ([bonus_label_text])" : ""][Q.proclaimed ? " (proclaimed)" : ""]")
	scom_announce("A blockade defense scroll has been issued for [chosen.get_region_names()][bonus_label_text ? ". It carries [bonus_label_text]" : ""].")
	var/source_label = commission_source_label(is_directive, draws)
	to_chat(steward, span_notice("Blockade scroll issued [source_label] and placed in your hand: <b>[Q.get_title()]</b>[levy_exempt ? " - <i>levy exempt</i>" : ""][bonus_label_text ? " - <i>[bonus_label_text]</i>" : ""][Q.proclaimed ? " - <i>proclaimed</i>" : ""]."))

/obj/structure/roguemachine/contractledger/proc/commission_hoard_recovery(mob/living/carbon/human/steward, list/params, cost, list/draws, funding, is_directive,bonus_pay_level = COMMISSION_BONUS_PAY_NONE, is_alderman_acting = FALSE)
	var/region_name = params["region"]
	var/datum/threat_region/TR = SSregionthreat.get_region(region_name)
	if(!TR || TR.banditry_hoard < HOARD_RECOVERY_HOARD_MINIMUM)
		to_chat(steward, span_warning("The hoard in that region is under [HOARD_RECOVERY_HOARD_MINIMUM] mammon. You can't issue a recovery scroll for it yet."))
		return
	if(TR.has_active_blockade())
		to_chat(steward, span_warning("[TR.region_name] is under blockade. Issue a blockade defense scroll instead."))
		return
	var/datum/quest/kill/blockade_defense/existing = TR.active_hoard_recovery_ref?.resolve()
	if(existing && !QDELETED(existing) && !existing.failed && !existing.complete)
		to_chat(steward, span_warning("A recovery scroll is already in circulation for that region."))
		return
	if(!draw_commission_funds(draws, "Hoard recovery scroll ([region_name])"))
		to_chat(steward, span_warning("The payment didn't go through."))
		return
	var/proclaimed = (params["proclaimed"] && !is_directive) ? TRUE : FALSE
	var/datum/quest/kill/blockade_defense/Q = SSquestpool.issue_hoard_recovery_request(TR, steward, TRUE, proclaimed)
	if(!Q)
		refund_commission_draws(draws, "Hoard recovery scroll refund (issue failure)")
		SSquestpool.log_event("defense_refund", "landmark failure hoard recovery [region_name] refunded [cost]m")
		to_chat(steward, span_warning("No landmark could take that scroll. Your funds are refunded."))
		return
	if(is_alderman_acting && cost > 0 && SScity_assembly.consume_defense(cost, steward, "hoard recovery scroll ([region_name])"))
		Q.warrant_consumed = cost
	var/levy_exempt = apply_commission_terms(Q, params, cost, draws, funding, is_directive, bonus_pay_level, region_name, TRUE)
	var/bonus_label_text = get_commission_bonus_pay_label(bonus_pay_level)
	SSquestpool.log_event("defense_issue", "[steward.real_name] commissioned hoard recovery on [region_name] (faction [Q.faction_id], hoard [TR.banditry_hoard]) for [cost]m ([funding])[levy_exempt ? " (levy-exempt)" : ""][bonus_label_text ? " ([bonus_label_text])" : ""][Q.proclaimed ? " (proclaimed)" : ""]")
	scom_announce("A hoard recovery scroll has been issued for [region_name][bonus_label_text ? ". It carries [bonus_label_text]" : ""].")
	var/source_label = commission_source_label(is_directive, draws)
	to_chat(steward, span_notice("Hoard recovery scroll issued [source_label] and placed in your hand: <b>[Q.get_title()]</b>[levy_exempt ? " - <i>levy exempt</i>" : ""][bonus_label_text ? " - <i>[bonus_label_text]</i>" : ""][Q.proclaimed ? " - <i>proclaimed</i>" : ""]."))
