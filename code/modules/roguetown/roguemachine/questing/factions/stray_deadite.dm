/datum/quest_faction/stray_deadite
	id = QUEST_FACTION_STRAY_DEADITE
	name_singular = "stray deadite"
	name_plural = "stray deadites"
	group_word = "horde"
	faction_tag = FACTION_SKELETON
	can_blockade = TRUE
	category = FACTION_CAT_UNDEAD
	mob_types = list(
		/mob/living/carbon/human/species/skeleton/npc/supereasy = 35,
		/mob/living/carbon/human/species/skeleton/npc/easy = 35,
		/mob/living/carbon/human/species/skeleton/npc/medium = 10,
		/mob/living/carbon/human/species/skeleton/npc/archer = 20,
		/mob/living/carbon/human/species/skeleton/npc/hard = 10,
		/mob/living/simple_animal/hostile/retaliate/rogue/saiga/undead = 5,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/skeleton/npc/notorious/lich_knight = 100,
	)
	boss_name_file = "strings/rt/names/other/deaditenpcfirst.txt"
	crime_weights = list(
		/datum/quest_crime/necromancy = 10,
		/datum/quest_crime/tomb_desecration = 8,
		/datum/quest_crime/pilgrim_slaughter = 6,
		/datum/quest_crime/necran_procession_broken = 5,
		/datum/quest_crime/murder_watch = 4,
		/datum/quest_crime/inhumen_invocation = 3,
	)
