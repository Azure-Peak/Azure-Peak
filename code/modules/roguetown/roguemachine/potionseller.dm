#define POTION_VIAL "vials"
#define POTION_BOTTLE "bottles"

/obj/structure/roguemachine/potionseller
	name = "POTION SELLER"
	desc = "The stomach of this thing can been stuffed with fluids for you to buy. Its strongest potions might be too much for you to handle."
	icon = 'icons/roguetown/misc/machines.dmi'
	icon_state = "streetvendor1"
	density = TRUE
	blade_dulling = DULLING_BASH
	integrity_failure = 0.1
	max_integrity = 0
	debris = list(/obj/item/grown/log/tree/small, /obj/item/roguegear, /obj/item/natural/glass)
	anchored = TRUE
	layer = BELOW_OBJ_LAYER
	var/list/held_items = list()
	var/locked = TRUE
	var/budget = 0
	var/wgain = 0
	var/is_crafted = FALSE
	var/keycontrol = "apothecary" // Yep I am defaulting it to Apothecary to avoid confusion with default key being merchant
	var/max_storage_amount = 5000
	var/vials_held = 10
	var/bottles_held = 5
	var/dispensing_bottle_type = POTION_VIAL

/obj/structure/roguemachine/potionseller/crafted
	is_crafted = TRUE
	max_integrity = 100

/obj/structure/roguemachine/potionseller/examine(mob/user)
	. = ..()
	. += span_smallnotice("Can be unlocked with a [keycontrol] key.")
	. += span_smallnotice("You can add reagents and alchemical vials to this machine by interacting with it while unlocked.")
	. += span_smallnotice("Right-click to bulk-load all nearby containers.")

// For university mage
/obj/structure/roguemachine/potionseller/university
	keycontrol = "university"

/obj/structure/roguemachine/potionseller/Initialize(mapload)
	. = ..()
	if(!reagents)
		create_reagents(max_storage_amount)
		reagents.flags |= NO_REACT
		reagents.flags &= ~OPENCONTAINER
	if(is_crafted) // spawn a key
		var/obj/item/roguekey/key = new /obj/item/roguekey/physician(get_turf(src))
		key.lockid = "random_potion_peddler_id_[rand(1,999)]" // I know, not foolproof
		key.name = "potion seller key"
		keycontrol = key.lockid
	update_icon()

/obj/structure/roguemachine/potionseller/Destroy()
	if(reagents)
		qdel(reagents)
		reagents = null
	if(budget > 0)
		var/turf/T = get_turf(src)
		budget2change(budget, custom_turf = T)
		budget = 0
	set_light(0)
	return ..()

/obj/structure/roguemachine/potionseller/proc/insert(obj/item/P, mob/living/user)
	if(!istype(P, /obj/item/reagent_containers/glass))
		to_chat(user, span_warning("Not a valid container."))
		return

	var/obj/item/reagent_containers/B = P

	if(istype(B, /obj/item/reagent_containers/glass/bottle))
		if(!B.reagents.total_volume)
			if(B.type == /obj/item/reagent_containers/glass/bottle/alchemical)
				to_chat(user, span_smallnotice("I add \the [P] to the vial receptacle."))
				vials_held++

			else if(B.type == /obj/item/reagent_containers/glass/bottle || /obj/item/reagent_containers/glass/bottle/rogue)
				to_chat(user, span_smallnotice("I add \the [P] to the bottle receptacle."))
				bottles_held++

			else
				to_chat(user, span_warning("This container isn't accepted by the machine's receptacle."))
				return
			qdel(B)
			playsound(loc, 'sound/misc/machinevomit.ogg', 100, TRUE, -1)
			return attack_hand(user)
	if(!B.reagents.total_volume)
		to_chat(user, span_warning("Nothing to add."))
		return

	if(reagents.maximum_volume < B.reagents.total_volume + reagents.total_volume)
		to_chat(user, span_warning("Machine is filled to the lid."))
		return

	for(var/datum/reagent/to_add in B.reagents.reagent_list)
		var/already_exists = FALSE
		if(length(reagents.reagent_list))
			for(var/datum/reagent/existing in reagents.reagent_list)
				if(existing.type == to_add.type)
					already_exists = TRUE
					break
		if(!already_exists)
			held_items[to_add.type] = list()
			held_items[to_add.type]["NAME"] = to_add.name
			held_items[to_add.type]["PRICE"] = 0
		B.reagents.trans_to(src, B.reagents.total_volume, transfered_by = user)
		playsound(loc, 'sound/misc/machinevomit.ogg', 100, TRUE, -1)
		return attack_hand(user)

