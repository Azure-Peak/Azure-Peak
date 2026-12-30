/mob/living/carbon/human/species/human/northern/border_reiver/
	MAP_LABEL("REIVER")
	gm_hidden = TRUE
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_REIVER)
	ambushable = FALSE
	cmode = 1
	setparrytime = 30
	a_intent = INTENT_HELP
	d_intent = INTENT_PARRY
	possible_mmb_intents = list(INTENT_BITE, INTENT_JUMP, INTENT_KICK, INTENT_SPECIAL)

/mob/living/carbon/human/species/human/northern/border_reiver/lowgear
	MAP_LABEL("REIVER - LOW")
	gm_hidden = FALSE
	npc_archetype = /datum/npc_archetype/border_reiver/lowgear

/mob/living/carbon/human/species/human/northern/border_reiver/lowgear/ambush

/mob/living/carbon/human/species/human/northern/border_reiver/midgear
	MAP_LABEL("REIVER - MID")
	gm_hidden = FALSE
	npc_archetype = /datum/npc_archetype/border_reiver/midgear

/mob/living/carbon/human/species/human/northern/border_reiver/midgear/ambush

/mob/living/carbon/human/species/human/northern/border_reiver/highgear
	MAP_LABEL("REIVER - HIGH")
	gm_hidden = FALSE
	npc_archetype = /datum/npc_archetype/border_reiver/highgear

/mob/living/carbon/human/species/human/northern/border_reiver/highgear/ambush

//Simple Mobs

/mob/living/simple_animal/hostile/rogue/border_reiver_crossbow
	name = "Reiver Crossbowman"
	icon = 'icons/mob/border_reivers.dmi'
	faction = list(FACTION_REIVER)
	icon_state = "reiver_crossbow"
	icon_living = "reiver_crossbow"
	icon_dead = "reiver_crossbow_dead"
	projectiletype = /obj/projectile/bullet/reusable/bolt
	projectilesound = 'sound/combat/Ranged/crossbow-small-shot-01.ogg'
	ranged = 1
	ranged_cooldown_time = 150
	check_friendly_fire = 1
	health = 200
	maxHealth = 200
	ai_controller = /datum/ai_controller/reiver_crossbow
	gender = MALE
	mob_biotypes = MOB_HUMANOID
	STACON = 13
	STASTR = 14
	STASPD = 14
	limb_destroyer = 0
	attack_verb_continuous = "bashes"
	attack_verb_simple = "bash"
	attack_sound = 'sound/blank.ogg'
	canparry = TRUE
	d_intent = INTENT_PARRY
	defprob = 50
	speak_emote = list("grunts")
	footstep_type = FOOTSTEP_MOB_BAREFOOT
	del_on_death = FALSE

/mob/living/simple_animal/hostile/rogue/border_reiver_lance_rider
	mob_size = MOB_SIZE_LARGE
	name = "Reiver Rider"
	faction = list(FACTION_REIVER)
	icon = 'icons/roguetown/mob/monster/reiver_rider.dmi'
	base_intents = list(/datum/intent/simple/spear/reiver_rider_lancer,)
	icon_state = "lance_rider"
	icon_living = "lance_rider"
	icon_dead = "lance_rider_dead"
	attack_sound = 'sound/foley/pierce.ogg'
	ai_controller = /datum/ai_controller/reiver_rider/lance
	health = 650
	maxHealth = 650
	gender = MALE
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	STACON = 15
	STASTR = 12
	STASPD = 18
	melee_damage_lower = 60
	melee_damage_upper = 90
	limb_destroyer = 0
	canparry = TRUE
	d_intent = INTENT_PARRY
	defprob = 60
	speak_emote = list("grunts")
	footstep_type = FOOTSTEP_MOB_BAREFOOT
	del_on_death = FALSE
	pixel_x = -16

/mob/living/simple_animal/hostile/rogue/border_reiver_lance_rider/sabre
	ai_controller = /datum/ai_controller/reiver_rider
	base_intents = list(/datum/intent/simple/reiver_rider_sabre,)
	icon_state = "sabre_rider"
	icon_living = "sabre_rider"
	icon_dead = "sabre_rider_dead"
	melee_damage_lower = 30
	melee_damage_upper = 45
	attack_sound = 'sound/combat/hits/bladed/genslash (1).ogg'

/datum/intent/simple/spear/reiver_rider_lancer
	reach = 2
	clickcd = REIVER_LANCE_ATTACK_SPEED
	chargetime = 1
	animname = "stab"
	penfactor = PEN_MEDIUM

/datum/intent/simple/reiver_rider_sabre
	name = "hack"
	icon_state = "instrike"
	attack_verb = list("hacks at", "chops at", "bashes")
	animname = "cut"
	blade_class = BCLASS_CUT
	hitsound = list("genchop", "genslash")
	chargetime = 0
	penfactor = PEN_NONE
	swingdelay = 2
	candodge = TRUE
	canparry = TRUE
	item_d_type = "slash"
	clickcd = REIVER_SABRE_ATTACK_SPEED
