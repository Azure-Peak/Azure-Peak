#define BLINK_ESCAPE_SCORE 90
#define BLINK_ESCAPE_MIN_GAIN 2

/datum/action/cooldown/spell/blink
	npc_min_range = 0
	npc_max_range = 2
	npc_escape = TRUE
	var/turf/npc_landing

/datum/action/cooldown/spell/blink/proc/npc_landing_ok(turf/T)
	var/turf/start = get_turf(owner)
	if(!T || !start || T == start || get_dist(start, T) > max_range)
		return FALSE
	if(locate(/mob/living) in T)
		return FALSE
	return !arcyne_validate_blink_dest(T, owner) && !arcyne_validate_blink_path(start, T)

/datum/action/cooldown/spell/blink/npc_use_chance(atom/target)
	npc_landing = null
	var/mob/living/threat = target
	if(!isliving(threat))
		return 0
	var/farthest = get_dist(owner, threat) + BLINK_ESCAPE_MIN_GAIN - 1
	for(var/turf/open/T in shuffle(view(max_range, owner)))
		var/distance = get_dist(T, threat)
		if(distance <= farthest || T.is_blocked_turf() || islava(T) || !npc_landing_ok(T))
			continue
		npc_landing = T
		farthest = distance
	return npc_landing ? BLINK_ESCAPE_SCORE : 0

/datum/action/cooldown/spell/blink/npc_cast_target(atom/target)
	var/turf/landing = npc_landing
	npc_landing = null
	return landing || get_turf(owner)

/datum/action/cooldown/spell/blink/npc_cast_safe(atom/cast_on)
	if(!npc_landing_ok(get_turf(cast_on)))
		return FALSE
	return ..()

#undef BLINK_ESCAPE_SCORE
#undef BLINK_ESCAPE_MIN_GAIN
