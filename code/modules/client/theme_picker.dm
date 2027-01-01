/proc/get_tgui_theme_id(theme)
	if(theme == "match")
		return "parchment"
	if(theme in GLOB.parchment_skins)
		return "skin_[theme]"
	return theme

/datum/theme_picker
	var/datum/preferences/prefs

/datum/theme_picker/New(datum/preferences/prefs)
	. = ..()
	src.prefs = prefs

/datum/theme_picker/Destroy(force)
	if(prefs?.theme_picker == src)
		prefs.theme_picker = null
	prefs = null
	return ..()

/datum/theme_picker/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "ThemePicker")
		ui.open()

/datum/theme_picker/ui_state(mob/user)
	return GLOB.tgui_always_state

/datum/theme_picker/ui_static_data(mob/user)
	var/list/examine_themes = list()
	for(var/key in GLOB.tgui_themes)
		if(key == "match" || key == "trey_liam")
			continue
		examine_themes += list(list("key" = key, "name" = GLOB.tgui_themes[key]))
	return list(
		"parchment_skins" = get_choices(GLOB.parchment_skins),
		"tgui_themes" = get_choices(GLOB.tgui_themes),
		"examine_themes" = examine_themes,
	)

/datum/theme_picker/proc/get_choices(list/themes)
	. = list()
	for(var/key in themes)
		. += list(list("key" = key, "name" = themes[key]))

/datum/theme_picker/ui_data(mob/user)
	return list(
		"parchment_skin" = prefs.parchment_skin,
		"tgui_theme" = prefs.tgui_theme,
		"examine_theme" = prefs.examine_theme,
		"textured_flavortext" = prefs.textured_flavortext,
		"textured_ooc_notes" = prefs.textured_ooc_notes,
	)

/datum/theme_picker/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	var/mob/user = ui.user
	if(user.client?.prefs != prefs)
		return
	var/theme_key = params["theme"]
	switch(action)
		if("parchment_skin")
			if(!(theme_key in GLOB.parchment_skins))
				return
			prefs.parchment_skin = theme_key
			prefs.save_preferences()
		if("tgui_theme")
			if(!(theme_key in GLOB.tgui_themes))
				return
			prefs.tgui_theme = theme_key
			prefs.save_preferences()
		if("examine_theme")
			if(!(theme_key in GLOB.tgui_themes) || theme_key == "match" || theme_key == "trey_liam")
				return
			var/old_name = GLOB.tgui_themes[prefs.examine_theme]
			var/new_name = GLOB.tgui_themes[theme_key]
			prefs.examine_theme = theme_key
			prefs.verbose_pref_log_change(user, "notice", "Examine Theme", old_name, new_name)
		if("textured_flavortext")
			prefs.textured_flavortext = !prefs.textured_flavortext
		if("textured_ooc_notes")
			prefs.textured_ooc_notes = !prefs.textured_ooc_notes
		if("preview_examine")
			prefs.preview_examine(user)
			return TRUE
		else
			return
	SStgui.update_user_uis(user)
	return TRUE

/datum/theme_picker/ui_close(mob/user)
	. = ..()
	QDEL_IN(src, 1)
