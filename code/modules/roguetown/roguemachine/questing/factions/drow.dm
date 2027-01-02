/datum/quest_faction/drow
	id = QUEST_FACTION_DROW
	name_singular = "drow raider"
	name_plural = "drow raiders"
	group_word = "patrol"
	faction_tag = FACTION_DROW
	can_blockade = TRUE
	category = FACTION_CAT_DROW
	mob_types = list(
		/mob/living/carbon/human/species/elf/dark/drowraider/apprentice = 30,
		/mob/living/carbon/human/species/elf/dark/drowraider/journeyman = 28,
		/mob/living/carbon/human/species/elf/dark/drowraider/ambush = 10,
		/mob/living/carbon/human/species/elf/dark/drowraider/archer/apprentice = 9,
		/mob/living/carbon/human/species/elf/dark/drowraider/archer/journeyman = 9,
		/mob/living/carbon/human/species/elf/dark/drowraider/archer/ambush = 4,
		/mob/living/carbon/human/species/elf/dark/drowraider/drider/ambush = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/drider = 10,
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/cave = 7,
		/mob/living/simple_animal/hostile/retaliate/rogue/minotaur = 4,
		/mob/living/carbon/human/species/elf/dark/drowraider/caster = 5,
		/mob/living/carbon/human/species/elf/dark/drowraider/spellblade = 3,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/elf/dark/drowraider/scourge = 100,
	)
	infamous_boss_types = list(
		/mob/living/carbon/human/species/elf/dark/drowraider/anthraxi_pursuer = 1,
		/mob/living/carbon/human/species/elf/dark/drowraider/anthraxi_assassin = 1,
	)
	infamous_support_types = list(
		/mob/living/carbon/human/species/elf/dark/drowraider/anthraxi_assassin/bow = 1,
	)
	variant_chances = list(
		/datum/quest_faction_variant/drow_spellblades = 10,
		/datum/quest_faction_variant/drow_coven = 10,
	)
	boss_name_file = "strings/rt/names/elf/elfdm.txt"
	boss_female_name_file = "strings/rt/names/elf/elfdf.txt"
