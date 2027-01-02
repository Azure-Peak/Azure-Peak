/datum/component/storage/concrete/roguetown
	grid = TRUE

/datum/component/storage/concrete/roguetown/satchel
	screen_max_rows = 4
	max_w_class = WEIGHT_CLASS_NORMAL

/datum/component/storage/concrete/roguetown/satchel/loot
	screen_max_rows = 7
	screen_max_columns = 5

/datum/component/storage/concrete/roguetown/satchel/artifact_pack
	screen_max_rows = ARTIFACT_PACK_ROWS
	screen_max_columns = ARTIFACT_PACK_COLUMNS

/datum/component/storage/concrete/roguetown/satchel/cloth
	screen_max_rows = 3
	screen_max_columns = 2

/datum/component/storage/concrete/roguetown/backpack
	screen_max_rows = 7
	screen_max_columns = 5
	max_w_class = WEIGHT_CLASS_NORMAL
	not_while_equipped = TRUE

/datum/component/storage/concrete/roguetown/backpack/loot
	screen_max_rows = LOOT_BACKPACK_ROWS
	screen_max_columns = LOOT_BACKPACK_COLUMNS

/datum/component/storage/concrete/roguetown/surgery_bag
	screen_max_rows = 5
	screen_max_columns = 5
	max_w_class = WEIGHT_CLASS_NORMAL

/datum/component/storage/concrete/roguetown/surgery_bag/New(datum/P, ...)
	. = ..()
	can_hold = typecacheof(list(
	/obj/item/rogueweapon/surgery,
	/obj/item/needle,
	/obj/item/rogueweapon/huntingknife/stoneknife,
	/obj/item/reagent_containers/glass/bottle/rogue/beer,
	/obj/item/reagent_containers/glass/bottle/alchemical/fermented_crab,
	/obj/item/reagent_containers/glass/bottle/rogue/healthpot/zarum,
	/obj/item/natural/worms/leech,
	/obj/item/reagent_containers/lux,
	/obj/item/reagent_containers/lux_impure,
	/obj/item/natural/bundle/cloth/bandage,
	/obj/item/natural/cloth))

/datum/component/storage/concrete/roguetown/messkit
	screen_max_rows = 3
	screen_max_columns = 3
	max_w_class = WEIGHT_CLASS_HUGE
	not_while_equipped = TRUE
	allow_big_nesting = TRUE

/datum/component/storage/concrete/roguetown/messkit/New(datum/P, ...)
	. = ..()
	can_hold = typecacheof(list(/obj/item/cooking, /obj/item/reagent_containers/food/snacks, /obj/item/reagent_containers/, /obj/item/kitchen))

/datum/component/storage/concrete/roguetown/belt
	screen_max_rows = 3
	screen_max_columns = 2
	max_w_class = WEIGHT_CLASS_SMALL

/datum/component/storage/concrete/roguetown/coin_pouch
	screen_max_rows = 4
	screen_max_columns = 1
	max_w_class = WEIGHT_CLASS_NORMAL
	not_while_equipped = FALSE

/datum/component/storage/concrete/roguetown/coin_pouch/New(list/raw_args)
	. = ..()
	cant_hold = typecacheof(list(/obj/item/smallDelivery, /obj/item/roguekey/waxkey))

/datum/component/storage/concrete/roguetown/coin_pouch/cloth
	screen_max_rows = 2
	screen_max_columns = 1

/datum/component/storage/concrete/roguetown/coin_pouch/merchant
	screen_max_rows = 4
	screen_max_columns = 2

/datum/component/storage/concrete/roguetown/coin_pouch/merchant/New(datum/P, ...)
	. = ..()
	can_hold = typecacheof(list(/obj/item/roguecoin))

/datum/component/storage/concrete/roguetown/keyring
	screen_max_rows = 4
	screen_max_columns = 5
	max_w_class = WEIGHT_CLASS_SMALL
	allow_dump_out = TRUE
	click_gather = TRUE
	attack_hand_interact = FALSE
	insert_verb = "slide"
	insert_preposition = "on"
	rustle_sound = 'sound/items/gems (1).ogg'

/datum/component/storage/concrete/roguetown/keyring/New(datum/P, ...)
	. = ..()
	can_hold = typecacheof(list(/obj/item/roguekey))
	cant_hold = typecacheof(list(/obj/item/roguekey/waxkey))

