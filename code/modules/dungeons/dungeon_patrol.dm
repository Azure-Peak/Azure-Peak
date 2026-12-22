/datum/dungeon_patrol
	var/datum/dungeon/dungeon
	var/obj/effect/landmark/dungeon_patrol/source
	var/list/member_refs = list()
	var/datum/weakref/leader_ref
	var/obj/effect/landmark/dungeon_waypoint/last_point
	var/next_leg_time = 0
	var/timer_id

/datum/dungeon_patrol/New(datum/dungeon/dungeon, obj/effect/landmark/dungeon_patrol/source, list/members)
	src.dungeon = dungeon
	src.source = source
	for(var/mob/living/member as anything in members)
		member_refs += WEAKREF(member)

/datum/dungeon_patrol/Destroy(force)
	stop()
	dungeon = null
	source = null
	last_point = null
	return ..()

/datum/dungeon_patrol/proc/start()
	if(!timer_id)
		schedule_tick()

/datum/dungeon_patrol/proc/stop()
	deltimer(timer_id)
	timer_id = null

/datum/dungeon_patrol/proc/schedule_tick()
	timer_id = addtimer(CALLBACK(src, PROC_REF(tick)), DUNGEON_PATROL_TICK, TIMER_STOPPABLE)

/datum/dungeon_patrol/proc/tick()
	timer_id = null
	var/list/members = get_living_members()
	if(!length(members))
		return
	var/mob/living/leader = leader_ref?.resolve()
	if(!(leader in members))
		leader = members[1]
		leader_ref = WEAKREF(leader)
	for(var/mob/living/member as anything in members)
		var/datum/ai_controller/controller = member.ai_controller
		controller.add_subtree_at(/datum/ai_planning_subtree/dungeon_patrol, length(controller.planning_subtrees) + 1)
		if(member == leader)
			controller.clear_blackboard_key(BB_DUNGEON_PATROL_LEADER)
		else
			controller.set_blackboard_key(BB_DUNGEON_PATROL_LEADER, leader)
	if(!leader.ai_controller.blackboard[BB_DUNGEON_PATROL_POINT])
		if(!next_leg_time)
			next_leg_time = world.time + source.wait_time
		else if(world.time >= next_leg_time)
			next_leg_time = 0
			var/obj/effect/landmark/dungeon_waypoint/point = pick_point()
			if(point)
				leader.ai_controller.set_blackboard_key(BB_DUNGEON_PATROL_POINT, point)
	schedule_tick()

/datum/dungeon_patrol/proc/get_living_members()
	. = list()
	for(var/datum/weakref/member_ref as anything in member_refs)
		var/mob/living/member = member_ref.resolve()
		if(member && member.stat != DEAD && member.ai_controller)
			. += member

/datum/dungeon_patrol/proc/pick_point()
	var/list/points = dungeon.patrol_points - last_point
	if(length(points))
		last_point = pick(points)
	return last_point
