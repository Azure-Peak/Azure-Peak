// Skewers that are themselves a base for other skewer recipes. Cook them to get the finished skewer.

/obj/item/reagent_containers/food/snacks/rogue/skewer/raw
	abstract_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/raw
	icon = 'modular/Neu_Food/icons/raw/raw_skewers.dmi'
	cooktime = 30 SECONDS
	faretype = FARE_IMPOVERISHED
	eat_effect = /datum/status_effect/debuff/uncookedfood

/obj/item/reagent_containers/food/snacks/rogue/skewer/raw/rat
	name = "raw rous skewer"
	desc = "Two rous threaded onto a stake, waiting for a fire."
	icon_state = "raw_skewer_rat"
	list_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_HALF_MEAL)
	fried_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/rat
	cooked_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/rat

/obj/item/reagent_containers/food/snacks/rogue/skewer/raw/meat
	name = "raw meat skewer"
	desc = "Chunks of raw meat threaded onto a stake, waiting for a fire."
	icon_state = "raw_skewer_meat"
	list_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_HALF_MEAL)
	fried_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/meat
	cooked_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/meat

/obj/item/reagent_containers/food/snacks/rogue/skewer/raw/lula
	name = "raw lula kebab"
	desc = "Seasoned mince shaped around a stake with bits of onion, waiting for a fire."
	icon_state = "raw_skewer_lulakebab"
	list_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_FULL_MEAL)
	fried_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/lula
	cooked_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/lula
