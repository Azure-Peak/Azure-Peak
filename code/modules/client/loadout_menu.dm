/// TGUI Loadout Menu - Opened from character preferences to select loadout items within a point budget.
/// Uses a name-keyed associative list (gear_list) with per-item metadata for color, custom name, and custom description.
/// Based on Bay / Eris / Sojourn loadout menu with a different UI but the same save format.
#define LOADOUT_MAX_POINTS 10
#define LOADOUT_MAX_NAME_LEN 64
#define LOADOUT_MAX_DESC_LEN 1024
#define LOADOUT_SAVED_NAME_LEN 32

/datum/loadout_menu
	var/client/owner
	var/list/gear_list = list()
	var/brush_color
	var/undo_channel
	var/list/undo_colors
	var/static/list/color_channel_keys = list(
		"primary" = "color",
		"detail" = "detail_color",
		"altdetail" = "altdetail_color"
	)
	var/static/list/color_channel_titles = list(
		"primary" = "Main Color",
		"detail" = "Detail Color",
		"altdetail" = "Alt. Detail Color"
	)
	var/static/list/saved_meta_keys = list(
		"color",
		"detail_color",
		"altdetail_color",
		"custom_name",
		"custom_desc"
	)
	var/list/library

/datum/loadout_menu/New(client/C)
	owner = C
	library = new /list(LOADOUT_LIBRARY_SIZE)
	if(C?.prefs)
		// Deep copy so we don't modify prefs until it is confirmed
		gear_list = deepCopyList(C.prefs.gear_list)
		library = C.prefs.load_loadout_library()

/datum/loadout_menu/Destroy()
	owner = null
	return ..()

/datum/loadout_menu/proc/donator_tier()
	var/tier = get_donator_tier(owner?.ckey)
	if(owner?.holder)
		tier = max(tier, DONATOR_TIER_ONE)
	return tier

/datum/loadout_menu/ui_state(mob/user)
	return GLOB.always_state

/datum/loadout_menu/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "LoadoutMenu", "Loadout")
		ui.set_autoupdate(FALSE)
		ui.open()

/datum/loadout_menu/ui_static_data(mob/user)
	var/list/data = list()

	// Build category list and items catalog - this won't change during the session
	var/list/categories = list()
	var/list/items = list()

	for(var/item_name as anything in GLOB.loadout_items_by_name)
		var/datum/loadout_item/LI = GLOB.loadout_items_by_name[item_name]
		if(!can_use_item(LI))
			continue

		var/cat = LI.sort_category
		categories |= cat

		var/list/color_channels = list()
		for(var/channel in color_channel_keys)
			if(has_channel(LI, channel))
				color_channels += channel
		var/list/preview_layers
		if(ispath(LI.path, /obj/item))
			preview_layers = preview_layers_for(LI.path)

		items += list(list(
			"name" = LI.name,
			"desc" = LI.desc,
			"category" = cat,
			"cost" = LI.cost,
			"triumph_cost" = LI.triumph_cost,
			"color_channels" = color_channels,
			"preview_layers" = preview_layers
		))

	var/tier = donator_tier()
	data["categories"] = categories
	data["items"] = items
	data["max_points"] = max_points()
	data["is_donator"] = tier > DONATOR_TIER_NONE
	data["triumph_discount"] = donator_triumph_discount(tier)
	data["donator_bonus"] = donator_loadout_bonus(tier)
	return data

/datum/loadout_menu/proc/max_points()
	return LOADOUT_MAX_POINTS + donator_loadout_bonus(donator_tier())

/datum/loadout_menu/proc/gear_cost(list/items)
	. = 0
	for(var/item_name in items)
		var/datum/loadout_item/LI = GLOB.loadout_items_by_name[item_name]
		if(LI)
			. += LI.cost

/datum/loadout_menu/proc/can_use_item(datum/loadout_item/LI)
	if(!istype(LI) || LI.name == "Parent loadout datum")
		return FALSE
	if(LI.donoritem && !LI.donator_ckey_check(owner?.ckey, owner))
		return FALSE
	return TRUE

