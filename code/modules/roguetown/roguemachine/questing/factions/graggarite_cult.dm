/datum/quest_faction/graggarite_cult
	id = QUEST_FACTION_GRAGGARITE_CULT
	name_singular = "Graggarite cultist"
	name_plural = "Graggarite cultists"
	group_word = "warband"
	faction_tag = FACTION_ORCS
	category = FACTION_CAT_HUMANOID
	progress_noun = "heretics"
	patron_name = "the Dark Star"
	cmode_music = 'sound/music/cmode/antag/combat_darkstar.ogg'
	mob_types = list(
		/mob/living/carbon/human/species/orc/npc/footsoldier = 15,
		/mob/living/carbon/human/species/orc/npc/berserker = 15,
		/mob/living/carbon/human/species/orc/npc/marauder = 12,
		/mob/living/carbon/human/species/orc/npc/archer = 10,
		/mob/living/carbon/human/species/goblin/npc/large = 20,
		/mob/living/carbon/human/species/goblin/npc/ambush = 5,
		/mob/living/carbon/human/species/goblin/npc/archer = 5,
		/mob/living/carbon/human/species/hobgoblin/npc/ambush = 8,
		/mob/living/carbon/human/species/human/northern/highwayman/ambush = 10,
		/mob/living/carbon/human/species/human/northern/highwayman/bulwark = 8,
		/mob/living/carbon/human/species/human/northern/highwayman/road_knight = 7,
	)
	lieutenant_mob_types = list(
		/mob/living/carbon/human/species/orc/npc/juggernaut/graggarite = 35,
		/mob/living/carbon/human/species/orc/npc/warlord/graggarite = 35,
		/mob/living/carbon/human/species/human/northern/highwayman/road_knight = 30,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/deranged_knight/graggar = 20,
		/mob/living/carbon/human/species/human/northern/deranged_knight/graggar_heavy = 15,
	)
	boss_name_file = "strings/rt/names/human/humnorm.txt"
	boss_female_name_file = "strings/rt/names/human/humnorf.txt"
	crime_weights = list(
		/datum/quest_crime/apostasy = 10,
		/datum/quest_crime/forbidden_doctrine = 8,
		/datum/quest_crime/ascendant_consorting = 8,
		/datum/quest_crime/blasphemy = 8,
		/datum/quest_crime/host_desecration = 4,
		/datum/quest_crime/priestly_blood = 6,
		/datum/quest_crime/dreamer_sacrifice = 3,
		/datum/quest_crime/inhumen_invocation = 8,
	)
