/obj/item/storage/belt/rogue/pouch
	name = "pouch"
	desc = "A small sack with a drawstring that allows it to be worn around the neck. Or at the hips, provided you have a belt."
	icon = 'icons/roguetown/clothing/object/storage.dmi'
	mob_overlay_icon = null
	icon_state = "pouch"
	item_state = "pouch"
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_NECK|ITEM_SLOT_CLOAK
	w_class = WEIGHT_CLASS_NORMAL
	attack_verb = list("whips", "lashes")
	max_integrity = 300
	equip_sound = 'sound/blank.ogg'
	content_overlays = FALSE
	bloody_icon_state = "bodyblood"
	sewrepair = TRUE
	resistance_flags = FIRE_PROOF
	experimental_inhand = TRUE
	experimental_onhip = TRUE
	grid_height = 64
	grid_width = 32
	component_type = /datum/component/storage/concrete/roguetown/coin_pouch

/obj/item/storage/belt/rogue/pouch/Initialize(mapload)
	. = ..()
	update_icon_state()

/obj/item/storage/belt/rogue/pouch/update_icon_state()
	. = ..()
	switch(initial(icon_state))
		if("pouch")
			icon_state = length(contents) ? "pouch" : "pouch_e"
		if("clothpouch")
			icon_state = length(contents) ? "clothpouch" : "clothpouch_e"
		if("pouch_merchant")
			icon_state = length(contents) ? "pouch_merchant" : "pouch_merchant_e"

/obj/item/storage/belt/rogue/pouch/Entered(atom/movable/arrived, atom/old_loc)
	. = ..()
	update_icon_state()

/obj/item/storage/belt/rogue/pouch/Exited(atom/movable/gone, direction)
	. = ..()
	update_icon_state()

/obj/item/storage/belt/rogue/pouch/afterattack(atom/target, mob/user, proximity_flag, click_parameters)
	. = ..()
	if(!proximity_flag)
		return

	if(!istype(target, /obj/item/roguecoin))
		return

	var/obj/item/roguecoin/target_coin = target

	if(QDELETED(target_coin) || target_coin.quantity <= 0) // Verify target coin still exists and has a valid quantity
		return

	var/datum/component/storage/storage_comp = GetComponent(/datum/component/storage)
	if(!storage_comp)
		return

	if(target_coin.loc == storage_comp.real_location())
		return

	var/original_target_quantity = target_coin.quantity	// Store original quantity for verification
	var/coins_to_collect = original_target_quantity

	// First, try to find existing coin stacks of the same type that aren't full
	for(var/obj/item/roguecoin/pouch_coin in storage_comp.contents())
		// Skip if not the same type of coin
		if(pouch_coin.base_type != target_coin.base_type)
			continue

		// Skip if this stack is already full
		if(pouch_coin.quantity >= 20)
			continue

		var/space_available = 20 - pouch_coin.quantity // Calculate how many coins we can add to this stack
		var/coins_to_add = min(coins_to_collect, space_available)

		// Merge coins into the existing stack
		pouch_coin.set_quantity(pouch_coin.quantity + coins_to_add)
		coins_to_collect -= coins_to_add

		if(coins_to_collect <= 0) // If we've collected all coins, break out
			break

	while(coins_to_collect > 0) // If we still have coins to collect, try to create new stacks in the pouch
		var/obj/item/roguecoin/new_coin = new target_coin.type() // Create a new coin stack to insert into the pouch
		var/coins_for_new_stack = min(coins_to_collect, 20)
		new_coin.set_quantity(coins_for_new_stack)
		new_coin.heads_tails = target_coin.heads_tails

		// Try to insert the new coin into storage
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, new_coin, null, TRUE, TRUE))
			// Storage is full or can't accept the item, clean up and stop
			qdel(new_coin)
			break

		coins_to_collect -= coins_for_new_stack // Successfully added, reduce coins to collect

	// Calculate how many coins were actually collected
	var/coins_collected = original_target_quantity - coins_to_collect

	// If we collected some coins, update the target
	if(coins_collected > 0)
		target_coin.set_quantity(coins_to_collect)

		// If target is now empty, delete it
		if(target_coin.quantity <= 0)
			to_chat(user, span_notice("I collect [coins_collected] coin[coins_collected > 1 ? "s" : ""] into [src]."))
			qdel(target_coin)
		else
			to_chat(user, span_notice("I collect [coins_collected] coin[coins_collected > 1 ? "s" : ""] into [src]. [coins_to_collect] coin[coins_to_collect > 1 ? "s" : ""] remain[coins_to_collect == 1 ? "s" : ""]."))

		playsound(loc, 'sound/foley/coins1.ogg', 100, TRUE, -2)
	else
		// No coins were collected (storage full)
		to_chat(user, span_warning("[src] is too full to collect any more coins!"))

