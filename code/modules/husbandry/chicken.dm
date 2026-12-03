/mob/living/simple_animal/hostile/retaliate/rogue/chicken
	icon = 'icons/roguetown/mob/monster/chicken.dmi'
	name = "\improper hen"
	desc = "A domestic chicken, among the most common livestock in the known world. Reputed to lay eggs if fed."
	icon_state = "chicken_brown"
	icon_living = "chicken_brown"
	icon_dead = "chicken_brown_dead"

	gender = FEMALE
	livestock_profile = /datum/livestock_profile/chicken
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	blood_toll_bucket = STATS_KILLED_LIVESTOCK
	emote_see = list("pecks at the ground.","flaps its wings viciously.")
	density = FALSE
	base_intents = list(/datum/intent/simple/claw)
	speak_chance = 2
	faction = list(FACTION_CHICKENS)
	botched_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/poultry = 1)
	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/poultry = 1,
		/obj/item/natural/feather = 1,
		/obj/item/natural/bone = 1,
		/obj/item/alch/sinew = 1,
		/obj/item/alch/bone = 1,
		/obj/item/alch/viscera = 1)
	perfect_butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/poultry = 2,
		/obj/item/natural/feather = 2,
		/obj/item/natural/bone = 1,
		/obj/item/alch/sinew = 1,
		/obj/item/alch/bone = 1,
		/obj/item/alch/viscera = 1
		)
	var/egg_type = /obj/item/reagent_containers/food/snacks/rogue/egg
	food_type = list(/obj/item/reagent_containers/food/snacks/grown/berries/rogue,/obj/item/natural/worms,/obj/item/seeds,/obj/item/reagent_containers/food/snacks/grown/wheat,/obj/item/reagent_containers/food/snacks/grown/oat,/obj/item/reagent_containers/food/snacks/grown/rice)
	response_help_continuous = "pets"
	response_help_simple = "pet"
	response_disarm_continuous = "gently pushes aside"
	response_disarm_simple = "gently push aside"
	response_harm_continuous = "kicks"
	response_harm_simple = "kick"
	melee_damage_lower = 1
	melee_damage_upper = 8
	pooptype = /obj/item/natural/poo/horse
	health = 15
	maxHealth = 15
	ventcrawler = VENTCRAWLER_ALWAYS
	var/body_color
	var/icon_prefix = "chicken"
	pass_flags = PASSTABLE | PASSMOB
	mob_size = MOB_SIZE_SMALL
	var/list/layMessage = EGG_LAYING_MESSAGES
	var/list/validColors = list("brown","black","white")
	footstep_type = FOOTSTEP_MOB_BAREFOOT
	STACON = 6
	STASTR = 6
	STASPD = 1
	tame = TRUE
	ai_controller = /datum/ai_controller/generic
	move_base_delay = MOVEMENT_DELAY_SLOW

/mob/living/simple_animal/hostile/retaliate/rogue/chicken/get_sound(input)
	switch(input)
		if("pain")
			return pick('sound/vo/mobs/chikn/pain (1).ogg','sound/vo/mobs/chikn/pain (2).ogg','sound/vo/mobs/chikn/pain (3).ogg')
		if("death")
			return 'sound/vo/mobs/chikn/death.ogg'
		if("idle")
			return pick('sound/vo/mobs/chikn/idle (1).ogg','sound/vo/mobs/chikn/idle (2).ogg','sound/vo/mobs/chikn/idle (3).ogg','sound/vo/mobs/chikn/idle (4).ogg','sound/vo/mobs/chikn/idle (5).ogg','sound/vo/mobs/chikn/idle (6).ogg')


