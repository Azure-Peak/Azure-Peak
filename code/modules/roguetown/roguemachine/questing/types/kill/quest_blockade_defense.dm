/datum/quest/kill/blockade_defense
	quest_type = QUEST_BLOCKADE_DEFENSE
	chronicle_order = QUEST_CHRONICLE_ORDER_BLOCKADE_DEFENSE
	defense_cost = BLOCKADE_SCROLL_PLEDGE_COST
	proclamation_allowed = TRUE
	guild_cut_rate = 0
	charges_deposit = FALSE
	shows_commission_seal = TRUE
	hand_claim_message = "You take up the blockade scroll. Travel to the marked region. The first attack begins when you arrive."
	quest_difficulty = QUEST_DIFFICULTY_HARD
	tp_budget = BLOCKADE_WAVE_BASE_TP
	threat_bands_cleared = QUEST_BANDS_BLOCKADE
	required_fellowship_size = 0
	fellowship_threat_rate = QUEST_FELLOWSHIP_THREAT_PER_EXTRA_BLOCKADE
	fellowship_reward_rate = QUEST_FELLOWSHIP_REWARD_PER_EXTRA
	stream_noun = "blockade"

	var/datum/weakref/blockade_ref
	var/base_reward = 0
	var/current_wave = 0
	var/wave_timer_id
	var/wave_warn_first_id
	var/wave_warn_second_id
	var/wave_warn_third_id
	var/intermission_timer_id
	var/intermission_warn_1m_id
	var/intermission_bell_id
	var/wave_boss_name
	var/has_final_wave = TRUE
	var/participant_count = 0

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

/datum/quest/kill/blockade_defense/proc/get_wave_label()
	if(current_wave >= BLOCKADE_FINAL_WAVE)
		return "Final attack"
	return current_wave > 0 ? "Attack [current_wave]/[BLOCKADE_TOTAL_WAVES]" : "[BLOCKADE_TOTAL_WAVES] attacks await"

/datum/quest/kill/blockade_defense/get_objective_text()
	var/wave_label = get_wave_label()
	if(!faction)
		return "[wave_label]. Hold the line."
	return "[wave_label]. Rout the [faction.name_plural]."

/datum/quest/kill/blockade_defense/on_first_pop()
	return

/datum/quest/kill/blockade_defense/populate_scroll_ui_static_data(list/data)
	data["blockade_failed"] = failed ? TRUE : FALSE
	if(blockade_ref)
		data["blockade_triumph_note"] = BLOCKADE_TRIUMPH_NOTE

/datum/quest/kill/blockade_defense/populate_scroll_ui_data(list/data)
	data["blockade_armed"] = armed ? TRUE : FALSE
	data["reward"] = reward_amount
	if(final_offer_timer_id)
		var/offer_left = timeleft(final_offer_timer_id)
		if(offer_left > 0)
			data["blockade_timer_label"] = "Time to provoke a final attack"
			data["blockade_timer_seconds"] = round(offer_left / 10)
			data["blockade_final_offer"] = TRUE
			data["blockade_greater_blocker"] = greater_challenge_blocker()
			data["blockade_large_party"] = is_large_party()
			data["blockade_second_artifact_chance"] = BLOCKADE_GREATER_CHALLENGE_SECOND_ARTIFACT_CHANCE
		return
	if(intermission_timer_id)
		var/rest_left = timeleft(intermission_timer_id)
		if(rest_left > 0)
			data["blockade_timer_label"] = "Attack [current_wave + 1] arrives in"
			data["blockade_timer_seconds"] = round(rest_left / 10)
			data["blockade_can_call_wave"] = TRUE
		return
	if(current_wave > 0 && wave_timer_id)
		var/left = timeleft(wave_timer_id)
		if(left > 0)
			data["blockade_timer_label"] = "Attack [current_wave] ends in"
			data["blockade_timer_seconds"] = round(left / 10)

/datum/quest/kill/blockade_defense/calculate_reward(turf/origin_turf, turf/target_turf)
	if(is_directive)
		return 0
	return round(base_reward * reward_bonus_mult * group_reward_mult(fellowship_extras) * group_threat_mult(fellowship_extras) * (proclaimed ? QUEST_PROCLAMATION_PAY_MULT : 1))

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
	stream_landmark_ref = WEAKREF(landmark)
	return ..()

