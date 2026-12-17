/datum/quest_faction/bleakisle_reaver
	id = QUEST_FACTION_BLEAKISLE_REAVER
	name_singular = "Bleakisle reaver"
	name_plural = "Bleakisle reavers"
	group_word = "warband"
	faction_tag = FACTION_GRONNMEN
	can_blockade = TRUE
	category = FACTION_CAT_GRONN
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/searaider/ambush = 26, //Have greatweapons + iron armor + can do specials
		/mob/living/carbon/human/species/human/northern/searaider/archer/ambush/reaver = 11, // ~30% of the searaider mix; reaver quiver (bodkins + specials)
		/mob/living/carbon/human/species/human/northern/searaider/huscarl/ambush = 9,
		/mob/living/carbon/human/species/human/northern/highwayman/ambush = 55,
		/mob/living/carbon/human/species/human/northern/highwayman/crossbowman = 8,
		/mob/living/carbon/human/species/human/northern/highwayman/bulwark = 10,
		/mob/living/carbon/human/species/human/northern/highwayman/road_knight = 8,
		/mob/living/carbon/human/species/human/northern/militia/deserter = 10,
		/mob/living/carbon/human/species/human/northern/searaider/caster = 7,
		/mob/living/carbon/human/species/human/northern/searaider/shaman = 5,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/searaider/berserker = 50,
		/mob/living/carbon/human/species/human/northern/outlaw_tank = 30,
		/mob/living/carbon/human/species/human/northern/outlaw_ranger = 20,
		/mob/living/carbon/human/species/human/northern/outlaw_duelist = 15,
		/mob/living/carbon/human/species/human/northern/outlaw_pugilist = 25,
		/mob/living/carbon/human/species/human/northern/outlaw_thespian = 10,
		/mob/living/carbon/human/species/human/northern/outlaw_paladin = 10,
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
		/mob/living/carbon/human/species/human/northern/desert_rider_janissary = 6,
		/mob/living/carbon/human/species/human/northern/desert_rider_zeybek = 6,
		/mob/living/carbon/human/species/human/northern/desert_rider_almah = 6,
		/mob/living/carbon/human/species/human/northern/desert_rider_sahir = 6,
		/mob/living/carbon/human/species/human/northern/naledi_hierophant = 3,
		/mob/living/carbon/human/species/human/northern/naledi_pontifex = 3,
		/mob/living/carbon/human/species/human/northern/wretch_berserker = 6,
	)
	infamous_support_types = list(
		/mob/living/carbon/human/species/human/northern/desert_rider_zeybek/bow = 1,
		/mob/living/carbon/human/species/human/northern/desert_rider_sahir/staff = 1,
		/mob/living/carbon/human/species/human/northern/naledi_hierophant = 1,
	)
	boss_name_file = "strings/rt/names/human/humnorm.txt"
	boss_female_name_file = "strings/rt/names/human/humnorf.txt"
