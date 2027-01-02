#define MAMMONITE_SCORE 50
#define NPC_MAMMONITE_MAX 25
#define EQUALIZE_SCORE 45

/datum/action/cooldown/spell/matthios/mammonite
	npc_max_range = 2

/datum/action/cooldown/spell/matthios/mammonite/get_investment_range(mob/living/carbon/human/H)
	if(!H.client)
		return list(min_mammon, NPC_MAMMONITE_MAX)
	return ..()

/datum/action/cooldown/spell/matthios/mammonite/npc_cast_target(atom/target)
	return owner

/datum/action/cooldown/spell/matthios/mammonite/npc_use_chance(atom/target)
	var/mob/living/caster = owner
	if(!isliving(caster) || !isliving(target) || caster.has_status_effect(/datum/status_effect/buff/mammonite))
		return 0
	return MAMMONITE_SCORE

/datum/action/cooldown/spell/matthios/equalize
	npc_max_range = SPELL_RANGE_AURA

/datum/action/cooldown/spell/matthios/equalize/npc_use_chance(atom/target)
	var/mob/living/victim = target
	if(!isliving(victim) || victim.has_status_effect(/datum/status_effect/debuff/equalizedebuff) || victim.has_status_effect(/datum/status_effect/debuff/equalizedebuff_noble))
		return 0
	return EQUALIZE_SCORE

#undef MAMMONITE_SCORE
#undef NPC_MAMMONITE_MAX
#undef EQUALIZE_SCORE