/datum/quest/kill/blockade_defense/on_arrival(obj/effect/landmark/quest_spawner/landmark)
	announce_to_bearer("<b>You have reached the blockade.</b> Ready yourselves.")
	spawn_wave(1)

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
	record_roster_participants()
	roster_fellowship_ref = WEAKREF(bearer?.current_fellowship)
	fellowship_split_payout = bearer?.current_fellowship?.payout_mode == FELLOWSHIP_PAYOUT_SPLIT
	required_fellowship_size = BLOCKADE_FELLOWSHIP_REQUIREMENT
	participant_count = SSquestpool.debug_party_count(length(fellowship_roster))
	fellowship_extras = max(0, participant_count - required_fellowship_size)
	fellowship_missing = max(0, required_fellowship_size - participant_count)
	fellowship_threat_mult = group_threat_mult(fellowship_extras)
	fellowship_reward_mult = group_reward_mult(fellowship_extras) * fellowship_threat_mult * missing_pay_mult(fellowship_missing)
	reward_amount = round(reward_amount * fellowship_reward_mult)
	if(fellowship_missing && reward_amount > 0)
		announce_to_bearer("<b>[fellowship_missing] of the [required_fellowship_size] defenders a blockade expects [fellowship_missing == 1 ? "was" : "were"] absent.</b> The reward has been cut by [round((1 - fellowship_reward_mult) * 100)]%.")

/datum/quest/kill/blockade_defense/proc/missing_pay_mult(missing)
	return 1 - BLOCKADE_MISSING_DEFENDER_PAY_CUT * missing

/datum/quest/kill/blockade_defense/group_threat_mult(extras)
	return ..(max(0, extras))

/datum/quest/kill/blockade_defense/project_reward(extras, missing)
	return round(..(extras, 0) * missing_pay_mult(missing))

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

/datum/quest/kill/blockade_defense/proc/wave_tp_budget(wave_num)
	if(wave_num >= BLOCKADE_FINAL_WAVE)
		return BLOCKADE_WAVE_BASE_TP * BLOCKADE_FINAL_WAVE_TP_MULT
	var/mult = (wave_num < BLOCKADE_TOTAL_WAVES) ? BLOCKADE_FIRST_WAVE_TP_MULT : 1
	return BLOCKADE_WAVE_BASE_TP * mult

/datum/quest/kill/blockade_defense/compose_candidates()
	return archetype_weights(..())

/datum/quest/kill/blockade_defense/proc/spawn_wave_boss(obj/effect/landmark/quest_spawner/landmark)
	if(!faction)
		return
	var/boss_type = length(challengers) ? pickweight(faction.get_playable_boss_types()) : (faction.pick_boss_mob_type() || priciest_mob_type())
	if(!boss_type)
		return
	var/mob/living/boss = spawn_hidden_mob(landmark, boss_type)
	if(!boss)
		return
	total_spawned_tp += initial_threat_point(boss.type)
	progress_required += 1
	wave_boss_refs += WEAKREF(boss)
	if(faction.boss_name_file)
		wave_boss_name = faction.generate_boss_name(boss_type)
		addtimer(CALLBACK(src, PROC_REF(rename_quest_boss), WEAKREF(boss), wave_boss_name), QUEST_BOSS_RENAME_DELAY)

