/// State behind the Loadout page of character setup - select loadout items within a point budget.
/// Uses a name-keyed associative list (gear_list) with per-item metadata for color, custom name, and custom description.
/// Based on Bay / Eris / Sojourn loadout menu with a different UI but the same save format.
#define LOADOUT_MAX_POINTS 10
#define LOADOUT_MAX_NAME_LEN 64
#define LOADOUT_MAX_DESC_LEN 1024
#define LOADOUT_SAVED_NAME_LEN 32

/datum/loadout_menu
	var/datum/preferences/prefs
	var/list/snapshot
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

/datum/loadout_menu/New(datum/preferences/new_prefs)
	prefs = new_prefs
	library = prefs.load_loadout_library()
	take_snapshot()

/datum/loadout_menu/Destroy()
	if(prefs?.loadout_menu == src)
		prefs.loadout_menu = null
	prefs = null
	return ..()

/datum/loadout_menu/proc/take_snapshot()
	snapshot = prefs.gear_list.Copy()
	clear_undo()

/datum/loadout_menu/proc/has_changes()
	if(length(prefs.gear_list) != length(snapshot))
		return TRUE
	for(var/item_name in prefs.gear_list)
		if(!(item_name in snapshot) || prefs.gear_list[item_name] != snapshot[item_name])
			return TRUE
	return FALSE

/datum/loadout_menu/proc/donator_tier()
	var/client/player = prefs.parent
	var/tier = get_donator_tier(player?.ckey)
	if(player?.holder)
		tier = max(tier, DONATOR_TIER_ONE)
	return tier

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
	if(LI.donoritem && !LI.donator_ckey_check(prefs.parent?.ckey, prefs.parent))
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
		if(saved_color && LI.has_channel(channel))
			meta[meta_key] = saved_color
	apply_custom_name(meta, raw["custom_name"])
	apply_custom_desc(meta, raw["custom_desc"])
	return meta

/datum/loadout_menu/proc/pack_saved_loadout(loadout_name)
	var/list/items = list()
	for(var/item_name in prefs.gear_list)
		items[item_name] = pack_meta(prefs.gear_list[item_name])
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
	prefs.gear_list = new_gear
	return dropped

/datum/loadout_menu/proc/can_color(item_name, channel)
	if(!(item_name in prefs.gear_list) || !(channel in color_channel_keys))
		return FALSE
	var/datum/loadout_item/LI = GLOB.loadout_items_by_name[item_name]
	return LI?.has_channel(channel)

/datum/loadout_menu/proc/clear_undo()
	undo_channel = null
	undo_colors = null

/datum/loadout_menu/proc/meta_for(item_name)
	var/list/meta = prefs.gear_list[item_name]
	meta = islist(meta) ? meta.Copy() : list()
	prefs.gear_list[item_name] = meta
	return meta

/datum/loadout_menu/proc/usable_restricted_items()
	var/static/list/restricted_items
	if(!restricted_items)
		restricted_items = list()
		for(var/item_name in GLOB.loadout_items_by_name)
			var/datum/loadout_item/LI = GLOB.loadout_items_by_name[item_name]
			if(LI.donoritem)
				restricted_items += LI
	. = list()
	for(var/datum/loadout_item/LI as anything in restricted_items)
		if(can_use_item(LI))
			. += LI.name

/datum/loadout_menu/proc/build_ui_data()
	var/list/data = list()

	// Current selections with metadata
	var/list/selected = list()
	var/total_cost = 0
	var/total_triumph_cost = 0
	for(var/item_name in prefs.gear_list)
		var/datum/loadout_item/LI = GLOB.loadout_items_by_name[item_name]
		if(!LI)
			continue
		total_cost += LI.cost
		if(LI.triumph_cost)
			total_triumph_cost += LI.triumph_cost
		var/list/meta = prefs.gear_list[item_name]
		if(!islist(meta))
			meta = list()
		if(meta["custom_name"] && !meta["custom_name_parsed"]) // handling for older savefiles
			meta["custom_name_parsed"] = sanitize(meta["custom_name"])
		if(meta["custom_desc"] && !meta["custom_desc_parsed"]) // handling for older savefiles
			meta["custom_desc_parsed"] = html_encode(meta["custom_desc"])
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

	var/tier = donator_tier()
	var/triumph_discount = donator_triumph_discount(tier)
	data["usable_restricted"] = usable_restricted_items()
	data["max_points"] = max_points()
	data["is_donator"] = tier > DONATOR_TIER_NONE
	data["triumph_discount"] = triumph_discount
	data["donator_bonus"] = donator_loadout_bonus(tier)
	data["can_revert"] = has_changes()
	data["selected"] = selected
	data["total_cost"] = total_cost
	data["total_triumph_cost"] = total_triumph_cost
	data["effective_triumph_cost"] = max(0, total_triumph_cost - triumph_discount)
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

