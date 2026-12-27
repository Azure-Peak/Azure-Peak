GLOBAL_LIST_INIT(dungeon_room_loot, list(
	/obj/effect/spawner/lootdrop/general_loot_mid = 4,
	/obj/effect/spawner/lootdrop/general_loot_hi = 4,
	/obj/effect/spawner/lootdrop/roguetown/dungeon/money = 4,
	/obj/effect/spawner/lootdrop/random_gem = 2,
	/obj/effect/spawner/lootdrop/valuable_clutter_spawner = 2,
	/obj/effect/spawner/lootdrop/valuable_candle_spawner = 1,
	/obj/effect/spawner/lootdrop/valuable_tableware_spawner = 1,
))

GLOBAL_LIST_INIT(dungeon_room_chests, list(
	/obj/structure/closet/crate/chest = 1,
	/obj/structure/closet/crate/chest/crate = 1,
	/obj/structure/closet/crate/chest/old_crate = 1,
	/obj/structure/closet/crate/chest/neu = 1,
))

/datum/dungeon/proc/record_rooms()
	for(var/atom/center as anything in lock_levers + stash_spots)
		room_turfs[center] = find_room_turfs(center)

/datum/dungeon/proc/find_room_turfs(atom/center)
	. = list()
	for(var/turf/open/tile in dview(DUNGEON_ROOM_RANGE, get_turf(center)))
		if(istype(tile, /turf/open/transparent/openspace) || istype(tile, /turf/open/water) || istype(tile, /turf/open/lava))
			continue
		if(is_type_in_list(get_area(tile), area_types))
			. += tile

/datum/dungeon/proc/pick_rooms()
	picked_levers.Cut()
	picked_stashes.Cut()
	var/list/spare_levers = list()
	var/list/used_wings = list()
	for(var/obj/structure/lever/lever as anything in shuffle(lock_levers))
		if(length(picked_levers) >= lever_rooms || (lever.wing && (lever.wing in used_wings)))
			spare_levers += lever
			continue
		picked_levers += lever
		used_wings += lever.wing
	while(length(picked_levers) < lever_rooms && length(spare_levers))
		picked_levers += popleft(spare_levers)
	for(var/obj/structure/lever/lever as anything in lock_levers)
		lever.invisibility = (lever in picked_levers) ? 0 : INVISIBILITY_MAXIMUM
	for(var/obj/effect/landmark/dungeon_stash/spot as anything in shuffle(stash_spots))
		if(length(picked_stashes) >= stash_rooms)
			break
		if(!is_in_picked_room(spot))
			picked_stashes += spot

/datum/dungeon/proc/is_in_picked_room(atom/spot)
	var/turf/spot_turf = get_turf(spot)
	for(var/atom/center as anything in picked_levers + picked_stashes)
		if(spot_turf in room_turfs[center])
			return TRUE
	return FALSE

/datum/dungeon/proc/queue_room_guards()
	for(var/atom/center as anything in picked_levers)
		queue_room_group(center, lever_room_guards)
	for(var/atom/center as anything in picked_stashes)
		queue_room_group(center, stash_room_guards)

/datum/dungeon/proc/queue_room_group(atom/center, budget)
	if(budget <= 0)
		return
	var/list/free_turfs = list()
	for(var/turf/tile as anything in room_turfs[center])
		if(!tile.is_blocked_turf())
			free_turfs += tile
	if(!length(free_turfs))
		free_turfs += get_turf(center)
	for(var/mob_type in compose_threat_picks(occupier.get_guard_types(), budget, DUNGEON_ROOM_MAX_GUARDS))
		spawn_queue += new /datum/dungeon_spawn_order(mob_type, pick(free_turfs))

/datum/dungeon/proc/fill_rooms()
	for(var/atom/center as anything in picked_levers)
		fill_room(center, lever_room_loot)
	for(var/atom/center as anything in picked_stashes)
		fill_room(center, stash_room_loot)

/datum/dungeon/proc/fill_room(atom/center, average_loot)
	if(average_loot <= 0)
		return
	var/list/containers = get_room_containers(center) + place_room_chests(center)
	var/budget = rand(round(average_loot * (1 - DUNGEON_ROOM_LOOT_SPREAD)), round(average_loot * (1 + DUNGEON_ROOM_LOOT_SPREAD)))
	var/list/candidates = GLOB.dungeon_room_loot.Copy()
	while(length(candidates))
		var/obj/effect/spawner/lootdrop/spawner_type = pickweight(candidates)
		var/cost = initial(spawner_type.loot_value)
		if(cost <= 0 || cost > budget)
			candidates -= spawner_type
			continue
		budget -= cost
		var/atom/destination = length(containers) ? pick(containers) : get_turf(center)
		var/list/before = destination.contents.Copy()
		new spawner_type(destination)
		for(var/obj/loot in destination.contents - before)
			loot_refs += WEAKREF(loot)

/datum/dungeon/proc/get_room_containers(atom/center)
	. = list()
	for(var/turf/tile as anything in room_turfs[center])
		for(var/obj/structure/closet/container in tile)
			if(container.locked || istype(container, /obj/structure/closet/crate/chest/dungeon))
				continue
			container.close()
			if(!container.opened)
				. += container

/datum/dungeon/proc/place_room_chests(atom/center)
	. = list()
	var/list/chest_turfs = list()
	for(var/turf/tile as anything in room_turfs[center])
		if(can_hold_chest(tile))
			chest_turfs += tile
	for(var/i in 1 to min(rand(DUNGEON_ROOM_CHESTS_MIN, DUNGEON_ROOM_CHESTS_MAX), length(chest_turfs)))
		var/chest_type = pickweight(GLOB.dungeon_room_chests)
		var/obj/structure/closet/crate/chest/chest = new chest_type(pick_n_take(chest_turfs))
		loot_refs += WEAKREF(chest)
		. += chest

/datum/dungeon/proc/can_hold_chest(turf/tile)
	var/static/list/openings = list(
		/obj/structure/mineral_door,
		/obj/structure/bars/passage,
		/obj/structure/gate,
		/obj/structure/stairs,
		/obj/structure/ladder,
		/obj/structure/fluff/traveltile,
	)
	if(tile.is_blocked_turf() || (locate(/obj/structure) in tile))
		return FALSE
	var/walled_dirs = NONE
	for(var/direction in GLOB.cardinals)
		var/turf/neighbor = get_step(tile, direction)
		if(!neighbor)
			continue
		for(var/obj/structure/fixture in neighbor)
			if(is_type_in_list(fixture, openings))
				return FALSE
		if(neighbor.is_blocked_turf(TRUE))
			walled_dirs |= direction
	if(!walled_dirs || (walled_dirs & (NORTH|SOUTH)) == (NORTH|SOUTH) || (walled_dirs & (EAST|WEST)) == (EAST|WEST))
		return FALSE
	return TRUE
