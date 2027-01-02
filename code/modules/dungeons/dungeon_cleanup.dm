/datum/dungeon/proc/get_layout_turfs()
	if(!layout_corner)
		return list()
	return block(layout_corner, locate(layout_corner.x + layout.width - 1, layout_corner.y + layout.height - 1, layout_corner.z + layout.floors - 1))

/datum/dungeon/proc/record_layout()
	for(var/turf/tile as anything in get_layout_turfs())
		layout_tiles += new /datum/dungeon_layout_tile(tile)
		for(var/obj/mapped in tile)
			if(isstructure(mapped) || ismachinery(mapped))
				layout_objects += new /datum/dungeon_layout_object(mapped, is_fixed_object(mapped))
			else if(isitem(mapped) || istype(mapped, /obj/effect/decal))
				layout_clutter[WEAKREF(mapped)] = TRUE

/datum/dungeon/proc/is_fixed_object(obj/mapped)
	if((mapped in chests) || (mapped in boss_gates))
		return TRUE
	return is_type_in_list(mapped, list(
		/obj/structure/fluff/traveltile,
		/obj/structure/lever,
		/obj/structure/winch,
		/obj/structure/gate,
		/obj/structure/closet/crate/chest/loot_chest,
	))

/datum/dungeon/proc/clean_layout()
	save_crown_items()
	for(var/datum/dungeon_layout_tile/record as anything in layout_tiles)
		record.restore()
	var/list/kept = layout_clutter.Copy()
	for(var/datum/dungeon_layout_object/record as anything in layout_objects)
		if(record.fixed)
			record.reset_gate()
		else
			record.restore(area_types)
		kept[record.object_ref] = TRUE
	var/list/turfs = get_layout_turfs()
	for(var/turf/tile as anything in turfs)
		for(var/obj/structure/container in tile)
			if(istype(container, /obj/structure/closet) || istype(container, /obj/structure/handcart))
				container.dump_contents()
		for(var/obj/placed in tile)
			if((isstructure(placed) || ismachinery(placed)) && !kept[WEAKREF(placed)] && !is_fixed_object(placed))
				qdel(placed)
	for(var/turf/tile as anything in turfs)
		for(var/mob/living/occupant in tile)
			clean_mob(occupant)
	for(var/turf/tile as anything in turfs)
		for(var/obj/clutter in tile)
			if((isitem(clutter) || istype(clutter, /obj/effect/decal)) && !kept[WEAKREF(clutter)])
				qdel(clutter)
		for(var/obj/structure/closet/closet in tile)
			closet.close()

/datum/dungeon/proc/save_crown_items()
	var/obj/item/clothing/head/roguetown/crown/serpcrown/crown = SSroguemachine.crown
	if(crown && is_type_in_list(get_area(crown), area_types))
		crown.anti_stall()
	var/obj/item/roguekey/lord/key = SSroguemachine.key
	if(key && is_type_in_list(get_area(key), area_types))
		key.anti_stall()

/datum/dungeon/proc/clean_mob(mob/living/occupant)
	if(occupant.stat == DEAD)
		if(occupant.key)
			occupant.ghostize(FALSE)
		qdel(occupant)
		return
	if(occupant.client)
		return
	for(var/datum/dungeon_mapped_mob/record as anything in mapped_mobs)
		if(record.mob_ref?.resolve() == occupant)
			return
	if(occupant.mind || is_tame(occupant))
		occupant.forceMove(get_exit_turf())
		return
	qdel(occupant)

/datum/dungeon/proc/is_tame(mob/living/occupant)
	if(!isanimal(occupant))
		return FALSE
	var/mob/living/simple_animal/animal = occupant
	return animal.tame

/datum/dungeon/proc/has_fallen_players(count_living = FALSE)
	for(var/mob/living/carbon/human/fallen as anything in GLOB.human_list)
		if(!count_living && fallen.stat != DEAD)
			continue
		if((fallen.mind || fallen.last_mind) && !is_boss(fallen) && is_type_in_list(get_area(fallen), area_types))
			return TRUE
	return FALSE

/datum/dungeon/proc/is_party_downed()
	. = FALSE
	for(var/mob/living/player as anything in get_players())
		if(is_boss(player))
			continue
		if(player.stat < SOFT_CRIT || (player.IsSleeping() && !player.InCritical()))
			return FALSE
		. = TRUE

/datum/dungeon/proc/check_downed()
	if(state != DUNGEON_STATE_OCCUPIED || reoccupy_timer || !is_party_downed())
		downed_since = 0
		return
	if(!downed_since)
		downed_since = world.time
		return
	if(world.time - downed_since < DUNGEON_DOWNED_WIPE_DELAY)
		return
	downed_since = 0
	if(layout)
		end_run()
	else if(boss_fight_active)
		reset_boss_fight()

