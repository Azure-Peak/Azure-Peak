/datum/quest_faction/drakkyn
	id = QUEST_FACTION_DRAKKYN
	name_singular = "drakkyn"
	name_plural = "drakkyns"
	group_word = "brood"
	faction_tag = FACTION_LIZARDS
	category = FACTION_CAT_BEAST
	quarry_noun = "drakkyn"
	mob_types = list(
		/mob/living/carbon/human/species/lizardfolk/drakkyn_thrall = 45,
		/mob/living/carbon/human/species/lizardfolk/drakkyn_thrall/archer = 20,
		/mob/living/carbon/human/species/lizardfolk/drakkyn_thrall/pyromancer = 20,
		/mob/living/carbon/human/species/lizardfolk/drakkyn_thrall/guard = 15,
	)
	infamous_boss_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/dragon/infamous = 100,
	)
	lieutenant_mob_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/dragon = 100,
	)
	crime_weights = list(
		/datum/quest_crime/beast_cattle = 10,
		/datum/quest_crime/beast_sheep = 10,
		/datum/quest_crime/beast_traveller = 8,
		/datum/quest_crime/beast_corpse = 3,
		/datum/quest_crime/beast_child = 2,
	)
	boss_name_file = "strings/rt/names/other/devilm.txt"
