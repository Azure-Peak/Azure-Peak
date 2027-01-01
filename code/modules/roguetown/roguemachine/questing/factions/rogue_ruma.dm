/datum/quest_faction/rogue_ruma
	id = QUEST_FACTION_ROGUE_RUMA
	name_singular = "rogue Ruma"
	name_plural = "rogue Ruma"
	group_word = "company"
	faction_tag = FACTION_BANDITS
	infamous_only = TRUE
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_ruma = 40,
		/mob/living/carbon/human/species/human/northern/rogue_ruma/polearm = 20,
		/mob/living/carbon/human/species/human/northern/rogue_ruma/thrower = 20,
		/mob/living/carbon/human/species/human/northern/rogue_ruma/exile = 30,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/ruma_sasu/rogue = 50,
	)
	infamous_boss_types = list(
		/mob/living/carbon/human/species/human/northern/ruma_gunin = 1,
	)
	infamous_support_types = list(
		/mob/living/carbon/human/species/human/northern/ruma_sasu = 1,
	)
	boss_name_file = "strings/rt/names/human/rumam.txt"
	boss_female_name_file = "strings/rt/names/human/rumaf.txt"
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
