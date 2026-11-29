/datum/quest/kill/blockade_defense
	quest_type = QUEST_BLOCKADE_DEFENSE
	chronicle_order = QUEST_CHRONICLE_ORDER_BLOCKADE_DEFENSE
	defense_cost = BLOCKADE_SCROLL_PLEDGE_COST
	proclamation_allowed = TRUE
	guild_cut_rate = 0
	charges_deposit = FALSE
	shows_commission_seal = TRUE
	hand_claim_message = "You take up the blockade scroll. Travel to the marked region. The fight begins when you arrive."
	quest_difficulty = QUEST_DIFFICULTY_HARD
	tp_budget = BLOCKADE_POOL_TP
	threat_bands_cleared = QUEST_BANDS_BLOCKADE
	required_fellowship_size = 0
	fellowship_threat_rate = QUEST_FELLOWSHIP_THREAT_PER_EXTRA_BLOCKADE
	fellowship_reward_rate = QUEST_FELLOWSHIP_REWARD_PER_EXTRA

	var/fight_started = FALSE
	var/list/reserve = list()
	var/pool_tp = 0
	var/sent_tp = 0
	var/refill_tp = 0
	var/next_reinforce_at = 0
	var/final_wave_at = 0
	var/final_wave_started = FALSE
	var/datum/weakref/boss_ref
	var/stream_tick_id
	var/deadline_timer_id
	var/deadline_warn_first_id
	var/deadline_warn_second_id
	var/deadline_warn_third_id
	var/datum/weakref/wave_landmark_ref
	var/datum/weakref/blockade_ref
	var/current_archetype = BLOCKADE_ARCHETYPE_WARBAND
	var/opening_archetype = BLOCKADE_ARCHETYPE_WARBAND
	var/wave_boss_name
	var/base_reward = 0

/datum/quest/kill/blockade_defense/Destroy()
	clear_blockade_timers()
	return ..()

/datum/quest/kill/blockade_defense/get_defense_regions()
	. = list()
	for(var/datum/blockade/B as anything in GLOB.active_blockades)
		. += B.get_name()

/datum/quest/kill/blockade_defense/get_scroll_type()
	return /obj/item/quest_writ/blockade

/datum/quest/kill/blockade_defense/preview(obj/effect/landmark/quest_spawner/landmark)
	if(!landmark)
		return FALSE
	bind_landmark(landmark)
	var/datum/blockade/B = blockade_ref?.resolve()
	if(B)
		faction = B.get_faction()
	else if(faction_id)
		faction = get_quest_faction(faction_id)
	if(!faction || !length(faction.mob_types))
		return FALSE
	faction_id = faction.id
	target_mob_type = faction.pick_mob_type()
	if(!target_mob_type)
		return FALSE
	progress_required = estimate_mob_count()
	finalize_preview_title()
	return TRUE

/datum/quest/kill/blockade_defense/get_title()
	if(title)
		return title
	var/datum/blockade/B = blockade_ref?.resolve()
	if(B)
		return "Break the blockade of [B.get_region_names()]"
	if(region)
		return "Blockade Defense: [region]"
	return "Break a trade blockade"

/datum/quest/kill/blockade_defense/get_objective_text()
	var/who = faction ? faction.name_plural : "raiders"
	if(final_wave_started)
		return "Kill [wave_boss_name || "their leader"] to break the blockade."
	if(fight_started)
		return "Hold against the [who]. Their leader will come."
	return "Break the [who] holding the road."

/datum/quest/kill/blockade_defense/on_first_pop()
	return

/datum/quest/kill/blockade_defense/populate_scroll_ui_static_data(list/data)
	data["blockade_failed"] = failed ? TRUE : FALSE
	if(blockade_ref)
		data["blockade_triumph_note"] = BLOCKADE_TRIUMPH_NOTE

