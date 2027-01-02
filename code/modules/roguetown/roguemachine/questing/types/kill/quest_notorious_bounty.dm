GLOBAL_LIST_EMPTY(notorious_roll_tokens)
GLOBAL_LIST_EMPTY(notorious_hunt_finished_at)

/datum/quest/kill/notorious_bounty
	quest_type = QUEST_NOTORIOUS_BOUNTY
	chronicle_order = QUEST_CHRONICLE_ORDER_NOTORIOUS_BOUNTY
	pool_kind = QUEST_POOL_NOTORIOUS
	pool_weight = QUEST_POOL_WEIGHT_NOTORIOUS_BOUNTY
	holds_landmark_on_board = FALSE
	rumor_cost = RUMOR_COST_TRIVIAL // Let innkeeper hand it out for cheap
	defense_cost = BURGHER_PLEDGE_COST_MAJOR
	eligible_regions = list(
		THREAT_REGION_AZURE_GROVE,
		THREAT_REGION_TERRORBOG,
		THREAT_REGION_AZUREAN_COAST,
		THREAT_REGION_MOUNT_DECAP,
		THREAT_REGION_UNDERDARK,
	)
	quest_difficulty = QUEST_DIFFICULTY_NOTORIOUS
	tp_budget = QUEST_TP_BUDGET_NOTORIOUS_GOONS
	threat_bands_cleared = QUEST_BANDS_NOTORIOUS
	fellowship_reward_rate = QUEST_FELLOWSHIP_REWARD_PER_EXTRA
	solo_pay_share = NOTORIOUS_BOUNTY_SOLO_SHARE
	reward_bonus_mult = NOTORIOUS_BOUNTY_REWARD_MULT
	hunt_duration = NOTORIOUS_BOUNTY_HUNT_TIMER
	hunt_overtime_max = 0
	hunt_warn_text = "before the outlaw escapes"
	hunt_timeout_text = "<b>The outlaw has escaped.</b> The scroll crumbles to ash."
	foes_pickable = FALSE
	proclaim_label = "Skirmish"
	proclaim_help = NOTORIOUS_BOUNTY_SKIRMISH_HELP
	roster_refreshable = TRUE
	var/boss_name
	var/boss_gender
	var/list/boss_refs = list()
	var/list/lieutenant_refs = list()
	var/datum/weakref/fellowship_ref
	var/list/goon_refs = list()
	var/list/escort_lieutenants = list()
	var/hunt_engaged = FALSE
	var/takeover_polled = FALSE
	var/player_bosses = 0
	var/takeover_resolved = FALSE
	var/parley_active = FALSE
	var/parley_timer_id
	var/revive_text = "The scroll spends the last of its magicka dragging you back from Necra's door. You draw breath again."
	var/stabilise_text = "The scroll spends the last of its magicka keeping you breathing. You come to."
	var/staunch_text = "The scroll spends the last of its magicka staunching your wounds."
	var/quarry_noun = "outlaw"
	var/gang_noun = "gang"
	var/target_title = "Notorious Bounty Target"
	var/blood_marques_npc = 0
	var/blood_marques_played = 0
	var/dust_boss_corpse = FALSE
	var/lieutenant_slot_tp = NOTORIOUS_BOUNTY_LIEUTENANT_SLOT_TP
	var/strong_goons = TRUE
	var/list/goon_roster
	var/takeover_bonus_mult = 1
	var/ghost_bonus_mult = 1
	var/offers_takeover = TRUE
	var/hunt_tick_id
	var/party_down_since = 0
	var/outlaws_down_since = 0
	var/gang_settled = FALSE
	var/list/engaged_hunters = list()
	var/list/fought_hunters = list()
	var/list/fled_hunters = list()
	var/list/watched_fighters = list()
	var/list/interference_strikes = list()
	var/list/interference_struck_at = list()
	var/list/interference_hunted_warned = list()
	var/list/interference_forces = list()
	var/list/interference_assailants = list()
	var/list/interference_waves = list()
	var/list/interference_drawn = list()
	var/list/watched_bystanders = list()
	var/list/self_defense_until = list(NOTORIOUS_BOUNTY_SIDE_OUTLAWS = list(), NOTORIOUS_BOUNTY_SIDE_HUNTERS = list())
	var/list/side_struck_at = list(NOTORIOUS_BOUNTY_SIDE_OUTLAWS = list(), NOTORIOUS_BOUNTY_SIDE_HUNTERS = list())
	var/list/side_force_refs = list()
	var/list/side_forces_drawn = list()
	var/list/force_joined = list()
	var/interference_tp = NOTORIOUS_BOUNTY_INTERFERENCE_TP
	var/interference_draws_supports = FALSE
	var/gang_steel_kit = FALSE
	var/datum/targetting_datum/basic/marked/interference_targetting
	var/list/interference_levy_types = list(
		/mob/living/carbon/human/species/human/northern/militia = 4,
		/mob/living/carbon/human/species/human/northern/militia/bowman = 4,
		/mob/living/carbon/human/species/human/northern/manatarms = 8,
		/mob/living/carbon/human/species/human/northern/knight = 6,
	)
	var/list/outlaw_players = list()
	var/party_wiped = FALSE
	var/party_fled = FALSE
	var/datum/weakref/gang_fellowship_ref
	var/custom_faction_id
	var/custom_boss_type
	var/custom_boss_name
	var/custom_boss_gender
	var/list/custom_goon_types
	var/list/custom_lieutenant_types
	var/custom_reward
	var/lieutenant_mode = FALSE
	var/lieutenant_mode_allowed = TRUE
	var/lieutenant_mode_label = "Lt. Mode"
	var/list/lieutenant_mode_tables
	var/lieutenant_mode_tables_key

/datum/quest/kill/notorious_bounty/Destroy()
	stop_hunt_tick()
	end_ground()
	if(!complete && !failed)
		release_bosses()
		despawn_gang()
		despawn_live_hunt_mobs()
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		qdel(combatant)
	return ..()

/datum/quest/kill/notorious_bounty/may_trigger(turf/scroll_turf)
	if(engaged)
		return ..()
	var/remaining = party_retrigger_remaining()
	if(remaining > 0)
		warn_retrigger_cooldown(remaining)
		return FALSE
	return ..()

/datum/quest/kill/notorious_bounty/proc/party_retrigger_remaining()
	. = 0
	for(var/mob/living/M as anything in get_party_mobs())
		var/finished_at = GLOB.notorious_hunt_finished_at[WEAKREF(M)]
		if(finished_at)
			. = max(., finished_at + NOTORIOUS_BOUNTY_RETRIGGER_COOLDOWN - world.time)

/datum/quest/kill/notorious_bounty/proc/warn_retrigger_cooldown(remaining)
	var/mob/living/target = get(quest_scroll_ref?.resolve(), /mob/living) || quest_receiver_reference?.resolve()
	if(!target || world.time < last_trigger_block_warning + QUEST_TRIGGER_BLOCK_WARN_COOLDOWN)
		return
	last_trigger_block_warning = world.time
	to_chat(target, span_warning("You have [DisplayTimeText(CEILING(remaining, 1 SECONDS), 1)] before another notorious contract can start."))

/datum/quest/kill/notorious_bounty/proc/mark_party_finished()
	if(!engaged)
		return
	for(var/mob/living/M as anything in get_party_mobs() | get_hunting_party())
		GLOB.notorious_hunt_finished_at[WEAKREF(M)] = world.time

/datum/quest/kill/notorious_bounty/mark_complete()
	if(!complete)
		log_hunt_result("lost to the hunters")
	..()
	mark_party_finished()
	stop_hunt_tick()
	end_ground()
	stand_down_combatants()
	INVOKE_ASYNC(src, PROC_REF(settle_won_hunt))

/datum/quest/kill/notorious_bounty/proc/log_hunt_result(result)
	var/list/hunters = list()
	for(var/mob/living/M as anything in get_hunting_party())
		hunters += key_name(M)
	var/entry = "[quest_type] '[boss_name]' ([region]): the outlaws [result]. Played by: [english_list(outlaw_players, nothing_text = "nobody")]. Hunters: [english_list(hunters, nothing_text = "none")]."
	log_game("NOTORIOUS RESULT: [entry]")
	if(length(outlaw_players))
		message_admins(entry)

/datum/quest/kill/notorious_bounty/proc/settle_won_hunt()
	release_bosses()
	despawn_live_hunt_mobs()
	if(despawn_gang())
		announce_to_party("<b>The gang scatters.</b>")
	hunt_engaged = TRUE
	succour_fallen_hunters()

/datum/quest/kill/notorious_bounty/on_first_pop()
	var/obj/effect/landmark/quest_spawner/landmark = pending_landmark_ref?.resolve()
	settle_fellowship_arrival(landmark)
	spawn_extra_bosses(landmark)
	spawn_lieutenants(landmark)
	. = ..()
	if(complete || hunt_tick_id)
		return
	scroll_whispers = FALSE
	hunt_tick_id = addtimer(CALLBACK(src, PROC_REF(hunt_tick)), NOTORIOUS_BOUNTY_HUNT_TICK, TIMER_STOPPABLE | TIMER_LOOP | TIMER_DELETE_ME)

/datum/quest/kill/notorious_bounty/fail_hunt(message)
	if(complete || failed)
		return
	if(party_wiped)
		log_hunt_result("won, the hunters were wiped out")
	else if(party_fled)
		log_hunt_result("won, the hunters fled")
	else
		log_hunt_result("won, the hunters ran out of time")
	mark_party_finished()
	stop_hunt_tick()
	end_ground()
	release_bosses()
	despawn_gang()
	despawn_live_hunt_mobs()
	succour_fallen_hunters()
	return ..()

/datum/quest/kill/notorious_bounty/proc/stop_hunt_tick()
	if(!hunt_tick_id)
		return
	deltimer(hunt_tick_id)
	hunt_tick_id = null

/datum/quest/kill/notorious_bounty/proc/hunt_tick()
	if(complete || failed)
		stop_hunt_tick()
		return
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		combatant.hunt_tick()
	whisper_boss_location()
	check_hunt_engaged()
	if(!ground_active)
		check_party_wipe()
		check_gang_beaten()

/datum/quest/kill/notorious_bounty/proc/check_party_wipe()
	if(outlaws_standing())
		outlaws_down_since = 0
	else if(!outlaws_down_since)
		outlaws_down_since = world.time
	var/list/party = ground_active ? get_engaged_hunters() : null
	if(!length(party))
		party = get_hunting_party()
	if(!length(party))
		return
	var/any_recovered = FALSE
	var/any_awake = FALSE
	for(var/mob/living/M as anything in party)
		var/awake = M.stat == CONSCIOUS && !M.mind?.has_antag_datum(/datum/antagonist/zombie)
		any_awake ||= awake
		if(!counts_as_down(M, awake))
			any_recovered = TRUE
	if(any_recovered)
		party_down_since = 0
		return
	if(!party_down_since)
		party_down_since = world.time
	if(any_awake || world.time - party_down_since < NOTORIOUS_BOUNTY_PARTY_DOWN_GRACE)
		return
	if(outlaws_down_since && outlaws_down_since <= party_down_since)
		return
	hunt_engaged = TRUE
	party_wiped = TRUE
	fail_hunt("<b>The bounty hunters have fallen.</b> The scroll crumbles to ash.")