/datum/component/storage/concrete/roguetown/belt/tossbelt
	screen_max_rows = 3		//Lets you hold a regular knife + keys basically.
	screen_max_columns = 1

/datum/component/storage/concrete/roguetown/belt/cloth
	screen_max_columns = 1

/datum/component/storage/concrete/roguetown/belt/assassin
	max_w_class = WEIGHT_CLASS_NORMAL

/datum/component/storage/concrete/roguetown/cloak
	max_w_class = WEIGHT_CLASS_NORMAL
	screen_max_rows = 2
	screen_max_columns = 2

/datum/component/storage/concrete/roguetown/cloak/artifact_surcoat
	screen_max_rows = ARTIFACT_SURCOAT_ROWS
	screen_max_columns = ARTIFACT_SURCOAT_COLUMNS

/datum/component/storage/concrete/roguetown/cloak/lord
	max_w_class = WEIGHT_CLASS_BULKY

/datum/component/storage/concrete/roguetown/aesthetic
	screen_max_rows = 2
	screen_max_columns = 2
	max_w_class = WEIGHT_CLASS_GIGANTIC
	attack_hand_interact = FALSE
	silent = TRUE
	rustle_sound = null
	insert_preposition = "onto"
	allow_big_nesting = TRUE
	allow_nesting = TRUE
	intercept_parent_attack = FALSE
	intercept_parent_mousedrop = FALSE
	var/allowed_slots = NONE
	/// Types accepted regardless of their slot_flags
	var/list/allowed_types
	var/static/list/forbidden_types = typecacheof(list(
		/obj/item/storage,
		/obj/item/rogueweapon,
		/obj/item/explosive/fused/bottle,
		/obj/item/flashlight,
		/obj/item/recipe_book,
		/obj/item/reagent_containers/glass,
	))

/datum/component/storage/concrete/roguetown/aesthetic/New(list/raw_args)
	cant_hold = forbidden_types
	return ..()

/datum/component/storage/concrete/roguetown/aesthetic/update_icon()
	. = ..()
	var/obj/item/our_parent = real_location()
	our_parent.update_slot_icon()

/datum/component/storage/concrete/roguetown/aesthetic/can_be_inserted(obj/item/storing, stop_messages, mob/user, worn_check = FALSE, params, storage_click = FALSE)
	if(!(storing.slot_flags & allowed_slots) && !is_type_in_list(storing, allowed_types))
		return FALSE
	// any sort of armoured item is forbidden, it's aesthetic only
	if(storing.armor?.stab > 0 || storing.armor?.blunt > 0)
		return FALSE
	// don't allow recursive nesting, it must be empty
	if(length(storing.contents))
		return FALSE
	return ..()

/datum/component/storage/concrete/roguetown/bin
	max_w_class = WEIGHT_CLASS_HUGE
	screen_max_rows = 8
	screen_max_columns = 4

/datum/component/storage/concrete/roguetown/sack
	max_w_class = WEIGHT_CLASS_HUGE
	screen_max_rows = 5
	screen_max_columns = 4
	click_gather = TRUE
	dump_time = 0
	allow_quick_gather = TRUE
	allow_quick_empty = TRUE
	insert_preposition = "in"

/datum/component/storage/concrete/roguetown/sack/bag
	dump_time = 10
	not_while_equipped = TRUE
	click_gather = FALSE
	allow_quick_gather = FALSE
	allow_quick_empty = FALSE

/datum/component/storage/concrete/roguetown/basket
	max_w_class = WEIGHT_CLASS_NORMAL
	screen_max_rows = 3
	screen_max_columns = 3
	click_gather = TRUE

/datum/component/storage/concrete/roguetown/trans
	max_w_class = WEIGHT_CLASS_TINY
	screen_max_rows = 5
	screen_max_columns = 2
	intercept_parent_attack = FALSE
	intercept_parent_mousedrop = TRUE

/datum/component/storage/concrete/roguetown/trans/New(datum/P, ...)
	. = ..()
	can_hold = typecacheof(list(/obj/item/alch/catalyst))