/datum/quest/kill/blockade_defense/populate_scroll_ui_data(list/data)
	data["blockade_armed"] = armed ? TRUE : FALSE
	data["reward"] = reward_amount
	if(!deadline_timer_id)
		return
	var/left = timeleft(deadline_timer_id)
	if(left > 0)
		data["blockade_timer_label"] = "Time to break the blockade"
		data["blockade_timer_seconds"] = round(left / 10)

/datum/quest/kill/blockade_defense/calculate_reward(turf/origin_turf, turf/target_turf)
	if(is_directive)
		return 0
	return round(base_reward * reward_bonus_mult * group_reward_mult(fellowship_extras) * (proclaimed ? QUEST_PROCLAMATION_PAY_MULT : 1))

/datum/quest/kill/blockade_defense/can_be_proclaimed()
	return proclamation_allowed && !is_directive

/datum/quest/kill/blockade_defense/lock_fellowship(mob/living/user)
	return

/datum/quest/kill/blockade_defense/count_fellowship_extras(mob/living/user)
	var/datum/fellowship/F = user?.current_fellowship
	var/size = F ? min(length(F.get_members()), QUEST_FELLOWSHIP_SCALE_MAX) : 1
	return max(0, size - BLOCKADE_FELLOWSHIP_REQUIREMENT)

/datum/quest/kill/blockade_defense/materialize(obj/effect/landmark/quest_spawner/landmark)
	if(!landmark)
		return FALSE
	wave_landmark_ref = WEAKREF(landmark)
	return ..()

/datum/quest/kill/blockade_defense/on_arrival(obj/effect/landmark/quest_spawner/landmark)
	announce_to_bearer("<b>You have reached the blockade.</b> Ready yourselves.")
	start_blockade(landmark)

/datum/quest/kill/blockade_defense/proc/lock_defenders(obj/effect/landmark/quest_spawner/landmark)
	if(fellowship_roster)
		return
	fellowship_roster = list()
	var/list/present = list()
	var/mob/living/bearer = quest_receiver_reference?.resolve()
	if(bearer)
		present |= present_fellowship_members(bearer, landmark)
	for(var/mob/living/M as anything in present)
		if(length(fellowship_roster) >= QUEST_FELLOWSHIP_SCALE_MAX)
			break
		fellowship_roster += WEAKREF(M)
	roster_fellowship_ref = WEAKREF(bearer?.current_fellowship)
	fellowship_split_payout = bearer?.current_fellowship?.payout_mode == FELLOWSHIP_PAYOUT_SPLIT
	fellowship_extras = max(0, length(fellowship_roster) - BLOCKADE_FELLOWSHIP_REQUIREMENT)
	fellowship_missing = signed_at_ledger ? max(0, required_fellowship_size - length(fellowship_roster)) : 0
	fellowship_threat_mult = group_threat_mult(fellowship_extras - fellowship_missing)
	fellowship_reward_mult = group_reward_mult(fellowship_extras)
	reward_amount = round(reward_amount * fellowship_reward_mult)
	if(fellowship_missing)
		scale_for_missing_crew(length(fellowship_roster))

/datum/quest/kill/blockade_defense/proc/award_defender_triumphs(region_name)
	for(var/datum/weakref/W as anything in fellowship_roster)
		var/mob/living/M = W.resolve()
		if(QDELETED(M) || !M.mind)
			continue
		M.mind.adjust_triumphs(BLOCKADE_CLEAR_TRIUMPHS, TRUE, "Blockade cleared ([region_name])", "You have made [SSticker.realm_name] safer todae.")

/datum/quest/kill/blockade_defense/proc/award_official_triumphs(region_name)
	for(var/mob/living/carbon/human/H in GLOB.player_list)
		if(H.stat == DEAD || !H.mind || !(H.job in GLOB.contract_proxy_officials))
			continue
		H.mind.adjust_triumphs(BLOCKADE_CLEAR_OFFICIAL_TRIUMPHS, TRUE, "Blockade cleared ([region_name], official)", "A blockade has been cleared.")

