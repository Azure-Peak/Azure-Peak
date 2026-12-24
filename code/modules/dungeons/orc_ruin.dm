/datum/dungeon/orc_ruin
	name = "Old Ruin"
	area_types = list(/area/rogue/under/cave/orcdungeon)
	occupying_factions = list(
		/datum/dungeon_faction/orc_ruin/orcs = 60,
		/datum/dungeon_faction/orc_ruin/goblins = 20,
		/datum/dungeon_faction/orc_ruin/deadites = 20,
	)

/datum/dungeon_faction/orc_ruin/orcs
	name = "orcs"
	faction_id = QUEST_FACTION_ORC

/datum/dungeon_faction/orc_ruin/goblins
	name = "feral goblins"
	faction_id = QUEST_FACTION_FOREST_GOBLIN

/datum/dungeon_faction/orc_ruin/deadites
	name = "stray deadites"
	faction_id = QUEST_FACTION_STRAY_DEADITE
