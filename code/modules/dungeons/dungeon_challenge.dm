/datum/dungeon_challenge
	var/datum/dungeon/dungeon
	var/list/ghost_boss_refs = list()
	var/list/boss_players = list()
	var/list/waiting
	var/contested = FALSE
	var/ghost_extra_bosses = 0
	var/polling = TRUE
	var/gate_opened = FALSE
	var/taken = FALSE
	var/list/challengers = list()
	var/list/severed_limbs = list()
	var/list/lost_organs = list()
	var/tick_timer
	var/gate_timer
	var/parley_active = FALSE
	var/parley_timer
	var/list/held_fighters = list()
	var/list/watched_challengers = list()

/datum/dungeon_challenge/New(datum/dungeon/dungeon)
	src.dungeon = dungeon
	announce(span_warning("The gate is shut while a greater challenge is being summoned."))
	start_parley()
	INVOKE_ASYNC(src, PROC_REF(poll))

/datum/dungeon_challenge/Destroy()
	deltimer(tick_timer)
	deltimer(gate_timer)
	stop_parley()
	dungeon = null
	return ..()

/datum/dungeon_challenge/proc/poll()
	ghost_extra_bosses = dungeon.get_ghost_extra_boss_count()
	var/list/candidates = pollGhostCandidates(get_question(), ROLE_NOTORIOUS_BOUNTY, null, null, DUNGEON_CHALLENGE_POLL_TIME, POLL_IGNORE_DUNGEON_BOSS)
	if(QDELETED(src))
		return
	var/list/eligible = list()
	for(var/mob/dead/candidate in candidates)
		if(candidate.key)
			eligible += candidate
	var/mob/living/boss = dungeon.boss_ref?.resolve()
	if(length(eligible) && boss && boss.stat != DEAD && !boss.key && dungeon.state == DUNGEON_STATE_OCCUPIED)
		contested = length(eligible) > 1 + ghost_extra_bosses
		hand_over(boss, pick_ghost_roll_winner(eligible, contested, DUNGEON_CHALLENGE_ROLL_LABEL))
		waiting = eligible
	if(!taken)
		stop_parley()
	dungeon.activate_boss_fight()
	settle_roll()
	notify_spectators()
	if(!taken)
		gate_timer = addtimer(CALLBACK(src, PROC_REF(end)), DUNGEON_CHALLENGE_GATE_DELAY, TIMER_STOPPABLE)
		return
	gate_timer = addtimer(CALLBACK(src, PROC_REF(open_gate)), DUNGEON_CHALLENGE_GATE_DELAY, TIMER_STOPPABLE)
	announce(span_danger("A greater challenge comes in."))
	if(parley_active)
		announce(span_danger("<b>The boss and their guards will not attack, for now.</b> Talking will not end the battle. Fight to the death!"))
	for(var/mob/living/player as anything in dungeon.get_players())
		enlist(player)
	tick_timer = addtimer(CALLBACK(src, PROC_REF(tick)), DUNGEON_CHALLENGE_TICK, TIMER_STOPPABLE)

/datum/dungeon_challenge/proc/notify_spectators()
	var/mob/living/boss = dungeon.boss_ref?.resolve()
	if(!boss || boss.stat == DEAD)
		return
	notify_ghosts("Adventurers challenge [boss.real_name] in [dungeon.name].", source = boss, action = NOTIFY_ORBIT, header = "Dungeon Boss", ignore_key = POLL_IGNORE_DUNGEON_BOSS)