/obj/structure/roguemachine/potionseller/proc/bulk_insert(obj/item/P, mob/living/user)
	if(!istype(P, /obj/item/reagent_containers/glass))
		return FALSE

	var/obj/item/reagent_containers/B = P

	if(istype(B, /obj/item/reagent_containers/glass/bottle))
		if(!B.reagents.total_volume)
			if(B.type == /obj/item/reagent_containers/glass/bottle/alchemical)
				vials_held++
			else if(B.type == /obj/item/reagent_containers/glass/bottle || istype(B, /obj/item/reagent_containers/glass/bottle/rogue))
				bottles_held++
			else
				return FALSE
			qdel(B)
			return TRUE

	if(!B.reagents.total_volume)
		return FALSE

	if(reagents.maximum_volume < B.reagents.total_volume + reagents.total_volume)
		return FALSE

	for(var/datum/reagent/to_add in B.reagents.reagent_list)
		var/already_exists = FALSE
		if(length(reagents.reagent_list))
			for(var/datum/reagent/existing in reagents.reagent_list)
				if(existing.type == to_add.type)
					already_exists = TRUE
					break
		if(!already_exists)
			held_items[to_add.type] = list()
			held_items[to_add.type]["NAME"] = to_add.name
			held_items[to_add.type]["PRICE"] = 0
	B.reagents.trans_to(src, B.reagents.total_volume, transfered_by = user)
	if(istype(B, /obj/item/reagent_containers/glass/bottle/alchemical))
		vials_held++
		qdel(B)
	else if(istype(B, /obj/item/reagent_containers/glass/bottle))
		bottles_held++
		qdel(B)
	return TRUE

/obj/structure/roguemachine/potionseller/attackby(obj/item/P, mob/user, params)
	if(istype(P, /obj/item/roguecoin/aalloy))
		return
	if(istype(P, /obj/item/roguecoin/inqcoin))
		return
	if(istype(P, /obj/item/roguecoin))
		budget += P.get_real_price()
		qdel(P)
		update_icon()
		playsound(loc, 'sound/misc/machinevomit.ogg', 100, TRUE, -1)
		return attack_hand(user)

	if(istype(P, /obj/item/roguekey))
		var/obj/item/roguekey/K = P
		if(K.lockid == keycontrol)
			locked = !locked
			playsound(loc, 'sound/misc/beep.ogg', 100, FALSE, -1)
			update_icon()
			return attack_hand(user)
		else
			to_chat(user, span_warning("Wrong key."))
			return

	if(istype(P, /obj/item/storage/keyring))
		var/obj/item/storage/keyring/K = P
		for(var/obj/item/roguekey/KE in K)
			if(KE.lockid == keycontrol)
				locked = !locked
				playsound(loc, 'sound/misc/beep.ogg', 100, FALSE, -1)
				update_icon()
				return attack_hand(user)

	if(istype(P, /obj/item/reagent_containers))
		if(!locked)
			insert(P, user)
		else
			to_chat(user, span_warning("The vendor is locked!"))
			return

	..()

/obj/structure/roguemachine/potionseller/attack_right(mob/user, list/modifiers)
	if(locked)
		to_chat(user, span_warning("The vendor is locked!"))
		return
	if(!ishuman(user))
		return
	if(!user.Adjacent(src))
		return
	var/count = 0
	for(var/obj/item/I in get_turf(src))
		if(bulk_insert(I, user))
			count++
	for(var/direction in list(NORTH, SOUTH))
		var/turf/T = get_step(src, direction)
		for(var/obj/item/I in T)
			if(bulk_insert(I, user))
				count++
	if(count > 0)
		say("Bulk loading complete. [count] container\s processed.")
		playsound(loc, 'sound/misc/hiss.ogg', 100, FALSE, -1)
		playsound(loc, 'sound/misc/machinevomit.ogg', 100, TRUE, -1)
		attack_hand(user)

