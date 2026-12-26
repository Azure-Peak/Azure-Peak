/datum/dungeon/old_temple
	name = "Old Temple of the Ten"
	threat_region = THREAT_REGION_AZUREAN_COAST
	area_types = list(/area/rogue/under/cave/mazedungeon)
	clear_value = DUNGEON_CLEAR_VALUE_OLD_TEMPLE
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/old_temple/orcs = 1,
	)

/datum/dungeon_faction/old_temple/orcs
	name = "orcs"
	faction_id = QUEST_FACTION_ORC
	boss_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/dragon/broodmother = 1,
	)
