/datum/dungeon/bandit_fortress
	name = "Bandit Fortress"
	area_types = list(/area/rogue/under/cave/bandit_fortress)
	guard_spot_budget = BANDIT_FORTRESS_GUARD_SPOT_BUDGET
	mook_spot_budget = BANDIT_FORTRESS_MOOK_SPOT_BUDGET
	elite_spot_budget = BANDIT_FORTRESS_ELITE_SPOT_BUDGET
	clear_value = BANDIT_FORTRESS_CLEAR_VALUE_MIN
	clear_value_max = BANDIT_FORTRESS_CLEAR_VALUE_MAX
	boss_guards = BANDIT_FORTRESS_BOSS_GUARDS
	lever_rooms = BANDIT_FORTRESS_LEVER_ROOMS
	lever_room_loot = BANDIT_FORTRESS_LEVER_ROOM_LOOT
	lever_room_guards = BANDIT_FORTRESS_LEVER_ROOM_GUARDS
	stash_rooms = BANDIT_FORTRESS_STASH_ROOMS
	stash_room_loot = BANDIT_FORTRESS_STASH_ROOM_LOOT
	stash_room_guards = BANDIT_FORTRESS_STASH_ROOM_GUARDS
	reoccupy_delay = DUNGEON_POCKET_REOCCUPY_DELAY
	portal_regions = DUNGEON_PORTAL_REGIONS_LARGE
	layouts = list(
		/datum/map_template/dungeon_layout/bandit_fortress = 1,
	)
	occupying_factions = list(
		/datum/dungeon_faction/bandit_camp/mount_reavers = 40,
		/datum/dungeon_faction/orc_stronghold/orcs = 15,
		/datum/dungeon_faction/orc_stronghold/gronn = 10,
		/datum/dungeon_faction/rogue_mages = 15,
		/datum/dungeon_faction/rogue_azurcaephans = 10,
		/datum/dungeon_faction/drow = 10,
	)

/datum/map_template/dungeon_layout/bandit_fortress
	name = "Bandit Fortress"
	id = "dungeon_bandit_fortress"
	mappath = "_maps/map_files/templates/dungeons/bandit_fortress.dmm"
