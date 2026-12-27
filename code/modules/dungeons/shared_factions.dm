/datum/dungeon_faction/rogue_mages
	name = "rogue mages"
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/pyromancer = 1,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/fulgurmancer = 1,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/geomancer = 1,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/telomancer = 1,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/cryomancer = 1,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/ferramancer = 1,
		/mob/living/carbon/human/species/human/northern/wretch_rogue_mage = 2,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/caster = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/elemental/warden = 1,
	)
	mook_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/elemental/crawler = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/caster = 6,
		/mob/living/simple_animal/hostile/retaliate/rogue/elemental/warden = 2,
		/mob/living/simple_animal/hostile/retaliate/rogue/elemental/crawler = 2,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/caster/magister = 3,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade/champion = 1,
	)
	valuables = list(
		/obj/effect/spawner/lootdrop/random_gem = 8,
		/obj/effect/spawner/lootdrop/valuable_clutter_spawner = 6,
		/obj/effect/spawner/lootdrop/component_spawner/tier_2 = 4,
		/obj/effect/spawner/lootdrop/component_spawner/tier_3 = 3,
		/obj/effect/spawner/lootdrop/staff_spawner = 2,
		/obj/effect/spawner/lootdrop/valuable_jewelry_spawner = 2,
	)
	completion_pool = list(
		/datum/dungeon_loot_batch/global_gear = 3,
		/obj/item/rogueweapon/woodstaff/implement/grand/artifact = 1,
	)

/datum/dungeon_faction/zizites
	name = "Zizite cultists"
	faction_id = QUEST_FACTION_ZIZITE_CULT
	boss_guard_types = list(
		/mob/living/carbon/human/species/skeleton/npc/hard = 2,
		/mob/living/carbon/human/species/skeleton/npc/archer = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/heretical_fiend_no_gear/zizo_cultist = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/heretical_fiend_no_gear/zizo_cultist = 4,
		/mob/living/carbon/human/species/skeleton/npc/medium = 3,
		/mob/living/carbon/human/species/skeleton/npc/archer = 2,
		/mob/living/carbon/human/species/skeleton/npc/hard = 2,
	)
	elite_types = list(
		/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo = 2,
		/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo_heavy = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy/artifact = 1,
		/obj/item/rogueweapon/greatsword/grenz/artifact = 1,
		/obj/item/rogueweapon/mace/maul/grand/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/plate/full/artifact = 1,
	)

/datum/dungeon_faction/madmen
	name = "madmen"
	faction_id = QUEST_FACTION_MADMAN
	completion_pool = list(
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/rogueweapon/sword/long/kriegmesser/artifact/great = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/artifact = 1,
	)

/datum/dungeon_faction/drow
	name = "drow raiders"
	faction_id = QUEST_FACTION_DROW
	completion_pool = list(
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/artifact = 1,
		/obj/item/rogueweapon/huntingknife/throwingknife/steel/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/artifact = 1,
		/obj/item/rogueweapon/halberd/artifact = 1,
	)

/datum/dungeon_faction/fae
	name = "fae"
	boss_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/fae/sylph = 1,
	)
	boss_guard_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/fae/glimmerwing = 2,
		/mob/living/simple_animal/hostile/retaliate/rogue/fae/dryad = 1,
	)
	mook_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/fae/sprite = 1,
	)
	guard_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/fae/sprite = 2,
		/mob/living/simple_animal/hostile/retaliate/rogue/fae/glimmerwing = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/fae/dryad = 1,
	)
	elite_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/fae/dryad = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/woodstaff/implement/grand/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/artifact = 1,
	)

/datum/dungeon_faction/graggarites
	name = "Graggarite cultists"
	faction_id = QUEST_FACTION_GRAGGARITE_CULT
	completion_pool = list(
		/obj/item/rogueweapon/stoneaxe/battle/artifact = 1,
		/obj/item/rogueweapon/greataxe/steel/doublehead/artifact = 1,
		/obj/item/rogueweapon/mace/goden/steel/artifact = 1,
		/obj/item/rogueweapon/mace/maul/grand/artifact = 1,
	)

/datum/dungeon_faction/highwaymen
	name = "highwaymen"
	faction_id = QUEST_FACTION_HIGHWAYMAN
	completion_pool = list(
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/artifact = 1,
		/obj/item/rogueweapon/stoneaxe/hurlbat/artifact = 1,
		/obj/item/rogueweapon/huntingknife/throwingknife/steel/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact = 1,
	)
