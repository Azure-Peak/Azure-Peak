/datum/dungeon/skeleton_fort
	name = "Skeleton Fort"
	threat_region = THREAT_REGION_TERRORBOG
	area_types = list(
		/area/rogue/indoors/shelter/bog/skeletonfort,
		/area/rogue/outdoors/mountains/skeletonfort,
	)
	guard_spot_budget = SKELETON_FORT_GUARD_SPOT_BUDGET
	mook_spot_budget = SKELETON_FORT_MOOK_SPOT_BUDGET
	guard_spot_share = SKELETON_FORT_GUARD_SPOT_SHARE
	threat_bands_cleared = SKELETON_FORT_THREAT_BANDS
	recommended_size = SKELETON_FORT_FELLOWSHIP_SIZE
	clear_value = SKELETON_FORT_CLEAR_VALUE
	stash_rooms = SKELETON_FORT_STASH_ROOMS
	stash_room_loot = SKELETON_FORT_STASH_ROOM_LOOT
	stash_room_guards = SKELETON_FORT_STASH_ROOM_GUARDS
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/skeleton_fort/bog_deadites = 40,
		/datum/dungeon_faction/bog_man_fort/bogmen = 30,
		/datum/dungeon_faction/zizites = 15,
		/datum/dungeon_faction/peasant_rebels = 15,
	)

/datum/dungeon_faction/skeleton_fort/bog_deadites
	name = "bog deadites"
	faction_id = QUEST_FACTION_BOG_DEADITE
	valuables = list(
		/obj/effect/spawner/lootdrop/steel_weapon_spawner = 4,
		/obj/effect/spawner/lootdrop/heavy_armor_spawner = 3,
		/obj/effect/spawner/lootdrop/medium_armor_spawner = 3,
		/obj/effect/spawner/lootdrop/silver_weapon_spawner = 1,
		/obj/effect/spawner/lootdrop/valuable_jewelry_spawner = 1,
		/obj/effect/spawner/lootdrop/random_gem = 2,
	)
	mook_types = list(
		/mob/living/carbon/human/species/skeleton/npc/bogguard = 3,
		/mob/living/carbon/human/species/skeleton/npc/bogguard/archer = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/skeleton/npc/bogguard/master = 2,
		/mob/living/carbon/human/species/skeleton/npc/bogguard = 1,
		/mob/living/carbon/human/species/skeleton/npc/bogguard/archer = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/skeleton/npc/bogguard/master = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/undead = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/rogueweapon/greatsword/grenz/artifact = 1,
		/obj/item/ammo_casing/caseless/rogue/javelin/steel/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact = 1,
		/obj/item/clothing/shoes/roguetown/boots/armor/artifact/bog_guard = 1,
	)
