/datum/quest_faction/rogue_kazengunese
	id = QUEST_FACTION_ROGUE_KAZENGUNESE
	name_singular = "rogue Kazengunese"
	name_plural = "rogue Kazengunese"
	group_word = "company"
	faction_tag = FACTION_BANDITS
	infamous_only = TRUE
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_kazengunese = 40,
		/mob/living/carbon/human/species/human/northern/rogue_kazengunese/swordsman = 20,
		/mob/living/carbon/human/species/human/northern/rogue_kazengunese/archer = 20,
		/mob/living/carbon/human/species/human/northern/rogue_kazengunese/levy = 30,
		/mob/living/carbon/human/species/human/northern/rogue_kazengunese/assassin = 10,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/hangyaku_kouken/rogue = 50,
	)
	infamous_boss_types = list(
		/mob/living/carbon/human/species/human/northern/hangyaku_kouken = 1,
	)
	boss_name_file = "strings/rt/names/human/kazengunm.txt"
	boss_female_name_file = "strings/rt/names/human/kazengunf.txt"
	crime_weights = list(
		/datum/quest_crime/brigandage = 8,
		/datum/quest_crime/road_robbery = 8,
		/datum/quest_crime/pilgrim_robbery = 4,
		/datum/quest_crime/burglary = 4,
		/datum/quest_crime/murder_watch = 4,
		/datum/quest_crime/foreign_pay = 4,
		/datum/quest_crime/receiving_stolen = 3,
		/datum/quest_crime/oath_betrayal = 3,
		/datum/quest_crime/petty_dueling = 2,
		/datum/quest_crime/petty_brawl = 2,
	)
