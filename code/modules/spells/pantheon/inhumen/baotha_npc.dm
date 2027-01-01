#define POWDER_SCORE 45
#define POWDER_CLOSING_BONUS 15
#define JOYRIDE_SCORE 50
#define NUMBING_SCORE 40

/datum/action/cooldown/spell/projectile/blowingdust
	npc_min_range = 1
	npc_max_range = 7

/datum/action/cooldown/spell/projectile/blowingdust/npc_use_chance(atom/target)
	var/mob/living/carbon/victim = target
	if(!iscarbon(victim) || victim.has_status_effect(/datum/status_effect/buff/herozium))
		return 0
	. = POWDER_SCORE
	if(npc_target_closing(victim))
		. += POWDER_CLOSING_BONUS

/datum/action/cooldown/spell/baotha/joyride
	npc_max_range = 2
	npc_targets_allies = TRUE

/datum/action/cooldown/spell/baotha/joyride/npc_ally_need(mob/living/ally)
	if(ally == owner || !iscarbon(ally) || ally.GetComponent(/datum/component/baotha_joyride))
		return 0
	return 1

/datum/action/cooldown/spell/baotha/joyride/npc_use_chance(atom/target)
	if(owner.GetComponent(/datum/component/baotha_joyride))
		return 0
	return JOYRIDE_SCORE

/datum/action/cooldown/spell/baotha/painkiller
	npc_max_range = 7
	npc_targets_allies = TRUE
	self_targetable = TRUE

/datum/action/cooldown/spell/baotha/painkiller/npc_ally_need(mob/living/ally)
	if((ally.mob_biotypes & MOB_UNDEAD) || HAS_TRAIT(ally, TRAIT_NOPAIN) || ally.has_status_effect(/datum/status_effect/buff/vitae))
		return 0
	return npc_ally_engaged(ally) ? 1 : 0

/datum/action/cooldown/spell/baotha/painkiller/npc_use_chance(atom/target)
	return NUMBING_SCORE

#undef POWDER_SCORE
#undef POWDER_CLOSING_BONUS
#undef JOYRIDE_SCORE
#undef NUMBING_SCORE
