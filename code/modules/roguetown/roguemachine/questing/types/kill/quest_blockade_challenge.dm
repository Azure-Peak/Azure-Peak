/datum/quest/kill/blockade_defense
	var/final_offer_timer_id
	var/summoning_challenge = FALSE
	var/datum/challenge_vote/blockade/challenge_vote
	var/greater_challenge = FALSE
	var/list/challengers = list()
	var/list/wave_boss_refs = list()
	var/list/ghost_boss_refs = list()
	var/list/boss_players = list()
	var/list/engaged_defenders = list()
	var/defenders_down_since = 0

/datum/quest/kill/blockade_defense/Destroy()
	challenge_vote?.finish()
	end_battleground()
	return ..()

/datum/quest/kill/blockade_defense/proc/offer_final_wave()
	final_offer_timer_id = addtimer(CALLBACK(src, PROC_REF(end_final_wave), FALSE), BLOCKADE_FINAL_WAVE_OFFER_DS, TIMER_STOPPABLE)
	play_defender_sound('sound/misc/boatbell.ogg')
	announce_to_defenders("<b>The blockade is broken.</b> You can provoke a harder final attack, or a very hard final attack with unique enemies taken over by ghosts. The latter option provides up to two artifacts.")
	quest_scroll?.update_quest_text()

/datum/quest/kill/blockade_defense/proc/is_large_party()
	return participant_count >= BLOCKADE_GREATER_CHALLENGE_LARGE_PARTY

/datum/quest/kill/blockade_defense/proc/count_final_artifacts()
	if(!greater_challenge)
		return BLOCKADE_FINAL_WAVE_ARTIFACTS
	if(is_large_party() || prob(BLOCKADE_GREATER_CHALLENGE_SECOND_ARTIFACT_CHANCE))
		return BLOCKADE_GREATER_CHALLENGE_ARTIFACTS
	return BLOCKADE_FINAL_WAVE_ARTIFACTS

/datum/quest/kill/blockade_defense/proc/greater_challenge_blocker()
	if(!length(faction?.get_playable_boss_types()))
		return "There are no enemies a ghost can play as."
	return null

/datum/quest/kill/blockade_defense/proc/call_greater_challenge(mob/user)
	if(failed || complete || !final_offer_timer_id)
		return FALSE
	if(!user || user != quest_receiver_reference?.resolve() || greater_challenge_blocker())
		return FALSE
	var/offer_left = timeleft(final_offer_timer_id)
	clear_wave_timers()
	summoning_challenge = TRUE
	INVOKE_ASYNC(src, PROC_REF(hold_challenge_vote), user, offer_left)
	return TRUE

/datum/quest/kill/blockade_defense/proc/hold_challenge_vote(mob/living/user, offer_left)
	challenge_vote = new(src)
	var/passed = challenge_vote.hold(user)
	challenge_vote = null
	if(QDELETED(src) || complete || failed)
		return
	if(passed)
		summon_greater_challenge()
		return
	summoning_challenge = FALSE
	final_offer_timer_id = addtimer(CALLBACK(src, PROC_REF(end_final_wave), FALSE), max(offer_left, 1), TIMER_STOPPABLE)
	quest_scroll?.update_quest_text()

/datum/quest/kill/blockade_defense/proc/summon_greater_challenge()
	announce_to_defenders("A greater challenge is being summoned.")
	var/list/names = list()
	for(var/mob/living/M as anything in get_standing_defenders())
		names += M.real_name
	var/list/candidates = pollGhostCandidates("Play a leader of the [faction.name_plural] in a blockade against [english_list(names, nothing_text = "adventurers")]?", ROLE_NOTORIOUS_BOUNTY, null, null, NOTORIOUS_BOUNTY_POLL_TIME, POLL_IGNORE_NOTORIOUS_BOUNTY)
	if(QDELETED(src) || complete || failed)
		return
	summoning_challenge = FALSE
	var/list/eligible = list()
	for(var/mob/dead/candidate in candidates)
		if(candidate.key)
			eligible += candidate
	var/ghost_slots = is_large_party() ? BLOCKADE_GREATER_CHALLENGE_GHOSTS : BLOCKADE_GREATER_CHALLENGE_GHOSTS_SMALL
	while(length(eligible) && length(challengers) < ghost_slots)
		challengers += pick_n_take(eligible)
	if(!length(challengers))
		announce_to_defenders("No challenger answered. There will be no greater challenge after all.")
	spawn_wave(BLOCKADE_FINAL_WAVE)
	if(QDELETED(src) || complete || failed || !length(challengers))
		return
	addtimer(CALLBACK(src, PROC_REF(hand_over_bosses)), BLOCKADE_GREATER_CHALLENGE_TAKEOVER_DELAY)

