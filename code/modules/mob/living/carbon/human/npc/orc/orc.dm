/mob/living/carbon/human/species/orc/
	MAP_LABEL("ORC")
	name = "orc"
	skin_tone = SKIN_COLOR_GROONN
	hairstyle = "Bald"
	facial_hairstyle = "Shaved"

	race = /datum/species/orc
	gender = MALE
	blood_toll_bucket = STATS_KILLED_ORCS
	bodyparts = list(/obj/item/bodypart/chest, /obj/item/bodypart/head, /obj/item/bodypart/l_arm,
						/obj/item/bodypart/r_arm, /obj/item/bodypart/r_leg, /obj/item/bodypart/l_leg)
	ambushable = FALSE

	base_intents = list(INTENT_HELP, INTENT_DISARM, INTENT_GRAB, /datum/intent/unarmed/claw)
	a_intent = INTENT_HELP
	d_intent = INTENT_PARRY
	possible_mmb_intents = list(INTENT_SPECIAL, INTENT_JUMP, INTENT_KICK, INTENT_BITE)

/mob/living/carbon/human/species/orc/npc
	MAP_LABEL("ORC - SAVAGE")
	npc_archetype = /datum/npc_archetype/orc/savage
	faction = list(FACTION_ORCS, FACTION_STATION)
	ai_controller = /datum/ai_controller/human_npc
	cmode_music = FALSE
	ambush_faction = "orcs"

/mob/living/carbon/human/species/orc/npc/archer
	MAP_LABEL("ORC - ARC")
	npc_archetype = /datum/npc_archetype/orc/savage/archer
	threat_point = THREAT_HIGH

/mob/living/carbon/human/species/orc/npc/footsoldier
	MAP_LABEL("ORC - FOOT")
	npc_archetype = /datum/npc_archetype/orc/footsoldier
	threat_point = THREAT_HIGH
	ambush_faction = "orcs"

/mob/living/carbon/human/species/orc/npc/marauder
	MAP_LABEL("ORC - MARAUD")
	npc_archetype = /datum/npc_archetype/orc/marauder
	threat_point = THREAT_DANGEROUS

/mob/living/carbon/human/species/orc/npc/berserker
	MAP_LABEL("ORC - BERS")
	npc_archetype = /datum/npc_archetype/orc/berserker
	threat_point = THREAT_DANGEROUS

/mob/living/carbon/human/species/orc/npc/warlord
	MAP_LABEL("ORC - WARLRD")
	npc_archetype = /datum/npc_archetype/orc/warlord
	threat_point = THREAT_DEADLY
	boss_class = BOSS_CLASS_WARLORD

/mob/living/carbon/human/species/orc/npc/juggernaut
	MAP_LABEL("ORC - JUGG")
	npc_archetype = /datum/npc_archetype/orc/warlord/juggernaut
	threat_point = THREAT_ELITE
	ambush_faction = "orcs"

/mob/living/carbon/human/species/orc/npc/warlord/infamous
	MAP_LABEL("ORC - WAR INF")
	npc_archetype = /datum/npc_archetype/orc/warlord/infamous
	threat_point = THREAT_APEX

/mob/living/carbon/human/species/orc/npc/warlord/graggarite
	MAP_LABEL("ORC - WAR GR")
	npc_archetype = /datum/npc_archetype/orc/warlord/graggarite
	threat_point = THREAT_ELITE_PLUS

/mob/living/carbon/human/species/orc/npc/juggernaut/infamous
	MAP_LABEL("ORC - JUGG INF")
	npc_archetype = /datum/npc_archetype/orc/warlord/juggernaut/infamous
	threat_point = THREAT_APEX

/mob/living/carbon/human/species/orc/npc/juggernaut/graggarite
	MAP_LABEL("ORC - JUGG GR")
	npc_archetype = /datum/npc_archetype/orc/warlord/juggernaut/graggarite
	threat_point = THREAT_ELITE_PLUS
