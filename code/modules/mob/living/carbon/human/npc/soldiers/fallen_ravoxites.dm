/mob/living/carbon/human/species/human/northern/fallen_ravoxite
	MAP_LABEL("RAVOX")
	npc_archetype = /datum/npc_archetype/fallen_ravoxite/footman
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS, FACTION_STATION)
	threat_point = THREAT_TOUGH
	ambushable = FALSE
	d_intent = INTENT_PARRY
	blood_toll_bucket = STATS_KILLED_HIGHWAYMEN

/mob/living/carbon/human/species/human/northern/fallen_ravoxite/crossbowman
	MAP_LABEL("RAVOX - XBOW")
	npc_archetype = /datum/npc_archetype/fallen_ravoxite/crossbowman
	threat_point = THREAT_HIGH

/mob/living/carbon/human/species/human/northern/fallen_ravoxite/templar
	MAP_LABEL("RAVOX - TEMPLR")
	npc_archetype = /datum/npc_archetype/fallen_ravoxite/templar
	threat_point = THREAT_DEADLY

/mob/living/carbon/human/species/human/northern/fallen_ravoxite/acolyte
	MAP_LABEL("RAVOX - ACOLYT")
	npc_archetype = /datum/npc_archetype/fallen_ravoxite/acolyte
	threat_point = THREAT_HIGH + THREAT_CASTER_PREMIUM
