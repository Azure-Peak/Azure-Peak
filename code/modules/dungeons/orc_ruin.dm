/datum/dungeon/orc_ruin
	name = "Old Ruin"
	threat_region = THREAT_REGION_AZUREAN_COAST
	area_types = list(/area/rogue/under/cave/orcdungeon)
	clear_value = DUNGEON_CLEAR_VALUE_ORC_RUIN
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/orc_ruin/orcs = 60,
		/datum/dungeon_faction/orc_ruin/gronn = 40,
	)

/datum/dungeon_faction/orc_ruin/orcs
	name = "orcs"
	faction_id = QUEST_FACTION_ORC
	completion_pool = list(
		/obj/item/rogueweapon/stoneaxe/battle/dungeon_unique = 1,
		/obj/item/clothing/head/roguetown/helmet/bascinet/atgervi/gronn/dungeon_unique = 1,
	)

/datum/dungeon_faction/orc_ruin/gronn
	name = "Gronnic raiders"
	faction_id = QUEST_FACTION_GRONNMAN
	completion_pool = list(
		/obj/item/rogueweapon/greataxe/steel/doublehead/dungeon_unique = 1,
	)

/obj/structure/winch/boss/orc_ruin

/obj/structure/gate/boss/orc_ruin
