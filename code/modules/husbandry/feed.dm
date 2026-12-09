GLOBAL_LIST_INIT(feed_categories, list(
	FEED_GRAIN = list(
		/obj/item/reagent_containers/food/snacks/grown/wheat,
		/obj/item/reagent_containers/food/snacks/grown/oat,
		/obj/item/reagent_containers/food/snacks/grown/maize,
		/obj/item/reagent_containers/food/snacks/grown/rice,
	),
	FEED_HAY = list(
		/obj/item/natural/hay,
	),
	FEED_FRUIT = list(
		/obj/item/reagent_containers/food/snacks/grown/apple,
		/obj/item/reagent_containers/food/snacks/grown/berries/rogue,
	),
	FEED_VEGETABLES = list(
		/obj/item/reagent_containers/food/snacks/grown/carrot,
		/obj/item/reagent_containers/food/snacks/grown/cabbage,
		/obj/item/reagent_containers/food/snacks/grown/potato/rogue,
	),
	FEED_MAST = list(
		/obj/item/reagent_containers/food/snacks/grown/nut,
		/obj/item/natural/acorn,
	),
	FEED_SEEDS = list(
		/obj/item/seeds,
	),
	FEED_GRUBS = list(
		/obj/item/natural/worms,
	),
	FEED_EGGS = list(
		/obj/item/reagent_containers/food/snacks/rogue/egg,
	),
	FEED_MEAT = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak,
		/obj/item/reagent_containers/food/snacks/rogue/meat/poultry,
		/obj/item/reagent_containers/food/snacks/rogue/meat/rabbit,
		/obj/item/reagent_containers/food/snacks/rogue/meat/spider,
		/obj/item/reagent_containers/food/snacks/rogue/meat/wolf,
		/obj/item/reagent_containers/food/snacks/rogue/meat/rat,
		/obj/item/reagent_containers/food/snacks/rogue/meat/bear,
		/obj/item/reagent_containers/food/snacks/rogue/meat_rotten,
	),
	FEED_PORK = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/fatty,
		/obj/item/reagent_containers/food/snacks/rogue/meat/pork_belly,
		/obj/item/reagent_containers/food/snacks/rogue/meat/ham,
	),
	FEED_OFFAL = list(
		/obj/item/organ,
		/obj/item/alch/viscera,
	),
	FEED_CARRION = list(
		/obj/item/bodypart,
	),
))

/proc/feed_types(list/categories)
	. = list()
	for(var/category in categories)
		. |= GLOB.feed_categories[category]

/proc/feed_typecache(list/categories)
	. = list()
	for(var/category in categories)
		for(var/path in typecacheof(GLOB.feed_categories[category], only_root_path = (category in FEED_WHOLE_CUTS_ONLY)))
			.[path] = TRUE