/datum/dungeon_challenge/proc/get_question()
	var/mob/living/boss = dungeon.boss_ref?.resolve()
	var/list/adventurers = list()
	for(var/mob/living/player as anything in dungeon.get_players())
		var/class = player.get_full_class_title()
		adventurers += class ? "[player.real_name] ([class])" : player.real_name
	var/foes = "adventurers"
	if(length(adventurers) == 1)
		foes = adventurers[1]
	else if(length(adventurers))
		foes = "[length(adventurers)] adventurers"
	. = "Would you like to play as the Dungeon Boss of [dungeon.name], [boss?.real_name], who is being challenged by [foes]?"
	var/list/bosses = list(name_with_class(boss))
	for(var/mob/living/other as anything in dungeon.get_other_bosses())
		bosses += name_with_class(other)
	var/list/roster = list("Bosses: [bosses.Join(", ")]")
	if(ghost_extra_bosses)
		roster += "[ghost_extra_bosses] more winner\s will play another boss."
	if(dungeon.occupier)
		roster += "Allies: [dungeon.occupier.name]"
	if(length(adventurers) > 1)
		roster += "Adventurers: [adventurers.Join(", ")]"
	if(dungeon.occupier2)
		var/list/rivals = list(dungeon.occupier2.name)
		for(var/datum/weakref/boss_ref as anything in dungeon.living_bosses)
			var/mob/living/rival = boss_ref.resolve()
			if(rival && (FACTION_DUNGEON_2 in rival.faction))
				rivals += name_with_class(rival)
		roster += "Other Enemies: [rivals.Join(", ")]"
	. += "<br><span style='font-size:0.65em'>[roster.Join("<br>")]</span>"

/datum/dungeon_challenge/proc/name_with_class(mob/living/fighter)
	var/class_name = get_npc_class_name(fighter)
	return class_name ? "[fighter.real_name] ([class_name])" : fighter?.real_name

/datum/dungeon_challenge/proc/fill_extra_bosses(list/extras)
	. = 0
	if(taken)
		for(var/mob/living/extra as anything in extras)
			if(. >= ghost_extra_bosses || !length(waiting))
				break
			hand_over(extra, pick_ghost_roll_winner(waiting, contested, DUNGEON_CHALLENGE_ROLL_LABEL), TRUE)
			.++
	settle_roll()

/datum/dungeon_challenge/proc/settle_roll()
	if(length(waiting))
		award_ghost_roll_tokens(waiting, DUNGEON_CHALLENGE_ROLL_LABEL)
	waiting = null

/datum/dungeon_challenge/proc/is_ghost_boss(mob/living/target)
	return WEAKREF(target) in ghost_boss_refs

/datum/dungeon_challenge/proc/hand_over(mob/living/boss, mob/dead/chosen, is_extra = FALSE)
	boss.accept_ghost_player(chosen)
	ghost_boss_refs += WEAKREF(boss)
	boss_players += key_name(boss)
	RegisterSignal(boss, COMSIG_MOVABLE_MOVED, PROC_REF(on_boss_moved))
	record_notorious_play(boss.ckey)
	if(is_extra)
		to_chat(boss, span_danger("You are [boss.real_name], a second boss of [dungeon.name]. Foolish adventurers have come for you!"))
	else
		taken = TRUE
		record_round_statistic(STATS_DUNGEON_CHALLENGES_TAKEN)
		to_chat(boss, span_danger("You are [boss.real_name], the owner of [dungeon.name]. Foolish adventurers have come for you!"))
	to_chat(boss, span_danger("You cannot leave. The battle ends when you die or the challenger does."))
	if(parley_active)
		boss.set_cmode(FALSE)
		boss.grant_escalate(CALLBACK(src, PROC_REF(end_parley)), timeleft(parley_timer))
		to_chat(boss, span_boldnotice(GHOST_BOSS_KILL_LINE))
		to_chat(boss, span_boldnotice("Your allies will not attack the adventurers until either side attacks, you use ESCALATE, or [DisplayTimeText(DUNGEON_PARLEY_TIME)] pass after you meet. Talking will not end the battle. Fight to the death!"))
	else
		to_chat(boss, span_boldnotice(GHOST_BOSS_RULES_LINE))
	var/role = is_extra ? "an extra boss" : "the boss"
	log_game("[key_name(boss)] took [role] of [dungeon.name] in a dungeon challenge.")
	message_admins("[key_name_admin(boss)] took [role] of [dungeon.name] in a dungeon challenge at [ADMIN_COORDJMP(boss)].")

/datum/dungeon_challenge/proc/open_gate()
	if(gate_opened)
		return
	gate_opened = TRUE
	polling = FALSE
	dungeon.set_boss_gates_open(TRUE)
	dungeon.show_boss_intro()

/datum/dungeon_challenge/proc/announce(message)
	for(var/mob/living/player as anything in dungeon.get_players())
		to_chat(player, message)

