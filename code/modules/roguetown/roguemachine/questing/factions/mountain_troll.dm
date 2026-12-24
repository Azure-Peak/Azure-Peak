/datum/quest_faction/mountain_troll
	id = QUEST_FACTION_MOUNTAIN_TROLL
	name_singular = "mountain troll"
	name_plural = "mountain trolls"
	group_word = "warband"
	faction_tag = FACTION_TROLLS
	category = FACTION_CAT_BEAST
	quarry_noun = "beast"
	mob_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/troll = 50,
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/axe = 35,
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/cave = 15,
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/undead = 5,
	)
	notorious_beast_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/axe = 100,
	)
	lieutenant_mob_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/cave = 100,
	)
	crime_weights = list(
		/datum/quest_crime/beast_sheep = 10,
		/datum/quest_crime/beast_cattle = 8,
		/datum/quest_crime/beast_traveller = 6,
		/datum/quest_crime/beast_winter = 4,
		/datum/quest_crime/beast_corpse = 4,
		/datum/quest_crime/beast_dogs = 3,
		/datum/quest_crime/beast_child = 2,
	)
	boss_name_file = "strings/rt/names/other/goblinm.txt"
