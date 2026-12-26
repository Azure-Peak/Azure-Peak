/datum/dungeon/skeleton_fort
	name = "Skeleton Fort"
	threat_region = THREAT_REGION_TERRORBOG
	area_types = list(
		/area/rogue/indoors/shelter/bog/skeletonfort,
		/area/rogue/outdoors/mountains/skeletonfort,
	)
	clear_value = DUNGEON_CLEAR_VALUE_SKELETON_FORT
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/skeleton_fort/bog_deadites = 1,
	)

/datum/dungeon_faction/skeleton_fort/bog_deadites
	name = "bog deadites"
	faction_id = QUEST_FACTION_BOG_DEADITE
	completion_pool = list(
		/obj/item/rogueweapon/halberd/champion = 1,
		/obj/item/rogueweapon/greatsword/grenz/champion = 1,
		/obj/item/ammo_casing/caseless/rogue/javelin/steel/returning = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/fifteen_stones = 1,
	)