/mob/living/simple_animal/hostile/retaliate/rogue/chicken/simple_limb_hit(zone)
	if(!zone)
		return ""
	switch(zone)
		if(BODY_ZONE_PRECISE_R_EYE)
			return "head"
		if(BODY_ZONE_PRECISE_L_EYE)
			return "head"
		if(BODY_ZONE_PRECISE_NOSE)
			return "beak"
		if(BODY_ZONE_PRECISE_MOUTH)
			return "beak"
		if(BODY_ZONE_PRECISE_SKULL)
			return "head"
		if(BODY_ZONE_PRECISE_EARS)
			return "head"
		if(BODY_ZONE_PRECISE_NECK)
			return "neck"
		if(BODY_ZONE_PRECISE_L_HAND)
			return "wing"
		if(BODY_ZONE_PRECISE_R_HAND)
			return "wing"
		if(BODY_ZONE_PRECISE_L_FOOT)
			return "leg"
		if(BODY_ZONE_PRECISE_R_FOOT)
			return "leg"
		if(BODY_ZONE_HEAD)
			return "head"
		if(BODY_ZONE_R_LEG)
			return "leg"
		if(BODY_ZONE_L_LEG)
			return "leg"
		if(BODY_ZONE_R_ARM)
			return "wing"
		if(BODY_ZONE_L_ARM)
			return "wing"
	return ..()

/mob/living/simple_animal/hostile/retaliate/rogue/chicken/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/ai_retaliate)
	ai_controller.set_blackboard_key(BB_BASIC_FOODS, typecacheof(food_type))
	if(!body_color)
		body_color = pick(validColors)
	icon_state = "[icon_prefix]_[body_color]"
	icon_living = "[icon_prefix]_[body_color]"
	icon_dead = "[icon_prefix]_[body_color]_dead"
	pixel_x = rand(-6, 6)
	pixel_y = rand(0, 10)

/mob/living/simple_animal/hostile/retaliate/rogue/chicken/Life()
	..()
	if(stat || !isturf(loc) || ai_controller?.has_aggro() || ai_controller?.is_timed_traveling())
		return
	var/datum/component/domestic_animal/domestic = GetComponent(/datum/component/domestic_animal)
	if(!istype(domestic?.current_task, /datum/livestock_task/reproduce/lay_eggs) || !domestic.task_ready())
		return
	if(locate(/obj/structure/fluff/nest) in loc)
		return
	//look for nests
	var/list/foundnests = list()
	for(var/obj/structure/fluff/nest/N in oview(src))
		foundnests += N
	if(foundnests.len)
		ai_controller?.travel_for(get_turf(pick(foundnests)), 15 SECONDS)
		return
	//if no nests, look for chaff in our loc first and build one
	var/obj/item/CH = locate(/obj/item/natural/fibers) in loc
	if(!CH)
		CH = locate(/obj/item/grown/log/tree/stick) in loc
	if(CH)
		qdel(CH)
		new /obj/structure/fluff/nest(loc)
		visible_message(span_notice("[src] builds a nest."))
		return
	//if cant find, look for chaff in view and move to it
	var/list/foundchaff = list()
	for(var/obj/item/natural/fibers/C in oview(src))
		foundchaff += C
	if(!foundchaff.len)
		for(var/obj/item/grown/log/tree/stick/S in oview(src))
			foundchaff += S
	if(foundchaff.len)
		ai_controller?.travel_for(get_turf(pick(foundchaff)), 15 SECONDS)

/mob/living/simple_animal/hostile/retaliate/rogue/chicken/proc/lay_eggs(count, can_be_fertile)
	var/datum/component/domestic_animal/domestic = GetComponent(/datum/component/domestic_animal)
	var/list/messages = domestic?.count > 1 ? FLOCK_EGG_LAYING_MESSAGES : layMessage
	visible_message(span_alertalien("[src] [pick(messages)]"))
	for(var/i in 1 to count)
		var/obj/item/reagent_containers/food/snacks/rogue/egg/egg = new egg_type(get_turf(src))
		egg.pixel_x = rand(-6, 6)
		egg.pixel_y = rand(-6, 6)
		if(can_be_fertile && prob(CHICKEN_FERTILE_EGG_CHANCE))
			egg.fertile = TRUE

