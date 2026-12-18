///For farm animals
///The actual eating can probably be improved
/datum/ai_behavior/eat_food_from_ground
	action_cooldown = 5 SECONDS
	behavior_flags = AI_BEHAVIOR_REQUIRE_MOVEMENT | AI_BEHAVIOR_REQUIRE_REACH

/datum/ai_behavior/eat_food_from_ground/setup(datum/ai_controller/controller, target_key)
	. = ..()
	//Hiding location is priority
	var/atom/target = controller.blackboard[target_key]
	if(QDELETED(target))
		return FALSE
	set_movement_target(controller, (target))

/datum/ai_behavior/eat_food_from_ground/perform(seconds_per_tick, datum/ai_controller/controller, target_key, hunger_timer_key)
	var/mob/living/living_pawn = controller.pawn
	var/obj/item/target = controller.blackboard[target_key]
	
	if(!target || QDELETED(target)) //Hopefully it hasn't been eaten by the time we get there
		return AI_BEHAVIOR_DELAY

	living_pawn.face_atom(target)

	if(issimple(living_pawn)) //they're probably a farm animal
		var/mob/living/simple_animal/hostile/retaliate/rogue/mob = controller.pawn
		var/datum/component/domestic_animal/domestic = mob.GetComponent(/datum/component/domestic_animal)
		//Check if animal is full and not an overeater
		if(domestic?.is_full())
			return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
		if(!domestic && mob.food >= mob.food_max && !mob.eat_forever)
			return AI_BEHAVIOR_DELAY

//Eat food below, dangerous, qdeletes
		living_pawn.visible_message(span_danger("[living_pawn] munches on [target]!"), runechat_message = "[mob.is_herd() ? "munch" : "munches"] on [target]")
		if(do_after(mob, 5 SECONDS, target = target))
			playsound(src,'sound/misc/eat.ogg', rand(30,60), TRUE)
			if(domestic)
				domestic.eat_from_ground(target)
			else
				qdel(target) //Actually 'eat'
			mob.food = min(mob.food + LIVESTOCK_FOOD_PER_MEAL, LIVESTOCK_FOOD_CAP)
			return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_SUCCEEDED

	return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED


/datum/ai_behavior/eat_food_from_ground/finish_action(datum/ai_controller/controller, succeeded, target_key, targetting_datum_key, hiding_location_key)
	. = ..()
	if(!succeeded)
		controller.clear_blackboard_key(target_key)
		if(HAS_TRAIT(controller.pawn, TRAIT_DOMESTIC_ANIMAL))
			controller.modify_cooldown(GET_AI_BEHAVIOR(/datum/ai_behavior/find_and_set/in_list), world.time + LIVESTOCK_FOOD_GIVE_UP_TIME)


