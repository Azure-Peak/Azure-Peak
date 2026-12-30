SUBSYSTEM_DEF(dungeons)
	name = "Dungeons"
	flags = SS_NO_FIRE
	init_order = INIT_ORDER_MINOR_MAPPING
	var/list/dungeons = list()
	var/list/fog_walls = list()
	var/list/boss_levers = list()
	var/list/lock_levers = list()
	var/list/boss_winches = list()
	var/list/boss_gates = list()
	var/list/dungeon_chests = list()
	var/list/layout_levels = list()
	var/can_add_layout_levels = FALSE
	var/list/unknown_portals = list()
	var/list/dropped_loot = list()
	var/list/region_bounds = list()

/datum/controller/subsystem/dungeons/PreInit()
	for(var/dungeon_type in subtypesof(/datum/dungeon))
		dungeons += new dungeon_type()

/datum/controller/subsystem/dungeons/Initialize(mapload)
	for(var/obj/effect/landmark/dungeon_boss/boss_spawn in GLOB.landmarks_list)
		var/datum/dungeon/dungeon = get_dungeon_at(boss_spawn)
		if(!dungeon)
			stack_trace("Dungeon boss landmark outside any dungeon area at [AREACOORD(boss_spawn)]")
			continue
		if(istype(boss_spawn, /obj/effect/landmark/dungeon_boss/faction2))
			dungeon.boss_spawn2 = boss_spawn
			continue
		if(dungeon.boss_spawn)
			stack_trace("Second boss landmark for [dungeon.name] at [AREACOORD(boss_spawn)]")
			continue
		dungeon.boss_spawn = boss_spawn
	for(var/obj/effect/landmark/dungeon_guard/guard_spawn in GLOB.landmarks_list)
		var/datum/dungeon/dungeon = get_dungeon_at(guard_spawn)
		if(!dungeon)
			stack_trace("Dungeon guard landmark outside any dungeon area at [AREACOORD(guard_spawn)]")
			continue
		if(istype(guard_spawn, /obj/effect/landmark/dungeon_guard/boss_fight))
			dungeon.boss_fight_spawns += guard_spawn
		else
			dungeon.guard_spawns += guard_spawn
	for(var/obj/effect/landmark/dungeon_stash/stash_spot in GLOB.landmarks_list)
		var/datum/dungeon/dungeon = get_dungeon_at(stash_spot)
		if(!dungeon)
			stack_trace("Dungeon stash landmark outside any dungeon area at [AREACOORD(stash_spot)]")
			continue
		dungeon.stash_spots += stash_spot
	for(var/obj/effect/oneway/dungeon_fog/fog as anything in fog_walls)
		var/datum/dungeon/dungeon = get_dungeon_at(fog)
		if(!dungeon)
			stack_trace("Dungeon fog wall outside any dungeon area at [AREACOORD(fog)]")
			continue
		dungeon.fog_walls += fog
		fog.dungeon = dungeon
	for(var/obj/structure/lever/dungeon/lever as anything in boss_levers)
		var/datum/dungeon/dungeon = get_dungeon_at(lever)
		if(!dungeon)
			stack_trace("Dungeon boss lever outside any dungeon area at [AREACOORD(lever)]")
			continue
		dungeon.boss_levers += lever
		lever.dungeon = dungeon
	for(var/obj/structure/lever/dungeon/lever as anything in lock_levers)
		var/datum/dungeon/dungeon = get_dungeon_at(lever)
		if(!dungeon)
			stack_trace("Dungeon lock lever outside any dungeon area at [AREACOORD(lever)]")
			continue
		dungeon.lock_levers += lever
		lever.dungeon = dungeon
	for(var/obj/structure/winch/winch as anything in boss_winches)
		var/datum/dungeon/dungeon = get_dungeon_at(winch)
		if(!dungeon)
			stack_trace("Dungeon boss winch outside any dungeon area at [AREACOORD(winch)]")
			continue
		winch.dungeon = dungeon
	for(var/obj/structure/boss_gate as anything in boss_gates)
		var/datum/dungeon/dungeon = get_dungeon_at(boss_gate)
		if(!dungeon)
			stack_trace("Dungeon boss gate outside any dungeon area at [AREACOORD(boss_gate)]")
			continue
		dungeon.boss_gates += boss_gate
	for(var/obj/structure/closet/crate/chest/dungeon/chest as anything in dungeon_chests)
		var/datum/dungeon/dungeon = get_dungeon_at(chest)
		if(!dungeon)
			stack_trace("Dungeon chest outside any dungeon area at [AREACOORD(chest)]")
			continue
		dungeon.chests += chest
		chest.dungeon = dungeon
	// Due to initilization order, this is actually the cheapest way we can do it to claim mobs that are already in dungeons.
	for(var/mob/living/mapped_mob as anything in GLOB.mob_living_list)
		var/datum/dungeon/dungeon = get_dungeon_at(mapped_mob)
		dungeon?.claim_mapped_mob(mapped_mob)
	record_fixtures()
	for(var/datum/dungeon/dungeon as anything in shuffle(dungeons))
		dungeon.setup()
	roll_rumors()
	return ..()

