// Skewers: the stake and the other ingredients are added to the main food in order, on a table. The prepared skewer is then grilled or fried.
// A recipe whose result is a raw skewer (meat, lula kebab) has no cook method: that raw skewer is the base of further recipes.
// Recipes sharing a base item are told apart by their first ingredient, so it must differ between them.

/datum/food_recipe/skewer
	abstract_type = /datum/food_recipe/skewer
	cook_method = COOK_FRY
	book_category = FOOD_CAT_COMBINATION

/datum/food_recipe/skewer/rat
	name = "rous skewer"
	base_item = /obj/item/reagent_containers/food/snacks/smallrat
	ingredients = list(
		/obj/item/grown/log/tree/stake,
		/obj/item/reagent_containers/food/snacks/smallrat,
		/obj/item/reagent_containers/food/snacks/smallrat,
	)
	result_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/rat
	step_visuals = list(
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_rat_step1"),
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_rat_step2"),
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_rat"),
	)

/datum/food_recipe/skewer/meat
	name = "meat skewer"
	base_item = /obj/item/reagent_containers/food/snacks/rogue/meat/steak
	ingredients = list(
		/obj/item/grown/log/tree/stake,
	)
	result_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/raw/meat
	cook_method = null
	step_visuals = list(
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_meat"),
	)

/datum/food_recipe/skewer/sausage
	name = "sausage skewer"
	base_item = /obj/item/reagent_containers/food/snacks/rogue/meat/sausage
	ingredients = list(
		/obj/item/grown/log/tree/stake,
	)
	result_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/sausage
	step_visuals = list(
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_sausages"),
	)

/datum/food_recipe/skewer/meat_corn
	name = "meat and maize skewer"
	base_item = /obj/item/reagent_containers/food/snacks/rogue/skewer/raw/meat
	ingredients = list(
		/obj/item/reagent_containers/food/snacks/grown/maize,
	)
	result_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/meatveg/corn
	step_visuals = list(
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_meat_corn"),
	)

/datum/food_recipe/skewer/meat_carrot
	name = "meat and carrot skewer"
	base_item = /obj/item/reagent_containers/food/snacks/rogue/skewer/raw/meat
	ingredients = list(
		/obj/item/reagent_containers/food/snacks/grown/carrot,
	)
	result_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/meatveg/carrot
	step_visuals = list(
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_carrot"),
	)

/datum/food_recipe/skewer/meat_corn_onion
	name = "meat, maize and onion skewer"
	base_item = /obj/item/reagent_containers/food/snacks/rogue/skewer/raw/meat
	ingredients = list(
		/obj/item/reagent_containers/food/snacks/grown/maize,
		/obj/item/reagent_containers/food/snacks/grown/onion/rogue,
	)
	result_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/meatveg/corn_onion
	step_visuals = list(
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_meat_corn_onion_step1"),
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_meat_corn_onion"),
	)

/datum/food_recipe/skewer/vegetable
	name = "vegetable skewer"
	base_item = /obj/item/reagent_containers/food/snacks/grown/onion/rogue
	ingredients = list(
		/obj/item/grown/log/tree/stake,
		/obj/item/reagent_containers/food/snacks/grown/fruit/tomato,
		/obj/item/reagent_containers/food/snacks/grown/maize,
		/obj/item/reagent_containers/food/snacks/grown/carrot,
	)
	result_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/vegetable
	step_visuals = list(
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_vegetables_step1"),
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_vegetables_step2"),
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_vegetables_step3"),
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_vegetables"),
	)

/// For those who want to stand out: needs Apprentice cooking.
/datum/food_recipe/skewer/lula
	abstract_type = /datum/food_recipe/skewer/lula
	cooking_skill = SKILL_LEVEL_APPRENTICE

/datum/food_recipe/skewer/lula/plain
	name = "lula kebab"
	base_item = /obj/item/reagent_containers/food/snacks/rogue/meat/mince/beef
	ingredients = list(
		/obj/item/grown/log/tree/stake,
		/obj/item/reagent_containers/food/snacks/rogue/veg/onion_sliced,
		/obj/item/reagent_containers/food/snacks/rogue/meat/mince/beef,
		/obj/item/reagent_containers/food/snacks/rogue/veg/onion_sliced,
	)
	result_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/raw/lula
	cook_method = null
	step_visuals = list(
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_lulakebab_step1"),
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_lulakebab_step2"),
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_lulakebab_step3"),
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_lulakebab"),
	)

/datum/food_recipe/skewer/lula/tomato
	name = "tomato lula kebab"
	base_item = /obj/item/reagent_containers/food/snacks/rogue/skewer/raw/lula
	ingredients = list(
		/obj/item/reagent_containers/food/snacks/grown/fruit/tomato,
	)
	result_type = /obj/item/reagent_containers/food/snacks/rogue/skewer/lula/tomato
	step_visuals = list(
		list('modular/Neu_Food/icons/raw/raw_skewers.dmi', "raw_skewer_lulakebab_tomat"),
	)
