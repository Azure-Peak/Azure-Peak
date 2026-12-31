/datum/quest_faction/rogue_routier
	id = QUEST_FACTION_ROGUE_ROUTIER
	name_singular = "rogue Routier"
	name_plural = "rogue Routiers"
	group_word = "company"
	faction_tag = FACTION_BANDITS
	infamous_only = TRUE
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_routier = 14,
		/mob/living/carbon/human/species/human/northern/rogue_routier/guisarmier = 13,
		/mob/living/carbon/human/species/human/northern/rogue_routier/sergeant = 13,
		/mob/living/carbon/human/species/human/northern/rogue_routier/shieldman = 20,
		/mob/living/carbon/human/species/human/northern/rogue_routier/crossbowman = 20,
		/mob/living/carbon/human/species/human/northern/rogue_routier/levy = 30,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/routier/longsword/rogue = 50,
	)
	infamous_boss_types = list(
		/mob/living/carbon/human/species/human/northern/routier = 1,
		/mob/living/carbon/human/species/human/northern/routier/mace = 1,
		/mob/living/carbon/human/species/human/northern/routier/flail = 1,
		/mob/living/carbon/human/species/human/northern/routier/lancer = 1,
		/mob/living/carbon/human/species/human/northern/routier/longsword = 1,
		/mob/living/carbon/human/species/human/northern/routier/stretcher = 1,
	)
	infamous_support_types = list(
		/mob/living/carbon/human/species/human/northern/routier/longsword/rogue = 1,
	)
	boss_name_file = "strings/rt/names/human/otavam.txt"
	boss_female_name_file = "strings/rt/names/human/otavaf.txt"
	crime_weights = list(
		/datum/quest_crime/brigandage = 8,
		/datum/quest_crime/road_robbery = 8,
		/datum/quest_crime/foreign_pay = 6,
		/datum/quest_crime/oath_betrayal = 5,
		/datum/quest_crime/granary_burning = 5,
		/datum/quest_crime/cattle_lifting = 4,
		/datum/quest_crime/murder_watch = 4,
		/datum/quest_crime/petty_dueling = 3,
		/datum/quest_crime/petty_guest_wine = 2,
	)
