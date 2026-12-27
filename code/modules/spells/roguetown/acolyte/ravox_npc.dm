#define JUDGEMENT_SCORE 40
#define TUG_SCORE 30
#define TUG_SHOOTER_BONUS 25
#define TUG_FLEEING_BONUS 20
#define WITHSTAND_DOWNED_SCORE 70
#define WITHSTAND_OFFBALANCE_SCORE 40
#define TRIAL_BASE_SCORE 30
#define TRIAL_PER_POINT 10

/datum/action/cooldown/spell/ravox/judgement
	npc_max_range = 1

/datum/action/cooldown/spell/ravox/judgement/npc_cast_target(atom/target)
	return owner

/datum/action/cooldown/spell/ravox/judgement/npc_use_chance(atom/target)
	var/mob/living/caster = owner
	var/mob/living/victim = target
	if(!isliving(caster) || !isliving(victim) || caster.has_status_effect(/datum/status_effect/judgement))
		return 0
	if(victim.has_status_effect(/datum/status_effect/debuff/judgement))
		return 0
	return JUDGEMENT_SCORE

/datum/action/cooldown/spell/projectile/ravox_tug
	npc_min_range = 3
	npc_max_range = 7

/datum/action/cooldown/spell/projectile/ravox_tug/can_use(atom/target)
	. = ..()
	if(!.)
		return
	return get_dist(owner, target) <= 4 + floor(owner.get_skill_level(/datum/skill/magic/holy) / 2)

/datum/action/cooldown/spell/projectile/ravox_tug/npc_use_chance(atom/target)
	var/mob/living/victim = target
	if(!isliving(victim) || victim.buckled || victim.anchored)
		return 0
	if(npc_hostiles_in(npc_turfs_around(get_turf(owner), 1)))
		return 0
	. = TUG_SCORE
	if(npc_target_shooting(victim))
		. += TUG_SHOOTER_BONUS
	if(npc_target_fleeing(victim))
		. += TUG_FLEEING_BONUS

/datum/action/cooldown/spell/ravox/withstand
	npc_max_range = 7
	npc_escape = TRUE

/datum/action/cooldown/spell/ravox/withstand/npc_cast_target(atom/target)
	return owner

/datum/action/cooldown/spell/ravox/withstand/npc_use_chance(atom/target)
	var/mob/living/caster = owner
	if(!isliving(caster) || caster.has_status_effect(/datum/status_effect/withstand))
		return 0
	if(!(caster.mobility_flags & MOBILITY_STAND))
		return WITHSTAND_DOWNED_SCORE
	if(caster.has_status_effect(/datum/status_effect/incapacitating/off_balanced))
		return WITHSTAND_OFFBALANCE_SCORE
	return 0

/datum/action/cooldown/spell/ravox/trial
	npc_max_range = 5

/datum/action/cooldown/spell/ravox/trial/npc_use_chance(atom/target)
	var/mob/living/caster = owner
	var/mob/living/victim = target
	if(!isliving(caster) || !isliving(victim) || !victim.mind || !victim.cmode)
		return 0
	if(caster.has_status_effect(/datum/status_effect/buff/ravox_provocation) || victim.has_status_effect(/datum/status_effect/buff/ravox_provocation))
		return 0
	var/cap = clamp(ROUND_UP(caster.get_skill_level(/datum/skill/magic/holy) / 2), 1, 3)
	var/gain = 0
	for(var/stat_key in weighed_stats)
		var/diff = victim.get_stat(stat_key) - caster.get_stat(stat_key)
		var/shift = clamp(round(abs(diff) / 2), 0, cap)
		gain += diff > 0 ? shift : -shift
	if(gain <= 0)
		return 0
	return TRIAL_BASE_SCORE + TRIAL_PER_POINT * gain

#undef JUDGEMENT_SCORE
#undef TUG_SCORE
#undef TUG_SHOOTER_BONUS
#undef TUG_FLEEING_BONUS
#undef WITHSTAND_DOWNED_SCORE
#undef WITHSTAND_OFFBALANCE_SCORE
#undef TRIAL_BASE_SCORE
#undef TRIAL_PER_POINT
