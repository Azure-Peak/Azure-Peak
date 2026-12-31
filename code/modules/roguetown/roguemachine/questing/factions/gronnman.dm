/datum/quest_faction/gronnman
	id = QUEST_FACTION_GRONNMAN
	name_singular = "Gronnic raider"
	name_plural = "Gronnic raiders"
	group_word = "warband"
	faction_tag = FACTION_GRONNMEN
	can_blockade = TRUE
	category = FACTION_CAT_GRONN
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/searaider/initiate = 35,
		/mob/living/carbon/human/species/human/northern/searaider/archer/initiate = 15,
		/mob/living/carbon/human/species/human/northern/searaider/ambush = 35,
		/mob/living/carbon/human/species/human/northern/searaider/archer/ambush = 15,
		/mob/living/carbon/human/species/human/northern/searaider/huscarl/ambush = 12,
		/mob/living/carbon/human/species/human/northern/searaider/shaman = 12,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/searaider/berserker = 100,
	)
	infamous_boss_types = list(
		/mob/living/carbon/human/species/human/northern/searaider/atgervi_varangian = 1,
		/mob/living/carbon/human/species/human/northern/searaider/fjall_jarnklaeddur = 1,
		/mob/living/carbon/human/species/human/northern/searaider/ledurhals = 1,
		/mob/living/carbon/human/species/human/northern/searaider/skemmdarvargur = 1,
		/mob/living/carbon/human/species/human/northern/searaider/atgervi_shaman = 1,
	)
	boss_name_file = "strings/rt/names/human/vikingm.txt"
	boss_female_name_file = "strings/rt/names/human/vikingf.txt"
