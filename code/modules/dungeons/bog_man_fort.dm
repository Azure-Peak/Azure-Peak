/datum/dungeon/bog_man_fort
	name = "Bog Man Fort"
	threat_region = THREAT_REGION_TERRORBOG
	area_types = list(
		/area/rogue/indoors/shelter/bog/bogmanfort,
		/area/rogue/outdoors/mountains/bogmanfort,
	)
	guard_spot_budget = BOG_MAN_FORT_GUARD_SPOT_BUDGET
	threat_bands_cleared = BOG_MAN_FORT_THREAT_BANDS
	recommended_size = BOG_MAN_FORT_FELLOWSHIP_SIZE
	clear_value = BOG_MAN_FORT_CLEAR_VALUE
	boss_guards = BOG_MAN_FORT_BOSS_GUARDS
	ghost_boss_guards = BOG_MAN_FORT_GHOST_BOSS_GUARDS
	extra_bosses = BOG_MAN_FORT_EXTRA_BOSSES
	lever_rooms = BOG_MAN_FORT_LEVER_ROOMS
	lever_room_loot = BOG_MAN_FORT_LEVER_ROOM_LOOT
	lever_room_guards = BOG_MAN_FORT_LEVER_ROOM_GUARDS
	stash_rooms = BOG_MAN_FORT_STASH_ROOMS
	stash_room_loot = BOG_MAN_FORT_STASH_ROOM_LOOT
	stash_room_guards = BOG_MAN_FORT_STASH_ROOM_GUARDS
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/bog_man_fort/bogmen = 40,
		/datum/dungeon_faction/skeleton_fort/bog_deadites = 20,
		/datum/dungeon_faction/highwaymen = 10,
		/datum/dungeon_faction/rogue_routiers = 10,
		/datum/dungeon_faction/rogue_azurcaephans = 10,
		/datum/dungeon_faction/poachers = 10,
	)

/datum/dungeon_faction/bog_man_fort/bogmen
	name = "bogmen"
	faction_id = QUEST_FACTION_BOGMAN
	valuables = list(
		/obj/effect/spawner/lootdrop/deserter_weapon_spawner = 5,
		/obj/effect/spawner/lootdrop/heavy_armor_spawner = 3,
		/obj/effect/spawner/lootdrop/medium_armor_spawner = 3,
		/obj/effect/spawner/lootdrop/helmet_spawner = 2,
		/obj/effect/spawner/lootdrop/valuable_jewelry_spawner = 1,
		/obj/effect/spawner/lootdrop/random_gem = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/militia/deserter = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/human/northern/bog_deserters/better_gear/ambush = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/bog_deserters/marshal/ambush = 3,
		/mob/living/carbon/human/species/human/northern/bog_deserters/phalangite = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/rogueweapon/sword/long/kriegmesser/artifact/great = 1,
		/obj/item/rogueweapon/stoneaxe/hurlbat/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact = 1,
		/obj/item/clothing/shoes/roguetown/boots/armor/artifact/bog_guard = 1,
	)
	utility_pool = list(
		/obj/item/fishing/bait/artifact = 1,
		/obj/item/fishingrod/artifact = 1,
		/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/first_warden = 1,
		/obj/item/bedroll/artifact = 1,
	)
