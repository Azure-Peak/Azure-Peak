/datum/dungeon/orc_arena
	name = "Arena of the Sinistar"
	area_types = list(/area/rogue/under/cave/orc_arena)
	clear_value = DUNGEON_CLEAR_VALUE_ORC_ARENA_MIN
	clear_value_max = DUNGEON_CLEAR_VALUE_ORC_ARENA_MAX
	threat_bands_cleared = DUNGEON_CLEAR_THREAT_BANDS_ORC_ARENA
	boss_guards = DUNGEON_FIGHT_GUARDS_ORC_ARENA
	boss_waits = TRUE
	reoccupy_delay = DUNGEON_POCKET_REOCCUPY_DELAY
	layouts = list(
		/datum/map_template/dungeon_layout/orc_arena = 1,
	)
	occupying_factions = list(
		/datum/dungeon_faction/orc_stronghold/orcs = 1,
	)

/datum/map_template/dungeon_layout/orc_arena
	name = "Arena of the Sinistar"
	id = "dungeon_orc_arena"
	mappath = "_maps/map_files/templates/dungeons/orc_arena.dmm"
