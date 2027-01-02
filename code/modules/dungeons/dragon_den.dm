/datum/dungeon/dragon_den
	name = "Den of Dragons"
	threat_region = THREAT_REGION_MOUNT_DECAP
	area_types = list(/area/rogue/under/cave/dragonden)
	threat_bands_cleared = DRAGON_DEN_THREAT_BANDS
	recommended_size = DRAGON_DEN_FELLOWSHIP_SIZE
	clear_value = DRAGON_DEN_CLEAR_VALUE
	boss_guards = DRAGON_DEN_BOSS_GUARDS
	ghost_boss_guards = DRAGON_DEN_GHOST_BOSS_GUARDS
	lever_rooms = DRAGON_DEN_LEVER_ROOMS
	lever_room_loot = DRAGON_DEN_LEVER_ROOM_LOOT
	lever_room_guards = DRAGON_DEN_LEVER_ROOM_GUARDS
	stash_rooms = DRAGON_DEN_STASH_ROOMS
	stash_room_loot = DRAGON_DEN_STASH_ROOM_LOOT
	stash_room_guards = DRAGON_DEN_STASH_ROOM_GUARDS
	occupying_factions = list(
		/datum/dungeon_faction/dragon_den/broodmother = 1,
	)

/datum/dungeon_faction/dragon_den/broodmother
	room_twist_weights = list(/datum/dungeon_room_twist/doppelgangers = 0)
	name = "the Broodmother"
	extra_boss_allowed = FALSE
	guard_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/dragon = 1,
	)
	boss_guard_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/dragon = 1,
	)
	boss_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/dragon/broodmother = 1,
	)
	valuables = list(
		/obj/effect/spawner/lootdrop/blacksteel_equipment_spawner = 1,
		/obj/effect/spawner/lootdrop/blacksteel_ingot = 3,
		/obj/effect/spawner/lootdrop/valuable_jewelry_spawner = 3,
		/obj/effect/spawner/lootdrop/component_spawner/tier_4 = 2,
		/obj/effect/spawner/lootdrop/dragon_hoard_spawner = 2,
		/obj/effect/spawner/lootdrop/potion_stats = 3,
		/obj/effect/spawner/lootdrop/random_gem = 2,
		/obj/effect/spawner/lootdrop/valuable_clutter_spawner = 1,
	)
	completion_pool = list(
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/plate/full/artifact = 1,
		/obj/item/rogueweapon/greatsword/grenz/artifact = 1,
		/obj/item/rogueweapon/mace/maul/grand/artifact = 1,
	)
