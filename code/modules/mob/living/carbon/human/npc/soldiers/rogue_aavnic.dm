/mob/living/carbon/human/species/human/northern/rogue_aavnic
	MAP_LABEL("AAVNIC - SABRE")
	npc_archetype = /datum/npc_archetype/rogue_aavnic/sabreman
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_HIGH
	ambushable = FALSE
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/human/northern/rogue_aavnic/outrider
	MAP_LABEL("AAVNIC - RIDER")
	npc_archetype = /datum/npc_archetype/rogue_aavnic/outrider
	threat_point = THREAT_MODERATE

/mob/living/carbon/human/species/human/northern/rogue_aavnic/shieldman
	MAP_LABEL("AAVNIC - AXE")
	npc_archetype = /datum/npc_archetype/rogue_aavnic/shieldman
	threat_point = THREAT_TOUGH

/mob/living/carbon/human/species/human/northern/rogue_aavnic/archer
	MAP_LABEL("AAVNIC - ARCHER")
	npc_archetype = /datum/npc_archetype/rogue_aavnic/archer
	ai_controller = /datum/ai_controller/human_npc/archer

/mob/living/carbon/human/species/human/northern/rogue_aavnic/elite
	MAP_LABEL("AAVNIC - VET")
	npc_archetype = /datum/npc_archetype/rogue_aavnic/elite
	threat_point = THREAT_DEADLY

/mob/living/carbon/human/species/human/northern/steppesman_druzhina/rogue
	MAP_LABEL("AAVNIC - R DRUZH")
	npc_archetype = /datum/npc_archetype/infamous/steppesman/druzhina/rogue
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_ELITE
