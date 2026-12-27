/datum/dungeon/orc_arena
	name = "Arena of the Sinistar"
	area_types = list(/area/rogue/under/cave/orc_arena)
	clear_value = ORC_ARENA_CLEAR_VALUE_MIN
	clear_value_max = ORC_ARENA_CLEAR_VALUE_MAX
	threat_bands_cleared = ORC_ARENA_THREAT_BANDS
	boss_guards = ORC_ARENA_BOSS_GUARDS
	stash_rooms = ORC_ARENA_STASH_ROOMS
	stash_room_loot = ORC_ARENA_STASH_ROOM_LOOT
	stash_room_guards = ORC_ARENA_STASH_ROOM_GUARDS
	boss_waits = TRUE
	reoccupy_delay = DUNGEON_POCKET_REOCCUPY_DELAY
	layouts = list(
		/datum/map_template/dungeon_layout/orc_arena = 1,
	)
	occupying_factions = list(
		/datum/dungeon_faction/orc_stronghold/orcs = 60,
		/datum/dungeon_faction/orc_stronghold/gronn = 15,
		/datum/dungeon_faction/graggarites = 15,
		/datum/dungeon_faction/goblin_fort/hell_goblins = 10,
	)

/datum/map_template/dungeon_layout/orc_arena
	name = "Arena of the Sinistar"
	id = "dungeon_orc_arena"
	mappath = "_maps/map_files/templates/dungeons/orc_arena.dmm"
