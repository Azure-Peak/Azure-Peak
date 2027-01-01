/datum/dungeon_faction/rogue_mages
	name = "rogue mages"
	faction_id = QUEST_FACTION_HIGHWAYMAN
	faction_variant = /datum/quest_faction_variant/rogue_coven
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/wretch_rogue_mage = 1,
		/mob/living/carbon/human/species/human/northern/grenzelhoft_gefechtsgelehrter = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/pyromancer = 1,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/fulgurmancer = 1,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/geomancer = 1,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/telomancer = 1,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/cryomancer = 1,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/ferramancer = 1,
	)
	boss_guard_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/elemental/warden = 2,
		/mob/living/carbon/human/species/human/northern/highwayman/bulwark = 2,
		/mob/living/carbon/human/species/human/northern/highwayman/caster = 1,
	)
	mook_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/elemental/crawler = 1,
		/mob/living/carbon/human/species/human/northern/militia/deserter = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/bulwark = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/ambush = 30,
		/mob/living/carbon/human/species/human/northern/highwayman/bulwark = 20,
		/mob/living/carbon/human/species/human/northern/highwayman/archer = 20,
		/mob/living/carbon/human/species/human/northern/highwayman/caster = 15,
		/mob/living/simple_animal/hostile/retaliate/rogue/elemental/warden = 15,
		/mob/living/simple_animal/hostile/retaliate/rogue/elemental/crawler = 15,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade = 5,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/bulwark = 2,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/magister = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/elemental/warden = 1,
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
	utility_pool = list(
		/datum/dungeon_loot_batch/tinctures = 1,
		/obj/item/flashlight/flare/torch/lantern/artifact = 1,
	)

/datum/dungeon_faction/rogue_azurcaephans
	name = "rogue Azurcaephans"
	faction_id = QUEST_FACTION_HIGHWAYMAN
	faction_variant = /datum/quest_faction_variant/rogue_azurcaephan
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/wretch_heretic_azurcaephan = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss/blade = 1,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss/phalangite = 1,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss/macebearer = 1,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss/spellfist = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/ambush = 2,
		/mob/living/carbon/human/species/human/northern/highwayman/bulwark = 1,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/militia/deserter = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/bulwark = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/ambush = 48,
		/mob/living/carbon/human/species/human/northern/highwayman/archer = 25,
		/mob/living/carbon/human/species/human/northern/highwayman/bulwark = 15,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade = 12,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/road_knight = 2,
		/mob/living/carbon/human/species/human/northern/highwayman/spellblade/champion = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/rogueweapon/greatsword/grenz/artifact = 1,
		/obj/item/rogueweapon/mace/goden/steel/artifact = 1,
		/obj/item/rogueweapon/sword/long/artifact = 1,
	)

/datum/dungeon_faction/fallen_ravoxites
	name = "fallen Ravoxites"
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/outlaw_paladin/ravox/infamous = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/human/northern/outlaw_paladin/ravox = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/fallen_ravoxite = 2,
		/mob/living/carbon/human/species/human/northern/fallen_ravoxite/templar = 1,
		/mob/living/carbon/human/species/human/northern/fallen_ravoxite/acolyte = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/militia/deserter = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/fallen_ravoxite = 5,
		/mob/living/carbon/human/species/human/northern/fallen_ravoxite/crossbowman = 2,
		/mob/living/carbon/human/species/human/northern/fallen_ravoxite/acolyte = 2,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/fallen_ravoxite/templar = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/greatsword/grenz/artifact = 1,
		/obj/item/rogueweapon/mace/goden/steel/artifact = 1,
		/obj/item/rogueweapon/sword/long/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/plate/full/artifact = 1,
		/obj/item/rogueweapon/flail/sflail/artifact = 1,
	)

/datum/dungeon_faction/zizites
	family = "zizites"
	name = "Zizite cultists"
	faction_id = QUEST_FACTION_ZIZITE_CULT
	extra_boss_types = list(
		/mob/living/carbon/human/species/skeleton/unstrippable_npc/zizo = 1,
	)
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
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/mad_touched_treasure_hunter/ambush = 3,
		/mob/living/carbon/human/species/human/northern/mad_touched_treasure_hunter/archer/ambush = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/rogueweapon/sword/long/kriegmesser/artifact/great = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/artifact = 1,
		/obj/item/clothing/cloak/wickercloak/artifact = 1,
	)

/datum/dungeon_faction/drow
	name = "drow raiders"
	faction_id = QUEST_FACTION_DROW
	mook_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/spider = 3,
		/mob/living/carbon/human/species/elf/dark/drowraider/apprentice = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/elf/dark/drowraider/spellblade = 3,
		/mob/living/carbon/human/species/elf/dark/drowraider/drider/ambush = 2,
		/mob/living/simple_animal/hostile/retaliate/rogue/minotaur = 1,
	)
	completion_pool = list(
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/artifact = 1,
		/obj/item/rogueweapon/huntingknife/throwingknife/steel/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/artifact = 1,
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/rogueweapon/whip/spiderwhip/artifact = 1,
	)

