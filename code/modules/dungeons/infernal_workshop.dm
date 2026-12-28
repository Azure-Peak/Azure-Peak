/datum/dungeon/infernal_workshop
	name = "Infernal Workshop"
	area_types = list(/area/rogue/under/cave/infernal_workshop)
	clear_value = INFERNAL_WORKSHOP_CLEAR_VALUE_MIN
	clear_value_max = INFERNAL_WORKSHOP_CLEAR_VALUE_MAX
	boss_guards = INFERNAL_WORKSHOP_BOSS_GUARDS
	lever_rooms = INFERNAL_WORKSHOP_LEVER_ROOMS
	lever_room_loot = INFERNAL_WORKSHOP_LEVER_ROOM_LOOT
	lever_room_guards = INFERNAL_WORKSHOP_LEVER_ROOM_GUARDS
	stash_rooms = INFERNAL_WORKSHOP_STASH_ROOMS
	stash_room_loot = INFERNAL_WORKSHOP_STASH_ROOM_LOOT
	stash_room_guards = INFERNAL_WORKSHOP_STASH_ROOM_GUARDS
	reoccupy_delay = DUNGEON_POCKET_REOCCUPY_DELAY
	portal_regions = DUNGEON_PORTAL_REGIONS_LARGE
	layouts = list(
		/datum/map_template/dungeon_layout/infernal_workshop = 1,
	)
	occupying_factions = list(
		/datum/dungeon_faction/dwarven_workshop/infernals = 40,
		/datum/dungeon_faction/goblin_fort/hell_goblins = 20,
		/datum/dungeon_faction/rogue_mages = 20,
		/datum/dungeon_faction/zizites = 20,
	)

/datum/map_template/dungeon_layout/infernal_workshop
	name = "Infernal Workshop"
	id = "dungeon_infernal_workshop"
	mappath = "_maps/map_files/templates/dungeons/infernal_workshop.dmm"
