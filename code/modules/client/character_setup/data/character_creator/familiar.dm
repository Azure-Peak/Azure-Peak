/datum/preferences/proc/ui_data_character_creator_familiar(mob/user)
	var/plane = familiar_prefs.cur_plane
	var/list/named = list()
	for(var/other_plane in GLOB.planar_lists)
		named[other_plane] = !!familiar_prefs.familiar_names[other_plane]

	var/list/familiar = list(
		"plane" = plane,
		"named" = named,
		"name" = familiar_prefs.familiar_names[plane],
		"pronouns" = familiar_prefs.familiar_pronouns[plane],
		"voice_color" = familiar_prefs.familiar_voice_colors[plane],
		"type" = familiar_prefs.get_type_name(plane),
		"headshot_link" = familiar_prefs.familiar_headshot_link[plane],
		"ooc_extra_link" = familiar_prefs.familiar_ooc_extra_link[plane],
		"flavortext" = familiar_prefs.familiar_flavortext[plane],
		"ooc_notes" = familiar_prefs.familiar_ooc_notes[plane],
		"flavortext_cached" = null,
		"ooc_notes_cached" = null,
	)

	if(LAZYACCESS(tgui_shared_states, "preview_familiar_flavortext_[plane]"))
		familiar["flavortext_cached"] = familiar_prefs.familiar_flavortext_display[plane]
	if(LAZYACCESS(tgui_shared_states, "preview_familiar_ooc_notes_[plane]"))
		familiar["ooc_notes_cached"] = familiar_prefs.familiar_ooc_notes_display[plane]

	return list("familiar" = familiar)
