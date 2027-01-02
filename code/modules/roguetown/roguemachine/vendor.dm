/obj/structure/roguemachine/vendor
	name = "PEDDLER"
	desc = "A half-alive magitech vending machine. The stomach of this thing can be stuffed with fun things to buy. Be mindful, however; for while its favorite snack is coinage, the limits of \
	its diet is set by another."
	icon = 'icons/roguetown/misc/machines.dmi'
	icon_state = "streetvendor1"
	density = TRUE
	blade_dulling = DULLING_BASH
	integrity_failure = 0.1
	max_integrity = 0
	anchored = TRUE
	layer = BELOW_OBJ_LAYER
	var/list/held_items = list()
	var/locked = TRUE
	var/budget = 0
	var/wgain = 0
	var/keycontrol = "merchant"
	var/next_hawk = 0
	var/will_hawk = TRUE
	var/max_items = 30

/obj/structure/roguemachine/vendor/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Owners of the storefront's PEDDLER can unlock it. They can then restock wares and vend whatever coinage might've been earned from completed sales.")
	. += span_info("Left-clicking a PEDDLER with an open hand allows you to browse and purchase its wares. Click on the 'Stored Mammon' option to retrieve any coinage or change left behind.")

/obj/structure/roguemachine/vendor/proc/get_group_items(param)
	// Accepts either:
	// - an object/ref (e.g. REF(rep) from attack_hand links), or
	// - a key string in the form "type_name"
	// Returns a list of held_items keys (actual obj/item refs) that match the group.

	var/obj/item/rep
	// try to resolve param to a held item first (safe for REF strings)
	if(param)
		rep = locate(param) in held_items
	// if param was already an object
	if(!rep && istype(param, /obj/item))
		rep = param

	var/key
	if(rep)
		var/namer = held_items[rep]["NAME"] || rep.name
		key = "[rep.type]_[namer]"
	else
		key = param

	var/list/matches = list()
	for(var/obj/item/O in held_items)
		var/oname = held_items[O]["NAME"] || O.name
		if("[O.type]_[oname]" == key)
			matches += O

	return matches

/obj/structure/roguemachine/vendor/proc/insert(obj/item/P, mob/living/user)
	if(P.w_class <= WEIGHT_CLASS_BULKY)
		if(held_items.len < max_items)
			var/price_to_set = 0

			for(var/obj/item/I in held_items)
				if(I.name == P.name)
					price_to_set = held_items[I]["PRICE"]
					break

			held_items[P] = list()
			held_items[P]["NAME"] = P.name
			held_items[P]["PRICE"] = price_to_set

			P.forceMove(src)
			playsound(loc, 'sound/misc/machinevomit.ogg', 100, TRUE, -1)
			return attack_hand(user)
		else
			to_chat(user, span_warning("Full."))
			return

/obj/structure/roguemachine/vendor/attackby(obj/item/P, mob/user, params)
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
			if(!locked)
				insert(P, user)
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
	if(!locked)
		insert(P, user)
	..()

/obj/structure/roguemachine
	var/list/starred_texts

/obj/structure/roguemachine/proc/starred_text(text)
	LAZYINITLIST(starred_texts)
	if(!starred_texts[text])
		starred_texts[text] = UNLINT(html_decode(stars(text)))
	return starred_texts[text]

/obj/structure/roguemachine/vendor/proc/press_button(mob/living/user)
	user.changeNext_move(CLICK_CD_INTENTCAP)
	playsound(loc, 'sound/misc/beep.ogg', 100, FALSE, -1)

/obj/structure/roguemachine/vendor/attack_hand(mob/living/user)
	. = ..()
	if(.)
		return
	press_button(user)

/obj/structure/roguemachine/vendor/ui_state(mob/user)
	return GLOB.human_adjacent_state

/obj/structure/roguemachine/vendor/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "Peddler", "The Peddler, Third Iteration")
		ui.open()

/obj/structure/roguemachine/vendor/ui_data(mob/user)
	var/list/data = list()
	var/canread = user.can_read(src, TRUE)
	data["can_read"] = canread ? TRUE : FALSE
	data["locked"] = locked
	data["money"] = locked ? budget : wgain

	var/list/groups = list()
	for(var/obj/item/I in held_items)
		var/namer = held_items[I]["NAME"] || "thing"
		var/key = "[I.type]_[namer]"
		if(!groups[key])
			groups[key] = list(
				"ref" = REF(I),
				"name" = canread ? UNLINT(html_decode(namer)) : starred_text(namer),
				"count" = 0,
				"price" = held_items[I]["PRICE"] || 0,
				"icon" = "[I.icon]",
				"icon_state" = I.icon_state,
			)
		groups[key]["count"] += 1

	var/list/wares = list()
	for(var/key in groups)
		wares += list(groups[key])
	data["wares"] = wares
	return data

