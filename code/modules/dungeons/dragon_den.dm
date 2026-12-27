/datum/dungeon/dragon_den
	name = "Den of Dragons"
	threat_region = THREAT_REGION_MOUNT_DECAP
	area_types = list(/area/rogue/under/cave/dragonden)
	clear_value = DUNGEON_CLEAR_VALUE_DRAGON_DEN
	boss_guards = DUNGEON_FIGHT_GUARDS_DRAGON_DEN
	ghost_boss_guards = DUNGEON_FIGHT_GHOST_GUARDS_DRAGON_DEN
	occupying_factions = list(
		/datum/dungeon_faction/dragon_den/broodmother = 1,
	)

/datum/dungeon_faction/dragon_den/broodmother
	name = "the Broodmother"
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
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/drakkynhide = 1,
		/obj/item/clothing/suit/roguetown/armor/plate/full/siegebow_proofed = 1,
		/obj/item/rogueweapon/greatsword/grenz/champion = 1,
		/obj/item/rogueweapon/mace/maul/grand/siege_hammer = 1,
	)
