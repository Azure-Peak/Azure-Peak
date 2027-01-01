/mob/living/carbon/human/species/human/northern/rogue_etruscan
	MAP_LABEL("ETRUSC - PIKE")
	npc_archetype = /datum/npc_archetype/rogue_etruscan/pikeman
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_HIGH
	ambushable = FALSE
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/human/northern/rogue_etruscan/levy
	MAP_LABEL("ETRUSC - PEON")
	npc_archetype = /datum/npc_archetype/rogue_etruscan/levy
	threat_point = THREAT_MODERATE

/mob/living/carbon/human/species/human/northern/rogue_etruscan/shieldman
	MAP_LABEL("ETRUSC - RODEL")
	npc_archetype = /datum/npc_archetype/rogue_etruscan/shieldman
	threat_point = THREAT_TOUGH

/mob/living/carbon/human/species/human/northern/rogue_etruscan/duelist
	MAP_LABEL("ETRUSC - BRAVO")
	npc_archetype = /datum/npc_archetype/rogue_etruscan/duelist
	threat_point = THREAT_TOUGH

/mob/living/carbon/human/species/human/northern/rogue_etruscan/crossbowman
	MAP_LABEL("ETRUSC - R XBOW")
	npc_archetype = /datum/npc_archetype/rogue_etruscan/crossbowman
	ai_controller = /datum/ai_controller/human_npc/archer

/mob/living/carbon/human/species/human/northern/rogue_etruscan/elite
	MAP_LABEL("ETRUSC - LANCIA")
	npc_archetype = /datum/npc_archetype/rogue_etruscan/elite
	threat_point = THREAT_DEADLY

/mob/living/carbon/human/species/human/northern/rogue_etruscan/vaquero
	MAP_LABEL("ETRUSC - E VAQ")
	npc_archetype = /datum/npc_archetype/rogue_etruscan/vaquero
	threat_point = THREAT_DEADLY

/mob/living/carbon/human/species/human/northern/balestriero/rogue
	MAP_LABEL("ETRUSC - B XBOW")
	npc_archetype = /datum/npc_archetype/infamous/etrusca/balestriero/rogue
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_ELITE

/mob/living/carbon/human/species/human/northern/condottiero/rogue
	MAP_LABEL("ETRUSC - R COND")
	npc_archetype = /datum/npc_archetype/infamous/etrusca/condottiero/rogue
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_ELITE

/mob/living/carbon/human/species/human/northern/vaquero/rogue
	MAP_LABEL("ETRUSC - R VAQ")
	npc_archetype = /datum/npc_archetype/infamous/etrusca/vaquero/rogue
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_ELITE