/datum/dungeon_challenge/proc/enlist(mob/living/player)
	if(!taken || is_ghost_boss(player))
		return
	var/datum/weakref/player_ref = WEAKREF(player)
	if(player_ref in challengers)
		return
	challengers += player_ref
	watch_challenger(player)
	if(iscarbon(player))
		RegisterSignal(player, COMSIG_CARBON_REMOVE_LIMB, PROC_REF(on_limb_lost))
		RegisterSignal(player, COMSIG_MOB_ORGAN_REMOVED, PROC_REF(on_organ_lost))

/datum/dungeon_challenge/proc/on_limb_lost(mob/living/carbon/challenger, obj/item/bodypart/lost_limb, special)
	SIGNAL_HANDLER
	if(special || lost_limb.body_zone == BODY_ZONE_HEAD)
		return
	var/datum/weakref/challenger_ref = WEAKREF(challenger)
	var/list/lost = severed_limbs[challenger_ref]
	if(!lost)
		lost = list()
		severed_limbs[challenger_ref] = lost
	lost[lost_limb.body_zone] = WEAKREF(lost_limb)

/datum/dungeon_challenge/proc/on_organ_lost(mob/living/carbon/challenger, obj/item/organ/lost_organ, special)
	SIGNAL_HANDLER
	if(special || lost_organ.slot == ORGAN_SLOT_BRAIN)
		return
	var/datum/weakref/challenger_ref = WEAKREF(challenger)
	var/list/lost = lost_organs[challenger_ref]
	if(!lost)
		lost = list()
		lost_organs[challenger_ref] = lost
	lost[lost_organ.slot] = WEAKREF(lost_organ)

/datum/dungeon_challenge/proc/on_boss_moved(mob/living/source, atom/old_loc)
	SIGNAL_HANDLER
	if(!source.key || !isturf(source.loc) || is_type_in_list(get_area(source), dungeon.area_types))
		return
	source.forceMove(isturf(old_loc) ? old_loc : get_turf(dungeon.boss_spawn))
	to_chat(source, span_warning("You cannot leave [dungeon.name]."))

/datum/dungeon_challenge/proc/tick()
	tick_timer = null
	var/list/playing = get_playing_bosses()
	if(!length(playing))
		end()
		return
	drop_fled()
	var/list/active = get_active_challengers()
	if(!length(active))
		end()
		return
	check_parley_meeting(playing, active)
	for(var/mob/living/boss as anything in playing)
		ping_nearest(boss, active)
	tick_timer = addtimer(CALLBACK(src, PROC_REF(tick)), DUNGEON_CHALLENGE_TICK, TIMER_STOPPABLE)

/datum/dungeon_challenge/proc/get_playing_bosses()
	. = list()
	for(var/datum/weakref/boss_ref as anything in ghost_boss_refs.Copy())
		var/mob/living/boss = boss_ref.resolve()
		if(boss && boss.stat != DEAD && boss.key)
			. += boss
			continue
		ghost_boss_refs -= boss_ref
		release_boss(boss)

/datum/dungeon_challenge/proc/drop_fled()
	for(var/datum/weakref/challenger_ref as anything in challengers.Copy())
		var/mob/living/challenger = challenger_ref.resolve()
		if(!challenger)
			challengers -= challenger_ref
			continue
		if(challenger.stat == DEAD || is_type_in_list(get_area(challenger), dungeon.area_types))
			continue
		challengers -= challenger_ref
		severed_limbs -= challenger_ref
		lost_organs -= challenger_ref
		UnregisterSignal(challenger, list(COMSIG_CARBON_REMOVE_LIMB, COMSIG_MOB_ORGAN_REMOVED))

/datum/dungeon_challenge/proc/get_active_challengers()
	. = list()
	for(var/datum/weakref/challenger_ref as anything in challengers)
		var/mob/living/challenger = challenger_ref.resolve()
		if(challenger?.client && challenger.stat != DEAD)
			. += challenger

/datum/dungeon_challenge/proc/ping_nearest(mob/living/boss, list/active)
	var/mob/living/nearest = get_closest_atom(/mob/living, active, boss)
	var/turf/boss_turf = get_turf(boss)
	var/turf/target_turf = get_turf(nearest)
	if(!boss_turf || !target_turf)
		return
	var/dx = target_turf.x - boss_turf.x
	var/dy = target_turf.y - boss_turf.y
	var/level = "on this level"
	if(target_turf.z != boss_turf.z)
		var/z_diff = abs(target_turf.z - boss_turf.z)
		level = "[z_diff] level\s [target_turf.z > boss_turf.z ? "above" : "below"] you"
	to_chat(boss, span_info("Nearest adventurer: [round(sqrt(dx * dx + dy * dy))] paces to the [get_precise_direction_between(boss_turf, target_turf) || "unknown direction"] ([level])."))

