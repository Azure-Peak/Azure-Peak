/datum/dungeon/orc_ruin
	name = "Old Ruin"
	threat_region = THREAT_REGION_AZUREAN_COAST
	area_types = list(/area/rogue/under/cave/orcdungeon)
	occupying_factions = list(
		/datum/dungeon_faction/orc_ruin/orcs = 60,
		/datum/dungeon_faction/orc_ruin/goblins = 20,
		/datum/dungeon_faction/orc_ruin/deadites = 20,
	)

/datum/dungeon_faction/orc_ruin/orcs
	name = "orcs"
	faction_id = QUEST_FACTION_ORC
	completion_pool = list(
		/obj/item/rogueweapon/stoneaxe/battle/gutspiller = 1,
		/obj/item/clothing/head/roguetown/helmet/bascinet/atgervi/gronn/carrion = 1,
	)

/datum/dungeon_faction/orc_ruin/goblins
	name = "feral goblins"
	faction_id = QUEST_FACTION_FOREST_GOBLIN
	completion_pool = list(
		/obj/item/nightsoil_pot = 1,
	)

/datum/dungeon_faction/orc_ruin/deadites
	name = "stray deadites"
	faction_id = QUEST_FACTION_STRAY_DEADITE
	completion_pool = list(
		/obj/item/clothing/suit/roguetown/armor/plate/full/bronze/fortress = 1,
	)
