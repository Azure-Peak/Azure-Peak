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

GLOBAL_LIST_INIT(dungeon_room_lockboxes, list(
	/obj/structure/closet/crate/chest/dungeon_lockbox = 4,
	/obj/structure/closet/crate/chest/dungeon_lockbox/gold = 2,
	/obj/structure/closet/crate/chest/dungeon_lockbox/chest = 2,
	/obj/structure/closet/crate/chest/dungeon_lockbox/chest/gold = 1,
))

GLOBAL_LIST_INIT(dungeon_lockbox_loot, list(
	/obj/effect/spawner/lootdrop/random_gem = 4,
	/obj/effect/spawner/lootdrop/roguetown/dungeon/money = 3,
	/obj/effect/spawner/lootdrop/cheap_jewelry_spawner = 2,
	/obj/effect/spawner/lootdrop/valuable_jewelry_spawner = 1,
))

/datum/dungeon_layout_object/fixture/lock_lever
	var/wing
	var/obj/effect/landmark/dungeon_stash/spot

/datum/dungeon_layout_object/fixture/lock_lever/New(obj/structure/lever/dungeon/mapped, obj/effect/landmark/dungeon_stash/spot)
	..(mapped)
	wing = mapped.wing
	src.spot = spot

/datum/dungeon/proc/record_rooms()
	for(var/obj/effect/landmark/dungeon_stash/spot as anything in stash_spots)
		room_turfs[spot] = find_room_turfs(spot)
	for(var/obj/structure/lever/dungeon/lever as anything in lock_levers)
		lever_records += new /datum/dungeon_layout_object/fixture/lock_lever(lever, find_lever_spot(lever))

/datum/dungeon/proc/find_lever_spot(obj/structure/lever/dungeon/lever)
	var/turf/lever_turf = get_turf(lever)
	var/closest = INFINITY
	for(var/obj/effect/landmark/dungeon_stash/spot as anything in stash_spots)
		if(spot.z != lever_turf.z)
			continue
		var/distance = get_dist(spot, lever_turf)
		if(distance >= closest || !(lever_turf in dview(DUNGEON_ROOM_RANGE, get_turf(spot))))
			continue
		closest = distance
		. = spot

/datum/dungeon/proc/find_room_turfs(obj/effect/landmark/dungeon_stash/spot)
	. = list()
	for(var/turf/open/tile in dview(DUNGEON_ROOM_RANGE, get_turf(spot)))
		if(is_room_floor(tile))
			. += tile

/datum/dungeon/proc/is_room_floor(turf/open/tile)
	if(istype(tile, /turf/open/transparent/openspace) || istype(tile, /turf/open/water) || istype(tile, /turf/open/lava))
		return FALSE
	return is_type_in_list(get_area(tile), area_types)

/datum/dungeon/proc/pick_rooms()
	picked_lever_rooms.Cut()
	picked_stash_rooms.Cut()
	var/list/picked_records = pick_lever_records()
	for(var/datum/dungeon_layout_object/fixture/lock_lever/record as anything in lever_records)
		if(record in picked_records)
			restore_lock_lever(record)
			if(record.spot)
				picked_lever_rooms |= record.spot
		else
			var/obj/structure/lever/dungeon/unpicked = record.object_ref.resolve()
			if(unpicked)
				qdel(unpicked)
	for(var/obj/effect/landmark/dungeon_stash/spot as anything in shuffle(stash_spots))
		if(length(picked_stash_rooms) >= stash_rooms)
			break
		if(!is_in_picked_room(spot))
			picked_stash_rooms += spot
	roll_room_types()

/datum/dungeon/proc/roll_room_types()
	picked_room_types.Cut()
	var/list/used_types = list()
	for(var/obj/effect/landmark/dungeon_stash/spot as anything in shuffle(picked_lever_rooms + picked_stash_rooms))
		var/datum/dungeon_faction/holder = get_room_holder(spot)
		var/list/weights = room_types.Copy()
		for(var/type_path in holder.room_type_weights)
			weights[type_path] = holder.room_type_weights[type_path]
		var/list/candidates = list()
		for(var/type_path in weights - used_types)
			if(weights[type_path] > 0 && can_roll_room_type(GLOB.dungeon_room_types[type_path], spot, holder))
				candidates[type_path] = weights[type_path]
		var/datum/dungeon_room_type/rolled = GLOB.dungeon_room_types[length(candidates) ? pickweight(candidates) : /datum/dungeon_room_type/plain]
		if(forced_room_type && can_roll_room_type(GLOB.dungeon_room_types[forced_room_type], spot, holder))
			rolled = GLOB.dungeon_room_types[forced_room_type]
			forced_room_type = null
		picked_room_types[spot] = rolled
		if(!rolled.repeats)
			used_types += rolled.type
	forced_room_type = null

