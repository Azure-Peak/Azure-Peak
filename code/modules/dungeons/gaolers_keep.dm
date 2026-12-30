/datum/dungeon/gaolers_keep
	name = "Gaoler's Keep"
	area_types = list(/area/rogue/under/cave/gaolers_keep)
	threat_bands_cleared = GAOLERS_KEEP_THREAT_BANDS
	recommended_size = GAOLERS_KEEP_FELLOWSHIP_SIZE
	clear_value = GAOLERS_KEEP_CLEAR_VALUE_MIN
	clear_value_max = GAOLERS_KEEP_CLEAR_VALUE_MAX
	boss_guards = GAOLERS_KEEP_BOSS_GUARDS
	lever_rooms = GAOLERS_KEEP_LEVER_ROOMS
	lever_room_loot = GAOLERS_KEEP_LEVER_ROOM_LOOT
	lever_room_guards = GAOLERS_KEEP_LEVER_ROOM_GUARDS
	stash_rooms = GAOLERS_KEEP_STASH_ROOMS
	stash_room_loot = GAOLERS_KEEP_STASH_ROOM_LOOT
	stash_room_guards = GAOLERS_KEEP_STASH_ROOM_GUARDS
	reoccupy_delay = DUNGEON_POCKET_REOCCUPY_DELAY
	portal_regions = DUNGEON_PORTAL_REGIONS_LARGE
	layouts = list(
		/datum/map_template/dungeon_layout/gaolers_keep = 1,
	)
	occupying_factions = list(
		/datum/dungeon_faction/fallen_ravoxites = 60,
		/datum/dungeon_faction/besieged_castle/undead/knight_led = 20,
		/datum/dungeon_faction/zizites = 10,
		/datum/dungeon_faction/orc_stronghold/orcs = 5,
		/datum/dungeon_faction/madmen = 5,
	)

/datum/dungeon_faction/besieged_castle/undead/knight_led
	boss_types = list(
		/mob/living/carbon/human/species/dwarfskeleton/ambush/knight = 1,
	)

/datum/map_template/dungeon_layout/gaolers_keep
	name = "Gaoler's Keep"
	id = "dungeon_gaolers_keep"
	mappath = "_maps/map_files/templates/dungeons/gaolers_keep.dmm"
