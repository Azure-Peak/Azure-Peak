/datum/quest_faction/peasant_rebel
	id = QUEST_FACTION_PEASANT_REBEL
	name_singular = "peasant rebel"
	name_plural = "peasant rebels"
	group_word = "mob"
	faction_tag = FACTION_BANDITS
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/peasant_rebel/peasant = 45,
		/mob/living/carbon/human/species/human/northern/peasant_rebel = 30,
		/mob/living/carbon/human/species/human/northern/peasant_rebel/shieldman = 12,
		/mob/living/carbon/human/species/human/northern/peasant_rebel/bowman = 15,
		/mob/living/carbon/human/species/human/northern/peasant_rebel/bomber = 3,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/sword = 1,
		/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/mace = 1,
		/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/spear = 1,
	)
	boss_name_file = "strings/rt/names/human/humnorm.txt"
	boss_female_name_file = "strings/rt/names/human/humnorf.txt"
	crime_weights = list(
		/datum/quest_crime/sedition = 12,
		/datum/quest_crime/granary_burning = 6,
		/datum/quest_crime/arson_night = 6,
		/datum/quest_crime/treason_lord = 5,
		/datum/quest_crime/murder_watch = 5,
		/datum/quest_crime/prison_breaking = 4,
		/datum/quest_crime/herald_slaying = 3,
		/datum/quest_crime/burglary = 3,
		/datum/quest_crime/petty_brawl = 2,
	)
