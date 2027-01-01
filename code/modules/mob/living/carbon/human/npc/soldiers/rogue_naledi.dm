/mob/living/carbon/human/species/human/northern/rogue_naledi
	MAP_LABEL("NALEDI - RALIND")
	npc_archetype = /datum/npc_archetype/rogue_naledi/soldier
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_HIGH
	ambushable = FALSE
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/human/northern/rogue_naledi/levy
	MAP_LABEL("NALEDI - GHAFIR")
	npc_archetype = /datum/npc_archetype/rogue_naledi/levy
	threat_point = THREAT_MODERATE

/mob/living/carbon/human/species/human/northern/rogue_naledi/shieldman
	MAP_LABEL("NALEDI - SHIELD")
	npc_archetype = /datum/npc_archetype/rogue_naledi/shieldman
	threat_point = THREAT_TOUGH

/mob/living/carbon/human/species/human/northern/rogue_naledi/archer
	MAP_LABEL("NALEDI - ARCHER")
	npc_archetype = /datum/npc_archetype/rogue_naledi/archer
	ai_controller = /datum/ai_controller/human_npc/archer

/mob/living/carbon/human/species/human/northern/rogue_naledi/caster
	MAP_LABEL("NALEDI - WARSCH")
	npc_archetype = /datum/npc_archetype/rogue_naledi/caster
	ai_controller = /datum/ai_controller/human_npc/caster
	threat_point = THREAT_HIGH + THREAT_CASTER_PREMIUM

/mob/living/carbon/human/species/human/northern/rogue_naledi/elite
	MAP_LABEL("NALEDI - BILAM")
	npc_archetype = /datum/npc_archetype/rogue_naledi/elite
	threat_point = THREAT_DEADLY

/mob/living/carbon/human/species/human/northern/rogue_naledi/pontifex
	MAP_LABEL("NALEDI - E PONT")
	npc_archetype = /datum/npc_archetype/rogue_naledi/pontifex
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	threat_point = THREAT_DANGEROUS + THREAT_CASTER_PREMIUM + THREAT_SPELLBLADE_PREMIUM

/mob/living/carbon/human/species/human/northern/naledi_hierophant/rogue
	MAP_LABEL("NALEDI - R HIER")
	npc_archetype = /datum/npc_archetype/infamous/naledi/hierophant/rogue
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_ELITE

/mob/living/carbon/human/species/human/northern/naledi_pontifex/rogue
	MAP_LABEL("NALEDI - R PONT")
	npc_archetype = /datum/npc_archetype/infamous/naledi/pontifex/rogue
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_ELITE
