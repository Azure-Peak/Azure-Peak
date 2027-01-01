/datum/quest_faction/rogue_psydonite
	id = QUEST_FACTION_ROGUE_PSYDONITE
	name_singular = "rogue Psydonite"
	name_plural = "rogue Psydonites"
	group_word = "sect"
	faction_tag = FACTION_BANDITS
	infamous_only = TRUE
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_psydonite = 20,
		/mob/living/carbon/human/species/human/northern/rogue_psydonite/confessor = 20,
		/mob/living/carbon/human/species/human/northern/rogue_psydonite/shieldman = 15,
		/mob/living/carbon/human/species/human/northern/rogue_psydonite/crossbowman = 15,
		/mob/living/carbon/human/species/human/northern/rogue_psydonite/psyaltrist = 5,
		/mob/living/carbon/human/species/human/northern/rogue_psydonite/levy = 30,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_inquisitor/rogue = 25,
		/mob/living/carbon/human/species/human/northern/rogue_ordinator/rogue = 25,
	)
	infamous_boss_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_inquisitor = 1,
		/mob/living/carbon/human/species/human/northern/rogue_ordinator = 1,
	)
	infamous_support_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_inquisitor/rogue = 1,
		/mob/living/carbon/human/species/human/northern/rogue_ordinator/rogue = 1,
	)
	boss_name_file = "strings/rt/names/human/otavam.txt"
	boss_female_name_file = "strings/rt/names/human/otavaf.txt"
	crime_weights = list(
		/datum/quest_crime/forbidden_doctrine = 8,
		/datum/quest_crime/murder_stealth = 6,
		/datum/quest_crime/murder_watch = 5,
		/datum/quest_crime/oath_betrayal = 5,
		/datum/quest_crime/sanctuary_breaking = 5,
		/datum/quest_crime/arson_night = 4,
		/datum/quest_crime/prison_breaking = 3,
		/datum/quest_crime/petty_tombstone_insult = 2,
	)
