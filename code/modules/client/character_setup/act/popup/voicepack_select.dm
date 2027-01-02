/datum/preferences/proc/ui_act_popup_voicepack_select(action, list/params, datum/tgui/ui, datum/ui_state/state)
	var/mob/user = ui.user

	switch(action)
		if("set_voice_line")
			var/key = params["key"]
			var/source_name = params["source"]
			if(!can_use_voice_line(key, source_name))
				return CHARACTER_ACT_DATA_UPDATE

			var/previous_source = custom_voice_lines[key] || VOICE_PACK_DEFAULT
			custom_voice_lines[key] = source_name
			verbose_pref_log_change(user, "notice", "Voice Line [key]", previous_source, source_name)
			return CHARACTER_ACT_DATA_UPDATE

		if("clear_voice_line")
			var/key = params["key"]
			if(!istext(key) || !custom_voice_lines[key])
				return CHARACTER_ACT_DATA_UPDATE

			verbose_pref_log_change(user, "notice", "Voice Line [key]", custom_voice_lines[key], VOICE_PACK_DEFAULT)
			custom_voice_lines -= key
			return CHARACTER_ACT_DATA_UPDATE

		if("reset_voice_lines")
			custom_voice_lines = list()
			verbose_pref_log_notification(user, "notice", "Custom voicepack reset to default")
			return CHARACTER_ACT_DATA_UPDATE

		if("preview_voice_line")
			var/key = params["key"]
			var/source_name = params["source"]
			if(source_name == VOICE_PACK_DEFAULT)
				preview_voice_line(user, get_default_voicepack(), key)
			else if(can_use_voice_line(key, source_name))
				preview_voice_line(user, GLOB.voice_packs[GLOB.voice_line_sources[source_name]], key)
			return CHARACTER_ACT_DATA_UPDATE
