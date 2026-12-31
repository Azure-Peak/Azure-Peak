/datum/customizer/bodypart_feature/hair
	abstract_type = /datum/customizer/bodypart_feature/hair

/datum/customizer_choice/bodypart_feature/hair
	abstract_type = /datum/customizer_choice/bodypart_feature/hair
	customizer_entry_type = /datum/customizer_entry/hair
	var/custom_hair_color = TRUE
	allows_accessory_color_customization = FALSE //Customized through hair color
	tgui_template = "FeatureChoiceHair"
	var/natgrad = TRUE
	var/dyegrad = TRUE

/datum/customizer_choice/bodypart_feature/hair/customize_feature(datum/bodypart_feature/feature, mob/living/carbon/human/human, datum/preferences/prefs, datum/customizer_entry/hair/entry)
	if(custom_hair_color)
		var/datum/bodypart_feature/hair/hair_feature = feature
		hair_entry_masks(entry)
		hair_feature.hair_color = entry.hair_color
		hair_feature.accessory_colors = entry.hair_color
		hair_feature.natural_color = entry.natural_color
		hair_feature.hair_dye_color = entry.dye_color
		hair_feature.natural_gradient = entry.natural_gradient
		hair_feature.hair_dye_gradient = entry.dye_gradient
		hair_feature.colormasks = entry.colormasks
		hair_feature.erasemasks = entry.erasemasks
		hair_feature.custom_mask_version = entry.custom_mask_version

/datum/customizer_choice/bodypart_feature/hair/validate_entry(datum/preferences/prefs, datum/customizer_entry/entry)
	..()
	var/datum/customizer_entry/hair/hair_entry = entry
	hair_unpack(hair_entry)
	hair_entry.hair_color = sanitize_hexcolor(hair_entry.hair_color, 6, TRUE, initial(hair_entry.hair_color))
	hair_entry.natural_color = sanitize_hexcolor(hair_entry.natural_color, 6, TRUE, initial(hair_entry.natural_color))
	hair_entry.dye_color = sanitize_hexcolor(hair_entry.dye_color, 6, TRUE, initial(hair_entry.dye_color))
	hair_entry.pix_color = hair_palette_colour(hair_entry.pix_color, hair_entry)
	hair_entry_masks(hair_entry)

/datum/customizer_choice/bodypart_feature/hair/tgui_pref_choices(datum/preferences/prefs, datum/customizer_entry/entry, customizer_type)
	var/list/data = ..()

	var/datum/customizer_entry/hair/hair_entry = entry

	data["allow_hair_color"] = custom_hair_color
	data["hair_color"] = hair_entry.hair_color
	data["natural_color"] = hair_entry.natural_color
	data["dye_color"] = hair_entry.dye_color

	if(natgrad)
		var/datum/hair_gradient/gradient = HAIR_GRADIENT(hair_entry.natural_gradient)
		data["natgrad"] = gradient.name
	else
		data["natgrad"] = null

	if(dyegrad)
		var/datum/hair_gradient/gradient = HAIR_GRADIENT(hair_entry.dye_gradient)
		data["dyegrad"] = gradient.name
	else
		data["dyegrad"] = null

	return data

/datum/customizer_choice/bodypart_feature/hair/handle_tgui_act(list/params, datum/tgui/ui, datum/preferences/prefs, datum/customizer_entry/entry, customizer_type)
	. = ..()
	if(.)
		return

	var/mob/user = ui.user
	var/datum/customizer_entry/hair/hair_entry = entry
	switch(params["customizer_task"])
		if("hair_color")
			var/new_color = prefs.pick_character_color(user, "Choose your hair color:", "Hair Color", hair_entry.hair_color)
			if(!new_color)
				return TRUE
			prefs.verbose_pref_log_change(user, "notice", "\"[name]\" hair color", hair_entry.hair_color, new_color)
			hair_entry.hair_color = new_color
			prefs.clear_hair_cache(customizer_type)
			var/list/colors = hair_colors(hair_entry)
			hair_entry.pix_color = (hair_entry.pix_color in colors) ? hair_entry.pix_color : colors[1]
			return TRUE
		if("natural_gradient")
			if(!natgrad)
				return TRUE
			var/list/choice_list = hair_gradient_types()
			var/datum/hair_gradient/current = HAIR_GRADIENT(hair_entry.natural_gradient)
			var/chosen_input = params["value"]
			if(isnull(chosen_input))
				chosen_input = tgui_input_list(user, "Choose your natural gradient:", "Natural Gradient", choice_list, current.name)
			if(!(chosen_input in choice_list))
				return TRUE
			prefs.verbose_pref_log_change(user, "notice", "\"[name]\" natural gradient", current.name, chosen_input)
			hair_entry.natural_gradient = choice_list[chosen_input]
			prefs.clear_hair_cache(customizer_type)
			return TRUE
		if("natural_gradient_color")
			if(!natgrad)
				return TRUE
			var/new_color = prefs.pick_character_color(user, "Choose your natural gradient color:", "Natural Color", hair_entry.natural_color)
			if(!new_color)
				return TRUE
			prefs.verbose_pref_log_change(user, "notice", "\"[name]\" natural color", hair_entry.natural_color, new_color)
			hair_entry.natural_color = new_color
			prefs.clear_hair_cache(customizer_type)
			return TRUE
		if("dye_gradient")
			if(!dyegrad)
				return TRUE
			var/list/choice_list = hair_gradient_types()
			var/datum/hair_gradient/current = HAIR_GRADIENT(hair_entry.dye_gradient)
			var/chosen_input = params["value"]
			if(isnull(chosen_input))
				chosen_input = tgui_input_list(user, "Choose your dye gradient:", "Dye Gradient", choice_list, current.name)
			if(!(chosen_input in choice_list))
				return TRUE
			prefs.verbose_pref_log_change(user, "notice", "\"[name]\" dye gradient", current.name, chosen_input)
			hair_entry.dye_gradient = choice_list[chosen_input]
			prefs.clear_hair_cache(customizer_type)
			return TRUE
		if("dye_gradient_color")
			if(!dyegrad)
				return TRUE
			var/new_color = prefs.pick_character_color(user, "Choose your dye gradient color:", "Dye Color", hair_entry.dye_color)
			if(!new_color)
				return TRUE
			prefs.verbose_pref_log_change(user, "notice", "\"[name]\" dye color", hair_entry.dye_color, new_color)
			hair_entry.dye_color = new_color
			prefs.clear_hair_cache(customizer_type)
			return TRUE

/datum/customizer_choice/bodypart_feature/hair/set_accessory_type(datum/preferences/prefs, newtype, datum/customizer_entry/entry)
	var/old_accessory = entry.accessory_type
	..()
	if(old_accessory != entry.accessory_type)
		prefs.clear_hair_cache(entry.customizer_type)
		var/datum/customizer_entry/hair/hair_entry = entry
		hair_clear(hair_entry)
		var/datum/custom_hair_ui/ui = prefs?.hair_uis?[entry.customizer_type]
		if(ui)
			ui.invalidate_entry_caches()
			ui.edit_bands = list()
		var/list/colors = hair_colors(hair_entry)
		hair_entry.pix_color = colors[1]

/datum/customizer_entry/hair
	var/hair_color = "#FFFFFF"
	var/pix_color = "#FFFFFF"
	var/natural_gradient = /datum/hair_gradient/none
	var/natural_color = "#FFFFFF"
	var/dye_gradient = /datum/hair_gradient/none
	var/dye_color = "#FFFFFF"
	/// Painted pixels, as colour -> direction -> 256 character mask.
	var/list/colormasks
	/// Pixels cut out of the base hairstyle, as direction -> 256 character mask.
	var/list/erasemasks
	/// Bumped on every edit so cached renders of these masks can tell they went stale.
	var/custom_mask_version = 0
	/// Legacy single-colour masks from older savefiles, folded into colormasks on load.
	var/list/addmasks
	/// Serialized forms, only populated while the entry is being written to a savefile.
	var/maskjson
	var/addjson
	var/erasejson

/datum/customizer_entry/hair/facial

/datum/customizer/bodypart_feature/hair/head
	abstract_type = /datum/customizer/bodypart_feature/hair/head
	name = "Hair"

/datum/customizer_choice/bodypart_feature/hair/head
	abstract_type = /datum/customizer_choice/bodypart_feature/hair/head
	name = "Hair"
	feature_type = /datum/bodypart_feature/hair/head
	tgui_template = "FeatureChoiceHairHead"

/datum/customizer_choice/bodypart_feature/hair/head/tgui_pref_choices(datum/preferences/prefs, datum/customizer_entry/entry, customizer_type)
	var/list/data = ..()
	var/datum/customizer_entry/hair/hair_entry = entry
	data["has_custom_hair"] = hairmask_layers_any(hair_entry_masks(hair_entry)) || length(hair_entry.erasemasks)
	return data

/datum/customizer_choice/bodypart_feature/hair/head/handle_tgui_act(list/params, datum/tgui/ui, datum/preferences/prefs, datum/customizer_entry/entry, customizer_type)
	. = ..()
	if(.)
		return

	var/mob/user = ui.user
	switch(params["customizer_task"])
		if("custom_hair_editor")
			prefs.open_hair_editor(user, customizer_type)
			return TRUE
		if("custom_hair_clear")
			prefs.verbose_pref_log_notification(user, "warning", "Feature \"[name]\" custom hair reset")
			hair_clear(entry)
			return TRUE

/datum/preferences
	var/tmp/list/hairprev_cache = list()
	var/tmp/list/hair_uis = list()

/datum/preferences/proc/clear_hair_cache(customizer_type)
	if(!hairprev_cache)
		return
	var/type_key = "[customizer_type]"
	var/prefix = "[type_key]|"
	var/prefix_end = length(prefix) + 1
	for(var/cache_key in hairprev_cache.Copy())
		if(cache_key == type_key || copytext(cache_key, 1, prefix_end) == prefix)
			hairprev_cache -= cache_key

