/mob/living/carbon/human/species/human/northern/baothan
	MAP_LABEL("BAOTHA - CULTIST")
	npc_archetype = /datum/npc_archetype/baothan/cultist
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_DUNDEAD)
	threat_point = THREAT_MODERATE
	ambushable = FALSE
	d_intent = INTENT_DODGE

/mob/living/carbon/human/species/human/northern/baothan/knifeman
	MAP_LABEL("BAOTHA - KNIFE")
	npc_archetype = /datum/npc_archetype/baothan/knifeman
	threat_point = THREAT_HIGH

/mob/living/carbon/human/species/human/northern/baothan/spearman
	MAP_LABEL("BAOTHA - SPEAR")
	npc_archetype = /datum/npc_archetype/baothan/spearman
	threat_point = THREAT_TOUGH
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/human/northern/baothan/elite
	MAP_LABEL("BAOTHA - ELITE")
	npc_archetype = /datum/npc_archetype/baothan/elite
	threat_point = THREAT_DEADLY
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/human/northern/baothan/heretic
	MAP_LABEL("BAOTHA - HERETIC")
	npc_archetype = /datum/npc_archetype/baothan/heretic
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	threat_point = THREAT_DEADLY + THREAT_CASTER_PREMIUM
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/human/northern/baothan/templar
	MAP_LABEL("BAOTHA - TEMPLAR")
	npc_archetype = /datum/npc_archetype/baothan/templar
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	threat_point = THREAT_ELITE_PLUS
