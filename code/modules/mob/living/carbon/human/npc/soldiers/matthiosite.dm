/mob/living/carbon/human/species/human/northern/matthiosite
	MAP_LABEL("MATTH - BANDIT")
	npc_archetype = /datum/npc_archetype/matthiosite/bandit
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	threat_point = THREAT_TOUGH
	ambushable = FALSE
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/human/northern/matthiosite/thug
	MAP_LABEL("MATTH - THUG")
	npc_archetype = /datum/npc_archetype/matthiosite/thug
	threat_point = THREAT_MODERATE

/mob/living/carbon/human/species/human/northern/matthiosite/cutpurse
	MAP_LABEL("MATTH - CUTPURS")
	npc_archetype = /datum/npc_archetype/matthiosite/cutpurse
	threat_point = THREAT_HIGH
	d_intent = INTENT_DODGE

/mob/living/carbon/human/species/human/northern/matthiosite/crossbowman
	MAP_LABEL("MATTH - XBOW")
	npc_archetype = /datum/npc_archetype/matthiosite/crossbowman
	ai_controller = /datum/ai_controller/human_npc/archer
	threat_point = THREAT_HIGH
	d_intent = INTENT_DODGE

/mob/living/carbon/human/species/human/northern/matthiosite/elite
	MAP_LABEL("MATTH - ELITE")
	npc_archetype = /datum/npc_archetype/matthiosite/elite
	threat_point = THREAT_DEADLY

/mob/living/carbon/human/species/human/northern/matthiosite/heretic
	MAP_LABEL("MATTH - HERETIC")
	npc_archetype = /datum/npc_archetype/matthiosite/heretic
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	threat_point = THREAT_DEADLY + THREAT_CASTER_PREMIUM

/mob/living/carbon/human/species/human/northern/matthiosite/templar
	MAP_LABEL("MATTH - TEMPLAR")
	npc_archetype = /datum/npc_archetype/matthiosite/templar
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	threat_point = THREAT_ELITE_PLUS

/mob/living/carbon/human/species/human/northern/wretch_free_blade/rogue
	MAP_LABEL("MATTH - FREE BL")
	npc_archetype = /datum/npc_archetype/infamous/wretch/free_blade/rogue
	threat_point = THREAT_ELITE
