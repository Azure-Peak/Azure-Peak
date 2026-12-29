GLOBAL_LIST_INIT(dungeon_room_types, build_dungeon_room_types())

/proc/build_dungeon_room_types()
	. = list()
	for(var/room_type in subtypesof(/datum/dungeon_room_type))
		.[room_type] = new room_type

/datum/dungeon_room_type
	var/name
	var/repeats = FALSE
	var/lever_room_allowed = FALSE
	var/needs_elites = FALSE
	var/needs_chest_tile = FALSE
	var/guard_tier = DUNGEON_SPOT_GUARD
	var/max_guards = DUNGEON_ROOM_MAX_GUARDS
	var/list/loot_table
	var/list/lockbox_types

/datum/dungeon_room_type/plain
	name = "plain"
	repeats = TRUE
	lever_room_allowed = TRUE