/datum/controller/subsystem/dungeons/proc/count_holders(datum/dungeon/skip)
	. = list()
	for(var/datum/dungeon/dungeon as anything in dungeons)
		if(dungeon == skip)
			continue
		for(var/datum/dungeon_faction/holder in list(dungeon.occupier, dungeon.occupier2))
			.[holder.family || holder.type]++

/datum/controller/subsystem/dungeons/proc/roll_rumors()
	var/list/candidates = list()
	for(var/datum/dungeon/dungeon as anything in dungeons)
		if(dungeon.occupier && dungeon.drops_artifacts && (dungeon.portal || !dungeon.layout))
			candidates += dungeon
	var/list/reserved_tags = DUNGEON_RUMOR_RESERVED_TAGS
	var/rumors_left = DUNGEON_RUMOR_COUNT
	while(rumors_left > 0 && length(candidates))
		var/datum/dungeon/dungeon = pick_n_take(candidates)
		var/required_tag = popleft(reserved_tags)
		if((required_tag && dungeon.roll_rumored_artifact(required_tag)) || dungeon.roll_rumored_artifact())
			rumors_left--

/datum/controller/subsystem/dungeons/proc/record_fixtures()
	for(var/obj/structure/mapped in world)
		if(!istype(mapped, /obj/structure/mineral_door) && !istype(mapped, /obj/structure/bars/passage) && !istype(mapped, /obj/structure/gate) && !istype(mapped, /obj/structure/lever))
			continue
		var/datum/dungeon/dungeon = get_dungeon_at(mapped)
		if(!dungeon?.boss_spawn || dungeon.layout || !dungeon.is_fixture(mapped))
			continue
		dungeon.fixtures += new /datum/dungeon_layout_object/fixture(mapped)

/datum/controller/subsystem/dungeons/proc/load_layouts()
	find_layout_levels()
	var/list/unused = list()
	for(var/datum/dungeon/dungeon as anything in dungeons)
		if(length(dungeon.layouts))
			unused += dungeon
	var/list/random_portals = list()
	for(var/obj/structure/fluff/traveltile/dungeon/unknown_portal/portal as anything in shuffle(unknown_portals))
		if(!portal.dungeon_type)
			random_portals += portal
			continue
		var/datum/dungeon/dungeon = locate(portal.dungeon_type) in unused
		if(!dungeon)
			stack_trace("[portal.type] at [AREACOORD(portal)] has no free [portal.dungeon_type]")
			continue
		unused -= dungeon
		if(!open_layout(portal, dungeon))
			random_portals += portal
	while(length(random_portals))
		var/obj/structure/fluff/traveltile/dungeon/unknown_portal/portal
		var/list/choices
		for(var/obj/structure/fluff/traveltile/dungeon/unknown_portal/candidate as anything in random_portals)
			var/list/candidate_choices = get_portal_choices(candidate, unused)
			if(!portal || length(candidate_choices) < length(choices))
				portal = candidate
				choices = candidate_choices
		random_portals -= portal
		while(length(choices))
			var/datum/dungeon/picked = pick_n_take(choices)
			unused -= picked
			if(open_layout(portal, picked))
				break
		if(!portal.dungeon)
			log_mapping("No dungeon layout left for [portal.type] at [AREACOORD(portal)]")

/datum/controller/subsystem/dungeons/proc/get_portal_choices(obj/structure/fluff/traveltile/dungeon/unknown_portal/portal, list/unused)
	. = list()
	var/area/portal_area = get_area(portal.get_front_turf())
	for(var/datum/dungeon/dungeon as anything in unused)
		if(!length(dungeon.portal_regions) || (portal_area.threat_region in dungeon.portal_regions))
			. += dungeon

/datum/controller/subsystem/dungeons/proc/open_layout(obj/structure/fluff/traveltile/dungeon/unknown_portal/portal, datum/dungeon/dungeon)
	if(!load_layout(dungeon))
		return FALSE
	link_portal(portal, dungeon)
	return TRUE

