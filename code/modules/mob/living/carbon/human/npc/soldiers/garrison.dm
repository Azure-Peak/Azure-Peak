/mob/living/carbon/human/species/human/northern/manatarms
	npc_archetype = /datum/npc_archetype/garrison/footman
	ai_controller = /datum/ai_controller/human_npc
	d_intent = INTENT_PARRY
	faction = list(FACTION_NEUTRAL)
	ambushable = FALSE
	threat_point = THREAT_DEADLY

/mob/living/carbon/human/species/human/northern/manatarms/skirmisher
	npc_archetype = /datum/npc_archetype/garrison/skirmisher
	ai_controller = /datum/ai_controller/human_npc/archer

/mob/living/carbon/human/species/human/northern/knight
	npc_archetype = /datum/npc_archetype/garrison/knight/mixed
	ai_controller = /datum/ai_controller/human_npc
	d_intent = INTENT_PARRY
	faction = list(FACTION_NEUTRAL)
	ambushable = FALSE
	threat_point = THREAT_ELITE
