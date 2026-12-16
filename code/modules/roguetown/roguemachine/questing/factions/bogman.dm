/datum/quest_faction/bogman
	id = QUEST_FACTION_BOGMAN
	name_singular = "bogman"
	name_plural = "bogmen"
	group_word = "warband"
	faction_tag = FACTION_BANDITS
	can_blockade = TRUE
	category = FACTION_CAT_BOG_DESERTER
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/bog_deserters/ambush = 70,
		/mob/living/carbon/human/species/human/northern/bog_deserters/better_gear/ambush = 25,
		/mob/living/carbon/human/species/human/northern/bog_deserters/archer/ambush = 30,
		/mob/living/carbon/human/species/human/northern/bog_deserters/crossbowman/ambush = 10,
		/mob/living/carbon/human/species/human/northern/bog_deserters/marshal/ambush = 8,
		/mob/living/simple_animal/hostile/retaliate/rogue/troll/bog = 15,
		/mob/living/carbon/human/species/human/northern/bog_deserters/caster = 10,
		/mob/living/carbon/human/species/human/northern/bog_deserters/phalangite = 8,
		/mob/living/carbon/human/species/human/northern/bog_deserters/tosser/ambush = 6,
		/mob/living/carbon/human/species/human/northern/bog_deserters/tosser/better_gear/ambush = 3,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/outlaw_tank = 30,
		/mob/living/carbon/human/species/human/northern/outlaw_ranger = 40,
		/mob/living/carbon/human/species/human/northern/outlaw_duelist = 15,
		/mob/living/carbon/human/species/human/northern/outlaw_pugilist = 25,
		/mob/living/carbon/human/species/human/northern/outlaw_thespian = 15,
		/mob/living/carbon/human/species/human/northern/outlaw_paladin = 15,
		/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/sword = 9,
		/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/mace = 8,
		/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/spear = 8,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/pyromancer = 4,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/fulgurmancer = 4,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/geomancer = 4,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/telomancer = 4,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/cryomancer = 4,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/ferramancer = 4,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss/blade = 4,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss/phalangite = 4,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss/macebearer = 4,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss/spellfist = 4,
	)
	infamous_boss_types = list(
		/mob/living/carbon/human/species/human/northern/forlorn_hope = 1,
	)
	boss_name_file = "strings/rt/names/human/humnorm.txt"
	boss_female_name_file = "strings/rt/names/human/humnorf.txt"
