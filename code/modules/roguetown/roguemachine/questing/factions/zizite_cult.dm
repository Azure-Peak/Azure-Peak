/datum/quest_faction/zizite_cult
	id = QUEST_FACTION_ZIZITE_CULT
	name_singular = "Zizite cultist"
	name_plural = "Zizite cultists"
	group_word = "cult"
	faction_tag = FACTION_DUNDEAD
	category = FACTION_CAT_HUMANOID
	progress_noun = "heretics"
	patron_name = "the Archenemy"
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/heretical_fiend_no_gear/zizo_cultist = 60,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/pyromancer = 6,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/fulgurmancer = 6,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/geomancer = 6,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/telomancer = 6,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/cryomancer = 6,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss/blade = 5,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss/phalangite = 5,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss/macebearer = 5,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss/spellfist = 5,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/deranged_knight/zizo = 20,
		/mob/living/carbon/human/species/human/northern/deranged_knight/zizo_heavy = 15,
	)
	boss_name_file = "strings/rt/names/human/humnorm.txt"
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