/datum/dungeon_faction/fae
	name = "fae"
	extra_boss_allowed = FALSE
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
	utility_pool = list(
		/datum/dungeon_loot_batch/dendor_tinctures = 1,
		/obj/item/flashlight/flare/torch/lantern/artifact = 1,
		/obj/item/rogueweapon/halberd/bardiche/scythe/artifact = 1,
	)

/datum/dungeon_faction/desert_beasts
	name = "desert beasts"
	extra_boss_allowed = FALSE
	boss_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/ifrit/matriarch = 1,
	)
	boss_guard_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/ifrit = 1,
	)
	mook_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/hyena = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/wormling = 2,
	)
	guard_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/stalker = 2,
		/mob/living/simple_animal/hostile/retaliate/rogue/hyena = 1,
	)
	elite_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/elder = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/ifrit = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/antlion = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/greatsword/grenz/artifact = 1,
		/obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy/artifact = 1,
		/obj/item/rogueweapon/mace/maul/grand/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/plate/full/artifact = 1,
	)
	utility_pool = list(
		/obj/item/reagent_containers/glass/bottle/waterskin/artifact = 1,
		/obj/item/bedroll/artifact = 1,
	)

/datum/dungeon_faction/ranesheni_raiders
	name = "Ranesheni raiders"
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/desert_rider_zeybek = 3,
		/mob/living/carbon/human/species/human/northern/desert_rider_janissary = 1,
		/mob/living/carbon/human/species/human/northern/desert_rider_almah = 1,
		/mob/living/carbon/human/species/human/northern/desert_rider_sahir = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/ranesheni_raider/better_gear = 1,
	)
	mook_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/hyena = 2,
		/mob/living/carbon/human/species/human/northern/ranesheni_raider/apprentice = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/human/northern/ranesheni_raider/better_gear = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/ranesheni_raider/apprentice = 4,
		/mob/living/carbon/human/species/human/northern/ranesheni_raider/journeyman = 3,
		/mob/living/carbon/human/species/human/northern/ranesheni_raider/archer/journeyman = 2,
		/mob/living/carbon/human/species/human/northern/ranesheni_raider = 1,
		/mob/living/carbon/human/species/human/northern/ranesheni_raider/archer = 1,
		/mob/living/carbon/human/species/human/northern/ranesheni_raider/better_gear = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/ranesheni_raider/better_gear = 3,
		/mob/living/carbon/human/species/human/northern/desert_rider_zeybek/bow = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/sword/sabre/shamshir/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/artifact/janissary = 1,
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/artifact = 1,
		/obj/item/rogueweapon/huntingknife/throwingknife/steel/artifact = 1,
	)
	utility_pool = list(
		/obj/item/reagent_containers/glass/bottle/waterskin/artifact = 1,
		/obj/item/bedroll/artifact = 1,
	)

/datum/dungeon_faction/deep_ones
	family = "deep_ones"
	name = "Deep Ones"
	boss_types = list(
		/mob/living/carbon/human/species/deepone/wiz/boss = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/deepone/wiz = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/deepone/arm = 2,
		/mob/living/simple_animal/hostile/rogue/depth_hound = 1,
		/mob/living/carbon/human/species/deepone/spit = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/deepone = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/deepone = 3,
		/mob/living/carbon/human/species/deepone/arm = 2,
		/mob/living/simple_animal/hostile/rogue/depth_hound = 2,
		/mob/living/carbon/human/species/deepone/spit = 2,
		/mob/living/carbon/human/species/deepone/wiz = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/deepone/arm = 2,
		/mob/living/carbon/human/species/deepone/wiz = 1,
	)
	completion_pool = list(
		/obj/item/ammo_casing/caseless/rogue/javelin/steel/artifact = 1,
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/rogueweapon/mace/goden/steel/artifact = 1,
		/obj/item/rogueweapon/woodstaff/implement/grand/artifact = 1,
	)
	utility_pool = list(
		/obj/item/fishingrod/artifact = 1,
		/obj/item/fishing/bait/artifact = 1,
		/obj/item/reagent_containers/glass/bottle/waterskin/artifact = 1,
	)