/datum/quest/kill/blockade_defense/compose_candidates()
	var/list/base = ..()
	if(current_archetype == BLOCKADE_ARCHETYPE_WARBAND)
		return base
	var/favor_expensive = (current_archetype == BLOCKADE_ARCHETYPE_ELITE)
	var/list/out = list()
	for(var/path in base)
		var/tp = max(initial_threat_point(path), 1)
		var/ratio = favor_expensive ? (tp / BLOCKADE_ARCHETYPE_PIVOT_TP) : (BLOCKADE_ARCHETYPE_PIVOT_TP / tp)
		out[path] = max(1, round(base[path] * (ratio ** BLOCKADE_ARCHETYPE_BIAS_STRENGTH)))
	return out

/datum/quest/kill/blockade_defense/proc/priciest_mob_type()
	var/best_path
	var/best_tp = 0
	for(var/path in faction.mob_types)
		var/tp = initial_threat_point(path)
		if(tp > best_tp)
			best_tp = tp
			best_path = path
	return best_path

/datum/quest/kill/blockade_defense/proc/spawn_wave_boss(obj/effect/landmark/quest_spawner/landmark)
	var/boss_type = faction ? (faction.pick_boss_mob_type() || priciest_mob_type()) : null
	var/mob/living/boss = boss_type ? spawn_hidden_mob(landmark, boss_type) : null
	if(!boss)
		progress_required = max(0, progress_required - 1)
		return
	boss_ref = WEAKREF(boss)
	if(faction.boss_name_file)
		wave_boss_name = faction.generate_boss_name(boss_type)
		addtimer(CALLBACK(src, PROC_REF(rename_quest_boss), WEAKREF(boss), wave_boss_name), QUEST_BOSS_RENAME_DELAY)

/datum/quest/kill/blockade_defense/proc/start_blockade(obj/effect/landmark/quest_spawner/landmark)
	if(failed || complete || fight_started)
		return
	if(!landmark)
		fail_quest("landmark_lost")
		return
	fight_started = TRUE
	wave_landmark_ref = WEAKREF(landmark)
	lock_defenders(landmark)
	compose_pool()
	if(!length(reserve))
		fail_quest("composition_empty")
		return
	progress_current = 0
	progress_required = length(reserve) + 1
	refill_tp = round(pool_tp * BLOCKADE_OPENING_SHARE)
	release_reserve(refill_tp, BLOCKADE_FIELD_MAX_MOBS)
	next_reinforce_at = world.time + BLOCKADE_REINFORCE_INTERVAL
	final_wave_at = world.time + rand(BLOCKADE_FINAL_WAVE_TIME_MIN, BLOCKADE_FINAL_WAVE_TIME_MAX)
	start_blockade_timers()
	play_blockade_sound('sound/items/horn/rghorn.ogg')
	if(proclaimed)
		announce_to_defenders("<b>Your foes have prepared for your arrival!</b> Prepare for a harder fight!")
	current_archetype = opening_archetype
	announce_to_defenders("<b>The blockade</b> [wave_flavor()] More will follow until their leader takes the field. You have [BLOCKADE_TIMER_DS / 600] minutes.")
	quest_scroll?.update_quest_text()

/datum/quest/kill/blockade_defense/proc/compose_pool()
	reserve = list()
	pool_tp = 0
	var/groups = max(1, round(BLOCKADE_POOL_TP / BLOCKADE_GROUP_TP))
	tp_budget = BLOCKADE_GROUP_TP
	for(var/i in 1 to groups)
		current_archetype = pickweight(BLOCKADE_ARCHETYPE_WEIGHTS)
		if(i == 1)
			opening_archetype = current_archetype
		for(var/path in compose_warband())
			reserve += path
			pool_tp += initial_threat_point(path)
	tp_budget = BLOCKADE_POOL_TP

