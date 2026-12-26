/datum/dungeon/orc_stronghold
	name = "Orc Stronghold"
	threat_region = THREAT_REGION_AZUREAN_COAST
	area_types = list(/area/rogue/under/cave/orc_stronghold)
	clear_value = DUNGEON_CLEAR_VALUE_ORC_STRONGHOLD
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/orc_stronghold/orcs = 60,
		/datum/dungeon_faction/orc_stronghold/gronn = 40,
	)

/datum/dungeon_faction/orc_stronghold/orcs
	name = "orcs"
	faction_id = QUEST_FACTION_ORC
	completion_pool = list(
		/obj/item/rogueweapon/stoneaxe/battle/dungeon_unique = 1,
		/obj/item/clothing/head/roguetown/helmet/bascinet/atgervi/gronn/dungeon_unique = 1,
		/obj/item/rogueweapon/mace/goden/steel/boulder = 1,
		/obj/item/quiver/sling/enlarged_pebbles = 1,
	)

/datum/dungeon_faction/orc_stronghold/gronn
	name = "Gronnic raiders"
	faction_id = QUEST_FACTION_GRONNMAN
	completion_pool = list(
		/obj/item/rogueweapon/greataxe/steel/doublehead/dungeon_unique = 1,
		/obj/item/ammo_casing/caseless/rogue/javelin/steel/returning = 1,
		/obj/item/rogueweapon/stoneaxe/hurlbat/returning = 1,
		/obj/item/rogueweapon/halberd/champion = 1,
	)

/obj/structure/winch/boss/orc_stronghold

/obj/structure/gate/boss/orc_stronghold