/datum/quest/kill/notorious_bounty/proc/outlaws_standing()
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		var/mob/living/outlaw = combatant.parent
		if(outlaw.stat == CONSCIOUS)
			return TRUE
	return FALSE

/datum/quest/kill/notorious_bounty/proc/lieutenants_standing()
	for(var/datum/weakref/W as anything in lieutenant_refs)
		var/mob/living/lieutenant = W.resolve()
		if(!QDELETED(lieutenant) && lieutenant.stat == CONSCIOUS)
			return TRUE
	return FALSE

/datum/quest/kill/notorious_bounty/check_completion()
	return ..() && !lieutenants_standing()

/datum/quest/kill/notorious_bounty/proc/check_gang_beaten()
	if(complete || failed || !check_completion())
		return
	if(party_down_since && (!outlaws_down_since || outlaws_down_since > party_down_since))
		return
	mark_complete()

/datum/quest/kill/notorious_bounty/on_hunt_timeout(force = FALSE)
	if(!complete && !failed && progress_current >= progress_required)
		mark_complete()
		return
	return ..()

/datum/quest/kill/notorious_bounty/proc/get_engaged_hunters()
	. = list()
	var/list/party = get_hunting_party()
	for(var/datum/weakref/W as anything in engaged_hunters)
		var/mob/living/M = W.resolve()
		if(M in party)
			. += M

/datum/quest/kill/notorious_bounty/can_claim(mob/living/user)
	if(!SSquestpool.debug_mode && party_notorious_full(user))
		return FALSE
	return ..()

/datum/quest/kill/notorious_bounty/claim_failure_reason(mob/living/user)
	if(party_notorious_full(user))
		return "[user.current_fellowship ? "Your fellowship already has" : "You already have"] [NOTORIOUS_BOUNTY_MAX_PER_PARTY] Notorious or Infamous Bounties. Finish one before signing another."
	return ..()

/datum/quest/kill/notorious_bounty/proc/party_notorious_full(mob/living/user)
	if(!istype(user))
		return FALSE
	var/list/party = list(user)
	if(user.current_fellowship)
		party |= user.current_fellowship.get_members()
	return length(get_notorious_contracts(party) - src) >= NOTORIOUS_BOUNTY_MAX_PER_PARTY

/datum/quest/kill/notorious_bounty/get_party_mobs()
	return ..() | get_hunting_party()

/datum/quest/kill/notorious_bounty/involves_any(list/mobs)
	return length(get_hunting_party() & mobs) || ..()

/proc/get_notorious_contracts(list/mobs)
	. = list()
	for(var/obj/item/quest_writ/scroll as anything in GLOB.quest_scrolls)
		var/datum/quest/kill/notorious_bounty/Q = scroll.assigned_quest
		if(istype(Q) && !Q.complete && !Q.failed && Q.involves_any(mobs))
			. |= Q

/mob/living/proc/in_notorious_contract()
	for(var/datum/quest/kill/notorious_bounty/Q as anything in get_notorious_contracts(list(src)))
		if(Q.quest_receiver_reference)
			return TRUE
	return FALSE

/mob/living/proc/in_notorious_fight()
	for(var/datum/quest/kill/notorious_bounty/Q as anything in get_notorious_contracts(list(src)))
		if(Q.fight_underway())
			return TRUE
	return FALSE

/proc/notorious_join_block_reason(datum/fellowship/F, mob/living/joiner)
	var/list/members = F.get_members()
	if(!length(members))
		return null
	var/list/held = get_notorious_contracts(members)
	var/list/brought = get_notorious_contracts(list(joiner)) - held
	if(!length(brought))
		return null
	var/list/combined = held + brought
	if(length(combined) > NOTORIOUS_BOUNTY_MAX_PER_PARTY)
		return "Joining would put more than [NOTORIOUS_BOUNTY_MAX_PER_PARTY] Notorious or Infamous Bounties in one fellowship."
	var/underway = 0
	for(var/datum/quest/kill/notorious_bounty/Q as anything in combined)
		if(Q.fight_underway())
			underway++
	if(underway > 1)
		return "Joining would put two Notorious or Infamous Bounties underway in one fellowship."
	return null

/datum/quest/kill/notorious_bounty/on_claim(mob/user)
	. = ..()
	var/mob/living/claimant = user
	if(istype(claimant) && claimant.current_fellowship)
		fellowship_ref = WEAKREF(claimant.current_fellowship)

/datum/quest/kill/notorious_bounty/preview(obj/effect/landmark/quest_spawner/landmark)
	if(!landmark)
		return FALSE
	bind_landmark(landmark)
	var/datum/threat_region/TR = SSregionthreat.get_region(region)
	if(!TR)
		return FALSE
	faction = pick_region_faction_for(TR)
	if(!faction)
		return FALSE
	faction_id = faction.id
	if(length(custom_goon_types) || length(custom_lieutenant_types))
		faction = faction.make_custom(custom_goon_types, custom_lieutenant_types)
	target_mob_type = custom_boss_type
	if(!target_mob_type)
		var/list/boss_pool = boss_pool_of(faction)
		if(!length(boss_pool))
			return FALSE
		target_mob_type = pickweight(boss_pool)
	boss_gender = custom_boss_gender || faction.roll_boss_gender(target_mob_type)
	boss_name = custom_boss_name || faction.generate_boss_name(target_mob_type, boss_gender)
	if(faction.quarry_noun)
		quarry_noun = faction.quarry_noun
		gang_noun = faction.group_word
		hunt_warn_text = "before the [quarry_noun] escapes"
		hunt_timeout_text = "<b>The [quarry_noun] has escaped.</b> The scroll crumbles to ash."
	progress_required = 1
	finalize_preview_title()
	return TRUE

/datum/quest/kill/notorious_bounty/get_named_target()
	return boss_name

/datum/quest/kill/notorious_bounty/get_title()
	if(title)
		return title
	if(!boss_name)
		return "Bring down a notorious [quarry_noun]"
	return "Bring down [boss_name]"


/datum/quest/kill/notorious_bounty/get_objective_text()
	var/hunters = fellowship_extras + 1
	var/count = max(length(boss_refs), boss_count(hunters))
	var/lieutenants = lieutenant_count(hunters)
	if(count > 1)
		. = "Slay [boss_name || "the [quarry_noun]"] and [count - 1] other [quarry_noun]\s. Each is rumored to be a truly formidable opponent!"
	else
		. = "Slay the target, but be warned! They are rumored to be a truly formidable opponent! Bringing two is recommended."
	if(lieutenants == 1)
		. += " A lieutenant accompanies them and must also be brought down."
	else if(lieutenants > 1)
		. += " [lieutenants] lieutenants accompany them and must also be brought down."

/datum/quest/kill/notorious_bounty/get_extra_explanation()
	. = list()
	var/pay_mult = bonus_pay_mult()
	var/ghost_mult = ghost_bonus_mult * pay_mult
	. += list(list("title" = "Ghost Bonus", "text" = "If a ghost possesses \a [quarry_noun], the reward rises by [round(NOTORIOUS_BOUNTY_PLAYER_BONUS_SOLO * ghost_mult)] mammon alone and [round(NOTORIOUS_BOUNTY_PLAYER_BONUS * ghost_mult)] in a fellowship, then by [round(NOTORIOUS_BOUNTY_PLAYER_BONUS_EXTRA * ghost_mult)] for each further [quarry_noun] possessed and [round(NOTORIOUS_BOUNTY_LIEUTENANT_BONUS * lieutenant_bonus_mult() * ghost_mult)] for each lieutenant."))
	. += list(list("title" = "No Ghost", "text" = "For each [quarry_noun] that stays a NPC, they will be reinforced by NPC goons and the reward rises by [round(NOTORIOUS_BOUNTY_NPC_BONUS_SOLO * pay_mult)] alone and [round(NOTORIOUS_BOUNTY_NPC_BONUS * pay_mult)] in a fellowship."))
	. += list(list("title" = "Fellowship", "text" = "Only those in your fellowship when you sign count as hunters. The holder can add their current fellowship from the scroll before the fight begins."))
	. += parley_explanation()
	. += fleeing_explanation()
	. += interference_explanation()
	. += list(list("title" = "Healing", "text" = NOTORIOUS_BOUNTY_OOC_NOTE_LINE))

/datum/quest/kill/notorious_bounty/proc/interference_explanation()
	. = list()
	. += list(list("title" = "Interference", "text" = "If any outsider attacks the hunted or the hunters, reinforcements will arrive to target them after [NOTORIOUS_BOUNTY_INTERFERENCE_STRIKES] strikes. This will not apply if the target has the Hunted vice, for the sake of fairness."))
	. += list(list("text" = "Reinforcements will show up based on which sides they attacked, prioritizing them and then disappearing if they are downed."))
	. += list(list("text" = "Each contract will send at most [NOTORIOUS_BOUNTY_INTERFERENCE_MAX_FORCES] groups of reinforcement for each side. Outsiders who were attacked first can fight back without drawing reinforcement."))
	. += list(list("title" = "Ambushes", "text" = "While in a Notorious or Infamous Contract, the hunters will be immune to ambushes."))

/datum/quest/kill/notorious_bounty/proc/parley_explanation()
	. = list()
	. += list(list("title" = "Parley", "text" = "If a ghost takes over, the [quarry_noun]'s allies will not attack until either side strikes, the [quarry_noun] ESCALATES, or [DisplayTimeText(NOTORIOUS_BOUNTY_PARLEY_TIME)] pass after you meet. Talking will not end the contract. Fight!"))

/datum/quest/kill/notorious_bounty/proc/fleeing_explanation()
	. = list()
	. += list(list("title" = "Fleeing", "text" = "Both the target and the fellows must stay within a [NOTORIOUS_BOUNTY_LEASH_RANGE] tiles radius (z level not counting) of where the contract spawned. They can exit it for a total of [NOTORIOUS_BOUNTY_FLEE_TIME / (1 SECONDS)] seconds per contract. [NOTORIOUS_BOUNTY_FLEE_REFILL_LINE] If they exit for too long:"))
	. += list(list("text" = "The target / lieutenant will have counted as fled and despawn, potentially handing a win over to the target. This is admin logged to prevent abuse."))
	. += list(list("text" = "The fellow will no longer count for the rewards scaling and will not receive any rewards themselves. This is also admin logged."))
	. += list(list("text" = "The rules for fleeing only apply if one or more ghost take over."))

/datum/quest/kill/notorious_bounty/project_objective(extras, missing)
	var/saved_extras = fellowship_extras
	fellowship_extras = extras
	. = get_objective_text()
	fellowship_extras = saved_extras