/obj/structure/roguemachine/vendor/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	var/mob/living/carbon/human/user = usr
	if(!istype(user) || !user.canUseTopic(src, BE_CLOSE))
		return

	switch(action)
		if("buy")
			if(!locked)
				return TRUE
			var/list/matches = get_group_items(params["ref"])
			if(!length(matches))
				return TRUE

			var/obj/item/O = matches[1]
			var/price = held_items[O]["PRICE"] || 0
			if(price > 0)
				if(budget >= price)
					budget -= price
					wgain += price
				else
					say("NO MONEY NO HONEY!")
					return TRUE

			record_round_statistic(STATS_PEDDLER_REVENUE, held_items[O]["PRICE"])
			held_items -= O
			if(!user.put_in_hands(O))
				O.forceMove(get_turf(src))
			update_icon()

		if("retrieve")
			if(locked)
				return TRUE
			var/list/matches = get_group_items(params["ref"])
			if(!length(matches))
				return TRUE

			var/obj/item/O = matches[1]
			held_items -= O
			if(!user.put_in_hands(O))
				O.forceMove(get_turf(src))
			update_icon()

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

		if("setname")
			if(locked)
				return TRUE
			var/list/matches = get_group_items(params["ref"])
			if(!length(matches))
				return TRUE

			var/obj/item/first = matches[1]
			var/prename = held_items[first]["NAME"]
			var/group_key = "[first.type]_[prename || first.name]"
			var/newname = tgui_input_text(user, "Set a new name for this product", name, UNLINT(html_decode(prename)), encode = FALSE)
			if(QDELETED(src) || QDELETED(user) || !user.canUseTopic(src, BE_CLOSE) || locked)
				return TRUE
			if(newname)
				newname = sanitize(newname)
				for(var/obj/item/I in get_group_items(group_key))
					held_items[I]["NAME"] = newname
				update_icon()

		if("setprice")
			if(locked)
				return TRUE
			var/list/matches = get_group_items(params["ref"])
			if(!length(matches))
				return TRUE

			var/obj/item/first = matches[1]
			var/preprice = held_items[first]["PRICE"] || 0
			var/group_key = "[first.type]_[held_items[first]["NAME"] || first.name]"
			var/newprice = tgui_input_number(user, "Set a new price for this product", name, preprice, round_value = FALSE)
			if(QDELETED(src) || QDELETED(user) || !user.canUseTopic(src, BE_CLOSE) || locked)
				return TRUE
			if(isnum(newprice) && newprice >= 0 && !findtext(num2text(newprice), "."))
				for(var/obj/item/I in get_group_items(group_key))
					held_items[I]["PRICE"] = newprice
				update_icon()

		else
			return

	press_button(user)
	return TRUE

/obj/structure/roguemachine/vendor/obj_break(damage_flag)
	..()
	for(var/obj/item/I in held_items)
		I.forceMove(src.loc)
		held_items -= I
	var/turf/T = get_turf(src)
	budget2change(budget, custom_turf = T)
	budget = 0
	set_light(0)
	update_icon()
	icon_state = "streetvendor0"

/obj/structure/roguemachine/vendor/Initialize(mapload)
	. = ..()
	update_icon()
	START_PROCESSING(SSroguemachine, src)

/obj/structure/roguemachine/vendor/update_icon()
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

/obj/structure/roguemachine/vendor/Destroy()
	STOP_PROCESSING(SSroguemachine, src)
	for(var/obj/item/I in held_items)
		I.forceMove(src.loc)
		held_items -= I
	set_light(0)
	return ..()

/obj/structure/roguemachine/vendor/process()
	if(obj_broken)
		return
	if(!will_hawk)
		return
	if(world.time > next_hawk)
		next_hawk = world.time + rand(1 MINUTES, 2 MINUTES)
		if(length(held_items))
			var/obj/item/I = pick(held_items)
			var/namer = held_items[I]["NAME"]
			namer = capitalize(namer)

			if(!findtext(namer, "s", -1)) // doesn't already end with "s"
				for(var/obj/item/O in held_items)
					if(O == I)
						continue
					if(O.type == I.type && (held_items[O]["NAME"]) == held_items[I]["NAME"])
						namer += "s" //add a plural s!
						break

			say("[namer] for sale! [held_items[I]["PRICE"]] mammon!")

