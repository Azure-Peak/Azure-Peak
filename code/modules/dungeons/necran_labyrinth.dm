/datum/dungeon/necran_labyrinth
	name = "Necran Labyrinth"
	threat_region = THREAT_REGION_MOUNT_DECAP
	major = TRUE
	area_types = list(/area/rogue/under/cave/scarymaze)
	clear_value = DUNGEON_CLEAR_VALUE_NECRAN_LABYRINTH
	artifact_rolls = DUNGEON_ARTIFACT_ROLLS_NECRAN_LABYRINTH
	global_gear_chance = DUNGEON_GLOBAL_GEAR_CHANCE_NECRAN_LABYRINTH
	boss_guards = DUNGEON_FIGHT_GUARDS_NECRAN_LABYRINTH
	ghost_boss_guards = DUNGEON_FIGHT_GHOST_GUARDS_NECRAN_LABYRINTH
	extra_bosses = DUNGEON_FIGHT_EXTRA_BOSSES_NECRAN_LABYRINTH
	occupying_factions = list(
		/datum/dungeon_faction/necran_labyrinth/matthiosian_knights = 1,
	)

/datum/dungeon_faction/necran_labyrinth/matthiosian_knights
	name = "Matthiosian knights"
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/deranged_knight/matthios = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/dk_goon = 1,
	)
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
	completion_pool = list(
		/obj/item/clothing/suit/roguetown/armor/plate/full/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/brigandine/heavy/artifact = 1,
		/obj/item/clothing/gloves/roguetown/plate/artifact = 1,
		/obj/item/rogueweapon/greatsword/grenz/artifact = 1,
		/obj/item/rogueweapon/sword/long/kriegmesser/artifact/great = 1,
	)