/datum/quest/kill/notorious_bounty/proclamation_threat_mult()
	return 1

/datum/quest/kill/notorious_bounty/proc/boss_count(hunters)
	hunters = clamp(hunters, 1, QUEST_FELLOWSHIP_SCALE_MAX)
	return CEILING(hunters / NOTORIOUS_BOUNTY_HUNTERS_PER_BOSS, 1)

/datum/quest/kill/notorious_bounty/proc/lieutenant_count(hunters)
	hunters = clamp(hunters, 1, QUEST_FELLOWSHIP_SCALE_MAX)
	return hunters - boss_count(hunters)

/datum/quest/kill/notorious_bounty/proc/get_combatants()
	. = list()
	for(var/datum/weakref/W as anything in boss_refs + lieutenant_refs)
		var/mob/living/M = W.resolve()
		var/datum/component/notorious_combatant/combatant = M?.GetComponent(/datum/component/notorious_combatant)
		if(combatant)
			. += combatant

/datum/quest/kill/notorious_bounty/proc/stand_down_combatants()
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		combatant.stand_down()

/datum/quest/kill/notorious_bounty/proc/boss_type_threat(boss_type)
	var/mob/living/boss_path = boss_type
	return boss_path ? (initial(boss_path.threat_point) || 0) : 0

/datum/quest/kill/notorious_bounty/proc/bosses_threat(hunters)
	. = 0
	for(var/i in 1 to boss_count(hunters))
		var/datum/weakref/W = i <= length(boss_refs) ? boss_refs[i] : null
		var/mob/living/boss = W?.resolve()
		. += boss_type_threat(boss ? boss.type : target_mob_type)

/datum/quest/kill/notorious_bounty/get_additional_reward(turf/origin_turf, turf/target_turf)
	if(!target_mob_type)
		return 0
	var/hunters = fellowship_extras + 1
	var/gang_tp = scaled_threat_budget()
	if(hunters > 1)
		gang_tp = scaled_threat_budget(lieutenant_mode ? lieutenant_slot_tp : tp_budget) * lieutenant_count(hunters)
	return (bosses_threat(hunters) * QUEST_NOTORIOUS_BOUNTY_THREAT_MULT) + kill_tp_reward(gang_tp) + (faction?.notorious_bounty_amount || 0)

/datum/quest/kill/notorious_bounty/calculate_reward(turf/origin_turf, turf/target_turf)
	if(!isnull(custom_reward))
		return round(custom_reward * group_reward_mult(fellowship_extras) / group_reward_mult(0))
	. = ..()
	if(proclaimed)
		. = round(. * NOTORIOUS_BOUNTY_SKIRMISH_PAY_MULT)

/datum/quest/kill/notorious_bounty/proc/bonus_pay_mult()
	. = reward_bonus_mult / initial(reward_bonus_mult)
	if(proclaimed)
		. *= NOTORIOUS_BOUNTY_SKIRMISH_PAY_MULT

/datum/quest/kill/notorious_bounty/proc/lieutenant_bonus_mult()
	if(!lieutenant_mode || tp_budget <= 0)
		return 1
	return lieutenant_slot_tp / tp_budget

/datum/quest/kill/notorious_bounty/proc/can_lieutenant_mode()
	if(!lieutenant_mode_allowed || lieutenant_mode || is_directive || !faction)
		return FALSE
	if(source != QUEST_SOURCE_POOL && source != QUEST_SOURCE_RUMOR && source != QUEST_SOURCE_DEFENSE)
		return FALSE
	if(!isnull(custom_reward) || length(custom_lieutenant_types) || length(faction.lieutenant_mob_types))
		return FALSE
	return length(gang_lieutenant_pool()) > 0

/datum/quest/kill/notorious_bounty/proc/enable_lieutenant_mode()
	if(!can_lieutenant_mode())
		return FALSE
	lieutenant_mode = TRUE
	reward_amount = calculate_reward(reward_origin_turf, reward_target_turf)
	return TRUE

/datum/quest/kill/notorious_bounty/proc/lieutenant_mode_size_table(as_proclaimed = FALSE)
	check_projection_key()
	if(lieutenant_mode_tables_key != projection_key)
		lieutenant_mode_tables_key = projection_key
		lieutenant_mode_tables = list()
	var/key = as_proclaimed ? "proclaimed" : "plain"
	if(!lieutenant_mode_tables[key])
		var/saved_amount = reward_amount
		lieutenant_mode = TRUE
		reward_amount = calculate_reward(reward_origin_turf, reward_target_turf)
		lieutenant_mode_tables[key] = build_size_table(as_proclaimed)
		lieutenant_mode = FALSE
		reward_amount = saved_amount
	return lieutenant_mode_tables[key]

/datum/quest/kill/notorious_bounty/proc/lieutenant_mode_listing(party_size, can_proclaim)
	if(!can_lieutenant_mode())
		return list("can_lieutenant_mode" = FALSE)
	var/list/table = lieutenant_mode_size_table()
	var/list/proclaimed_table = can_proclaim ? lieutenant_mode_size_table(TRUE) : null
	return list(
		"can_lieutenant_mode" = TRUE,
		"lieutenant_mode_label" = lieutenant_mode_label,
		"lieutenant_mode_help" = NOTORIOUS_BOUNTY_LIEUTENANT_MODE_HELP,
		"lieutenant_mode_size_table" = table,
		"lieutenant_mode_reward" = table["reward"][party_size],
		"lieutenant_mode_proclaimed_size_table" = proclaimed_table,
		"lieutenant_mode_proclaimed_reward" = proclaimed_table ? proclaimed_table["reward"][party_size] : null,
	)

/datum/quest/kill/notorious_bounty/kill_tp_reward(tp)
	return tp * QUEST_KILL_THREAT_MULT

/datum/quest/kill/notorious_bounty/scaled_threat_budget(budget = tp_budget)
	. = round(budget)
	var/max_tp = faction?.max_threat_point()
	if(max_tp > 0)
		. = min(., round(QUEST_KILL_MAX_MOBS * max_tp))

/datum/quest/kill/notorious_bounty/group_threat_mult(extras)
	var/boss_tp = boss_type_threat(target_mob_type)
	if(extras <= 0 || boss_tp <= 0)
		return 1
	var/hunters = extras + 1
	return (bosses_threat(hunters) + lieutenant_count(hunters) * tp_budget) / boss_tp

/datum/quest/kill/notorious_bounty/group_reward_mult(extras)
	if(extras <= 0)
		return solo_pay_share
	return ..(extras - 1)

/datum/quest/kill/notorious_bounty/proc/spawn_lieutenants(obj/effect/landmark/quest_spawner/landmark)
	if(gang_settled)
		return
	gang_settled = TRUE
	if(QDELETED(landmark) || !faction)
		return
	var/list/pool = lieutenant_pool()
	if(!length(pool))
		return
	for(var/i in 1 to lieutenant_count(fellowship_extras + 1))
		var/base_path = pick_lieutenant_type(pool)
		var/mob/living/lieutenant = spawn_goon(landmark, faction.lieutenant_swaps?[base_path] || base_path, /obj/effect/quest_spawn/notorious)
		if(!lieutenant)
			break
		lieutenant.AddComponent(/datum/component/notorious_combatant, src, null, TRUE)
		var/datum/weakref/lieutenant_ref = WEAKREF(lieutenant)
		if(isanimal(lieutenant))
			rename_quest_boss(lieutenant_ref, faction.pick_boss_name())
		lieutenant_refs += lieutenant_ref
		addtimer(CALLBACK(src, PROC_REF(preserve_boss_corpse), lieutenant_ref), QUEST_BOSS_RENAME_DELAY)
		spawn_lieutenant_escort(landmark, lieutenant_slot_tp - initial_threat_point(base_path), lieutenant_ref)

/datum/quest/kill/notorious_bounty/proc/lieutenant_pool()
	if(length(faction.lieutenant_mob_types))
		return faction.lieutenant_mob_types
	if(lieutenant_mode)
		var/list/gang = gang_lieutenant_pool()
		if(length(gang))
			return gang
	return faction.get_playable_boss_types()

/datum/quest/kill/notorious_bounty/proc/gang_lieutenant_pool()
	var/list/roster = list()
	var/list/candidates = strip_barred_types(faction.mob_types)
	for(var/path in candidates)
		if(ispath(path, /mob/living/carbon/human))
			roster[path] = candidates[path]
	return threat_biased_pool(roster)

/datum/quest/kill/notorious_bounty/proc/pick_lieutenant_type(list/pool)
	return pickweight(pool)

/datum/quest/kill/notorious_bounty/proc/threat_biased_pool(list/roster)
	var/list/pool = list()
	var/list/weak_pool = list()
	for(var/path in roster)
		var/threat = max(initial_threat_point(path), 1)
		var/weight = roster[path] * (threat ** NOTORIOUS_BOUNTY_GOON_THREAT_BIAS)
		if(threat < NOTORIOUS_BOUNTY_GOON_MIN_TP)
			weak_pool[path] = weight
		else
			pool[path] = weight
	return length(pool) ? pool : weak_pool

/datum/quest/kill/notorious_bounty/proc/strip_barred_types(list/roster)
	var/static/list/barred_types = typecacheof(list(
		/mob/living/carbon/human/species/human/northern/highwayman/crossbowman,
		/mob/living/carbon/human/species/human/northern/bog_deserters/crossbowman,
	))
	. = list()
	for(var/path in roster)
		if(!barred_types[path])
			.[path] = roster[path]

/datum/quest/kill/notorious_bounty/proc/affordable_roster(budget, list/roster)
	roster = strip_barred_types(roster || faction.mob_types)
	. = list()
	for(var/path in roster)
		if(max(initial_threat_point(path), 1) <= budget)
			.[path] = roster[path]

/datum/quest/kill/notorious_bounty/compose_candidates()
	if(!strong_goons)
		return strip_barred_types(..())
	var/list/roster = strip_barred_types(goon_roster || faction.mob_types)
	var/list/affordable = affordable_roster(tp_budget, roster)
	return threat_biased_pool(length(affordable) ? affordable : roster)

/datum/quest/kill/notorious_bounty/proc/spawn_lieutenant_escort(obj/effect/landmark/quest_spawner/landmark, budget, datum/weakref/lieutenant_ref)
	for(var/i in 1 to NOTORIOUS_BOUNTY_LIEUTENANT_ESCORT_CAP)
		var/list/affordable = affordable_roster(budget)
		if(!length(affordable))
			return
		var/mob/living/escort = spawn_goon(landmark, pickweight(strong_goons ? threat_biased_pool(affordable) : affordable), /obj/effect/quest_spawn)
		if(!escort)
			return
		escort_lieutenants[WEAKREF(escort)] = lieutenant_ref
		budget -= max(initial_threat_point(escort.type), 1)