/datum/quest/kill/blockade_defense/proc/release_reserve(tp_wanted, max_count)
	var/obj/effect/landmark/quest_spawner/landmark = wave_landmark_ref?.resolve()
	if(!landmark)
		return 0
	var/room = BLOCKADE_FIELD_MAX_MOBS - count_field_mobs()
	var/released_tp = 0
	var/released = 0
	while(length(reserve) && released_tp < tp_wanted && released < max_count && room > 0)
		var/path = reserve[1]
		reserve.Cut(1, 2)
		var/tp = initial_threat_point(path)
		if(!spawn_hidden_mob(landmark, path))
			pool_tp -= tp
			progress_required = max(0, progress_required - 1)
			continue
		released_tp += tp
		sent_tp += tp
		released++
		room--
	if(released)
		pop_all_spawners()
	return released

/datum/quest/kill/blockade_defense/proc/count_field_mobs()
	. = 0
	for(var/datum/weakref/W in tracked_atoms)
		var/mob/living/M = W.resolve()
		if(istype(M) && M.stat != DEAD)
			.++

/datum/quest/kill/blockade_defense/proc/standing_tp()
	. = 0
	var/mob/living/boss = boss_ref?.resolve()
	for(var/datum/weakref/W in tracked_atoms)
		var/mob/living/M = W.resolve()
		if(!istype(M) || M == boss || M.stat != CONSCIOUS)
			continue
		. += initial_threat_point(M.type)

/datum/quest/kill/blockade_defense/proc/stream_tick()
	if(failed || complete)
		clear_blockade_timers()
		return
	if(final_wave_started)
		if(length(reserve))
			release_reserve(INFINITY, BLOCKADE_FIELD_MAX_MOBS)
		else
			stop_stream_tick()
		return
	var/standing = standing_tp()
	if(!length(reserve) || world.time >= final_wave_at || (sent_tp - standing) >= pool_tp * BLOCKADE_FINAL_WAVE_BROKEN_SHARE)
		start_final_wave()
		return
	if(world.time >= next_reinforce_at)
		next_reinforce_at = world.time + BLOCKADE_REINFORCE_INTERVAL
		if(release_reserve(round(pool_tp * BLOCKADE_REINFORCE_SHARE), BLOCKADE_FIELD_MAX_MOBS))
			announce_to_defenders("More [faction ? faction.name_plural : "raiders"] join the fight.")
		return
	if(standing < refill_tp)
		release_reserve(refill_tp - standing, BLOCKADE_STREAM_BATCH_MAX)

/datum/quest/kill/blockade_defense/proc/start_final_wave()
	if(final_wave_started || failed || complete)
		return
	final_wave_started = TRUE
	var/obj/effect/landmark/quest_spawner/landmark = wave_landmark_ref?.resolve()
	if(landmark)
		spawn_wave_boss(landmark)
	release_reserve(INFINITY, BLOCKADE_FIELD_MAX_MOBS)
	pop_all_spawners()
	play_blockade_sound('sound/items/horn/rghorn.ogg')
	announce_to_defenders("<b>[wave_boss_name || "Their leader"] charges</b> with the last of the [faction ? faction.name_plural : "raiders"].")
	quest_scroll?.update_quest_text()
	if(!boss_ref)
		on_progress_update()

/datum/quest/kill/blockade_defense/on_progress_update()
	if(failed || complete || !final_wave_started)
		return
	if(boss_ref)
		var/mob/living/boss = boss_ref.resolve()
		if(!QDELETED(boss) && boss.stat != DEAD)
			return
	else if(length(reserve) || progress_current < progress_required)
		return
	on_boss_killed()

/datum/quest/kill/blockade_defense/proc/on_boss_killed()
	clear_blockade_timers()
	announce_to_defenders("<b>[wave_boss_name || "Their leader"] has fallen.</b> The [faction ? faction.name_plural : "raiders"] break and flee.")
	despawn_live_hunt_mobs()
	mark_complete()