//Special pouch for merchants / stewards, holds a lot of coin stacks but nothing else.
/obj/item/storage/belt/rogue/pouch/merchant
	name = "merchant pouch"
	desc = "A small sack with a drawstring that allows it to be worn around the neck. Or at the hips, provided you have a belt. Specifically constructed by the Guild to carry mammon efficiently; and nothing else."
	icon_state = "pouch_merchant"
	item_state = "pouch_merchant"
	sellprice = 50
	grid_height = 64
	grid_width = 32
	component_type = /datum/component/storage/concrete/roguetown/coin_pouch/merchant

/obj/item/storage/belt/rogue/pouch/merchant/coins/Initialize(mapload) //Same as coins/rich
	. = ..()
	var/obj/item/roguecoin/silver/pile/H = new(loc)
	if(istype(H))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			qdel(H)
	H = new(loc)
	if(istype(H))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			qdel(H)
	if(prob(50))
		H = new(loc)
		if(istype(H))
			if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
				qdel(H)

/obj/item/storage/belt/rogue/pouch/cloth
	name = "cloth pouch"
	desc = "Usually used for holding small amount of coins."
	icon_state = "clothpouch"
	component_type = /datum/component/storage/concrete/roguetown/coin_pouch/cloth

/obj/item/storage/belt/rogue/pouch/coins
	preload = TRUE

/obj/item/storage/belt/rogue/pouch/coins/PopulateContents()
	for(var/path in populate_contents)
		var/obj/item/new_item = SSwardrobe.provide_type(path, loc)
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, new_item, null, TRUE, TRUE))
			new_item.inventory_flip(null, TRUE)
			if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, new_item, null, TRUE, TRUE))

				SSwardrobe.recycle_object(new_item)

/obj/item/storage/belt/rogue/pouch/coins/get_types_to_preload()
	var/list/to_preload = list()
	to_preload += /obj/item/roguecoin/copper/pile
	return to_preload

/obj/item/storage/belt/rogue/pouch/coins/mid/get_types_to_preload()
	var/list/to_preload = list()
	to_preload += /obj/item/roguecoin/silver/pile
	return to_preload

/obj/item/storage/belt/rogue/pouch/coins/mid/PopulateContents()
	. = ..()
	var/obj/item/roguecoin/silver/pile/H = SSwardrobe.provide_type(/obj/item/roguecoin/silver/pile, loc)
	if(istype(H))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			SSwardrobe.recycle_object(H)
	var/obj/item/roguecoin/copper/pile/C = SSwardrobe.provide_type(/obj/item/roguecoin/copper/pile, loc)
	if(istype(C))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, C, null, TRUE, TRUE))
			SSwardrobe.recycle_object(C)

/obj/item/storage/belt/rogue/pouch/coins/poor/get_types_to_preload()
	var/list/to_preload = list()
	to_preload += /obj/item/roguecoin/copper/pile
	return to_preload

/obj/item/storage/belt/rogue/pouch/coins/poor/PopulateContents()
	. = ..()
	var/obj/item/roguecoin/copper/pile/H = SSwardrobe.provide_type(/obj/item/roguecoin/copper/pile, loc)
	if(istype(H))
		if(H.quantity < 10)
			H.set_quantity(10)
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			SSwardrobe.recycle_object(H)
	if(prob(50))
		H = SSwardrobe.provide_type(/obj/item/roguecoin/copper/pile, loc)
		if(istype(H))
			if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
				SSwardrobe.recycle_object(H)

/obj/item/storage/belt/rogue/pouch/coins/rich/get_types_to_preload()
	var/list/to_preload = list()
	to_preload += /obj/item/roguecoin/silver/pile
	return to_preload

/obj/item/storage/belt/rogue/pouch/coins/rich/PopulateContents()
	. = ..()
	var/obj/item/roguecoin/silver/pile/H = SSwardrobe.provide_type(/obj/item/roguecoin/silver/pile, loc)
	if(istype(H))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			SSwardrobe.recycle_object(H)
	H = SSwardrobe.provide_type(/obj/item/roguecoin/silver/pile, loc)
	if(istype(H))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			SSwardrobe.recycle_object(H)
	if(prob(50))
		H = SSwardrobe.provide_type(/obj/item/roguecoin/silver/pile, loc)
		if(istype(H))
			if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
				SSwardrobe.recycle_object(H)