/datum/quest/kill/notorious_bounty/proc/spawn_goon(obj/effect/landmark/quest_spawner/landmark, goon_type, effect_type)
	var/mob/living/goon = spawn_hidden_mob(landmark, goon_type, is_target = FALSE, effect_type = effect_type, spawn_turf = takeover_resolved ? pick_arrival_turf() : null)
	if(!goon)
		return null
	grant_darkvision(goon)
	goon_refs += WEAKREF(goon)
	total_spawned_tp += initial_threat_point(goon.type)
	if(proclaimed || gang_steel_kit)
		ADD_TRAIT(goon, TRAIT_NPC_STEEL_KIT, CONTRACT_SPAWN_TRAIT)
	addtimer(CALLBACK(src, PROC_REF(fill_bard_audiences)), QUEST_BOSS_RENAME_DELAY, TIMER_UNIQUE | TIMER_OVERRIDE)
	return goon

/datum/quest/kill/notorious_bounty/proc/fill_bard_audiences()
	var/list/gang = list()
	for(var/datum/weakref/W as anything in boss_refs + lieutenant_refs + goon_refs)
		var/mob/living/carbon/human/member = W.resolve()
		if(istype(member) && !QDELETED(member) && member.stat != DEAD)
			gang |= member
	for(var/mob/living/carbon/human/bard as anything in gang)
		bard.inspiration?.fill_audience(gang)

/datum/quest/kill/notorious_bounty/proc/pick_arrival_turf()
	var/obj/effect/landmark/quest_spawner/landmark = pending_landmark_ref?.resolve()
	if(QDELETED(landmark))
		return null
	var/list/campers = list()
	for(var/mob/living/M in range(QUEST_SPAWN_RADIUS + NOTORIOUS_BOUNTY_ARRIVAL_MIN_DIST, landmark))
		if(M.client && M.stat != DEAD && !HAS_TRAIT(M, TRAIT_CONTRACT_SPAWNED))
			campers += M
	var/list/clear_turfs = list()
	var/turf/farthest
	var/farthest_gap = -1
	for(var/turf/T as anything in landmark.get_safe_spawn_turfs())
		var/gap = INFINITY
		for(var/mob/living/M as anything in campers)
			gap = min(gap, get_dist(T, M))
		if(gap >= NOTORIOUS_BOUNTY_ARRIVAL_MIN_DIST)
			clear_turfs += T
		else if(gap > farthest_gap)
			farthest_gap = gap
			farthest = T
	return length(clear_turfs) ? pick(clear_turfs) : farthest

/datum/quest/kill/notorious_bounty/estimate_mob_count()
	return 1

/datum/quest/kill/notorious_bounty/materialize(obj/effect/landmark/quest_spawner/landmark)
	if(!landmark)
		return FALSE
	if(!faction)
		return FALSE
	spawn_boss(landmark, target_mob_type, boss_name, boss_gender)
	progress_required = length(boss_refs)
	return TRUE

/datum/quest/kill/notorious_bounty/proc/living_bosses()
	. = list()
	for(var/datum/weakref/W as anything in boss_refs)
		var/mob/living/boss = W.resolve()
		if(!QDELETED(boss) && boss.stat != DEAD)
			. += boss

/datum/quest/kill/notorious_bounty/proc/spawn_boss(obj/effect/landmark/quest_spawner/landmark, boss_type, outlaw_name, outlaw_gender)
	var/mob/living/boss = spawn_hidden_mob(landmark, boss_type, effect_type = /obj/effect/quest_spawn/notorious, dust_corpse = dust_boss_corpse)
	if(!boss)
		return null
	if(ishuman(boss))
		var/mob/living/carbon/human/human_boss = boss
		human_boss.set_npc_gender(outlaw_gender)
		ADD_TRAIT(human_boss, TRAIT_TEMPO, TRAIT_GENERIC)
	grant_darkvision(boss)
	if(proclaimed)
		ADD_TRAIT(boss, TRAIT_NPC_STEEL_KIT, CONTRACT_SPAWN_TRAIT)
	boss.npc_tactics = NPC_TACTICS_ELITE
	boss.AddComponent(/datum/component/notorious_combatant, src, outlaw_name)
	var/datum/weakref/boss_ref = WEAKREF(boss)
	boss_refs += boss_ref
	if(!leash_origin)
		leash_origin = get_turf(boss)
	addtimer(CALLBACK(src, PROC_REF(rename_quest_boss), boss_ref, outlaw_name), QUEST_BOSS_RENAME_DELAY)
	addtimer(CALLBACK(src, PROC_REF(preserve_boss_corpse), boss_ref), QUEST_BOSS_RENAME_DELAY)
	addtimer(CALLBACK(src, PROC_REF(fill_bard_audiences)), QUEST_BOSS_RENAME_DELAY, TIMER_UNIQUE | TIMER_OVERRIDE)
	return boss

/datum/quest/kill/notorious_bounty/proc/boss_pool_of(datum/quest_faction/F)
	return F.infamous_only ? null : F.get_playable_boss_types()

/datum/quest/kill/notorious_bounty/proc/pick_extra_boss_type()
	var/list/pool = boss_pool_of(faction)
	return length(pool) ? pickweight(pool) : target_mob_type

/datum/quest/kill/notorious_bounty/proc/pick_extra_boss_name(boss_type, gender)
	var/list/taken = list()
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		taken += combatant.combatant_name
	for(var/attempt in 1 to NOTORIOUS_BOUNTY_NAME_ROLLS)
		. = faction.generate_boss_name(boss_type, gender)
		if(!(. in taken))
			return

/datum/quest/kill/notorious_bounty/proc/spawn_extra_bosses(obj/effect/landmark/quest_spawner/landmark)
	if(QDELETED(landmark) || !faction)
		return
	var/wanted = boss_count(fellowship_extras + 1)
	var/added = FALSE
	while(length(boss_refs) < wanted)
		var/boss_type = pick_extra_boss_type()
		var/extra_gender = faction.roll_boss_gender(boss_type)
		if(!spawn_boss(landmark, boss_type, pick_extra_boss_name(boss_type, extra_gender), extra_gender))
			break
		hunt_duration += NOTORIOUS_BOUNTY_HUNT_TIMER_PER_EXTRA_BOSS
		added = TRUE
	if(!added)
		return
	progress_required = length(boss_refs)
	if(!is_directive)
		reward_amount = calculate_reward(reward_origin_turf, reward_target_turf)
	quest_scroll?.update_quest_text()

/datum/quest/kill/notorious_bounty/proc/spawn_goons(obj/effect/landmark/quest_spawner/landmark, budget, cap, immediate = FALSE)
	var/list/roster = faction.backfill_mob_types || faction.mob_types
	if(!length(affordable_roster(budget * NOTORIOUS_BOUNTY_GOON_MAX_OVERSHOOT, roster)))
		return
	var/saved_budget = tp_budget
	var/saved_extras = fellowship_extras
	tp_budget = budget
	fellowship_extras = 0
	goon_roster = roster
	var/list/to_spawn = compose_warband()
	goon_roster = null
	tp_budget = saved_budget
	fellowship_extras = saved_extras
	if(length(to_spawn) > cap)
		to_spawn.Cut(cap + 1)
	for(var/goon_type in to_spawn)
		spawn_goon(landmark, goon_type, immediate ? null : /obj/effect/quest_spawn)

/datum/quest/kill/notorious_bounty/proc/spawn_reinforcements(unfilled)
	var/obj/effect/landmark/quest_spawner/landmark = pending_landmark_ref?.resolve()
	if(QDELETED(landmark) || unfilled <= 0)
		return
	var/solo = fellowship_extras <= 0
	var/share = unfilled / max(1, length(boss_refs))
	var/budget = round((solo ? NOTORIOUS_BOUNTY_REINFORCE_TP_SOLO : NOTORIOUS_BOUNTY_REINFORCE_TP) * share)
	var/cap = max(1, round((solo ? NOTORIOUS_BOUNTY_REINFORCE_CAP_SOLO : NOTORIOUS_BOUNTY_REINFORCE_CAP) * share))
	spawn_goons(landmark, budget, cap, immediate = TRUE)
	var/npc_bonus = is_directive ? 0 : round((solo ? NOTORIOUS_BOUNTY_NPC_BONUS_SOLO : NOTORIOUS_BOUNTY_NPC_BONUS) * unfilled * takeover_bonus_mult * bonus_pay_mult())
	reward_amount += npc_bonus
	quest_scroll?.update_quest_text()
	announce_to_bearer("<b>The [quarry_noun]'s [gang_noun] arrives.</b>[npc_bonus ? " The reward for [boss_name] grows by [npc_bonus] mammon." : ""]")

/datum/quest/kill/notorious_bounty/proc/spawn_lieutenant_goons(unfilled)
	var/obj/effect/landmark/quest_spawner/landmark = pending_landmark_ref?.resolve()
	if(QDELETED(landmark) || unfilled <= 0)
		return
	spawn_goons(landmark, NOTORIOUS_BOUNTY_LIEUTENANT_GOON_TP * unfilled, NOTORIOUS_BOUNTY_LIEUTENANT_GOON_CAP * unfilled, immediate = TRUE)

/datum/quest/kill/notorious_bounty/proc/preserve_boss_corpse(datum/weakref/boss_ref)
	var/mob/living/M = boss_ref?.resolve()
	if(QDELETED(M))
		return
	REMOVE_TRAIT(M, TRAIT_DUSTABLE, TRAIT_GENERIC)
	REMOVE_TRAIT(M, TRAIT_DUST_DELETE_GEAR, TRAIT_GENERIC)
	REMOVE_TRAIT(M, TRAIT_DUST_LEAVE_HEAD, TRAIT_GENERIC)

/datum/quest/kill/notorious_bounty/proc/get_takeover_question()
	var/leader = boss_name || "a notorious [quarry_noun]"
	var/list/others = list()
	var/list/lieutenants = list()
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		var/mob/living/outlaw = combatant.parent
		if(combatant.lieutenant)
			lieutenants += name_with_class(outlaw.real_name, outlaw)
		else if(combatant.combatant_name != boss_name)
			others += name_with_class(combatant.combatant_name, outlaw)
		else
			others.Insert(1, name_with_class(leader, outlaw))
	. = "Would you like to join as the [target_title], [leader], who is being hunted by [describe_hunters()]?"
	var/list/roster = list()
	if(length(others))
		roster += "[capitalize(quarry_noun)]s: [others.Join(", ")]"
	if(length(lieutenants))
		roster += "Lieutenants: [lieutenants.Join(", ")]"
	var/list/party = get_hunting_party()
	if(length(party) > 1)
		var/list/hunters = list()
		for(var/mob/living/hunter as anything in party)
			var/class = hunter.get_full_class_title()
			hunters += class ? "[hunter.real_name] ([class])" : hunter.real_name
		roster += "Hunters: [hunters.Join(", ")]"
	if(length(roster))
		. += "<br><span style='font-size:0.65em'>[roster.Join("<br>")]</span>"