/datum/quest/kill/blockade_defense/proc/hand_over_bosses()
	if(complete || failed)
		return
	for(var/datum/weakref/boss_ref as anything in wave_boss_refs)
		var/mob/living/boss = boss_ref.resolve()
		if(QDELETED(boss) || boss.stat == DEAD || boss.key)
			continue
		var/mob/dead/chosen
		while(length(challengers) && !chosen?.key)
			chosen = popleft(challengers)
		if(!chosen?.key)
			break
		hand_over_boss(boss, chosen)
	challengers.Cut()
	pop_all_spawners()
	if(!length(ghost_boss_refs))
		announce_to_defenders("No challenger answered. There will be no greater challenge after all.")
		return
	greater_challenge = TRUE
	start_battleground()

/datum/quest/kill/blockade_defense/proc/hand_over_boss(mob/living/boss, mob/dead/chosen)
	boss.accept_ghost_player(chosen)
	ghost_boss_refs += WEAKREF(boss)
	boss_players += key_name(boss)
	RegisterSignal(boss, COMSIG_LIVING_DEATH, PROC_REF(on_ghost_boss_death))
	to_chat(boss, span_danger("You are [boss.real_name]. The adventurers who broke your blockade have provoked you!"))
	to_chat(boss, span_danger("You can leave this ground for [NOTORIOUS_BOUNTY_FLEE_TIME / (1 SECONDS)] seconds in total before you count as having fled. [NOTORIOUS_BOUNTY_FLEE_REFILL_LINE]"))
	to_chat(boss, span_boldnotice(GHOST_BOSS_RULES_LINE))
	var/turf/boss_turf = get_turf(boss)
	log_game("[key_name(boss)] took a boss of the blockade in [region].")
	message_admins("[key_name_admin(boss)] took a boss of the blockade in [region] at [ADMIN_COORDJMP(boss_turf)].")

/datum/quest/kill/blockade_defense/proc/on_ghost_boss_death(mob/living/boss)
	SIGNAL_HANDLER
	INVOKE_ASYNC(src, PROC_REF(release_ghost_boss), boss)

/datum/quest/kill/blockade_defense/proc/release_ghost_boss(mob/living/boss, fled = FALSE)
	var/datum/weakref/boss_ref = WEAKREF(boss)
	if(!(boss_ref in ghost_boss_refs))
		return
	ghost_boss_refs -= boss_ref
	UnregisterSignal(boss, COMSIG_LIVING_DEATH)
	boss.remove_status_effect(/datum/status_effect/debuff/notorious_fleeing)
	if(!boss.key)
		return
	if(fled)
		to_chat(boss, span_userdanger("You have fled the fight. You earn no TRIUMPH."))
	else
		to_chat(boss, span_warning(boss.stat == DEAD ? "You have fallen." : "The battle is over."))
		boss.adjust_triumphs(BLOCKADE_GREATER_CHALLENGE_TRIUMPH, TRUE, "blockade challenge: played a boss")
	if(boss.stat == DEAD)
		addtimer(CALLBACK(boss, TYPE_PROC_REF(/mob/living, release_ghost_player)), NOTORIOUS_BOUNTY_DEATH_RELEASE)
		return
	boss.release_ghost_player()

/datum/quest/kill/blockade_defense/proc/start_battleground()
	leash_origin = get_turf(stream_landmark_ref?.resolve())
	if(ground_active || !leash_origin)
		return
	ground_active = TRUE
	INVOKE_ASYNC(src, PROC_REF(build_border))
	ground_tick_id = addtimer(CALLBACK(src, PROC_REF(ground_tick)), NOTORIOUS_BOUNTY_GROUND_TICK, TIMER_STOPPABLE | TIMER_LOOP | TIMER_DELETE_ME)
	ground_tick()