/datum/dungeon_faction/graggarites
	family = "orcs"
	name = "Graggarite cultists"
	faction_id = QUEST_FACTION_GRAGGARITE_CULT
	extra_boss_types = list(
		/mob/living/carbon/human/species/orc/npc/warlord/graggarite = 1,
		/mob/living/carbon/human/species/orc/npc/juggernaut/graggarite = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/goblin/npc/ambush/cave = 3,
		/mob/living/carbon/human/species/goblin/npc/ambush = 2,
		/mob/living/carbon/human/species/goblin/npc/archer = 2,
		/mob/living/carbon/human/species/goblin/npc/slinger = 1,
		/mob/living/carbon/human/species/hobgoblin/npc/ambush = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/bulwark = 1,
	)
	bomber_types = list(
		/mob/living/carbon/human/species/goblin/npc/bomber = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/orc/npc/warlord/graggarite = 2,
		/mob/living/carbon/human/species/orc/npc/juggernaut/graggarite = 2,
		/mob/living/carbon/human/species/goblin/npc/large = 1,
		/mob/living/carbon/human/species/human/northern/highwayman/road_knight = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/stoneaxe/battle/artifact = 1,
		/obj/item/rogueweapon/greataxe/steel/doublehead/artifact = 1,
		/obj/item/rogueweapon/mace/goden/steel/artifact = 1,
		/obj/item/rogueweapon/mace/maul/grand/artifact = 1,
	)
	utility_pool = list(
		/obj/item/rogueweapon/huntingknife/chefknife/artifact = 1,
	)

/datum/dungeon_faction/graggarites/orc_led
	boss_types = list(
		/mob/living/carbon/human/species/orc/npc/warlord/infamous = 1,
		/mob/living/carbon/human/species/orc/npc/juggernaut/infamous = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/orc/npc/warlord = 1,
		/mob/living/carbon/human/species/orc/npc/juggernaut = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/goblin/npc/large = 2,
		/mob/living/carbon/human/species/human/northern/highwayman/road_knight = 1,
	)

/datum/dungeon_faction/gnolls
	name = "gnolls"
	faction_id = QUEST_FACTION_GNOLL
	boss_guard_types = list(
		/mob/living/carbon/human/species/gnoll/notorious = 1,
		/mob/living/carbon/human/species/gnoll/notorious/impure = 3,
		/mob/living/carbon/human/species/hobgoblin/npc/ambush = 1,
		/mob/living/carbon/human/species/goblin/npc/ambush = 2,
		/mob/living/carbon/human/species/goblin/npc/archer = 2,
	)
	guard_types = list(
		/mob/living/carbon/human/species/gnoll/notorious = 2,
		/mob/living/carbon/human/species/gnoll/notorious/impure = 3,
		/mob/living/carbon/human/species/hobgoblin/npc/ambush = 1,
		/mob/living/carbon/human/species/goblin/npc/ambush = 2,
		/mob/living/carbon/human/species/goblin/npc/archer = 2,
	)
	mook_types = list(
		/mob/living/carbon/human/species/gnoll/notorious/impure = 1,
		/mob/living/carbon/human/species/goblin/npc/ambush = 3,
		/mob/living/carbon/human/species/goblin/npc/archer = 2,
		/mob/living/carbon/human/species/goblin/npc/slinger = 1,
		/mob/living/carbon/human/species/hobgoblin/npc/ambush = 1,
	)
	bomber_types = list(
		/mob/living/carbon/human/species/goblin/npc/bomber = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/gnoll/notorious = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/stoneaxe/battle/artifact = 1,
		/obj/item/rogueweapon/greataxe/steel/doublehead/artifact = 1,
		/obj/item/rogueweapon/mace/goden/steel/artifact = 1,
		/obj/item/rogueweapon/mace/maul/grand/artifact = 1,
	)
	utility_pool = list(
		/obj/item/rogueweapon/huntingknife/chefknife/artifact = 1,
	)

/datum/dungeon_faction/deserters
	name = "deserters"
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/wretch_disgraced_knight = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/human/northern/wretch_disgraced_knight/deserter = 1,
		/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/sword = 1,
		/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/mace = 1,
		/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/spear = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/deserter = 2,
		/mob/living/carbon/human/species/human/northern/deserter/shieldman = 1,
		/mob/living/carbon/human/species/human/northern/deserter/skirmisher = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/deserter/peasant = 2,
		/mob/living/carbon/human/species/human/northern/deserter/levyman = 2,
		/mob/living/carbon/human/species/human/northern/militia/deserter/black = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/human/northern/deserter/shieldman = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/deserter/armsman = 4,
		/mob/living/carbon/human/species/human/northern/deserter/levyman = 3,
		/mob/living/carbon/human/species/human/northern/deserter = 1,
		/mob/living/carbon/human/species/human/northern/deserter/shieldman = 1,
		/mob/living/carbon/human/species/human/northern/deserter/skirmisher = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/deserter/knight = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/rogueweapon/sword/long/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/plate/full/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/artifact = 1,
	)
	utility_pool = list(
		/obj/item/reagent_containers/food/snacks/artifact/hardtack = 1,
		/obj/item/natural/restoring_whetstone = 1,
		/obj/item/endless_bandages = 1,
		/obj/item/bedroll/artifact = 1,
		/obj/structure/handcart/artifact = 1,
	)

