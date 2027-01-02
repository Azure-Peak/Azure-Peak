/datum/dungeon/necran_labyrinth
	name = "Necran Labyrinth"
	threat_region = THREAT_REGION_MOUNT_DECAP
	major = TRUE
	area_types = list(/area/rogue/under/cave/scarymaze)
	threat_bands_cleared = NECRAN_LABYRINTH_THREAT_BANDS
	recommended_size = NECRAN_LABYRINTH_FELLOWSHIP_SIZE
	clear_value = NECRAN_LABYRINTH_CLEAR_VALUE
	artifact_rolls = NECRAN_LABYRINTH_ARTIFACT_ROLLS
	global_gear_chance = NECRAN_LABYRINTH_GLOBAL_GEAR_CHANCE
	boss_guards = NECRAN_LABYRINTH_BOSS_GUARDS
	horde_boss_fight = TRUE
	ghost_boss_guards = NECRAN_LABYRINTH_GHOST_BOSS_GUARDS
	extra_bosses = NECRAN_LABYRINTH_EXTRA_BOSSES
	lever_rooms = NECRAN_LABYRINTH_LEVER_ROOMS
	lever_room_loot = NECRAN_LABYRINTH_LEVER_ROOM_LOOT
	lever_room_guards = NECRAN_LABYRINTH_LEVER_ROOM_GUARDS
	stash_rooms = NECRAN_LABYRINTH_STASH_ROOMS
	stash_room_loot = NECRAN_LABYRINTH_STASH_ROOM_LOOT
	stash_room_guards = NECRAN_LABYRINTH_STASH_ROOM_GUARDS
	occupying_factions = list(
		/datum/dungeon_faction/matthiosites/necran_labyrinth = 40,
		/datum/dungeon_faction/zizites = 20,
		/datum/dungeon_faction/peasant_rebels = 15,
		/datum/dungeon_faction/baothans = 15,
		/datum/dungeon_faction/rogue_azurcaephans = 10,
	)

/datum/dungeon_faction/matthiosites/necran_labyrinth
	name = "Matthiosian knights"
	valuables = list(
		/obj/effect/spawner/lootdrop/crypt_relic_spawner = 4,
		/obj/effect/spawner/lootdrop/crypt_treasure_spawner = 2,
		/obj/effect/spawner/lootdrop/valuable_jewelry_spawner = 4,
		/obj/effect/spawner/lootdrop/valuable_clutter_spawner = 4,
		/obj/effect/spawner/lootdrop/random_gem = 3,
		/obj/effect/spawner/lootdrop/elven_equipment_spawner = 3,
		/obj/effect/spawner/lootdrop/roguetown/dungeon/money = 3,
		/obj/effect/spawner/lootdrop/valuable_tableware_spawner = 2,
		/obj/effect/spawner/lootdrop/valuable_candle_spawner = 2,
		/obj/effect/spawner/lootdrop/heavy_armor_spawner = 2,
		/obj/effect/spawner/lootdrop/silver_weapon_spawner = 2,
		/obj/effect/spawner/lootdrop/component_spawner/tier_3 = 2,
		/obj/effect/spawner/lootdrop/helmet_spawner = 1,
	)