/datum/dungeon/proc/on_empty_due()
	empty_timer = null
	if(state != DUNGEON_STATE_OCCUPIED || has_players())
		return
	if(!layout)
		if(boss_fight_active)
			reset_boss_fight()
		return
	if(has_fallen_players(count_living = TRUE))
		end_run()
		return
	return_belongings()
	release_party()
	if(has_losses())
		restock()

/datum/dungeon/proc/has_losses()
	if(boss_fight_active)
		return TRUE
	for(var/datum/weakref/spawned_ref as anything in spawned_refs)
		var/mob/living/spawned = spawned_ref.resolve()
		if(!spawned || spawned.stat == DEAD)
			return TRUE
	for(var/datum/dungeon_mapped_mob/record as anything in mapped_mobs)
		var/mob/living/mapped = record.mob_ref?.resolve()
		if(!mapped || mapped.stat == DEAD)
			return TRUE
	return FALSE

/datum/dungeon/proc/reset_boss_fight()
	var/boss_type = pick_boss_type(occupier)
	if(!boss_type)
		return
	challenge?.end()
	clear_boss_room()
	unregister_bosses()
	boss_ref = null
	delete_mobs(fight_refs)
	spawned_refs -= fight_refs
	fight_refs.Cut()
	return_survivors()
	spawn_bosses(boss_type)
	reset_levers(boss_levers)
	ready_boss_fight()

/datum/dungeon/proc/clear_boss_room()
	var/list/room = find_boss_room()
	var/list/spots = find_boss_room_exit(room)
	if(!length(spots))
		return
	for(var/mob/living/fallen as anything in GLOB.mob_living_list.Copy())
		if(isbrain(fallen) || is_boss(fallen) || !(get_turf(fallen) in room))
			continue
		if(!fallen.client && !fallen.mind && !had_player(fallen) && !is_tame(fallen))
			continue
		fallen.buckled?.unbuckle_mob(fallen, TRUE)
		fallen.forceMove(pick(spots))
	for(var/turf/tile as anything in room)
		for(var/obj/item/dropped in tile)
			if(can_clear_item(dropped))
				dropped.forceMove(pick(spots))

/datum/dungeon/proc/can_clear_item(obj/item/dropped)
	if(dropped.anchored || (dropped.item_flags & ABSTRACT) || dropped.GetComponent(/datum/component/dungeon_gear))
		return FALSE
	if(istype(dropped, /obj/item/bodypart))
		var/obj/item/bodypart/limb = dropped
		if(limb.original_owner && !limb.original_owner.mind && !had_player(limb.original_owner))
			return FALSE
	var/datum/weakref/item_ref = WEAKREF(dropped)
	return !boss_room_clutter[item_ref] && !(item_ref in loot_refs) && !(item_ref in reward_refs)

/datum/dungeon/proc/find_boss_room_exit(list/room)
	var/list/gate_tiles = get_boss_gate_tiles()
	var/list/exits = list()
	for(var/turf/tile as anything in room)
		for(var/direction in GLOB.cardinals)
			var/turf/outside = get_step(tile, direction)
			if(!is_boss_room_exit(outside, gate_tiles))
				continue
			for(var/i in 1 to DUNGEON_BOSS_EXIT_DEPTH)
				outside = get_step(outside, direction)
				if(!is_boss_room_exit(outside, gate_tiles))
					break
			if(is_outside_boss_room(outside, room, gate_tiles))
				exits |= outside
	if(!length(exits))
		return list()
	var/turf/chosen = exits[1]
	var/obj/trigger = get_boss_trigger()
	if(trigger)
		for(var/turf/outside as anything in exits)
			if(get_dist(outside, trigger) < get_dist(chosen, trigger))
				chosen = outside
	. = list(chosen)
	for(var/direction in GLOB.cardinals)
		var/turf/neighbor = get_step(chosen, direction)
		if(is_outside_boss_room(neighbor, room, gate_tiles))
			. += neighbor

/datum/dungeon/proc/get_boss_gate_tiles()
	. = list()
	for(var/obj/structure/boss_gate as anything in boss_gates)
		if(istype(boss_gate, /obj/structure/gate))
			var/obj/structure/gate/wide_gate = boss_gate
			. |= wide_gate.turfsy
		else
			. |= get_turf(boss_gate)

/datum/dungeon/proc/get_boss_trigger()
	for(var/obj/structure/lever/dungeon/lever as anything in boss_levers)
		if(lever.z == boss_spawn.z)
			return lever
	for(var/obj/structure/winch/winch as anything in SSdungeons.boss_winches)
		if(winch.dungeon == src && winch.z == boss_spawn.z)
			return winch

