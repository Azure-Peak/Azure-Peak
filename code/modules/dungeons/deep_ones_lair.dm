/datum/dungeon/deep_ones_lair
	name = "Deep Ones Lair"
	threat_region = THREAT_REGION_AZUREAN_COAST
	major = TRUE
	area_types = list(/area/rogue/under/cave/fishmandungeon)
	threat_bands_cleared = DEEP_ONES_LAIR_THREAT_BANDS
	recommended_size = DEEP_ONES_LAIR_FELLOWSHIP_SIZE
	clear_value = DEEP_ONES_LAIR_CLEAR_VALUE_MIN
	clear_value_max = DEEP_ONES_LAIR_CLEAR_VALUE_MAX
	boss_guards = DEEP_ONES_LAIR_BOSS_GUARDS
	lever_rooms = DEEP_ONES_LAIR_LEVER_ROOMS
	lever_room_loot = DEEP_ONES_LAIR_LEVER_ROOM_LOOT
	lever_room_guards = DEEP_ONES_LAIR_LEVER_ROOM_GUARDS
	stash_rooms = DEEP_ONES_LAIR_STASH_ROOMS
	stash_room_loot = DEEP_ONES_LAIR_STASH_ROOM_LOOT
	stash_room_guards = DEEP_ONES_LAIR_STASH_ROOM_GUARDS
	fixed_boss_types = list(
		/mob/living/simple_animal/hostile/boss/deep_duke = 1,
	)
	occupying_factions = list(
		/datum/dungeon_faction/deep_ones = 1,
	)
