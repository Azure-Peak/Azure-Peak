/datum/quest_faction/lich_deadite
	id = QUEST_FACTION_LICH_DEADITE
	name_singular = "lich-bound deadite"
	name_plural = "lich-bound deadites"
	group_word = "horde"
	faction_tag = FACTION_LICH
	can_blockade = TRUE
	can_notorious = FALSE
	category = FACTION_CAT_UNDEAD
	mob_types = list(
		/mob/living/carbon/human/species/skeleton/npc/mediumspread = 45,
		/mob/living/carbon/human/species/skeleton/npc/hardspread = 40,
		/mob/living/carbon/human/species/skeleton/npc/archer = 15,
		/mob/living/carbon/human/species/dwarfskeleton/ambush/knight = 8,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/skeleton/npc/dungeon/lich = 100,
	)
	boss_name_file = "strings/rt/names/other/deaditenpcfirst.txt"