/mob/living/simple_animal/hostile/retaliate/rogue/chicken/proc/has_rooster_nearby()
	for(var/mob/living/simple_animal/hostile/retaliate/rogue/chicken/rooster/rooster in view(7, src))
		if(rooster.stat == CONSCIOUS)
			return TRUE
	return FALSE

/mob/living/simple_animal/hostile/retaliate/rogue/chicken/rooster
	name = "\improper rooster"
	desc = "A rooster, loud, proud, and with a large comb."
	gender = MALE
	egg_type = null
	icon_prefix = "rooster"
	emote_see = list("pecks at the ground.", "puffs up his chest.")


/mob/living/simple_animal/hostile/retaliate/rogue/chick
	icon = 'icons/roguetown/mob/monster/chicken.dmi'
	name = "\improper chick"
	desc = "A newly hatched chicken. It will be grown before long."
	icon_state = "chick"
	icon_living = "chick"
	icon_dead = "chick_dead"
	gender = FEMALE
	blood_toll_bucket = STATS_KILLED_LIVESTOCK
	emote_see = list("pecks at the ground.","flaps its tiny wings.")
	density = FALSE
	speak_chance = 2
	faction = list(FACTION_CHICKENS)
	butcher_results = list(/obj/item/reagent_containers/food/snacks/fat = 1)
	health = 3
	maxHealth = 3
	ventcrawler = VENTCRAWLER_ALWAYS
	pass_flags = PASSTABLE | PASSGRILLE | PASSMOB
	mob_size = MOB_SIZE_TINY
	footstep_type = FOOTSTEP_MOB_BAREFOOT
	STACON = 3
	STASTR = 3
	STASPD = 1
	tame = TRUE
	adult_growth = /mob/living/simple_animal/hostile/retaliate/rogue/chicken
	livestock_profile = /datum/livestock_profile/chicken
	food_type = list(/obj/item/reagent_containers/food/snacks/grown/berries/rogue,/obj/item/natural/worms,/obj/item/seeds,/obj/item/reagent_containers/food/snacks/grown/wheat,/obj/item/reagent_containers/food/snacks/grown/oat,/obj/item/reagent_containers/food/snacks/grown/rice)
	ai_controller = /datum/ai_controller/generic
	move_base_delay = MOVEMENT_DELAY_SLOW

/mob/living/simple_animal/hostile/retaliate/rogue/chick/get_sound(input)
	switch(input)
		if("pain")
			return pick('sound/vo/mobs/chikn/pain (1).ogg','sound/vo/mobs/chikn/pain (2).ogg','sound/vo/mobs/chikn/pain (3).ogg')
		if("death")
			return 'sound/vo/mobs/chikn/death.ogg'
		if("idle")
			return pick('sound/vo/mobs/chikn/idle (1).ogg','sound/vo/mobs/chikn/idle (2).ogg','sound/vo/mobs/chikn/idle (3).ogg','sound/vo/mobs/chikn/idle (4).ogg','sound/vo/mobs/chikn/idle (5).ogg','sound/vo/mobs/chikn/idle (6).ogg')

/mob/living/simple_animal/hostile/retaliate/rogue/chick/Initialize(mapload)
	. = ..()
	ai_controller.set_blackboard_key(BB_BASIC_FOODS, typecacheof(food_type))
	pixel_x = rand(-6, 6)
	pixel_y = rand(0, 10)
	if(prob(CHICK_ROOSTER_CHANCE))
		gender = MALE
		adult_growth = /mob/living/simple_animal/hostile/retaliate/rogue/chicken/rooster

/obj/structure/fluff/nest
	name = "nest"
	desc = ""
	icon = 'icons/roguetown/misc/structure.dmi'
	icon_state = "nest"
	density = FALSE
	anchored = TRUE
	can_buckle = 1
	layer = 2.8
	max_integrity = 40
	static_debris = list(/obj/item/natural/fibers = 1)
