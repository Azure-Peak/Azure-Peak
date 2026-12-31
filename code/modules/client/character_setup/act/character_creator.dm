// In this folder, all of our different pages are split up into separate sub-procs

/datum/preferences
	COOLDOWN_DECLARE(ui_refresh_cooldown)

/datum/preferences/proc/ui_act_character_creator(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ui_act_character_creator_all_pages(action, params, ui, state)
	if(.)
		return

	. = ui_act_character_creator_appearance(action, params, ui, state)
	if(.)
		return

	. = ui_act_character_creator_classes(action, params, ui, state)
	if(.)
		return

	. = ui_act_character_creator_descriptors(action, params, ui, state)
	if(.)
		return

	. = ui_act_character_creator_familiar(action, params, ui, state)
	if(.)
		return

	. = ui_act_character_creator_identity(action, params, ui, state)
	if(.)
		return

	. = ui_act_character_creator_politics(action, params, ui, state)
	if(.)
		return

	. = ui_act_character_creator_villain(action, params, ui, state)
	if(.)
		return

/* INSTRUCTIONS FOR DOWNSTREAM:
Add a new override in your modular folder that looks like this:
/datum/preferences/ui_act_character_creator(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return

	// helpers/switch(action) as needed
*/

/datum/preferences/proc/ui_act_character_creator_all_pages(action, list/params, datum/tgui/ui, datum/ui_state/state)
	var/mob/user = ui.user

	switch(action)
		if("save")
			save_preferences()
			save_character()
			verbose_pref_log_notification(user, "notice", "Character Saved")
			// Always tell them even if they have the other notices turned off
			if(!verbose_character_creator)
				to_chat(user, span_notice("Character Saved."))
			return CHARACTER_ACT_DATA_UPDATE
		if("load")
			load_preferences()
			load_character()
			verbose_pref_log_notification(user, "danger", "Character Reloaded from Savefile")
			// Always tell them even if they have the other notices turned off
			if(!verbose_character_creator)
				to_chat(user, span_danger("Character Reloaded from Savefile."))
			return CHARACTER_ACT_PREVIEW_UPDATE
		if("refresh_character_preview")
			if(!character_preview_view || !COOLDOWN_FINISHED(src, ui_refresh_cooldown))
				return
			COOLDOWN_START(src, ui_refresh_cooldown, 5 SECONDS)
			character_preview_view.update_body()
			// People are mostly going to click this when they encounter the ByondUI resizing bug, so we need to manually force a re-layout
			INVOKE_ASYNC(character_preview_view, TYPE_PROC_REF(/atom/movable/screen/map_view/char_preview, jiggle_map))
			return CHARACTER_ACT_DATA_UPDATE
		if("rotate_character_preview")
			character_preview_view?.rotate()
			return CHARACTER_ACT_DATA_UPDATE
		if("set_preview_four_facings")
			character_preview_view?.set_four_facings(params["value"])
			return CHARACTER_ACT_DATA_UPDATE
		if("set_preview_background")
			character_preview_view?.preview_background.set_background(params["bg"])
			return CHARACTER_ACT_DATA_UPDATE
		if("cycle_preview_size")
			character_preview_view?.cycle_forced_size(user)
			return CHARACTER_ACT_DATA_UPDATE
		if("cycle_boner_preview")
			cycle_boner_preview()
			return CHARACTER_ACT_PREVIEW_UPDATE
		if("headshot")
			to_chat(user, span_notice("Please use a relatively SFW image of the head and shoulder area to maintain immersion level. Lastly, [span_bold("do not use a real life photo or use any image that is less than serious.")]"))
			to_chat(user, span_notice("If the photo doesn't show up properly in-game, ensure that it's a direct image link that opens properly in a browser."))
			to_chat(user, span_notice("Keep in mind that the photo will be downsized to 325x325 pixels, so the more square the photo, the better it will look."))
			var/slot_before = default_slot
			var/new_headshot_link = tgui_input_text(user, "Input the headshot link (https, hosts: gyazo, lensdump, imgbox, catbox, file garden):", "Headshot", headshot_link, max_length = MAX_MESSAGE_LEN, encode = FALSE)
			if(new_headshot_link == null || slot_before != default_slot)
				return CHARACTER_ACT_DATA_UPDATE
			if(new_headshot_link == "")
				verbose_pref_log_change(user, "notice", "Headshot", html_encode(headshot_link), "")
				headshot_link = null
				return CHARACTER_ACT_DATA_UPDATE
			if(!valid_headshot_link(user, new_headshot_link))
				to_chat(user, span_notice("Invalid image link. Make sure it's a direct link from a valid host (gyazo, lensdump, imgbox, catbox, file garden)."))
				return CHARACTER_ACT_DATA_UPDATE
			verbose_pref_log_change(user, "notice", "Headshot", html_encode(headshot_link), html_encode(new_headshot_link))
			headshot_link = new_headshot_link
			log_game("[user] has set their Headshot image to '[html_encode(headshot_link)]'.")
			return CHARACTER_ACT_DATA_UPDATE
		if("headshot_artist_credit")
			var/new_artist_credit = get_submitted_text(params, MAX_NAME_LEN, encode = TRUE)
			if(isnull(new_artist_credit))
				to_chat(user, span_notice("This space is for the name of the artist who made this headshot; it'll be displayed underneath the headshot in the examine window."))
				new_artist_credit = tgui_input_text(user, "Input the credit for the headshot's artist:", "Headshot", headshot_artist_credit, max_length = MAX_NAME_LEN, encode = TRUE)
			if(new_artist_credit == null)
				return CHARACTER_ACT_DATA_UPDATE
			if(new_artist_credit == "")
				verbose_pref_log_change(user, "notice", "Headshot Credit", headshot_artist_credit, "")
				headshot_artist_credit = null
				return CHARACTER_ACT_DATA_UPDATE
			verbose_pref_log_change(user, "notice", "Headshot Credit", headshot_artist_credit, new_artist_credit)
			headshot_artist_credit = new_artist_credit
			to_chat(user, span_notice("Successfully updated headshot credit"))
			return CHARACTER_ACT_DATA_UPDATE
		if("headshot_artist_link")
			var/new_artist_link = get_submitted_text(params, MAX_MESSAGE_LEN)
			if(isnull(new_artist_link))
				to_chat(user, span_notice("If this is set alongside an artist credit, clicking the artist's name will open this link in a browser. It should be used for their website, donation page, or some other way to reach them."))
				new_artist_link = tgui_input_text(user, "Input the link for the headshot's artist:", "Headshot", headshot_artist_link, max_length = MAX_MESSAGE_LEN, encode = FALSE)
			if(new_artist_link == null)
				return CHARACTER_ACT_DATA_UPDATE
			if(new_artist_link == "")
				verbose_pref_log_change(user, "notice", "Headshot Credit Link", headshot_artist_link, "")
				headshot_artist_link = null
				return CHARACTER_ACT_DATA_UPDATE
			if(!valid_link(user, new_artist_link))
				to_chat(user, span_notice("Invalid credit link."))
				return CHARACTER_ACT_DATA_UPDATE
			verbose_pref_log_change(user, "notice", "Headshot Credit Link", headshot_artist_link, new_artist_link)
			headshot_artist_link = new_artist_link
			log_game("[user] has set their Headshot artist link to '[html_encode(headshot_artist_link)]'.")
			to_chat(user, span_notice("Successfully updated headshot credit link"))
			return CHARACTER_ACT_DATA_UPDATE
