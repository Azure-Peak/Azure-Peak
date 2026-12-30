/mob/living/carbon/human/species/human/northern/freebooter
	MAP_LABEL("FREEBTR - CUTLASS")
	npc_archetype = /datum/npc_archetype/freebooter/cutthroat
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_HIGH
	ambushable = FALSE
	d_intent = INTENT_DODGE

/mob/living/carbon/human/species/human/northern/freebooter/deckhand
	MAP_LABEL("FREEBTR - DECK")
	npc_archetype = /datum/npc_archetype/freebooter/deckhand
	threat_point = THREAT_MODERATE

/mob/living/carbon/human/species/human/northern/freebooter/bruiser
	MAP_LABEL("FREEBTR - BRUISER")
	npc_archetype = /datum/npc_archetype/freebooter/bruiser
	threat_point = THREAT_TOUGH
	d_intent = INTENT_PARRY

/mob/living/carbon/human/species/human/northern/freebooter/crossbowman
	MAP_LABEL("FREEBTR - XBOW")
	npc_archetype = /datum/npc_archetype/freebooter/crossbowman
	ai_controller = /datum/ai_controller/human_npc/archer

/mob/living/carbon/human/species/human/northern/freebooter/mate
	MAP_LABEL("FREEBTR - MATE")
	npc_archetype = /datum/npc_archetype/freebooter/mate
	threat_point = THREAT_DEADLY
	d_intent = INTENT_PARRY
