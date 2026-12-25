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
		/obj/effect/spawner/lootdrop/steel_weapon_spawner = 3,
		/obj/effect/spawner/lootdrop/medium_armor_spawner = 2,
		/obj/effect/spawner/lootdrop/roguetown/dungeon/money = 2,
		/obj/effect/spawner/lootdrop/valuable_jewelry_spawner = 1,
	)

/datum/dungeon_faction/orc_ruin/goblins
	name = "feral goblins"
	faction_id = QUEST_FACTION_FOREST_GOBLIN
	completion_pool = list(
		/obj/effect/spawner/lootdrop/random_gem = 3,
		/obj/effect/spawner/lootdrop/roguetown/dungeon/money = 3,
		/obj/effect/spawner/lootdrop/valuable_jewelry_spawner = 2,
	)

/datum/dungeon_faction/orc_ruin/deadites
	name = "stray deadites"
	faction_id = QUEST_FACTION_STRAY_DEADITE
	completion_pool = list(
		/obj/effect/spawner/lootdrop/decrepit_equipment_spawner = 3,
		/obj/effect/spawner/lootdrop/roguetown/dungeon/money = 2,
		/obj/effect/spawner/lootdrop/ancient_equipment_spawner = 1,
		/obj/effect/spawner/lootdrop/valuable_jewelry_spawner = 1,
	)
