/datum/quest_faction/tarichea_deadite
	id = QUEST_FACTION_TARICHEA_DEADITE
	name_singular = "Tarichean deadite"
	name_plural = "Tarichean deadites"
	group_word = "horde"
	faction_tag = FACTION_SKELETON
	can_blockade = TRUE
	category = FACTION_CAT_UNDEAD
	mob_types = list(
		/mob/living/carbon/human/species/skeleton/npc/medium = 35,
		/mob/living/carbon/human/species/skeleton/npc/hard = 35,
		/mob/living/carbon/human/species/skeleton/npc/hardspread = 10,
		/mob/living/carbon/human/species/skeleton/npc/archer = 20,
		/mob/living/carbon/human/species/dwarfskeleton/ambush = 10,
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/undead = 5,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/skeleton/npc/notorious/ancient_knight = 100,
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
