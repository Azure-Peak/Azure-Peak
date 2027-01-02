/datum/quest_faction/moon_goblin
	id = QUEST_FACTION_MOON_GOBLIN
	name_singular = "moon goblin"
	name_plural = "moon goblins"
	group_word = "warband"
	faction_tag = FACTION_ORCS
	can_blockade = FALSE
	category = FACTION_CAT_GOBLINOID
	cmode_music = 'sound/music/combat_shaman2.ogg'
	mob_types = list(
		/mob/living/carbon/human/species/goblin/npc/ambush/moon = 56,
		/mob/living/carbon/human/species/goblin/npc/archer/moon = 12, // ~30% ranged/special mix
		/mob/living/carbon/human/species/goblin/npc/slinger/moon = 6,
		/mob/living/carbon/human/species/goblin/npc/bomber/moon = 6,
		/mob/living/carbon/human/species/goblin/npc/large/moon = 5,
		/mob/living/carbon/human/species/hobgoblin/npc/ambush = 15,
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/cave = 10,
		/mob/living/simple_animal/hostile/retaliate/rogue/minotaur = 10,
		/mob/living/carbon/human/species/goblin/npc/magos/moon = 4,
		/mob/living/carbon/human/species/goblin/npc/brickomancer/moon = 3,
		/mob/living/carbon/human/species/goblin/npc/knifomancer/moon = 3,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/goblin/npc/large/moon = 100,
	)
	lieutenant_swaps = list(
		/mob/living/carbon/human/species/goblin/npc/bomber/moon = /mob/living/carbon/human/species/goblin/npc/bomber/lieutenant/moon,
	)
	variant_chances = list(
		/datum/quest_faction_variant/goblin_magi/moon = 10,
	)
	boss_name_file = "strings/rt/names/other/goblinm.txt"