/datum/preferences/proc/hair_cache(datum/customizer_entry/hair/hair_entry, cache_key, reuse_cache)
	var/list/cache = reuse_cache ? hairprev_cache[cache_key] : null
	if(cache)
		var/complete = TRUE
		for(var/preview_dir in GLOB.hair_preview_dirs)
			if(!hair_band_cache(cache, preview_dir))
				complete = FALSE
				break
		if(complete)
			return cache
	hair_entry_masks(hair_entry)
	cache = hair_bands(hair_entry)
	if(!cache)
		return null
	hairprev_cache[cache_key] = cache
	return cache

/datum/preferences/proc/open_hair_editor(mob/user, customizer_type)
	if(!user?.client)
		return
	if(!hair_uis)
		hair_uis = list()
	var/key = "[customizer_type]"
	var/datum/custom_hair_ui/ui = hair_uis[key]
	if(QDELETED(ui))
		hair_uis -= key
		ui = null
	if(!ui)
		ui = new(src, customizer_type)
		hair_uis[key] = ui
	ui.ui_interact(user)

/datum/preferences/proc/refresh_hair_windows(mob/user, current_tab)
	character_preview_view.update_body()
	user?.client?.prefs?.ShowChoices(user)

/datum/custom_hair_ui
	/// Preferences owner that resolves the active entry and preview cache.
	var/datum/preferences/prefs
	/// Customizer identifier used to fetch the current hair entry.
	var/customizer_type
	/// Direction currently shown and edited by the UI.
	var/active_dir = SOUTH
	/// Tracks whether the editor changed data that needs saving when closed.
	var/dirty = FALSE
	/// Cached edit bounds per direction, keyed by preview dir.
	var/list/edit_bands = list()
	/// Whether mask normalization and legacy add-mask folding already ran this session tick.
	var/masks_ready = FALSE
	/// Whether pix_color has already been snapped to the current palette.
	var/pix_ready = FALSE
	/// Cached palette entries for the current palette key.
	var/list/pal_entries
	/// Cached flat list of palette colours derived from pal_entries.
	var/list/pal_colours
	/// Palette fingerprint used to invalidate cached palette-derived state.
	var/pal_key
	/// Cached UI state for the edited/not-edited directional buttons.
	var/list/dir_states
	/// Direction that active_masks currently represents.
	var/masks_dir
	/// Cached active direction payload sent to TGUI for painting.
	var/list/active_masks
	/// Entry the caches were built against, so a slot/entry swap invalidates them.
	var/datum/customizer_entry/last_entry
	/// Masks stashed while a guide render temporarily hides them from copy_to.
	var/list/render_stash_colormasks
	/// Erased base pixels stashed alongside render_stash_colormasks, so the guide shows the full hairstyle.
	var/list/render_stash_erasemasks
	/// TRUE while a guide render has the entry's masks stashed away.
	var/render_stash_active = FALSE

/datum/custom_hair_ui/New(datum/preferences/prefdata, kind)
	prefs = prefdata
	customizer_type = kind

/datum/custom_hair_ui/Destroy(force)
	if(prefs?.hair_uis && prefs.hair_uis["[customizer_type]"] == src)
		prefs.hair_uis -= "[customizer_type]"
	prefs = null
	customizer_type = null
	edit_bands = null
	pal_entries = null
	pal_colours = null
	dir_states = null
	active_masks = null
	return ..()

/datum/custom_hair_ui/proc/get_entry()
	if(!prefs)
		return null
	var/datum/customizer_entry/entry = prefs.get_customizer_entry_for_customizer_type(customizer_type)
	if(entry != last_entry)
		last_entry = entry
		invalidate_entry_caches()
		edit_bands = list()
	return entry

/datum/custom_hair_ui/proc/invalidate_entry_caches()
	masks_ready = FALSE
	pix_ready = FALSE
	pal_entries = null
	pal_colours = null
	pal_key = null
	dir_states = null
	masks_dir = null
	active_masks = null

/datum/custom_hair_ui/proc/prepare_entry_masks()
	var/datum/customizer_entry/hair/hair_entry = get_entry()
	if(!hair_entry)
		return null
	if(masks_ready || render_stash_active)
		return hair_entry
	hair_entry_masks(hair_entry)
	masks_ready = TRUE
	return hair_entry

/// Repoints the cached palette at the current entry, dropping the snapped paint colour whenever the
/// palette itself changed underneath it.
/datum/custom_hair_ui/proc/sync_palette(datum/customizer_entry/hair/hair_entry)
	var/local_key = hair_palette_key(hair_entry)
	if(local_key == pal_key)
		return
	pal_key = local_key
	pal_entries = hair_palette_entries(hair_entry)
	pal_colours = hair_palette(hair_entry)
	pix_ready = FALSE

/datum/custom_hair_ui/proc/get_palette_entries()
	var/datum/customizer_entry/hair/hair_entry = get_entry()
	if(!hair_entry)
		return list(list("label" = "Hair", "color" = "#FFFFFF"))
	sync_palette(hair_entry)
	return pal_entries

/datum/custom_hair_ui/proc/get_palette_colours()
	var/datum/customizer_entry/hair/hair_entry = get_entry()
	if(!hair_entry)
		return list("#FFFFFF")
	sync_palette(hair_entry)
	return pal_colours

/datum/custom_hair_ui/proc/get_direction_states()
	if(islist(dir_states))
		return dir_states
	var/datum/customizer_entry/hair/hair_entry = prepare_entry()
	if(!hair_entry)
		return list()
	dir_states = list()
	for(var/preview_dir in GLOB.hair_preview_dirs)
		var/edited = !!hairmask_dir_any(hair_entry.colormasks, preview_dir) || !!hairmask_get(hair_entry.erasemasks, preview_dir)
		dir_states += list(list(
			"dir" = preview_dir,
			"label" = hair_dir_label(preview_dir),
			"edited" = edited,
		))
	return dir_states

/datum/custom_hair_ui/proc/get_color_masks(preview_dir)
	if(masks_dir == preview_dir && islist(active_masks))
		return active_masks
	var/datum/customizer_entry/hair/hair_entry = prepare_entry()
	if(!hair_entry)
		return list()
	masks_dir = preview_dir
	active_masks = hairmask_dir_data(hair_entry.colormasks, preview_dir) || list()
	return active_masks

/datum/custom_hair_ui/proc/prepare_entry(norm_color = FALSE)
	var/datum/customizer_entry/hair/hair_entry = prepare_entry_masks()
	if(!hair_entry)
		return null
	if(norm_color && !pix_ready)
		hair_entry.pix_color = nearest_palette_colour(hair_entry.pix_color)
		pix_ready = TRUE
	return hair_entry

/datum/custom_hair_ui/proc/nearest_palette_colour(colour)
	var/list/palette = get_palette_colours()
	return hair_nearest_colour(colour, palette)

/datum/custom_hair_ui/proc/get_icons(reuse_cache = TRUE)
	var/datum/customizer_entry/hair/hair_entry = prepare_entry()
	if(!hair_entry || !hair_entry.accessory_type)
		return null
	var/cache_key = hair_cache_key(hair_entry, customizer_type)
	if(!cache_key)
		return null
	return prefs.hair_cache(hair_entry, cache_key, reuse_cache)

/// URL of the rendered guide for a direction. With `bare` it is the same render without the hairstyle,
/// which the editor shows in place of erased base pixels.
/datum/custom_hair_ui/proc/get_guide_icon(preview_dir, list/base_icons = null, mob/user = null, bare = FALSE)
	if(!hair_dir_valid(preview_dir))
		return null
	if(!base_icons)
		base_icons = get_icons()
	if(!base_icons)
		return null
	var/key = hair_dir_key(preview_dir)
	if(!key)
		return null
	var/guide_key = bare ? "[key]_bare" : key
	var/url_key = "[guide_key]_url"
	var/asset_key = "[guide_key]_asset"
	if(base_icons[asset_key])
		if(base_icons[url_key])
			if(user?.client)
				SSassets.transport.send_assets(user, base_icons[asset_key])
			return base_icons[url_key]
		var/asset_url = hair_asset_url(base_icons[asset_key], user)
		if(!asset_url)
			return null
		base_icons[url_key] = asset_url
		return asset_url
	queue_guide_icon(preview_dir, base_icons)
	return null

/datum/custom_hair_ui/proc/queue_guide_icon(preview_dir, list/base_icons = null)
	if(!hair_dir_valid(preview_dir))
		return
	if(!base_icons)
		base_icons = get_icons()
	if(!base_icons)
		return
	var/key = hair_dir_key(preview_dir)
	if(!key)
		return
	var/pending_key = "[key]_pending"
	if((base_icons["[key]_asset"] && base_icons["[key]_bare_asset"]) || base_icons[pending_key])
		return
	base_icons[pending_key] = TRUE
	INVOKE_ASYNC(src, PROC_REF(build_guide_icon), preview_dir)

