SUBSYSTEM_DEF(dungeons)
	name = "Dungeons"
	flags = SS_NO_FIRE
	init_order = INIT_ORDER_MINOR_MAPPING
	var/list/dungeons = list()
	var/list/fog_walls = list()

/datum/controller/subsystem/dungeons/Initialize(mapload)
	for(var/dungeon_type in subtypesof(/datum/dungeon))
		dungeons += new dungeon_type()
	for(var/obj/effect/landmark/dungeon_boss/boss_spawn in GLOB.landmarks_list)
		var/datum/dungeon/dungeon = get_dungeon_at(boss_spawn)
		if(!dungeon)
			stack_trace("Dungeon boss landmark outside any dungeon area at [AREACOORD(boss_spawn)]")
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
		dungeon.guard_spawns += guard_spawn
	for(var/obj/effect/landmark/dungeon_patrol/patrol_spawn in GLOB.landmarks_list)
		var/datum/dungeon/dungeon = get_dungeon_at(patrol_spawn)
		if(!dungeon)
			stack_trace("Dungeon patrol landmark outside any dungeon area at [AREACOORD(patrol_spawn)]")
			continue
		dungeon.patrol_spawns += patrol_spawn
	for(var/obj/effect/landmark/dungeon_waypoint/waypoint in GLOB.landmarks_list)
		var/datum/dungeon/dungeon = get_dungeon_at(waypoint)
		if(!dungeon)
			stack_trace("Dungeon waypoint outside any dungeon area at [AREACOORD(waypoint)]")
			continue
		dungeon.patrol_points += waypoint
	for(var/obj/effect/oneway/dungeon_fog/fog as anything in fog_walls)
		var/datum/dungeon/dungeon = get_dungeon_at(fog)
		if(!dungeon)
			stack_trace("Dungeon fog wall outside any dungeon area at [AREACOORD(fog)]")
			continue
		dungeon.fog_walls += fog
		fog.dungeon = dungeon
	// Due to initilization order, this is actually the cheapest way we can do it to claim mobs that are already in dungeons.
	for(var/mob/living/mapped_mob as anything in GLOB.mob_living_list)
		var/datum/dungeon/dungeon = get_dungeon_at(mapped_mob)
		dungeon?.claim_mob(mapped_mob)
	for(var/datum/dungeon/dungeon as anything in dungeons)
		dungeon.setup()
	return ..()

/datum/controller/subsystem/dungeons/proc/get_dungeon_at(atom/target)
	var/area/target_area = get_area(target)
	if(!target_area)
		return null
	for(var/datum/dungeon/dungeon as anything in dungeons)
		if(is_type_in_list(target_area, dungeon.area_types))
			return dungeon
	return null
