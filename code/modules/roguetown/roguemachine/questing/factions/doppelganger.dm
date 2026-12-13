/datum/quest_faction/doppelganger
	id = QUEST_FACTION_DOPPELGANGER
	name_singular = "doppelganger"
	name_plural = "doppelgangers"
	group_word = "host"
	faction_tag = FACTION_BANDITS
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/doppelganger/ambush = 40,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/doppelganger/equal = 100,
	)
	boss_name_file = "strings/rt/names/human/humnorm.txt"
	boss_female_name_file = "strings/rt/names/human/humnorf.txt"
	crime_weights = list(
		/datum/quest_crime/doppel_feast_dodging = 10,
		/datum/quest_crime/doppel_noble_imitation = 8,
		/datum/quest_crime/doppel_false_preaching = 4,
		/datum/quest_crime/doppel_xylix_sweets = 3,
		/datum/quest_crime/doppel_moat_fish = 3,
	)
