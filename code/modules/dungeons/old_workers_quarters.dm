/datum/dungeon/old_workers_quarters
	name = "Old Workers Quarters"
	threat_region = THREAT_REGION_UNDERDARK
	area_types = list(/area/rogue/under/underdark/north/workers_quarters)
	guard_spot_budget = OLD_WORKERS_QUARTERS_GUARD_SPOT_BUDGET
	threat_bands_cleared = OLD_WORKERS_QUARTERS_THREAT_BANDS
	recommended_size = OLD_WORKERS_QUARTERS_FELLOWSHIP_SIZE
	clear_value = OLD_WORKERS_QUARTERS_CLEAR_VALUE
	boss_guards = OLD_WORKERS_QUARTERS_BOSS_GUARDS
	ghost_boss_guards = OLD_WORKERS_QUARTERS_GHOST_BOSS_GUARDS
	lever_rooms = OLD_WORKERS_QUARTERS_LEVER_ROOMS
	lever_room_loot = OLD_WORKERS_QUARTERS_LEVER_ROOM_LOOT
	lever_room_guards = OLD_WORKERS_QUARTERS_LEVER_ROOM_GUARDS
	stash_rooms = OLD_WORKERS_QUARTERS_STASH_ROOMS
	stash_room_loot = OLD_WORKERS_QUARTERS_STASH_ROOM_LOOT
	stash_room_guards = OLD_WORKERS_QUARTERS_STASH_ROOM_GUARDS
	occupying_factions = list(
		/datum/dungeon_faction/melted_foundry/deadites = 60,
		/datum/dungeon_faction/drow = 25,
		/datum/dungeon_faction/rogue_dwarves = 15,
	)