/datum/loadout_menu/proc/apply_custom_name(list/meta, custom_name)
	custom_name = istext(custom_name) ? replacetext(custom_name, "\n", "") : null
	if(!custom_name)
		meta -= "custom_name"
		meta -= "custom_name_parsed"
		return
	meta["custom_name"] = copytext(custom_name, 1, LOADOUT_MAX_NAME_LEN + 1)
	meta["custom_name_parsed"] = parsemarkdown_basic(html_encode(meta["custom_name"]), limited = TRUE)
	if(findtext(meta["custom_name_parsed"], "\\improper") == 1) // \improper at the start of a string - convert it to a byond macro
		meta["custom_name_parsed"] = ("\improper"+copytext(meta["custom_name_parsed"], 10)) // this is useful for when you have lowercase text encased in markdown tags

/datum/loadout_menu/proc/apply_custom_desc(list/meta, custom_desc)
	if(!istext(custom_desc) || !custom_desc)
		meta -= "custom_desc"
		meta -= "custom_desc_parsed"
		return
	meta["custom_desc"] = copytext(custom_desc, 1, LOADOUT_MAX_DESC_LEN + 1)
	meta["custom_desc_parsed"] = parsemarkdown_basic(html_encode(meta["custom_desc"]))
	meta["custom_desc_parsed"] = replacetext(meta["custom_desc_parsed"], "\n", "<br/>") // markdown processor eats newlines otherwise

/datum/loadout_menu/proc/library_index(index)
	if(!isnum(index) || index != round(index) || index < 1 || index > LOADOUT_LIBRARY_SIZE)
		return null
	return index

/datum/loadout_menu/proc/pack_meta(list/meta)
	var/list/raw = list()
	if(islist(meta))
		for(var/key in saved_meta_keys)
			if(meta[key])
				raw[key] = meta[key]
	return raw

/datum/loadout_menu/proc/build_meta(datum/loadout_item/LI, list/raw)
	var/list/meta = list()
	if(!islist(raw))
		return meta
	for(var/channel in color_channel_keys)
		var/meta_key = color_channel_keys[channel]
		var/saved_color = sanitize_hexcolor(raw[meta_key], 6, TRUE, null, TRUE)
		if(saved_color && has_channel(LI, channel))
			meta[meta_key] = saved_color
	apply_custom_name(meta, raw["custom_name"])
	apply_custom_desc(meta, raw["custom_desc"])
	return meta

/datum/loadout_menu/proc/pack_saved_loadout(loadout_name)
	var/list/items = list()
	for(var/item_name in gear_list)
		items[item_name] = pack_meta(gear_list[item_name])
	return list("name" = loadout_name, "items" = items)

/datum/loadout_menu/proc/unpack_saved_loadout(list/saved)
	var/list/items = saved["items"]
	var/list/new_gear = list()
	var/list/dropped = list()
	var/budget = max_points()
	var/spent = 0
	for(var/item_name in items)
		if(!istext(item_name))
			continue
		var/datum/loadout_item/LI = GLOB.loadout_items_by_name[item_name]
		if(!can_use_item(LI) || spent + LI.cost > budget)
			dropped += item_name
			continue
		spent += LI.cost
		new_gear[item_name] = build_meta(LI, items[item_name])
	gear_list = new_gear
	return dropped

/datum/loadout_menu/proc/has_channel(datum/loadout_item/LI, channel)
	if(channel == "primary")
		return TRUE
	if(!ispath(LI.path, /obj/item))
		return FALSE
	var/obj/item/target = LI.path
	switch(channel)
		if("detail")
			return !!initial(target.detail_tag)
		if("altdetail")
			return !!initial(target.altdetail_tag)
	return FALSE

/datum/loadout_menu/proc/can_color(item_name, channel)
	if(!(item_name in gear_list) || !(channel in color_channel_keys))
		return FALSE
	var/datum/loadout_item/LI = GLOB.loadout_items_by_name[item_name]
	return LI && has_channel(LI, channel)

/datum/loadout_menu/proc/clear_undo()
	undo_channel = null
	undo_colors = null

/datum/loadout_menu/proc/meta_for(item_name)
	var/list/meta = gear_list[item_name]
	if(!islist(meta))
		meta = list()
		gear_list[item_name] = meta
	return meta