/datum/custom_hair_ui/proc/build_guide_icon(preview_dir)
	var/key = hair_dir_key(preview_dir)
	var/list/base_icons = (hair_dir_valid(preview_dir) && prefs) ? get_icons() : null
	if(!key || !base_icons)
		return
	var/pending_key = "[key]_pending"
	var/asset_key = "[key]_asset"
	var/url_key = "[key]_url"
	var/bare_asset_key = "[key]_bare_asset"
	var/bare_url_key = "[key]_bare_url"
	if(base_icons[asset_key] && base_icons[bare_asset_key])
		base_icons -= pending_key
		SStgui.update_uis(src)
		return
	var/datum/customizer_entry/hair/hair_entry = prepare_entry()
	if(!hair_entry)
		base_icons -= pending_key
		return
	hair_entry_masks(hair_entry)
	// grab the dummy before stashing the masks, this call sleeps and the entry must not sit gutted across it
	var/mob/living/carbon/human/dummy/mannequin = generate_or_wait_for_human_dummy(DUMMY_HUMAN_SLOT_PREFERENCES)
	var/icon/cached_icon
	var/icon/bare_icon
	if(mannequin)
		render_stash_colormasks = hair_entry.colormasks
		render_stash_erasemasks = hair_entry.erasemasks
		render_stash_active = TRUE
		hair_entry.colormasks = null
		hair_entry.erasemasks = null
		prefs.copy_to(mannequin, 1, TRUE, TRUE)
		// only restore if nothing wrote the entry while we had it stashed
		if(isnull(hair_entry.colormasks))
			hair_entry.colormasks = render_stash_colormasks
		if(isnull(hair_entry.erasemasks))
			hair_entry.erasemasks = render_stash_erasemasks
		render_stash_active = FALSE
		render_stash_colormasks = null
		render_stash_erasemasks = null
		masks_dir = null
		active_masks = null
		cached_icon = hair_preview_icon(mannequin, preview_dir)
		var/obj/item/bodypart/head = mannequin.get_bodypart(BODY_ZONE_HEAD)
		if(head?.bodypart_features)
			for(var/datum/bodypart_feature/hair/head/hair_feature in head.bodypart_features.Copy())
				head.remove_bodypart_feature(hair_feature)
		bare_icon = hair_preview_icon(mannequin, preview_dir)
		unset_busy_human_dummy(DUMMY_HUMAN_SLOT_PREFERENCES)
	if(cached_icon)
		base_icons[asset_key] = hair_asset(cached_icon)
		base_icons[url_key] = hair_asset_url(base_icons[asset_key])
	if(bare_icon)
		base_icons[bare_asset_key] = hair_asset(bare_icon)
		base_icons[bare_url_key] = hair_asset_url(base_icons[bare_asset_key])
	base_icons -= pending_key
	SStgui.update_uis(src)

/datum/custom_hair_ui/proc/get_edit_band(preview_dir, list/base_icons = null)
	if(!hair_dir_valid(preview_dir))
		return null
	var/key = "[preview_dir]"
	var/list/edit_band = edit_bands?[key]
	if(edit_band)
		return edit_band
	if(!base_icons)
		base_icons = get_icons()
	if(!base_icons)
		return null
	edit_band = hair_edit_band(hair_band_cache(base_icons, preview_dir))
	if(!edit_bands)
		edit_bands = list()
	edit_bands[key] = edit_band
	return edit_band

/datum/custom_hair_ui/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "HairEditor", "Custom Hair")
		ui.open()

/datum/custom_hair_ui/ui_state(mob/user)
	return GLOB.tgui_always_state

/datum/custom_hair_ui/ui_static_data(mob/user)
	var/datum/customizer_entry/hair/hair_entry = prepare_entry(TRUE)
	if(!hair_entry || !hair_entry.accessory_type)
		return list("ready" = FALSE)
	var/list/base_icons = get_icons()
	if(!base_icons)
		return list("ready" = FALSE)
	var/list/direction_icons = list()
	for(var/preview_dir in GLOB.hair_preview_dirs)
		var/list/edit_band = get_edit_band(preview_dir, base_icons)
		if(!edit_band)
			return list("ready" = FALSE)
		direction_icons += list(list(
			"dir" = preview_dir,
			"label" = hair_dir_label(preview_dir),
			"icon" = (preview_dir == active_dir) ? get_guide_icon(preview_dir, base_icons, user) : null,
			"editMinX" = edit_band["minX"],
			"editMaxX" = edit_band["maxX"],
			"editMinY" = edit_band["minY"],
			"editMaxY" = edit_band["maxY"],
		))
	return list(
		"ready" = TRUE,
		"baseColor" = hair_entry.hair_color,
		"directionIcons" = direction_icons,
	)

/datum/custom_hair_ui/ui_data(mob/user)
	var/datum/customizer_entry/hair/hair_entry = prepare_entry(TRUE)
	if(!hair_entry || !hair_entry.accessory_type)
		return list("ready" = FALSE)
	return list(
		"ready" = TRUE,
		"activeDir" = active_dir,
		"activeLabel" = hair_dir_label(active_dir),
		"baseColor" = hair_entry.hair_color,
		"palette" = get_palette_entries(),
		"paintColor" = hair_entry.pix_color,
		"activeGuideIcon" = get_guide_icon(active_dir, user = user),
		"activeBareIcon" = get_guide_icon(active_dir, user = user, bare = TRUE),
		"activeColorMasks" = get_color_masks(active_dir),
		"activeEraseMask" = hairmask_get(hair_entry.erasemasks, active_dir),
		"directions" = get_direction_states(),
	)

/datum/custom_hair_ui/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	if(..())
		return TRUE
	var/datum/customizer_entry/hair/hair_entry = prepare_entry(TRUE)
	if(!hair_entry)
		return TRUE
	var/dir = text2num(params["dir"])
	if(!hair_dir_valid(dir))
		dir = active_dir
	switch(action)
		if("set_dir")
			active_dir = dir
			return TRUE
		if("set_color")
			hair_entry.pix_color = nearest_palette_colour(params["color"])
			pix_ready = TRUE
			return TRUE
		if("clear")
			hair_clear(hair_entry)
			if(render_stash_active)
				render_stash_colormasks = null
				render_stash_erasemasks = null
			invalidate_entry_caches()
			prepare_entry(TRUE)
			dirty = TRUE
			return TRUE
		if("plot_commit")
			var/list/base_icons = get_icons()
			if(!base_icons)
				return TRUE
			var/list/edit_band = get_edit_band(dir, base_icons)
			if(!edit_band)
				return TRUE
			var/list/dir_layers = list()
			var/list/color_masks = params["colorMasks"]
			if(islist(color_masks))
				for(var/list/layer in color_masks)
					if(!islist(layer))
						continue
					var/color = nearest_palette_colour(layer["color"])
					var/mask = hairmask_crop_y(layer["mask"], edit_band["minY"], edit_band["maxY"])
					if(!color || !mask)
						continue
					dir_layers += list(list(
						"color" = color,
						"mask" = mask,
					))
			active_dir = dir
			var/list/base_colormasks = hair_entry.colormasks
			if(render_stash_active && isnull(base_colormasks))
				// a guide render has the masks stashed, build on the stash so other directions survive
				base_colormasks = render_stash_colormasks
			var/list/next_colormasks = hairmask_dir_replace(base_colormasks, dir, dir_layers)
			if(next_colormasks != base_colormasks)
				hair_entry.custom_mask_version++
			hair_entry.colormasks = next_colormasks
			if(render_stash_active)
				render_stash_colormasks = next_colormasks
			// Erased base pixels of this direction are committed together with the painted ones.
			var/list/base_erasemasks = hair_entry.erasemasks
			if(render_stash_active && isnull(base_erasemasks))
				base_erasemasks = render_stash_erasemasks
			var/old_erase_mask = hairmask_get(base_erasemasks, dir)
			var/new_erase_mask = hairmask_crop_y(params["eraseMask"], edit_band["minY"], edit_band["maxY"])
			if(old_erase_mask != new_erase_mask)
				var/list/next_erasemasks = hairmask_put(base_erasemasks?.Copy(), dir, new_erase_mask)
				hair_entry.erasemasks = next_erasemasks
				hair_entry.custom_mask_version++
				if(render_stash_active)
					render_stash_erasemasks = next_erasemasks
			invalidate_entry_caches()
			prepare_entry(TRUE)
			dirty = TRUE
			return TRUE
		if("close")
			if(ui)
				ui.close()
			else
				qdel(src)
			return TRUE
	return FALSE

/datum/custom_hair_ui/ui_close(mob/user)
	. = ..()
	// detach now so an instant reopen builds a fresh UI instead of resolving this dying one
	if(prefs?.hair_uis && prefs.hair_uis["[customizer_type]"] == src)
		prefs.hair_uis -= "[customizer_type]"
	if(!prefs || !dirty || !user?.client)
		QDEL_IN(src, 1)
		return
	var/datum/preferences/local_prefs = prefs
	var/current_tab = local_prefs.current_tab
	INVOKE_ASYNC(local_prefs, TYPE_PROC_REF(/datum/preferences, refresh_hair_windows), user, current_tab)
	QDEL_IN(src, 1)

/datum/customizer/bodypart_feature/hair/facial
	abstract_type = /datum/customizer/bodypart_feature/hair/facial
	name = "Facial Hair"

/datum/customizer/bodypart_feature/hair/facial/is_allowed(datum/preferences/prefs)
	return (prefs.gender == MALE)

/datum/customizer_choice/bodypart_feature/hair/facial
	abstract_type = /datum/customizer_choice/bodypart_feature/hair/facial
	name = "Facial Hair"
	feature_type = /datum/bodypart_feature/hair/facial
	customizer_entry_type = /datum/customizer_entry/hair/facial

/datum/customizer/bodypart_feature/hair/head/humanoid
	customizer_choices = list(/datum/customizer_choice/bodypart_feature/hair/head/humanoid)

