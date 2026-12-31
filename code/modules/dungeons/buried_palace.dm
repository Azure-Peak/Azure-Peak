/datum/dungeon/buried_palace
	name = "Buried Palace"
	area_types = list(/area/rogue/under/cave/buried_palace)
	threat_bands_cleared = BURIED_PALACE_THREAT_BANDS
	recommended_size = BURIED_PALACE_FELLOWSHIP_SIZE
	clear_value = BURIED_PALACE_CLEAR_VALUE_MIN
	clear_value_max = BURIED_PALACE_CLEAR_VALUE_MAX
	boss_guards = BURIED_PALACE_BOSS_GUARDS
	lever_rooms = BURIED_PALACE_LEVER_ROOMS
	lever_room_loot = BURIED_PALACE_LEVER_ROOM_LOOT
	lever_room_guards = BURIED_PALACE_LEVER_ROOM_GUARDS
	stash_rooms = BURIED_PALACE_STASH_ROOMS
	stash_room_loot = BURIED_PALACE_STASH_ROOM_LOOT
	stash_room_guards = BURIED_PALACE_STASH_ROOM_GUARDS
	reoccupy_delay = DUNGEON_POCKET_REOCCUPY_DELAY
	portal_regions = DUNGEON_PORTAL_REGIONS_LARGE
	layouts = list(
		/datum/map_template/dungeon_layout/buried_palace = 1,
	)
	occupying_factions = list(
		/datum/dungeon_faction/ranesheni_raiders = 40,
		/datum/dungeon_faction/besieged_castle/undead = 15,
		/datum/dungeon_faction/rogue_naledi = 15,
		/datum/dungeon_faction/rogue_grenzelhoftian = 5,
		/datum/dungeon_faction/rogue_mages = 10,
		/datum/dungeon_faction/freebooters = 5,
		/datum/dungeon_faction/matthiosites = 10,
	)

/datum/map_template/dungeon_layout/buried_palace
	name = "Buried Palace"
	id = "dungeon_buried_palace"
	mappath = "_maps/map_files/templates/dungeons/buried_palace.dmm"
