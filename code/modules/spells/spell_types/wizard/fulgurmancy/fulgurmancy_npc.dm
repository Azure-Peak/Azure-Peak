#define THUNDERBOLT_MODE_BOLT 1
#define THUNDERBOLT_MODE_STRIKE 2
#define FULG_LEVIN_TOO_CLOSE 2
#define FULG_LEVIN_LINEUP 2

/proc/fulg_npc_shocked(mob/living/victim)
	return !!victim.has_status_effect(/datum/status_effect/buff/lightningstruck)

/datum/action/cooldown/spell/projectile/thunderbolt
	npc_min_range = 1
	npc_max_range = 7

/datum/action/cooldown/spell/projectile/thunderbolt/npc_can_fire_past_allies()
	return TRUE

/datum/action/cooldown/spell/projectile/thunderbolt/set_ai_aim_lock(turf/locked_turf)
	if(modes[current_mode]["ground"])
		aim_locked_turf = null
		return
	return ..()

/datum/action/cooldown/spell/projectile/thunderbolt/proc/npc_set_mode(index)
	if(index != current_mode)
		current_mode = index
		apply_mode()

/datum/action/cooldown/spell/projectile/thunderbolt/npc_use_chance(atom/target)
	var/mob/living/victim = target
	if(!isliving(victim))
		return 0
	npc_set_mode(THUNDERBOLT_MODE_BOLT)
	var/list/line = get_impact_turfs(victim)
	var/line_clear = !npc_allies_in(line)
	var/lined_up = line_clear ? npc_hostiles_in(line) : 0
	var/turf/victim_turf = get_turf(victim)
	var/strike_reach = get_dist(owner, victim) <= strike_range && (victim_turf in get_hear(strike_range, get_turf(owner)))
	var/slowed = fulg_npc_shocked(victim) || npc_target_pinned(victim) || npc_target_stationary(victim)
	if(strike_reach && lined_up < 2 && (slowed || !line_clear) && !npc_allies_in(list(victim_turf)))
		npc_set_mode(THUNDERBOLT_MODE_STRIKE)
		return slowed ? 65 : 40
	if(!line_clear)
		return 0
	return 45 + 10 * max(0, lined_up - 1)

/datum/action/cooldown/spell/projectile/thunderbolt/npc_cast_target(atom/target)
	if(!modes[current_mode]["ground"])
		return ..()
	var/turf/aim = get_turf(target)
	if(!isliving(target) || !aim)
		return aim
	var/mob/living/victim = target
	if(npc_target_stationary(victim) || !victim.last_move)
		return aim
	var/turf/lead = get_step(aim, victim.last_move)
	if(!lead || lead.density || npc_allies_in(list(lead)))
		return aim
	if(!(lead in get_hear(cast_range, get_turf(owner))))
		return aim
	return lead

/datum/action/cooldown/spell/projectile/ball_lightning
	npc_min_range = 1
	npc_max_range = 7

/datum/action/cooldown/spell/projectile/ball_lightning/npc_use_chance(atom/target)
	var/mob/living/victim = target
	if(!isliving(victim))
		return 0
	var/list/path = get_impact_turfs(victim)
	if(npc_allies_in(path))
		return 0
	. = 50 + 10 * max(0, npc_hostiles_in(path) - 1)
	if(npc_target_closing(victim) || npc_target_stationary(victim))
		. += 15

/datum/action/cooldown/spell/fulmination
	npc_min_range = 2
	npc_max_range = 6
	npc_commits_aim = TRUE

/datum/action/cooldown/spell/fulmination/npc_aim_delay()
	return ts_telegraph

/datum/action/cooldown/spell/fulmination/npc_use_chance(atom/target)
	var/mob/living/victim = target
	if(!isliving(victim))
		return 0
	var/list/storm = get_impact_turfs(victim)
	if(npc_allies_in(storm))
		return 0
	var/slowed = fulg_npc_shocked(victim) || npc_target_pinned(victim)
	var/hostiles = npc_hostiles_in(storm)
	if(slowed || hostiles >= 2)
		return 55 + 10 * max(0, hostiles - 1) + (slowed ? 20 : 0)
	return npc_target_stationary(victim) ? 25 : 0

/datum/action/cooldown/spell/levinstroke
	npc_max_range = 4
	npc_escape = TRUE
	var/datum/weakref/npc_line_ref

/datum/action/cooldown/spell/levinstroke/npc_strafes_while_charging()
	return FALSE

/datum/action/cooldown/spell/levinstroke/proc/npc_line_hostiles(atom/through)
	var/list/path = get_impact_turfs(through)
	if(!length(path) || npc_allies_in(path))
		return 0
	return npc_hostiles_in(path)

/datum/action/cooldown/spell/levinstroke/npc_use_chance(atom/target)
	var/mob/living/victim = target
	if(!isliving(victim))
		return 0
	var/victim_count = npc_line_hostiles(victim)
	var/mob/living/best = victim
	var/best_count = victim_count
	for(var/mob/living/other in view(npc_max_range, owner))
		if(other == victim || other.stat == DEAD || npc_is_ally(other))
			continue
		var/count = npc_line_hostiles(other)
		if(count > best_count)
			best = other
			best_count = count
	if(get_dist(owner, victim) <= FULG_LEVIN_TOO_CLOSE && victim_count)
		if(best_count < FULG_LEVIN_LINEUP)
			best = victim
			best_count = victim_count
		npc_line_ref = WEAKREF(best)
		return 60 + 10 * max(0, best_count - 1)
	if(best_count >= FULG_LEVIN_LINEUP)
		npc_line_ref = WEAKREF(best)
		return 50 + 10 * (best_count - FULG_LEVIN_LINEUP)
	npc_line_ref = null
	return 0

/datum/action/cooldown/spell/levinstroke/npc_cast_target(atom/target)
	var/atom/line_target = npc_line_ref?.resolve()
	npc_line_ref = null
	return line_target || target

#undef THUNDERBOLT_MODE_BOLT
#undef THUNDERBOLT_MODE_STRIKE
#undef FULG_LEVIN_TOO_CLOSE
#undef FULG_LEVIN_LINEUP
