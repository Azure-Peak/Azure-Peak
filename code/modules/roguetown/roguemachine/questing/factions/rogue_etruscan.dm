/datum/quest_faction/rogue_etruscan
	id = QUEST_FACTION_ROGUE_ETRUSCAN
	name_singular = "rogue Etruscan"
	name_plural = "rogue Etruscans"
	group_word = "company"
	faction_tag = FACTION_BANDITS
	infamous_only = TRUE
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_etruscan = 35,
		/mob/living/carbon/human/species/human/northern/rogue_etruscan/shieldman = 15,
		/mob/living/carbon/human/species/human/northern/rogue_etruscan/duelist = 15,
		/mob/living/carbon/human/species/human/northern/rogue_etruscan/crossbowman = 25,
		/mob/living/carbon/human/species/human/northern/rogue_etruscan/levy = 30,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/condottiero/rogue = 25,
		/mob/living/carbon/human/species/human/northern/vaquero/rogue = 25,
		/mob/living/carbon/human/species/human/northern/balestriero/rogue = 25,
	)
	infamous_boss_types = list(
		/mob/living/carbon/human/species/human/northern/condottiero = 1,
		/mob/living/carbon/human/species/human/northern/vaquero = 1,
	)
	infamous_support_types = list(
		/mob/living/carbon/human/species/human/northern/balestriero = 1,
	)
	boss_name_file = "strings/rt/names/human/etruscaitalianm.txt"
	boss_female_name_file = "strings/rt/names/human/etruscaitalianf.txt"
	crime_weights = list(
		/datum/quest_crime/brigandage = 8,
		/datum/quest_crime/road_robbery = 8,
		/datum/quest_crime/foreign_pay = 6,
		/datum/quest_crime/oath_betrayal = 4,
		/datum/quest_crime/horse_theft = 4,
		/datum/quest_crime/burglary = 4,
		/datum/quest_crime/coin_clipping = 4,
		/datum/quest_crime/murder_watch = 3,
		/datum/quest_crime/petty_dueling = 3,
		/datum/quest_crime/petty_guest_wine = 2,
	)
