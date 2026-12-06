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
		/obj/item/reagent_containers/food/snacks/rogue/meat,
		/obj/item/reagent_containers/food/snacks/rogue/meat_rotten,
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
