/mob/living/simple_animal/hostile/retaliate/rogue/antlion
	attack_aim = MOB_AIM_LOW
	anatomy_type = /datum/anatomy/spider
	icon = 'icons/roguetown/mob/monster/antlion.dmi'
	name = "antlion"
	desc = "A gigantic oversized antlion."
	threat_point = THREAT_ELITE
	pixel_x = -2
	pixel_y = 7
	faction = list("antlion")
	gender = MALE
	icon_state = "antlion"
	icon_living = "antlion"
	icon_dead = "antlion_dead"
	animal_species = null
	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/spider = 3, /obj/item/natural/bone = 3)
	base_intents = list(/datum/intent/simple/bite/mirespider_lurker)
	health = 660
	maxHealth = 660
	pass_flags = PASSTABLE | PASSMOB
	mob_size = MOB_SIZE_SMALL
	melee_damage_lower = 60
	melee_damage_upper = 90
	STASPD = 10
	STACON = 15
	STASTR = 12
	tame = FALSE
	food_type = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak,
		/obj/item/reagent_containers/food/snacks/rogue/meat/fatty,
		/obj/item/reagent_containers/food/snacks/rogue/meat/bacon,
		/obj/item/reagent_containers/food/snacks/rogue/meat/spider,
		/obj/item/reagent_containers/food/snacks/rogue/meat/crab,
		/obj/item/reagent_containers/food/snacks/rogue/meat/poultry,
		/obj/item/reagent_containers/food/snacks/rogue/meat/rabbit,
		/obj/item/reagent_containers/food/snacks/rogue/truffles,
		/obj/item/reagent_containers/food/snacks/grown/apple,
	)
	tame_chance = 5
	bonus_tame_chance = 5
	can_saddle = TRUE
	can_buckle = TRUE
	aggressive = 1
	move_base_delay = MOVEMENT_DELAY_SPD_17
	ride_move_delay = 8
	ai_controller = /datum/ai_controller/mirespider
	remains_type = /obj/effect/decal/remains/antlion

/obj/effect/decal/remains/antlion
	name = "remains"
	gender = PLURAL
	icon_state = "bones"
	icon = 'icons/roguetown/mob/monster/antlion.dmi'

/mob/living/simple_animal/hostile/retaliate/rogue/antlion/tame
	tame = TRUE

/mob/living/simple_animal/hostile/retaliate/rogue/antlion/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/ai_aggro_system)
	AddElement(/datum/element/ai_retaliate)
	AddElement(/datum/element/ai_flee_while_injured, 0.3, 0.5)
	ai_controller.set_blackboard_key(BB_BASIC_FOODS, food_typecache)
	ADD_TRAIT(src, TRAIT_CRITICAL_RESISTANCE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOFALLDAMAGE2, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOFIRE, TRAIT_GENERIC)

/mob/living/simple_animal/hostile/retaliate/rogue/antlion/update_icon()
	cut_overlays()
	..()
	if(stat != DEAD)
		add_saddleicon("saddle-above", "saddle")
		add_ridericon("antlion_mounted")

/mob/living/simple_animal/hostile/retaliate/rogue/antlion/tamed()
	..()
	deaggroprob = 20
	ai_controller?.set_blackboard_key(BB_BASIC_MOB_TAMED, TRUE)
	setup_antlion_mount()

/mob/living/simple_animal/hostile/retaliate/rogue/antlion/proc/setup_antlion_mount()
	setup_mount(list(TEXT_NORTH = list(0, 9), TEXT_SOUTH = list(0, 9), TEXT_EAST = list(-1, 9), TEXT_WEST = list(-1, 9)), south_layer = OBJ_LAYER, north_layer = MOB_LAYER+0.5)
	var/datum/component/riding/D = GetComponent(/datum/component/riding)
	if(D)
		D.riding_offsets["2"] = list(TEXT_NORTH = list(0, 1), TEXT_SOUTH = list(0, 17), TEXT_EAST = list(-9, 9), TEXT_WEST = list(7, 9))

/mob/living/simple_animal/hostile/retaliate/rogue/antlion/death()
	unbuckle_all_mobs()
	. = ..()

/mob/living/simple_animal/hostile/retaliate/rogue/antlion/get_sound(input)
	switch(input)
		if("aggro")
			return pick('sound/vo/mobs/spider/aggro (1).ogg','sound/vo/mobs/spider/aggro (2).ogg','sound/vo/mobs/spider/aggro (3).ogg')
		if("pain")
			return pick('sound/vo/mobs/spider/pain.ogg')
		if("death")
			return pick('sound/vo/mobs/spider/death.ogg')
		if("idle")
			return pick('sound/vo/mobs/spider/idle (1).ogg','sound/vo/mobs/spider/idle (2).ogg','sound/vo/mobs/spider/idle (3).ogg','sound/vo/mobs/spider/idle (4).ogg')

/mob/living/simple_animal/hostile/retaliate/rogue/antlion/taunted(mob/user)
	emote("aggro")
	if(isliving(user))
		ai_controller?.force_aggro(user)
	return

/mob/living/simple_animal/hostile/retaliate/rogue/antlion/tame/saddled/Initialize(mapload)
	. = ..()
	setup_antlion_mount()
	var/obj/item/natural/saddle/S = new(src)
	ssaddle = S
	update_icon()
