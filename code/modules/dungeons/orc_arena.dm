/datum/dungeon/orc_arena
	name = "Arena of the Dark Star"
	area_types = list(/area/rogue/under/cave/orc_arena)
	clear_value = ORC_ARENA_CLEAR_VALUE_MIN
	clear_value_max = ORC_ARENA_CLEAR_VALUE_MAX
	threat_bands_cleared = ORC_ARENA_THREAT_BANDS
	recommended_size = ORC_ARENA_FELLOWSHIP_SIZE
	boss_guards = ORC_ARENA_BOSS_GUARDS
	horde_boss_fight = TRUE
	stash_rooms = ORC_ARENA_STASH_ROOMS
	stash_room_loot = ORC_ARENA_STASH_ROOM_LOOT
	stash_room_guards = ORC_ARENA_STASH_ROOM_GUARDS
	boss_waits = TRUE
	reoccupy_delay = DUNGEON_POCKET_REOCCUPY_DELAY
	portal_regions = DUNGEON_PORTAL_REGIONS_SMALL
	layouts = list(
		/datum/map_template/dungeon_layout/orc_arena = 1,
	)
	occupying_factions = list(
		/datum/dungeon_faction/orc_stronghold/orcs = 40,
		/datum/dungeon_faction/orc_stronghold/gronn = 20,
		/datum/dungeon_faction/graggarites = 25,
		/datum/dungeon_faction/gnolls = 15,
	)

/datum/map_template/dungeon_layout/orc_arena
	name = "Arena of the Dark Star"
	id = "dungeon_orc_arena"
	mappath = "_maps/map_files/templates/dungeons/orc_arena.dmm"
