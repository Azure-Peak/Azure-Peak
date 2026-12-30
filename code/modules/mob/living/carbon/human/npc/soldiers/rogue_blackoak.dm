/mob/living/carbon/human/species/elf/wood/grovewalker
	MAP_LABEL("BLKOAK - GROVE")
	npc_archetype = /datum/npc_archetype/grovewalker/warrior
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS, FACTION_STATION)
	threat_point = THREAT_TOUGH
	ambushable = FALSE
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/elf/wood/grovewalker/shieldbearer
	MAP_LABEL("BLKOAK - SHLD")
	npc_archetype = /datum/npc_archetype/grovewalker/shieldbearer

/mob/living/carbon/human/species/elf/wood/grovewalker/archer
	MAP_LABEL("BLKOAK - ARC")
	npc_archetype = /datum/npc_archetype/grovewalker/archer
	ai_controller = /datum/ai_controller/human_npc/archer
	threat_point = THREAT_HIGH

/mob/living/carbon/human/species/elf/wood/grovewalker/initiate
	MAP_LABEL("BLKOAK - INIT")
	npc_archetype = /datum/npc_archetype/grovewalker/initiate
	threat_point = THREAT_MODERATE

/mob/living/carbon/human/species/elf/wood/blackoak_guardian/rogue
	MAP_LABEL("BLKOAK - R GRD")
	npc_archetype = /datum/npc_archetype/infamous/blackoak/guardian/rogue
	faction = list(FACTION_BANDITS, FACTION_STATION)
	threat_point = THREAT_ELITE

/mob/living/carbon/human/species/elf/wood/blackoak_adept/rogue
	MAP_LABEL("BLKOAK - R ADP")
	npc_archetype = /datum/npc_archetype/infamous/blackoak/adept/rogue
	faction = list(FACTION_BANDITS, FACTION_STATION)
	threat_point = THREAT_ELITE + THREAT_CASTER_PREMIUM + THREAT_SPELLBLADE_PREMIUM

/mob/living/carbon/human/species/elf/wood/blackoak_ranger/rogue
	MAP_LABEL("BLKOAK - R RNG")
	npc_archetype = /datum/npc_archetype/infamous/blackoak/ranger/rogue
	faction = list(FACTION_BANDITS, FACTION_STATION)
	threat_point = THREAT_ELITE
