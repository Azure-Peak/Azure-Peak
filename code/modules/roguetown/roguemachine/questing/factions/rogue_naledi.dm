/datum/quest_faction/rogue_naledi
	id = QUEST_FACTION_ROGUE_NALEDI
	name_singular = "rogue Naledi"
	name_plural = "rogue Naledi"
	group_word = "company"
	faction_tag = FACTION_BANDITS
	infamous_only = TRUE
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_naledi = 35,
		/mob/living/carbon/human/species/human/northern/rogue_naledi/shieldman = 15,
		/mob/living/carbon/human/species/human/northern/rogue_naledi/archer = 20,
		/mob/living/carbon/human/species/human/northern/rogue_naledi/caster = 15,
		/mob/living/carbon/human/species/human/northern/rogue_naledi/levy = 30,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/naledi_hierophant/rogue = 25,
		/mob/living/carbon/human/species/human/northern/naledi_pontifex/rogue = 25,
	)
	infamous_boss_types = list(
		/mob/living/carbon/human/species/human/northern/naledi_hierophant = 1,
		/mob/living/carbon/human/species/human/northern/naledi_pontifex = 1,
	)
	infamous_support_types = list(
		/mob/living/carbon/human/species/human/northern/naledi_hierophant/rogue = 1,
		/mob/living/carbon/human/species/human/northern/naledi_pontifex/rogue = 1,
	)
	boss_name_file = "strings/rt/names/human/naledim.txt"
	boss_female_name_file = "strings/rt/names/human/naledif.txt"
	crime_weights = list(
		/datum/quest_crime/brigandage = 8,
		/datum/quest_crime/road_robbery = 8,
		/datum/quest_crime/foreign_pay = 6,
		/datum/quest_crime/oath_betrayal = 5,
		/datum/quest_crime/burglary = 4,
		/datum/quest_crime/murder_watch = 4,
		/datum/quest_crime/coin_clipping = 3,
		/datum/quest_crime/petty_dueling = 2,
	)