/datum/component/storage/concrete/grid/meatsack // our rucksack is different from
// Vanderlin so we use a separate one for meatsack
	max_w_class = WEIGHT_CLASS_NORMAL
	screen_max_rows = 5
	screen_max_columns = 4
	click_gather = TRUE
	collection_mode = COLLECT_EVERYTHING
	dump_time = 0
	allow_quick_gather = TRUE
	allow_quick_empty = TRUE
	allow_dump_out = TRUE
	insert_preposition = "in"

/datum/component/storage/concrete/grid/meatsack/New(datum/P, ...)
	. = ..()
	set_holdable(list(
		/obj/item/reagent_containers/food/snacks/rogue/meat,
		/obj/item/reagent_containers/food/snacks/fat,
		/obj/item/natural/fur,
		/obj/item/natural/hide,
		/obj/item/alch/sinew,
		/obj/item/alch/viscera,
		/obj/item/alch/bone,
		/obj/item/alch/horn,
		/obj/item/reagent_containers/spidervenom_inert,
		/obj/item/natural/head // this only works for animal heads
		))

/datum/component/storage/concrete/grid/meatsack/fish
	max_w_class = WEIGHT_CLASS_BULKY

/datum/component/storage/concrete/grid/meatsack/fish/New(datum/P, ...)
	. = ..()
	set_holdable(list(
		/obj/item/reagent_containers/food/snacks/fish,
		/obj/item/natural/worms,
		/obj/item/natural/bundle/worms,
		/obj/item/leechtick,
		/obj/item/leechtick_bloated,
		/obj/item/reagent_containers/food/snacks/rogue/cheddarslice,
		/obj/item/reagent_containers/food/snacks/eoran_aril/cerulean,
		/obj/item/fishing,
		))

/datum/component/storage/concrete/grid/magebag
	max_w_class = WEIGHT_CLASS_NORMAL
	click_gather = TRUE
	collection_mode = COLLECT_EVERYTHING
	dump_time = 0
	allow_quick_gather = TRUE
	allow_quick_empty = TRUE
	allow_dump_out = TRUE
	screen_max_rows = 8
	screen_max_columns = 5

/datum/component/storage/concrete/grid/magebag/New(datum/P, ...)
	. = ..()
	set_holdable(list(
		/obj/item/magic,
		/obj/item/alch,
		/obj/item/herbseed,
		/obj/item/reagent_containers/food/snacks/grown/manabloom,
		/obj/item/reagent_containers/food/snacks/grown/berries/rogue,
		/obj/item/natural/ash,
		/obj/item/natural/bundle/ash,
		/obj/item/reagent_containers/food/snacks/grown/rogue/fyritius
		))

/datum/component/storage/concrete/roguetown/saddle
	screen_max_rows = 4
	screen_max_columns = 4
	max_w_class = WEIGHT_CLASS_NORMAL

/datum/component/storage/concrete/tray
	insert_verb = "place"
	insert_preposition = "on"
	max_w_class = WEIGHT_CLASS_NORMAL
	max_items = 12
	screen_max_rows = 3
	screen_max_columns = 4
	allow_quick_gather = TRUE
	allow_quick_empty = TRUE
	allow_dump_out = TRUE
	dump_time = 40
	click_gather = TRUE
	collection_mode = COLLECT_SAME
	does_not_spill = TRUE

/datum/component/storage/concrete/tray/spill_contents(obj/A)
	if (A.throwing)
		. = ..()

/datum/component/storage/concrete/tray/New(datum/P, ...)
	. = ..()
	can_hold = typecacheof(list(/obj/item/cooking, /obj/item/reagent_containers/glass/bowl, /obj/item/reagent_containers/glass/cup, /obj/item/kitchen, /obj/item/reagent_containers/food, /obj/item/reagent_containers/glass/bottle, /obj/item/seeds))

/datum/component/storage/concrete/grid/headhook
	max_w_class = WEIGHT_CLASS_NORMAL
	screen_max_rows = 6
	screen_max_columns = 4
	click_gather = TRUE
	collection_mode = COLLECT_EVERYTHING
	dump_time = 0
	allow_quick_gather = TRUE
	allow_quick_empty = TRUE
	allow_dump_out = TRUE
	insert_preposition = "in"

/datum/component/storage/concrete/grid/headhook/New(datum/P, ...)
	. = ..()
	set_holdable(
		typecacheof(list(/obj/item/natural/head,
		/obj/item/bodypart/head)
	))

/datum/component/storage/concrete/grid/headhook/bronze
	screen_max_rows = 8
	screen_max_columns = 6

