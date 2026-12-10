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
