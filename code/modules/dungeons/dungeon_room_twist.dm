GLOBAL_LIST_INIT(dungeon_room_twists, build_dungeon_room_twists())

/proc/build_dungeon_room_twists()
	. = list()
	for(var/twist_type in subtypesof(/datum/dungeon_room_twist))
		.[twist_type] = new twist_type

/datum/dungeon_room_twist
	var/name
	var/guard_tier = DUNGEON_SPOT_GUARD
	var/max_guards = DUNGEON_ROOM_MAX_GUARDS
	var/needs_mooks = FALSE
	var/bomber_count = 0

/datum/dungeon_room_twist/pack
	name = "pack"
	guard_tier = DUNGEON_SPOT_MOOK
	max_guards = DUNGEON_ROOM_MAX_MOBS
	needs_mooks = TRUE

/datum/dungeon_room_twist/bombers
	name = "bombers"
	bomber_count = DUNGEON_TWIST_BOMBERS

/datum/dungeon/proc/roll_room_twist(obj/effect/landmark/dungeon_stash/spot)
	var/datum/dungeon_room_type/room_type = get_room_type(spot)
	if(room_type.guard_tier != DUNGEON_SPOT_GUARD || !prob(DUNGEON_ROOM_TWIST_CHANCE))
		return
	var/datum/dungeon_faction/holder = get_room_holder(spot)
	var/list/weights = DUNGEON_ROOM_TWISTS
	for(var/twist_type in holder.room_twist_weights)
		weights[twist_type] = holder.room_twist_weights[twist_type]
	var/list/candidates = list()
	for(var/twist_type in weights)
		if(weights[twist_type] > 0 && can_roll_room_twist(GLOB.dungeon_room_twists[twist_type], holder))
			candidates[twist_type] = weights[twist_type]
	if(length(candidates))
		picked_room_twists[spot] = GLOB.dungeon_room_twists[pickweight(candidates)]

/datum/dungeon/proc/can_roll_room_twist(datum/dungeon_room_twist/twist, datum/dungeon_faction/holder)
	if(twist.needs_mooks && !length(holder.mook_types))
		return FALSE
	if(twist.bomber_count && !length(holder.bomber_types))
		return FALSE
	return TRUE

/datum/dungeon/proc/compose_room_guards(obj/effect/landmark/dungeon_stash/spot, budget, max_guards)
	. = list()
	var/datum/dungeon_faction/holder = get_room_holder(spot)
	var/datum/dungeon_room_type/room_type = get_room_type(spot)
	var/datum/dungeon_room_twist/twist = picked_room_twists[spot]
	if(twist?.bomber_count)
		for(var/i in 1 to min(twist.bomber_count, max_guards))
			var/bomber_type = pickweight(holder.bomber_types)
			. += bomber_type
			budget -= initial_threat_point(bomber_type)
			queued_mobs++
	if(budget > 0 && length(.) < max_guards)
		. += compose_guards(holder.get_garrison_types(FALSE, twist ? twist.guard_tier : room_type.guard_tier), budget, max_guards - length(.))
