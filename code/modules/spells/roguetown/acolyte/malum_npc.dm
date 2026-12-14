#define HAMMERFALL_SCORE 45
#define HAMMERFALL_EXTRA_HOSTILE_BONUS 15
#define HAMMERFALL_TRACK_CUTOFF 4
#define VIGOR_LOW_ENERGY 0.4
#define VIGOR_SCORE 50

/datum/action/cooldown/spell/malum/hammerfall
	npc_max_range = 3
	require_target_in_pattern = TRUE
	track_target = TRUE
	track_cutoff = HAMMERFALL_TRACK_CUTOFF

/datum/action/cooldown/spell/malum/hammerfall/npc_use_chance(atom/target)
	return npc_strike_score(target, HAMMERFALL_SCORE, HAMMERFALL_EXTRA_HOSTILE_BONUS)

/datum/action/cooldown/spell/malum/vigorousexchange
	npc_max_range = 7

/datum/action/cooldown/spell/malum/vigorousexchange/npc_cast_target(atom/target)
	return owner

/datum/action/cooldown/spell/malum/vigorousexchange/npc_use_chance(atom/target)
	var/mob/living/caster = owner
	if(!isliving(caster) || caster.max_energy <= 0)
		return 0
	if(caster.energy >= caster.max_energy * VIGOR_LOW_ENERGY)
		return 0
	return VIGOR_SCORE

#undef HAMMERFALL_SCORE
#undef HAMMERFALL_EXTRA_HOSTILE_BONUS
#undef HAMMERFALL_TRACK_CUTOFF
#undef VIGOR_LOW_ENERGY
#undef VIGOR_SCORE
