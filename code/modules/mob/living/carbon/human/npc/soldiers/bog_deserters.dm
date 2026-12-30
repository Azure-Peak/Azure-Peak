/mob/living/carbon/human/species/human/northern/bog_deserters
	MAP_LABEL("BOGDES")
	npc_archetype = /datum/npc_archetype/bog_deserter/mixed
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_DANGEROUS
	ambushable = FALSE
	cmode = 1
	setparrytime = 30
	a_intent = INTENT_HELP
	d_intent = INTENT_PARRY
	possible_mmb_intents = list(INTENT_BITE, INTENT_JUMP, INTENT_KICK, INTENT_SPECIAL)
	blood_toll_bucket = STATS_KILLED_BOGMEN

/mob/living/carbon/human/species/human/northern/bog_deserters/ambush
	threat_point = THREAT_DANGEROUS
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/bog_deserters/better_gear
	MAP_LABEL("BOGDES - HARD")
	npc_archetype = /datum/npc_archetype/bog_deserter/better_gear
	faction = list(FACTION_BANDITS, FACTION_STATION)

/mob/living/carbon/human/species/human/northern/bog_deserters/better_gear/ambush
	threat_point = THREAT_DANGEROUS

/mob/living/carbon/human/species/human/northern/bog_deserters/tosser
	MAP_LABEL("BOGDES - TOSS")
	npc_archetype = /datum/npc_archetype/bog_deserter/tosser

/mob/living/carbon/human/species/human/northern/bog_deserters/tosser/ambush
	threat_point = THREAT_DANGEROUS
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/bog_deserters/tosser/better_gear
	MAP_LABEL("BOGDES - TOSS HD")
	npc_archetype = /datum/npc_archetype/bog_deserter/tosser/better_gear

/mob/living/carbon/human/species/human/northern/bog_deserters/tosser/better_gear/ambush
	threat_point = THREAT_DANGEROUS

/mob/living/carbon/human/species/human/northern/bog_deserters/archer
	MAP_LABEL("BOGDES - ARC")
	npc_archetype = /datum/npc_archetype/bog_deserter/archer

/mob/living/carbon/human/species/human/northern/bog_deserters/archer/ambush
	threat_point = THREAT_DANGEROUS
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/bog_deserters/crossbowman
	MAP_LABEL("BOGDES - XBOW")
	npc_archetype = /datum/npc_archetype/bog_deserter/crossbowman

/mob/living/carbon/human/species/human/northern/bog_deserters/crossbowman/ambush
	threat_point = THREAT_DANGEROUS
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/bog_deserters/marshal
	MAP_LABEL("BOGDES - MARSH")
	npc_archetype = /datum/npc_archetype/bog_deserter/better_gear/marshal
	threat_point = THREAT_ELITE

/mob/living/carbon/human/species/human/northern/bog_deserters/marshal/ambush
	threat_point = THREAT_ELITE
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/bog_deserters/caster
	MAP_LABEL("BOGDES - MAGE")
	npc_archetype = /datum/npc_archetype/bog_deserter/caster/mixed
	threat_point = THREAT_DANGEROUS + THREAT_CASTER_PREMIUM
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/bog_deserters/caster/pyromancer
	MAP_LABEL("BOGDES - PYRO")
	npc_archetype = /datum/npc_archetype/bog_deserter/caster/pyromancer

/mob/living/carbon/human/species/human/northern/bog_deserters/caster/geomancer
	MAP_LABEL("BOGDES - GEO")
	npc_archetype = /datum/npc_archetype/bog_deserter/caster/geomancer

/mob/living/carbon/human/species/human/northern/bog_deserters/caster/cryomancer
	MAP_LABEL("BOGDES - CRYO")
	npc_archetype = /datum/npc_archetype/bog_deserter/caster/cryomancer

/mob/living/carbon/human/species/human/northern/bog_deserters/caster/ferramancer
	MAP_LABEL("BOGDES - FERRA")
	npc_archetype = /datum/npc_archetype/bog_deserter/caster/ferramancer

/mob/living/carbon/human/species/human/northern/bog_deserters/phalangite
	MAP_LABEL("BOGDES - PHAL")
	npc_archetype = /datum/npc_archetype/bog_deserter/phalangite
	threat_point = THREAT_DANGEROUS + THREAT_CASTER_PREMIUM + THREAT_SPELLBLADE_PREMIUM
	ambush_faction = "bandits"
