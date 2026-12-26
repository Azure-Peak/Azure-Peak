/datum/preferences/proc/ui_data_popup_voicepack_select(mob/user)
	var/datum/voicepack/default_pack = get_default_voicepack()

	var/list/silent_defaults = list()
	for(var/category in GLOB.voice_line_categories)
		for(var/key in GLOB.voice_line_categories[category])
			if(!default_pack.get_sound(key))
				silent_defaults += key

	return list(
		"selected_lines" = custom_voice_lines,
		"default_source" = find_key_by_value(GLOB.voice_line_sources, default_pack.type),
		"silent_defaults" = silent_defaults,
		"available_sources" = get_available_voice_line_sources(),
	)