/datum/quest/kill/blockade_defense/proc/get_defenders()
	var/list/defenders = list()
	var/mob/living/bearer = quest_receiver_reference?.resolve()
	if(!QDELETED(bearer))
		defenders |= bearer
		if(bearer.current_fellowship)
			for(var/mob/living/M as anything in bearer.current_fellowship.get_members())
				if(!QDELETED(M))
					defenders |= M
	return defenders

/datum/quest/kill/blockade_defense/proc/announce_to_defenders(msg)
	for(var/mob/living/M as anything in get_defenders())
		to_chat(M, span_notice(msg))

/datum/quest/kill/blockade_defense/proc/play_blockade_sound(soundin)
	var/obj/effect/landmark/quest_spawner/landmark = wave_landmark_ref?.resolve()
	var/turf/center = landmark ? get_turf(landmark) : null
	if(!center)
		return
	playsound(center, soundin, 100, FALSE, BLOCKADE_HORN_EXTRARANGE)

/datum/quest/kill/blockade_defense/proc/wave_flavor()
	var/who = faction ? faction.name_plural : "raiders"
	switch(current_archetype)
		if(BLOCKADE_ARCHETYPE_SWARM)
			return "breaks over you - a tide of [who]."
		if(BLOCKADE_ARCHETYPE_ELITE)
			return "advances - a hardened [faction ? faction.group_word : "band"] of [who]."
	return "descends on you - a [faction ? faction.group_word : "band"] of [who]."

/datum/quest/kill/blockade_defense/proc/start_blockade_timers()
	clear_blockade_timers()
	stream_tick_id = addtimer(CALLBACK(src, PROC_REF(stream_tick)), BLOCKADE_STREAM_TICK, TIMER_STOPPABLE | TIMER_LOOP)
	deadline_timer_id = addtimer(CALLBACK(src, PROC_REF(on_blockade_timeout)), BLOCKADE_TIMER_DS, TIMER_STOPPABLE)
	if(BLOCKADE_TIMER_DS > BLOCKADE_WARN_FIRST)
		deadline_warn_first_id = addtimer(CALLBACK(src, PROC_REF(warn_time_left), DisplayTimeText(BLOCKADE_WARN_FIRST)), BLOCKADE_TIMER_DS - BLOCKADE_WARN_FIRST, TIMER_STOPPABLE)
	if(BLOCKADE_TIMER_DS > BLOCKADE_WARN_SECOND)
		deadline_warn_second_id = addtimer(CALLBACK(src, PROC_REF(warn_time_left), DisplayTimeText(BLOCKADE_WARN_SECOND)), BLOCKADE_TIMER_DS - BLOCKADE_WARN_SECOND, TIMER_STOPPABLE)
	if(BLOCKADE_TIMER_DS > BLOCKADE_WARN_THIRD)
		deadline_warn_third_id = addtimer(CALLBACK(src, PROC_REF(warn_time_left), DisplayTimeText(BLOCKADE_WARN_THIRD)), BLOCKADE_TIMER_DS - BLOCKADE_WARN_THIRD, TIMER_STOPPABLE)

/datum/quest/kill/blockade_defense/proc/warn_time_left(label)
	if(failed || complete)
		return
	announce_to_defenders("<b>[label]</b> left to break the blockade.")

/datum/quest/kill/blockade_defense/proc/stop_stream_tick()
	if(stream_tick_id)
		deltimer(stream_tick_id)
		stream_tick_id = null

/datum/quest/kill/blockade_defense/proc/clear_blockade_timers()
	stop_stream_tick()
	if(deadline_timer_id)
		deltimer(deadline_timer_id)
		deadline_timer_id = null
	if(deadline_warn_first_id)
		deltimer(deadline_warn_first_id)
		deadline_warn_first_id = null
	if(deadline_warn_second_id)
		deltimer(deadline_warn_second_id)
		deadline_warn_second_id = null
	if(deadline_warn_third_id)
		deltimer(deadline_warn_third_id)
		deadline_warn_third_id = null