/datum/controller/subsystem/dungeons/proc/load_layout(datum/dungeon/dungeon)
	var/datum/map_template/dungeon_layout/layout_type = pickweight(dungeon.layouts)
	var/datum/map_template/dungeon_layout/layout = SSmapping.map_templates[initial(layout_type.id)]
	if(!istype(layout, layout_type) || !layout.width)
		stack_trace("Dungeon layout [layout_type] for [dungeon.name] has no usable map")
		return null
	var/turf/corner = place_layout(layout)
	if(!corner)
		log_mapping("Dungeon layout [layout_type] for [dungeon.name] does not fit on the mapped levels")
		return null
	if(!layout.load(corner, place_on_top = FALSE))
		stack_trace("Dungeon layout [layout_type] for [dungeon.name] failed to load")
		return null
	dungeon.layout = layout
	dungeon.layout_corner = corner
	return corner

/datum/controller/subsystem/dungeons/proc/link_portal(obj/structure/fluff/traveltile/dungeon/unknown_portal/portal, datum/dungeon/dungeon)
	dungeon.portal = portal
	portal.dungeon = dungeon
	portal.desc = "A portal made from ruptured leylines, leading to one of the old ruins of Tarichea."
	var/area/portal_area = get_area(portal.get_front_turf())
	dungeon.threat_region = portal_area.threat_region
	portal.rough_location = get_rough_location(portal, dungeon.threat_region)
	for(var/turf/tile as anything in dungeon.get_layout_turfs())
		var/obj/structure/fluff/traveltile/dungeon/pocket_exit/exit = locate() in tile
		if(!exit)
			continue
		portal.aportalid = "[dungeon.type]_portal"
		portal.aportalgoesto = "[dungeon.type]_exit"
		exit.aportalid = portal.aportalgoesto
		exit.aportalgoesto = portal.aportalid
		exit.dungeon = dungeon
		dungeon.exit_portal = exit
		return
	stack_trace("Dungeon layout [dungeon.layout.type] for [dungeon.name] has no exit")

/datum/controller/subsystem/dungeons/proc/find_layout_levels()
	var/datum/dungeon_layout_level/current
	for(var/z in SSmapping.levels_by_trait(ZTRAIT_DUNGEON_LAYOUTS))
		if(current && z == current.bottom_z + current.floors && SSmapping.level_trait(z, ZTRAIT_DOWN))
			current.floors++
			continue
		current = new /datum/dungeon_layout_level(z, 1)
		layout_levels += current
	can_add_layout_levels = !length(layout_levels)

/datum/controller/subsystem/dungeons/proc/place_layout(datum/map_template/dungeon_layout/layout)
	for(var/datum/dungeon_layout_level/level as anything in layout_levels)
		var/turf/corner = level.place(layout)
		if(corner)
			return corner
	if(!can_add_layout_levels)
		return null
	var/datum/dungeon_layout_level/new_level = add_layout_level(layout)
	return new_level.place(layout)

/datum/controller/subsystem/dungeons/proc/add_layout_level(datum/map_template/dungeon_layout/layout)
	world.increase_max_x(layout.width + 2)
	world.increase_max_y(layout.height + 2)
	var/bottom_z
	for(var/story in 1 to layout.floors)
		var/list/traits = list(
			ZTRAIT_STATION = TRUE,
			ZTRAIT_IGNORE_WEATHER_TRAIT = TRUE,
			ZTRAIT_DUNGEON_LAYOUTS = TRUE,
		)
		if(story < layout.floors)
			traits[ZTRAIT_UP] = TRUE
		if(story > 1)
			traits[ZTRAIT_DOWN] = TRUE
		var/datum/space_level/space_level = SSmapping.add_new_zlevel("Dungeon Layouts [story]", traits)
		if(!bottom_z)
			bottom_z = space_level.z_value
	var/datum/dungeon_layout_level/level = new(bottom_z, layout.floors)
	layout_levels += level
	return level