/datum/dungeon/proc/can_roll_room_type(datum/dungeon_room_type/room_type, obj/effect/landmark/dungeon_stash/spot, datum/dungeon_faction/holder)
	if(!room_type.lever_room_allowed && (spot in picked_lever_rooms))
		return FALSE
	if(room_type.needs_elites && !length(holder.elite_types))
		return FALSE
	if(room_type.needs_chest_tile && !length(get_chest_turfs(spot)))
		return FALSE
	if(room_type.mimic_type && get_room_guard_budget(spot) < initial_threat_point(room_type.mimic_type))
		return FALSE
	if(room_type.guards_ambush && !can_ambush(spot))
		return FALSE
	return TRUE

/datum/dungeon/proc/get_room_type(obj/effect/landmark/dungeon_stash/spot)
	return picked_room_types[spot] || GLOB.dungeon_room_types[/datum/dungeon_room_type/plain]

/datum/dungeon/proc/get_room_holder(obj/effect/landmark/dungeon_stash/spot)
	return (occupier2 && is_room_on_side2(spot)) ? occupier2 : occupier

/datum/dungeon/proc/pick_lever_records()
	. = list()
	var/list/spare_records = list()
	var/list/used_wings = list()
	var/list/used_spots = list()
	for(var/datum/dungeon_layout_object/fixture/lock_lever/record as anything in shuffle(lever_records))
		if(length(.) >= lever_rooms || (record.wing && (record.wing in used_wings)) || (record.spot && (record.spot in used_spots)))
			spare_records += record
			continue
		. += record
		used_wings += record.wing
		used_spots += record.spot
	while(length(.) < lever_rooms && length(spare_records))
		. += popleft(spare_records)

/datum/dungeon/proc/restore_lock_lever(datum/dungeon_layout_object/fixture/lock_lever/record)
	record.restore(area_types)
	var/obj/structure/lever/dungeon/lever = record.object_ref.resolve()
	lever.wing = record.wing
	lever.dungeon = src
	lock_levers |= lever

/datum/dungeon/proc/is_in_picked_room(obj/effect/landmark/dungeon_stash/spot)
	var/list/picked_rooms = picked_lever_rooms + picked_stash_rooms
	if(spot in picked_rooms)
		return TRUE
	var/turf/spot_turf = get_turf(spot)
	for(var/obj/effect/landmark/dungeon_stash/picked_spot as anything in picked_rooms)
		if(spot_turf in room_turfs[picked_spot])
			return TRUE
	return FALSE

/datum/dungeon/proc/queue_room_guards()
	ambushes.Cut()
	for(var/obj/effect/landmark/dungeon_stash/spot as anything in picked_lever_rooms + picked_stash_rooms)
		queue_room_group(spot, get_room_guard_budget(spot))

/datum/dungeon/proc/get_room_guard_budget(obj/effect/landmark/dungeon_stash/spot)
	return round(((spot in picked_lever_rooms) ? lever_room_guards : stash_room_guards) * garrison_multiplier)

/datum/dungeon/proc/queue_room_group(obj/effect/landmark/dungeon_stash/spot, budget)
	var/datum/dungeon_room_type/room_type = get_room_type(spot)
	if(room_type.mimic_type)
		budget -= initial_threat_point(room_type.mimic_type)
	if(budget <= 0)
		return
	if(room_type.guards_ambush)
		ambushes[spot] = budget
		return
	var/max_guards = get_room_guard_cap(spot)
	if(max_guards <= 0)
		return
	var/list/free_turfs = list()
	for(var/turf/tile as anything in room_turfs[spot])
		if(!tile.is_blocked_turf() && can_claim_spawn_turf(tile))
			free_turfs += tile
	if(!length(free_turfs))
		var/turf/spot_turf = get_turf(spot)
		if(!can_claim_spawn_turf(spot_turf))
			return
		free_turfs += spot_turf
	var/datum/dungeon_faction/holder = get_room_holder(spot)
	var/on_side2 = holder == occupier2
	for(var/mob_type in compose_guards(holder.get_garrison_types(FALSE, room_type.guard_tier), budget, min(max_guards, length(free_turfs))))
		var/turf/spawn_turf = pick_n_take(free_turfs)
		claimed_spawn_turfs += spawn_turf
		spawn_queue += new /datum/dungeon_spawn_order(mob_type, spawn_turf, null, on_side2)