/datum/dungeon_faction/rogue_blackoaks
	name = "rogue Black Oaks"
	boss_types = list(
		/mob/living/carbon/human/species/elf/wood/blackoak_guardian = 2,
		/mob/living/carbon/human/species/elf/wood/blackoak_adept = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/elf/wood/blackoak_guardian/rogue = 2,
		/mob/living/carbon/human/species/elf/wood/blackoak_adept/rogue = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/elf/wood/grovewalker = 2,
		/mob/living/carbon/human/species/elf/wood/grovewalker/shieldbearer = 1,
		/mob/living/carbon/human/species/elf/wood/grovewalker/archer = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/elf/wood/grovewalker/initiate = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/elf/wood/grovewalker/shieldbearer = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/elf/wood/grovewalker = 3,
		/mob/living/carbon/human/species/elf/wood/grovewalker/shieldbearer = 2,
		/mob/living/carbon/human/species/elf/wood/grovewalker/archer = 2,
	)
	elite_types = list(
		/mob/living/carbon/human/species/elf/wood/blackoak_guardian/rogue = 1,
		/mob/living/carbon/human/species/elf/wood/blackoak_ranger/rogue = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/greatsword/elvish/artifact = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/silver/elvish/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/artifact = 1,
	)

/datum/dungeon_faction/rogue_dwarves
	name = "rogue dwarves"
	boss_types = list(
		/mob/living/carbon/human/species/dwarf/mountain/isenban_dreng = 1,
		/mob/living/carbon/human/species/dwarf/mountain/hornwulf = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/dwarf/mountain/isenban_dreng/rogue = 1,
		/mob/living/carbon/human/species/dwarf/mountain/hornwulf/rogue = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf = 2,
		/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf/shieldbearer = 1,
		/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf/crossbowman = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf/miner = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf/shieldbearer = 1,
	)
	bomber_types = list(
		/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf/miner/bomber = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf = 3,
		/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf/shieldbearer = 2,
		/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf/crossbowman = 2,
	)
	elite_types = list(
		/mob/living/carbon/human/species/dwarf/mountain/isenban_dreng/rogue = 1,
		/mob/living/carbon/human/species/dwarf/mountain/hornwulf/rogue = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/stoneaxe/battle/hornwulf/artifact = 1,
		/obj/item/rogueweapon/pick/militia/steel/warpick/artifact = 1,
		/obj/item/rogueweapon/shield/tower/metal/dwarf/artifact = 1,
		/obj/item/rogueweapon/mace/maul/grand/artifact = 1,
	)
	utility_pool = list(
		/obj/item/rogueweapon/hammer/steel/artifact = 1,
		/obj/machinery/anvil/artifact = 1,
		/obj/item/rogueweapon/pick/steel/artifact = 1,
		/obj/item/dmusicbox/artifact = 1,
	)

/datum/dungeon_faction/rogue_kazengunese
	name = "rogue Kazengunese"
	faction_id = QUEST_FACTION_ROGUE_KAZENGUNESE
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/hangyaku_kouken = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/human/northern/hangyaku_kouken/rogue = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_kazengunese = 2,
		/mob/living/carbon/human/species/human/northern/rogue_kazengunese/swordsman = 1,
		/mob/living/carbon/human/species/human/northern/rogue_kazengunese/archer = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_kazengunese/levy = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_kazengunese = 3,
		/mob/living/carbon/human/species/human/northern/rogue_kazengunese/swordsman = 2,
		/mob/living/carbon/human/species/human/northern/rogue_kazengunese/archer = 2,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_kazengunese/elite = 1,
		/mob/living/carbon/human/species/human/northern/rogue_kazengunese/assassin = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/greatsword/nodachi/artifact = 1,
		/obj/item/rogueweapon/mace/goden/steel/kanabo/artifact = 1,
		/obj/item/rogueweapon/spear/naginata/artifact = 1,
		/obj/item/rogueweapon/huntingknife/throwingknife/kazengun/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/brigandine/haraate/artifact = 1,
	)
	utility_pool = list(
		/obj/item/reagent_containers/food/snacks/artifact/onigiri_kai = 1,
		/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/tea_master = 1,
		/obj/item/reagent_containers/food/snacks/artifact/frybird_bucket = 1,
	)

