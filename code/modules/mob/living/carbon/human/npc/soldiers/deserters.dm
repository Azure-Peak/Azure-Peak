/mob/living/carbon/human/species/human/northern/deserter
	MAP_LABEL("DESERT - FOOT")
	npc_archetype = /datum/npc_archetype/deserter/footman
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS, FACTION_STATION)
	threat_point = THREAT_DANGEROUS
	ambushable = FALSE
	d_intent = INTENT_PARRY
	blood_toll_bucket = STATS_KILLED_HIGHWAYMEN

/mob/living/carbon/human/species/human/northern/deserter/peasant
	MAP_LABEL("DESERT - PEAS")
	npc_archetype = /datum/npc_archetype/deserter/peasant
	threat_point = THREAT_LOW

/mob/living/carbon/human/species/human/northern/deserter/levyman
	MAP_LABEL("DESERT - LEVY")
	npc_archetype = /datum/npc_archetype/deserter/levyman
	threat_point = THREAT_MODERATE

/mob/living/carbon/human/species/human/northern/deserter/armsman
	MAP_LABEL("DESERT - ARMS")
	npc_archetype = /datum/npc_archetype/deserter/armsman
	threat_point = THREAT_TOUGH

/mob/living/carbon/human/species/human/northern/deserter/shieldman
	MAP_LABEL("DESERT - SHLD")
	npc_archetype = /datum/npc_archetype/deserter/shieldman

/mob/living/carbon/human/species/human/northern/deserter/skirmisher
	MAP_LABEL("DESERT - ARC")
	npc_archetype = /datum/npc_archetype/deserter/skirmisher
	ai_controller = /datum/ai_controller/human_npc/archer

/mob/living/carbon/human/species/human/northern/deserter/knight
	MAP_LABEL("DESERT - KNIGHT")
	npc_archetype = /datum/npc_archetype/garrison/knight/mixed/deserter
	threat_point = THREAT_ELITE

/mob/living/carbon/human/species/human/northern/militia/deserter/black
	MAP_LABEL("DESERT - MILITIA")
	npc_archetype = /datum/npc_archetype/militia/deserter/black

/mob/living/carbon/human/species/human/northern/wretch_disgraced_knight/deserter
	MAP_LABEL("DESERT - BOSS")
	npc_archetype = /datum/npc_archetype/infamous/wretch/disgraced_knight/deserter
	threat_point = THREAT_ELITE
