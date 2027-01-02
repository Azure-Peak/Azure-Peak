/proc/get_tgui_theme_id(theme, texture = "default")
	if(theme in GLOB.parchment_skins)
		if(texture in GLOB.tgui_textures)
			return "skin_[theme]:[texture]"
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
	var/list/themes = list()
	for(var/key in GLOB.parchment_skins)
		themes += list(list("key" = key, "name" = GLOB.parchment_skins[key]))
	var/list/textures = list()
	for(var/key in GLOB.tgui_textures)
		textures += list(list("key" = key, "name" = GLOB.tgui_textures[key]))
	return list(
		"themes" = themes,
		"textures" = textures,
	)

/datum/theme_picker/ui_data(mob/user)
	return list(
		"parchment_skin" = prefs.parchment_skin,
		"ui_textures" = prefs.ui_textures,
		"tgui_texture" = prefs.tgui_texture,
		"ui_drawings" = prefs.ui_drawings,
		"examine_theme" = prefs.examine_theme,
		"examine_texture" = prefs.examine_texture,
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
	var/texture_key = params["texture"]
	switch(action)
		if("parchment_skin")
			if(!(theme_key in GLOB.parchment_skins))
				return
			prefs.parchment_skin = theme_key
			prefs.save_preferences()
		if("ui_textures")
			prefs.ui_textures = !prefs.ui_textures
			prefs.save_preferences()
		if("tgui_texture")
			if(!(texture_key in GLOB.tgui_textures))
				return
			prefs.tgui_texture = texture_key
			prefs.save_preferences()
		if("ui_drawings")
			prefs.ui_drawings = !prefs.ui_drawings
			prefs.save_preferences()
		if("examine_theme")
			if(!(theme_key in GLOB.parchment_skins))
				return
			var/old_name = GLOB.parchment_skins[prefs.examine_theme]
			var/new_name = GLOB.parchment_skins[theme_key]
			prefs.examine_theme = theme_key
			prefs.verbose_pref_log_change(user, "notice", "Examine Theme", old_name, new_name)
		if("examine_texture")
			if(!(texture_key in GLOB.tgui_textures))
				return
			prefs.examine_texture = texture_key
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