/datum/dungeon_challenge/proc/end()
	if(QDELETED(src))
		return
	if(taken)
		log_result()
	stop_parley()
	open_gate()
	for(var/datum/weakref/boss_ref as anything in ghost_boss_refs)
		release_boss(boss_ref.resolve())
	ghost_boss_refs.Cut()
	restore_fallen()
	dungeon.challenge = null
	qdel(src)

/datum/dungeon_challenge/proc/log_result()
	var/result = "ended without a winner"
	if(dungeon.state == DUNGEON_STATE_CLEARED)
		result = "lost"
	else if(length(get_playing_bosses()))
		result = "won"
	var/list/adventurers = list()
	for(var/datum/weakref/challenger_ref as anything in challengers)
		var/mob/living/challenger = challenger_ref.resolve()
		if(challenger)
			adventurers += key_name(challenger)
	var/entry = "Dungeon challenge in [dungeon.name]: the bosses [result]. Played by: [english_list(boss_players)]. Adventurers: [english_list(adventurers, nothing_text = "none left")]."
	log_game("DUNGEON RESULT: [entry]")
	message_admins(entry)

/datum/dungeon_challenge/proc/release_boss(mob/living/boss)
	if(!boss)
		return
	UnregisterSignal(boss, COMSIG_MOVABLE_MOVED)
	if(!boss.key)
		return
	if(boss.stat == DEAD)
		to_chat(boss, span_warning("You have fallen."))
	else
		to_chat(boss, span_warning("The battle is over."))
		boss.fully_heal()
	boss.adjust_triumphs(DUNGEON_CHALLENGE_TRIUMPH, TRUE, "dungeon challenge: played the boss of [dungeon.name]")
	boss.release_ghost_player()

/datum/dungeon_challenge/proc/restore_fallen()
	for(var/datum/weakref/challenger_ref as anything in challengers)
		var/mob/living/challenger = challenger_ref.resolve()
		if(!challenger)
			continue
		UnregisterSignal(challenger, list(COMSIG_CARBON_REMOVE_LIMB, COMSIG_MOB_ORGAN_REMOVED))
		if(!ishuman(challenger) || challenger.stat != DEAD)
			continue
		var/mob/living/carbon/human/fallen = challenger
		fallen.restore_fallen_body(severed_limbs[challenger_ref], lost_organs[challenger_ref])

/datum/dungeon_challenge/proc/start_parley()
	parley_active = TRUE
	for(var/datum/weakref/boss_ref as anything in dungeon.living_bosses)
		hold_fighter(boss_ref.resolve())
	for(var/turf/tile as anything in dungeon.find_boss_room())
		for(var/mob/living/fighter in tile)
			hold_fighter(fighter)

/datum/dungeon_challenge/proc/hold_fighter(mob/living/fighter)
	if(!parley_active || QDELETED(fighter) || fighter.stat == DEAD || !(FACTION_DUNGEON in fighter.faction))
		return
	var/datum/weakref/fighter_ref = WEAKREF(fighter)
	if(fighter_ref in held_fighters)
		return
	held_fighters += fighter_ref
	fighter.request_attack_relay()
	RegisterSignal(fighter, COMSIG_LIVING_AI_VET_TARGET, PROC_REF(on_vet_target))
	RegisterSignal(fighter, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(on_fighter_attacked))
	if(dungeon.is_boss(fighter))
		RegisterSignal(fighter, COMSIG_LIVING_HEALTH_UPDATE, PROC_REF(on_boss_health_update))

/datum/dungeon_challenge/proc/watch_challenger(mob/living/player)
	if(!parley_active)
		return
	var/datum/weakref/player_ref = WEAKREF(player)
	if(player_ref in watched_challengers)
		return
	watched_challengers += player_ref
	player.request_attack_relay()
	RegisterSignal(player, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(on_challenger_attacked))