/datum/component/storage/concrete/grid/orestore
	max_w_class = WEIGHT_CLASS_NORMAL
	screen_max_rows = 10
	screen_max_columns = 8
	click_gather = TRUE
	collection_mode = COLLECT_EVERYTHING
	dump_time = 0
	allow_quick_gather = TRUE
	allow_quick_empty = TRUE
	allow_dump_out = TRUE
	insert_preposition = "in"

/datum/component/storage/concrete/grid/orestore/New(datum/P, ...)
	. = ..()
	set_holdable(list(/obj/item/rogueore, /obj/item/ingot, /obj/item/roguegem, /obj/item/riddleofsteel, /obj/item/pearl))

/datum/component/storage/concrete/grid/orestore/bronze
	screen_max_rows = 10
	screen_max_columns = 8

/datum/component/storage/concrete/roguetown/dice_pouch
	screen_max_rows = 4
	screen_max_columns = 2
	max_w_class = WEIGHT_CLASS_TINY
	not_while_equipped = FALSE

/datum/component/storage/concrete/roguetown/dice_pouch/New(datum/P, ...)
	. = ..()
	can_hold = typecacheof(list(/obj/item/dice))

/datum/component/storage/concrete/roguetown/zig_box
	screen_max_rows = 3
	screen_max_columns = 2
	max_w_class = WEIGHT_CLASS_SMALL
	not_while_equipped = FALSE
	click_gather = TRUE
	allow_quick_empty = TRUE
	allow_quick_gather = TRUE // idk if this is needed w/ click gather but it seems standard practice(?)

/datum/component/storage/concrete/roguetown/zig_box/New(datum/P, ...)
	. = ..()
	set_holdable(list(
		/obj/item/clothing/mask/cigarette/rollie,
		/obj/item/flint,
		))

/datum/component/storage/concrete/roguetown/zig_box/noble
	screen_max_rows = 2
	screen_max_columns = 2

/datum/component/storage/concrete/roguetown/zig_box/noble/show_to(mob/M)
	. = ..()
	update_icon()

/datum/component/storage/concrete/roguetown/zig_box/noble/hide_from(mob/M)
	. = ..()
	update_icon()

/datum/component/storage/concrete/roguetown/zig_bandolier
	screen_max_rows = 8
	screen_max_columns = 3
	max_w_class = WEIGHT_CLASS_SMALL
	click_gather = TRUE
	allow_quick_empty = TRUE
	allow_quick_gather = TRUE

/datum/component/storage/concrete/roguetown/zig_bandolier/New(datum/P, ...)
	. = ..()
	set_holdable(list(
		/obj/item/clothing/mask/cigarette/rollie,
		/obj/item/flint,
		))

/datum/component/storage/concrete/grid/anvil_bin
	max_w_class = WEIGHT_CLASS_HUGE
	screen_max_rows = 8
	screen_max_columns = 4

/datum/component/storage/concrete/grid/food/cooking
	grid = TRUE
	max_w_class = WEIGHT_CLASS_HUGE

/datum/component/storage/concrete/grid/food/cooking/New(datum/P, ...)
	. = ..()
	set_holdable(list(
		/obj/item/reagent_containers/food,
		/obj/item/natural,
		/obj/item/alch,
		/obj/item/reagent_containers/powder,
		/obj/item/organ,
		/obj/item/seeds,
		))

/datum/component/storage/concrete/grid/food/cooking/pan
	screen_max_rows = 2
	screen_max_columns = 2
	insert_verb = "place"
	insert_preposition = "on"

/datum/component/storage/concrete/grid/food/cooking/pan/holding
	screen_max_rows = HOLDING_PAN_ROWS
	screen_max_columns = HOLDING_PAN_COLUMNS

/datum/component/storage/concrete/grid/food/cooking/grill
	screen_max_rows = 3
	screen_max_columns = 2
	insert_verb = "lay"
	insert_preposition = "on"

/datum/component/storage/concrete/grid/food/cooking/oven
	screen_max_rows = 2
	screen_max_columns = 3
	insert_verb = "slide"
	insert_preposition = "in"

/datum/component/storage/concrete/grid/food/cooking/pot
	screen_max_rows = 3
	screen_max_columns = 3
	insert_verb = "put"
	insert_preposition = "in"
