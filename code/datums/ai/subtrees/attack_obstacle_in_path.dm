/// If there's something between us and our target then we need to queue a behaviour to make it not be there
/datum/ai_planning_subtree/attack_obstacle_in_path
	/// Blackboard key containing current target
	var/target_key = BB_BASIC_MOB_CURRENT_TARGET
	/// The action to execute, extend to add a different cooldown or something
	var/attack_behaviour = /datum/ai_behavior/attack_obstructions

/datum/ai_planning_subtree/attack_obstacle_in_path/SelectBehaviors(datum/ai_controller/controller, seconds_per_tick)
	. = ..()
	var/atom/target = controller.blackboard[target_key]
	if(QDELETED(target))
		return

	var/turf/next_step = get_step_towards(controller.pawn, target)
	if (!next_step || next_step == get_turf(controller.pawn) || !next_step.is_blocked_turf(exclude_mobs = TRUE, source_atom = controller.pawn))
		return

	controller.queue_behavior(attack_behaviour, target_key)
	// Don't cancel future planning, maybe we can move now

/// Something is in our way, get it outta here
/datum/ai_behavior/attack_obstructions
	action_cooldown = 2 SECONDS
	/// If we should attack walls, be prepared for complaints about breaches
	var/can_attack_turfs = FALSE
	/// For if you want your mob to be able to attack dense objects
	var/can_attack_dense_objects = FALSE

/datum/ai_behavior/attack_obstructions/perform(seconds_per_tick, datum/ai_controller/controller, target_key)
	var/mob/living/basic_mob = controller.pawn
	// Humans route through melee_attack_chain which only damages when used_intent is
	// an attacking intent. Pick one (excluding help/shove/grab) before we click.
	if(ishuman(basic_mob))
		var/mob/living/carbon/human/human_pawn = basic_mob
		var/list/possible_intents = npc_attack_intents(human_pawn)
		if(length(possible_intents))
			if(!(human_pawn.a_intent in possible_intents))
				npc_select_intent(human_pawn, possible_intents[1])
			human_pawn.used_intent = human_pawn.a_intent
	var/atom/target = controller.blackboard[target_key]

	if (QDELETED(target))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/turf/next_step = get_step_towards(basic_mob, target)
	var/dir_to_next_step = get_dir(basic_mob, next_step)
	// If moving diagonally we need to punch both ways, or more accurately the one we are blocked in
	var/list/dirs_to_move = list()
	if (ISDIAGONALDIR(dir_to_next_step))
		for(var/direction in GLOB.cardinals)
			if(direction & dir_to_next_step)
				dirs_to_move += direction
	else
		dirs_to_move += dir_to_next_step

	for (var/direction in dirs_to_move)
		if (attack_in_direction(controller, basic_mob, direction))
			return AI_BEHAVIOR_DELAY
	return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_SUCCEEDED

/datum/ai_behavior/attack_obstructions/proc/attack_in_direction(datum/ai_controller/controller, mob/living/basic_mob, direction)
	if (!direction)
		return FALSE
	var/turf/next_step = get_step(basic_mob, direction)
	if (!next_step || !next_step.is_blocked_turf(exclude_mobs = TRUE, source_atom = controller.pawn))
		return FALSE

	for (var/obj/object in next_step)
		if (!can_smash_object(basic_mob, object))
			continue
		controller.ai_interact(object, TRUE)
		return TRUE

	if (can_smash_turf(next_step))
		controller.ai_interact(next_step, TRUE)
		return TRUE
	return FALSE

/datum/ai_behavior/attack_obstructions/proc/can_smash_turf(turf/blocking)
	if (can_attack_turfs)
		return TRUE
	var/turf/closed/wall/wall = blocking
	return istype(wall) && wall.npc_breakable && !(wall.turf_flags & TURF_UNBREAKABLE)

/datum/ai_behavior/attack_obstructions/proc/is_climbable(obj/object)
	if(isstructure(object))
		var/obj/structure/structure = object
		return structure.climbable
	if(ismachinery(object))
		var/obj/machinery/machine = object
		return machine.climbable
	return FALSE

/datum/ai_behavior/attack_obstructions/proc/can_smash_object(mob/living/basic_mob, obj/object)
	if (!object.density && !can_attack_dense_objects)
		return FALSE
	if (ishuman(basic_mob) && basic_mob.ai_controller.can_climb_structures && is_climbable(object) && get_turf(object) != basic_mob.ai_controller.climb_failed_turf)
		return FALSE
	if (object.IsObscured())
		return FALSE
	if (basic_mob.see_invisible < object.invisibility)
		return FALSE
	var/list/whitelist = basic_mob.ai_controller.blackboard[BB_OBSTACLE_TARGETING_WHITELIST]
	if(whitelist && !is_type_in_typecache(object, whitelist))
		return FALSE

	return TRUE // It's in our way, let's get it out of our way

/datum/ai_planning_subtree/attack_obstacle_in_path/walls
	attack_behaviour = /datum/ai_behavior/attack_obstructions/walls

/datum/ai_behavior/attack_obstructions/walls
	can_attack_turfs = TRUE