/datum/dungeon_challenge/proc/on_vet_target(mob/living/source, mob/living/target)
	SIGNAL_HANDLER
	if(!(FACTION_DUNGEON_2 in target.faction))
		return COMPONENT_AI_REFUSE_TARGET

/datum/dungeon_challenge/proc/on_fighter_attacked(mob/living/source, atom/attacker, damage)
	SIGNAL_HANDLER
	var/mob/living/striker = attacker
	if(!istype(striker) || (FACTION_DUNGEON in striker.faction) || (FACTION_DUNGEON_2 in striker.faction))
		return
	INVOKE_ASYNC(src, PROC_REF(end_parley), striker)

/datum/dungeon_challenge/proc/on_boss_health_update(mob/living/source)
	SIGNAL_HANDLER
	if(dungeon.occupier2)
		return
	if(source.getBruteLoss() + source.getFireLoss() + source.getToxLoss() + source.getOxyLoss() > 0)
		INVOKE_ASYNC(src, PROC_REF(end_parley))

/datum/dungeon_challenge/proc/on_challenger_attacked(mob/living/source, atom/attacker, damage)
	SIGNAL_HANDLER
	var/mob/living/striker = attacker
	if(istype(striker) && (WEAKREF(striker) in held_fighters))
		INVOKE_ASYNC(src, PROC_REF(end_parley), striker)

/datum/dungeon_challenge/proc/check_parley_meeting(list/playing, list/active)
	if(!parley_active || parley_timer)
		return
	for(var/mob/living/boss as anything in playing)
		var/turf/boss_turf = get_turf(boss)
		for(var/mob/living/challenger as anything in active)
			var/turf/challenger_turf = get_turf(challenger)
			if(boss_turf?.z != challenger_turf?.z || get_dist(boss_turf, challenger_turf) > DUNGEON_PARLEY_MEET_RANGE)
				continue
			parley_timer = addtimer(CALLBACK(src, PROC_REF(end_parley)), DUNGEON_PARLEY_TIME, TIMER_STOPPABLE)
			for(var/mob/living/ghost_boss as anything in playing)
				ghost_boss.start_escalate_timer(DUNGEON_PARLEY_TIME)
			return

/datum/dungeon_challenge/proc/stop_parley()
	if(!parley_active)
		return
	parley_active = FALSE
	deltimer(parley_timer)
	parley_timer = null
	for(var/datum/weakref/fighter_ref as anything in held_fighters)
		var/mob/living/fighter = fighter_ref.resolve()
		if(!fighter)
			continue
		UnregisterSignal(fighter, list(COMSIG_LIVING_AI_VET_TARGET, COMSIG_ATOM_WAS_ATTACKED, COMSIG_LIVING_HEALTH_UPDATE))
		fighter.release_attack_relay()
		fighter.revoke_escalate()
	for(var/datum/weakref/player_ref as anything in watched_challengers)
		var/mob/living/player = player_ref.resolve()
		if(!player)
			continue
		UnregisterSignal(player, COMSIG_ATOM_WAS_ATTACKED)
		player.release_attack_relay()

/datum/dungeon_challenge/proc/end_parley(mob/living/instigator)
	if(!parley_active)
		return
	stop_parley()
	for(var/datum/weakref/fighter_ref as anything in held_fighters)
		var/mob/living/fighter = fighter_ref.resolve()
		if(!fighter || fighter.stat != CONSCIOUS)
			continue
		fighter.ai_controller?.wake_for_combat()
		if(taken)
			fighter.shout_battlecry(instigator)
	if(!taken)
		return
	log_game("DUNGEON PARLEY: [dungeon.name] ended by [instigator ? key_name(instigator) : "time or damage to a boss"].")
	announce(span_userdanger("No more parleying! Time to fight!"))

/datum/challenge_vote/dungeon
	voter_label = "people in dungeon"
	var/datum/dungeon/dungeon

/datum/challenge_vote/dungeon/New(datum/dungeon/dungeon)
	src.dungeon = dungeon
	return ..()

/datum/challenge_vote/dungeon/Destroy()
	. = ..()
	dungeon = null

/datum/challenge_vote/dungeon/get_voters()
	return dungeon.get_players()

/datum/challenge_vote/dungeon/can_summon()
	return dungeon.can_challenge()