/datum/customizer_choice/bodypart_feature/hair/head/humanoid
	default_accessory = /datum/sprite_accessory/hair/head/bald
	sprite_accessories = list(
		/datum/sprite_accessory/hair/head/shorthaireighties,
		/datum/sprite_accessory/hair/head/shorthaireighties_alt,
		/datum/sprite_accessory/hair/head/adventurer,
		/datum/sprite_accessory/hair/head/afro,
		/datum/sprite_accessory/hair/head/afro_large,
		/datum/sprite_accessory/hair/head/afro2,
		/datum/sprite_accessory/hair/head/antenna,
		/datum/sprite_accessory/hair/head/aki,
		/datum/sprite_accessory/hair/head/alchemist,
		/datum/sprite_accessory/hair/head/alsoprotagonist,
		/datum/sprite_accessory/hair/head/amazon,
		/datum/sprite_accessory/hair/head/amazon_f,
		/datum/sprite_accessory/hair/head/archivist_f,
		/datum/sprite_accessory/hair/head/astolfo,
		/datum/sprite_accessory/hair/head/astolfo_f,
		/datum/sprite_accessory/hair/head/bald,
		/datum/sprite_accessory/hair/head/baldfade,
		/datum/sprite_accessory/hair/head/balding,
		/datum/sprite_accessory/hair/head/barbarian_f,
		/datum/sprite_accessory/hair/head/barmaid,
		/datum/sprite_accessory/hair/head/baum,
		/datum/sprite_accessory/hair/head/beachwave,
		/datum/sprite_accessory/hair/head/beartails_f,
		/datum/sprite_accessory/hair/head/bedheadv4,
		/datum/sprite_accessory/hair/head/bedhead,
		/datum/sprite_accessory/hair/head/bedheadlong,
		/datum/sprite_accessory/hair/head/bedheadlongest,
		/datum/sprite_accessory/hair/head/bedhead2,
		/datum/sprite_accessory/hair/head/bedhead3,
		/datum/sprite_accessory/hair/head/beekeeper,
		/datum/sprite_accessory/hair/head/beehive,
		/datum/sprite_accessory/hair/head/beehive2,
		/datum/sprite_accessory/hair/head/bishonen,
		/datum/sprite_accessory/hair/head/bluntbangs,
		/datum/sprite_accessory/hair/head/bluntbangs_alt,
		/datum/sprite_accessory/hair/head/bob_f,
		/datum/sprite_accessory/hair/head/bob_mane,
		/datum/sprite_accessory/hair/head/bob_rt,
		/datum/sprite_accessory/hair/head/bobcurl,
		/datum/sprite_accessory/hair/head/bob,
		/datum/sprite_accessory/hair/head/bob2,
		/datum/sprite_accessory/hair/head/bob3,
		/datum/sprite_accessory/hair/head/bob4,
		/datum/sprite_accessory/hair/head/boddicker,
		/datum/sprite_accessory/hair/head/bog,
		/datum/sprite_accessory/hair/head/boss,
		/datum/sprite_accessory/hair/head/bowlcut,
		/datum/sprite_accessory/hair/head/bowlcut2,
		/datum/sprite_accessory/hair/head/braid,
		/datum/sprite_accessory/hair/head/not_floorlength_braid,
		/datum/sprite_accessory/hair/head/lowbraid,
		/datum/sprite_accessory/hair/head/shortbraid,
		/datum/sprite_accessory/hair/head/braided,
		/datum/sprite_accessory/hair/head/front_braid,
		/datum/sprite_accessory/hair/head/braided_manbun,
		/datum/sprite_accessory/hair/head/braided_sidetail,
		/datum/sprite_accessory/hair/head/braidtail,
		/datum/sprite_accessory/hair/head/brother,
		/datum/sprite_accessory/hair/head/bubblebraids,
		/datum/sprite_accessory/hair/head/bubblebraids_v2,
		/datum/sprite_accessory/hair/head/largebun,
		/datum/sprite_accessory/hair/head/lowbun,
		/datum/sprite_accessory/hair/head/tightbun,
		/datum/sprite_accessory/hair/head/bun,
		/datum/sprite_accessory/hair/head/bun2,
		/datum/sprite_accessory/hair/head/bun3,
		/datum/sprite_accessory/hair/head/buns_f,
		/datum/sprite_accessory/hair/head/bushy,
		/datum/sprite_accessory/hair/head/bushy_alt,
		/datum/sprite_accessory/hair/head/business,
		/datum/sprite_accessory/hair/head/business2,
		/datum/sprite_accessory/hair/head/business3,
		/datum/sprite_accessory/hair/head/business4,
		/datum/sprite_accessory/hair/head/buzz,
		/datum/sprite_accessory/hair/head/casual,
		/datum/sprite_accessory/hair/head/cavehead,
		/datum/sprite_accessory/hair/head/cia,
		/datum/sprite_accessory/hair/head/coffeehouse,
		/datum/sprite_accessory/hair/head/combover,
		/datum/sprite_accessory/hair/head/comet,
		/datum/sprite_accessory/hair/head/conscript,
		/datum/sprite_accessory/hair/head/cornrowbraid,
		/datum/sprite_accessory/hair/head/cornrowbun,
		/datum/sprite_accessory/hair/head/cornrowdualtail,
		/datum/sprite_accessory/hair/head/cornrows1,
		/datum/sprite_accessory/hair/head/cornrows2,
		/datum/sprite_accessory/hair/head/cotton,
		/datum/sprite_accessory/hair/head/cottonalt,
		/datum/sprite_accessory/hair/head/crew,
		/datum/sprite_accessory/hair/head/curls,
		/datum/sprite_accessory/hair/head/curly_f,
		/datum/sprite_accessory/hair/head/curlybob,
		/datum/sprite_accessory/hair/head/curlylocs,
		/datum/sprite_accessory/hair/head/curtains,
		/datum/sprite_accessory/hair/head/cut,
		/datum/sprite_accessory/hair/head/damsel,
		/datum/sprite_accessory/hair/head/dandpompadour,
		/datum/sprite_accessory/hair/head/darkknight,
		/datum/sprite_accessory/hair/head/dave,
		/datum/sprite_accessory/hair/head/dawn,
		/datum/sprite_accessory/hair/head/delver,
		/datum/sprite_accessory/hair/head/devillock,
		/datum/sprite_accessory/hair/head/diagonalbangs,
		/datum/sprite_accessory/hair/head/dome,
		/datum/sprite_accessory/hair/head/doublebun,
		/datum/sprite_accessory/hair/head/dreadlocks,
		/datum/sprite_accessory/hair/head/t_dreadlocks,
		/datum/sprite_accessory/hair/head/dreadlocks_long,
		/datum/sprite_accessory/hair/head/dreadlocksmessy,
		/datum/sprite_accessory/hair/head/drillhairextended,
		/datum/sprite_accessory/hair/head/drillhair,
		/datum/sprite_accessory/hair/head/dualtwists,
		/datum/sprite_accessory/hair/head/twistbun,
		/datum/sprite_accessory/hair/head/dunes,
		/datum/sprite_accessory/hair/head/emma,
		/datum/sprite_accessory/hair/head/emo,
		/datum/sprite_accessory/hair/head/emo2,
		/datum/sprite_accessory/hair/head/emofringe,
		/datum/sprite_accessory/hair/head/longemo,
		/datum/sprite_accessory/hair/head/emo_long,
		/datum/sprite_accessory/hair/head/emperor,
		/datum/sprite_accessory/hair/head/empress,
		/datum/sprite_accessory/hair/head/empress_f,
		/datum/sprite_accessory/hair/head/highfade,
		/datum/sprite_accessory/hair/head/lowfade,
		/datum/sprite_accessory/hair/head/medfade,
		/datum/sprite_accessory/hair/head/nofade,
		/datum/sprite_accessory/hair/head/fancy_elf,
		/datum/sprite_accessory/hair/head/fancy_elf_f,
		/datum/sprite_accessory/hair/head/farmday,
		/datum/sprite_accessory/hair/head/father,
		/datum/sprite_accessory/hair/head/fatherless,
		/datum/sprite_accessory/hair/head/fatherless2,
		/datum/sprite_accessory/hair/head/feather,
		/datum/sprite_accessory/hair/head/fir,
		/datum/sprite_accessory/hair/head/flair,
		/datum/sprite_accessory/hair/head/flatpressed,
		/datum/sprite_accessory/hair/head/flattop_big,
		/datum/sprite_accessory/hair/head/flattop,
		/datum/sprite_accessory/hair/head/flow_hair,
		/datum/sprite_accessory/hair/head/fluffball,
		/datum/sprite_accessory/hair/head/fluffy,
		/datum/sprite_accessory/hair/head/fluffylong,
		/datum/sprite_accessory/hair/head/fluffyovereye,
		/datum/sprite_accessory/hair/head/fluffyshort,
		/datum/sprite_accessory/hair/head/foreigner,
		/datum/sprite_accessory/hair/head/forelock,
		/datum/sprite_accessory/hair/head/forester,
		/datum/sprite_accessory/hair/head/forged,
		/datum/sprite_accessory/hair/head/forsaken,
		/datum/sprite_accessory/hair/head/fortuneteller,
		/datum/sprite_accessory/hair/head/free_spirit,
		/datum/sprite_accessory/hair/head/gelled,
		/datum/sprite_accessory/hair/head/gentle,
		/datum/sprite_accessory/hair/head/ghast,
		/datum/sprite_accessory/hair/head/ghastly_f,
		/datum/sprite_accessory/hair/head/glamourh,
		/datum/sprite_accessory/hair/head/gloomy,
		/datum/sprite_accessory/hair/head/gloomy_long,
		/datum/sprite_accessory/hair/head/gloomy_medium,
		/datum/sprite_accessory/hair/head/gloomylong,
		/datum/sprite_accessory/hair/head/gloomy_short,
		/datum/sprite_accessory/hair/head/gnomish_f,
		/datum/sprite_accessory/hair/head/graceful,
		/datum/sprite_accessory/hair/head/grenzelcut,
		/datum/sprite_accessory/hair/head/gronnbraid,
		/datum/sprite_accessory/hair/head/grumpy_f,
		/datum/sprite_accessory/hair/head/guildupdo,
		/datum/sprite_accessory/hair/head/hairfre,
		/datum/sprite_accessory/hair/head/halfbang,
		/datum/sprite_accessory/hair/head/halfbang2,
		/datum/sprite_accessory/hair/head/halfshaved,
		/datum/sprite_accessory/hair/head/halfshave_glamorous,
		/datum/sprite_accessory/hair/head/halfshave_glamorous_alt,
		/datum/sprite_accessory/hair/head/halfshave_long,
		/datum/sprite_accessory/hair/head/halfshave_long_alt,
		/datum/sprite_accessory/hair/head/halfshave_messy,
		/datum/sprite_accessory/hair/head/halfshave_messy_alt,
		/datum/sprite_accessory/hair/head/halfshave_messylong,
		/datum/sprite_accessory/hair/head/halfshave_messylong_alt,
		/datum/sprite_accessory/hair/head/hearth_f,
		/datum/sprite_accessory/hair/head/hedgehog,
		/datum/sprite_accessory/hair/head/heiress,
		/datum/sprite_accessory/hair/head/helmet,
		/datum/sprite_accessory/hair/head/highlander,
		/datum/sprite_accessory/hair/head/hime,
		/datum/sprite_accessory/hair/head/himecut,
		/datum/sprite_accessory/hair/head/shorthime,
		/datum/sprite_accessory/hair/head/himecut2,
		/datum/sprite_accessory/hair/head/himeup,
		/datum/sprite_accessory/hair/head/hitop,
		/datum/sprite_accessory/hair/head/homely,
		/datum/sprite_accessory/hair/head/homely_f,
		/datum/sprite_accessory/hair/head/homewaifu,
		/datum/sprite_accessory/hair/head/hornet,
		/datum/sprite_accessory/hair/head/hprotagonist,
		/datum/sprite_accessory/hair/head/hunter,
		/datum/sprite_accessory/hair/head/hyenamane,
		/datum/sprite_accessory/hair/head/hyenamaneshort,
		/datum/sprite_accessory/hair/head/inari,
		/datum/sprite_accessory/hair/head/innocent_curls,
		/datum/sprite_accessory/hair/head/jade,
		/datum/sprite_accessory/hair/head/jay,
		/datum/sprite_accessory/hair/head/jensen,
		/datum/sprite_accessory/hair/head/joestar,
		/datum/sprite_accessory/hair/head/junia_tief_f,
		/datum/sprite_accessory/hair/head/kajam,
		/datum/sprite_accessory/hair/head/kandake,
		/datum/sprite_accessory/hair/head/keanu,
		/datum/sprite_accessory/hair/head/kepthair,
		/datum/sprite_accessory/hair/head/kobeni_1,
		/datum/sprite_accessory/hair/head/kobeni_2,
		/datum/sprite_accessory/hair/head/kobeni_tail,
		/datum/sprite_accessory/hair/head/kusanagi_alt,
		/datum/sprite_accessory/hair/head/kusangi,
		/datum/sprite_accessory/hair/head/lady_f,
		/datum/sprite_accessory/hair/head/lakkaribun,
		/datum/sprite_accessory/hair/head/lakkaricut,
		/datum/sprite_accessory/hair/head/landlord,
		/datum/sprite_accessory/hair/head/lion,
		/datum/sprite_accessory/hair/head/lizbeth,
		/datum/sprite_accessory/hair/head/locs,
		/datum/sprite_accessory/hair/head/lone_wolfcut,
		/datum/sprite_accessory/hair/head/long4,
		/datum/sprite_accessory/hair/head/longbangs,
		/datum/sprite_accessory/hair/head/longbraids,
		/datum/sprite_accessory/hair/head/longfringe,
		/datum/sprite_accessory/hair/head/long,
		/datum/sprite_accessory/hair/head/long2,
		/datum/sprite_accessory/hair/head/long3,
		/datum/sprite_accessory/hair/head/long_over_eye,
		/datum/sprite_accessory/hair/head/long_over_eye_alt,
		/datum/sprite_accessory/hair/head/longstraightponytail,
		/datum/sprite_accessory/hair/head/sidepartlongalt,
		/datum/sprite_accessory/hair/head/longtails,
		/datum/sprite_accessory/hair/head/loosebraid_f,
		/datum/sprite_accessory/hair/head/lover_tief_m,
		/datum/sprite_accessory/hair/head/rainbow_dash,
		/datum/sprite_accessory/hair/head/maid_f,
		/datum/sprite_accessory/hair/head/maiden_f,
		/datum/sprite_accessory/hair/head/majestic,
		/datum/sprite_accessory/hair/head/majestic_f,
		/datum/sprite_accessory/hair/head/majestic_dwarf,
		/datum/sprite_accessory/hair/head/majestic_elf,
		/datum/sprite_accessory/hair/head/makoto,
		/datum/sprite_accessory/hair/head/manbun,
		/datum/sprite_accessory/hair/head/martial,
		/datum/sprite_accessory/hair/head/martyr,
		/datum/sprite_accessory/hair/head/mediumbraid,
		/datum/sprite_accessory/hair/head/mediumlocs,
		/datum/sprite_accessory/hair/head/megaeyebrows,
		/datum/sprite_accessory/hair/head/mermaid,
		/datum/sprite_accessory/hair/head/messy,
		/datum/sprite_accessory/hair/head/mediumessy,
		/datum/sprite_accessory/hair/head/messy_rt,
		/datum/sprite_accessory/hair/head/messylocs,
		/datum/sprite_accessory/hair/head/modern,
		/datum/sprite_accessory/hair/head/modern2,
		/datum/sprite_accessory/hair/head/mohawk,
		/datum/sprite_accessory/hair/head/unshavenmohawk,
		/datum/sprite_accessory/hair/head/reversemohawk,
		/datum/sprite_accessory/hair/head/monk,
		/datum/sprite_accessory/hair/head/morning,
		/datum/sprite_accessory/hair/head/mulder,
		/datum/sprite_accessory/hair/head/mystery_f,
		/datum/sprite_accessory/hair/head/nest,
		/datum/sprite_accessory/hair/head/newyou,
		/datum/sprite_accessory/hair/head/nimrod,
		/datum/sprite_accessory/hair/head/nimue,
		/datum/sprite_accessory/hair/head/nitori,
		/datum/sprite_accessory/hair/head/nobility,
		/datum/sprite_accessory/hair/head/noblesse_f,
		/datum/sprite_accessory/hair/head/nomadic,
		/datum/sprite_accessory/hair/head/novice,
		/datum/sprite_accessory/hair/head/odango,
		/datum/sprite_accessory/hair/head/ombre,
		/datum/sprite_accessory/hair/head/oneshoulder,
		/datum/sprite_accessory/hair/head/orc_f,
		/datum/sprite_accessory/hair/head/over_eye,
		/datum/sprite_accessory/hair/head/oxton,
		/datum/sprite_accessory/hair/head/parted,
		/datum/sprite_accessory/hair/head/partedside,
		/datum/sprite_accessory/hair/head/performer_tief_f,
		/datum/sprite_accessory/hair/head/phoenix,
		/datum/sprite_accessory/hair/head/phoenix_half_shaven,
		/datum/sprite_accessory/hair/head/pigtails,
		/datum/sprite_accessory/hair/head/kagami,
		/datum/sprite_accessory/hair/head/pigtails2,
		/datum/sprite_accessory/hair/head/pigtails3,
		/datum/sprite_accessory/hair/head/pirate,
		/datum/sprite_accessory/hair/head/pixie_f,
		/datum/sprite_accessory/hair/head/pixie,
		/datum/sprite_accessory/hair/head/playful,
		/datum/sprite_accessory/hair/head/poet,
		/datum/sprite_accessory/hair/head/pompadour,
		/datum/sprite_accessory/hair/head/bigpompadour,
		/datum/sprite_accessory/hair/head/ponytail1,
		/datum/sprite_accessory/hair/head/countryponytailalt,
		/datum/sprite_accessory/hair/head/countryponytail,
		/datum/sprite_accessory/hair/head/fringetail,
		/datum/sprite_accessory/hair/head/highponytail,
		/datum/sprite_accessory/hair/head/longponytail,
		/datum/sprite_accessory/hair/head/stail,
		/datum/sprite_accessory/hair/head/sidetail,
		/datum/sprite_accessory/hair/head/sidetail2,
		/datum/sprite_accessory/hair/head/sidetail3,
		/datum/sprite_accessory/hair/head/sidetail4,
		/datum/sprite_accessory/hair/head/ponytail_witcheralt,
		/datum/sprite_accessory/hair/head/ponytailwitcher,
		/datum/sprite_accessory/hair/head/ponytail2,
		/datum/sprite_accessory/hair/head/ponytail3,
		/datum/sprite_accessory/hair/head/ponytail4,
		/datum/sprite_accessory/hair/head/ponytail5,
		/datum/sprite_accessory/hair/head/ponytail6,
		/datum/sprite_accessory/hair/head/ponytail7,
		/datum/sprite_accessory/hair/head/ponytail8,
		/datum/sprite_accessory/hair/head/poofy,
		/datum/sprite_accessory/hair/head/poofycurls,
		/datum/sprite_accessory/hair/head/poofypoms,
		/datum/sprite_accessory/hair/head/princely,
		/datum/sprite_accessory/hair/head/puffdouble,
		/datum/sprite_accessory/hair/head/puffleft,
		/datum/sprite_accessory/hair/head/puffright,
		/datum/sprite_accessory/hair/head/queenly_f,
		/datum/sprite_accessory/hair/head/quiff,
		/datum/sprite_accessory/hair/head/indigo_zap,
		/datum/sprite_accessory/hair/head/indigo_zapalt,
		/datum/sprite_accessory/hair/head/renard,
		/datum/sprite_accessory/hair/head/rogue,
		/datum/sprite_accessory/hair/head/romantic,
		/datum/sprite_accessory/hair/head/ronin,
		/datum/sprite_accessory/hair/head/rows1,
		/datum/sprite_accessory/hair/head/rows2,
		/datum/sprite_accessory/hair/head/rowbraid,
		/datum/sprite_accessory/hair/head/rowbun,
		/datum/sprite_accessory/hair/head/rowdualtail,
		/datum/sprite_accessory/hair/head/royalcurls,
		/datum/sprite_accessory/hair/head/runt,
		/datum/sprite_accessory/hair/head/sabitsuki,
		/datum/sprite_accessory/hair/head/sabitsuki_ponytail,
		/datum/sprite_accessory/hair/head/samurai,
		/datum/sprite_accessory/hair/head/sandcrop,
		/datum/sprite_accessory/hair/head/scout,
		/datum/sprite_accessory/hair/head/scruffy,
		/datum/sprite_accessory/hair/head/shaved,
		/datum/sprite_accessory/hair/head/shavedmohawk,
		/datum/sprite_accessory/hair/head/mohawk_shaved,
		/datum/sprite_accessory/hair/head/shavedpart,
		/datum/sprite_accessory/hair/head/shieldsister,
		/datum/sprite_accessory/hair/head/shopkeep,
		/datum/sprite_accessory/hair/head/shortbangs,
		/datum/sprite_accessory/hair/head/short,
		/datum/sprite_accessory/hair/head/shorthair2,
		/datum/sprite_accessory/hair/head/shorthair3,
		/datum/sprite_accessory/hair/head/shorthair4,
		/datum/sprite_accessory/hair/head/shorthair6,
		/datum/sprite_accessory/hair/head/shorthair7,
		/datum/sprite_accessory/hair/head/rosa,
		/datum/sprite_accessory/hair/head/shortlocs,
		/datum/sprite_accessory/hair/head/badlycut,
		/datum/sprite_accessory/hair/head/shoulderlength,
		/datum/sprite_accessory/hair/head/shrine_priestess,
		/datum/sprite_accessory/hair/head/sidebraid,
		/datum/sprite_accessory/hair/head/sidecut,
		/datum/sprite_accessory/hair/head/sideways_ponytail,
		/datum/sprite_accessory/hair/head/simple,
		/datum/sprite_accessory/hair/head/simple_long,
		/datum/sprite_accessory/hair/head/simple_short,
		/datum/sprite_accessory/hair/head/singlebraid,
		/datum/sprite_accessory/hair/head/skinhead,
		/datum/sprite_accessory/hair/head/skunky,
		/datum/sprite_accessory/hair/head/sleek,
		/datum/sprite_accessory/hair/head/protagonist,
		/datum/sprite_accessory/hair/head/slightlymessy,
		/datum/sprite_accessory/hair/head/snowdriftbangs,
		/datum/sprite_accessory/hair/head/sodden,
		/datum/sprite_accessory/hair/head/soilbride_f,
		/datum/sprite_accessory/hair/head/son,
		/datum/sprite_accessory/hair/head/son2,
		/datum/sprite_accessory/hair/head/southern,
		/datum/sprite_accessory/hair/head/spicy,
		/datum/sprite_accessory/hair/head/spiky,
		/datum/sprite_accessory/hair/head/spiky2,
		/datum/sprite_accessory/hair/head/spiky3,
		/datum/sprite_accessory/hair/head/squire,
		/datum/sprite_accessory/hair/head/squire_f,
		/datum/sprite_accessory/hair/head/stacy,
		/datum/sprite_accessory/hair/head/stacybun,
		/datum/sprite_accessory/hair/head/steppeman,
		/datum/sprite_accessory/hair/head/steward,
		/datum/sprite_accessory/hair/head/straight_floor_length,
		/datum/sprite_accessory/hair/head/straightlong,
		/datum/sprite_accessory/hair/head/straightovereye,
		/datum/sprite_accessory/hair/head/straightshort,
		/datum/sprite_accessory/hair/head/straightside,
		/datum/sprite_accessory/hair/head/strand,
		/datum/sprite_accessory/hair/head/strict,
		/datum/sprite_accessory/hair/head/strict_long,
		/datum/sprite_accessory/hair/head/strict_short,
		/datum/sprite_accessory/hair/head/suave,
		/datum/sprite_accessory/hair/head/beautiful,
		/datum/sprite_accessory/hair/head/swain,
		/datum/sprite_accessory/hair/head/swept,
		/datum/sprite_accessory/hair/head/swept2,
		/datum/sprite_accessory/hair/head/tails_f,
		/datum/sprite_accessory/hair/head/tangled_curls,
		/datum/sprite_accessory/hair/head/tapstersbun,
		/datum/sprite_accessory/hair/head/taro,
		/datum/sprite_accessory/hair/head/thescientist,
		/datum/sprite_accessory/hair/head/the_talker,
		/datum/sprite_accessory/hair/head/thickcurly,
		/datum/sprite_accessory/hair/head/thicklong,
		/datum/sprite_accessory/hair/head/thicklong_alt,
		/datum/sprite_accessory/hair/head/thickshort,
		/datum/sprite_accessory/hair/head/thinning,
		/datum/sprite_accessory/hair/head/thinningfront,
		/datum/sprite_accessory/hair/head/thinningrear,
		/datum/sprite_accessory/hair/head/tied,
		/datum/sprite_accessory/hair/head/tied2,
		/datum/sprite_accessory/hair/head/tiedup_f,
		/datum/sprite_accessory/hair/head/tomboy_f,
		/datum/sprite_accessory/hair/head/tomboy2_f,
		/datum/sprite_accessory/hair/head/rogue_f,
		/datum/sprite_accessory/hair/head/topknot,
		/datum/sprite_accessory/hair/head/tressshoulder,
		/datum/sprite_accessory/hair/head/trimflat,
		/datum/sprite_accessory/hair/head/trimmed,
		/datum/sprite_accessory/hair/head/trimmed_alt,
		/datum/sprite_accessory/hair/head/triplebuns,
		/datum/sprite_accessory/hair/head/troubadour,
		/datum/sprite_accessory/hair/head/tsidecut,
		/datum/sprite_accessory/hair/head/knots,
		/datum/sprite_accessory/hair/head/twintail_floor,
		/datum/sprite_accessory/hair/head/twintails,
		/datum/sprite_accessory/hair/head/undercut,
		/datum/sprite_accessory/hair/head/undercutleft,
		/datum/sprite_accessory/hair/head/undercutright,
		/datum/sprite_accessory/hair/head/unkempt_curls,
		/datum/sprite_accessory/hair/head/unkept,
		/datum/sprite_accessory/hair/head/updo,
		/datum/sprite_accessory/hair/head/updo_f,
		/datum/sprite_accessory/hair/head/vagabond,
		/datum/sprite_accessory/hair/head/longer,
		/datum/sprite_accessory/hair/head/longest,
		/datum/sprite_accessory/hair/head/longest2,
		/datum/sprite_accessory/hair/head/longestalt,
		/datum/sprite_accessory/hair/head/veryshortovereye,
		/datum/sprite_accessory/hair/head/viper,
		/datum/sprite_accessory/hair/head/volaju,
		/datum/sprite_accessory/hair/head/warlady,
		/datum/sprite_accessory/hair/head/waterfield,
		/datum/sprite_accessory/hair/head/wavylong,
		/datum/sprite_accessory/hair/head/wavyovereye,
		/datum/sprite_accessory/hair/head/wild_fluff,
		/datum/sprite_accessory/hair/head/wildside,
		/datum/sprite_accessory/hair/head/willow,
		/datum/sprite_accessory/hair/head/willowtree,
		/datum/sprite_accessory/hair/head/wisp,
		/datum/sprite_accessory/hair/head/wisp_f,
		/datum/sprite_accessory/hair/head/wispy,
		/datum/sprite_accessory/hair/head/wolfcut,
		/datum/sprite_accessory/hair/head/yakuza,
		/datum/sprite_accessory/hair/head/mcsqueeb,
		/datum/sprite_accessory/hair/head/ziegler,
		/datum/sprite_accessory/hair/head/zoey,
		/datum/sprite_accessory/hair/head/zone
		)

