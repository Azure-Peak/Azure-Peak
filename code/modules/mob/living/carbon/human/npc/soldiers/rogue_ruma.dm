/mob/living/carbon/human/species/human/northern/rogue_ruma
	MAP_LABEL("RUMA - FIGHTER")
	npc_archetype = /datum/npc_archetype/rogue_ruma/fighter
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_HIGH
	ambushable = FALSE
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/human/northern/rogue_ruma/exile
	MAP_LABEL("RUMA - EXILE")
	npc_archetype = /datum/npc_archetype/rogue_ruma/exile
	threat_point = THREAT_MODERATE

/mob/living/carbon/human/species/human/northern/rogue_ruma/polearm
	MAP_LABEL("RUMA - POLEARM")
	npc_archetype = /datum/npc_archetype/rogue_ruma/polearm
	threat_point = THREAT_TOUGH

/mob/living/carbon/human/species/human/northern/rogue_ruma/thrower
	MAP_LABEL("RUMA - THROWER")
	npc_archetype = /datum/npc_archetype/rogue_ruma/thrower
	ai_controller = /datum/ai_controller/human_npc/archer

/mob/living/carbon/human/species/human/northern/rogue_ruma/elite
	MAP_LABEL("RUMA - HENCH")
	npc_archetype = /datum/npc_archetype/rogue_ruma/elite
	threat_point = THREAT_DEADLY

/mob/living/carbon/human/species/human/northern/ruma_sasu/rogue
	MAP_LABEL("RUMA - R SASU")
	npc_archetype = /datum/npc_archetype/infamous/ruma/sasu/rogue
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_ELITE
