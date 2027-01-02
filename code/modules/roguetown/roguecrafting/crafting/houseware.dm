/datum/crafting_recipe/roguetown/survival/spoon
	name = "spoon (x3)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/kitchen/spoon,
		/obj/item/kitchen/spoon,
		/obj/item/kitchen/spoon,
		)
	reqs = list(/obj/item/grown/log/tree/small = 1)

/datum/crafting_recipe/roguetown/survival/fork
	name = "fork (x3)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/kitchen/fork,
		/obj/item/kitchen/fork,
		/obj/item/kitchen/fork,
		)
	reqs = list(/obj/item/grown/log/tree/small = 1)

/datum/crafting_recipe/roguetown/survival/chopsticks
	name = "chopsticks (x3)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/kitchen/fork/chopsticks,
		/obj/item/kitchen/fork/chopsticks,
		/obj/item/kitchen/fork/chopsticks,
		)
	reqs = list(/obj/item/grown/log/tree/small = 1)

/datum/crafting_recipe/roguetown/survival/platter
	name = "platter (x2)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/cooking/platter,
		/obj/item/cooking/platter,
		)
	reqs = list(/obj/item/grown/log/tree/small = 1)

/datum/crafting_recipe/roguetown/survival/rollingpin
	name = "rollingpin"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = /obj/item/kitchen/rollingpin
	reqs = list(/obj/item/grown/log/tree/small = 1)

/datum/crafting_recipe/roguetown/survival/bakers_peel
	name = "baker's peel"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = /obj/item/storage/bag/tray/peel
	reqs = list(
		/obj/item/grown/log/tree = 1,
		/obj/item/grown/log/tree/small = 1,
		)
	skillcraft = /datum/skill/craft/carpentry
	craftdiff = SKILL_LEVEL_NOVICE

/datum/crafting_recipe/roguetown/survival/woodbucket
	name = "wooden bucket"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = /obj/item/reagent_containers/glass/bucket
	reqs = list(/obj/item/grown/log/tree/small = 1)
	skillcraft = /datum/skill/craft/carpentry
	craftdiff = 0

/datum/crafting_recipe/roguetown/survival/woodcup
	name = "wooden cups (x3)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/reagent_containers/glass/cup/wooden/crafted,
		/obj/item/reagent_containers/glass/cup/wooden/crafted,
		/obj/item/reagent_containers/glass/cup/wooden/crafted,
		)
	reqs = list(/obj/item/grown/log/tree/small = 1)

/obj/item/reagent_containers/glass/cup/wooden/crafted

/datum/crafting_recipe/roguetown/survival/woodtankard
	name = "tankards, wooden (x3)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/reagent_containers/glass/bucket/pot/kettle/tankard,
		/obj/item/reagent_containers/glass/bucket/pot/kettle/tankard,
		/obj/item/reagent_containers/glass/bucket/pot/kettle/tankard,
		)
	reqs = list(/obj/item/grown/log/tree/small = 2, /obj/item/ingot/iron = 1)
	skillcraft = /datum/skill/craft/carpentry
	craftdiff = 2

/datum/crafting_recipe/roguetown/survival/silvtankard
	name = "tankards, silver (x2)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/reagent_containers/glass/bucket/pot/kettle/tankard/silver,
		/obj/item/reagent_containers/glass/bucket/pot/kettle/tankard/silver,
		)
	reqs = list(/obj/item/grown/log/tree/small = 2, /obj/item/ingot/silver = 1)
	skillcraft = /datum/skill/craft/carpentry
	craftdiff = 4

/datum/crafting_recipe/roguetown/survival/blcktankard
	name = "tankards, blacksteel (x1)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/reagent_containers/glass/bucket/pot/kettle/tankard/blacksteel
		)
	reqs = list(/obj/item/grown/log/tree/small = 2, /obj/item/ingot/blacksteel = 1)
	skillcraft = /datum/skill/craft/carpentry
	craftdiff = 6

/datum/crafting_recipe/roguetown/survival/peppermill
	name = "peppermill"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/reagent_containers/peppermill
		)
	reqs = list(/obj/item/grown/log/tree/small = 1, /obj/item/reagent_containers/food/snacks/pepper = 5) //Currently unrefillable, so see this as an equal exchange.
	skillcraft = /datum/skill/craft/cooking //If this feels a bit too oppressive, try reducing the difficulty level a bit. Remember that it shouldn't be easier to obtain than importing, otherwise.
	craftdiff = 5