/datum/dungeon/proc/get_room_guard_cap(obj/effect/landmark/dungeon_stash/spot)
	var/datum/dungeon_room_type/room_type = get_room_type(spot)
	return min(room_type.max_guards, DUNGEON_ROOM_MAX_MOBS - length(claimed_spawn_turfs & room_turfs[spot]))

/datum/dungeon/proc/is_room_on_side2(obj/effect/landmark/dungeon_stash/spot)
	var/closest = INFINITY
	. = FALSE
	for(var/obj/effect/landmark/dungeon_guard/guard_spot as anything in guard_spawns)
		if(guard_spot.z != spot.z)
			continue
		var/distance = get_dist(guard_spot, spot)
		if(distance < closest)
			closest = distance
			. = guard_spot.faction2

/datum/dungeon/proc/can_ambush(obj/effect/landmark/dungeon_stash/spot)
	if(!(spot in picked_lever_rooms) && !length(get_chest_turfs(spot)))
		return FALSE
	return length(get_ambush_turfs(spot)) > 0

/datum/dungeon/proc/get_ambush_turfs(obj/effect/landmark/dungeon_stash/spot)
	. = list()
	var/turf/start = get_turf(spot)
	var/list/room = room_turfs[spot]
	var/list/seen = list()
	seen[start] = TRUE
	var/list/frontier = list(start)
	var/index = 0
	while(index < length(frontier))
		index++
		var/turf/tile = frontier[index]
		for(var/direction in GLOB.cardinals)
			var/turf/open/neighbor = get_step(tile, direction)
			if(!istype(neighbor) || seen[neighbor])
				continue
			seen[neighbor] = TRUE
			if(get_dist(neighbor, start) > DUNGEON_AMBUSH_RANGE || !is_ambush_path(neighbor))
				continue
			frontier += neighbor
			if(!(neighbor in room) && !neighbor.is_blocked_turf())
				. += neighbor

/datum/dungeon/proc/is_ambush_path(turf/open/tile)
	if(!is_room_floor(tile) || is_boss_room_edge(tile))
		return FALSE
	for(var/obj/structure/blocker in tile)
		if(blocker.density && !istype(blocker, /obj/structure/mineral_door))
			return FALSE
	return TRUE

/datum/dungeon/proc/get_hidden_ambush_turfs(obj/effect/landmark/dungeon_stash/spot)
	var/list/candidates = get_ambush_turfs(spot)
	var/list/seen = list()
	for(var/mob/living/player as anything in get_players())
		var/turf/player_turf = get_turf(player)
		if(player_turf.z != spot.z || get_dist(player_turf, spot) > DUNGEON_AMBUSH_RANGE * 2)
			continue
		for(var/turf/tile in dview(DUNGEON_AMBUSH_RANGE, player_turf))
			seen[tile] = TRUE
	. = list()
	for(var/turf/tile as anything in candidates)
		if(!seen[tile])
			. += tile
	if(!length(.))
		return candidates

/datum/dungeon/proc/watch_room_chests(obj/effect/landmark/dungeon_stash/spot)
	for(var/turf/tile as anything in room_turfs[spot])
		for(var/obj/structure/closet/chest in tile)
			RegisterSignal(chest, COMSIG_CLOSET_OPENED, PROC_REF(on_room_chest_opened), TRUE)

/datum/dungeon/proc/on_room_chest_opened(obj/structure/closet/source, mob/living/user)
	SIGNAL_HANDLER
	var/turf/chest_turf = get_turf(source)
	for(var/obj/effect/landmark/dungeon_stash/spot as anything in ambushes)
		if(chest_turf in room_turfs[spot])
			INVOKE_ASYNC(src, PROC_REF(spring_ambush), spot, user)
			return

/datum/dungeon/proc/spring_lever_ambush(obj/structure/lever/dungeon/lever, mob/living/user)
	for(var/datum/dungeon_layout_object/fixture/lock_lever/record as anything in lever_records)
		if(record.spot && record.object_ref.resolve() == lever)
			INVOKE_ASYNC(src, PROC_REF(spring_ambush), record.spot, user)
			return

