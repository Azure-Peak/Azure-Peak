/datum/triumph_buy_menu
	var/client/linked_client

/datum/triumph_buy_menu/Destroy(force, ...)
	SStgui.close_uis(src)
	linked_client = null
	. = ..()

/datum/triumph_buy_menu/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "TriumphShop", "Triumphs")
		ui.set_autoupdate(FALSE)
		ui.open()

/datum/triumph_buy_menu/ui_state(mob/user)
	return GLOB.tgui_always_state

/datum/triumph_buy_menu/ui_close(mob/user)
	. = ..()
	SStriumphs.remove_triumph_buy_menu(linked_client)

/datum/triumph_buy_menu/ui_data(mob/user)
	var/list/categories = list()
	for(var/category in SStriumphs.central_state_data)
		var/list/offers = list()
		if(category == TRIUMPH_CAT_ACTIVE_DATUMS)
			for(var/datum/triumph_buy/bought as anything in SStriumphs.active_triumph_buy_queue)
				if(bought.visible_on_active_menu)
					offers += list(get_offer_data(bought, TRUE))
		else
			var/list/pages = SStriumphs.central_state_data[category]
			for(var/page in pages)
				for(var/datum/triumph_buy/offer as anything in pages[page])
					offers += list(get_offer_data(offer, FALSE))
		categories += list(list(
			"name" = category,
			"active" = category == TRIUMPH_CAT_ACTIVE_DATUMS,
			"offers" = offers,
		))
	return list(
		"triumphs" = SStriumphs.get_triumphs(user.ckey),
		"categories" = categories,
	)

/datum/triumph_buy_menu/proc/get_offer_data(datum/triumph_buy/offer, bought)
	return list(
		"id" = REF(offer),
		"desc" = offer.desc,
		"cost" = offer.triumph_cost,
		"buyer" = bought ? offer.key_of_buyer : null,
		"blocked" = get_block_reason(offer, bought),
		"affordable" = SStriumphs.can_afford(linked_client?.ckey, offer.triumph_cost),
	)

/datum/triumph_buy_menu/proc/get_block_reason(datum/triumph_buy/offer, bought)
	if(SSticker.HasRoundStarted() && offer.pre_round_only)
		return bought ? "Round started" : "Conflict"
	for(var/datum/triumph_buy/active_buy as anything in SStriumphs.active_triumph_buy_queue)
		if(offer.type in active_buy.conflicts_with)
			return "Conflict"
	return null

/datum/triumph_buy_menu/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	if(!linked_client || ui.user.client != linked_client)
		return
	switch(action)
		if("buy")
			var/datum/triumph_buy/offer = locate(params["id"]) in SStriumphs.triumph_buy_datums
			if(offer && offer.category != TRIUMPH_CAT_ACTIVE_DATUMS && !get_block_reason(offer, FALSE))
				SStriumphs.attempt_to_buy_triumph_condition(linked_client, offer)
			return TRUE
		if("unbuy")
			var/datum/triumph_buy/bought = locate(params["id"]) in SStriumphs.active_triumph_buy_queue
			if(bought?.visible_on_active_menu && !get_block_reason(bought, TRUE))
				SStriumphs.attempt_to_unbuy_triumph_condition(linked_client, bought)
			return TRUE
