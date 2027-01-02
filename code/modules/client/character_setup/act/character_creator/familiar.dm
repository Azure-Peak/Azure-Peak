/datum/preferences/proc/ui_act_character_creator_familiar(action, list/params, datum/tgui/ui, datum/ui_state/state)
	var/mob/user = ui.user

	if(action == "familiar_pulse")
		familiar_prefs.send_pulse(user)
		return CHARACTER_ACT_DATA_UPDATE

	var/plane = params["plane"]
	if(!(plane in GLOB.planar_lists))
		return

	switch(action)
		if("familiar_plane")
			familiar_prefs.cur_plane = plane
			return CHARACTER_ACT_DATA_UPDATE

		if("familiar_name")
			var/new_name = get_submitted_text(params, MAX_TGUI_INPUT)
			if(isnull(new_name))
				return CHARACTER_ACT_DATA_UPDATE
			if(new_name)
				new_name = reject_bad_name(new_name)
				if(!new_name)
					to_chat(user, span_warning("Invalid name. Your name should be at least 2 and at most [MAX_NAME_LEN] characters long. It may only contain the characters A-Z, a-z, -, ', . and ,."))
					return CHARACTER_ACT_DATA_UPDATE
			verbose_pref_log_change(user, "notice", "Familiar Name ([plane])", familiar_prefs.familiar_names[plane], new_name)
			familiar_prefs.familiar_names[plane] = new_name || null
			return CHARACTER_ACT_DATA_UPDATE

		if("familiar_pronouns")
			var/new_pronouns = params["value"]
			if(!(new_pronouns in GLOB.pronouns_list))
				return CHARACTER_ACT_DATA_UPDATE
			verbose_pref_log_change(user, "notice", "Familiar Pronouns ([plane])", familiar_prefs.familiar_pronouns[plane], new_pronouns)
			familiar_prefs.familiar_pronouns[plane] = new_pronouns
			return CHARACTER_ACT_DATA_UPDATE

		if("familiar_type")
			var/list/plane_types = GLOB.planar_lists[plane]
			var/new_type = params["value"]
			if(!(new_type in plane_types))
				return CHARACTER_ACT_DATA_UPDATE
			verbose_pref_log_change(user, "notice", "Familiar Type ([plane])", familiar_prefs.get_type_name(plane), new_type)
			familiar_prefs.familiar_species[plane] = plane_types[new_type]
			log_game("[user] has set familiar type to [new_type]")
			return CHARACTER_ACT_DATA_UPDATE

		if("familiar_voice_color")
			var/new_voice = pick_character_color(user, "Choose your character's voice color:", "Voice Color", familiar_prefs.familiar_voice_colors[plane])
			if(!new_voice)
				return CHARACTER_ACT_DATA_UPDATE
			if(color_hex2num(new_voice) < 230)
				to_chat(user, span_warning("This voice color is too dark for mortals."))
				return CHARACTER_ACT_DATA_UPDATE
			verbose_pref_log_change(user, "notice", "Familiar Voice Color ([plane])", familiar_prefs.familiar_voice_colors[plane], new_voice)
			familiar_prefs.familiar_voice_colors[plane] = new_voice
			return CHARACTER_ACT_DATA_UPDATE

		if("familiar_headshot")
			var/new_link = get_submitted_text(params, MAX_MESSAGE_LEN)
			if(isnull(new_link) || (new_link && !valid_headshot_link(user, new_link)))
				return CHARACTER_ACT_DATA_UPDATE
			verbose_pref_log_change(user, "notice", "Familiar Headshot ([plane])", html_encode(familiar_prefs.familiar_headshot_link[plane]), html_encode(new_link))
			familiar_prefs.familiar_headshot_link[plane] = new_link || null
			log_game("[user] has set their Familiar Headshot image to '[html_encode(new_link)]'.")
			return CHARACTER_ACT_DATA_UPDATE

		if("familiar_ooc_extra")
			var/static/list/valid_ext = list("jpg", "jpeg", "png", "gif", "mp4", "mp3")
			var/new_link = get_submitted_text(params, MAX_MESSAGE_LEN)
			if(isnull(new_link) || (new_link && !valid_headshot_link(user, new_link, FALSE, valid_ext)))
				return CHARACTER_ACT_DATA_UPDATE
			verbose_pref_log_change(user, "notice", "Familiar OOC Extra ([plane])", html_encode(familiar_prefs.familiar_ooc_extra_link[plane]), html_encode(new_link))
			familiar_prefs.set_ooc_extra(plane, new_link)
			log_game("[user] has set their Familiar OOC Extra to '[html_encode(new_link)]'.")
			return CHARACTER_ACT_DATA_UPDATE

		if("familiar_text")
			var/type = params["type"]
			if(type != "flavortext" && type != "ooc_notes")
				return CHARACTER_ACT_DATA_UPDATE
			var/value = get_submitted_text(params, MAX_NOTE_SIZE)
			if(isnull(value))
				return CHARACTER_ACT_DATA_UPDATE
			var/type_name = type == "flavortext" ? "Flavortext" : "OOC Notes"
			if(length(params["value"]) > MAX_NOTE_SIZE)
				to_chat(user, span_danger("Warning: [type_name] exceeds maximum length [MAX_NOTE_SIZE], it will be cut to size. Reload editors to see the final result in your Preferences Menu."))
			var/previous_length = length(familiar_prefs.set_text(type, plane, value))
			verbose_pref_log_change(user, "notice", "Familiar [type_name] ([plane])", "[previous_length] characters", "[length(value)] characters")
			log_game("[user] has set their familiar [type_name].")
			return CHARACTER_ACT_DATA_UPDATE