/datum/quest/kill/blockade_defense/proc/end_battleground()
	for(var/datum/weakref/boss_ref as anything in ghost_boss_refs.Copy())
		var/mob/living/boss = boss_ref.resolve()
		if(boss)
			release_ghost_boss(boss)
	if(!ground_active)
		return
	ground_active = FALSE
	deltimer(ground_tick_id)
	ground_tick_id = null
	clear_border()
	for(var/datum/weakref/defender_ref as anything in engaged_defenders)
		var/mob/living/defender = defender_ref.resolve()
		if(!defender)
			continue
		disengage_defender(defender)
		if(ishuman(defender) && defender.stat == DEAD)
			var/mob/living/carbon/human/fallen = defender
			fallen.restore_fallen_body(severed_limbs[defender_ref], lost_organs[defender_ref])
	engaged_defenders.Cut()

/datum/quest/kill/blockade_defense/proc/disengage_defender(mob/living/defender)
	UnregisterSignal(defender, list(COMSIG_CARBON_REMOVE_LIMB, COMSIG_MOB_ORGAN_REMOVED))
	defender.remove_status_effect(/datum/status_effect/debuff/notorious_fleeing)

/datum/quest/kill/blockade_defense/get_border_viewers()
	. = list()
	for(var/datum/weakref/viewer_ref as anything in engaged_defenders + ghost_boss_refs)
		var/mob/living/viewer = viewer_ref.resolve()
		if(viewer?.client)
			. |= viewer.client

/datum/quest/kill/blockade_defense/proc/ground_tick()
	engage_defenders()
	sync_border()
	for(var/datum/weakref/boss_ref as anything in ghost_boss_refs.Copy())
		var/mob/living/boss = boss_ref.resolve()
		if(!boss?.key || !tick_outside(boss))
			continue
		boss_fled(boss)
		if(!ground_active)
			return
	for(var/datum/weakref/defender_ref as anything in engaged_defenders.Copy())
		var/mob/living/defender = defender_ref.resolve()
		if(!defender)
			engaged_defenders -= defender_ref
			continue
		if(tick_outside(defender))
			defender_fled(defender)
	check_defenders_down()

/datum/quest/kill/blockade_defense/proc/engage_defenders()
	for(var/datum/weakref/defender_ref as anything in fellowship_roster)
		if(defender_ref in engaged_defenders)
			continue
		var/mob/living/defender = defender_ref.resolve()
		if(!defender || defender.stat == DEAD || !in_ground(defender))
			continue
		engaged_defenders += defender_ref
		RegisterSignal(defender, COMSIG_CARBON_REMOVE_LIMB, PROC_REF(on_hunter_lost_limb))
		RegisterSignal(defender, COMSIG_MOB_ORGAN_REMOVED, PROC_REF(on_hunter_lost_organ))
		to_chat(defender, span_warning("You have entered the battleground. You can leave it for [NOTORIOUS_BOUNTY_FLEE_TIME / (1 SECONDS)] seconds in total before you count as having fled. [NOTORIOUS_BOUNTY_FLEE_REFILL_LINE]"))

/datum/quest/kill/blockade_defense/proc/boss_fled(mob/living/boss)
	message_admins("[key_name_admin(boss)] fled the blockade battleground in [region] at [ADMIN_COORDJMP(boss)] and was despawned.")
	announce_to_defenders("<b>[boss.real_name] has fled the fight.</b>")
	release_ghost_boss(boss, TRUE)
	qdel(boss)

/datum/quest/kill/blockade_defense/proc/defender_fled(mob/living/defender)
	var/datum/weakref/defender_ref = WEAKREF(defender)
	announce_to_defenders("<b>[defender.real_name] has fled the fight.</b>")
	message_admins("[key_name_admin(defender)] fled the blockade battleground in [region] at [ADMIN_COORDJMP(defender)].")
	disengage_defender(defender)
	engaged_defenders -= defender_ref
	fellowship_roster -= defender_ref

