/datum/ai_planning_subtree/dungeon_patrol

/datum/ai_planning_subtree/dungeon_patrol/SelectBehaviors(datum/ai_controller/controller, seconds_per_tick)
	. = ..()
	if(controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET] || controller.blackboard[BB_HIGHEST_THREAT_MOB])
		return
	if(controller.blackboard[BB_DUNGEON_PATROL_LEADER])
		controller.queue_behavior(/datum/ai_behavior/follow_friend, BB_DUNGEON_PATROL_LEADER)
		return SUBTREE_RETURN_FINISH_PLANNING
	if(controller.blackboard[BB_DUNGEON_PATROL_POINT])
		controller.queue_behavior(/datum/ai_behavior/travel_towards/stop_on_arrival, BB_DUNGEON_PATROL_POINT)
		return SUBTREE_RETURN_FINISH_PLANNING