/datum/quest/kill/blockade_defense/proc/spawn_wave(wave_num)
	if(failed || complete)
		return
	if(wave_num < 1 || wave_num > BLOCKADE_FINAL_WAVE)
		return
	var/obj/effect/landmark/quest_spawner/landmark = stream_landmark_ref?.resolve()
	if(!landmark)
		fail_hunt(stream_fail_text())
		return
	current_wave = wave_num
	if(wave_num == 1)
		fight_started = TRUE
		lock_defenders(landmark)
	tp_budget = wave_tp_budget(wave_num)
	current_archetype = pickweight(QUEST_STREAM_ARCHETYPE_WEIGHTS)
	total_spawned_tp = 0
	progress_current = 0
	progress_required = 1
	spawn_kill_mobs(landmark)
	wave_boss_refs.Cut()
	if(wave_num >= BLOCKADE_TOTAL_WAVES)
		for(var/i in 1 to max(1, length(challengers)))
			spawn_wave_boss(landmark)
	if(total_spawned_tp <= 0)
		fail_hunt(stream_fail_text())
		return
	clear_wave_timers()
	wave_timer_id = addtimer(CALLBACK(src, PROC_REF(on_wave_timeout), wave_num), QUEST_STREAM_TIMER_DS, TIMER_STOPPABLE)
	if(QUEST_STREAM_TIMER_DS > QUEST_STREAM_WARN_FIRST)
		wave_warn_first_id = addtimer(CALLBACK(src, PROC_REF(warn_time_left), wave_num, DisplayTimeText(QUEST_STREAM_WARN_FIRST)), QUEST_STREAM_TIMER_DS - QUEST_STREAM_WARN_FIRST, TIMER_STOPPABLE)
	if(QUEST_STREAM_TIMER_DS > QUEST_STREAM_WARN_SECOND)
		wave_warn_second_id = addtimer(CALLBACK(src, PROC_REF(warn_time_left), wave_num, DisplayTimeText(QUEST_STREAM_WARN_SECOND)), QUEST_STREAM_TIMER_DS - QUEST_STREAM_WARN_SECOND, TIMER_STOPPABLE)
	if(QUEST_STREAM_TIMER_DS > QUEST_STREAM_WARN_THIRD)
		wave_warn_third_id = addtimer(CALLBACK(src, PROC_REF(warn_time_left), wave_num, DisplayTimeText(QUEST_STREAM_WARN_THIRD)), QUEST_STREAM_TIMER_DS - QUEST_STREAM_WARN_THIRD, TIMER_STOPPABLE)
	play_stream_sound('sound/items/horn/rghorn.ogg')
	if(wave_num == 1 && proclaimed)
		announce_to_defenders("<b>Your foes have prepared for your arrival!</b> Prepare for a harder fight!")
	announce_to_defenders("<b>[get_wave_label()]</b> [wave_flavor()] You have [QUEST_STREAM_TIMER_DS / 600] minutes.")
	quest_scroll?.update_quest_text()

/datum/quest/kill/blockade_defense/proc/play_defender_sound(soundin, vol = 60)
	for(var/mob/living/M as anything in get_defenders())
		M.playsound_local(get_turf(M), soundin, vol, FALSE, pressure_affected = FALSE)

/datum/quest/kill/blockade_defense/proc/start_intermission(next_wave)
	intermission_timer_id = addtimer(CALLBACK(src, PROC_REF(end_intermission), next_wave), BLOCKADE_INTERMISSION_DS, TIMER_STOPPABLE)
	if(BLOCKADE_INTERMISSION_DS > (1 MINUTES))
		intermission_warn_1m_id = addtimer(CALLBACK(src, PROC_REF(warn_intermission), next_wave, FALSE), BLOCKADE_INTERMISSION_DS - (1 MINUTES), TIMER_STOPPABLE)
	if(BLOCKADE_INTERMISSION_DS > BLOCKADE_INTERMISSION_BELL_DS)
		intermission_bell_id = addtimer(CALLBACK(src, PROC_REF(warn_intermission), next_wave, TRUE), BLOCKADE_INTERMISSION_DS - BLOCKADE_INTERMISSION_BELL_DS, TIMER_STOPPABLE)
	play_defender_sound('sound/misc/boatbell.ogg')
	announce_to_defenders("<b>Attack [current_wave] broken.</b> Next attack arrives in [DisplayTimeText(BLOCKADE_INTERMISSION_DS)].")
	announce_to_defenders("You can provoke the next group of enemies to come earlier on your scroll.")
	quest_scroll?.update_quest_text()

/datum/quest/kill/blockade_defense/proc/warn_intermission(next_wave, final_bell)
	if(failed || complete)
		return
	if(next_wave != current_wave + 1)
		return
	if(final_bell)
		play_stream_sound('sound/misc/bell.ogg')
		announce_to_defenders("<b>Attack [next_wave]</b> will arrive soon.")
		return
	announce_to_defenders("<b>Attack [next_wave]</b> arrives in one minute.")

/datum/quest/kill/blockade_defense/proc/end_intermission(next_wave)
	intermission_timer_id = null
	spawn_wave(next_wave)