/datum/dungeon_faction/rogue_ruma
	name = "rogue Ruma"
	faction_id = QUEST_FACTION_ROGUE_RUMA
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/ruma_gunin = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/human/northern/ruma_sasu/rogue = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_ruma = 2,
		/mob/living/carbon/human/species/human/northern/rogue_ruma/polearm = 1,
		/mob/living/carbon/human/species/human/northern/rogue_ruma/thrower = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_ruma/exile = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_ruma = 3,
		/mob/living/carbon/human/species/human/northern/rogue_ruma/polearm = 2,
		/mob/living/carbon/human/species/human/northern/rogue_ruma/thrower = 2,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_ruma/elite = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/sword/sabre/mulyeog/rumacaptain/artifact = 1,
		/obj/item/rogueweapon/sword/sabre/mulyeog/rumahench/artifact = 1,
		/datum/dungeon_loot_batch/shuangdie = 1,
		/obj/item/rogueweapon/sword/falx/dadao/artifact = 1,
		/obj/item/rogueweapon/greatsword/zhanmadao/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact/sheri = 1,
	)
	utility_pool = list(
		/obj/item/reagent_containers/food/snacks/artifact/onigiri_kai = 1,
		/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/tea_master = 1,
		/obj/item/reagent_containers/food/snacks/artifact/frybird_bucket = 1,
	)

/datum/dungeon_faction/rogue_aavnic
	name = "rogue Aavnic raiders"
	faction_id = QUEST_FACTION_ROGUE_AAVNIC
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/steppesman_szabrista = 1,
		/mob/living/carbon/human/species/human/northern/steppesman_arkasz = 1,
		/mob/living/carbon/human/species/human/northern/steppesman_kozak = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/human/northern/steppesman_druzhina/rogue = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_aavnic = 2,
		/mob/living/carbon/human/species/human/northern/rogue_aavnic/shieldman = 1,
		/mob/living/carbon/human/species/human/northern/rogue_aavnic/archer = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_aavnic/outrider = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_aavnic/shieldman = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_aavnic = 3,
		/mob/living/carbon/human/species/human/northern/rogue_aavnic/shieldman = 2,
		/mob/living/carbon/human/species/human/northern/rogue_aavnic/archer = 2,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_aavnic/elite = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/sword/sabre/artifact = 1,
		/obj/item/rogueweapon/stoneaxe/battle/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/artifact = 1,
	)
	utility_pool = list(
		/obj/structure/handcart/artifact = 1,
	)

/datum/dungeon_faction/rogue_grenzelhoftian
	name = "rogue Grenzelhoftians"
	faction_id = QUEST_FACTION_ROGUE_GRENZELHOFTIAN
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/grenzelhoft_doppelsoldner = 1,
		/mob/living/carbon/human/species/human/northern/grenzelhoft_halberdier = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/human/northern/grenzelhoft_gefechtsgelehrter/rogue = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian = 2,
		/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian/shieldman = 1,
		/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian/crossbowman = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian/recruit = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian/shieldman = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian = 3,
		/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian/shieldman = 2,
		/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian/crossbowman = 2,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_grenzelhoftian/elite = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/greatsword/grenz/artifact = 1,
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/rogueweapon/spear/partizan/artifact = 1,
		/obj/item/rogueweapon/sword/long/kriegmesser/artifact/great = 1,
		/obj/item/rogueweapon/mace/steel/holyseemace/artifact = 1,
	)
	utility_pool = list(
		/obj/item/reagent_containers/food/snacks/artifact/hardtack = 1,
		/obj/item/natural/restoring_whetstone = 1,
		/obj/item/endless_bandages = 1,
		/obj/item/bedroll/artifact = 1,
	)

/datum/dungeon_faction/rogue_routiers
	name = "rogue Routiers"
	faction_id = QUEST_FACTION_ROGUE_ROUTIER
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/routier = 1,
		/mob/living/carbon/human/species/human/northern/routier/mace = 1,
		/mob/living/carbon/human/species/human/northern/routier/flail = 1,
		/mob/living/carbon/human/species/human/northern/routier/lancer = 1,
		/mob/living/carbon/human/species/human/northern/routier/longsword = 1,
		/mob/living/carbon/human/species/human/northern/routier/stretcher = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/human/northern/routier/longsword/rogue = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_routier = 1,
		/mob/living/carbon/human/species/human/northern/rogue_routier/guisarmier = 1,
		/mob/living/carbon/human/species/human/northern/rogue_routier/sergeant = 1,
		/mob/living/carbon/human/species/human/northern/rogue_routier/shieldman = 1,
		/mob/living/carbon/human/species/human/northern/rogue_routier/crossbowman = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_routier/levy = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_routier/shieldman = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_routier = 1,
		/mob/living/carbon/human/species/human/northern/rogue_routier/guisarmier = 1,
		/mob/living/carbon/human/species/human/northern/rogue_routier/sergeant = 1,
		/mob/living/carbon/human/species/human/northern/rogue_routier/shieldman = 2,
		/mob/living/carbon/human/species/human/northern/rogue_routier/crossbowman = 2,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_routier/elite = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/estoc/artifact = 1,
		/obj/item/rogueweapon/sword/long/artifact = 1,
		/obj/item/rogueweapon/flail/sflail/artifact = 1,
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/rogueweapon/shield/tower/metal/artifact = 1,
	)
	utility_pool = list(
		/obj/item/reagent_containers/food/snacks/artifact/hardtack = 1,
		/obj/item/natural/restoring_whetstone = 1,
		/obj/item/endless_bandages = 1,
		/obj/item/bedroll/artifact = 1,
	)