/datum/controller/subsystem/dungeons/proc/claim_mapped_loot()
	if(initialized)
		return
	var/list/claimed_spawners = list()
	for(var/obj/effect/spawner/lootdrop/spawner as anything in GLOB.loot_spawners_pending)
		var/datum/dungeon/dungeon = get_dungeon_at(spawner)
		if(!dungeon)
			continue
		dungeon.mapped_loot += new /datum/dungeon_mapped_loot(spawner.type, get_turf(spawner), spawner.loot_value)
		dungeon.claim_loot_containers(get_turf(spawner))
		claimed_spawners += spawner
	GLOB.loot_spawners_pending -= claimed_spawners
	QDEL_LIST(claimed_spawners)
	var/list/claimed_chests = list()
	for(var/obj/structure/closet/crate/chest/loot_chest/chest as anything in GLOB.loot_chests_pending)
		var/datum/dungeon/dungeon = get_dungeon_at(chest)
		if(!dungeon)
			continue
		dungeon.mapped_loot += new /datum/dungeon_mapped_loot(chest.type, get_turf(chest), chest.loot_value, chest)
		claimed_chests += chest
	GLOB.loot_chests_pending -= claimed_chests

/datum/controller/subsystem/dungeons/proc/build_encampment_rows()
	var/list/rows = list()
	for(var/datum/dungeon/dungeon as anything in dungeons)
		if(!dungeon.boss_spawn || dungeon.layout)
			continue
		rows += list(list(
			"name" = dungeon.name,
			"region" = dungeon.threat_region || "",
			"location" = dungeon.get_rough_location() || "",
			"rumor" = dungeon.get_rumor_name() || "",
			"report" = dungeon.report_state || "",
			"holder" = dungeon.report_holder ? capitalize(dungeon.report_holder) : "",
			"threat" = dungeon.report_garrison || "",
			"reported" = dungeon.report_state ? dungeon.report_age_label() : "",
			"major" = dungeon.major,
			"bands" = dungeon.threat_region ? dungeon.threat_bands_cleared : 0,
		))
	return rows

/datum/controller/subsystem/dungeons/proc/build_rupture_rows()
	var/list/rows = list()
	for(var/datum/dungeon/dungeon as anything in dungeons)
		if(!dungeon.portal)
			continue
		rows += list(list(
			"name" = dungeon.name,
			"region" = dungeon.threat_region || "",
			"location" = dungeon.portal.rough_location || "",
			"rumor" = dungeon.get_rumor_name() || "",
			"bands" = dungeon.threat_region ? dungeon.threat_bands_cleared : 0,
		))
	return rows

/datum/controller/subsystem/dungeons/proc/get_region_bounds(threat_region, level)
	var/list/levels = region_bounds[threat_region]
	if(!levels)
		levels = list()
		for(var/area/region_area as anything in GLOB.areas)
			if(region_area.threat_region != threat_region)
				continue
			for(var/turf/tile in region_area)
				var/list/bounds = levels["[tile.z]"]
				if(!bounds)
					levels["[tile.z]"] = list(tile.x, tile.x, tile.y, tile.y)
					continue
				bounds[1] = min(bounds[1], tile.x)
				bounds[2] = max(bounds[2], tile.x)
				bounds[3] = min(bounds[3], tile.y)
				bounds[4] = max(bounds[4], tile.y)
		region_bounds[threat_region] = levels
	return levels["[level]"]

/datum/controller/subsystem/dungeons/proc/get_rough_location(atom/spot, threat_region)
	var/turf/where = get_turf(spot)
	if(!threat_region || !where)
		return null
	var/list/bounds = get_region_bounds(threat_region, where.z)
	var/low_x = bounds ? min(bounds[1], where.x) : where.x
	var/high_x = bounds ? max(bounds[2], where.x) : where.x
	var/low_y = bounds ? min(bounds[3], where.y) : where.y
	var/high_y = bounds ? max(bounds[4], where.y) : where.y
	var/third_x = (high_x - low_x) / 3
	var/third_y = (high_y - low_y) / 3
	var/direction = NONE
	if(where.x > high_x - third_x)
		direction |= EAST
	else if(where.x < low_x + third_x)
		direction |= WEST
	if(where.y > high_y - third_y)
		direction |= NORTH
	else if(where.y < low_y + third_y)
		direction |= SOUTH
	return direction ? capitalize(dir2text(direction)) : "Center"

/datum/controller/subsystem/dungeons/proc/get_dungeon_at(atom/target)
	var/area/target_area = get_area(target)
	if(!target_area)
		return null
	for(var/datum/dungeon/dungeon as anything in dungeons)
		if(is_type_in_list(target_area, dungeon.area_types))
			return dungeon
	return null

/datum/controller/subsystem/dungeons/proc/get_portaled_dungeon(atom/target)
	var/datum/dungeon/dungeon = get_dungeon_at(target)
	return dungeon?.portal ? dungeon : null