/obj/item/storage/belt/rogue/pouch/coins/veryrich/get_types_to_preload()
	var/list/to_preload = list()
	to_preload += /obj/item/roguecoin/gold/pile
	return to_preload

/obj/item/storage/belt/rogue/pouch/coins/veryrich/PopulateContents()
	. = ..()
	var/obj/item/roguecoin/gold/pile/H = SSwardrobe.provide_type(/obj/item/roguecoin/gold/pile, loc)
	if(istype(H))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			SSwardrobe.recycle_object(H)
	H = SSwardrobe.provide_type(/obj/item/roguecoin/gold/pile, loc)
	if(istype(H))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			SSwardrobe.recycle_object(H)
	if(prob(50))
		H = SSwardrobe.provide_type(/obj/item/roguecoin/gold/pile, loc)
		if(istype(H))
			if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
				SSwardrobe.recycle_object(H)

/obj/item/storage/belt/rogue/pouch/coins/aspirantpouch/get_types_to_preload()
	var/list/to_preload = list()
	to_preload += /obj/item/roguecoin/gold/aspirantpile
	return to_preload

/obj/item/storage/belt/rogue/pouch/coins/aspirantpouch/PopulateContents()
	. = ..()
	var/obj/item/roguecoin/gold/aspirantpile/H = SSwardrobe.provide_type(/obj/item/roguecoin/gold/aspirantpile, loc)
	if(istype(H))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			SSwardrobe.recycle_object(H)

/obj/item/storage/belt/rogue/pouch/coins/bigandfat/get_types_to_preload()
	var/list/to_preload = list()
	to_preload += /obj/item/roguecoin/gold/aspirantpile
	return to_preload

/obj/item/storage/belt/rogue/pouch/coins/bigandfat/PopulateContents()
	. = ..()
	for(var/i in 1 to 4)
		var/obj/item/roguecoin/gold/aspirantpile/H = SSwardrobe.provide_type(/obj/item/roguecoin/gold/aspirantpile, loc)
		if(istype(H))
			if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
				SSwardrobe.recycle_object(H)
				break

/obj/item/storage/belt/rogue/pouch/coins/virtuepouch/get_types_to_preload()
	var/list/to_preload = list()
	to_preload += /obj/item/roguecoin/gold/virtuepile
	return to_preload

/obj/item/storage/belt/rogue/pouch/coins/virtuepouch/PopulateContents()
	. = ..()
	var/obj/item/roguecoin/gold/virtuepile/H = SSwardrobe.provide_type(/obj/item/roguecoin/gold/virtuepile, loc)
	if(istype(H))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			SSwardrobe.recycle_object(H)

/obj/item/storage/belt/rogue/pouch/coins/readyuppouch/get_types_to_preload()
	var/list/to_preload = list()
	to_preload += /obj/item/roguecoin/silver/pile/readyuppile
	return to_preload

/obj/item/storage/belt/rogue/pouch/coins/readyuppouch/PopulateContents()
	. = ..()
	var/obj/item/roguecoin/silver/pile/readyuppile/H = SSwardrobe.provide_type(/obj/item/roguecoin/silver/pile/readyuppile, loc)
	if(istype(H))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, H, null, TRUE, TRUE))
			SSwardrobe.recycle_object(H)

/obj/item/storage/belt/rogue/pouch/coins/aalloy

/obj/item/storage/belt/rogue/pouch/coins/aalloy/get_types_to_preload()
	var/list/to_preload = list()
	to_preload += /obj/item/roguecoin/aalloy/pile
	return to_preload

/obj/item/storage/belt/rogue/pouch/coins/aalloy/PopulateContents()
	. = ..()
	var/obj/item/roguecoin/aalloy/pile/A = SSwardrobe.provide_type(/obj/item/roguecoin/aalloy/pile, loc)
	if(istype(A))
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, A, null, TRUE, TRUE))
			SSwardrobe.recycle_object(A)

/obj/item/storage/belt/rogue/pouch/coins/aalloy/mid

/obj/item/storage/belt/rogue/pouch/coins/aalloy/mid/get_types_to_preload()
	var/list/to_preload = list()
	to_preload += /obj/item/roguecoin/aalloy/pile
	return to_preload

