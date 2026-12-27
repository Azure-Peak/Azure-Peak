/mob/living/simple_animal/hostile/rogue/spectral
	name = "spectral guard"
	icon = 'icons/roguetown/mob/monster/wraith.dmi'
	icon_state = "haunt"
	icon_living = "haunt"
	icon_dead = null
	threat_point = THREAT_MODERATE
	blood_toll_bucket = STATS_KILLED_DEADITES
	mob_biotypes = MOB_UNDEAD|MOB_HUMANOID
	faction = list(FACTION_UNDEAD)
	movement_type = FLYING
	pass_flags = PASSTABLE|PASSGRILLE
	environment_smash = ENVIRONMENT_SMASH_NONE
	footstep_type = null
	del_on_death = TRUE
	speak_chance = 0
	maxHealth = SPECTRAL_GUARD_HEALTH
	health = SPECTRAL_GUARD_HEALTH
	base_intents = list(/datum/intent/simple/slash)
	d_intent = INTENT_PARRY
	melee_damage_lower = 25
	melee_damage_upper = 45
	STACON = 10
	STASTR = 10
	STASPD = 12
	attack_sound = 'sound/combat/wooshes/bladed/wooshmed (1).ogg'
	dodge_sound = 'sound/combat/dodge.ogg'
	parry_sound = "bladedmedium"
	attack_verb_continuous = "slashes"
	attack_verb_simple = "slash"
	response_help_continuous = "passes through"
	response_help_simple = "pass through"
	atmos_requirements = list("min_oxy" = 0, "max_oxy" = 0, "min_tox" = 0, "max_tox" = 0, "min_co2" = 0, "max_co2" = 0, "min_n2" = 0, "max_n2" = 0)
	minbodytemp = 0
	food_type = list()
	ai_controller = /datum/ai_controller/simple_skeleton
	move_base_delay = MOVEMENT_DELAY_SPD_10

/mob/living/simple_animal/hostile/rogue/spectral/servant
	name = "spectral servant"
	maxHealth = SPECTRAL_SERVANT_HEALTH
	health = SPECTRAL_SERVANT_HEALTH
	base_intents = list(/datum/intent/unarmed/claw)
	melee_damage_lower = 15
	melee_damage_upper = 17
	STACON = 7
	STASTR = 6
	attack_sound = 'sound/combat/hits/bladed/smallslash (1).ogg'
	attack_verb_continuous = "claws"
	attack_verb_simple = "claw"
	ranged = TRUE
	ranged_cooldown_time = 4 SECONDS
	projectiletype = /obj/projectile/magic/frostbolt/spectral
	check_friendly_fire = 1
	ai_controller = /datum/ai_controller/skeleton_ranged

/obj/projectile/magic/frostbolt/spectral
	antibeast_factor = ANTIBEAST_GREATER
	speed = MAGE_PROJ_SLOW

/mob/living/simple_animal/hostile/rogue/spectral/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/ai_aggro_system)
	set_light(2, 2, 4, l_color = "#62bee9")
	ADD_TRAIT(src, TRAIT_IGNOREDAMAGESLOWDOWN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAINSTUN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_SILVER_WEAK, TRAIT_GENERIC)

/mob/living/simple_animal/hostile/rogue/spectral/death(gibbed)
	emote("death")
	return ..()

/mob/living/simple_animal/hostile/rogue/spectral/Life()
	. = ..()
	if(!ai_controller?.blackboard[BB_BASIC_MOB_CURRENT_TARGET] && prob(2))
		emote(pick("laugh", "moan", "whisper"), TRUE)

/mob/living/simple_animal/hostile/rogue/spectral/get_sound(input)
	switch(input)
		if("laugh")
			return pick('sound/vo/mobs/ghost/laugh (1).ogg','sound/vo/mobs/ghost/laugh (2).ogg','sound/vo/mobs/ghost/laugh (3).ogg','sound/vo/mobs/ghost/laugh (4).ogg','sound/vo/mobs/ghost/laugh (5).ogg','sound/vo/mobs/ghost/laugh (6).ogg')
		if("moan")
			return pick('sound/vo/mobs/ghost/moan (1).ogg','sound/vo/mobs/ghost/moan (2).ogg','sound/vo/mobs/ghost/moan (3).ogg')
		if("death")
			return 'sound/vo/mobs/ghost/death.ogg'
		if("whisper")
			return pick('sound/vo/mobs/ghost/whisper (1).ogg','sound/vo/mobs/ghost/whisper (2).ogg','sound/vo/mobs/ghost/whisper (3).ogg')
		if("aggro")
			return pick('sound/vo/mobs/ghost/aggro (1).ogg','sound/vo/mobs/ghost/aggro (2).ogg','sound/vo/mobs/ghost/aggro (3).ogg','sound/vo/mobs/ghost/aggro (4).ogg','sound/vo/mobs/ghost/aggro (5).ogg','sound/vo/mobs/ghost/aggro (6).ogg')
