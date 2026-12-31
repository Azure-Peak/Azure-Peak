/datum/preferences/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return

	. = ui_act_character_creator_loadout(action, params, ui, state)
	if(.)
		return

	// This is where we decide to update the UI and call ShowChoices to update it if we took any action
	. = ui_act_all_pages(action, params, ui, state)
	if(.)
		if(. == CHARACTER_ACT_PREVIEW_UPDATE)
			character_preview_view?.update_body()
		ShowChoices(ui.user)
		return

	. = ui_act_popup(action, params, ui, state)
	if(.)
		if(. == CHARACTER_ACT_PREVIEW_UPDATE)
			character_preview_view?.update_body()
		ShowChoices(ui.user)
		return

	. = ui_act_for_tab(action, params, ui, state)
	if(.)
		if(. == CHARACTER_ACT_PREVIEW_UPDATE)
			character_preview_view?.update_body()
		ShowChoices(ui.user)
		return

/datum/preferences/proc/ui_act_all_pages(action, list/params, datum/tgui/ui, datum/ui_state/state)
	var/mob/user = ui.user
	switch(action)
		if("change_tab")
			character_preview_view.hide_from(ui.user)
			current_tab = clamp(text2num(params["tab"]), PREFERENCE_TAB_CHARACTER_CREATOR, PREFERENCE_TAB_KEYBINDINGS)
			if(current_tab == PREFERENCE_TAB_CHARACTER_CREATOR)
				character_preview_view.display_to(ui.user)
			// no need to do CHARACTER_ACT_PREVIEW_UPDATE because we won't have changed the body, just display status
			return CHARACTER_ACT_DATA_UPDATE
		if("export_save")
			user.client.send_savefile_export()
			return CHARACTER_ACT_DATA_UPDATE
		if("playerquality")
			if(!should_hide_pq_for(user))
				check_pq_menu(user.ckey)
			return CHARACTER_ACT_DATA_UPDATE
		if("triumphs")
			user.show_triumphs_list()
			return CHARACTER_ACT_DATA_UPDATE
		if("agevet")
			if(!user.check_agevet())
				to_chat(user, span_info("- You are a whitelisted player with full access to the server's features. If you'd also like to show others that you've been <b>AGE-VERIFIED</b> with a censored ID, you can open a ticket in Azure Peak's <b>#vet-here</b> channel. If you are already verified on Discord, but not in-game, ahelp. Note that this is a purely optional process, and - besides awarding a special header for your flavortext - doesn't affect you in any other way."))
			else
				to_chat(user, span_love("- You have been successfully <b>AGE-VERIFIED!</b>"))
			return CHARACTER_ACT_DATA_UPDATE
		if("changelog")
			user.client.changelog()
			return CHARACTER_ACT_DATA_UPDATE
		if("parchment_skin")
			var/new_skin = params["value"]
			if(isnull(new_skin))
				cycle_parchment_skin()
			else if(new_skin in GLOB.parchment_skins)
				parchment_skin = new_skin
			return CHARACTER_ACT_DATA_UPDATE
		if("menu_sounds")
			menu_sounds = !menu_sounds
			return CHARACTER_ACT_DATA_UPDATE
		if("menu_sound_set")
			var/new_set = params["value"]
			if(new_set in GLOB.menu_sound_sets)
				menu_sound_set = new_set
			return CHARACTER_ACT_DATA_UPDATE
		if("bancheck")
			if(!COOLDOWN_FINISHED(src, bancheck_cooldown))
				return CHARACTER_ACT_DATA_UPDATE
			COOLDOWN_START(src, bancheck_cooldown, 1 SECONDS)
			var/role_to_check = params["bancheck"]
			var/list/matching_bans = is_banned_from_with_details(parent.ckey, parent.address, parent.computer_id, role_to_check)
			var/admin = FALSE
			if(GLOB.admin_datums[parent.ckey] || GLOB.deadmins[parent.ckey])
				admin = TRUE
			var/list/ban_details
			for(var/i in matching_bans)
				if(admin && !text2num(i["applies_to_admins"]))
					continue
				ban_details = i
				break //we only want to get the most recent ban's details
			if(LAZYLEN(ban_details))
				var/expires = "This is a permanent ban."
				if(ban_details["expiration_time"])
					expires = " The ban is for [DisplayTimeText(text2num(ban_details["duration"]) MINUTES)] and expires on [ban_details["expiration_time"]] (server time)."
				to_chat(user, span_danger("You, or another user of this computer or connection ([ban_details["key"]]) is banned from playing [role_to_check].<br>The ban reason is: [ban_details["reason"]]<br>This ban (BanID #[ban_details["id"]]) was applied by [ban_details["admin_key"]] on [ban_details["bantime"]] during round ID [ban_details["round_id"]].<br>[expires]"))
			return CHARACTER_ACT_DATA_UPDATE

/datum/preferences/proc/ui_act_for_tab(action, list/params, datum/tgui/ui, datum/ui_state/state)
	switch(current_tab)
		if(PREFERENCE_TAB_CHARACTER_CREATOR)
			. = ui_act_character_creator(action, params, ui, state)
		if(PREFERENCE_TAB_GAME_SETTINGS)
			. = ui_act_game_settings(action, params, ui, state)
		if(PREFERENCE_TAB_KEYBINDINGS)
			. = ui_act_keybinds(action, params, ui, state)
