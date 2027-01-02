/obj/item/udder
	name = "udder"
	var/in_use // so you can't spam milking sounds
	var/reagent_type = /datum/reagent/consumable/milk

/obj/item/udder/Initialize(mapload, produce_reagent)
	if(produce_reagent)
		reagent_type = produce_reagent
	create_reagents(LIVESTOCK_UDDER_VOLUME)
	reagents.add_reagent(reagent_type, rand(0,20))
	. = ..()

/obj/item/udder/proc/milkAnimal(obj/item/reagent_containers/glass/container, mob/user, mob/living/simple_animal/animal, pull_time = LIVESTOCK_MILK_PULL_TIME)
	if(in_use)
		return
	if(container.reagents.total_volume >= container.volume)
		to_chat(user, span_warning("[container] is full."))
		return
	if(!reagents.total_volume)
		to_chat(user, span_warning("The udder is dry. Wait a bit longer..."))
		return
	in_use = TRUE
	var/mob/living/simple_animal/hostile/retaliate/rogue/beast = animal
	var/holds_still = istype(beast)
	var/could_act
	if(holds_still)
		could_act = beast.can_act
		beast.can_act = FALSE
	user.visible_message(span_notice("[user] milks [animal] into \the [container]."), span_notice("I milk [animal] into \the [container]."))
	while(reagents.total_volume && container.reagents.total_volume < container.volume)
		playsound(container, pick('modular/Creechers/sound/milking1.ogg', 'modular/Creechers/sound/milking2.ogg'), 100, TRUE, -1)
		if(!do_after(user, pull_time, target = animal))
			break
		reagents.trans_to(container, LIVESTOCK_MILK_PER_PULL)
	in_use = FALSE
	if(holds_still && !QDELETED(beast))
		beast.can_act = could_act
	if(container.reagents.total_volume >= container.volume)
		to_chat(user, span_notice("[container] is full."))
	else if(!reagents.total_volume)
		to_chat(user, span_notice("The udder is dry."))

//grenchensnacker

/mob/living/simple_animal/grenchensnacker
	name = "grenchensnacker"
	desc = "Why is it smiling like that"
	icon_state = "grenchen"
	icon_living = "grenchen"
	icon_dead = "grenchen_dead"
	gender = MALE
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	speak = list("GRA","AH!","HEEHEHE")
	speak_emote = list("squeeks")
	emote_hear = list("chops.")
	emote_see = list("dances.", "stares.")
	speak_chance = 1
	ai_controller = /datum/ai_controller/generic/critter
	see_in_dark = 6
	butcher_results = list(/obj/item/roguekey/porta = 1)
	response_help_continuous = "pets"
	response_help_simple = "pet"
	response_disarm_continuous = "gently pushes aside"
	response_disarm_simple = "gently push aside"
	response_harm_continuous = "kicks"
	response_harm_simple = "kick"
	attack_verb_continuous = "kicks"
	attack_verb_simple = "kick"
	attack_sound = 'sound/blank.ogg'
	health = 100
	maxHealth = 100
	gold_core_spawnable = FRIENDLY_SPAWN
	blood_volume = BLOOD_VOLUME_NORMAL
	food_type = list(/obj/item/rogueore/gold, /obj/item/rogueore/silver)
	tame_chance = 25
	bonus_tame_chance = 15
	footstep_type = FOOTSTEP_MOB_SHOE