/datum/customizer_choice/bodypart_feature/hair/head/humanoid/get_random_accessory(datum/customizer_entry/entry, datum/preferences/prefs)
	return pick(sprite_accessories)

/datum/customizer_choice/bodypart_feature/hair/head/humanoid/on_randomize_entry(datum/customizer_entry/entry, datum/preferences/prefs)
	var/datum/customizer_entry/hair/hair_entry = entry
	var/color = pick(HAIR_COLOR_LIST)
	hair_entry.hair_color = color

/datum/customizer/bodypart_feature/hair/head/humanoid/bald_default
	customizer_choices = list(/datum/customizer_choice/bodypart_feature/hair/head/humanoid/bald_default)

/datum/customizer_choice/bodypart_feature/hair/head/humanoid/bald_default/get_random_accessory(datum/customizer_entry/entry, datum/preferences/prefs)
	return /datum/sprite_accessory/hair/head/bald

/datum/customizer/bodypart_feature/hair/facial/humanoid
	customizer_choices = list(/datum/customizer_choice/bodypart_feature/hair/facial/humanoid)

/datum/customizer_choice/bodypart_feature/hair/facial/humanoid
	sprite_accessories = list(
		/datum/sprite_accessory/hair/facial/shaved,
		/datum/sprite_accessory/hair/facial/abe,
		/datum/sprite_accessory/hair/facial/brokenman,
		/datum/sprite_accessory/hair/facial/chinstrap,
		/datum/sprite_accessory/hair/facial/dwarf,
		/datum/sprite_accessory/hair/facial/fullbeard,
		/datum/sprite_accessory/hair/facial/croppedfullbeard,
		/datum/sprite_accessory/hair/facial/gt,
		/datum/sprite_accessory/hair/facial/hip,
		/datum/sprite_accessory/hair/facial/jensen,
		/datum/sprite_accessory/hair/facial/neckbeard,
		/datum/sprite_accessory/hair/facial/vlongbeard,
		/datum/sprite_accessory/hair/facial/muttonmus,
		/datum/sprite_accessory/hair/facial/martialartist,
		/datum/sprite_accessory/hair/facial/chinlessbeard,
		/datum/sprite_accessory/hair/facial/moonshiner,
		/datum/sprite_accessory/hair/facial/longbeard,
		/datum/sprite_accessory/hair/facial/volaju,
		/datum/sprite_accessory/hair/facial/threeoclock,
		/datum/sprite_accessory/hair/facial/fiveoclock,
		/datum/sprite_accessory/hair/facial/sevenoclock,
		/datum/sprite_accessory/hair/facial/sevenoclockm,
		/datum/sprite_accessory/hair/facial/stubble,
		/datum/sprite_accessory/hair/facial/pipe,
		/datum/sprite_accessory/hair/facial/knightly,
		/datum/sprite_accessory/hair/facial/manly,
		/datum/sprite_accessory/hair/facial/viking,
		/datum/sprite_accessory/hair/facial/moustache,
		/datum/sprite_accessory/hair/facial/fiveoclockmoustache,
		/datum/sprite_accessory/hair/facial/pencilstache,
		/datum/sprite_accessory/hair/facial/smallstache,
		/datum/sprite_accessory/hair/facial/walrus,
		/datum/sprite_accessory/hair/facial/fu,
		/datum/sprite_accessory/hair/facial/hogan,
		/datum/sprite_accessory/hair/facial/selleck,
		/datum/sprite_accessory/hair/facial/chaplin,
		/datum/sprite_accessory/hair/facial/vandyke,
		/datum/sprite_accessory/hair/facial/watson,
		/datum/sprite_accessory/hair/facial/sideburn,
		/datum/sprite_accessory/hair/facial/burns,
		/datum/sprite_accessory/hair/facial/elvis,
		/datum/sprite_accessory/hair/facial/mutton,
		)