/datum/dungeon_faction/rogue_etruscans
	name = "rogue Etruscans"
	faction_id = QUEST_FACTION_ROGUE_ETRUSCAN
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/condottiero = 1,
		/mob/living/carbon/human/species/human/northern/vaquero = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/human/northern/condottiero/rogue = 1,
		/mob/living/carbon/human/species/human/northern/vaquero/rogue = 1,
		/mob/living/carbon/human/species/human/northern/balestriero/rogue = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_etruscan = 2,
		/mob/living/carbon/human/species/human/northern/rogue_etruscan/shieldman = 1,
		/mob/living/carbon/human/species/human/northern/rogue_etruscan/duelist = 1,
		/mob/living/carbon/human/species/human/northern/rogue_etruscan/crossbowman = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_etruscan/levy = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_etruscan/shieldman = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_etruscan = 3,
		/mob/living/carbon/human/species/human/northern/rogue_etruscan/shieldman = 1,
		/mob/living/carbon/human/species/human/northern/rogue_etruscan/duelist = 1,
		/mob/living/carbon/human/species/human/northern/rogue_etruscan/crossbowman = 2,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_etruscan/elite = 1,
		/mob/living/carbon/human/species/human/northern/rogue_etruscan/vaquero = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/sword/rapier/artifact = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/parrying/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/artifact = 1,
		/obj/item/rogueweapon/spear/partizan/artifact = 1,
		/obj/item/rogueweapon/sword/long/artifact = 1,
	)
	utility_pool = list(
		/obj/item/grapplinghook/artifact = 1,
		/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/drunkard = 1,
		/obj/item/clothing/mask/cigarette/rollie/zigar/artifact = 1,
		/obj/item/reagent_containers/food/snacks/artifact/hardtack = 1,
	)

/datum/dungeon_faction/rogue_naledi
	name = "rogue Naledi"
	faction_id = QUEST_FACTION_ROGUE_NALEDI
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/naledi_hierophant = 1,
		/mob/living/carbon/human/species/human/northern/naledi_pontifex = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/human/northern/naledi_hierophant/rogue = 1,
		/mob/living/carbon/human/species/human/northern/naledi_pontifex/rogue = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_naledi = 2,
		/mob/living/carbon/human/species/human/northern/rogue_naledi/shieldman = 2,
		/mob/living/carbon/human/species/human/northern/rogue_naledi/archer = 1,
		/mob/living/carbon/human/species/human/northern/rogue_naledi/caster = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_naledi/levy = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_naledi/shieldman = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_naledi = 4,
		/mob/living/carbon/human/species/human/northern/rogue_naledi/shieldman = 2,
		/mob/living/carbon/human/species/human/northern/rogue_naledi/archer = 2,
		/mob/living/carbon/human/species/human/northern/rogue_naledi/caster = 2,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_naledi/elite = 2,
		/mob/living/carbon/human/species/human/northern/rogue_naledi/pontifex = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/sword/sabre/artifact = 1,
		/obj/item/rogueweapon/spear/artifact = 1,
		/obj/item/rogueweapon/woodstaff/implement/grand/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/artifact/janissary = 1,
		/obj/item/clothing/gloves/roguetown/knuckles/artifact = 1,
	)
	utility_pool = list(
		/obj/item/reagent_containers/glass/bottle/waterskin/artifact = 1,
		/obj/item/bedroll/artifact = 1,
	)

