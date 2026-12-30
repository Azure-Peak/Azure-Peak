/mob/living/carbon/human/species/human/northern/militia
	MAP_LABEL("MILITIA")
	npc_archetype = /datum/npc_archetype/militia
	ai_controller = /datum/ai_controller/human_npc
	d_intent = INTENT_PARRY
	faction = list(FACTION_NEUTRAL)
	ambushable = FALSE

/mob/living/carbon/human/species/human/northern/militia/ambush

/mob/living/carbon/human/species/human/northern/militia/guard

/mob/living/carbon/human/species/human/northern/militia/bowman
	MAP_LABEL("MILITIA - ARC")
	npc_archetype = /datum/npc_archetype/militia/bowman

/mob/living/carbon/human/species/human/northern/militia/deserter
	MAP_LABEL("MILITIA - DESERT")
	npc_archetype = /datum/npc_archetype/militia/deserter
	threat_point = THREAT_MODERATE
	ambush_faction = "bandits"
	faction = list(FACTION_BANDITS, FACTION_STATION)
