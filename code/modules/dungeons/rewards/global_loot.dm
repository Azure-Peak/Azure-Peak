// Global Loot are utilities / towner designed items that can spawn in addition to dungeon themed gears or loot
GLOBAL_LIST_INIT(dungeon_global_loot, list(
	/obj/structure/haybale/abundance = 1,
	/obj/item/needle/infinity = 1,
	/obj/item/rogueweapon/hammer/steel/malum = 1,
	/obj/item/reagent_containers/glass/bottle/waterskin/everflowing = 1,
	/obj/item/reagent_containers/glass/bottle/waterskin/bound/first_warden = 1,
	/obj/item/reagent_containers/glass/bottle/waterskin/bound/drunkard = 1,
	/obj/item/reagent_containers/glass/bottle/waterskin/bound/tea_master = 1,
	/obj/item/reagent_containers/glass/bucket/holding = 1,
	/obj/item/natural/restoring_whetstone = 1,
	/obj/item/fishing/bait/endless = 1,
	/obj/item/nightsoil_pot = 1,
	/obj/item/fishingrod/alwyn = 1,
	/obj/item/cooking/pan/blacksteel/holding = 3,
	/datum/dungeon_loot_batch/tinctures = 1,
))

// Each tincture is worth less than a single unique item so they'll come in a batch
/datum/dungeon_loot_batch
	var/amount = 1
	var/list/loot = list()

/datum/dungeon_loot_batch/tinctures
	amount = DUNGEON_TINCTURE_BATCH
	loot = list(
		/obj/item/enchantmentscroll/basic/holding = 3,
		/obj/item/enchantmentscroll/basic/woodcut = 1,
		/obj/item/enchantmentscroll/basic/mining = 1,
		/obj/item/enchantmentscroll/basic/fairseeming = 1,
		/obj/item/enchantmentscroll/basic/revealinglight = 1,
		/obj/item/enchantmentscroll/basic/magnifiedlight = 1,
		/obj/item/enchantmentscroll/superior/nightvision = 1,
		/obj/item/enchantmentscroll/superior/climbing = 1,
		/obj/item/enchantmentscroll/superior/lockpicking = 1,
		/obj/item/enchantmentscroll/superior/smithing = 1,
		/obj/item/enchantmentscroll/implement/grand = 1,
	)

GLOBAL_LIST_INIT(dungeon_valuables, list(
	/obj/effect/spawner/lootdrop/roguetown/dungeon/money = 4,
	/obj/effect/spawner/lootdrop/random_gem = 3,
	/obj/effect/spawner/lootdrop/valuable_jewelry_spawner = 2,
	/obj/effect/spawner/lootdrop/valuable_clutter_spawner = 2,
	/obj/effect/spawner/lootdrop/valuable_candle_spawner = 1,
	/obj/effect/spawner/lootdrop/valuable_tableware_spawner = 1,
))
