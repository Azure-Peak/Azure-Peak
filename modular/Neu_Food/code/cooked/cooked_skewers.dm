// Skewers: a stake threaded with food. Assembled with food recipes, then grilled (folding grill) or fried (pan on a hearth).
/obj/item/reagent_containers/food/snacks/rogue/skewer
	abstract_type = /obj/item/reagent_containers/food/snacks/rogue/skewer
	name = "skewer"
	icon = 'modular/Neu_Food/icons/cooked/cooked_skewers.dmi'
	bitesize = 4
	grid_width = 32
	grid_height = 32
	trash = /obj/item/grown/log/tree/stake
	rotprocess = SHELFLIFE_DECENT
	dish_type = DISH_MEAT
	cooked_smell = /datum/pollutant/food/fried_meat

/obj/item/reagent_containers/food/snacks/rogue/skewer/rat
	name = "rous skewer"
	desc = "Grilled rous on a stick. It won't win any feasts, but it goes down without trouble."
	icon_state = "cooked_skewer_rat"
	faretype = FARE_POOR
	tastes = list("charred rous" = 1)
	bonus_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_HALF_MEAL)

/obj/item/reagent_containers/food/snacks/rogue/skewer/meat
	name = "meat skewer"
	desc = "Chunks of meat grilled on a stick."
	icon_state = "cooked_skewer_meat"
	faretype = FARE_NEUTRAL
	tastes = list("smoky meat" = 1)
	bonus_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_THREE_QUARTER_MEAL)

/obj/item/reagent_containers/food/snacks/rogue/skewer/sausage
	name = "sausage skewer"
	desc = "Sausages grilled on a stick until the skins split."
	icon_state = "cooked_skewer_sausages"
	cuisine = CUISINE_NORTH_IMPERIAL
	dish_type = DISH_MEAT|DISH_POULTRY|DISH_SEAFOOD
	faretype = FARE_NEUTRAL
	tastes = list("smoky sausage" = 1)
	bonus_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_THREE_QUARTER_MEAL)

/obj/item/reagent_containers/food/snacks/rogue/skewer/meatveg
	abstract_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/meatveg
	dish_type = DISH_MEAT|DISH_VEGETABLE
	faretype = FARE_FINE
	eat_effect = /datum/status_effect/buff/snackbuff
	bonus_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_THREE_QUARTER_MEAL)

/obj/item/reagent_containers/food/snacks/rogue/skewer/meatveg/corn
	name = "meat and maize skewer"
	desc = "Meat and maize grilled together on a stick. Best eaten hot, beside a fire, with company."
	icon_state = "cooked_skewer_meat_corn"
	tastes = list("smoky meat" = 1, "sweet corn" = 1)

/obj/item/reagent_containers/food/snacks/rogue/skewer/meatveg/carrot
	name = "meat and carrot skewer"
	desc = "Meat and carrot grilled together on a stick. Best eaten hot, beside a fire, with company."
	icon_state = "cooked_skewer_carrot"
	tastes = list("smoky meat" = 1, "sweet carrot" = 1)

/obj/item/reagent_containers/food/snacks/rogue/skewer/meatveg/corn_onion
	name = "meat, maize and onion skewer"
	desc = "Meat, maize and onion grilled together on a stick. Best eaten hot, beside a fire, with company."
	icon_state = "cooked_skewer_meat_corn_onion"
	tastes = list("smoky meat" = 1, "sweet corn" = 1, "grilled onion" = 1)

/obj/item/reagent_containers/food/snacks/rogue/skewer/vegetable
	name = "vegetable skewer"
	desc = "Tomato, maize, onion and carrot grilled on a stick. Simple fare, and surprisingly steadying."
	icon_state = "cooked_skewer_vegetables"
	dish_type = DISH_VEGETABLE
	faretype = FARE_FINE
	eat_effect = /datum/status_effect/buff/snackbuff
	cooked_smell = /datum/pollutant/food/fried_onion
	tastes = list("charred vegetables" = 1)
	bonus_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_THREE_QUARTER_MEAL)

/obj/item/reagent_containers/food/snacks/rogue/skewer/lula
	name = "lula kebab"
	desc = "Seasoned mince grilled around a stake, the pride of anyone who wants to stand out at the fire."
	icon_state = "cooked_skewer_lulakebab"
	faretype = FARE_FINE
	cuisine = CUISINE_RANESHENI
	eat_effect = /datum/status_effect/buff/mealbuff
	tastes = list("spiced mince" = 1, "grilled onion" = 1)
	bonus_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_FULL_MEAL)

/obj/item/reagent_containers/food/snacks/rogue/skewer/lula/tomato
	name = "tomato lula kebab"
	desc = "Seasoned mince grilled around a stake with sweet tomato, the pride of anyone who wants to stand out at the fire."
	icon_state = "cooked_skewer_lulakebab_tomat"
	eat_effect = /datum/status_effect/buff/greatmealbuff
	tastes = list("spiced mince" = 1, "grilled onion" = 1, "warm tomato" = 1)
