/mob/living/simple_animal/hostile/retaliate/rogue/camel
	mob_size = MOB_SIZE_LARGE
	threat_point = THREAT_DEADLY
	anatomy_type = /datum/anatomy/quadruped/standard
	attack_aim = MOB_AIM_HIGH
	name = "camel cow"
	icon = 'icons/roguetown/mob/monster/camel.dmi'
	icon_state = "camel"
	icon_living = "camel"
	icon_dead = "camel_dead"
	gender = FEMALE
	livestock_profile = /datum/livestock_profile/camel
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	blood_toll_bucket = STATS_KILLED_LIVESTOCK
	emote_see = list("looks around.", "chews some leaves.")
	speak_chance = 1
	see_in_dark = 6
	ride_move_delay = CAMEL_RIDE_MOVE_DELAY
	gallops = TRUE
	animal_species = /mob/living/simple_animal/hostile/retaliate/rogue/camel/bull
	childtype = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/camel/calf = 50,
		/mob/living/simple_animal/hostile/retaliate/rogue/camel/calf/male = 50,
	)
	botched_butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 2,
		/obj/item/natural/hide = 2,
	)
	butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 3,
		/obj/item/reagent_containers/food/snacks/fat = 2,
		/obj/item/natural/hide = 3,
	)
	perfect_butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 4,
		/obj/item/reagent_containers/food/snacks/fat = 2,
		/obj/item/natural/hide = 4,
	)
	base_intents = list(/datum/intent/simple/headbutt/saiga)
	health = CAMEL_HEALTH
	maxHealth = CAMEL_HEALTH
	diet = list(FEED_GRAIN, FEED_FRUIT, FEED_HAY)
	tame_chance = 25
	bonus_tame_chance = 15
	tame_assault_chance = CAMEL_TAMING_ASSAULT_CHANCE
	footstep_type = FOOTSTEP_MOB_SHOE
	faction = list(FACTION_SAIGA)
	attack_verb_continuous = "headbutts"
	attack_verb_simple = "headbutt"
	melee_damage_lower = 50
	melee_damage_upper = 70
	STASPD = 12
	STACON = 12
	STASTR = 12
	pixel_x = -8
	attack_sound = list('sound/vo/mobs/saiga/attack (1).ogg','sound/vo/mobs/saiga/attack (2).ogg')
	can_buckle = TRUE
	buckle_lying = 0
	can_saddle = TRUE
	max_buckled_mobs = 2
	remains_type = /obj/effect/decal/remains/saiga
	ai_controller = /datum/ai_controller/generic/retaliate

/mob/living/simple_animal/hostile/retaliate/rogue/camel/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/ai_retaliate)
	ai_controller.set_blackboard_key(BB_BASIC_FOODS, food_typecache)

/mob/living/simple_animal/hostile/retaliate/rogue/camel/update_icon()
	cut_overlays()
	..()
	if(stat != DEAD)
		add_saddleicon("saddle-c-above", "saddle-c")
		add_ridericon("camel_mounted")

/mob/living/simple_animal/hostile/retaliate/rogue/camel/tamed()
	..()
	ai_controller?.set_blackboard_key(BB_BASIC_MOB_TAMED, TRUE)
	setup_mount(list(TEXT_NORTH = list(0, 10), TEXT_SOUTH = list(0, 10), TEXT_EAST = list(-6, 10), TEXT_WEST = list(6, 10)), OBJ_LAYER)

/mob/living/simple_animal/hostile/retaliate/rogue/camel/taunted(mob/user)
	emote("aggro")
	ai_controller?.force_aggro(user)

/mob/living/simple_animal/hostile/retaliate/rogue/camel/get_sound(input)
	switch(input)
		if("aggro")
			return pick('sound/vo/mobs/saiga/attack (1).ogg','sound/vo/mobs/saiga/attack (2).ogg')
		if("pain")
			return pick('sound/vo/mobs/saiga/pain (1).ogg','sound/vo/mobs/saiga/pain (2).ogg','sound/vo/mobs/saiga/pain (3).ogg')
		if("death")
			return pick('sound/vo/mobs/saiga/death (1).ogg','sound/vo/mobs/saiga/death (2).ogg')
		if("idle")
			return pick('sound/vo/mobs/saiga/idle (1).ogg','sound/vo/mobs/saiga/idle (2).ogg','sound/vo/mobs/saiga/idle (3).ogg','sound/vo/mobs/saiga/idle (4).ogg','sound/vo/mobs/saiga/idle (5).ogg','sound/vo/mobs/saiga/idle (6).ogg','sound/vo/mobs/saiga/idle (7).ogg')

/mob/living/simple_animal/hostile/retaliate/rogue/camel/tame
	tame = TRUE

/mob/living/simple_animal/hostile/retaliate/rogue/camel/tame/saddled/Initialize(mapload)
	. = ..()
	var/obj/item/natural/saddle/S = new(src)
	ssaddle = S
	update_icon()

/mob/living/simple_animal/hostile/retaliate/rogue/camel/bull
	name = "camel bull"
	gender = MALE

/mob/living/simple_animal/hostile/retaliate/rogue/camel/bull/tame
	tame = TRUE

/mob/living/simple_animal/hostile/retaliate/rogue/camel/bull/tame/saddled/Initialize(mapload)
	. = ..()
	var/obj/item/natural/saddle/S = new(src)
	ssaddle = S
	update_icon()

/mob/living/simple_animal/hostile/retaliate/rogue/camel/calf
	threat_point = THREAT_TRASH
	name = "camel calf"
	plural_name = "camel calves"
	icon_state = "camel_calf"
	icon_living = "camel_calf"
	icon_dead = "camel_calf_dead"
	animal_species = null
	butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 1,
		/obj/item/natural/bone = 1,
	)
	botched_butcher_results = null
	perfect_butcher_results = null
	health = CAMEL_CALF_HEALTH
	maxHealth = CAMEL_CALF_HEALTH
	pass_flags = PASSTABLE | PASSMOB
	mob_size = MOB_SIZE_SMALL
	melee_damage_lower = 1
	melee_damage_upper = 6
	STACON = 5
	STASTR = 5
	STASPD = 5
	adult_growth = /mob/living/simple_animal/hostile/retaliate/rogue/camel
	tame = TRUE
	can_buckle = FALSE
	can_saddle = FALSE
	ai_controller = /datum/ai_controller/generic/skittish

/mob/living/simple_animal/hostile/retaliate/rogue/camel/calf/male
	gender = MALE
	adult_growth = /mob/living/simple_animal/hostile/retaliate/rogue/camel/bull
