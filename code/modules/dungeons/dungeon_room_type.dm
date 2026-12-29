GLOBAL_LIST_INIT(dungeon_room_types, build_dungeon_room_types())

/proc/build_dungeon_room_types()
	. = list()
	for(var/room_type in subtypesof(/datum/dungeon_room_type))
		.[room_type] = new room_type

/datum/dungeon_room_type
	var/name
	var/repeats = FALSE
	var/lever_room_allowed = FALSE
	var/needs_elites = FALSE
	var/needs_chest_tile = FALSE
	var/guard_tier = DUNGEON_SPOT_GUARD
	var/max_guards = DUNGEON_ROOM_MAX_GUARDS
	var/guards_ambush = FALSE
	var/list/loot_table
	var/loot_multiplier = 1
	var/loot_on_surfaces = FALSE
	var/loot_in_lockbox = FALSE
	var/list/lockbox_types
	var/list/trap_types
	var/mimic_type

/datum/dungeon_room_type/plain
	name = "plain"
	repeats = TRUE
	lever_room_allowed = TRUE

/datum/dungeon_room_type/armoury
	name = "armoury"
	loot_on_surfaces = TRUE
	loot_table = list(
		/obj/effect/spawner/lootdrop/steel_weapon_spawner = 4,
		/obj/effect/spawner/lootdrop/iron_copper_weapon_spawner = 3,
		/obj/effect/spawner/lootdrop/medium_armor_spawner = 2,
		/obj/effect/spawner/lootdrop/light_armor_spawner = 2,
		/obj/effect/spawner/lootdrop/helmet_spawner = 2,
		/obj/effect/spawner/lootdrop/armored_gloves_spawner = 1,
		/obj/effect/spawner/lootdrop/armored_boots_spawner = 1,
		/obj/effect/spawner/lootdrop/armored_wrists_spawner = 1,
		/obj/effect/spawner/lootdrop/heavy_armor_spawner = 1,
	)

/datum/dungeon_room_type/vault
	name = "vault"
	needs_chest_tile = TRUE
	loot_in_lockbox = TRUE
	lockbox_types = list(/obj/structure/closet/crate/chest/dungeon_lockbox/chest/gold = 1)

/datum/dungeon_room_type/champion
	name = "champion"
	lever_room_allowed = TRUE
	needs_elites = TRUE
	guard_tier = DUNGEON_SPOT_ELITE
	max_guards = 1

/datum/dungeon_room_type/trapped
	name = "trapped"
	trap_types = list(
		/obj/structure/trap/wall_projectile = 3,
		/obj/structure/trap/saw_blades = 2,
		/obj/structure/trap/shock = 2,
		/obj/structure/trap/rock_fall = 2,
		/obj/structure/trap/water = 1,
	)

/datum/dungeon_room_type/ambush
	name = "ambush"
	lever_room_allowed = TRUE
	guards_ambush = TRUE
	loot_multiplier = DUNGEON_AMBUSH_LOOT_MULTIPLIER

/datum/dungeon_room_type/mimic
	name = "mimic"
	needs_chest_tile = TRUE
	mimic_type = /mob/living/simple_animal/hostile/retaliate/rogue/mimic