/obj/structure/roguemachine/potionseller/proc/dispense(mob/living/user, reagent_type, quantity, price = 0)
	if(!user || !ismob(user) || !user.Adjacent(src))
		return

	if(!reagent_type)
		to_chat(user, span_warning("No reagent selected."))
		return

	quantity = round(quantity)
	if(quantity <= 0)
		to_chat(user, span_warning("The machine cannot pour such a small amount!"))
		return

	if(vials_held <= 0)
		say("I AM ALL OUT OF VIALS, TRAVELER")
		return

	var/current_amount = reagents.get_reagent_amount(reagent_type)
	if(current_amount <= 0)
		return

	if(quantity <= 0)
		return

	// Create the vial
	var/obj/item/reagent_containers/glass/bottle/B = null
	if(dispensing_bottle_type == POTION_BOTTLE)
		if(bottles_held <= 0)
			say("I AM ALL OUT OF BOTTLES")
			return
		B = new /obj/item/reagent_containers/glass/bottle(src.loc)
		bottles_held--
	else
		if(vials_held <= 0)
			say("I AM ALL OUT OF VIALS")
			return
		B = new /obj/item/reagent_containers/glass/bottle/alchemical(src.loc)
		vials_held--

	// Handle strange edge case
	if(!B)
		to_chat(user, span_warning("Nothing falls out! Something's broken!"))

	if(quantity > B.volume)
		quantity = B.volume
	if(quantity > current_amount)
		quantity = current_amount

	B.reagents.add_reagent(reagent_type, quantity)

	playsound(loc, 'sound/misc/potionseller.ogg', 100, TRUE, -1)

	reagents.remove_reagent(reagent_type, quantity, FALSE)
	if(current_amount - quantity <= 0)
		reagents.del_reagent(reagent_type)
		held_items -= reagent_type
		update_icon()

	user.put_in_hands(B)

	// Second price check to make sure machine doesn't overcharge
	var/capped_price = price * quantity
	if(capped_price > 0)
		budget -= capped_price
		wgain += capped_price
		record_round_statistic(STATS_PEDDLER_REVENUE, capped_price)

	return TRUE

/obj/structure/roguemachine/potionseller/proc/press_button(mob/living/user)
	user.changeNext_move(CLICK_CD_INTENTCAP)
	playsound(loc, 'sound/misc/beep.ogg', 100, FALSE, -1)

/obj/structure/roguemachine/potionseller/attack_hand(mob/living/user)
	. = ..()
	if(.)
		return
	press_button(user)

/obj/structure/roguemachine/potionseller/ui_state(mob/user)
	return GLOB.human_adjacent_state

/obj/structure/roguemachine/potionseller/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "PotionSeller", "Potion Seller, First Iteration")
		ui.open()

/obj/structure/roguemachine/potionseller/ui_data(mob/user)
	var/list/data = list()
	var/canread = user.can_read(src, TRUE)
	data["can_read"] = canread ? TRUE : FALSE
	data["locked"] = locked
	data["money"] = locked ? budget : wgain
	if(canread)
		data["bottle_type"] = dispensing_bottle_type
		data["vials"] = vials_held
		data["bottles"] = bottles_held

	var/list/wares = list()
	for(var/I in held_items)
		var/price = held_items[I]["PRICE"] || 0
		var/volume = reagents.get_reagent_amount(I)
		if(volume < 1)
			continue
		if(!held_items[I]["NAME"])
			held_items[I]["NAME"] = "thing"
		var/namer = held_items[I]["NAME"]
		var/list/ware = list("ref" = "[I]")
		if(canread)
			ware["name"] = UNLINT(html_decode(namer))
			ware["volume"] = volume
			ware["unit"] = UNIT_FORM_STRING(volume)
			ware["price"] = price
		else
			ware["name"] = starred_text(namer)
			if(locked)
				ware["price_text"] = starred_text(price ? "[price] per dram" : "FREE")
				ware["free"] = price ? FALSE : TRUE
			else
				ware["price"] = price
		wares += list(ware)
	data["wares"] = wares
	data["empty"] = length(held_items) ? FALSE : TRUE
	return data

