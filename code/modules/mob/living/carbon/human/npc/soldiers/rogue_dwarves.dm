/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf
	MAP_LABEL("DWARF - ROGUE")
	npc_archetype = /datum/npc_archetype/rogue_dwarf/warrior
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS, FACTION_STATION)
	threat_point = THREAT_TOUGH
	ambushable = FALSE
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf/shieldbearer
	MAP_LABEL("DWARF - SHLD")
	npc_archetype = /datum/npc_archetype/rogue_dwarf/shieldbearer

/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf/crossbowman
	MAP_LABEL("DWARF - XBOW")
	npc_archetype = /datum/npc_archetype/rogue_dwarf/crossbowman
	ai_controller = /datum/ai_controller/human_npc/archer
	threat_point = THREAT_HIGH

/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf/miner
	MAP_LABEL("DWARF - MINER")
	npc_archetype = /datum/npc_archetype/rogue_dwarf/miner
	threat_point = THREAT_MODERATE

/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf/miner/bomber
	MAP_LABEL("DWARF - BOMB")
	npc_archetype = /datum/npc_archetype/rogue_dwarf/miner/bomber
	ai_controller = /datum/ai_controller/human_npc/bomber
	threat_point = THREAT_HIGH

/mob/living/carbon/human/species/dwarf/mountain/grudgebearer_soldier/rogue
	MAP_LABEL("DWARF - R DRENG")
	npc_archetype = /datum/npc_archetype/infamous/dwarf/grudgebearer_soldier/rogue
	faction = list(FACTION_BANDITS, FACTION_STATION)
	threat_point = THREAT_ELITE

/mob/living/carbon/human/species/dwarf/mountain/trollslayer/rogue
	MAP_LABEL("DWARF - R HRNVLF")
	npc_archetype = /datum/npc_archetype/infamous/dwarf/trollslayer/rogue
	faction = list(FACTION_BANDITS, FACTION_STATION)
	threat_point = THREAT_ELITE