/datum/dungeon/proc/spring_ambush(obj/effect/landmark/dungeon_stash/spot, mob/living/target)
	var/budget = ambushes[spot]
	if(!budget)
		return
	ambushes -= spot
	var/datum/dungeon_faction/holder = get_room_holder(spot)
	var/datum/dungeon_room_type/room_type = get_room_type(spot)
	var/list/picks = compose_guards(holder.get_garrison_types(FALSE, room_type.guard_tier), budget, max(get_room_guard_cap(spot), 1))
	if(!length(picks))
		return
	var/list/victims = list()
	for(var/mob/living/player as anything in get_players())
		var/turf/player_turf = get_turf(player)
		if(player_turf.z == spot.z && get_dist(player_turf, spot) <= DUNGEON_AMBUSH_RANGE)
			victims += player
	if(!target && length(victims))
		target = pick(victims)
	var/list/spawn_turfs = get_hidden_ambush_turfs(spot)
	var/has_humans = FALSE
	for(var/mob_type in picks)
		var/turf/spawn_turf = length(spawn_turfs) ? popleft(spawn_turfs) : get_turf(spot)
		var/mob/living/ambusher = spawn_dungeon_mob(mob_type, spawn_turf, holder == occupier2)
		if(ishuman(ambusher))
			has_humans = TRUE
		addtimer(CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(apply_ambush_aggro), ambusher, target), AMBUSH_AGGRO_DELAY)
	announce_ambush(victims, has_humans)

/datum/dungeon/proc/announce_ambush(list/victims, has_humans)
	var/static/list/beast_sounds = list('sound/misc/jumpscare (1).ogg', 'sound/misc/jumpscare (2).ogg', 'sound/misc/jumpscare (3).ogg', 'sound/misc/jumpscare (4).ogg')
	var/static/list/human_sounds = list('sound/misc/jumphumans (1).ogg', 'sound/misc/jumphumans (2).ogg', 'sound/misc/jumphumans (3).ogg')
	var/ambush_sound = pick(has_humans ? human_sounds : beast_sounds)
	for(var/mob/living/victim as anything in victims)
		victim.playsound_local(victim, ambush_sound, 100)
		shake_camera(victim, 2, 2)
		to_chat(victim, span_userdanger("An ambush!!!"))

/datum/dungeon/proc/fill_rooms()
	for(var/obj/effect/landmark/dungeon_stash/spot as anything in picked_lever_rooms)
		fill_room(spot, round(lever_room_loot * garrison_multiplier))
	for(var/obj/effect/landmark/dungeon_stash/spot as anything in picked_stash_rooms)
		fill_room(spot, round(stash_room_loot * garrison_multiplier))

/datum/dungeon/proc/fill_room(obj/effect/landmark/dungeon_stash/spot, average_loot)
	if(average_loot <= 0)
		return
	var/datum/dungeon_room_type/room_type = get_room_type(spot)
	average_loot = round(average_loot * room_type.loot_multiplier)
	var/list/loot_table = room_type.loot_table || GLOB.dungeon_room_loot
	var/loot_budget = roll_room_loot(average_loot)
	var/obj/structure/closet/lockbox
	if(room_type.loot_in_lockbox)
		lockbox = place_room_lockbox(spot, average_loot)
	if(lockbox)
		spawn_room_loot(loot_table, loot_budget, list(lockbox), get_turf(lockbox))
	else
		if(room_type.mimic_type)
			var/mimic_budget = round(loot_budget * DUNGEON_MIMIC_LOOT_SHARE)
			if(place_room_mimic(spot, room_type.mimic_type, loot_table, mimic_budget))
				loot_budget -= mimic_budget
		fill_room_containers(spot, room_type, loot_table, loot_budget)
		place_room_lockbox(spot, average_loot)
	if(length(room_type.trap_types))
		place_room_traps(spot, room_type.trap_types)
	if(room_type.guards_ambush)
		watch_room_chests(spot)

/datum/dungeon/proc/fill_room_containers(obj/effect/landmark/dungeon_stash/spot, datum/dungeon_room_type/room_type, list/loot_table, loot_budget)
	var/list/placed = list()
	var/list/containers = room_type.loot_on_surfaces ? get_room_surfaces(spot) : list()
	if(!length(containers))
		placed = place_room_chests(spot)
		containers = get_room_containers(spot) + placed
	if(!length(containers))
		containers = get_room_surfaces(spot)
	spawn_room_loot(loot_table, loot_budget, containers, get_turf(spot))
	for(var/obj/structure/closet/chest as anything in placed)
		remove_if_empty(chest)