/datum/quest/kill/blockade_defense/proc/check_defenders_down()
	var/any_recovered = FALSE
	var/any_awake = FALSE
	for(var/datum/weakref/defender_ref as anything in engaged_defenders)
		var/mob/living/defender = defender_ref.resolve()
		if(!defender)
			continue
		var/awake = defender.stat == CONSCIOUS
		any_awake ||= awake
		if(!counts_as_down(defender, awake))
			any_recovered = TRUE
	if(any_recovered)
		defenders_down_since = 0
		return
	if(!defenders_down_since)
		defenders_down_since = world.time
	if(!any_awake && world.time - defenders_down_since >= NOTORIOUS_BOUNTY_PARTY_DOWN_GRACE)
		fail_hunt()

/datum/quest/kill/blockade_defense/proc/log_challenge_result(defenders_won)
	var/list/defenders = list()
	for(var/datum/weakref/defender_ref as anything in fellowship_roster)
		var/mob/living/defender = defender_ref.resolve()
		if(defender)
			defenders += key_name(defender)
	var/entry = "Blockade challenge in [region]: the bosses [defenders_won ? "lost" : "won"]. Played by: [english_list(boss_players)]. Defenders: [english_list(defenders, nothing_text = "none")]."
	log_game("BLOCKADE RESULT: [entry]")
	message_admins(entry)

/datum/quest/kill/blockade_defense/proc/end_final_wave(won)
	if(complete)
		return
	if(greater_challenge)
		log_challenge_result(won)
	clear_wave_timers()
	end_battleground()
	if(won)
		award_final_wave()
	else
		despawn_live_hunt_mobs()
	mark_complete()

/datum/quest/kill/blockade_defense/proc/get_standing_defenders()
	. = list()
	var/turf/center = get_turf(stream_landmark_ref?.resolve())
	if(!center)
		return
	for(var/datum/weakref/W as anything in fellowship_roster)
		var/mob/living/M = W.resolve()
		if(QDELETED(M) || M.stat == DEAD)
			continue
		var/turf/T = get_turf(M)
		if(T && is_in_zweb(T.z, center.z) && get_dist(T, center) <= NOTORIOUS_BOUNTY_LEASH_RANGE)
			. += M

/datum/quest/kill/blockade_defense/proc/award_final_wave()
	announce_to_defenders("<b>The final attack is defeated.</b>")
	var/list/standing = get_standing_defenders()
	var/turf/drop_turf = get_turf(length(standing) ? standing[1] : stream_landmark_ref?.resolve())
	if(drop_turf)
		var/list/gear = GLOB.dungeon_global_gear.Copy()
		var/list/utilities = GLOB.dungeon_global_utilities.Copy()
		for(var/i in 1 to count_final_artifacts())
			spawn_dungeon_loot(take_global_dungeon_loot(gear, utilities), drop_turf)
	for(var/datum/weakref/participant_ref as anything in fellowship_roster)
		var/mob/living/participant = participant_ref.resolve()
		if(!participant || !SStreasury.has_account(participant))
			continue
		SStreasury.mint(SStreasury.get_account(participant), BLOCKADE_FINAL_WAVE_MAMMON_PER_PARTICIPANT, "Final attack reward ([region])", null, LEDGER_CITIZEN_CONTRACTS)
		to_chat(participant, span_notice("[format_mammon(BLOCKADE_FINAL_WAVE_MAMMON_PER_PARTICIPANT)] mammon has been paid to your account, tax free."))

/datum/challenge_vote/blockade
	voter_label = "defenders"
	var/datum/quest/kill/blockade_defense/quest

/datum/challenge_vote/blockade/New(datum/quest/kill/blockade_defense/quest)
	src.quest = quest
	return ..()

/datum/challenge_vote/blockade/Destroy()
	. = ..()
	quest = null

/datum/challenge_vote/blockade/get_voters()
	. = list()
	for(var/datum/weakref/defender_ref as anything in quest.fellowship_roster | quest.quest_receiver_reference)
		var/mob/living/defender = defender_ref?.resolve()
		if(defender?.client && defender.stat != DEAD)
			. += defender

/datum/challenge_vote/blockade/can_summon()
	return !QDELETED(quest) && !quest.failed && !quest.complete
