/datum/dungeon/bog_man_fort
	name = "Bog Man Fort"
	threat_region = THREAT_REGION_TERRORBOG
	area_types = list(
		/area/rogue/indoors/shelter/bog/bogmanfort,
		/area/rogue/outdoors/mountains/bogmanfort,
	)
	clear_value = DUNGEON_CLEAR_VALUE_BOG_MAN_FORT
	boss_guards = DUNGEON_FIGHT_GUARDS_BOG_MAN_FORT
	ghost_boss_guards = DUNGEON_FIGHT_GHOST_GUARDS_BOG_MAN_FORT
	extra_bosses = DUNGEON_FIGHT_EXTRA_BOSSES_BOG_MAN_FORT
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/bog_man_fort/bogmen = 1,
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
	completion_pool = list(
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/rogueweapon/sword/long/kriegmesser/artifact/great = 1,
		/obj/item/rogueweapon/stoneaxe/hurlbat/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact = 1,
	)