/datum/loadout_menu/proc/preview_layers_for(obj/item/target)
	var/icon_file = initial(target.icon)
	var/icon_state = initial(target.icon_state)
	if(!icon_exists(icon_file, icon_state))
		return null
	var/list/layers = list(preview_layer(icon_file, icon_state, initial(target.color)))
	var/detail_tag = initial(target.detail_tag)
	if(detail_tag && icon_exists(icon_file, "[icon_state][detail_tag]"))
		layers += list(preview_layer(icon_file, "[icon_state][detail_tag]", initial(target.detail_color)))
	var/altdetail_tag = initial(target.altdetail_tag)
	if(altdetail_tag && icon_exists(icon_file, "[icon_state][altdetail_tag]"))
		layers += list(preview_layer(icon_file, "[icon_state][altdetail_tag]", initial(target.altdetail_color)))
	return layers

/datum/loadout_menu/proc/preview_layer(icon_file, icon_state, layer_color)
	return list(
		"icon" = "[icon_file]",
		"icon_state" = icon_state,
		"color" = istext(layer_color) ? layer_color : null
	)

/datum/loadout_menu/ui_data(mob/user)
	var/list/data = list()

	// Current selections with metadata
	var/list/selected = list()
	var/total_cost = 0
	var/total_triumph_cost = 0
	for(var/item_name in gear_list)
		var/datum/loadout_item/LI = GLOB.loadout_items_by_name[item_name]
		if(!LI)
			continue
		total_cost += LI.cost
		if(LI.triumph_cost)
			total_triumph_cost += LI.triumph_cost
		var/list/meta = gear_list[item_name]
		if(!islist(meta))
			meta = list()
		if(meta["custom_name"] && !meta["custom_name_parsed"]) // handling for older savefiles
			meta["custom_name_parsed"] = sanitize(meta["custom_name"])
			gear_list[item_name] = meta
		if(meta["custom_desc"] && !meta["custom_desc_parsed"]) // handling for older savefiles
			meta["custom_desc_parsed"] = html_encode(meta["custom_desc"])
			gear_list[item_name] = meta
		selected += list(list(
			"name" = item_name,
			"color" = meta["color"],
			"detail_color" = meta["detail_color"],
			"altdetail_color" = meta["altdetail_color"],
			"custom_name" = meta["custom_name"],
			"custom_name_parsed" = meta["custom_name_parsed"],
			"custom_desc" = meta["custom_desc"],
			"custom_desc_parsed" = meta["custom_desc_parsed"]
		))

	var/triumph_discount = donator_triumph_discount(donator_tier())
	data["selected"] = selected
	data["total_cost"] = total_cost
	data["total_triumph_cost"] = total_triumph_cost
	data["effective_triumph_cost"] = max(0, total_triumph_cost - triumph_discount)
	data["player_triumphs"] = user.get_triumphs() || 0
	data["brush_color"] = brush_color
	data["can_undo"] = !!undo_channel

	var/list/saved_loadouts = list()
	for(var/list/saved as anything in library)
		if(!islist(saved))
			saved_loadouts += list(null)
			continue
		var/list/saved_items = saved["items"]
		saved_loadouts += list(list(
			"name" = saved["name"],
			"count" = length(saved_items),
			"cost" = gear_cost(saved_items)
		))
	data["saved_loadouts"] = saved_loadouts
	return data

