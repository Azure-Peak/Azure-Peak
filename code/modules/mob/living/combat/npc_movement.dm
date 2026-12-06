/mob/living/proc/check_evade_turf(turf/check_turf)
	return check_dodge_turf(check_turf) && !check_turf.ai_path_weight

/mob/living/proc/combat_sidestep(atom/target, list/offsets, prefer_flank = FALSE)
	if(QDELETED(target) || !isturf(loc) || !isturf(target.loc))
		return FALSE
	if(!(mobility_flags & MOBILITY_STAND))
		return FALSE
	var/target_dir = get_dir(src, target)
	if(!target_dir)
		return FALSE
	var/static/list/lateral_offsets = list(-90, -45, 45, 90)
	if(!length(offsets))
		offsets = lateral_offsets
	var/list/candidates = list()
	for(var/offset in offsets)
		var/turf/candidate = get_step(src, turn(target_dir, offset))
		if(check_dodge_turf(candidate))
			candidates += candidate
	if(!length(candidates))
		return FALSE
	if(prefer_flank && ismob(target))
		var/mob/victim = target
		var/list/frontal = list(victim.dir, turn(victim.dir, 45), turn(victim.dir, -45))
		var/list/flanking = list()
		for(var/turf/candidate as anything in candidates)
			if(!(get_dir(victim, candidate) in frontal))
				flanking += candidate
		if(length(flanking))
			candidates = flanking
	var/turf/step_to = pick(candidates)
	var/was_fixedeye = fixedeye
	tempfixeye = TRUE
	nodirchange = TRUE
	fixedeye = TRUE
	var/moved = Move(step_to, get_dir(src, step_to))
	nodirchange = FALSE
	tempfixeye = FALSE
	fixedeye = was_fixedeye
	face_atom(target)
	if(moved)
		ai_controller?.advance_movement_cooldown()
	return TRUE

// Helper to reminds all NPCs to start dodging in anticipation of a ranged attack.
/mob/living/proc/notify_ranged_windup(windup, reaction_mult = 1)
	for(var/mob/living/watcher in viewers(RANGED_EVADE_NOTICE_RANGE, src))
		if(watcher != src)
			SEND_SIGNAL(watcher, COMSIG_LIVING_RANGED_WINDUP_SEEN, src, windup, reaction_mult)

/mob/living/proc/npc_shuns_telegraph()
	if(client || !ai_controller || stat != CONSCIOUS || throwing || pulledby)
		return FALSE
	if(STAINT < RANGED_EVADE_TELEGRAPH_MIN_INT || (locate(/obj/effect/temp_visual/telegraph) in loc))
		return FALSE
	var/datum/component/ranged_evade/evade = GetComponent(/datum/component/ranged_evade)
	return evade?.balks_at_telegraph(src)

/mob/living/proc/npc_walk_step(turf/destination)
	var/step_delay = max(cached_multiplicative_slowdown, world.tick_lag)
	if(!Move(destination, get_dir(src, destination), DELAY_TO_GLIDE_SIZE(step_delay)))
		return 0
	if(ai_controller)
		COOLDOWN_START(ai_controller, movement_cooldown, step_delay)
	return step_delay
