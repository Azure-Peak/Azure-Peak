#define SPRINT_MIN_DIST			2
#define SPRINT_MAX_DIST			9
#define SPRINT_STEPS_MIN		4
#define SPRINT_STEPS_MAX		7
#define SPRINT_STEP_FATIGUE		2
#define SPRINT_FATIGUE_BUDGET	0.5
#define SPRINT_CHANCE			75
#define SPRINT_COOLDOWN			(4 SECONDS)
#define SPRINT_RETRY			(2 SECONDS)
#define SPRINT_MAX_DURATION		(3 SECONDS)
#define SPRINT_OVERSHOOT_CHANCE	60
#define SPRINT_OVERSHOOT_DURATION	(4 SECONDS)
#define SPRINT_OVERSHOOT_LEAD	2

/datum/ai_planning_subtree/sprint_burst

/datum/ai_planning_subtree/sprint_burst/SelectBehaviors(datum/ai_controller/human_npc/controller, seconds_per_tick)
	if(!istype(controller) || controller.sprint_steps_left)
		return
	if(world.time < controller.blackboard[BB_SPRINT_READY_AT] || controller.blackboard[BB_NPC_WINDED])
		return
	var/mob/living/pawn = controller.pawn
	var/mob/living/target = controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(!isliving(target) || target.stat == DEAD || pawn.m_intent != MOVE_INTENT_WALK)
		return
	var/reason = sprint_reason(controller, pawn, target)
	if(!reason)
		return
	controller.set_blackboard_key(BB_SPRINT_READY_AT, world.time + SPRINT_RETRY)
	var/steps = rand(SPRINT_STEPS_MIN, SPRINT_STEPS_MAX)
	if(pawn.stamina + steps * SPRINT_STEP_FATIGUE > pawn.max_stamina * SPRINT_FATIGUE_BUDGET)
		AI_THINK(pawn, "SPRINT: can't afford a burst ([pawn.stamina]/[pawn.max_stamina])")
		return
	if(!prob(SPRINT_CHANCE))
		AI_THINK(pawn, "SPRINT: holding pace ([reason])")
		return
	controller.start_sprint(steps, reason)

/datum/ai_planning_subtree/sprint_burst/proc/sprint_reason(datum/ai_controller/human_npc/controller, mob/living/pawn, mob/living/target)
	var/range = get_dist(pawn, target)
	if(pawn.z != target.z || range < SPRINT_MIN_DIST || range > SPRINT_MAX_DIST)
		return null
	if(!(pawn.mobility_flags & MOBILITY_STAND) || pawn.pulledby || pawn.pulling || pawn.buckled)
		return null
	if(controller.blackboard[BB_EVADE_ESCAPING] || controller.sprint_crowded(pawn))
		return null
	if(controller.blackboard[BB_EVADE_SHOOTER] == target && world.time < controller.blackboard[BB_EVADE_UNTIL])
		return "target is casting"
	if(controller.in_hot_pursuit(target))
		return "target shot us"
	if(target.m_intent == MOVE_INTENT_RUN && (target.dir & get_dir(pawn, target)))
		return "target is running"
	return null

/datum/ai_controller/human_npc
	var/sprint_steps_left = 0
	var/sprint_timer
	var/turf/overshoot_turf
	var/overshoot_dir
	var/overshoot_timer

/datum/ai_controller/human_npc/proc/start_sprint(steps, reason)
	var/mob/living/living_pawn = pawn
	living_pawn.toggle_rogmove_intent(MOVE_INTENT_RUN, TRUE)
	if(living_pawn.m_intent != MOVE_INTENT_RUN)
		AI_THINK(living_pawn, "SPRINT: unable to run")
		set_blackboard_key(BB_SPRINT_READY_AT, world.time + SPRINT_COOLDOWN)
		return FALSE
	sprint_steps_left = steps
	sprint_timer = addtimer(CALLBACK(src, PROC_REF(stop_sprint), "ran out of time"), SPRINT_MAX_DURATION, TIMER_STOPPABLE)
	AI_THINK(living_pawn, "SPRINT: bursting [steps] tiles ([reason], [living_pawn.stamina]/[living_pawn.max_stamina])")
	try_overshoot(living_pawn, blackboard[BB_BASIC_MOB_CURRENT_TARGET])
	return TRUE

