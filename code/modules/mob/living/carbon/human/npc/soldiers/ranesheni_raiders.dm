/mob/living/carbon/human/species/human/northern/ranesheni_raider
	MAP_LABEL("RANESH - AKRITA")
	npc_archetype = /datum/npc_archetype/ranesheni_raider/raider
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS)
	threat_point = THREAT_DANGEROUS
	ambushable = FALSE
	cmode = 1
	setparrytime = 30
	a_intent = INTENT_HELP
	d_intent = INTENT_PARRY
	possible_mmb_intents = list(INTENT_BITE, INTENT_JUMP, INTENT_KICK, INTENT_SPECIAL)
	blood_toll_bucket = STATS_KILLED_HIGHWAYMEN

/mob/living/carbon/human/species/human/northern/ranesheni_raider/ambush
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/ranesheni_raider/apprentice
	MAP_LABEL("RANESH - PSILOS")
	npc_archetype = /datum/npc_archetype/ranesheni_raider/raider/apprentice
	threat_point = THREAT_HIGH

/mob/living/carbon/human/species/human/northern/ranesheni_raider/journeyman
	MAP_LABEL("RANESH - JUNDI")
	npc_archetype = /datum/npc_archetype/ranesheni_raider/raider/journeyman
	threat_point = THREAT_TOUGH

/mob/living/carbon/human/species/human/northern/ranesheni_raider/archer
	MAP_LABEL("RANESH - TOXOTE")
	npc_archetype = /datum/npc_archetype/ranesheni_raider/archer

/mob/living/carbon/human/species/human/northern/ranesheni_raider/archer/ambush
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/ranesheni_raider/archer/journeyman
	MAP_LABEL("RANESH - NABBAL")
	npc_archetype = /datum/npc_archetype/ranesheni_raider/archer/journeyman
	threat_point = THREAT_TOUGH

/mob/living/carbon/human/species/human/northern/ranesheni_raider/better_gear
	MAP_LABEL("RANESH - FARIS")
	npc_archetype = /datum/npc_archetype/ranesheni_raider/veteran
	threat_point = THREAT_DANGEROUS_PLUS

/mob/living/carbon/human/species/human/northern/ranesheni_raider/better_gear/ambush
	ambush_faction = "bandits"
