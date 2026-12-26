/datum/dungeon_challenge
	var/datum/dungeon/dungeon
	var/datum/weakref/lever_ref
	var/datum/weakref/puller_ref
	var/datum/weakref/boss_ref
	var/polling = TRUE
	var/taken = FALSE
	var/list/challengers = list()
	var/list/severed_limbs = list()
	var/list/lost_organs = list()
	var/tick_timer

/datum/dungeon_challenge/New(datum/dungeon/dungeon, obj/structure/lever/lever, mob/living/puller)
	src.dungeon = dungeon
	lever_ref = WEAKREF(lever)
	puller_ref = WEAKREF(puller)
	announce(span_warning("The gate is shut while a greater challenge is being summoned."))
	INVOKE_ASYNC(src, PROC_REF(poll))

/datum/dungeon_challenge/Destroy()
	deltimer(tick_timer)
	dungeon = null
	return ..()

/datum/dungeon_challenge/proc/poll()
	var/list/candidates = pollGhostCandidates(get_question(), ROLE_NOTORIOUS_BOUNTY, null, null, DUNGEON_CHALLENGE_POLL_TIME, POLL_IGNORE_DUNGEON_BOSS)
	if(QDELETED(src))
		return
	polling = FALSE
	var/list/eligible = list()
	for(var/mob/dead/candidate in candidates)
		if(candidate.key)
			eligible += candidate
	var/mob/living/boss = dungeon.boss_ref?.resolve()
	if(length(eligible) && boss && boss.stat != DEAD && !boss.key && dungeon.state == DUNGEON_STATE_OCCUPIED)
		hand_over(boss, pick(eligible))
	open_gate()
	if(!taken)
		end()
		return
	announce(span_danger("A greater challenge comes in."))
	for(var/mob/living/player as anything in dungeon.get_players())
		enlist(player)
	tick_timer = addtimer(CALLBACK(src, PROC_REF(tick)), DUNGEON_CHALLENGE_TICK, TIMER_STOPPABLE)

/datum/dungeon_challenge/proc/get_question()
	var/mob/living/boss = dungeon.boss_ref?.resolve()
	var/list/names = list()
	for(var/mob/living/player as anything in dungeon.get_players())
		names += player.real_name
	return "Play [boss?.real_name] in [dungeon.name] against [english_list(names, nothing_text = "adventurers")]?"

/datum/dungeon_challenge/proc/hand_over(mob/living/boss, mob/dead/chosen)
	if(istype(chosen, /mob/dead/new_player))
		var/mob/dead/new_player/lobby = chosen
		lobby.close_spawn_windows()
	boss.pulledby?.stop_pulling()
	boss.set_cmode(FALSE)
	boss.key = chosen.key
	boss.stop_sound_channel(CHANNEL_LOBBYMUSIC)
	boss.set_cmode(TRUE)
	boss.ambushable = FALSE
	REMOVE_TRAIT(boss, TRAIT_NPC_EXAMINE, list(TRAIT_GENERIC, INNATE_TRAIT))
	boss.add_filter(DUNGEON_CHALLENGE_OUTLINE, 1, list("type" = "drop_shadow", "color" = DUNGEON_CHALLENGE_OUTLINE_COLOR, "size" = 0.1))
	boss_ref = WEAKREF(boss)
	RegisterSignal(boss, COMSIG_MOVABLE_MOVED, PROC_REF(on_boss_moved))
	taken = TRUE
	to_chat(boss, span_danger("You are [boss.real_name], the owner of [dungeon.name]. Foolish adventurers have come for you!"))
	to_chat(boss, span_danger("You cannot leave. The battle ends when you die or the challenger does."))
	to_chat(boss, span_boldnotice("You may kill them. Do not remove them from the round or do unnecessary damage beyond what an NPC would do. There's no need to follow escalation rules as you likely are backed up by NPCs who will attack immediately for now, unless you are alone."))
	log_game("[key_name(boss)] took the boss of [dungeon.name] in a dungeon challenge.")
	message_admins("[key_name_admin(boss)] took the boss of [dungeon.name] in a dungeon challenge at [ADMIN_COORDJMP(boss)].")

/datum/dungeon_challenge/proc/open_gate()
	var/obj/structure/lever/lever = lever_ref?.resolve()
	lever_ref = null
	lever?.actuate(puller_ref?.resolve())

/datum/dungeon_challenge/proc/announce(message)
	for(var/mob/living/player as anything in dungeon.get_players())
		to_chat(player, message)

/datum/dungeon_challenge/proc/enlist(mob/living/player)
	if(!taken || player == boss_ref?.resolve())
		return
	var/datum/weakref/player_ref = WEAKREF(player)
	if(player_ref in challengers)
		return
	challengers += player_ref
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
	var/mob/living/boss = boss_ref?.resolve()
	if(!boss || boss.stat == DEAD || !boss.key)
		end()
		return
	drop_fled()
	var/list/active = get_active_challengers()
	if(!length(active))
		end()
		return
	ping_nearest(boss, active)
	tick_timer = addtimer(CALLBACK(src, PROC_REF(tick)), DUNGEON_CHALLENGE_TICK, TIMER_STOPPABLE)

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
	open_gate()
	release_boss()
	restore_fallen()
	dungeon.challenge = null
	qdel(src)

/datum/dungeon_challenge/proc/release_boss()
	var/mob/living/boss = boss_ref?.resolve()
	if(!boss)
		return
	UnregisterSignal(boss, COMSIG_MOVABLE_MOVED)
	boss.remove_filter(DUNGEON_CHALLENGE_OUTLINE)
	if(!boss.key)
		return
	if(boss.stat == DEAD)
		to_chat(boss, span_warning("You have fallen."))
	else
		to_chat(boss, span_warning("The battle is over."))
		boss.fully_heal()
	boss.adjust_triumphs(DUNGEON_CHALLENGE_TRIUMPH, TRUE, "dungeon challenge: played the boss of [dungeon.name]")
	boss.ghostize(FALSE)
	ADD_TRAIT(boss, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)

/datum/dungeon_challenge/proc/restore_fallen()
	for(var/datum/weakref/challenger_ref as anything in challengers)
		var/mob/living/challenger = challenger_ref.resolve()
		if(!challenger)
			continue
		UnregisterSignal(challenger, list(COMSIG_CARBON_REMOVE_LIMB, COMSIG_MOB_ORGAN_REMOVED))
		if(!ishuman(challenger) || challenger.stat != DEAD)
			continue
		var/mob/living/carbon/human/fallen = challenger
		if(!fallen.get_bodypart(BODY_ZONE_HEAD))
			fallen.reattach_head()
		fallen.restore_limbs(severed_limbs[challenger_ref])
		fallen.restore_organs(lost_organs[challenger_ref])