/obj/structure/roguemachine/vendor/centcom
	name = "LANDLORD"
	desc = "Give this thing money, and you will immediately buy a neat property in the capital."
	max_integrity = 0
	icon_state = "streetvendor1"
	keycontrol = "dhjlashfdg"
	var/list/cachey = list()

/obj/structure/roguemachine/vendor/centcom/attack_hand(mob/living/user)
	return

/obj/structure/roguemachine/vendor/centcom/ui_interact(mob/user, datum/tgui/ui)
	return

/obj/structure/roguemachine/vendor/centcom/attackby(obj/item/P, mob/user, params)
	if(istype(P, /obj/item/roguecoin))
		if(!cachey[user])
			cachey[user] = list()
		cachey[user]["moneydonate"] += P.get_real_price()
		qdel(P)
		update_icon()
		playsound(loc, 'sound/misc/machinevomit.ogg', 100, TRUE, -1)

		if(cachey[user]["moneydonate"] > 99)
			if(!cachey[user]["trisawarded"])
				cachey[user]["trisawarded"] = 1
				user.adjust_triumphs(1)
				say("[user] has purchased a prole dwelling.")
				playsound(src, 'sound/misc/machinetalk.ogg', 100, FALSE, -1)
		if(cachey[user]["moneydonate"] > 499)
			if(cachey[user]["trisawarded"] < 2)
				cachey[user]["trisawarded"] = 2
				user.adjust_triumphs(1)
				say("[user] has been upgraded to a space in a serf apartment.")
				playsound(src, pick('sound/misc/machinetalk.ogg'), 100, FALSE, -1)
		if(cachey[user]["moneydonate"] > 999)
			if(cachey[user]["trisawarded"] < 3)
				cachey[user]["trisawarded"] = 3
				user.adjust_triumphs(1)
				say("[user] HAS BEEN UPGRADED TO A NOBLE BEDCHAMBER!")
				playsound(src, 'sound/misc/machinelong.ogg', 100, FALSE, -1)

/obj/structure/roguemachine/vendor/inn
	keycontrol = "tavern"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/bathhouse
	keycontrol = "nightmaiden"

/obj/structure/roguemachine/vendor/inn/Initialize(mapload)
	. = ..()

	// Add room keys with a price of 20
	for (var/X in list(/obj/item/roguekey/roomi, /obj/item/roguekey/roomii, /obj/item/roguekey/roomiii, /obj/item/roguekey/roomiv, /obj/item/roguekey/roomv, /obj/item/roguekey/roomvi))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 20

	// Add fancy keys with a price of 100
	for (var/Y in list(/obj/item/storage/keyring/innfancyi, /obj/item/storage/keyring/innfancyii, /obj/item/storage/keyring/innfancyiii, /obj/item/storage/keyring/innfancyiv, /obj/item/storage/keyring/innfancyv))
		var/obj/Q = new Y(src)
		held_items[Q] = list()
		held_items[Q]["NAME"] = Q.name
		held_items[Q]["PRICE"] = 100

	// Add penthouse suite key
	for (var/Z in list(/obj/item/storage/keyring/innhunt))
		var/obj/F = new Z(src)
		held_items[F] = list()
		held_items[F]["NAME"] = F.name
		held_items[F]["PRICE"] = 200

	update_icon()

/obj/structure/roguemachine/vendor/tavernstaff
	keycontrol = "tavern"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/tavernstaff/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/tavernstaff, /obj/item/roguekey/tavernstaff/two, /obj/item/roguekey/tavernstaff/three, /obj/item/roguekey/tavernstaff/four, /obj/item/roguekey/tavernstaff/five))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0

/obj/structure/roguemachine/vendor/merchant
	keycontrol = "merchant"

/obj/structure/roguemachine/vendor/merchant/Initialize(mapload)
	. = ..()
	for(var/X in list(/obj/item/roguekey/apartments/stall1,/obj/item/roguekey/apartments/stall2,/obj/item/roguekey/apartments/stall3))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 10
	update_icon()

/obj/structure/roguemachine/vendor/stablemaster
	keycontrol = "stablemaster"

/obj/structure/roguemachine/vendor/stablemaster/Initialize(mapload)
	. = ..()
	for(var/X in list(/obj/item/roguekey/apartments/stablemaster_1,/obj/item/roguekey/apartments/stablemaster_2,/obj/item/roguekey/apartments/stablemaster_3,/obj/item/roguekey/apartments/stablemaster_4,/obj/item/roguekey/apartments/stablemaster_5))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 100 // relatively expensive, but cheaper than importing a whole mount
	update_icon()

