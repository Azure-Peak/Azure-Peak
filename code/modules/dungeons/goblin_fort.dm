/datum/dungeon/goblin_fort
	name = "Goblin Fortress"
	threat_region = THREAT_REGION_MOUNT_DECAP
	area_types = list(/area/rogue/under/cave/goblinfort)
	clear_value = DUNGEON_CLEAR_VALUE_GOBLIN_FORT
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/goblin_fort/hell_goblins = 1,
	)

/datum/dungeon_faction/goblin_fort/hell_goblins
	name = "hell goblins"
	faction_id = QUEST_FACTION_HELL_GOBLIN
	completion_pool = list(
		/obj/item/rogueweapon/mace/goden/dungeon_unique = 1,
		/obj/item/goblin_horn = 1,
		/obj/item/nightsoil_pot = 1,
		/obj/item/rogueweapon/mace/goden/steel/boulder = 1,
		/obj/item/quiver/sling/enlarged_pebbles = 1,
		/obj/item/dmusicbox = 1,
	)