/datum/quest/kill/notorious_bounty/proc/name_with_class(shown_name, mob/living/outlaw)
	var/datum/npc_archetype/archetype = get_npc_part(outlaw.npc_archetype)
	if(isanimal(outlaw))
		return "[shown_name] ([initial(outlaw.name)])"
	var/class_name = archetype?.name || outlaw.advjob
	if(!class_name)
		return shown_name
	return "[shown_name] ([class_name])"

/datum/quest/kill/notorious_bounty/proc/describe_hunters()
	var/mob/living/bearer = quest_receiver_reference?.resolve()
	if(!bearer)
		return "bounty hunters"
	var/mob/living/party_leader = bearer.current_fellowship?.get_leader()
	var/mob/living/named = party_leader || bearer
	var/class = named.get_full_class_title()
	. = class ? "[named.real_name] ([class])" : named.real_name
	if(party_leader)
		. = "a fellowship led by [.]"

/datum/quest/kill/notorious_bounty/proc/offer_boss_control()
	if(takeover_polled || complete || failed)
		return
	takeover_polled = TRUE
	parley_active = offers_takeover
	var/list/candidates = !offers_takeover ? list() : pollGhostCandidates(get_takeover_question(), ROLE_NOTORIOUS_BOUNTY, null, null, NOTORIOUS_BOUNTY_POLL_TIME, POLL_IGNORE_NOTORIOUS_BOUNTY, poll_width = NOTORIOUS_BOUNTY_POLL_WIDTH, poll_height = NOTORIOUS_BOUNTY_POLL_HEIGHT)
	if(complete || failed)
		return
	takeover_resolved = TRUE
	// Only true dead mobs (observers, lobby) - a spirit's key belongs to a body elsewhere.
	var/list/eligible = list()
	for(var/mob/dead/M in candidates)
		if(M.key)
			eligible += M
	var/open_slots = 0
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		var/mob/living/outlaw = combatant.parent
		if(outlaw.stat != DEAD && !outlaw.client)
			open_slots++
	var/contested = length(eligible) > open_slots
	var/list/roll_entries = list()
	for(var/mob/dead/M as anything in eligible)
		roll_entries[M.ckey] = "plays [GLOB.notorious_plays[M.ckey] || 0], tokens [GLOB.notorious_roll_tokens[M.ckey] || 0], weight [get_ghost_roll_weight(M.ckey)]"
	var/list/roll_winners = list()
	var/unfilled = 0
	var/unfilled_lieutenants = 0
	var/taken = FALSE
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		var/mob/living/outlaw = combatant.parent
		if(outlaw.stat == DEAD || outlaw.client)
			continue
		if(!length(eligible))
			if(combatant.lieutenant)
				unfilled_lieutenants++
			else
				unfilled++
			continue
		var/mob/dead/chosen = pick_ghost_roll_winner(eligible, contested, NOTORIOUS_BOUNTY_ROLL_LABEL)
		roll_winners[chosen.ckey] = combatant.lieutenant ? "lieutenant" : "boss"
		hand_over_boss(combatant, chosen)
		taken = TRUE
	if(taken)
		award_ghost_roll_tokens(eligible, NOTORIOUS_BOUNTY_ROLL_LABEL)
		start_ground()
		log_takeover()
		if(parley_active)
			announce_to_party("<b>The [quarry_noun]'s allies will not attack, for now.</b> Talking will not end the contract. Fight to the death!")
	else
		end_parley()
	if(length(roll_entries))
		log_takeover_roll(roll_entries, roll_winners, open_slots, contested)
	spawn_reinforcements(unfilled)
	spawn_lieutenant_goons(unfilled_lieutenants)
	quest_scroll?.update_quest_text()
	if(offers_takeover)
		notify_spectators()

/proc/get_ghost_roll_weight(ckey)
	var/list/token_weights = ROLL_TOKEN_WEIGHTS
	var/list/replay_weights = NOTORIOUS_BOUNTY_REPLAY_WEIGHTS
	var/tokens = clamp(GLOB.notorious_roll_tokens[ckey] || 0, 0, MAX_ROLL_TOKENS)
	var/plays = min(GLOB.notorious_plays[ckey] || 0, length(replay_weights) - 1)
	return token_weights[tokens + 1] * replay_weights[plays + 1]

/proc/pick_ghost_roll_winner(list/eligible, contested, label)
	var/list/pool = list()
	for(var/mob/dead/M as anything in eligible)
		pool[M] = get_ghost_roll_weight(M.ckey)
	var/mob/dead/winner = pickweight(pool)
	eligible -= winner
	if(contested)
		var/spent = GLOB.notorious_roll_tokens[winner.ckey]
		GLOB.notorious_roll_tokens -= winner.ckey
		to_chat(winner, span_notice("I won the roll for [label].[spent ? " Tokens spent." : ""]"))
	return winner

/proc/award_ghost_roll_tokens(list/losers, label)
	for(var/mob/dead/M as anything in losers)
		var/tokens = min((GLOB.notorious_roll_tokens[M.ckey] || 0) + 1, MAX_ROLL_TOKENS)
		GLOB.notorious_roll_tokens[M.ckey] = tokens
		to_chat(M, span_notice("I lost the roll for [label]. I now have [tokens] roll token\s for this round."))

/datum/quest/kill/notorious_bounty/proc/log_takeover_roll(list/roll_entries, list/roll_winners, open_slots, contested)
	var/list/results = list()
	for(var/ckey in roll_entries)
		var/outcome = roll_winners[ckey] ? "won [roll_winners[ckey]]" : "lost, tokens now [GLOB.notorious_roll_tokens[ckey] || 0]"
		results += "[ckey] ([roll_entries[ckey]]) [outcome]"
	log_game("NOTORIOUS ROLL: [quest_type] '[boss_name]' ([region]), [open_slots] open slot\s, [contested ? "contested" : "uncontested"]: [jointext(results, "; ")]")

/datum/quest/kill/notorious_bounty/proc/hand_over_boss(datum/component/notorious_combatant/combatant, mob/dead/chosen)
	combatant.take_control(chosen)
	var/player_bonus = NOTORIOUS_BOUNTY_LIEUTENANT_BONUS * lieutenant_bonus_mult()
	if(!combatant.lieutenant)
		player_bonus = fellowship_extras <= 0 ? NOTORIOUS_BOUNTY_PLAYER_BONUS_SOLO : (player_bosses ? NOTORIOUS_BOUNTY_PLAYER_BONUS_EXTRA : NOTORIOUS_BOUNTY_PLAYER_BONUS)
		player_bosses++
	player_bonus = is_directive ? 0 : round(player_bonus * takeover_bonus_mult * ghost_bonus_mult * bonus_pay_mult())
	reward_amount += player_bonus
	announce_to_bearer("<b>[combatant.combatant_name] has been warned of you.</b>[player_bonus ? " The reward rises by [player_bonus] mammon." : ""]")
	gather_gang_fellowship()

/datum/quest/kill/notorious_bounty/proc/gather_gang_fellowship()
	var/list/players = list()
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		var/mob/living/outlaw = combatant.parent
		if(outlaw.client && outlaw.stat != DEAD && !outlaw.current_fellowship)
			players += outlaw
	var/datum/fellowship/gang = gang_fellowship_ref?.resolve()
	if(!gang)
		if(length(players) < 2)
			return
		gang = new(players[1], gang_fellowship_name())
		gang_fellowship_ref = WEAKREF(gang)
	for(var/mob/living/outlaw as anything in players)
		gang.add_member(outlaw)
		gang.introduce_member(outlaw)
		for(var/datum/action/cooldown/spell/spell in outlaw.actions)
			spell.set_fellowship_snap(TRUE)

/datum/quest/kill/notorious_bounty/proc/gang_fellowship_name()
	var/base = "[boss_name || capitalize(quarry_noun)]'s Gang"
	. = base
	var/suffix = 1
	while(!fellowship_name_available(.))
		suffix++
		. = "[base] [suffix]"

/datum/quest/kill/notorious_bounty/proc/disband_gang_fellowship()
	var/datum/fellowship/gang = gang_fellowship_ref?.resolve()
	gang_fellowship_ref = null
	gang?.disband(reason = "auto")

/datum/quest/kill/notorious_bounty/proc/log_takeover()
	var/list/outlaws = list()
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		var/mob/living/outlaw = combatant.parent
		if(outlaw.client)
			outlaws += "[key_name_admin(outlaw)] as [combatant.combatant_name][combatant.lieutenant ? " (lieutenant)" : ""]"
	var/list/hunters = list()
	for(var/mob/living/M as anything in get_hunting_party())
		hunters += key_name_admin(M)
	message_admins("[quest_type] '[boss_name]' at [ADMIN_COORDJMP(leash_origin)] ([region]) was taken over. Outlaws: [english_list(outlaws, nothing_text = "none")]. Hunters: [english_list(hunters, nothing_text = "none")].")

/datum/quest/kill/notorious_bounty/proc/notify_spectators()
	var/list/bosses = living_bosses()
	if(!length(bosses))
		return
	var/mob/living/boss = bosses[1]
	var/area_name = get_area_name(boss, TRUE)
	notify_ghosts("Bounty hunters have found [boss_name || "a notorious [quarry_noun]"][area_name ? " in [area_name]" : ""].", source = boss, action = NOTIFY_ORBIT, header = "Notorious or Infamous Bounty", ignore_key = POLL_IGNORE_NOTORIOUS_BOUNTY)

/datum/quest/kill/notorious_bounty/holds_fire_on(mob/living/target)
	return parley_active && is_party_member(target)

/datum/quest/kill/notorious_bounty/on_gang_attacked(mob/living/attacker)
	if(parley_active && is_party_member(attacker))
		INVOKE_ASYNC(src, PROC_REF(end_parley), attacker)

/datum/quest/kill/notorious_bounty/proc/is_gang_member(mob/living/M)
	var/datum/weakref/W = WEAKREF(M)
	return (W in boss_refs) || (W in lieutenant_refs) || (W in goon_refs)

/datum/quest/kill/notorious_bounty/proc/parley_tick()
	if(!parley_active)
		return
	var/has_player = FALSE
	var/has_met = FALSE
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		var/mob/living/outlaw = combatant.parent
		if(!outlaw.key || outlaw.stat == DEAD)
			continue
		has_player = TRUE
		if(hunter_in_range(outlaw))
			has_met = TRUE
	if(!has_player)
		end_parley()
		return
	if(has_met && !parley_timer_id)
		parley_timer_id = addtimer(CALLBACK(src, PROC_REF(end_parley)), NOTORIOUS_BOUNTY_PARLEY_TIME, TIMER_STOPPABLE)
		for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
			var/mob/living/outlaw = combatant.parent
			outlaw.start_escalate_timer(NOTORIOUS_BOUNTY_PARLEY_TIME)

/datum/quest/kill/notorious_bounty/proc/stop_parley()
	parley_active = FALSE
	if(parley_timer_id)
		deltimer(parley_timer_id)
		parley_timer_id = null
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		var/mob/living/outlaw = combatant.parent
		outlaw.revoke_escalate()