/obj/structure/roguemachine/potionseller/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	var/mob/living/carbon/human/user = usr
	if(!istype(user) || !user.canUseTopic(src, BE_CLOSE))
		return

	var/reagent_type
	if(action in list("buy", "retrieve", "setname", "setprice"))
		reagent_type = text2path(params["ref"])
		if(!reagent_type || !held_items[reagent_type])
			return TRUE

	switch(action)
		if("buy")
			if(!locked)
				return TRUE
			var/price = held_items[reagent_type]["PRICE"]
			if(reagents.get_reagent_amount(reagent_type) <= 0)
				return TRUE

			var/title = UNLINT(html_decode("\The [held_items[reagent_type]["NAME"]]"))
			var/quantity
			if(price > 0)
				var/budget_vol = max(0, round(budget / price))
				if(budget_vol <= 0)
					say("MY POTIONS ARE TOO EXPENSIVE FOR YOU, TRAVELER")
					return TRUE
				quantity = tgui_input_number(user, "How many drams to buy (can afford up to [budget_vol])?", title)
			else
				quantity = tgui_input_number(user, "How many drams to pour?", title)

			if(!isnum(quantity) || QDELETED(src) || QDELETED(user) || !user.canUseTopic(src, BE_CLOSE) || !locked)
				return TRUE
			if(!held_items[reagent_type] || held_items[reagent_type]["PRICE"] != price)
				return TRUE

			var/total_price = price * quantity
			if(total_price > budget && price > 0)
				say("MY POTIONS ARE TOO EXPENSIVE FOR YOU, TRAVELER")
				return TRUE

			if(!dispense(user, reagent_type, quantity, price))
				return TRUE

		if("retrieve")
			if(locked)
				return TRUE
			var/quantity = tgui_input_number(user, "How many drams to pour?", UNLINT(html_decode("\The [held_items[reagent_type]["NAME"]]")))
			if(!isnum(quantity) || QDELETED(src) || QDELETED(user) || !user.canUseTopic(src, BE_CLOSE) || locked)
				return TRUE
			if(!held_items[reagent_type])
				return TRUE

			quantity = round(quantity)
			if(quantity <= 0 || !dispense(user, reagent_type, quantity))
				return TRUE

		if("change")
			if(!locked)
				return TRUE
			if(budget > 0)
				budget = refund_pouch(budget, user)

		if("withdrawgain")
			if(locked)
				return TRUE
			if(wgain > 0)
				budget2change(wgain, user)
				wgain = 0

		if("remove_vial")
			if(locked)
				return TRUE
			if(vials_held <= 0)
				to_chat(user, span_warning("No vials left to remove."))
				return TRUE
			var/obj/item/reagent_containers/glass/bottle/alchemical/B = new /obj/item/reagent_containers/glass/bottle/alchemical(src.loc)
			user.put_in_hands(B)
			vials_held--

		if("remove_bottle")
			if(locked)
				return TRUE
			if(bottles_held <= 0)
				to_chat(user, span_warning("No bottles left to remove."))
				return TRUE
			var/obj/item/reagent_containers/glass/bottle/B = new /obj/item/reagent_containers/glass/bottle(src.loc)
			user.put_in_hands(B)
			bottles_held--

		if("set_bottle_type")
			if(params["type"] != POTION_VIAL && params["type"] != POTION_BOTTLE)
				return TRUE
			dispensing_bottle_type = params["type"]

		if("setname")
			if(locked)
				return TRUE
			var/newname = tgui_input_text(user, "Set a new name for this potion", name, UNLINT(html_decode(held_items[reagent_type]["NAME"])), encode = FALSE)
			if(QDELETED(src) || QDELETED(user) || !user.canUseTopic(src, BE_CLOSE) || locked || !held_items[reagent_type])
				return TRUE
			if(newname)
				held_items[reagent_type]["NAME"] = sanitize(newname)

		if("setprice")
			if(locked)
				return TRUE
			var/newprice = tgui_input_number(user, "Set a new price for this potion per dram (0 is free)", name, held_items[reagent_type]["PRICE"], round_value = FALSE)
			if(!isnum(newprice) || QDELETED(src) || QDELETED(user) || !user.canUseTopic(src, BE_CLOSE) || locked || !held_items[reagent_type])
				return TRUE
			if(newprice <= 0)
				held_items[reagent_type]["PRICE"] = 0
			else if(newprice >= 0.1)
				held_items[reagent_type]["PRICE"] = round(newprice, 0.1)

		else
			return

	press_button(user)
	return TRUE

/obj/structure/roguemachine/potionseller/obj_break(damage_flag)
	..()
	held_items = list()
	reagents.clear_reagents()
	if(budget > 0)
		var/turf/T = get_turf(src)
		budget2change(budget, custom_turf = T)
		budget = 0
	set_light(0)
	update_icon()
	icon_state = "streetvendor0"

/obj/structure/roguemachine/potionseller/update_icon()
	cut_overlays()
	if(obj_broken)
		set_light(0)
		return
	if(!locked)
		icon_state = "streetvendor0"
		return
	else
		icon_state = "streetvendor1"
	if(held_items.len)
		set_light(1, 1, 1, l_color = "#1b7bf1")
		add_overlay(mutable_appearance(icon, "vendor-gen"))

#undef POTION_BOTTLE
#undef POTION_VIAL
