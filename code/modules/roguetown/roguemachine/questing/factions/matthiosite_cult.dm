/datum/quest_faction/matthiosite_cult
	id = QUEST_FACTION_MATTHIOSITE_CULT
	name_singular = "Matthiosite cultist"
	name_plural = "Matthiosite cultists"
	group_word = "cult"
	faction_tag = FACTION_DUNDEAD
	category = FACTION_CAT_HUMANOID
	progress_noun = "heretics"
	patron_name = "Matthios"
	cmode_music = 'sound/music/combat_matthios.ogg'
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/matthiosite/thug = 30,
		/mob/living/carbon/human/species/human/northern/matthiosite/cutpurse = 30,
		/mob/living/carbon/human/species/human/northern/matthiosite = 25,
		/mob/living/carbon/human/species/human/northern/matthiosite/crossbowman = 20,
	)
	lieutenant_mob_types = list(
		/mob/living/carbon/human/species/human/northern/matthiosite/templar = 50,
		/mob/living/carbon/human/species/human/northern/matthiosite/heretic = 50,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/deranged_knight/matthios = 20,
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
		/datum/quest_crime/coin_clipping = 4,
		/datum/quest_crime/shrine_robbery = 4,
		/datum/quest_crime/inhumen_invocation = 8,
	)
