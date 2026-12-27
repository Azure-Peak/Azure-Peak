/datum/quest_faction/zizite_cult
	id = QUEST_FACTION_ZIZITE_CULT
	name_singular = "Zizite cultist"
	name_plural = "Zizite cultists"
	group_word = "cult"
	faction_tag = FACTION_DUNDEAD
	category = FACTION_CAT_HUMANOID
	progress_noun = "heretics"
	patron_name = "the Archenemy"
	cmode_music = 'sound/music/combat_heretic.ogg'
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/heretical_fiend_no_gear/zizo_cultist = 60,
		/mob/living/carbon/human/species/skeleton/npc/medium = 30,
	)
	lieutenant_mob_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade/champion = 50,
		/mob/living/carbon/human/species/skeleton/npc/hard = 50,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/deranged_knight/zizo = 20,
	)
	boss_name_file = "strings/rt/names/human/humnorm.txt"
	boss_female_name_file = "strings/rt/names/human/humnorf.txt"
	crime_weights = list(
		/datum/quest_crime/apostasy = 10,
		/datum/quest_crime/forbidden_doctrine = 8,
		/datum/quest_crime/forbidden_books = 5,
		/datum/quest_crime/ascendant_consorting = 8,
		/datum/quest_crime/demonic_pact = 5,
		/datum/quest_crime/maleficium = 6,
		/datum/quest_crime/summoning = 4,
		/datum/quest_crime/necromancy = 6,
		/datum/quest_crime/blasphemy = 8,
		/datum/quest_crime/host_desecration = 4,
		/datum/quest_crime/priestly_blood = 4,
		/datum/quest_crime/dreamer_sacrifice = 3,
		/datum/quest_crime/inhumen_invocation = 8,
	)