/datum/quest/kill/blockade_defense/proc/call_next_wave(mob/user)
	if(failed || complete || !(intermission_timer_id || final_offer_timer_id))
		return FALSE
	if(!user || user != quest_receiver_reference?.resolve())
		return FALSE
	var/next_wave = current_wave + 1
	clear_wave_timers()
	INVOKE_ASYNC(src, PROC_REF(end_intermission), next_wave)
	return TRUE

/datum/quest/kill/blockade_defense/wave_flavor()
	if(current_wave >= BLOCKADE_TOTAL_WAVES && wave_boss_name)
		return "descends on you - [wave_boss_name] leads the [faction ? faction.name_plural : "raiders"]."
	return ..()

/datum/quest/kill/blockade_defense/proc/warn_time_left(wave_num, label)
	if(failed || complete)
		return
	if(wave_num != current_wave)
		return
	announce_to_defenders("<b>Attack [wave_num]:</b> [label] remaining.")

/datum/quest/kill/blockade_defense/proc/clear_wave_timers()
	if(wave_timer_id)
		deltimer(wave_timer_id)
		wave_timer_id = null
	if(wave_warn_first_id)
		deltimer(wave_warn_first_id)
		wave_warn_first_id = null
	if(wave_warn_second_id)
		deltimer(wave_warn_second_id)
		wave_warn_second_id = null
	if(wave_warn_third_id)
		deltimer(wave_warn_third_id)
		wave_warn_third_id = null
	if(intermission_timer_id)
		deltimer(intermission_timer_id)
		intermission_timer_id = null
	if(intermission_warn_1m_id)
		deltimer(intermission_warn_1m_id)
		intermission_warn_1m_id = null
	if(intermission_bell_id)
		deltimer(intermission_bell_id)
		intermission_bell_id = null
	if(final_offer_timer_id)
		deltimer(final_offer_timer_id)
		final_offer_timer_id = null

/datum/quest/kill/blockade_defense/on_progress_update()
	if(failed || complete || intermission_timer_id || final_offer_timer_id || summoning_challenge)
		return
	if(progress_current < progress_required)
		return
	clear_wave_timers()
	if(current_wave >= BLOCKADE_FINAL_WAVE)
		end_final_wave(TRUE)
		return
	if(current_wave >= BLOCKADE_TOTAL_WAVES)
		if(!has_final_wave || participant_count < BLOCKADE_FINAL_WAVE_MIN_PARTY)
			mark_complete()
			return
		settle_contract()
		offer_final_wave()
		return
	start_intermission(current_wave + 1)

/datum/quest/kill/blockade_defense/proc/on_wave_timeout(wave_num)
	if(failed || complete)
		return
	if(wave_num != current_wave)
		return
	fail_hunt(stream_fail_text())

/datum/quest/kill/blockade_defense/fail_hunt(message)
	if(failed || complete)
		return
	if(settled)
		announce_to_defenders("<b>You have failed to break the final attack.</b>")
		end_final_wave(FALSE)
		return
	clear_wave_timers()
	record_round_statistic(STATS_BLOCKADE_CONTRACTS_FAILED, 1)
	var/datum/blockade/B = blockade_ref?.resolve()
	if(B)
		B.active_scroll_ref = null
		B.active_quest_ref = null
	return ..()

/datum/quest/kill/blockade_defense/has_started()
	return ..() || current_wave > 0 || failed

/datum/quest/kill/blockade_defense/on_issuer_withdrawn(mob/withdrawer)
	var/datum/blockade/B = blockade_ref?.resolve()
	if(B)
		B.active_scroll_ref = null
		B.active_quest_ref = null
	scom_announce("The [B ? "blockade" : "hoard recovery"] scroll for [B ? B.get_region_names() : region] has been withdrawn.")

/datum/quest/kill/blockade_defense/mark_complete()
	settle_contract()
	end_battleground()
	..()
	clear_wave_timers()
	var/obj/item/quest_writ/S = quest_scroll
	if(S && !QDELETED(S))
		qdel(S)