/obj/structure/roguemachine/vendor/church_bedroomset_one //contains the keys to the church bedrooms, better visually than having them on a table
	keycontrol = "priest"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/church_bedroomset_one/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/church/roomi, /obj/item/roguekey/church/roomii, /obj/item/roguekey/church/roomiii, /obj/item/roguekey/church/roomiv, /obj/item/roguekey/church/roomv))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0

/obj/structure/roguemachine/vendor/church_bedroomset_two //contains the keys to the church bedrooms, better visually than having them on a table
	keycontrol = "priest"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/church_bedroomset_two/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/church/roomvi, /obj/item/roguekey/church/roomvii, /obj/item/roguekey/church/roomviii, /obj/item/roguekey/church/roomix, /obj/item/roguekey/church/roomx))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0

/obj/structure/roguemachine/vendor/druid //contains the keys to the druid bedrooms
	keycontrol = "druidtreebig"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/druid/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/church/druid, /obj/item/roguekey/church/druid/two, /obj/item/roguekey/church/druidmaster, /obj/item/storage/keyring, /obj/item/roguekey/church/druidmaster, /obj/item/storage/keyring))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0

/obj/structure/roguemachine/vendor/keep_knights
	keycontrol = "lord"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/keep_knights/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/manor/knight, /obj/item/roguekey/manor/knight/two, /obj/item/roguekey/manor/knight/three, /obj/item/roguekey/manor/knight/four))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0

/obj/structure/roguemachine/vendor/keep_princes
	keycontrol = "lord"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/keep_princes/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/heir/one, /obj/item/roguekey/heir/two))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0

/obj/structure/roguemachine/vendor/keep_councillors
	keycontrol = "lord"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/keep_councillors/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/manor/councillor, /obj/item/roguekey/manor/councillor/two, /obj/item/roguekey/manor/councillor/three))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0

/obj/structure/roguemachine/vendor/keep_guests
	keycontrol = "lord"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/keep_guests/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/storage/keyring/manor/guest/one, /obj/item/storage/keyring/manor/guest/two, /obj/item/storage/keyring/manor/guest/three, /obj/item/storage/keyring/manor/guest/four))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0

/obj/structure/roguemachine/vendor/keep_menatarms
	keycontrol = "lord"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/keep_menatarms/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/manor/manatarms, /obj/item/roguekey/manor/manatarms/two, /obj/item/roguekey/manor/manatarms/three, /obj/item/roguekey/manor/manatarms/four, /obj/item/roguekey/manor/manatarms/five, /obj/item/roguekey/manor/manatarms/six))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0

/obj/structure/roguemachine/vendor/keep_vipguests
	keycontrol = "lord"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/keep_vipguests/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/manor/guestvip, /obj/item/roguekey/manor/guestvip/two))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0

/obj/structure/roguemachine/vendor/keep_squire
	keycontrol = "lord"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/keep_squire/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/manor/squire, /obj/item/roguekey/manor/squire/two, /obj/item/roguekey/manor/squire/three, /obj/item/roguekey/manor/squire/four))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0


/obj/structure/roguemachine/vendor/keep_servant
	keycontrol = "lord"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/keep_servant/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/manor/servant, /obj/item/roguekey/manor/servant/two, /obj/item/roguekey/manor/servant/three, /obj/item/roguekey/manor/servant/four, /obj/item/roguekey/manor/servant/five, /obj/item/roguekey/manor/servant/six))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0

// UNIVERSITY ROOMS

/obj/structure/roguemachine/vendor/collegekeys
	keycontrol = "mage"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/collegekeys/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/associate, /obj/item/roguekey/associate/two, /obj/item/roguekey/associate/three, /obj/item/roguekey/associate/four))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0

/obj/structure/roguemachine/vendor/collegekeys_two
	keycontrol = "mage"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/collegekeys_two/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/apprentice, /obj/item/roguekey/apprentice/two))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0

/obj/structure/roguemachine/vendor/inq_keys
	keycontrol = "puritan"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/inq_keys/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/ortho_one, /obj/item/roguekey/ortho_two, /obj/item/roguekey/ortho_three))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0

//MERCENARY//

/obj/structure/roguemachine/vendor/merc_keys
	keycontrol = "mercenary"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/merc_keys/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/mercenary/bedrooms, /obj/item/roguekey/mercenary/bedrooms/ii, /obj/item/roguekey/mercenary/bedrooms/iii, /obj/item/roguekey/mercenary/bedrooms/iv, /obj/item/roguekey/mercenary/bedrooms/v, /obj/item/roguekey/mercenary/bedrooms/vi, /obj/item/roguekey/mercenary/bedrooms/vii, /obj/item/roguekey/mercenary/bedrooms/viii, /obj/item/roguekey/mercenary/cell))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0

