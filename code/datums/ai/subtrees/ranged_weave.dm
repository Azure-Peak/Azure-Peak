/datum/ai_planning_subtree/ranged_weave

/datum/ai_planning_subtree/ranged_weave/SelectBehaviors(datum/ai_controller/controller, seconds_per_tick)
	if(controller.blackboard[BB_NPC_WINDED])
		return
	var/mob/living/pawn = controller.pawn
	var/datum/component/ranged_evade/evasion = pawn.GetComponent(/datum/component/ranged_evade)
	if(!evasion || !evasion.weave_ready(pawn, controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]))
		return
	controller.queue_behavior(/datum/ai_behavior/ranged_weave, BB_BASIC_MOB_CURRENT_TARGET)

/datum/ai_behavior/ranged_weave
	behavior_flags = AI_BEHAVIOR_CAN_PLAN_DURING_EXECUTION | AI_BEHAVIOR_EXECUTE_ALONGSIDE
	action_cooldown = 0.1 SECONDS
	required_distance = 0

/datum/ai_behavior/ranged_weave/perform(seconds_per_tick, datum/ai_controller/controller, target_key)
	var/mob/living/pawn = controller.pawn
	var/atom/target = controller.blackboard[target_key]
	if(QDELETED(target))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
	if(!COOLDOWN_FINISHED(controller, movement_cooldown))
		return AI_BEHAVIOR_DELAY
	var/datum/component/ranged_evade/evasion = pawn.GetComponent(/datum/component/ranged_evade)
	if(!evasion || evasion.body_blocker(pawn) || LAZYACCESS(controller.current_behaviors, GET_AI_BEHAVIOR(/datum/ai_behavior/human_npc_leap)))
		return AI_BEHAVIOR_DELAY
	var/reading_windup = is_reading_windup(controller, target)
	if(!reading_windup && world.time < controller.blackboard[BB_WEAVE_PAUSE_UNTIL])
		return AI_BEHAVIOR_DELAY
	var/facing = npc_face_dir(pawn, target)
	var/side = controller.blackboard[BB_WEAVE_SIDE] || pick(-1, 1)
	var/turf/destination = get_step(pawn, turn(facing, 90 * side))
	if(!pawn.check_dodge_turf(destination))
		side = -side
		destination = get_step(pawn, turn(facing, 90 * side))
	if(!pawn.check_dodge_turf(destination) || !pawn.npc_walk_step(destination))
		start_run(controller, pawn, target, side, reading_windup)
		return AI_BEHAVIOR_DELAY
	var/steps_left = (controller.blackboard[BB_WEAVE_STEPS_LEFT] || rand(RANGED_WEAVE_RUN_MIN, RANGED_WEAVE_RUN_MAX)) - 1
	if(steps_left <= 0)
		start_run(controller, pawn, target, side, reading_windup)
		return AI_BEHAVIOR_DELAY
	controller.set_blackboard_key(BB_WEAVE_SIDE, side)
	controller.set_blackboard_key(BB_WEAVE_STEPS_LEFT, steps_left)
	return AI_BEHAVIOR_DELAY

/datum/ai_behavior/ranged_weave/proc/start_run(datum/ai_controller/controller, mob/living/pawn, atom/target, side, reading_windup)
	if(prob(reading_windup ? RANGED_WEAVE_SWITCH_CHANCE_WINDUP : RANGED_WEAVE_SWITCH_CHANCE))
		side = -side
	controller.set_blackboard_key(BB_WEAVE_SIDE, side)
	controller.set_blackboard_key(BB_WEAVE_STEPS_LEFT, rand(RANGED_WEAVE_RUN_MIN, RANGED_WEAVE_RUN_MAX))
	if(reading_windup)
		return
	controller.set_blackboard_key(BB_WEAVE_PAUSE_UNTIL, world.time + rand(RANGED_WEAVE_PAUSE_MIN, RANGED_WEAVE_PAUSE_MAX))
	pawn.face_atom(target)

/datum/ai_behavior/ranged_weave/proc/is_reading_windup(datum/ai_controller/controller, atom/target)
	var/react_at = controller.blackboard[BB_EVADE_REACT_AT]
	return react_at && controller.blackboard[BB_EVADE_SHOOTER] == target && world.time >= react_at && world.time < controller.blackboard[BB_EVADE_UNTIL]
