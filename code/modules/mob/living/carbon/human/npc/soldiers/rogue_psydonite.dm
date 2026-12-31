/mob/living/carbon/human/species/human/northern/rogue_psydonite
	MAP_LABEL("PSYDON - DISCI")
	npc_archetype = /datum/npc_archetype/rogue_psydonite/disciple
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_HIGH
	ambushable = FALSE
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/human/northern/rogue_psydonite/confessor
	MAP_LABEL("PSYDON - CONFES")
	npc_archetype = /datum/npc_archetype/rogue_psydonite/confessor
	d_intent = INTENT_DODGE

/mob/living/carbon/human/species/human/northern/rogue_psydonite/levy
	MAP_LABEL("PSYDON - DEVOTE")
	npc_archetype = /datum/npc_archetype/rogue_psydonite/levy
	threat_point = THREAT_MODERATE

/mob/living/carbon/human/species/human/northern/rogue_psydonite/shieldman
	MAP_LABEL("PSYDON - TEMPL")
	npc_archetype = /datum/npc_archetype/rogue_psydonite/shieldman
	threat_point = THREAT_TOUGH

/mob/living/carbon/human/species/human/northern/rogue_psydonite/crossbowman
	MAP_LABEL("PSYDON - CHASS")
	npc_archetype = /datum/npc_archetype/rogue_psydonite/crossbowman
	ai_controller = /datum/ai_controller/human_npc/archer

/mob/living/carbon/human/species/human/northern/rogue_psydonite/psyaltrist
	MAP_LABEL("PSYDON - PSYALT")
	npc_archetype = /datum/npc_archetype/rogue_psydonite/psyaltrist
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	d_intent = INTENT_DODGE
	threat_point = THREAT_HIGH + THREAT_CASTER_PREMIUM

/mob/living/carbon/human/species/human/northern/rogue_psydonite/elite
	MAP_LABEL("PSYDON - ADJUD")
	npc_archetype = /datum/npc_archetype/rogue_psydonite/elite
	threat_point = THREAT_DEADLY

/mob/living/carbon/human/species/human/northern/rogue_psydonite/sojourner
	MAP_LABEL("PSYDON - SOJOUR")
	npc_archetype = /datum/npc_archetype/rogue_psydonite/sojourner
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	threat_point = THREAT_DANGEROUS + THREAT_CASTER_PREMIUM + THREAT_SPELLBLADE_PREMIUM

/mob/living/carbon/human/species/human/northern/rogue_inquisitor/rogue
	MAP_LABEL("PSYDON - R INQ")
	npc_archetype = /datum/npc_archetype/infamous/inquisition/inquisitor/rogue
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_ELITE

/mob/living/carbon/human/species/human/northern/rogue_ordinator/rogue
	MAP_LABEL("PSYDON - R ORD")
	npc_archetype = /datum/npc_archetype/infamous/inquisition/ordinator/rogue
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_ELITE
