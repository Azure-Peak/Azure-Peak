/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian
	MAP_LABEL("R GRENZ - HALB")
	npc_archetype = /datum/npc_archetype/rogue_grenzelhoftian/halberdier
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_HIGH
	ambushable = FALSE
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian/recruit
	MAP_LABEL("R GRENZ - RECRUIT")
	npc_archetype = /datum/npc_archetype/rogue_grenzelhoftian/recruit
	threat_point = THREAT_MODERATE

/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian/shieldman
	MAP_LABEL("R GRENZ - SWORD")
	npc_archetype = /datum/npc_archetype/rogue_grenzelhoftian/shieldman
	threat_point = THREAT_TOUGH

/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian/crossbowman
	MAP_LABEL("R GRENZ - XBOW")
	npc_archetype = /datum/npc_archetype/rogue_grenzelhoftian/crossbowman
	ai_controller = /datum/ai_controller/human_npc/archer

/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian/elite
	MAP_LABEL("R GRENZ - DOPPEL")
	npc_archetype = /datum/npc_archetype/rogue_grenzelhoftian/elite
	threat_point = THREAT_DEADLY

/mob/living/carbon/human/species/human/northern/grenzelhoft_gefechtsgelehrter/rogue
	MAP_LABEL("GRENZ - R MAGE")
	npc_archetype = /datum/npc_archetype/infamous/grenzelhoft/gefechtsgelehrter/mixed/rogue
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_ELITE