/datum/ai_controller/human_npc/proc/try_overshoot(mob/living/living_pawn, mob/living/target)
	if(overshoot_turf || current_movement_target != target || !prob(SPRINT_OVERSHOOT_CHANCE))
		return
	var/own_range = get_dist(living_pawn, target)
	var/mob/living/lead
	var/lead_range = own_range
	var/list/claimed = list()
	for(var/mob/living/near in oview(SPRINT_MAX_DIST, target))
		if(near == living_pawn || near.stat != CONSCIOUS || !living_pawn.faction_check_mob(near))
			continue
		var/near_range = get_dist(near, target)
		var/datum/ai_controller/human_npc/near_controller = near.ai_controller
		if(istype(near_controller))
			if(near_controller.overshoot_turf)
				claimed += near_controller.overshoot_turf
			if(near_controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET] != target)
				continue
		else if(!near.client || near_range > 1)
			continue
		if(near_range < lead_range)
			lead = near
			lead_range = near_range
	if(!lead)
		return
	var/push_dir = get_dir(lead, target)
	for(var/try_dir in list(push_dir) + shuffle(list(turn(push_dir, 90), turn(push_dir, -90))))
		var/turf/spot = overshoot_spot(living_pawn, target, try_dir)
		if(!spot || (spot in claimed) || get_dist(living_pawn, spot) <= 1)
			continue
		overshoot_turf = spot
		overshoot_dir = try_dir
		break
	if(!overshoot_turf)
		return
	set_movement_target(movement_target_source, overshoot_turf)
	overshoot_timer = addtimer(CALLBACK(src, PROC_REF(end_overshoot), "took too long"), SPRINT_OVERSHOOT_DURATION, TIMER_STOPPABLE)
	AI_THINK(living_pawn, "SPRINT: running past [target] to get around [lead]")

/datum/ai_controller/human_npc/proc/overshoot_spot(mob/living/living_pawn, atom/target, heading)
	var/turf/spot
	var/turf/next = get_turf(target)
	for(var/i in 1 to SPRINT_OVERSHOOT_LEAD)
		next = get_step(next, heading)
		if(!next || !living_pawn.check_evade_turf(next))
			break
		spot = next
	return spot

/datum/ai_controller/human_npc/proc/end_overshoot(why)
	if(!overshoot_turf)
		return
	var/turf/was_heading_to = overshoot_turf
	overshoot_turf = null
	overshoot_dir = null
	deltimer(overshoot_timer)
	overshoot_timer = null
	if(QDELETED(pawn))
		return
	AI_THINK(pawn, "SPRINT: done running past ([why])")
	if(current_movement_target != was_heading_to)
		return
	var/atom/target = blackboard[BB_BASIC_MOB_CURRENT_TARGET_HIDING_LOCATION] || blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(!QDELETED(target))
		set_movement_target(movement_target_source, target)

/datum/ai_controller/human_npc/update_grid(datum/source, datum/spatial_grid_cell/new_cell)
	. = ..()
	if(overshoot_turf)
		var/atom/target = blackboard[BB_BASIC_MOB_CURRENT_TARGET]
		var/turf/spot = QDELETED(target) ? null : overshoot_spot(pawn, target, overshoot_dir)
		if(!spot || current_movement_target != overshoot_turf)
			end_overshoot("lost the opening")
		else if(get_dist(pawn, spot) <= 1)
			end_overshoot("in position")
		else if(spot != overshoot_turf)
			overshoot_turf = spot
			set_movement_target(movement_target_source, spot)
	if(!sprint_steps_left)
		return
	sprint_steps_left--
	var/mob/living/living_pawn = pawn
	var/why
	if(sprint_steps_left <= 0)
		why = "burst spent"
	else if(living_pawn.m_intent != MOVE_INTENT_RUN)
		why = "knocked out of the run"
	else if(sprint_crowded(living_pawn))
		why = "someone close"
	if(why)
		INVOKE_ASYNC(src, PROC_REF(stop_sprint), why)

/datum/ai_controller/human_npc/proc/sprint_crowded(mob/living/living_pawn)
	for(var/mob/living/near in oview(1, living_pawn))
		if(near.stat != DEAD && !living_pawn.faction_check_mob(near))
			return TRUE
	return FALSE

/datum/ai_controller/human_npc/proc/stop_sprint(why)
	if(!sprint_timer)
		return
	deltimer(sprint_timer)
	sprint_timer = null
	sprint_steps_left = 0
	set_blackboard_key(BB_SPRINT_READY_AT, world.time + SPRINT_COOLDOWN)
	var/mob/living/living_pawn = pawn
	if(QDELETED(living_pawn))
		return
	if(living_pawn.m_intent == MOVE_INTENT_RUN)
		living_pawn.toggle_rogmove_intent(MOVE_INTENT_WALK, TRUE)
	AI_THINK(living_pawn, "SPRINT: back to a walk ([why])")

#undef SPRINT_MIN_DIST
#undef SPRINT_MAX_DIST
#undef SPRINT_STEPS_MIN
#undef SPRINT_STEPS_MAX
#undef SPRINT_STEP_FATIGUE
#undef SPRINT_FATIGUE_BUDGET
#undef SPRINT_CHANCE
#undef SPRINT_COOLDOWN
#undef SPRINT_RETRY
#undef SPRINT_MAX_DURATION
#undef SPRINT_OVERSHOOT_CHANCE
#undef SPRINT_OVERSHOOT_DURATION
#undef SPRINT_OVERSHOOT_LEAD