/datum/quest/kill/notorious_bounty/proc/end_parley(mob/living/instigator)
	if(!parley_active)
		return
	stop_parley()
	for(var/datum/weakref/W as anything in boss_refs + lieutenant_refs + goon_refs)
		var/mob/living/M = W.resolve()
		if(QDELETED(M) || M.stat != CONSCIOUS)
			continue
		M.ai_controller?.wake_for_combat()
		if(ground_active)
			M.shout_battlecry(instigator)
	if(!ground_active)
		return
	log_game("NOTORIOUS PARLEY: [quest_type] '[boss_name]' ([region]) ended by [instigator ? key_name(instigator) : "time or the loss of its players"].")
	var/message = span_userdanger("No more parleying! Time to fight!")
	for(var/mob/living/M as anything in get_hunting_party())
		to_chat(M, message)
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		to_chat(combatant.parent, message)

/datum/quest/kill/notorious_bounty/proc/start_ground()
	if(ground_active || !leash_origin)
		return
	ground_active = TRUE
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		watch_fighter(combatant.parent)
	INVOKE_ASYNC(src, PROC_REF(build_border))
	ground_tick_id = addtimer(CALLBACK(src, PROC_REF(ground_tick)), NOTORIOUS_BOUNTY_GROUND_TICK, TIMER_STOPPABLE | TIMER_LOOP | TIMER_DELETE_ME)
	ground_tick()

/datum/quest/kill/notorious_bounty/proc/end_ground()
	stop_parley()
	disband_gang_fellowship()
	if(!ground_active)
		return
	ground_active = FALSE
	if(ground_tick_id)
		deltimer(ground_tick_id)
		ground_tick_id = null
	clear_border()
	engaged_hunters.Cut()
	for(var/datum/weakref/W as anything in outside_warned)
		var/mob/living/M = W.resolve()
		if(!QDELETED(M))
			M.remove_status_effect(/datum/status_effect/debuff/notorious_fleeing)
	time_outside.Cut()
	outside_warned.Cut()
	interference_strikes.Cut()
	interference_struck_at.Cut()
	interference_hunted_warned.Cut()
	interference_waves.Cut()
	interference_drawn.Cut()
	for(var/side in self_defense_until)
		self_defense_until[side] = list()
		side_struck_at[side] = list()
	for(var/datum/weakref/W as anything in watched_bystanders.Copy())
		unwatch_bystander(W)
	for(var/datum/weakref/W as anything in interference_forces.Copy())
		despawn_interference_force(W)
	interference_assailants.Cut()
	if(interference_targetting)
		interference_targetting.marks.Cut()
	for(var/datum/weakref/W as anything in watched_fighters)
		var/mob/living/M = W.resolve()
		if(QDELETED(M))
			continue
		UnregisterSignal(M, list(COMSIG_ATOM_WAS_ATTACKED, COMSIG_CARBON_REMOVE_LIMB, COMSIG_MOB_ORGAN_REMOVED))
		M.release_attack_relay()
		REMOVE_TRAIT(M, TRAIT_FORCED_ORBITABLE, REF(src))
		eject_hidden_orbiters(M)
	watched_fighters.Cut()

/datum/quest/kill/notorious_bounty/get_border_viewers()
	var/list/viewers = list()
	for(var/mob/living/M as anything in get_hunting_party())
		if(M.client && !(WEAKREF(M) in fled_hunters))
			viewers |= M.client
	for(var/datum/weakref/W as anything in engaged_hunters)
		var/mob/living/M = W.resolve()
		if(M?.client)
			viewers |= M.client
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		var/mob/living/outlaw = combatant.parent
		if(outlaw.client)
			viewers |= outlaw.client
	return viewers

/datum/quest/kill/notorious_bounty/proc/ground_tick()
	sync_border()
	assign_guards()
	update_interference_forces()
	engage_hunters()
	watch_bystanders()
	parley_tick()
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		var/mob/living/outlaw = combatant.parent
		if(!outlaw.key || !tick_outside(outlaw))
			continue
		outlaw_fled(combatant)
		if(!ground_active)
			return
	for(var/datum/weakref/W as anything in engaged_hunters.Copy())
		var/mob/living/M = W.resolve()
		if(QDELETED(M) || !tick_outside(M))
			continue
		hunter_fled(M)
		if(!ground_active)
			return
	if(!complete && !failed)
		check_party_wipe()
		check_gang_beaten()

/datum/quest/kill/notorious_bounty/proc/assign_guards()
	var/list/leaders = list()
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		var/mob/living/outlaw = combatant.parent
		if(outlaw.key && outlaw.stat != DEAD)
			leaders[outlaw] = 0
	var/list/unguarded = list()
	for(var/datum/weakref/W as anything in goon_refs)
		var/mob/living/M = W.resolve()
		if(QDELETED(M) || M.stat == DEAD || M.key || !M.ai_controller)
			continue
		var/datum/component/npc_guard/guard = M.GetComponent(/datum/component/npc_guard)
		if(guard && (guard.leader in leaders))
			leaders[guard.leader]++
			continue
		if(guard)
			qdel(guard)
		unguarded += M
	if(!length(leaders))
		return
	for(var/mob/living/M as anything in unguarded)
		var/datum/weakref/lieutenant_ref = escort_lieutenants[WEAKREF(M)]
		var/mob/living/leader = lieutenant_ref?.resolve()
		if(!(leader in leaders))
			leader = null
			for(var/mob/living/candidate as anything in leaders)
				if(!leader || leaders[candidate] < leaders[leader])
					leader = candidate
		leaders[leader]++
		M.AddComponent(/datum/component/npc_guard, leader)

/datum/quest/kill/notorious_bounty/proc/engage_hunters()
	for(var/mob/living/M as anything in get_hunting_party())
		var/datum/weakref/W = WEAKREF(M)
		if(M.stat == DEAD || (W in engaged_hunters) || (W in fled_hunters) || !in_ground(M))
			continue
		engaged_hunters += W
		fought_hunters |= W
		record_contract_participant(src, M.ckey)
		watch_fighter(M)
		RegisterSignal(M, COMSIG_CARBON_REMOVE_LIMB, PROC_REF(on_hunter_lost_limb))
		RegisterSignal(M, COMSIG_MOB_ORGAN_REMOVED, PROC_REF(on_hunter_lost_organ))
		to_chat(M, span_warning("You have entered the battleground. You can leave it for [NOTORIOUS_BOUNTY_FLEE_TIME / (1 SECONDS)] seconds in total before you count as having fled. [NOTORIOUS_BOUNTY_FLEE_REFILL_LINE]"))

/datum/quest/kill/notorious_bounty/proc/outlaw_fled(datum/component/notorious_combatant/combatant)
	var/mob/living/outlaw = combatant.parent
	var/fled_name = combatant.combatant_name || outlaw.real_name
	var/turf/outlaw_turf = get_turf(outlaw)
	message_admins("[key_name_admin(outlaw)] fled the battleground of [quest_type] '[boss_name]' as [fled_name] at [ADMIN_COORDJMP(outlaw_turf)] ([region]) and was despawned.")
	announce_to_party("<b>[fled_name] has fled the fight.</b>")
	combatant.flee()

/datum/quest/kill/notorious_bounty/proc/hunter_fled(mob/living/M)
	var/datum/weakref/W = WEAKREF(M)
	engaged_hunters -= W
	fled_hunters += W
	REMOVE_TRAIT(M, TRAIT_FORCED_ORBITABLE, REF(src))
	eject_hidden_orbiters(M)
	M.remove_status_effect(/datum/status_effect/debuff/notorious_fleeing)
	var/lost = 0
	if(W in fellowship_roster)
		lost = round(reward_amount / length(fellowship_roster))
		reward_amount -= lost
		fellowship_roster -= W
		quest_scroll?.update_quest_text()
	for(var/mob/living/P as anything in get_hunting_party() | M)
		to_chat(P, span_notice("<b>[M.real_name] has fled the fight.</b>[lost ? " The reward drops by [lost] mammon." : ""]"))
	var/turf/hunter_turf = get_turf(M)
	message_admins("[key_name_admin(M)] fled the battleground of [quest_type] '[boss_name]' at [ADMIN_COORDJMP(hunter_turf)] ([region]). The reward drops by [lost] mammon to [reward_amount].")
	if(length(get_engaged_hunters()))
		return
	party_fled = TRUE
	hunt_engaged = TRUE
	fail_hunt("<b>The bounty hunters have fled.</b> The scroll crumbles to ash.")

/datum/quest/kill/notorious_bounty/is_reward_barred(mob/living/M)
	return M && (WEAKREF(M) in fled_hunters)

/datum/quest/kill/notorious_bounty/proc/watch_fighter(mob/living/M)
	var/datum/weakref/W = WEAKREF(M)
	if(W in watched_fighters)
		return
	unwatch_bystander(W)
	watched_fighters += W
	ADD_TRAIT(M, TRAIT_FORCED_ORBITABLE, REF(src))
	M.request_attack_relay()
	RegisterSignal(M, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(on_fighter_attacked))

/datum/quest/kill/notorious_bounty/proc/watch_bystanders()
	for(var/datum/weakref/W as anything in watched_bystanders.Copy())
		var/mob/living/M = W.resolve()
		if(QDELETED(M) || !M.client || !in_ground(M) || is_contract_party(M))
			unwatch_bystander(W)
	for(var/mob/living/M in GLOB.player_list)
		var/datum/weakref/W = WEAKREF(M)
		if((W in watched_bystanders) || !in_ground(M) || is_contract_party(M))
			continue
		watched_bystanders += W
		M.request_attack_relay()
		RegisterSignal(M, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(on_bystander_attacked))

/datum/quest/kill/notorious_bounty/proc/unwatch_bystander(datum/weakref/W)
	if(!(W in watched_bystanders))
		return
	watched_bystanders -= W
	var/mob/living/M = W.resolve()
	if(QDELETED(M))
		return
	UnregisterSignal(M, COMSIG_ATOM_WAS_ATTACKED)
	M.release_attack_relay()

/datum/quest/kill/notorious_bounty/proc/on_bystander_attacked(mob/living/victim, atom/attacker, damage)
	SIGNAL_HANDLER
	var/datum/weakref/attacker_ref = WEAKREF(attacker)
	var/side
	if((attacker_ref in boss_refs) || (attacker_ref in lieutenant_refs))
		side = NOTORIOUS_BOUNTY_SIDE_OUTLAWS
	else if(attacker_ref in engaged_hunters)
		side = NOTORIOUS_BOUNTY_SIDE_HUNTERS
	else
		return
	var/datum/weakref/W = WEAKREF(victim)
	var/list/struck_at = side_struck_at[side]
	if((W in struck_at) && world.time - struck_at[W] < NOTORIOUS_BOUNTY_SELF_DEFENSE_TIME)
		return
	self_defense_until[side][W] = world.time + NOTORIOUS_BOUNTY_SELF_DEFENSE_TIME

