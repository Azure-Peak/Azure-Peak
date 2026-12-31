/datum/quest_faction/poacher
	id = QUEST_FACTION_POACHER
	name_singular = "Azurian poacher"
	name_plural = "Azurian poachers"
	group_word = "gang"
	faction_tag = FACTION_BANDITS
	infamous_only = TRUE
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/azurian_poacher = 20,
		/mob/living/carbon/human/species/human/northern/azurian_poacher/bowman = 25,
		/mob/living/simple_animal/hostile/retaliate/rogue/wolf = 30,
		/mob/living/simple_animal/hostile/retaliate/rogue/bobcat = 15,
		/mob/living/simple_animal/hostile/retaliate/rogue/badger = 10,
		/mob/living/simple_animal/hostile/retaliate/rogue/wolf/dire = 5,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/wretch_poacher/rogue = 50,
	)
	infamous_boss_types = list(
		/mob/living/carbon/human/species/human/northern/wretch_poacher = 1,
	)
	boss_name_file = "strings/rt/names/human/humnorm.txt"
	boss_female_name_file = "strings/rt/names/human/humnorf.txt"
	crime_weights = list(
		/datum/quest_crime/poaching_land = 12,
		/datum/quest_crime/poaching_fish = 5,
		/datum/quest_crime/cattle_lifting = 5,
		/datum/quest_crime/road_robbery = 4,
		/datum/quest_crime/murder_stealth = 4,
		/datum/quest_crime/murder_watch = 3,
		/datum/quest_crime/harbouring_outlaws = 3,
		/datum/quest_crime/petty_brawl = 2,
	)
