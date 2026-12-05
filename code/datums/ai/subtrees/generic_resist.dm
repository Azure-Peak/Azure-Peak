/datum/ai_planning_subtree/generic_resist/SelectBehaviors(datum/ai_controller/controller, seconds_per_tick)
	var/mob/living/living_pawn = controller.pawn

	if(controller.blackboard[BB_RESISTING])
		controller.queue_behavior(/datum/ai_behavior/resist)
		if(isliving(living_pawn.pulledby))
			controller.set_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET, living_pawn.pulledby)
			controller.set_blackboard_key(BB_HIGHEST_THREAT_MOB, living_pawn.pulledby)
		return // Don't block planning — melee and kick subtrees run after this.
	if(SHOULD_RESIST(living_pawn))
		controller.queue_behavior(/datum/ai_behavior/resist)
		if(isliving(living_pawn.pulledby))
			controller.set_blackboard_key(BB_RESISTING_GRAB, TRUE)
			SEND_SIGNAL(living_pawn, COMSIG_LIVING_NPC_BARK, NPC_BARK_GRABBED, living_pawn.pulledby)
			controller.set_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET, living_pawn.pulledby)
			controller.set_blackboard_key(BB_HIGHEST_THREAT_MOB, living_pawn.pulledby)
		return // Resist + fight, don't block combat.

/datum/ai_behavior/resist/perform(seconds_per_tick, datum/ai_controller/controller)
	var/mob/living/living_pawn = controller.pawn
	living_pawn.ai_controller.set_blackboard_key(BB_RESISTING, TRUE)
	living_pawn.execute_resist()
	return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_SUCCEEDED

/datum/ai_behavior/resist/finish_action(datum/ai_controller/controller, succeeded, ...)
	. = ..()
	var/mob/living/living_pawn = controller.pawn
	if(QDELETED(living_pawn))
		return
	if(SHOULD_RESIST(living_pawn))
		living_pawn.ai_controller.set_blackboard_key(BB_RESISTING, TRUE)
	else
		living_pawn.ai_controller.set_blackboard_key(BB_RESISTING, FALSE)
		if(controller.blackboard[BB_RESISTING_GRAB])
			controller.clear_blackboard_key(BB_RESISTING_GRAB)
			SEND_SIGNAL(living_pawn, COMSIG_LIVING_NPC_BARK, NPC_BARK_BROKE_FREE)