/datum/customizer_choice/bodypart_feature/hair/facial/humanoid/get_random_accessory(datum/customizer_entry/entry, datum/preferences/prefs)
	if(prefs.gender == MALE)
		return pick(sprite_accessories)
	else
		return /datum/sprite_accessory/hair/facial/shaved

/datum/customizer_choice/bodypart_feature/hair/facial/humanoid/on_randomize_entry(datum/customizer_entry/entry, datum/preferences/prefs)
	var/datum/customizer_entry/hair/hair_entry = entry
	var/color = pick(HAIR_COLOR_LIST)
	hair_entry.hair_color = color

/datum/customizer/bodypart_feature/hair/facial/humanoid/shaved_default
	customizer_choices = list(/datum/customizer_choice/bodypart_feature/hair/facial/humanoid/shaved_default)

/datum/customizer_choice/bodypart_feature/hair/facial/humanoid/shaved_default/get_random_accessory(datum/customizer_entry/entry, datum/preferences/prefs)
	return /datum/sprite_accessory/hair/facial/shaved

/datum/customizer/bodypart_feature/hair/head/humanoid/vulpkian
	customizer_choices = list(/datum/customizer_choice/bodypart_feature/hair/head/humanoid/vulpkian)

/datum/customizer_choice/bodypart_feature/hair/head/humanoid/vulpkian
	default_accessory = /datum/sprite_accessory/hair/head/bald
	sprite_accessories = list(
		/datum/sprite_accessory/hair/head/shorthaireighties,
		/datum/sprite_accessory/hair/head/shorthaireighties_alt,
		/datum/sprite_accessory/hair/head/afro,
		/datum/sprite_accessory/hair/head/afro_large,
		/datum/sprite_accessory/hair/head/afro2,
		/datum/sprite_accessory/hair/head/antenna,
		/datum/sprite_accessory/hair/head/amazon,
		/datum/sprite_accessory/hair/head/bald,
		/datum/sprite_accessory/hair/head/baldfade,
		/datum/sprite_accessory/hair/head/balding,
		/datum/sprite_accessory/hair/head/barmaid,
		/datum/sprite_accessory/hair/head/bedhead,
		/datum/sprite_accessory/hair/head/bedheadlong,
		/datum/sprite_accessory/hair/head/bedhead2,
		/datum/sprite_accessory/hair/head/bedhead3,
		/datum/sprite_accessory/hair/head/beehive,
		/datum/sprite_accessory/hair/head/beehive2,
		/datum/sprite_accessory/hair/head/bob_rt,
		/datum/sprite_accessory/hair/head/bobcurl,
		/datum/sprite_accessory/hair/head/bob,
		/datum/sprite_accessory/hair/head/bob2,
		/datum/sprite_accessory/hair/head/bob3,
		/datum/sprite_accessory/hair/head/bob4,
		/datum/sprite_accessory/hair/head/boddicker,
		/datum/sprite_accessory/hair/head/bog,
		/datum/sprite_accessory/hair/head/bowlcut,
		/datum/sprite_accessory/hair/head/bowlcut2,
		/datum/sprite_accessory/hair/head/braid,
		/datum/sprite_accessory/hair/head/not_floorlength_braid,
		/datum/sprite_accessory/hair/head/lowbraid,
		/datum/sprite_accessory/hair/head/shortbraid,
		/datum/sprite_accessory/hair/head/braided,
		/datum/sprite_accessory/hair/head/front_braid,
		/datum/sprite_accessory/hair/head/braidtail,
		/datum/sprite_accessory/hair/head/largebun,
		/datum/sprite_accessory/hair/head/lowbun,
		/datum/sprite_accessory/hair/head/tightbun,
		/datum/sprite_accessory/hair/head/bun,
		/datum/sprite_accessory/hair/head/bun2,
		/datum/sprite_accessory/hair/head/bun3,
		/datum/sprite_accessory/hair/head/business,
		/datum/sprite_accessory/hair/head/business2,
		/datum/sprite_accessory/hair/head/business3,
		/datum/sprite_accessory/hair/head/business4,
		/datum/sprite_accessory/hair/head/buzz,
		/datum/sprite_accessory/hair/head/cia,
		/datum/sprite_accessory/hair/head/coffeehouse,
		/datum/sprite_accessory/hair/head/combover,
		/datum/sprite_accessory/hair/head/comet,
		/datum/sprite_accessory/hair/head/cornrowbraid,
		/datum/sprite_accessory/hair/head/cornrowbun,
		/datum/sprite_accessory/hair/head/cornrowdualtail,
		/datum/sprite_accessory/hair/head/cornrows1,
		/datum/sprite_accessory/hair/head/cornrows2,
		/datum/sprite_accessory/hair/head/crew,
		/datum/sprite_accessory/hair/head/cut,
		/datum/sprite_accessory/hair/head/dandpompadour,
		/datum/sprite_accessory/hair/head/dawn,
		/datum/sprite_accessory/hair/head/devillock,
		/datum/sprite_accessory/hair/head/doublebun,
		/datum/sprite_accessory/hair/head/dreadlocks,
		/datum/sprite_accessory/hair/head/drillhairextended,
		/datum/sprite_accessory/hair/head/drillhair,
		/datum/sprite_accessory/hair/head/emo,
		/datum/sprite_accessory/hair/head/emo2,
		/datum/sprite_accessory/hair/head/emofringe,
		/datum/sprite_accessory/hair/head/longemo,
		/datum/sprite_accessory/hair/head/highfade,
		/datum/sprite_accessory/hair/head/lowfade,
		/datum/sprite_accessory/hair/head/medfade,
		/datum/sprite_accessory/hair/head/nofade,
		/datum/sprite_accessory/hair/head/father,
		/datum/sprite_accessory/hair/head/fatherless,
		/datum/sprite_accessory/hair/head/fatherless2,
		/datum/sprite_accessory/hair/head/feather,
		/datum/sprite_accessory/hair/head/flair,
		/datum/sprite_accessory/hair/head/flattop_big,
		/datum/sprite_accessory/hair/head/flattop,
		/datum/sprite_accessory/hair/head/flow_hair,
		/datum/sprite_accessory/hair/head/fluffy,
		/datum/sprite_accessory/hair/head/fluffylong,
		/datum/sprite_accessory/hair/head/fluffyshort,
		/datum/sprite_accessory/hair/head/forelock,
		/datum/sprite_accessory/hair/head/gelled,
		/datum/sprite_accessory/hair/head/gentle,
		/datum/sprite_accessory/hair/head/gloomy,
		/datum/sprite_accessory/hair/head/gloomylong,
		/datum/sprite_accessory/hair/head/grenzelcut,
		/datum/sprite_accessory/hair/head/gronnbraid,
		/datum/sprite_accessory/hair/head/hairfre,
		/datum/sprite_accessory/hair/head/halfbang,
		/datum/sprite_accessory/hair/head/halfbang2,
		/datum/sprite_accessory/hair/head/halfshaved,
		/datum/sprite_accessory/hair/head/hedgehog,
		/datum/sprite_accessory/hair/head/hime,
		/datum/sprite_accessory/hair/head/himecut,
		/datum/sprite_accessory/hair/head/shorthime,
		/datum/sprite_accessory/hair/head/himecut2,
		/datum/sprite_accessory/hair/head/himeup,
		/datum/sprite_accessory/hair/head/hitop,
		/datum/sprite_accessory/hair/head/homely,
		/datum/sprite_accessory/hair/head/hyenamane,
		/datum/sprite_accessory/hair/head/inari,
		/datum/sprite_accessory/hair/head/jade,
		/datum/sprite_accessory/hair/head/jay,
		/datum/sprite_accessory/hair/head/jensen,
		/datum/sprite_accessory/hair/head/joestar,
		/datum/sprite_accessory/hair/head/keanu,
		/datum/sprite_accessory/hair/head/kepthair,
		/datum/sprite_accessory/hair/head/kobeni_1,
		/datum/sprite_accessory/hair/head/kobeni_2,
		/datum/sprite_accessory/hair/head/kusangi,
		/datum/sprite_accessory/hair/head/long4,
		/datum/sprite_accessory/hair/head/longbangs,
		/datum/sprite_accessory/hair/head/longfringe,
		/datum/sprite_accessory/hair/head/long,
		/datum/sprite_accessory/hair/head/long2,
		/datum/sprite_accessory/hair/head/long3,
		/datum/sprite_accessory/hair/head/long_over_eye,
		/datum/sprite_accessory/hair/head/longstraightponytail,
		/datum/sprite_accessory/hair/head/sidepartlongalt,
		/datum/sprite_accessory/hair/head/longtails,
		/datum/sprite_accessory/hair/head/manbun,
		/datum/sprite_accessory/hair/head/megaeyebrows,
		/datum/sprite_accessory/hair/head/messy,
		/datum/sprite_accessory/hair/head/mediumessy,
		/datum/sprite_accessory/hair/head/messy_rt,
		/datum/sprite_accessory/hair/head/modern,
		/datum/sprite_accessory/hair/head/mohawk,
		/datum/sprite_accessory/hair/head/unshavenmohawk,
		/datum/sprite_accessory/hair/head/reversemohawk,
		/datum/sprite_accessory/hair/head/morning,
		/datum/sprite_accessory/hair/head/mulder,
		/datum/sprite_accessory/hair/head/nitori,
		/datum/sprite_accessory/hair/head/odango,
		/datum/sprite_accessory/hair/head/ombre,
		/datum/sprite_accessory/hair/head/oneshoulder,
		/datum/sprite_accessory/hair/head/over_eye,
		/datum/sprite_accessory/hair/head/oxton,
		/datum/sprite_accessory/hair/head/parted,
		/datum/sprite_accessory/hair/head/partedside,
		/datum/sprite_accessory/hair/head/pigtails,
		/datum/sprite_accessory/hair/head/kagami,
		/datum/sprite_accessory/hair/head/pigtails2,
		/datum/sprite_accessory/hair/head/pigtails3,
		/datum/sprite_accessory/hair/head/pirate,
		/datum/sprite_accessory/hair/head/pixie,
		/datum/sprite_accessory/hair/head/pompadour,
		/datum/sprite_accessory/hair/head/bigpompadour,
		/datum/sprite_accessory/hair/head/ponytail1,
		/datum/sprite_accessory/hair/head/countryponytail,
		/datum/sprite_accessory/hair/head/fringetail,
		/datum/sprite_accessory/hair/head/highponytail,
		/datum/sprite_accessory/hair/head/longponytail,
		/datum/sprite_accessory/hair/head/stail,
		/datum/sprite_accessory/hair/head/sidetail,
		/datum/sprite_accessory/hair/head/sidetail2,
		/datum/sprite_accessory/hair/head/sidetail3,
		/datum/sprite_accessory/hair/head/sidetail4,
		/datum/sprite_accessory/hair/head/ponytail2,
		/datum/sprite_accessory/hair/head/ponytail3,
		/datum/sprite_accessory/hair/head/ponytail4,
		/datum/sprite_accessory/hair/head/ponytail5,
		/datum/sprite_accessory/hair/head/ponytail6,
		/datum/sprite_accessory/hair/head/ponytail7,
		/datum/sprite_accessory/hair/head/poofy,
		/datum/sprite_accessory/hair/head/quiff,
		/datum/sprite_accessory/hair/head/rogue,
		/datum/sprite_accessory/hair/head/romantic,
		/datum/sprite_accessory/hair/head/ronin,
		/datum/sprite_accessory/hair/head/runt,
		/datum/sprite_accessory/hair/head/sabitsuki,
		/datum/sprite_accessory/hair/head/scout,
		/datum/sprite_accessory/hair/head/shaved,
		/datum/sprite_accessory/hair/head/shavedmohawk,
		/datum/sprite_accessory/hair/head/shavedpart,
		/datum/sprite_accessory/hair/head/shortbangs,
		/datum/sprite_accessory/hair/head/short,
		/datum/sprite_accessory/hair/head/shorthair2,
		/datum/sprite_accessory/hair/head/shorthair3,
		/datum/sprite_accessory/hair/head/shorthair7,
		/datum/sprite_accessory/hair/head/rosa,
		/datum/sprite_accessory/hair/head/badlycut,
		/datum/sprite_accessory/hair/head/shoulderlength,
		/datum/sprite_accessory/hair/head/sidecut,
		/datum/sprite_accessory/hair/head/singlebraid,
		/datum/sprite_accessory/hair/head/skinhead,
		/datum/sprite_accessory/hair/head/protagonist,
		/datum/sprite_accessory/hair/head/son,
		/datum/sprite_accessory/hair/head/son2,
		/datum/sprite_accessory/hair/head/spiky,
		/datum/sprite_accessory/hair/head/spiky2,
		/datum/sprite_accessory/hair/head/spiky3,
		/datum/sprite_accessory/hair/head/swept,
		/datum/sprite_accessory/hair/head/swept2,
		/datum/sprite_accessory/hair/head/thinning,
		/datum/sprite_accessory/hair/head/thinningfront,
		/datum/sprite_accessory/hair/head/thinningrear,
		/datum/sprite_accessory/hair/head/tied,
		/datum/sprite_accessory/hair/head/tied2,
		/datum/sprite_accessory/hair/head/topknot,
		/datum/sprite_accessory/hair/head/tressshoulder,
		/datum/sprite_accessory/hair/head/trimflat,
		/datum/sprite_accessory/hair/head/trimmed,
		/datum/sprite_accessory/hair/head/twintails,
		/datum/sprite_accessory/hair/head/undercut,
		/datum/sprite_accessory/hair/head/undercutleft,
		/datum/sprite_accessory/hair/head/undercutright,
		/datum/sprite_accessory/hair/head/unkept,
		/datum/sprite_accessory/hair/head/updo,
		/datum/sprite_accessory/hair/head/vulpkian/anita,
		/datum/sprite_accessory/hair/head/vulpkian/jagged,
		/datum/sprite_accessory/hair/head/vulpkian/kajam1,
		/datum/sprite_accessory/hair/head/vulpkian/kajam2,
		/datum/sprite_accessory/hair/head/vulpkian/keid,
		/datum/sprite_accessory/hair/head/vulpkian/mizar,
		/datum/sprite_accessory/hair/head/vulpkian/raine,
		/datum/sprite_accessory/hair/head/longer,
		/datum/sprite_accessory/hair/head/longest,
		/datum/sprite_accessory/hair/head/longest2,
		/datum/sprite_accessory/hair/head/longestalt,
		/datum/sprite_accessory/hair/head/veryshortovereye,
		/datum/sprite_accessory/hair/head/volaju,
		/datum/sprite_accessory/hair/head/wisp,
		/datum/sprite_accessory/hair/head/ziegler,
		/datum/sprite_accessory/hair/head/zone,
		)