/datum/quest/kill/blockade_defense/proc/on_blockade_timeout()
	deadline_timer_id = null
	if(failed || complete)
		return
	fail_quest("timeout")

/datum/quest/kill/blockade_defense/proc/fail_quest(reason)
	fail_hunt("<b>The blockade holds.</b> The scroll smolders and crumbles in your grip.")

/datum/quest/kill/blockade_defense/fail_hunt(message)
	if(failed || complete)
		return
	clear_blockade_timers()
	record_round_statistic(STATS_BLOCKADE_CONTRACTS_FAILED, 1)
	var/datum/blockade/B = blockade_ref?.resolve()
	if(B)
		B.active_scroll_ref = null
		B.active_quest_ref = null
	return ..()

/datum/quest/kill/blockade_defense/has_started()
	return ..() || fight_started || failed

/datum/quest/kill/blockade_defense/on_issuer_withdrawn(mob/withdrawer)
	var/datum/blockade/B = blockade_ref?.resolve()
	if(B)
		B.active_scroll_ref = null
		B.active_quest_ref = null
	scom_announce("The [B ? "blockade" : "hoard recovery"] scroll for [B ? B.get_region_names() : region] has been withdrawn.")

/datum/quest/kill/blockade_defense/mark_complete()
	..()
	clear_blockade_timers()
	var/datum/blockade/B = blockade_ref?.resolve()
	if(B)
		var/blockade_name = B.get_name()
		B.active_scroll_ref = null
		B.active_quest_ref = null
		SSeconomy.clear_blockade(B, "cleared")
		award_defender_triumphs(blockade_name)
		award_official_triumphs(blockade_name)
	var/mob/lead = quest_receiver_reference?.resolve()
	var/payout = reward_amount
	record_completion_stats(payout)
	var/tax_amt = 0
	var/paid = 0
	if(payout > 0)
		var/list/shares = fellowship_shares(payout, lead)
		var/share_memo = fellowship_split_payout ? "Blockade Reward (Split)" : "Blockade defense reward ([quest_giver_name || "Crown"] -> [lead ? lead.real_name : "unknown"])"
		var/paid_out = 0
		for(var/mob/living/payee as anything in shares)
			var/share = shares[payee]
			if(!SStreasury.has_account(payee))
				continue
			var/share_tax = pay_reward(SStreasury.get_account(payee), payee, share, share_memo, "Blockade defense")
			tax_amt += share_tax
			paid += share - share_tax
			paid_out += share
			if(fellowship_split_payout)
				to_chat(payee, span_notice("The blockade breaks. Your share of the reward has been paid to your account. Gross: [format_mammon(share)]m. Tax: [format_mammon(share_tax)]m. Net: [format_mammon(share - share_tax)]m."))
			else
				announce_to_bearer("The blockade breaks. Your reward has been paid to your account. Gross: [format_mammon(share)]m. Tax: [format_mammon(share_tax)]m. Net: [format_mammon(share - share_tax)]m.")
		pay_merc_contract_bonuses(src, shares)
		var/leftover = payout - paid_out
		var/mob/living/sink = fellowship_leftover_sink(shares, lead)
		if(leftover > 0)
			if(sink && SStreasury.has_account(sink))
				var/leftover_tax = pay_reward(SStreasury.get_account(sink), sink, leftover, "Blockade Reward (No account leftover)", "Blockade defense")
				tax_amt += leftover_tax
				paid += leftover - leftover_tax
				to_chat(sink, span_notice("[leftover]m of the reward belonged to fellows without an account. It has been deposited into yours. Tax: [leftover_tax]m."))
			else
				SStreasury.mint(SStreasury.discretionary_fund, leftover, "Blockade defense reward (unbanked holder)", null, LEDGER_CROWN_REV_BLOCKADE)
				announce_to_bearer("The blockade breaks. You have no bank account. Your share went to the Treasury.")
		record_round_statistic(STATS_BLOCKADE_REWARDS_PAID, payout)
	else
		announce_to_bearer("The blockade breaks. A Request carries no reward.")
	SSquestpool.record_completion(lead, src, paid, tax_amt)
	var/datum/threat_region/TR = SSregionthreat.get_region(region)
	if(TR && TR.banditry_hoard > 0)
		var/spoils = TR.banditry_hoard
		TR.banditry_hoard = 0
		if(lead && SStreasury.has_account(lead))
			var/datum/fund/spoils_account = SStreasury.get_account(lead)
			SStreasury.mint(spoils_account, spoils, "Recovered Spoils ([region])", null, LEDGER_CITIZEN_CONTRACTS)
			var/spoils_tax = SStreasury.apply_tax(spoils_account, spoils, TAX_CATEGORY_RECOVERED_SPOILS, region)
			if(spoils_tax > 0)
				record_featured_stat(FEATURED_STATS_TAX_PAYERS, lead, spoils_tax)
				record_round_statistic(STATS_TAXES_COLLECTED, spoils_tax)
			announce_to_bearer("You seize the brigands' hoard of [spoils] mammon. The Crown takes [spoils_tax] as Recovered Spoils. You keep [spoils - spoils_tax] mammon.")
		else
			SStreasury.mint(SStreasury.discretionary_fund, spoils, "Recovered Spoils (unbanked holder, [region])", null, LEDGER_CROWN_REV_SPOILS)
			announce_to_bearer("You have no bank account. The brigands' hoard of [spoils] mammon went to the Treasury.")
		GLOB.azure_round_stats[STATS_BANDITRY_HOARD_OUTSTANDING] = SSeconomy.total_banditry_hoard()
	var/obj/item/quest_writ/S = quest_scroll
	if(S && !QDELETED(S))
		qdel(S)

