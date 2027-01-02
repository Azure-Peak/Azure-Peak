/datum/dungeon/underground_goblin_camp
	name = "Underground Goblin Encampment"
	area_types = list(/area/rogue/under/cave/underground_goblin_camp)
	clear_value = UNDERGROUND_GOBLIN_CAMP_CLEAR_VALUE_MIN
	clear_value_max = UNDERGROUND_GOBLIN_CAMP_CLEAR_VALUE_MAX
	boss_guards = UNDERGROUND_GOBLIN_CAMP_BOSS_GUARDS
	threat_bands_cleared = UNDERGROUND_GOBLIN_CAMP_THREAT_BANDS
	recommended_size = UNDERGROUND_GOBLIN_CAMP_FELLOWSHIP_SIZE
	lever_rooms = UNDERGROUND_GOBLIN_CAMP_LEVER_ROOMS
	lever_room_loot = UNDERGROUND_GOBLIN_CAMP_LEVER_ROOM_LOOT
	lever_room_guards = UNDERGROUND_GOBLIN_CAMP_LEVER_ROOM_GUARDS
	stash_rooms = UNDERGROUND_GOBLIN_CAMP_STASH_ROOMS
	stash_room_loot = UNDERGROUND_GOBLIN_CAMP_STASH_ROOM_LOOT
	stash_room_guards = UNDERGROUND_GOBLIN_CAMP_STASH_ROOM_GUARDS
	reoccupy_delay = DUNGEON_POCKET_REOCCUPY_DELAY
	portal_regions = DUNGEON_PORTAL_REGIONS_SMALL
	layouts = list(
		/datum/map_template/dungeon_layout/underground_goblin_camp = 1,
	)
	occupying_factions = list(
		/datum/dungeon_faction/graggarites/orc_led = 40,
		/datum/dungeon_faction/goblin_fort/hell_goblins/goblin_led = 20,
		/datum/dungeon_faction/orc_stronghold/orcs = 20,
		/datum/dungeon_faction/orc_stronghold/gronn = 20,
	)

/datum/map_template/dungeon_layout/underground_goblin_camp
	name = "Underground Goblin Encampment"
	id = "dungeon_underground_goblin_camp"
	mappath = "_maps/map_files/templates/dungeons/underground_goblin_camp.dmm"