/datum/crafting_recipe/roguetown/survival/woodtray
	name = "wooden trays (x2)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/storage/bag/tray,
		/obj/item/storage/bag/tray,
		)
	reqs = list(/obj/item/grown/log/tree/small = 1)

/datum/crafting_recipe/roguetown/survival/woodbowl
	name = "wooden bowls (x3)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/reagent_containers/glass/bowl,
		/obj/item/reagent_containers/glass/bowl,
		/obj/item/reagent_containers/glass/bowl,
		)
	reqs = list(/obj/item/grown/log/tree/small = 1)

/datum/crafting_recipe/roguetown/survival/pot
	name = "stone pot"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = /obj/item/reagent_containers/glass/bucket/pot/stone
	reqs = list(/obj/item/natural/stone = 2)

/datum/crafting_recipe/roguetown/survival/soap
	name = "soap (3x)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/soap,
		/obj/item/soap,
		/obj/item/soap,
		)
	reqs = list(/obj/item/reagent_containers/food/snacks/tallow = 1)

/datum/crafting_recipe/roguetown/survival/soap/rosa
	name = "rosa soap (3x)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/soap/rosa,
		/obj/item/soap/rosa,
		/obj/item/soap/rosa,
		)
	reqs = list(/obj/item/reagent_containers/food/snacks/tallow = 1, /obj/item/alch/rosa = 1)

/datum/crafting_recipe/roguetown/survival/soap/citrus
	name = "citrus soap (3x)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/soap/citrus,
		/obj/item/soap/citrus,
		/obj/item/soap/citrus,
		)
	reqs = list(/obj/item/reagent_containers/food/snacks/tallow = 1, /obj/item/reagent_containers/food/snacks/grown/fruit/lemon = 1)

/datum/crafting_recipe/roguetown/survival/soap/tea
	name = "tea-leaf soap (3x)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/soap/tea,
		/obj/item/soap/tea,
		/obj/item/soap/tea,
		)
	reqs = list(/obj/item/reagent_containers/food/snacks/tallow = 1, /obj/item/reagent_containers/food/snacks/grown/tea = 1)

/datum/crafting_recipe/roguetown/survival/soap/mana
	name = "manabloom soap (3x)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/soap/mana,
		/obj/item/soap/mana,
		/obj/item/soap/mana,
		)
	reqs = list(/obj/item/reagent_containers/food/snacks/tallow = 1, /obj/item/alch/manabloompowder = 1)

/datum/crafting_recipe/roguetown/survival/soap/calendula
	name = "calendula soap (3x)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/soap/calendula,
		/obj/item/soap/calendula,
		/obj/item/soap/calendula,
		)
	reqs = list(/obj/item/reagent_containers/food/snacks/tallow = 1, /obj/item/alch/calendula = 1)

/datum/crafting_recipe/roguetown/survival/soap/jackberry
	name = "jackberry soap (3x)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/soap/jackberry,
		/obj/item/soap/jackberry,
		/obj/item/soap/jackberry,
		)
	reqs = list(/obj/item/reagent_containers/food/snacks/tallow = 1, /obj/item/reagent_containers/food/snacks/grown/berries/rogue = 1)

/datum/crafting_recipe/roguetown/survival/candle
	name = "candle (x3)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/candle/yellow,
		/obj/item/candle/yellow,
		/obj/item/candle/yellow,
		)
	reqs = list(/obj/item/reagent_containers/food/snacks/tallow = 1)

/datum/crafting_recipe/roguetown/survival/candle/eora
	name = "eora's candle (x3)"
	display_category = ITEM_CAT_DECORATION
	category = "Houseware"
	result = list(
		/obj/item/candle/eora,
		/obj/item/candle/eora,
		/obj/item/candle/eora,
		)
	reqs = list(
		/obj/item/reagent_containers/food/snacks/tallow = 1,
		/obj/item/alch/rosa = 1,
		/datum/reagent/water/blessed = 25,
		)
