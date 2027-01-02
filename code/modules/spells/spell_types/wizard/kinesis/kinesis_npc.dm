#define BREACH_MODE_MASS 1
#define BREACH_MODE_SINGLE 2
#define DISPLACE_MODE_FETCH 1
#define DISPLACE_MODE_REPEL 2
#define PULSE_MODE_SELF 3

/datum/action/cooldown/spell/breach
	npc_min_range = 2
	npc_max_range = 7
	npc_commits_aim = TRUE

/datum/action/cooldown/spell/breach/npc_aim_delay()
	return telegraph_delay

/datum/action/cooldown/spell/breach/proc/npc_set_mode(index)
	if(index != current_mode && index <= LAZYLEN(modes))
		current_mode = index
		apply_mode()

/datum/action/cooldown/spell/breach/npc_use_chance(atom/target)
	var/mob/living/victim = target
	if(!isliving(victim))
		return 0
	npc_set_mode(BREACH_MODE_MASS)
	var/list/area = get_impact_turfs(victim)
	var/hostiles = npc_allies_in(area) ? 0 : npc_hostiles_in(area)
	if(hostiles < 2)
		npc_set_mode(BREACH_MODE_SINGLE)
		hostiles = 1
	. = 55 + 10 * (hostiles - 1)
	if(npc_target_stationary(victim))
		. += 15

/datum/action/cooldown/spell/kinetic_pulse
	npc_max_range = 1
	npc_escape = TRUE

/datum/action/cooldown/spell/kinetic_pulse/npc_cast_target(atom/target)
	return owner

/datum/action/cooldown/spell/kinetic_pulse/npc_use_chance(atom/target)
	if(current_mode != PULSE_MODE_SELF)
		current_mode = PULSE_MODE_SELF
		apply_mode()
	var/list/area = get_impact_turfs(owner)
	if(npc_allies_in(area))
		return 0
	var/hostiles = npc_hostiles_in(area)
	if(!hostiles)
		return 0
	return 60 + 10 * (hostiles - 1)

/datum/action/cooldown/spell/mass_displace
	npc_min_range = 2
	npc_max_range = 7
	npc_commits_aim = TRUE
	npc_escape = TRUE

/datum/action/cooldown/spell/mass_displace/npc_aim_delay()
	return telegraph_delay

/datum/action/cooldown/spell/mass_displace/proc/npc_set_mode(index)
	if(index != current_mode && index <= LAZYLEN(modes))
		current_mode = index
		apply_mode()

/datum/action/cooldown/spell/mass_displace/npc_use_chance(atom/target)
	var/mob/living/victim = target
	if(!isliving(victim) || victim.kinetic_adaptation_left())
		return 0
	var/list/area = get_impact_turfs(victim)
	if(npc_allies_in(area))
		return 0
	if(get_dist(owner, victim) <= 3)
		if(npc_target_shooting(victim) || !npc_target_closing(victim))
			return 0
		npc_set_mode(DISPLACE_MODE_REPEL)
		return 60 + 10 * (max(npc_hostiles_in(area), 1) - 1)
	if(!npc_target_fleeing(victim) && !npc_target_shooting(victim))
		return 0
	npc_set_mode(DISPLACE_MODE_FETCH)
	return 45

/datum/action/cooldown/spell/kinetic_blast
	npc_min_range = 2
	npc_max_range = 7
	npc_commits_aim = TRUE

/datum/action/cooldown/spell/kinetic_blast/npc_aim_delay()
	return beat_warning

/datum/action/cooldown/spell/kinetic_blast/npc_use_chance(atom/target)
	var/mob/living/victim = target
	if(!isliving(victim))
		return 0
	var/list/area = get_impact_turfs(victim)
	if(npc_allies_in(area))
		return 0
	. = 50 + 10 * (max(npc_hostiles_in(area), 1) - 1)
	if(npc_target_stationary(victim))
		. += 15

#undef BREACH_MODE_MASS
#undef BREACH_MODE_SINGLE
#undef DISPLACE_MODE_FETCH
#undef DISPLACE_MODE_REPEL
#undef PULSE_MODE_SELF
