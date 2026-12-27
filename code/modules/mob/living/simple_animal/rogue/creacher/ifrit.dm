/mob/living/simple_animal/hostile/retaliate/rogue/ifrit
	threat_point = THREAT_DANGEROUS
	icon = 'icons/roguetown/mob/monster/ifrit.dmi'
	name = "ifrit"
	icon_state = "ifrit"
	icon_living = "ifrit"
	icon_dead = "ifrit_dead"
	ambushable = FALSE
	base_intents = list(/datum/intent/simple/bite/bear)
	faction = list("ifrit")
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	melee_damage_lower = 50
	melee_damage_upper = 60
	see_in_dark = 6
	environment_smash = ENVIRONMENT_SMASH_STRUCTURES
	footstep_type = FOOTSTEP_MOB_BAREFOOT
	health = 500
	maxHealth = 500
	food_type = list(
		/obj/item/reagent_containers/food/snacks,
		/obj/item/bodypart,
		/obj/item/organ,
		/obj/effect/decal/remains,
	)
	STACON = 12
	STASTR = 13
	STASPD = 9
	simple_detect_bonus = 40
	deaggroprob = 0
	defprob = 40
	food = 0
	remains_type = null
	attack_sound = list('sound/vo/mobs/direbear/direbear_attack1.ogg','sound/vo/mobs/direbear/direbear_attack2.ogg','sound/vo/mobs/direbear/direbear_attack3.ogg')
	dodgetime = 30
	aggressive = 1
	eat_forever = TRUE
	butcher_results = list(/obj/item/alch/firedust = 3)

	ai_controller = /datum/ai_controller/ifrit
	move_base_delay = MOVEMENT_DELAY_SPD_3

/mob/living/simple_animal/hostile/retaliate/rogue/ifrit/get_sound(input)
	switch(input)
		if("aggro")
			return pick('sound/magic/charging_fire.ogg')
		if("pain")
			return pick('sound/magic/charging_fire.ogg')
		if("death")
			return pick('sound/magic/charging_fire.ogg')

/datum/intent/simple/bite/frit
	clickcd = WOLF_ATTACK_SPEED

/mob/living/simple_animal/hostile/retaliate/rogue/ifrit/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/ai_aggro_system)
	var/datum/action/cooldown/mob_cooldown/fire_breath/cone/ifrit/fire = new(src)
	fire.Grant(src)
	ADD_TRAIT(src, TRAIT_BLOODLOSS_IMMUNE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOFIRE, TRAIT_GENERIC)

/mob/living/simple_animal/hostile/retaliate/rogue/ifrit/matriarch
	icon = 'icons/roguetown/mob/monster/ifritmatriarch.dmi'
	health = 6000
	maxHealth = 6000
	name = "ifrit Matriarch"
	icon_state = "ifrit_queen"
	icon_living = "ifrit_queen"
	icon_dead = "ifrit_queen_dead"
	base_intents = list(/datum/intent/unarmed/dragonclaw)
	ranged_cooldown_time = 20 SECONDS
	var/datum/action/cooldown/mob_cooldown/fire_breath/cone/ifrit/fire_breath
	var/datum/action/cooldown/mob_cooldown/fire_breath/mass_fire/firewheel
	pixel_x = -32
	STACON = 20
	STASTR = 20
	STASPD = 13

/mob/living/simple_animal/hostile/retaliate/rogue/ifrit/matriarch/Initialize(mapload)
	. = ..()
	fire_breath = new(src)
	fire_breath.Grant(src)

	firewheel = new(src)
	firewheel.Grant(src)

	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_INFINITE_STAMINA, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOBREATH, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_TOXIMMUNE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BLOODLOSS_IMMUNE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOFIRE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NIGHT_VISION, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BASHDOORS, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOSTINK, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_CRITICAL_RESISTANCE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_STRONGBITE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOFALLDAMAGE1, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	src.adjust_skillrank(/datum/skill/combat/unarmed, 5, TRUE)

/mob/living/simple_animal/hostile/retaliate/rogue/ifrit/matriarch/Destroy()
	if(fire_breath)
		fire_breath.Remove(src)
		QDEL_NULL(fire_breath)
	if(firewheel)
		firewheel.Remove(src)
		QDEL_NULL(firewheel)
	return ..()