/datum/quest/kill/notorious_bounty/proc/on_fighter_attacked(mob/living/victim, atom/attacker, damage)
	SIGNAL_HANDLER
	var/mob/living/intruder = attacker
	if(parley_active && istype(intruder) && is_gang_member(intruder) && is_party_member(victim))
		INVOKE_ASYNC(src, PROC_REF(end_parley), intruder)
	if(!ground_active || !istype(intruder) || !intruder.client || intruder == victim)
		return
	if(is_contract_party(intruder))
		return
	if((WEAKREF(victim) in fled_hunters) || !in_ground(victim))
		return
	var/datum/weakref/W = WEAKREF(intruder)
	if(W in interference_forces)
		return
	var/struck_outlaws = !!victim.GetComponent(/datum/component/notorious_combatant)
	var/side = struck_outlaws ? NOTORIOUS_BOUNTY_SIDE_OUTLAWS : NOTORIOUS_BOUNTY_SIDE_HUNTERS
	if(world.time < self_defense_until[side][W])
		return
	side_struck_at[side][W] = world.time
	var/datum/weakref/active_force = side_force_refs[side]
	if(!active_force && side_forces_drawn[side] >= NOTORIOUS_BOUNTY_INTERFERENCE_MAX_FORCES)
		return
	if(victim.has_flaw(/datum/charflaw/hunted))
		if(!(W in interference_hunted_warned))
			interference_hunted_warned += W
			to_chat(intruder, span_warning("You're interfering in a Notorious or Infamous Contract, but the target is HUNTED. No reinforcements will appear so long as you only attack them."))
		return
	if((W in interference_struck_at) && world.time - interference_struck_at[W] < NOTORIOUS_BOUNTY_INTERFERENCE_STRIKE_GAP)
		return
	interference_struck_at[W] = world.time
	interference_strikes[W]++
	if(interference_strikes[W] < NOTORIOUS_BOUNTY_INTERFERENCE_STRIKES)
		to_chat(intruder, span_userdanger("You are interfering with a [quest_type] contract. Attack again and reinforcements will be sent after you."))
		return
	if(active_force)
		LAZYINITLIST(force_joined[active_force])
		force_joined[active_force] |= W
		interference_assailants |= W
		interference_targetting.marks |= W
		return
	INVOKE_ASYNC(src, PROC_REF(spawn_interference_force), intruder, struck_outlaws, victim)

/datum/quest/kill/notorious_bounty/proc/is_contract_party(mob/living/M)
	if(M.GetComponent(/datum/component/notorious_combatant) || HAS_TRAIT(M, TRAIT_CONTRACT_SPAWNED))
		return TRUE
	var/datum/weakref/W = WEAKREF(M)
	return (W in engaged_hunters) || (W in fled_hunters) || (M in get_hunting_party())

/datum/quest/kill/notorious_bounty/proc/pick_interference_force(struck_outlaws, wave)
	. = list()
	var/budget = round(interference_tp * (1 + NOTORIOUS_BOUNTY_INTERFERENCE_ESCALATION * wave))
	var/list/roster = interference_levy_types
	if(struck_outlaws && faction)
		roster = faction.mob_types
		var/list/supports = interference_draws_supports ? affordable_roster(budget, faction.get_playable_infamous_support_types()) : null
		if(length(supports))
			var/support = pickweight(pursuit_biased_pool(supports))
			. += support
			budget -= max(initial_threat_point(support), 1)
	while(length(.) < NOTORIOUS_BOUNTY_INTERFERENCE_CAP)
		var/list/affordable = affordable_roster(budget, roster)
		if(!length(affordable))
			return
		var/picked = pickweight(pursuit_biased_pool(threat_biased_pool(affordable)))
		. += picked
		budget -= max(initial_threat_point(picked), 1)

/datum/quest/kill/notorious_bounty/proc/pursuit_biased_pool(list/roster)
	. = list()
	for(var/path in roster)
		var/weight = roster[path]
		if(is_ranged_mob_type(path) || is_caster_mob_type(path))
			weight *= NOTORIOUS_BOUNTY_INTERFERENCE_RANGED_BIAS
		if(is_fast_mob_type(path))
			weight *= NOTORIOUS_BOUNTY_INTERFERENCE_FAST_BIAS
		.[path] = weight

/datum/quest/kill/notorious_bounty/proc/spawn_interference_force(mob/living/intruder, struck_outlaws, mob/living/victim)
	if(!ground_active || QDELETED(intruder))
		return
	var/datum/weakref/intruder_ref = WEAKREF(intruder)
	if(intruder_ref in interference_forces)
		return
	var/side = struck_outlaws ? NOTORIOUS_BOUNTY_SIDE_OUTLAWS : NOTORIOUS_BOUNTY_SIDE_HUNTERS
	if(side_force_refs[side] || side_forces_drawn[side] >= NOTORIOUS_BOUNTY_INTERFERENCE_MAX_FORCES)
		return
	var/list/spots = list()
	for(var/turf/open/T in view(NOTORIOUS_BOUNTY_INTERFERENCE_SPAWN_RANGE, intruder))
		if(!istype(T, /turf/open/transparent/openspace) && !is_blocked_turf(T, TRUE))
			spots += T
	if(!length(spots))
		return
	var/datum/weakref/victim_ref = WEAKREF(victim)
	interference_drawn[victim_ref]++
	message_admins("[key_name_admin(intruder)] drew an interference force in [quest_type] '[boss_name]' for attacking the [struck_outlaws ? quarry_noun : "hunter"] [key_name_admin(victim)], who has now drawn [interference_drawn[victim_ref]] this contract.")
	if(!interference_targetting)
		interference_targetting = new
	interference_targetting.marks |= intruder_ref
	var/list/force = list()
	interference_forces[intruder_ref] = force
	side_force_refs[side] = intruder_ref
	side_forces_drawn[side]++
	var/wave = interference_waves[intruder_ref] || 0
	interference_waves[intruder_ref] = wave + 1
	for(var/path in pick_interference_force(struck_outlaws, wave))
		var/mob/living/M = new path(pick(spots))
		M.npc_tactics = NPC_TACTICS_ELITE
		ADD_TRAIT(M, TRAIT_NPC_STEEL_KIT, CONTRACT_SPAWN_TRAIT)
		if(struck_outlaws)
			M.faction |= "quest"
			if(faction.faction_tag)
				M.faction |= faction.faction_tag
			ADD_TRAIT(M, TRAIT_CONTRACT_HOSTILE, CONTRACT_SPAWN_TRAIT)
		else
			M.faction = list("quest")
		M.mark_contract_spawned()
		RegisterSignal(M, COMSIG_AI_BLACKBOARD_KEY_SET(BB_BASIC_MOB_CURRENT_TARGET), PROC_REF(on_force_target_set))
		M.request_attack_relay()
		RegisterSignal(M, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(on_force_attacked))
		RegisterSignal(M, COMSIG_LIVING_DEATH, PROC_REF(on_force_death))
		grant_darkvision(M)
		M.add_filter(NOTORIOUS_BOUNTY_INTERFERENCE_FILTER, 2, list("type" = "outline", "color" = struck_outlaws ? NOTORIOUS_BOUNTY_INTERFERENCE_COLOR_OUTLAW : NOTORIOUS_BOUNTY_INTERFERENCE_COLOR_LEVY, "size" = 1))
		force += WEAKREF(M)
	if(!length(force))
		despawn_interference_force(intruder_ref)
		return
	update_interference_forces()

/datum/quest/kill/notorious_bounty/proc/update_interference_forces()
	for(var/datum/weakref/intruder_ref as anything in interference_forces.Copy())
		var/mob/living/intruder = intruder_ref.resolve()
		if(QDELETED(intruder) || intruder.stat == DEAD || is_contract_party(intruder))
			despawn_interference_force(intruder_ref)
			continue
		var/list/force = interference_forces[intruder_ref]
		var/list/quarries = get_force_quarries(intruder_ref)
		var/standing = 0
		for(var/datum/weakref/W as anything in force)
			var/mob/living/M = W.resolve()
			if(QDELETED(M) || M.stat != CONSCIOUS)
				continue
			standing++
			if(!istype(M.ai_controller))
				continue
			var/mob/living/quarry = quarries[(standing - 1) % length(quarries) + 1]
			if(M.ai_controller.blackboard[BB_TARGETTING_DATUM] != interference_targetting)
				M.ai_controller.set_blackboard_key(BB_TARGETTING_DATUM, interference_targetting)
			if(M.ai_controller.blackboard[BB_PURSUIT_TARGET] != quarry)
				M.ai_controller.set_blackboard_key(BB_PURSUIT_TARGET, quarry)
			var/atom/current_target = M.ai_controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
			if(!current_target)
				M.ai_controller.remember_target_at(quarry)
				M.ai_controller.search_for_target(quarry)
			else if(current_target == quarry)
				M.ai_controller.remember_target_at(quarry)
			var/datum/component/ai_aggro_system/aggro = M.GetComponent(/datum/component/ai_aggro_system)
			if(!aggro)
				continue
			var/list/aggro_table = M.ai_controller.blackboard[BB_MOB_AGGRO_TABLE]
			for(var/mob/threat_mob as anything in aggro_table?.Copy())
				if(!(WEAKREF(threat_mob) in interference_targetting.marks))
					aggro.forget_threat(threat_mob)
			aggro.add_threat_to_mob_capped(quarry, AGGRO_THREAT_CAP, AGGRO_THREAT_CAP)
		if(length(force) && !standing)
			despawn_interference_force(intruder_ref)
	for(var/datum/weakref/W as anything in interference_assailants.Copy())
		var/mob/living/assailant = W.resolve()
		if(length(interference_forces) && !QDELETED(assailant) && assailant.stat != DEAD && !is_contract_party(assailant))
			continue
		interference_assailants -= W
		if(!(W in interference_forces))
			interference_targetting?.marks -= W

/datum/quest/kill/notorious_bounty/proc/on_force_attacked(mob/living/victim, atom/attacker, damage)
	SIGNAL_HANDLER
	var/mob/living/assailant = attacker
	if(!istype(assailant) || assailant == victim || assailant.stat == DEAD || is_contract_party(assailant))
		return
	var/datum/weakref/W = WEAKREF(assailant)
	interference_assailants |= W
	interference_targetting?.marks |= W

/datum/quest/kill/notorious_bounty/proc/on_force_death(mob/living/source, gibbed)
	SIGNAL_HANDLER
	source.remove_filter(NOTORIOUS_BOUNTY_INTERFERENCE_FILTER)

/datum/quest/kill/notorious_bounty/proc/on_force_target_set(mob/living/source)
	SIGNAL_HANDLER
	var/atom/target = source.ai_controller?.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(!target)
		return
	if(!(WEAKREF(target) in interference_targetting?.marks) || (isliving(target) && is_contract_party(target)))
		source.ai_controller.clear_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET)

