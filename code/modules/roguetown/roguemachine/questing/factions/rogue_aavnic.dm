/datum/quest_faction/rogue_aavnic
	id = QUEST_FACTION_ROGUE_AAVNIC
	name_singular = "rogue Aavnic raider"
	name_plural = "rogue Aavnic raiders"
	group_word = "band"
	faction_tag = FACTION_BANDITS
	infamous_only = TRUE
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_aavnic = 40,
		/mob/living/carbon/human/species/human/northern/rogue_aavnic/shieldman = 20,
		/mob/living/carbon/human/species/human/northern/rogue_aavnic/archer = 25,
		/mob/living/carbon/human/species/human/northern/rogue_aavnic/outrider = 30,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/steppesman_druzhina/rogue = 50,
	)
	infamous_boss_types = list(
		/mob/living/carbon/human/species/human/northern/steppesman_szabrista = 1,
		/mob/living/carbon/human/species/human/northern/steppesman_arkasz = 1,
		/mob/living/carbon/human/species/human/northern/steppesman_kozak = 1,
	)
	infamous_support_types = list(
		/mob/living/carbon/human/species/human/northern/steppesman_druzhina = 1,
	)
	boss_name_file = "strings/rt/names/human/aavnrm.txt"
	boss_female_name_file = "strings/rt/names/human/aavnrf.txt"
	crime_weights = list(
		/datum/quest_crime/brigandage = 8,
		/datum/quest_crime/road_robbery = 8,
		/datum/quest_crime/horse_theft = 6,
		/datum/quest_crime/cattle_lifting = 6,
		/datum/quest_crime/granary_burning = 4,
		/datum/quest_crime/pilgrim_robbery = 4,
		/datum/quest_crime/murder_watch = 4,
		/datum/quest_crime/foreign_pay = 3,
		/datum/quest_crime/petty_brawl = 2,
		/datum/quest_crime/petty_dueling = 2,
	)