/datum/dungeon_faction/rogue_psydonites
	name = "rogue Psydonites"
	faction_id = QUEST_FACTION_ROGUE_PSYDONITE
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_inquisitor = 1,
		/mob/living/carbon/human/species/human/northern/rogue_ordinator = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_inquisitor/rogue = 1,
		/mob/living/carbon/human/species/human/northern/rogue_ordinator/rogue = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_psydonite = 2,
		/mob/living/carbon/human/species/human/northern/rogue_psydonite/confessor = 1,
		/mob/living/carbon/human/species/human/northern/rogue_psydonite/shieldman = 2,
		/mob/living/carbon/human/species/human/northern/rogue_psydonite/crossbowman = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_psydonite/levy = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_psydonite/shieldman = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_psydonite = 3,
		/mob/living/carbon/human/species/human/northern/rogue_psydonite/confessor = 3,
		/mob/living/carbon/human/species/human/northern/rogue_psydonite/shieldman = 2,
		/mob/living/carbon/human/species/human/northern/rogue_psydonite/crossbowman = 2,
		/mob/living/carbon/human/species/human/northern/rogue_psydonite/psyaltrist = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/rogue_psydonite/elite = 2,
		/mob/living/carbon/human/species/human/northern/rogue_psydonite/sojourner = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/sword/rapier/artifact = 1,
		/obj/item/rogueweapon/sword/long/artifact = 1,
		/obj/item/rogueweapon/mace/cudgel/flanged/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/artifact = 1,
		/obj/item/clothing/gloves/roguetown/knuckles/artifact = 1,
	)
	utility_pool = list(
		/obj/item/storage/backpack/rogue/satchel/beltpack/artifact = 1,
		/obj/item/endless_bandages = 1,
	)

/datum/dungeon_faction/poachers
	name = "Azurian poachers"
	faction_id = QUEST_FACTION_POACHER
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/wretch_poacher = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/human/northern/wretch_poacher/rogue = 1,
	)
	boss_guard_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/wolf = 3,
		/mob/living/carbon/human/species/human/northern/azurian_poacher = 1,
		/mob/living/carbon/human/species/human/northern/azurian_poacher/bowman = 1,
	)
	mook_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/wolf = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/bobcat = 2,
		/mob/living/simple_animal/hostile/retaliate/rogue/badger = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/azurian_poacher = 2,
		/mob/living/carbon/human/species/human/northern/azurian_poacher/bowman = 2,
		/mob/living/simple_animal/hostile/retaliate/rogue/wolf = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/bobcat = 2,
	)
	elite_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/direbear = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/wolf/dire = 1,
	)
	completion_pool = list(
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact = 1,
		/obj/item/quiver/mechanized/bow/artifact/plenty = 1,
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/artifact = 1,
		/obj/item/clothing/cloak/wickercloak/artifact = 1,
	)
	utility_pool = list(
		/obj/item/fishing/bait/artifact = 1,
		/obj/item/fishingrod/artifact = 1,
		/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/first_warden = 1,
		/obj/item/bedroll/artifact = 1,
		/obj/item/rogueweapon/huntingknife/chefknife/artifact = 1,
	)

/datum/dungeon_faction/peasant_rebels
	name = "Azurian peasant rebels"
	faction_id = QUEST_FACTION_PEASANT_REBEL
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/sword = 1,
		/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/mace = 1,
		/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/spear = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/peasant_rebel = 2,
		/mob/living/carbon/human/species/human/northern/peasant_rebel/shieldman = 2,
		/mob/living/carbon/human/species/human/northern/peasant_rebel/bowman = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/peasant_rebel/peasant = 1,
	)
	bomber_types = list(
		/mob/living/carbon/human/species/human/northern/peasant_rebel/bomber = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/human/northern/peasant_rebel/shieldman = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/peasant_rebel/peasant = 4,
		/mob/living/carbon/human/species/human/northern/peasant_rebel = 4,
		/mob/living/carbon/human/species/human/northern/peasant_rebel/shieldman = 2,
		/mob/living/carbon/human/species/human/northern/peasant_rebel/bowman = 2,
	)
	elite_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/boar = 1,
	)
	completion_pool = list(
		/obj/structure/haybale/artifact = 1,
		/obj/item/twstrap/bombstrap/artifact/pyromaniac = 1,
		/obj/item/rogueweapon/spear/artifact = 1,
		/obj/item/rogueweapon/mace/cudgel/flanged/artifact = 1,
	)
	utility_pool = list(
		/obj/structure/haybale/artifact = 1,
		/obj/item/reagent_containers/glass/bucket/artifact = 1,
		/obj/item/reagent_containers/glass/souppe_pot = 1,
		/obj/item/twstrap/bombstrap/artifact/pyromaniac = 1,
		/obj/item/rogueweapon/halberd/bardiche/scythe/artifact = 1,
	)