/obj/item/storage/belt/rogue/pouch/coins/aalloy/mid/PopulateContents()
	. = ..()
	for(var/i in 1 to 2) //hilarious
		var/obj/item/roguecoin/aalloy/pile/A = SSwardrobe.provide_type(/obj/item/roguecoin/aalloy/pile, loc)
		if(istype(A))
			if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, A, null, TRUE, TRUE))
				SSwardrobe.recycle_object(A)

/obj/item/storage/belt/rogue/pouch/coins/aalloy/rich

/obj/item/storage/belt/rogue/pouch/coins/aalloy/rich/get_types_to_preload()
	var/list/to_preload = list()
	to_preload += /obj/item/roguecoin/aalloy/pile
	return to_preload

/obj/item/storage/belt/rogue/pouch/coins/aalloy/rich/PopulateContents()
	. = ..()
	for(var/i in 1 to 3) //hilarious
		var/obj/item/roguecoin/aalloy/pile/A = SSwardrobe.provide_type(/obj/item/roguecoin/aalloy/pile, loc)
		if(istype(A))
			if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, A, null, TRUE, TRUE))
				SSwardrobe.recycle_object(A)

/obj/item/storage/belt/rogue/pouch/food/PopulateContents()
	new /obj/item/reagent_containers/food/snacks/rogue/crackerscooked(src)

/obj/item/storage/belt/rogue/pouch/healing
	populate_contents = list(
	/obj/item/reagent_containers/glass/bottle/alchemical/healthpot,
	/obj/item/reagent_containers/glass/bottle/alchemical/healthpot,
	/obj/item/reagent_containers/glass/bottle/alchemical/water,
	/obj/item/needle
	)

/obj/item/storage/belt/rogue/pouch/alchemy
	populate_contents = list(
	/obj/item/reagent_containers/glass/bottle/alchemical,
	/obj/item/reagent_containers/glass/bottle/alchemical,
	/obj/item/reagent_containers/glass/bottle/alchemical,
	/obj/item/needle
	)

/obj/item/storage/belt/rogue/pouch/zigarrete
	name = "zig box"
	desc = "Used to hold someone's zigs and flints."
	icon_state = "smokebox"
	item_state = "smokebox"
	component_type = /datum/component/storage/concrete/roguetown/zig_box
	dropshrink = 0.5

/obj/item/storage/belt/rogue/pouch/zigarrete/nicotine
	populate_contents = list(
	/obj/item/clothing/mask/cigarette/rollie/nicotine,
	/obj/item/clothing/mask/cigarette/rollie/nicotine,
	/obj/item/clothing/mask/cigarette/rollie/nicotine,
	/obj/item/clothing/mask/cigarette/rollie/nicotine,
	/obj/item/clothing/mask/cigarette/rollie/nicotine,
	/obj/item/clothing/mask/cigarette/rollie/nicotine
	)

/obj/item/storage/belt/rogue/pouch/zigarrete/cannabis
	populate_contents = list(
	/obj/item/clothing/mask/cigarette/rollie/cannabis,
	/obj/item/clothing/mask/cigarette/rollie/cannabis,
	/obj/item/clothing/mask/cigarette/rollie/cannabis,
	/obj/item/clothing/mask/cigarette/rollie/cannabis,
	/obj/item/clothing/mask/cigarette/rollie/cannabis,
	/obj/item/clothing/mask/cigarette/rollie/cannabis
	)

/obj/item/storage/belt/rogue/pouch/triumphlunch
	name = "pouched luncheon"
	desc = "A pouch that's been packed for a particularly peckish pilgrim. </br>'I wonder what's for dinner.. !'"
	populate_contents = list(
	/obj/item/reagent_containers/food/snacks/rogue/cheddarwedge,
	/obj/item/reagent_containers/food/snacks/rogue/handpie/meat,
	/obj/item/reagent_containers/glass/bottle/rogue/triumphbeer,
	)

/obj/item/storage/belt/rogue/pouch/bombs

	populate_contents = list(
	/obj/item/explosive/fused/bottle,
	/obj/item/explosive/fused/bottle,
	/obj/item/explosive/fused/bottle
	)

/obj/item/storage/belt/rogue/pouch/tailorscrap
	name = "pouch of tailorscrap"
	desc = "A pouch of iron scrap pieces, perfect for reinforcing leather equipment. Now, where'd you place that hammer.. ?"
	populate_contents = list(
	/obj/item/scrap,
	/obj/item/scrap,
	/obj/item/scrap,
	/obj/item/scrap,
	)