/datum/loadout_menu/proc/handle_act(action, list/params, mob/user)
	var/slot = prefs.loaded_slot
	switch(action)
		if("loadout_library_save")
			var/index = library_index(params["index"])
			if(!index)
				return TRUE
			var/list/old_saved = library[index]
			var/default_name = islist(old_saved) ? old_saved["name"] : "Loadout [index]"
			var/loadout_name = tgui_input_text(user, "Name this loadout", "Save Loadout", default_name, max_length = LOADOUT_SAVED_NAME_LEN, encode = FALSE)
			loadout_name = trim(loadout_name)
			if(!loadout_name || slot != prefs.loaded_slot)
				return TRUE
			library[index] = pack_saved_loadout(loadout_name)
			prefs.save_loadout_library(library)
			return TRUE

		if("loadout_library_load")
			var/index = library_index(params["index"])
			var/list/saved = index && library[index]
			if(!islist(saved))
				return TRUE
			clear_undo()
			var/list/dropped = unpack_saved_loadout(saved)
			if(length(dropped))
				to_chat(user, span_warning("Not loaded from [html_encode(saved["name"])]: [english_list(dropped)]."))
			return TRUE

		if("loadout_library_delete")
			var/index = library_index(params["index"])
			if(!index || !library[index])
				return TRUE
			library[index] = null
			prefs.save_loadout_library(library)
			return TRUE

		if("loadout_toggle_item")
			var/item_name = params["name"]
			if(!istext(item_name))
				return TRUE
			if(item_name in prefs.gear_list)
				prefs.gear_list -= item_name
				return TRUE
			var/datum/loadout_item/LI = GLOB.loadout_items_by_name[item_name]
			if(can_use_item(LI) && gear_cost(prefs.gear_list) + LI.cost <= max_points())
				prefs.gear_list[item_name] = build_meta(LI, params["restore"])
			return TRUE

		if("loadout_set_color")
			var/item_name = params["name"]
			var/channel = params["channel"]
			if(!can_color(item_name, channel))
				return TRUE
			var/meta_key = color_channel_keys[channel]
			if(params["clear"])
				var/list/cleared_meta = meta_for(item_name)
				cleared_meta -= meta_key
				return TRUE
			var/list/old_meta = prefs.gear_list[item_name]
			var/current = islist(old_meta) && old_meta[meta_key] || "#FFFFFF"
			var/picked = tgui_color_picker(user, "Choose color for [item_name]", "Loadout Item [color_channel_titles[channel]]", current, named_presets = COLOR_MAP, theme = "parchment")
			if(picked && slot == prefs.loaded_slot && can_color(item_name, channel))
				var/list/meta = meta_for(item_name)
				meta[meta_key] = picked
			return TRUE

		if("loadout_pick_brush")
			var/picked = tgui_color_picker(user, "Choose a color to apply", "Loadout Mass Color", brush_color || "#FFFFFF", named_presets = COLOR_MAP, theme = "parchment")
			if(picked)
				brush_color = picked
			return TRUE

		if("loadout_set_brush")
			var/new_color = sanitize_hexcolor(params["color"], 6, TRUE, null, TRUE)
			if(new_color)
				brush_color = new_color
			return TRUE

		if("loadout_clear_brush")
			brush_color = null
			return TRUE

		if("loadout_paint")
			var/item_name = params["name"]
			var/channel = params["channel"]
			if(!brush_color || !can_color(item_name, channel))
				return TRUE
			var/list/meta = meta_for(item_name)
			meta[color_channel_keys[channel]] = brush_color
			return TRUE

		if("loadout_paint_all")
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

		if("loadout_undo_paint")
			if(!undo_channel)
				return TRUE
			var/meta_key = color_channel_keys[undo_channel]
			for(var/item_name in undo_colors)
				if(!(item_name in prefs.gear_list))
					continue
				var/list/meta = meta_for(item_name)
				var/old_color = undo_colors[item_name]
				if(old_color)
					meta[meta_key] = old_color
				else
					meta -= meta_key
			clear_undo()
			return TRUE

		if("loadout_set_custom_name")
			var/item_name = params["name"]
			var/custom_name = params["custom_name"]
			if(params["slot"] != slot || !(item_name in prefs.gear_list))
				return TRUE
			apply_custom_name(meta_for(item_name), custom_name)
			return TRUE

		if("loadout_set_custom_desc")
			var/item_name = params["name"]
			var/custom_desc = params["custom_desc"]
			if(params["slot"] != slot || !(item_name in prefs.gear_list))
				return TRUE
			apply_custom_desc(meta_for(item_name), custom_desc)
			return TRUE

		if("loadout_clear_all")
			prefs.gear_list = list()
			clear_undo()
			return TRUE

		if("loadout_revert")
			prefs.gear_list = snapshot.Copy()
			clear_undo()
			return TRUE

/datum/loadout_item/proc/has_channel(channel)
	if(channel == "primary")
		return TRUE
	if(!ispath(path, /obj/item))
		return FALSE
	var/obj/item/target = path
	switch(channel)
		if("detail")
			return !!initial(target.detail_tag)
		if("altdetail")
			return !!initial(target.altdetail_tag)
	return FALSE

/datum/loadout_item/proc/preview_layers()
	if(!ispath(path, /obj/item))
		return null
	var/obj/item/target = path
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

/datum/loadout_item/proc/preview_layer(icon_file, icon_state, layer_color)
	return list(
		"icon" = "[icon_file]",
		"icon_state" = icon_state,
		"color" = istext(layer_color) ? layer_color : null
	)

/datum/loadout_item/proc/constant_ui_data()
	var/list/color_channels = list()
	for(var/channel in list("primary", "detail", "altdetail"))
		if(has_channel(channel))
			color_channels += channel
	return list(
		"name" = name,
		"desc" = desc,
		"category" = sort_category,
		"cost" = cost,
		"triumph_cost" = triumph_cost,
		"color_channels" = color_channels,
		"preview_layers" = preview_layers(),
		"restricted" = !!donoritem
	)

/datum/asset/json/loadout
	name = "loadout"

/datum/asset/json/loadout/generate()
	var/list/items = list()
	for(var/item_name in GLOB.loadout_items_by_name)
		var/datum/loadout_item/LI = GLOB.loadout_items_by_name[item_name]
		if(LI.name == "Parent loadout datum")
			continue
		items += list(LI.constant_ui_data())
	return items

#undef LOADOUT_MAX_POINTS
#undef LOADOUT_MAX_NAME_LEN
#undef LOADOUT_MAX_DESC_LEN
#undef LOADOUT_SAVED_NAME_LEN