// PEDDLER CARTS

/obj/structure/roguemachine/vendor/mobile
	name = "peddler cart"
	desc = "A smaller, wheeled PEDDLER that can be moved around."
	icon_state = "svendorcart1"
	anchored = FALSE
	max_items = 20
	max_integrity = 400
	keycontrol = "pdefault"
	var/keycontrol_initialized = FALSE
	climbable = TRUE

/obj/structure/roguemachine/vendor/mobile/Move() //Stops cart from being pushed around by explosions and such while locked.
	if(anchored)
		return FALSE
	return ..()

/obj/structure/roguemachine/vendor/mobile/can_be_pulled(mob/user) //Stops players from grabbing and pulling cart while locked.
	return !anchored

/obj/structure/roguemachine/vendor/mobile/attackby(obj/item/P, mob/user, params)
	if(!istype(P, /obj/item/roguekey))
		return ..()
	var/obj/item/roguekey/K = P
	if(!keycontrol_initialized) // First key used sets ownership.
		keycontrol = K.lockid
		keycontrol_initialized = TRUE
		to_chat(user, span_notice("The peddler accepts the key and binds itself to its pattern."))
	else
		if(K.lockid != keycontrol) // Normal behaviour if the peddler already has an owner.
			to_chat(user, span_warning("Wrong key."))
			return
	locked = !locked
	to_chat(user, span_notice("You [locked ? "lock" : "unlock"] the peddler."))
	playsound(loc, 'sound/misc/beep.ogg', 100, FALSE, -1)
	update_icon()
	return

/obj/structure/roguemachine/vendor/mobile/attack_right(mob/user)
	var/obj/item/I = user.get_active_held_item()
	if(istype(I, /obj/item/roguekey))
		var/obj/item/roguekey/K = I
		if(K.lockid != keycontrol)
			to_chat(user, span_warning("Wrong key."))
			return
		anchored = !anchored
		to_chat(user, span_notice("You [anchored ? "secure" : "unsecure"] the wheels."))
		playsound(loc, 'sound/misc/beep.ogg', 100, FALSE, -1)
		update_icon()
		return

/obj/structure/roguemachine/vendor/mobile/update_icon()
	cut_overlays()
	if(obj_broken)
		icon_state = "svendorcart0"
		set_light(0)
		return
	if(!locked)
		icon_state = "svendorcart0"
		return
	else
		icon_state = "svendorcart1"
	if(held_items.len)
		set_light(1, 1, 1, l_color = "#1b7bf1")
		add_overlay(mutable_appearance(icon, "vendor-gen"))

/obj/structure/roguemachine/vendor/mobile/get_mechanics_examine(mob/user)
	. = list()
	. += span_info("Left-clicking a PEDDLER CART with an open hand allows you to browse and purchase its wares. Click on the 'Stored Mammon' option to retrieve any coinage or change left behind.")
	. += span_info("The PEDDLER CART will bind to the first key inserted into its lock by left-clicking with said key.")
	. += span_info("Owners of the PEDDLER CART can UNLOCK it by left-clicking with the relevant key. They can then restock wares and vend whatever coinage might've been earned from completed sales.")
	. += span_info("Owners of the PEDDLER CART can ANCHOR it by right-clicking with the relevant key. This locks the wheels in place.")
//PILGRIM

/obj/structure/roguemachine/vendor/church_bedroomset_grim
	keycontrol = "priest"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/church_bedroomset_grim/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/church/roomi, /obj/item/roguekey/church/roomii, /obj/item/roguekey/church/roomiii, /obj/item/roguekey/church/roomiv, /obj/item/roguekey/church/roomv, /obj/item/roguekey/church/roomvi, /obj/item/roguekey/church/roomvii, /obj/item/roguekey/church/roomviii, /obj/item/roguekey/church/roomix, /obj/item/roguekey/church/roomx))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0

/obj/structure/roguemachine/vendor/apothecaryrooms
	keycontrol = "apothecary"
	will_hawk = FALSE

/obj/structure/roguemachine/vendor/apothecaryrooms/Initialize(mapload)
	. = ..()

	for (var/X in list(/obj/item/roguekey/apothecary/roomone, /obj/item/roguekey/apothecary/roomtwo))
		var/obj/P = new X(src)
		held_items[P] = list()
		held_items[P]["NAME"] = P.name
		held_items[P]["PRICE"] = 0
//PILGRIM END
