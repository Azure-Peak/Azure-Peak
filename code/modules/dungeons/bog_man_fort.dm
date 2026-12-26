/datum/dungeon/bog_man_fort
	name = "Bog Man Fort"
	threat_region = THREAT_REGION_TERRORBOG
	area_types = list(
		/area/rogue/indoors/shelter/bog/bogmanfort,
		/area/rogue/outdoors/mountains/bogmanfort,
	)
	clear_value = DUNGEON_CLEAR_VALUE_BOG_MAN_FORT
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/bog_man_fort/bogmen = 1,
	)

/datum/dungeon_faction/bog_man_fort/bogmen
	name = "bogmen"
	faction_id = QUEST_FACTION_BOGMAN
	completion_pool = list(
		/obj/item/rogueweapon/halberd/champion = 1,
		/obj/item/rogueweapon/sword/long/kriegmesser/gross = 1,
		/obj/item/rogueweapon/stoneaxe/hurlbat/returning = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/fifteen_stones = 1,
	)
