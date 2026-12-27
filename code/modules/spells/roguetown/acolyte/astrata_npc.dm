#define SACRED_FLAME_SCORE 45
#define SACRED_FLAME_SHOOTER_BONUS 20
#define SACRED_FLAME_FLEEING_BONUS 15

/datum/action/cooldown/spell/projectile/sacred_flame
	npc_min_range = 2
	npc_max_range = 7

/datum/action/cooldown/spell/projectile/sacred_flame/npc_use_chance(atom/target)
	var/mob/living/victim = target
	if(!isliving(victim))
		return 0
	. = SACRED_FLAME_SCORE
	if(npc_target_shooting(victim))
		. += SACRED_FLAME_SHOOTER_BONUS
	if(npc_target_fleeing(victim))
		. += SACRED_FLAME_FLEEING_BONUS

#undef SACRED_FLAME_SCORE
#undef SACRED_FLAME_SHOOTER_BONUS
#undef SACRED_FLAME_FLEEING_BONUS
