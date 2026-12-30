/mob/living/carbon/human/species/human/northern/searaider
	MAP_LABEL("RAIDER")
	npc_archetype = /datum/npc_archetype/searaider
	ai_controller = /datum/ai_controller/human_npc
	d_intent = INTENT_PARRY
	faction = list(FACTION_GRONNMEN, FACTION_STATION)
	ambushable = FALSE
	blood_toll_bucket = STATS_KILLED_GRONNMEN

/mob/living/carbon/human/species/human/northern/searaider/ambush
	threat_point = THREAT_TOUGH
	ambush_faction = "raiders"

/mob/living/carbon/human/species/human/northern/searaider/initiate
	MAP_LABEL("RAIDER - INIT")
	npc_archetype = /datum/npc_archetype/searaider/initiate
	threat_point = THREAT_HIGH
	ambush_faction = "raiders"

/mob/living/carbon/human/species/human/northern/searaider/archer
	MAP_LABEL("RAIDER - ARC")
	npc_archetype = /datum/npc_archetype/searaider/archer

/mob/living/carbon/human/species/human/northern/searaider/archer/ambush
	threat_point = THREAT_TOUGH
	ambush_faction = "raiders"

/mob/living/carbon/human/species/human/northern/searaider/archer/ambush/reaver
	MAP_LABEL("RAIDER - REAVER")
	npc_archetype = /datum/npc_archetype/searaider/archer/reaver

/mob/living/carbon/human/species/human/northern/searaider/archer/initiate
	MAP_LABEL("RAIDER - ARC IN")
	npc_archetype = /datum/npc_archetype/searaider/archer/initiate
	threat_point = THREAT_HIGH
	ambush_faction = "raiders"

/mob/living/carbon/human/species/human/northern/searaider/huscarl
	MAP_LABEL("RAIDER - HUSC")
	npc_archetype = /datum/npc_archetype/searaider/huscarl
	threat_point = THREAT_DEADLY

/mob/living/carbon/human/species/human/northern/searaider/huscarl/ambush
	threat_point = THREAT_DEADLY
	ambush_faction = "raiders"

/mob/living/carbon/human/species/human/northern/searaider/berserker
	MAP_LABEL("RAIDER - BERS")
	npc_archetype = /datum/npc_archetype/searaider/berserker
	threat_point = THREAT_ELITE
	boss_class = BOSS_CLASS_BERSERKER

/mob/living/carbon/human/species/human/northern/searaider/shaman
	MAP_LABEL("RAIDER - SHAMAN")
	npc_archetype = /datum/npc_archetype/searaider/shaman
	threat_point = THREAT_TOUGH + THREAT_CASTER_PREMIUM
	ambush_faction = "raiders"

/mob/living/carbon/human/species/human/northern/searaider/caster
	MAP_LABEL("RAIDER - MAGE")
	npc_archetype = /datum/npc_archetype/searaider/caster/mixed
	threat_point = THREAT_TOUGH + THREAT_CASTER_PREMIUM
	ambush_faction = "raiders"

/mob/living/carbon/human/species/human/northern/searaider/caster/pyromancer
	MAP_LABEL("RAIDER - PYRO")
	npc_archetype = /datum/npc_archetype/searaider/caster/pyromancer

/mob/living/carbon/human/species/human/northern/searaider/caster/ferramancer
	MAP_LABEL("RAIDER - FERRA")
	npc_archetype = /datum/npc_archetype/searaider/caster/ferramancer

/mob/living/carbon/human/species/human/northern/searaider/caster/cryomancer
	MAP_LABEL("RAIDER - CRYO")
	npc_archetype = /datum/npc_archetype/searaider/caster/cryomancer
