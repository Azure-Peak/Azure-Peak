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
		/datum/dungeon_faction/necran_labyrinth/matthiosian_knights = 40,
		/datum/dungeon_faction/zizites = 20,
		/datum/dungeon_faction/madmen = 15,
		/datum/dungeon_faction/drow = 15,
		/datum/dungeon_faction/rogue_azurcaephans = 10,
	)

/datum/dungeon_faction/necran_labyrinth/matthiosian_knights
	name = "Matthiosian knights"
	faction_id = QUEST_FACTION_MATTHIOSITE_CULT
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/deranged_knight/matthios = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/human/northern/wretch_free_blade/rogue = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/matthiosite/thug = 2,
		/mob/living/carbon/human/species/human/northern/matthiosite/cutpurse = 3,
		/mob/living/carbon/human/species/human/northern/matthiosite = 3,
		/mob/living/carbon/human/species/human/northern/matthiosite/crossbowman = 2,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/matthiosite = 2,
		/mob/living/carbon/human/species/human/northern/matthiosite/cutpurse = 1,
		/mob/living/carbon/human/species/human/northern/matthiosite/crossbowman = 1,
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
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/matthiosite/thug = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/matthiosite/elite = 2,
		/mob/living/carbon/human/species/human/northern/matthiosite/heretic = 1,
	)
	completion_pool = list(
		/obj/item/clothing/suit/roguetown/armor/plate/full/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/brigandine/heavy/artifact = 1,
		/obj/item/clothing/gloves/roguetown/plate/artifact = 1,
		/obj/item/rogueweapon/greatsword/grenz/artifact = 1,
		/obj/item/rogueweapon/sword/long/kriegmesser/artifact/great = 1,
	)