/datum/dungeon/proc/place_room_mimic(obj/effect/landmark/dungeon_stash/spot, mimic_type, list/loot_table, loot_budget)
	var/list/chest_turfs = get_chest_turfs(spot)
	if(!length(chest_turfs))
		return FALSE
	var/mob/living/mimic = new mimic_type(pick(chest_turfs))
	set_side(mimic, get_room_holder(spot) == occupier2 ? FACTION_DUNGEON_2 : FACTION_DUNGEON)
	loot_refs += WEAKREF(mimic)
	spawn_room_loot(loot_table, loot_budget, list(mimic), get_turf(mimic), TRUE)
	return TRUE

/datum/dungeon/proc/place_room_traps(obj/effect/landmark/dungeon_stash/spot, list/trap_types)
	var/list/free_turfs = list()
	for(var/turf/tile as anything in room_turfs[spot])
		if(!tile.is_blocked_turf() && !(locate(/obj/structure) in tile))
			free_turfs += tile
	for(var/i in 1 to min(rand(DUNGEON_ROOM_TRAPS_MIN, DUNGEON_ROOM_TRAPS_MAX), length(free_turfs)))
		var/trap_type = pickweight(trap_types)
		var/obj/structure/trap/trap = new trap_type(pick_n_take(free_turfs))
		if(QDELETED(trap))
			continue
		trap.ignored_factions = list(FACTION_DUNGEON, FACTION_DUNGEON_2)
		loot_refs += WEAKREF(trap)

/datum/dungeon/proc/roll_room_loot(average_loot)
	return rand(round(average_loot * (1 - DUNGEON_ROOM_LOOT_SPREAD)), round(average_loot * (1 + DUNGEON_ROOM_LOOT_SPREAD)))

/datum/dungeon/proc/spawn_room_loot(list/loot_table, budget, list/containers, turf/fallback, first_pick_free = FALSE)
	var/list/candidates = loot_table.Copy()
	while(length(candidates))
		var/obj/effect/spawner/lootdrop/spawner_type = pickweight(candidates)
		var/cost = initial(spawner_type.loot_value)
		if(cost <= 0 || (cost > budget && !first_pick_free))
			candidates -= spawner_type
			continue
		first_pick_free = FALSE
		budget -= cost
		var/atom/destination = length(containers) ? pick(containers) : fallback
		var/list/before = destination.contents.Copy()
		new spawner_type(destination)
		for(var/obj/loot in destination.contents - before)
			loot_refs += WEAKREF(loot)

/datum/dungeon/proc/place_room_lockbox(obj/effect/landmark/dungeon_stash/spot, average_loot)
	var/list/chest_turfs = get_chest_turfs(spot)
	if(!length(chest_turfs))
		return
	var/datum/dungeon_room_type/room_type = get_room_type(spot)
	var/lockbox_type = pickweight(room_type.lockbox_types || GLOB.dungeon_room_lockboxes)
	var/obj/structure/closet/crate/chest/dungeon_lockbox/lockbox = new lockbox_type(pick(chest_turfs))
	loot_refs += WEAKREF(lockbox)
	spawn_room_loot(GLOB.dungeon_lockbox_loot, roll_room_loot(average_loot * lockbox.loot_share), list(lockbox), get_turf(lockbox), TRUE)
	return lockbox

/datum/dungeon/proc/get_room_containers(obj/effect/landmark/dungeon_stash/spot)
	. = list()
	for(var/turf/tile as anything in room_turfs[spot])
		for(var/obj/structure/closet/container in tile)
			if(container.locked || istype(container, /obj/structure/closet/crate/chest/dungeon) || istype(container, /obj/structure/closet/dirthole))
				continue
			container.close()
			if(!container.opened)
				. += container

/datum/dungeon/proc/get_room_surfaces(obj/effect/landmark/dungeon_stash/spot)
	. = list()
	for(var/turf/tile as anything in room_turfs[spot])
		if((locate(/obj/structure/rack) in tile) || (locate(/obj/structure/table) in tile))
			. += tile

/datum/dungeon/proc/place_room_chests(obj/effect/landmark/dungeon_stash/spot)
	. = list()
	var/list/chest_turfs = get_chest_turfs(spot)
	for(var/i in 1 to min(rand(DUNGEON_ROOM_CHESTS_MIN, DUNGEON_ROOM_CHESTS_MAX), length(chest_turfs)))
		var/chest_type = pickweight(GLOB.dungeon_room_chests)
		var/obj/structure/closet/crate/chest/chest = new chest_type(pick_n_take(chest_turfs))
		loot_refs += WEAKREF(chest)
		. += chest

/datum/dungeon/proc/get_chest_turfs(obj/effect/landmark/dungeon_stash/spot)
	. = list()
	for(var/turf/tile as anything in room_turfs[spot])
		if(can_hold_chest(tile))
			. += tile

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
