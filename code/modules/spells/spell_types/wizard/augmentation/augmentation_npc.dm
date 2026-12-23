#define AUGMENT_BASE_SCORE 20
#define GUIDANCE_ENGAGED_NEED 30
#define BLOOD_RUSH_ENGAGED_NEED 25
#define SURGE_DOWNED_NEED 50

/datum/action/cooldown/spell/augment_buff/npc_ally_need(mob/living/ally)
	return 0

/datum/action/cooldown/spell/augment_buff/npc_use_chance(atom/target)
	var/mob/living/ally = target
	if(!isliving(ally) || ally == owner)
		return 0
	var/need = npc_ally_need(ally)
	if(need <= 0)
		return 0
	return AUGMENT_BASE_SCORE + need

/datum/action/cooldown/spell/augment_buff/guidance
	npc_max_range = SPELL_RANGE_GROUND
	npc_targets_allies = TRUE

/datum/action/cooldown/spell/augment_buff/guidance/npc_ally_need(mob/living/ally)
	if(!ishuman(ally) || ally.has_status_effect(/datum/status_effect/buff/empowered_strike))
		return 0
	return npc_ally_engaged(ally) ? GUIDANCE_ENGAGED_NEED : 0

/datum/action/cooldown/spell/augment_buff/blood_rush
	npc_max_range = SPELL_RANGE_GROUND
	npc_targets_allies = TRUE

/datum/action/cooldown/spell/augment_buff/blood_rush/npc_ally_need(mob/living/ally)
	if(!ishuman(ally) || ally.has_status_effect(/datum/status_effect/buff/adrenaline_rush))
		return 0
	return npc_ally_engaged(ally) ? BLOOD_RUSH_ENGAGED_NEED : 0

/datum/action/cooldown/spell/augment_buff/surge
	npc_max_range = SPELL_RANGE_GROUND
	npc_targets_allies = TRUE

/datum/action/cooldown/spell/augment_buff/surge/npc_ally_need(mob/living/ally)
	if(!ishuman(ally))
		return 0
	if(ally.IsKnockdown() || ally.IsStun() || ally.IsParalyzed() || ally.IsImmobilized() || ally.IsUnconscious())
		return SURGE_DOWNED_NEED
	if(ally.has_status_effect(/datum/status_effect/incapacitating/off_balanced))
		return SURGE_DOWNED_NEED
	return 0

#undef AUGMENT_BASE_SCORE
#undef GUIDANCE_ENGAGED_NEED
#undef BLOOD_RUSH_ENGAGED_NEED
#undef SURGE_DOWNED_NEED