/datum/dungeon_faction/freebooters
	name = "freebooters"
	faction_id = QUEST_FACTION_FREEBOOTER
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/freebooter_captain = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/freebooter = 2,
		/mob/living/carbon/human/species/human/northern/freebooter/bruiser = 1,
		/mob/living/carbon/human/species/human/northern/freebooter/crossbowman = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/freebooter/deckhand = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/freebooter/deckhand = 3,
		/mob/living/carbon/human/species/human/northern/freebooter = 4,
		/mob/living/carbon/human/species/human/northern/freebooter/bruiser = 2,
		/mob/living/carbon/human/species/human/northern/freebooter/crossbowman = 2,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/freebooter/mate = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/sword/sabre/artifact = 1,
		/obj/item/grapplinghook/artifact = 1,
		/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/drunkard = 1,
		/obj/item/clothing/mask/cigarette/rollie/zigar/artifact = 1,
	)
	utility_pool = list(
		/obj/item/grapplinghook/artifact = 1,
		/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/drunkard = 1,
		/obj/item/clothing/mask/cigarette/rollie/zigar/artifact = 1,
		/obj/item/reagent_containers/food/snacks/artifact/hardtack = 1,
	)

/datum/dungeon_faction/baothans
	name = "Baothan cultists"
	faction_id = QUEST_FACTION_BAOTHAN_CULT
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/deranged_knight/baotha = 1,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/baothan/knifeman = 1,
		/mob/living/carbon/human/species/human/northern/baothan/spearman = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/baothan = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/baothan = 2,
		/mob/living/carbon/human/species/human/northern/baothan/knifeman = 4,
		/mob/living/carbon/human/species/human/northern/baothan/spearman = 3,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/baothan/elite = 2,
		/mob/living/carbon/human/species/human/northern/baothan/heretic = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/spear/artifact = 1,
		/obj/item/rogueweapon/spear/partizan/artifact = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/parrying/artifact = 1,
		/obj/item/clothing/mask/cigarette/rollie/zigar/artifact = 1,
	)
	utility_pool = list(
		/obj/item/clothing/mask/cigarette/rollie/zigar/artifact = 1,
		/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/drunkard = 1,
		/obj/item/reagent_containers/food/snacks/artifact/chocolate = 1,
		/obj/item/reagent_containers/food/snacks/artifact/dragees = 1,
		/obj/item/soap/artifact = 1,
	)

/datum/dungeon_faction/matthiosites
	family = "matthiosites"
	name = "Matthiosite cultists"
	faction_id = QUEST_FACTION_MATTHIOSITE_CULT
	boss_types = list(
		/mob/living/carbon/human/species/human/northern/deranged_knight/matthios = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/human/northern/wretch_free_blade/rogue = 1,
	)
	guard_types = list(
		/mob/living/carbon/human/species/human/northern/matthiosite/thug = 2,
		/mob/living/carbon/human/species/human/northern/matthiosite/cutpurse = 3,
		/mob/living/carbon/human/species/human/northern/matthiosite = 3,
		/mob/living/carbon/human/species/human/northern/matthiosite/crossbowman = 2,
	)
	boss_guard_types = list(
		/mob/living/carbon/human/species/human/northern/matthiosite = 2,
		/mob/living/carbon/human/species/human/northern/matthiosite/cutpurse = 1,
		/mob/living/carbon/human/species/human/northern/matthiosite/crossbowman = 1,
	)
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/matthiosite/thug = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/matthiosite/elite = 2,
		/mob/living/carbon/human/species/human/northern/matthiosite/heretic = 1,
	)
	completion_pool = list(
		/obj/item/clothing/suit/roguetown/armor/plate/full/artifact = 1,
		/obj/item/clothing/suit/roguetown/armor/brigandine/heavy/artifact = 1,
		/obj/item/clothing/gloves/roguetown/plate/artifact = 1,
		/obj/item/rogueweapon/greatsword/grenz/artifact = 1,
		/obj/item/rogueweapon/sword/long/kriegmesser/artifact/great = 1,
	)
	utility_pool = list(
		/obj/item/storage/backpack/rogue/satchel/artifact = 1,
		/obj/item/grapplinghook/artifact = 1,
		/obj/item/twstrap/bombstrap/artifact/smoke = 1,
		/obj/item/lockpickring/artifact = 1,
	)

/datum/dungeon_faction/highwaymen
	name = "highwaymen"
	faction_id = QUEST_FACTION_HIGHWAYMAN
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/militia/deserter = 1,
	)
	shield_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/bulwark = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/highwayman/road_knight = 2,
		/mob/living/carbon/human/species/human/northern/highwayman/sharpshooter = 2,
		/mob/living/carbon/human/species/human/northern/highwayman/caster/magister = 1,
	)
	completion_pool = list(
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/artifact = 1,
		/obj/item/rogueweapon/stoneaxe/hurlbat/artifact = 1,
		/obj/item/rogueweapon/huntingknife/throwingknife/steel/artifact = 1,
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact = 1,
	)
	utility_pool = list(
		/obj/item/storage/backpack/rogue/satchel/artifact = 1,
		/obj/item/grapplinghook/artifact = 1,
		/obj/item/twstrap/bombstrap/artifact/smoke = 1,
		/obj/item/lockpickring/artifact = 1,
	)
