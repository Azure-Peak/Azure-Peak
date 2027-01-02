/datum/quest_faction/rogue_blackoak
	id = QUEST_FACTION_ROGUE_BLACKOAK
	name_singular = "rogue Black Oak"
	name_plural = "rogue Black Oaks"
	group_word = "company"
	faction_tag = FACTION_BANDITS
	infamous_only = TRUE
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/elf/wood/grovewalker = 40,
		/mob/living/carbon/human/species/elf/wood/grovewalker/shieldbearer = 20,
		/mob/living/carbon/human/species/elf/wood/grovewalker/archer = 25,
		/mob/living/carbon/human/species/elf/wood/grovewalker/initiate = 30,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/elf/wood/blackoak_guardian/rogue = 40,
		/mob/living/carbon/human/species/elf/wood/blackoak_adept/rogue = 25,
		/mob/living/carbon/human/species/elf/wood/blackoak_ranger/rogue = 35,
	)
	infamous_boss_types = list(
		/mob/living/carbon/human/species/elf/wood/blackoak_guardian = 1,
		/mob/living/carbon/human/species/elf/wood/blackoak_adept = 1,
	)
	infamous_support_types = list(
		/mob/living/carbon/human/species/elf/wood/blackoak_ranger = 1,
	)
	boss_name_file = "strings/rt/names/elf/elfwm.txt"
	boss_female_name_file = "strings/rt/names/elf/elfwf.txt"
	crime_weights = list(
		/datum/quest_crime/brigandage = 8,
		/datum/quest_crime/road_robbery = 8,
		/datum/quest_crime/pilgrim_robbery = 4,
		/datum/quest_crime/murder_stealth = 5,
		/datum/quest_crime/murder_watch = 4,
		/datum/quest_crime/herald_slaying = 2,
		/datum/quest_crime/poaching_land = 6,
		/datum/quest_crime/oath_betrayal = 3,
		/datum/quest_crime/petty_signpost = 2,
		/datum/quest_crime/petty_orchard = 1,
	)