// The on-request Hoard Recovery: a writ raised at the Grand Contract Ledger (by a
// Fellowship's own pledge, or commissioned by the Steward) once a region's banditry hoard
// reaches HOARD_RECOVERY_HOARD_MINIMUM. The fight, recall, and payout are inherited
// from blockade_defense; no /datum/blockade is involved, the writ binds to the threat
// region alone and never blocks trade.
/datum/quest/kill/blockade_defense/hoard_recovery
	quest_type = QUEST_HOARD_RECOVERY
	chronicle_order = QUEST_CHRONICLE_ORDER_HOARD_RECOVERY
	var/raised_by_fellowship = FALSE

/datum/quest/kill/blockade_defense/hoard_recovery/get_defense_regions()
	. = list()
	for(var/datum/threat_region/TR as anything in SSregionthreat.threat_regions)
		if(TR.banditry_hoard >= HOARD_RECOVERY_HOARD_MINIMUM && !TR.has_active_blockade())
			. += TR.region_name

/datum/quest/kill/blockade_defense/hoard_recovery/may_be_withdrawn()
	return !raised_by_fellowship

/datum/quest/kill/blockade_defense/hoard_recovery/get_title()
	if(title)
		return title
	// TODO: flavor - plain placeholder, rewrite
	if(region)
		return "Hoard Recovery: [region]"
	return "Hoard Recovery"

/datum/quest/kill/blockade_defense/hoard_recovery/get_objective_text()
	// TODO: flavor - plain placeholder, rewrite
	var/who = faction ? faction.name_plural : "brigands"
	if(final_wave_started)
		return "Kill [wave_boss_name || "their leader"] and reclaim the hoard."
	if(fight_started)
		return "Hold against the [who]. Their leader will come."
	return "Clear the [who] and reclaim the hoard."
