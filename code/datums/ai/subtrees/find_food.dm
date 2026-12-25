/// similar to finding a target but looks for food types in the general area
/datum/ai_planning_subtree/find_food
	var/vision_range = 9
	var/food_key = BB_BASIC_MOB_FOOD_TARGET

/datum/ai_controller/proc/pawn_is_saddled()
	var/mob/living/simple_animal/animal = pawn
	return istype(animal) && !!animal.ssaddle

/datum/ai_controller/proc/leash_blocks(atom/target)
	var/datum/component/leash/leash = pawn.GetComponent(/datum/component/leash)
	if(!leash)
		return FALSE
	return get_dist(get_turf(target), get_turf(leash.owner)) > leash.distance

/datum/ai_planning_subtree/find_food/SelectBehaviors(datum/ai_controller/controller, seconds_per_tick)
	. = ..()
	if(controller.pawn_is_saddled())
		return
	var/datum/component/domestic_animal/domestic = controller.pawn.GetComponent(/datum/component/domestic_animal)
	if(domestic?.is_full())
		var/datum/proximity_monitor/field = controller.blackboard[BB_FIND_TARGETS_FIELD(/datum/ai_behavior/find_and_set/in_list)]
		if(field)
			qdel(field)
		return
	var/atom/target = controller.blackboard[food_key]
	if(!QDELETED(target))
		// Busy with something
		return

	controller.queue_behavior(/datum/ai_behavior/find_and_set/in_list, food_key, controller.blackboard[BB_BASIC_FOODS], vision_range)


/datum/ai_planning_subtree/find_dead_bodies
	var/vision_range = 9
	var/datum/ai_behavior/find_and_set/dead_bodies/behavior = /datum/ai_behavior/find_and_set/dead_bodies
	var/corpse_key = BB_BASIC_MOB_CORPSE_TARGET

/datum/ai_planning_subtree/find_dead_bodies/SelectBehaviors(datum/ai_controller/controller, seconds_per_tick)
	. = ..()
	if(controller.pawn_is_saddled())
		return
	var/datum/component/domestic_animal/domestic = controller.pawn.GetComponent(/datum/component/domestic_animal)
	if(domestic)
		if(domestic.is_full())
			return
	else if(istype(controller.pawn, /mob/living/simple_animal/hostile/retaliate/rogue))
		var/mob/living/simple_animal/hostile/retaliate/rogue/mob = controller.pawn
		if(mob.food >= mob.food_max && !mob.eat_forever)
			return // not hungry

	var/atom/target = controller.blackboard[corpse_key]
	if(!QDELETED(target))
		// Busy with something
		return

	controller.queue_behavior(behavior, corpse_key, controller.blackboard[BB_BASIC_FOODS], vision_range)

/datum/ai_planning_subtree/find_dead_bodies/mole
	vision_range = 7

/datum/ai_planning_subtree/find_food/rat
	vision_range = 3

/datum/ai_planning_subtree/find_food/spider
	vision_range = 5

/datum/ai_planning_subtree/find_food/mole
	vision_range = 7

/datum/ai_planning_subtree/find_food/troll
	vision_range = 7


/datum/ai_planning_subtree/find_dead_bodies/troll
	vision_range = 7
	//behavior = /datum/ai_behavior/find_and_set/dead_bodies/bog_troll

/datum/ai_planning_subtree/find_dead_bodies/mimic
	vision_range = 2
	behavior = /datum/ai_behavior/find_and_set/dead_bodies/mimic
