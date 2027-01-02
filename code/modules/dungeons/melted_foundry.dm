/datum/dungeon/melted_foundry
	name = "Melted Foundry"
	threat_region = THREAT_REGION_UNDERDARK
	area_types = list(/area/rogue/under/underdark/north/foundry)
	guard_spot_budget = MELTED_FOUNDRY_GUARD_SPOT_BUDGET
	threat_bands_cleared = MELTED_FOUNDRY_THREAT_BANDS
	recommended_size = MELTED_FOUNDRY_FELLOWSHIP_SIZE
	clear_value = MELTED_FOUNDRY_CLEAR_VALUE
	boss_guards = MELTED_FOUNDRY_BOSS_GUARDS
	ghost_boss_guards = MELTED_FOUNDRY_GHOST_BOSS_GUARDS
	lever_rooms = MELTED_FOUNDRY_LEVER_ROOMS
	lever_room_loot = MELTED_FOUNDRY_LEVER_ROOM_LOOT
	lever_room_guards = MELTED_FOUNDRY_LEVER_ROOM_GUARDS
	stash_rooms = MELTED_FOUNDRY_STASH_ROOMS
	stash_room_loot = MELTED_FOUNDRY_STASH_ROOM_LOOT
	stash_room_guards = MELTED_FOUNDRY_STASH_ROOM_GUARDS
	occupying_factions = list(
		/datum/dungeon_faction/melted_foundry/deadites/smith = 60,
		/datum/dungeon_faction/drow = 25,
		/datum/dungeon_faction/rogue_dwarves = 15,
	)

/datum/dungeon_faction/melted_foundry/deadites
	name = "deadites"
	family = "foundry_deadites"
	faction_id = QUEST_FACTION_STRAY_DEADITE
	valuables = list(
		/obj/effect/spawner/lootdrop/steel_weapon_spawner = 3,
		/obj/effect/spawner/lootdrop/heavy_armor_spawner = 2,
		/obj/effect/spawner/lootdrop/valuable_clutter_spawner = 3,
		/obj/effect/spawner/lootdrop/valuable_jewelry_spawner = 1,
		/obj/effect/spawner/lootdrop/random_gem = 2,
	)
	mook_types = list(
		/mob/living/carbon/human/species/skeleton/npc/easy = 3,
		/mob/living/carbon/human/species/skeleton/npc/supereasy = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/skeleton/npc/medium = 3,
		/mob/living/carbon/human/species/skeleton/npc/hard = 1,
		/mob/living/carbon/human/species/skeleton/npc/archer = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/dwarfskeleton/ambush = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/undead = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/mace/goden/steel/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/plate/full/artifact = 1,
		/obj/item/clothing/gloves/roguetown/plate/artifact = 1,
		/obj/item/rogueweapon/halberd/artifact = 1,
	)

/datum/dungeon_faction/melted_foundry/deadites/smith
	boss_types = list(
		/mob/living/carbon/human/species/dwarfskeleton/smith = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/dwarfskeleton/ambush/knight = 1,
	)