/datum/customizer/bodypart_feature/hair/head/vox
	customizer_choices = list(/datum/customizer_choice/bodypart_feature/hair/head/vox)

/datum/customizer_choice/bodypart_feature/hair/head/vox
	default_accessory = /datum/sprite_accessory/hair/head/bald
	sprite_accessories = list(
		/datum/sprite_accessory/hair/head/vox/afro,
		/datum/sprite_accessory/hair/head/bald,
		/datum/sprite_accessory/hair/head/vox/crestedquills,
		/datum/sprite_accessory/hair/head/vox/emperorquills,
		/datum/sprite_accessory/hair/head/vox/horns,
		/datum/sprite_accessory/hair/head/vox/keelquills,
		/datum/sprite_accessory/hair/head/vox/keetquills,
		/datum/sprite_accessory/hair/head/vox/kingly,
		/datum/sprite_accessory/hair/head/vox/mohawk,
		/datum/sprite_accessory/hair/head/vox/nights,
		/datum/sprite_accessory/hair/head/vox/razor,
		/datum/sprite_accessory/hair/head/vox/razorclipped,
		/datum/sprite_accessory/hair/head/vox/shortquills,
		/datum/sprite_accessory/hair/head/vox/tielquills,
		/datum/sprite_accessory/hair/head/vox/yasu,
		)

