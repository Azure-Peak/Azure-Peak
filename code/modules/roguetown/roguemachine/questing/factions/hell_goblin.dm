/datum/quest_faction/hell_goblin
	id = QUEST_FACTION_HELL_GOBLIN
	name_singular = "hell goblin"
	name_plural = "hell goblins"
	group_word = "warband"
	faction_tag = FACTION_INFERNAL
	can_blockade = FALSE
	category = FACTION_CAT_GOBLINOID
	cmode_music = 'sound/music/combat_shaman2.ogg'
	mob_types = list(
		/mob/living/carbon/human/species/goblin/npc/ambush/hell = 39,
		/mob/living/carbon/human/species/goblin/npc/archer/hell = 9, // ~30% ranged/special mix
		/mob/living/carbon/human/species/goblin/npc/slinger/hell = 4,
		/mob/living/carbon/human/species/goblin/npc/bomber/hell = 4,
		/mob/living/carbon/human/species/goblin/npc/large/hell = 5,
		/mob/living/carbon/human/species/hobgoblin/npc/ambush = 12,
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/imp = 15,
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/hellhound = 12,
		/mob/living/simple_animal/hostile/retaliate/rogue/minotaur = 10,
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/watcher = 8,
		/mob/living/carbon/human/species/goblin/npc/magos/hell = 4,
		/mob/living/carbon/human/species/goblin/npc/brickomancer/hell = 3,
		/mob/living/carbon/human/species/goblin/npc/knifomancer/hell = 3,
	)
	boss_mob_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/watcher = 60,
		/mob/living/carbon/human/species/goblin/npc/large/hell = 40,
	)
	notorious_beast_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/watcher = 60,
	)
	lieutenant_swaps = list(
		/mob/living/carbon/human/species/goblin/npc/bomber/hell = /mob/living/carbon/human/species/goblin/npc/bomber/lieutenant/hell,
	)
	variant_chances = list(
		/datum/quest_faction_variant/goblin_magi/hell = 10,
	)
	boss_name_file = "strings/rt/names/other/devilm.txt"