/datum/quest/kill/notorious_bounty/proc/get_force_quarries(datum/weakref/intruder_ref)
	var/mob/living/intruder = intruder_ref.resolve()
	. = list()
	if(intruder.stat == CONSCIOUS)
		. += intruder
	for(var/datum/weakref/W as anything in force_joined[intruder_ref])
		var/mob/living/M = W.resolve()
		if(!QDELETED(M) && M.stat == CONSCIOUS && !is_contract_party(M))
			. += M
	if(!length(.))
		. += intruder

/datum/quest/kill/notorious_bounty/proc/despawn_interference_force(datum/weakref/intruder_ref)
	for(var/side in side_force_refs.Copy())
		if(side_force_refs[side] == intruder_ref)
			side_force_refs -= side
	force_joined -= intruder_ref
	for(var/datum/weakref/W as anything in interference_forces[intruder_ref])
		var/mob/living/M = W.resolve()
		if(QDELETED(M) || M.stat == DEAD)
			continue
		qdel(M)
	interference_forces -= intruder_ref
	if(!(intruder_ref in interference_assailants))
		interference_targetting?.marks -= intruder_ref

/datum/quest/kill/notorious_bounty/proc/release_bosses()
	for(var/datum/component/notorious_combatant/combatant as anything in get_combatants())
		combatant.release()

/datum/quest/kill/notorious_bounty/proc/get_hunting_party()
	var/list/party = list()
	var/mob/living/bearer = quest_receiver_reference?.resolve()
	if(!QDELETED(bearer))
		party |= bearer
	var/datum/fellowship/F = fellowship_ref?.resolve()
	if(!F && bearer?.current_fellowship)
		F = bearer.current_fellowship
		fellowship_ref = WEAKREF(F)
	if(F)
		for(var/mob/living/M as anything in F.get_members())
			if(QDELETED(M))
				continue
			var/datum/weakref/W = WEAKREF(M)
			if((W in fellowship_roster) || (W in fled_hunters))
				party |= M
	return party

/datum/quest/kill/notorious_bounty/is_party_member(mob/living/M)
	var/datum/weakref/W = WEAKREF(M)
	return (M in get_hunting_party()) || (W in fellowship_roster) || (W in engaged_hunters)

/datum/quest/kill/notorious_bounty/present_fellowship_members(mob/living/bearer, obj/effect/landmark/quest_spawner/landmark)
	var/list/nearby = ..()
	. = list()
	for(var/mob/living/M as anything in nearby)
		if(M == bearer || (WEAKREF(M) in fellowship_roster))
			. += M

/datum/quest/kill/notorious_bounty/refresh_roster(mob/living/user)
	..()
	fellowship_ref = user.current_fellowship ? WEAKREF(user.current_fellowship) : null

/datum/quest/kill/notorious_bounty/proc/announce_to_party(msg)
	for(var/mob/living/M as anything in get_hunting_party())
		to_chat(M, span_notice(msg))

/datum/quest/kill/notorious_bounty/announce_to_bearer(msg)
	announce_to_party(msg)

/datum/quest/kill/notorious_bounty/proc/whisper_boss_location()
	var/list/bosses = living_bosses()
	if(!length(bosses) || QDELETED(quest_scroll))
		return
	var/mob/living/last_boss = bosses[1]
	var/quarry = length(bosses) > 1 ? "the nearest [quarry_noun]" : (last_boss.real_name || "the [quarry_noun]")
	for(var/mob/living/M as anything in get_hunting_party())
		if(M.stat == DEAD)
			continue
		quest_scroll.update_compass(M)
		var/message = quest_scroll.last_compass_direction
		if(quest_scroll.last_z_level_hint)
			message += " ([quest_scroll.last_z_level_hint])"
		to_chat(M, span_info("The scroll whispers to you: [quarry] is[message]."))

/datum/quest/kill/notorious_bounty/proc/whisper_hunter_location(mob/living/outlaw)
	if(QDELETED(quest_scroll))
		return
	var/list/hunters = list()
	for(var/mob/living/M as anything in get_hunting_party())
		if(M.stat != DEAD && get_turf(M) && !(WEAKREF(M) in fled_hunters))
			hunters += M
	var/mob/living/nearest = get_closest_atom(/mob/living, hunters, outlaw)
	if(!nearest)
		return
	quest_scroll.update_compass(outlaw, get_turf(nearest))
	var/message = quest_scroll.last_compass_direction
	if(quest_scroll.last_z_level_hint)
		message += " ([quest_scroll.last_z_level_hint])"
	to_chat(outlaw, span_info("The nearest bounty hunter:[message]."))

/datum/quest/kill/notorious_bounty/proc/describe_hunting_party()
	var/mob/living/bearer = quest_receiver_reference?.resolve()
	var/list/names = list()
	for(var/mob/living/M as anything in get_hunting_party())
		names += (M == bearer) ? "[M.real_name] (contract holder)" : M.real_name
	if(!length(names))
		return "None of them have shown themselves yet."
	return "They are [english_list(names)]."

/datum/quest/kill/notorious_bounty/proc/despawn_gang()
	for(var/datum/weakref/W as anything in goon_refs)
		var/mob/living/M = W.resolve()
		if(QDELETED(M) || M.stat == DEAD)
			continue
		if(M.client)
			M.ghostize(FALSE)
		qdel(M)
		. = TRUE
	goon_refs.Cut()

/datum/quest/kill/notorious_bounty/proc/check_hunt_engaged()
	if(hunt_engaged)
		return
	for(var/mob/living/boss as anything in living_bosses())
		if(hunter_in_range(boss))
			hunt_engaged = TRUE
			return

/datum/quest/kill/notorious_bounty/proc/hunter_in_range(mob/living/boss)
	var/turf/boss_turf = get_turf(boss)
	if(!boss_turf)
		return FALSE
	for(var/mob/living/M as anything in get_hunting_party())
		var/turf/hunter_turf = get_turf(M)
		if(!hunter_turf || hunter_turf.z != boss_turf.z)
			continue
		if(get_dist(hunter_turf, boss_turf) <= NOTORIOUS_BOUNTY_ENGAGE_RANGE)
			return TRUE
	return FALSE

/datum/quest/kill/notorious_bounty/proc/succour_fallen_hunters(recheck = TRUE)
	if(!leash_origin || (!hunt_engaged && !length(fought_hunters)))
		return
	// Bleeds, failing organs and knockouts can drop a hunter again right after the first pass.
	if(recheck)
		addtimer(CALLBACK(src, PROC_REF(succour_fallen_hunters), FALSE), NOTORIOUS_BOUNTY_SUCCOUR_RECHECK)
	for(var/mob/living/M as anything in get_hunting_party())
		if(QDELETED(M) || (WEAKREF(M) in fled_hunters) || !in_ground(M))
			continue
		var/body_restored = FALSE
		if(ishuman(M))
			var/mob/living/carbon/human/H = M
			var/datum/weakref/W = WEAKREF(H)
			if(H.stat == DEAD && !H.get_bodypart(BODY_ZONE_HEAD))
				H.reattach_head()
			body_restored = H.restore_limbs(severed_limbs[W])
			if(H.restore_organs(lost_organs[W]))
				body_restored = TRUE
		if(M.stat == DEAD)
			if(HAS_TRAIT(M, TRAIT_DNR))
				if(recheck)
					to_chat(M, span_boldnotice("You have fallen or been wounded. But this is your last connection to this world.."))
				continue
			if(M.mind?.current != M || HAS_TRAIT(M, TRAIT_NECRAS_VOW))
				continue
			stabilise_hunter(M)
			if(!M.revive(full_heal = FALSE))
				continue
			M.grab_ghost(force = TRUE)
			M.emote("breathgasp")
			M.update_body()
			M.mind.remove_antag_datum(/datum/antagonist/zombie)
			M.remove_status_effect(/datum/status_effect/debuff/rotted_zombie)
			M.apply_status_effect(/datum/status_effect/debuff/revived)
			to_chat(M, span_boldnotice(revive_text))
			continue
		var/was_down = M.stat != CONSCIOUS
		if(stabilise_hunter(M) || was_down || body_restored)
			to_chat(M, span_boldnotice(was_down ? stabilise_text : staunch_text))

/datum/quest/kill/notorious_bounty/proc/stabilise_hunter(mob/living/M)
	. = FALSE
	for(var/datum/wound/wound as anything in M.get_wounds())
		if(!wound.bleed_rate && !wound.critical && !wound.mortal)
			continue
		if(wound.heal_wound(wound.whp))
			. = TRUE
		if(!QDELETED(wound) && wound.bleed_rate)
			wound.set_bleed_rate(0)
			. = TRUE
	if(M.has_embedded_objects())
		M.spill_embedded_objects()
		. = TRUE
	if(iscarbon(M))
		var/mob/living/carbon/C = M
		for(var/obj/item/organ/organ as anything in C.internal_organs)
			if(organ.damage <= organ.high_threshold)
				continue
			organ.setOrganDamage(organ.high_threshold)
			organ.organ_flags &= ~ORGAN_FAILING
			. = TRUE
		var/obj/item/organ/heart/heart = C.getorganslot(ORGAN_SLOT_HEART)
		if(heart && !heart.beating)
			heart.Restart()
			. = TRUE
	if(M.IsUnconscious() || M.IsSleeping())
		M.SetUnconscious(0)
		M.SetSleeping(0)
		. = TRUE
	if(M.blood_volume < NOTORIOUS_BOUNTY_SUCCOUR_BLOOD)
		M.blood_volume = NOTORIOUS_BOUNTY_SUCCOUR_BLOOD
		. = TRUE
	if(M.getOxyLoss() > NOTORIOUS_BOUNTY_SUCCOUR_DAMAGE)
		M.setOxyLoss(NOTORIOUS_BOUNTY_SUCCOUR_DAMAGE, FALSE)
		. = TRUE
	if(M.getToxLoss() > NOTORIOUS_BOUNTY_SUCCOUR_DAMAGE)
		M.setToxLoss(NOTORIOUS_BOUNTY_SUCCOUR_DAMAGE, FALSE)
		. = TRUE
	M.updatehealth()

/datum/quest/kill/notorious_bounty/proc/grant_darkvision(mob/living/M)
	if(QDELETED(M))
		return
	ADD_TRAIT(M, TRAIT_DARKVISION, "[type]")
	M.update_sight()

/datum/quest/kill/notorious_bounty/region_faction_weights(datum/threat_region/TR)
	. = TR.faction_weights.Copy()
	for(var/id in TR.notorious_faction_weights)
		var/weight = TR.notorious_faction_weights[id]
		if(weight > 0)
			.[id] = weight
		else
			. -= id

/datum/quest/kill/notorious_bounty/pick_region_faction_for(datum/threat_region/TR)
	if(custom_faction_id)
		return get_quest_faction(custom_faction_id)
	return ..()

/datum/quest/kill/notorious_bounty/faction_fits(datum/quest_faction/F, datum/threat_region/TR)
	return ..() && F.can_notorious && length(boss_pool_of(F))
