/datum/quest_faction/baothan_cult
	id = QUEST_FACTION_BAOTHAN_CULT
	name_singular = "Baothan cultist"
	name_plural = "Baothan cultists"
	group_word = "cult"
	faction_tag = FACTION_DUNDEAD
	category = FACTION_CAT_HUMANOID
	progress_noun = "heretics"
	patron_name = "Baotha"
	cmode_music = 'sound/music/combat_baotha.ogg'
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/baothan = 30,
		/mob/living/carbon/human/species/human/northern/baothan/knifeman = 40,
		/mob/living/carbon/human/species/human/northern/baothan/spearman = 25,
	)
	lieutenant_mob_types = list(
		/mob/living/carbon/human/species/human/northern/baothan/templar = 50,
		/mob/living/carbon/human/species/human/northern/baothan/heretic = 50,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/deranged_knight/baotha = 20,
	)
	boss_name_file = "strings/rt/names/human/humnorm.txt"
	boss_female_name_file = "strings/rt/names/human/humnorf.txt"
	crime_weights = list(
		/datum/quest_crime/apostasy = 10,
		/datum/quest_crime/forbidden_doctrine = 8,
		/datum/quest_crime/ascendant_consorting = 8,
		/datum/quest_crime/blasphemy = 8,
		/datum/quest_crime/host_desecration = 4,
		/datum/quest_crime/priestly_blood = 4,
		/datum/quest_crime/dreamer_sacrifice = 3,
		/datum/quest_crime/inhumen_invocation = 8,
	)