/datum/loadout_menu/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	if(..())
		return TRUE

	switch(action)
		if("library_save")
			var/index = library_index(params["index"])
			if(!index || !owner?.prefs)
				return TRUE
			var/list/old_saved = library[index]
			var/default_name = islist(old_saved) ? old_saved["name"] : "Loadout [index]"
			var/loadout_name = tgui_input_text(ui.user, "Name this loadout", "Save Loadout", default_name, max_length = LOADOUT_SAVED_NAME_LEN, encode = FALSE)
			loadout_name = trim(loadout_name)
			if(!loadout_name || !owner?.prefs)
				return TRUE
			library[index] = pack_saved_loadout(loadout_name)
			owner.prefs.save_loadout_library(library)
			return TRUE

		if("library_load")
			var/index = library_index(params["index"])
			var/list/saved = index && library[index]
			if(!islist(saved))
				return TRUE
			clear_undo()
			var/list/dropped = unpack_saved_loadout(saved)
			if(length(dropped))
				to_chat(owner, span_warning("Not loaded from [html_encode(saved["name"])]: [english_list(dropped)]."))
			return TRUE

		if("library_delete")
			var/index = library_index(params["index"])
			var/list/saved = index && library[index]
			if(!islist(saved) || !owner?.prefs)
				return TRUE
			if(tgui_alert(ui.user, "Delete [saved["name"]]?", "Delete Loadout", list("Delete", "Cancel")) != "Delete" || !owner?.prefs)
				return TRUE
			library[index] = null
			owner.prefs.save_loadout_library(library)
			return TRUE

		if("toggle_item")
			var/item_name = params["name"]
			if(!istext(item_name))
				return TRUE
			if(item_name in gear_list)
				gear_list -= item_name
				return TRUE
			var/datum/loadout_item/LI = GLOB.loadout_items_by_name[item_name]
			if(can_use_item(LI) && gear_cost(gear_list) + LI.cost <= max_points())
				gear_list[item_name] = build_meta(LI, params["restore"])
			return TRUE

		if("set_color")
			var/item_name = params["name"]
			var/channel = params["channel"]
			if(!can_color(item_name, channel))
				return TRUE
			var/list/meta = meta_for(item_name)
			var/meta_key = color_channel_keys[channel]
			if(params["clear"])
				meta -= meta_key
				return TRUE
			var/current = meta[meta_key] || "#FFFFFF"
			var/picked = tgui_color_picker(ui.user, "Choose color for [item_name]", "Loadout Item [color_channel_titles[channel]]", current, named_presets = COLOR_MAP, theme = "parchment")
			if(picked)
				meta[meta_key] = picked
			return TRUE

		if("pick_brush")
			var/picked = tgui_color_picker(ui.user, "Choose a color to apply", "Loadout Mass Color", brush_color || "#FFFFFF", named_presets = COLOR_MAP, theme = "parchment")
			if(picked)
				brush_color = picked
			return TRUE

		if("set_brush")
			var/new_color = sanitize_hexcolor(params["color"], 6, TRUE, null, TRUE)
			if(new_color)
				brush_color = new_color
			return TRUE

		if("clear_brush")
			brush_color = null
			return TRUE

		if("paint")
			var/item_name = params["name"]
			var/channel = params["channel"]
			if(!brush_color || !can_color(item_name, channel))
				return TRUE
			var/list/meta = meta_for(item_name)
			meta[color_channel_keys[channel]] = brush_color
			return TRUE

		if("paint_all")
			var/channel = params["channel"]
			var/list/names = params["names"]
			if(!brush_color || !islist(names) || !(channel in color_channel_keys))
				return TRUE
			var/meta_key = color_channel_keys[channel]
			var/list/old_colors = list()
			for(var/item_name in names)
				if((item_name in old_colors) || !can_color(item_name, channel))
					continue
				var/list/meta = meta_for(item_name)
				old_colors[item_name] = meta[meta_key]
				meta[meta_key] = brush_color
			if(length(old_colors))
				undo_channel = channel
				undo_colors = old_colors
			return TRUE

		if("undo_paint")
			if(!undo_channel)
				return TRUE
			var/meta_key = color_channel_keys[undo_channel]
			for(var/item_name in undo_colors)
				if(!(item_name in gear_list))
					continue
				var/list/meta = meta_for(item_name)
				var/old_color = undo_colors[item_name]
				if(old_color)
					meta[meta_key] = old_color
				else
					meta -= meta_key
			clear_undo()
			return TRUE

		if("set_custom_name")
			var/item_name = params["name"]
			var/custom_name = params["custom_name"]
			if(!item_name || !(item_name in gear_list))
				return TRUE
			apply_custom_name(meta_for(item_name), custom_name)
			return TRUE

		if("set_custom_desc")
			var/item_name = params["name"]
			var/custom_desc = params["custom_desc"]
			if(!item_name || !(item_name in gear_list))
				return TRUE
			apply_custom_desc(meta_for(item_name), custom_desc)
			return TRUE

		if("clear_all")
			gear_list.Cut()
			clear_undo()
			return TRUE

		if("confirm")
			if(owner?.prefs)
				owner.prefs.gear_list = gear_list
				owner.prefs.save_character()
				owner.prefs.update_pref_data_for_all_viewers()
			ui.close()
			return TRUE

#undef LOADOUT_MAX_POINTS
#undef LOADOUT_MAX_NAME_LEN
#undef LOADOUT_MAX_DESC_LEN
#undef LOADOUT_SAVED_NAME_LEN
