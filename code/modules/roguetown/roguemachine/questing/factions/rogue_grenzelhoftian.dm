/datum/quest_faction/rogue_grenzelhoftian
	id = QUEST_FACTION_ROGUE_GRENZELHOFTIAN
	name_singular = "rogue Grenzelhoftian"
	name_plural = "rogue Grenzelhoftians"
	group_word = "company"
	faction_tag = FACTION_BANDITS
	infamous_only = TRUE
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian = 40,
		/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian/shieldman = 20,
		/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian/crossbowman = 20,
		/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian/recruit = 30,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/grenzelhoft_gefechtsgelehrter/rogue = 50,
	)
	infamous_boss_types = list(
		/mob/living/carbon/human/species/human/northern/grenzelhoft_doppelsoldner = 1,
		/mob/living/carbon/human/species/human/northern/grenzelhoft_halberdier = 1,
	)
	infamous_support_types = list(
		/mob/living/carbon/human/species/human/northern/grenzelhoft_gefechtsgelehrter = 1,
		/mob/living/carbon/human/species/human/northern/grenzelhoft_armbrustschutze = 1,
	)
	boss_name_file = "strings/rt/names/human/grenzelhoftm.txt"
	boss_female_name_file = "strings/rt/names/human/grenzelhoftf.txt"
	crime_weights = list(
		/datum/quest_crime/brigandage = 8,
		/datum/quest_crime/road_robbery = 8,
		/datum/quest_crime/foreign_pay = 6,
		/datum/quest_crime/oath_betrayal = 5,
		/datum/quest_crime/pilgrim_robbery = 4,
		/datum/quest_crime/granary_burning = 4,
		/datum/quest_crime/murder_watch = 4,
		/datum/quest_crime/petty_dueling = 2,
		/datum/quest_crime/petty_brawl = 2,
	)
