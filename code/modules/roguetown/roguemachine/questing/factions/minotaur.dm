/datum/quest_faction/minotaur
	id = QUEST_FACTION_MINOTAUR
	name_singular = "minotaur"
	name_plural = "minotaurs"
	group_word = "herd"
	faction_tag = FACTION_CAVES
	category = FACTION_CAT_BEAST
	quarry_noun = "beast"
	mob_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/minotaur = 70,
		/mob/living/simple_animal/hostile/retaliate/rogue/direbear = 15,
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/axe = 10,
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/cave = 5,
	)
	notorious_beast_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/axe = 100,
	)
	lieutenant_mob_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/cave = 100,
	)
	crime_weights = list(
		/datum/quest_crime/beast_traveller = 10,
		/datum/quest_crime/beast_cattle = 6,
		/datum/quest_crime/beast_dogs = 4,
		/datum/quest_crime/beast_corpse = 3,
		/datum/quest_crime/beast_child = 2,
	)
	boss_name_file = "strings/rt/names/other/halforcm.txt"