/datum/customizer/bodypart_feature/hair/facial/vox
	customizer_choices = list(/datum/customizer_choice/bodypart_feature/hair/facial/vox)

/datum/customizer_choice/bodypart_feature/hair/facial/vox
	sprite_accessories = list(
		/datum/sprite_accessory/hair/facial/shaved,
		/datum/sprite_accessory/hair/facial/vox/beard,
		/datum/sprite_accessory/hair/facial/vox/colonel,
		/datum/sprite_accessory/hair/facial/vox/fu,
		/datum/sprite_accessory/hair/facial/vox/neck,
		)

// Slime hair shouldn't be recolorable, should match body color. They're one big mass of goop.
/datum/customizer/bodypart_feature/hair/head/humanoid/slime
	customizer_choices = list(/datum/customizer_choice/bodypart_feature/hair/head/humanoid/slime)

/datum/customizer/bodypart_feature/hair/facial/humanoid/slime
	customizer_choices = list(/datum/customizer_choice/bodypart_feature/hair/facial/humanoid/slime)

/datum/customizer_choice/bodypart_feature/hair/head/humanoid/slime
	custom_hair_color = FALSE
	allows_accessory_color_customization = FALSE

/datum/customizer_choice/bodypart_feature/hair/facial/humanoid/slime
	allows_accessory_color_customization = FALSE
	custom_hair_color = FALSE
