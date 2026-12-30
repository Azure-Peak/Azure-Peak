/mob/living/carbon/human/species/human/northern/azurian_poacher
	MAP_LABEL("POACHER - TRAP")
	npc_archetype = /datum/npc_archetype/azurian_poacher/trapper
	ai_controller = /datum/ai_controller/human_npc/bomber
	faction = list(FACTION_BANDITS, FACTION_WOLFS)
	threat_point = THREAT_HIGH
	ambushable = FALSE
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/human/northern/azurian_poacher/bowman
	MAP_LABEL("POACHER - BOW")
	npc_archetype = /datum/npc_archetype/azurian_poacher/bowman
	ai_controller = /datum/ai_controller/human_npc/archer

/mob/living/carbon/human/species/human/northern/wretch_poacher/rogue
	MAP_LABEL("WRETCH - R POACH")
	npc_archetype = /datum/npc_archetype/infamous/wretch/poacher/rogue
	faction = list(FACTION_BANDITS, FACTION_WOLFS)
	threat_point = THREAT_ELITE
