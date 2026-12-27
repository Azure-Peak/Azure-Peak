/datum/quest_faction/drow
	id = QUEST_FACTION_DROW
	name_singular = "drow raider"
	name_plural = "drow raiders"
	group_word = "patrol"
	faction_tag = FACTION_DROW
	can_blockade = TRUE
	category = FACTION_CAT_DROW
	mob_types = list(
		/mob/living/carbon/human/species/elf/dark/drowraider/ambush = 52,
		/mob/living/carbon/human/species/elf/dark/drowraider/archer/ambush = 22, // ~30% of the drow line
		/mob/living/carbon/human/species/elf/dark/drowraider/drider/ambush = 5,
		/mob/living/simple_animal/hostile/retaliate/rogue/drider = 15,
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/cave = 10,
		/mob/living/simple_animal/hostile/retaliate/rogue/minotaur = 5,
		/mob/living/carbon/human/species/elf/dark/drowraider/caster = 7,
		/mob/living/carbon/human/species/elf/dark/drowraider/spellblade = 5,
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