/datum/dungeon/proc/is_boss_room_exit(turf/tile, list/gate_tiles)
	if(!tile)
		return FALSE
	return (tile in gate_tiles) || (locate(/obj/effect/oneway/dungeon_fog) in tile) || (locate(/obj/effect/dungeon_fight_trigger) in tile)

/datum/dungeon/proc/is_outside_boss_room(turf/tile, list/room, list/gate_tiles)
	return tile && !(tile in room) && !(tile in gate_tiles) && !is_boss_room_edge(tile) && !tile.is_blocked_turf(TRUE)

/datum/dungeon/proc/restock()
	var/boss_type = pick_boss_type(occupier)
	if(!boss_type)
		return
	challenge?.end()
	unregister_bosses()
	boss_ref = null
	deltimer(spawn_timer)
	spawn_timer = null
	QDEL_LIST(spawn_queue)
	clear_spawned_mobs()
	return_survivors()
	populate(boss_type)

/datum/dungeon/proc/record_turf_change(turf/tile)
	if(layout || !boss_spawn || !repopulates || changed_tiles[tile])
		return
	changed_tiles[tile] = new /datum/dungeon_layout_tile(tile)

/datum/dungeon/proc/restore_changed_tiles()
	for(var/turf/tile as anything in changed_tiles)
		var/datum/dungeon_layout_tile/record = changed_tiles[tile]
		record.restore()
	changed_tiles.Cut()

/datum/dungeon_layout_tile
	var/turf/tile
	var/tile_type
	var/tile_dir
	var/list/tile_baseturfs

/datum/dungeon_layout_tile/New(turf/tile)
	src.tile = tile
	tile_type = tile.type
	tile_dir = tile.dir
	tile_baseturfs = tile.baseturfs

/datum/dungeon_layout_tile/proc/restore()
	if(tile.type == tile_type)
		return
	tile = tile.ChangeTurf(tile_type, tile_baseturfs)
	tile.setDir(tile_dir)

/datum/dungeon_layout_object
	var/object_type
	var/turf/home
	var/datum/weakref/object_ref
	var/fixed
	var/object_name
	var/object_desc
	var/object_dir
	var/object_layer
	var/object_pixel_x
	var/object_pixel_y
	var/object_locked
	var/was_lit
	var/starts_open

/datum/dungeon_layout_object/New(obj/mapped, fixed)
	object_type = mapped.type
	home = get_turf(mapped)
	object_ref = WEAKREF(mapped)
	src.fixed = fixed
	starts_open = istype(mapped, /obj/structure/gate/preopen) || istype(mapped, /obj/structure/gate/bars/preopen)
	object_name = mapped.name
	object_desc = mapped.desc
	object_dir = mapped.dir
	object_layer = mapped.layer
	object_pixel_x = mapped.pixel_x
	object_pixel_y = mapped.pixel_y
	if(istype(mapped, /obj/structure/mineral_door))
		var/obj/structure/mineral_door/door = mapped
		object_locked = door.locked
	else if(istype(mapped, /obj/structure/closet))
		var/obj/structure/closet/closet = mapped
		object_locked = closet.locked
	else if(istype(mapped, /obj/machinery/light))
		var/obj/machinery/light/light = mapped
		was_lit = light.on

/datum/dungeon_layout_object/proc/reset_gate()
	var/obj/structure/gate/gate = object_ref.resolve()
	if(!istype(gate) || gate.boss_gate)
		return
	gate.obj_integrity = gate.max_integrity
	gate.set_gate_open(starts_open)

/datum/dungeon_layout_object/proc/restore(list/area_types)
	var/obj/current = object_ref.resolve()
	if(is_worn(current))
		current = replace(current, area_types)
	if(istype(current, /obj/structure/mineral_door))
		var/obj/structure/mineral_door/door = current
		if(door.door_opened)
			door.force_closed()
		door.locked = object_locked
	else if(istype(current, /obj/structure/closet))
		var/obj/structure/closet/closet = current
		closet.locked = object_locked
		closet.update_icon()

/datum/dungeon_layout_object/proc/replace(obj/current, list/area_types)
	if(current && is_type_in_list(get_area(current), area_types))
		qdel(current)
	current = new object_type(home)
	current.name = object_name
	current.desc = object_desc
	current.setDir(object_dir)
	current.layer = object_layer
	current.pixel_x = object_pixel_x
	current.pixel_y = object_pixel_y
	object_ref = WEAKREF(current)
	return current

/datum/dungeon_layout_object/proc/is_worn(obj/current)
	if(!current || current.loc != home || current.obj_broken || current.obj_integrity < current.max_integrity)
		return TRUE
	if(!was_lit)
		return FALSE
	var/obj/machinery/light/light = current
	return !light.on
