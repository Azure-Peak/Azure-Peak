/mob/living/carbon/human/species/human/northern/rogue_routier
	MAP_LABEL("ROUTIER - VOUGE")
	npc_archetype = /datum/npc_archetype/rogue_routier/vougier
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_HIGH
	ambushable = FALSE
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/human/northern/rogue_routier/guisarmier
	MAP_LABEL("ROUTIER - GUISAR")
	npc_archetype = /datum/npc_archetype/rogue_routier/guisarmier

/mob/living/carbon/human/species/human/northern/rogue_routier/sergeant
	MAP_LABEL("ROUTIER - SERGNT")
	npc_archetype = /datum/npc_archetype/rogue_routier/sergeant

/mob/living/carbon/human/species/human/northern/rogue_routier/levy
	MAP_LABEL("ROUTIER - LEVY")
	npc_archetype = /datum/npc_archetype/rogue_routier/levy
	threat_point = THREAT_MODERATE

/mob/living/carbon/human/species/human/northern/rogue_routier/shieldman
	MAP_LABEL("ROUTIER - SHIELD")
	npc_archetype = /datum/npc_archetype/rogue_routier/shieldman
	threat_point = THREAT_TOUGH

/mob/living/carbon/human/species/human/northern/rogue_routier/crossbowman
	MAP_LABEL("ROUTIER - XBOW")
	npc_archetype = /datum/npc_archetype/rogue_routier/crossbowman
	ai_controller = /datum/ai_controller/human_npc/archer

/mob/living/carbon/human/species/human/northern/rogue_routier/elite
	MAP_LABEL("ROUTIER - CHEV")
	npc_archetype = /datum/npc_archetype/rogue_routier/elite
	threat_point = THREAT_DEADLY

/mob/living/carbon/human/species/human/northern/routier/longsword/rogue
	MAP_LABEL("ROUTIER - R LSWD")
	npc_archetype = /datum/npc_archetype/infamous/routier/longsword/rogue
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_ELITE
