/// Try to escape from your current target, without performing any other actions.
/datum/ai_planning_subtree/flee_target
	/// Behaviour to execute in order to flee
	var/flee_behavior = /datum/ai_behavior/run_away_from_target
	/// Blackboard key in which to store selected target
	var/target_key = BB_BASIC_MOB_CURRENT_TARGET
	/// Blackboard key in which to store selected target's hiding place
	var/hiding_place_key = BB_BASIC_MOB_CURRENT_TARGET_HIDING_LOCATION
	///our key we check against the blackboard to continue
	var/bb_key = BB_BASIC_MOB_FLEEING

/datum/ai_planning_subtree/flee_target/SelectBehaviors(datum/ai_controller/controller, seconds_per_tick)
	. = ..()
	if (!controller.blackboard[bb_key])
		return
	var/atom/target = controller.blackboard[target_key]
	if(QDELETED(target))
		return
	controller.queue_behavior(flee_behavior, target_key, hiding_place_key)
	return SUBTREE_RETURN_FINISH_PLANNING //we gotta get out of here.

/// Try to escape from your current target, without performing any other actions.
/// Reads from some fleeing-specific targetting keys rather than the current mob target.
/datum/ai_planning_subtree/flee_target/from_flee_key
	target_key = BB_BASIC_MOB_FLEE_TARGET
	hiding_place_key = BB_BASIC_MOB_FLEE_TARGET_HIDING_LOCATION

/datum/ai_planning_subtree/flee_target/from_flee_key/retaliation
	bb_key = BB_BASIC_MOB_FLEE_TARGET

/datum/ai_planning_subtree/flee_target/from_flee_key/retaliation/cornered

/datum/ai_planning_subtree/flee_target/from_flee_key/retaliation/cornered/SelectBehaviors(datum/ai_controller/controller, seconds_per_tick)
	var/atom/target = controller.blackboard[target_key]
	if(QDELETED(target))
		return
	if(get_dist(controller.pawn, target) <= LIVESTOCK_CORNERED_RANGE && is_cornered(controller, target))
		controller.set_blackboard_key(BB_LIVESTOCK_CORNERED_UNTIL, world.time + LIVESTOCK_CORNERED_FIGHT_TIME)
	if(world.time < controller.blackboard[BB_LIVESTOCK_CORNERED_UNTIL])
		controller.set_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET, target)
		controller.queue_behavior(/datum/ai_behavior/basic_melee_attack, BB_BASIC_MOB_CURRENT_TARGET, BB_TARGETTING_DATUM, BB_BASIC_MOB_CURRENT_TARGET_HIDING_LOCATION)
		return SUBTREE_RETURN_FINISH_PLANNING
	return ..()

/datum/ai_planning_subtree/flee_target/from_flee_key/retaliation/cornered/proc/is_cornered(datum/ai_controller/controller, atom/target)
	var/atom/movable/pawn = controller.pawn
	var/turf/here = get_turf(pawn)
	var/distance = get_dist(here, target)
	for(var/direction in GLOB.alldirs)
		var/turf/escape = get_step(here, direction)
		if(!escape || get_dist(escape, target) <= distance)
			continue
		if(escape.is_blocked_turf(source_atom = pawn))
			continue
		if(controller.leash_blocks(escape))
			continue
		return FALSE
	return TRUE


/// Try to escape from your current target, without performing any other actions.
/// Reads from some fleeing-specific targetting keys rather than the current mob target.
/datum/ai_planning_subtree/flee_target/until_destination
	target_key = BB_BASIC_MOB_FLEE_TARGET
	hiding_place_key = BB_BASIC_MOB_FLEE_TARGET_HIDING_LOCATION
	flee_behavior = /datum/ai_behavior/run_away_from_target/until_destination
	bb_key = BB_BASIC_MOB_RUN_WITH_ITEM

/datum/ai_planning_subtree/flee_target/until_destination/SelectBehaviors(datum/ai_controller/controller, seconds_per_tick)
	if (!controller.blackboard[bb_key]) // this saves us like a micro second of processing time by early returning even though we check later.
		return

	var/list/filtered_targets = hearers(7, controller.pawn) -	controller.pawn
	var/turf/our_position = get_turf(controller.pawn)
	controller.set_blackboard_key(BB_BASIC_MOB_FLEE_TARGET, get_closest_atom(/atom/, filtered_targets, our_position))
	. = ..()
