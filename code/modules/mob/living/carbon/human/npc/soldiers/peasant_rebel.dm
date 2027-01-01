/mob/living/carbon/human/species/human/northern/peasant_rebel
	MAP_LABEL("REBEL - MILITIA")
	npc_archetype = /datum/npc_archetype/peasant_rebel/militiaman
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_MODERATE
	ambushable = FALSE
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/human/northern/peasant_rebel/peasant
	MAP_LABEL("REBEL - PEASANT")
	npc_archetype = /datum/npc_archetype/peasant_rebel/peasant
	threat_point = THREAT_LOW

/mob/living/carbon/human/species/human/northern/peasant_rebel/shieldman
	MAP_LABEL("REBEL - SHIELD")
	npc_archetype = /datum/npc_archetype/peasant_rebel/shieldman
	threat_point = THREAT_HIGH

/mob/living/carbon/human/species/human/northern/peasant_rebel/bowman
	MAP_LABEL("REBEL - BOW")
	npc_archetype = /datum/npc_archetype/peasant_rebel/bowman
	ai_controller = /datum/ai_controller/human_npc/archer

/mob/living/carbon/human/species/human/northern/peasant_rebel/bomber
	MAP_LABEL("REBEL - BOMB")
	npc_archetype = /datum/npc_archetype/peasant_rebel/bomber
	ai_controller = /datum/ai_controller/human_npc/bomber
	threat_point = THREAT_HIGH