/datum/quest/kill/blockade_defense/proc/settle_contract()
	if(settled)
		return
	settled = TRUE
	drive_out_threat()
	threat_bands_cleared = 0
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
		for(var/mob/living/payee as anything in shares)
			SStreasury.collect_goldleech_debt(payee)
		if(leftover > 0 && sink)
			SStreasury.collect_goldleech_debt(sink)
		record_round_statistic(STATS_BLOCKADE_REWARDS_PAID, payout)
	else
		announce_to_bearer("The blockade breaks. A Request carries no reward.")
	SSquestpool.record_completion(lead, src, paid, tax_amt)
	var/datum/threat_region/TR = SSregionthreat.get_region(region)
	if(TR && TR.banditry_hoard > 0)
		var/spoils = TR.banditry_hoard
		TR.banditry_hoard = 0
		var/crown_spoils = mammon_round(spoils * (1 - missing_pay_mult(fellowship_missing)))
		if(crown_spoils > 0)
			SStreasury.mint(SStreasury.discretionary_fund, crown_spoils, "Recovered Spoils (absent defenders, [region])", null, LEDGER_CROWN_REV_SPOILS)
			announce_to_bearer("With so few defenders, [format_mammon(crown_spoils)] mammon of the hoard went to the Treasury.")
		pay_spoils(spoils - crown_spoils, lead)
		GLOB.azure_round_stats[STATS_BANDITRY_HOARD_OUTSTANDING] = SSeconomy.total_banditry_hoard()

/datum/quest/kill/blockade_defense/proc/pay_spoils(spoils, mob/living/lead)
	var/list/shares = fellowship_shares(spoils, lead)
	var/paid_out = 0
	for(var/mob/living/payee as anything in shares)
		if(!SStreasury.has_account(payee))
			continue
		var/share = shares[payee]
		var/spoils_tax = pay_spoils_share(payee, share)
		paid_out += share
		if(fellowship_split_payout)
			to_chat(payee, span_notice("You seize your share of the brigands' hoard, [format_mammon(share)] mammon. The Crown takes [format_mammon(spoils_tax)] as Recovered Spoils. You keep [format_mammon(share - spoils_tax)] mammon."))
		else
			announce_to_bearer("You seize the brigands' hoard of [format_mammon(share)] mammon. The Crown takes [format_mammon(spoils_tax)] as Recovered Spoils. You keep [format_mammon(share - spoils_tax)] mammon.")
	var/leftover = spoils - paid_out
	if(leftover <= 0)
		return
	var/mob/living/sink = fellowship_leftover_sink(shares, lead)
	if(sink && SStreasury.has_account(sink))
		var/leftover_tax = pay_spoils_share(sink, leftover)
		to_chat(sink, span_notice("[format_mammon(leftover)]m of the hoard belonged to fellows without an account. It has been deposited into yours. Tax: [format_mammon(leftover_tax)]m."))
		return
	SStreasury.mint(SStreasury.discretionary_fund, leftover, "Recovered Spoils (unbanked holder, [region])", null, LEDGER_CROWN_REV_SPOILS)
	announce_to_bearer("You have no bank account. The brigands' hoard of [format_mammon(leftover)] mammon went to the Treasury.")

/datum/quest/kill/blockade_defense/proc/pay_spoils_share(mob/living/payee, amount)
	var/datum/fund/spoils_account = SStreasury.get_account(payee)
	SStreasury.mint(spoils_account, amount, "Recovered Spoils ([region])", null, LEDGER_CITIZEN_CONTRACTS)
	. = SStreasury.apply_tax(spoils_account, amount, TAX_CATEGORY_RECOVERED_SPOILS, region)
	if(. > 0)
		record_featured_stat(FEATURED_STATS_TAX_PAYERS, payee, .)
		record_round_statistic(STATS_TAXES_COLLECTED, .)

// The on-request Hoard Recovery: a writ raised at the Grand Contract Ledger (by a
// Fellowship's own pledge, or commissioned by the Steward) once a region's banditry hoard
// reaches HOARD_RECOVERY_HOARD_MINIMUM. The fight, recall, and payout are inherited
// from blockade_defense; no /datum/blockade is involved, the writ binds to the threat
// region alone and never blocks trade.
/datum/quest/kill/blockade_defense/hoard_recovery
	quest_type = QUEST_HOARD_RECOVERY
	chronicle_order = QUEST_CHRONICLE_ORDER_HOARD_RECOVERY
	has_final_wave = FALSE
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
	var/wave_label = get_wave_label()
	// TODO: flavor - plain placeholder, rewrite
	if(!faction)
		return "[wave_label]. Clear the brigands and reclaim the hoard."
	return "[wave_label]. Clear the [faction.name_plural] and reclaim the hoard."
