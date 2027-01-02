/datum/preferences/proc/ui_act_keybinds(action, list/params, datum/tgui/ui, datum/ui_state/state)
	var/mob/user = ui.user

	switch(action)
		if("keybindings_capture")
			var/datum/keybinding/kb = GLOB.keybindings_by_name[params["keybinding"]]
			if(!kb)
				return TRUE
			var/old_key = params["old_key"]
			CaptureKeybinding(user, kb, old_key)
			return TRUE

		if("keybindings_reset")
			key_bindings = deepCopyList(GLOB.hotkey_keybinding_list_by_key)
			user.client.update_movement_keys()
			save_preferences()
			return TRUE

/datum/preferences/proc/CaptureKeybinding(mob/user, datum/keybinding/kb, old_key)
	user.close_reference_windows(/datum/reference_window/key_capture)
	var/datum/reference_window/key_capture/capture = new(src, kb, old_key)
	capture.ui_interact(user)

/datum/reference_window/key_capture
	interface = "KeyCapture"
	title = "Keybindings"
	var/datum/preferences/prefs
	var/datum/keybinding/keybinding
	var/old_key

/datum/reference_window/key_capture/New(datum/preferences/prefs, datum/keybinding/keybinding, old_key)
	. = ..()
	src.prefs = prefs
	src.keybinding = keybinding
	src.old_key = istext(old_key) ? old_key : ""

/datum/reference_window/key_capture/Destroy(force)
	. = ..()
	prefs = null
	keybinding = null

/datum/reference_window/key_capture/ui_static_data(mob/user)
	return list(
		"name" = keybinding.full_name,
		"description" = keybinding.description,
	)

/datum/reference_window/key_capture/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	if(action != "capture" || !istext(params["key"]))
		return
	prefs.KeybindingSet(
		ui.user,
		keybinding.name,
		!!params["clear_key"],
		old_key,
		params["key"],
		!!params["alt"],
		!!params["ctrl"],
		!!params["shift"],
		!!params["numpad"]
	)
	ui.close()

/datum/preferences/proc/KeybindingSet(mob/user, kb_name, clear_key, old_key, new_key, alt_mod, ctrl_mod, shift_mod, numpad)
	if(!GLOB.keybindings_by_name[kb_name])
		return

	if(clear_key)
		if(key_bindings[old_key])
			key_bindings[old_key] -= kb_name
			if(!length(key_bindings[old_key]))
				key_bindings -= old_key
		parent.update_movement_keys()
		save_preferences()
		ShowChoices(user)
		return

	new_key = uppertext(new_key)
	var/AltMod = alt_mod ? "Alt" : ""
	var/CtrlMod = ctrl_mod ? "Ctrl" : ""
	var/ShiftMod = shift_mod ? "Shift" : ""
	var/NPad = numpad ? "Numpad" : ""

	if(GLOB._kbMap[new_key])
		new_key = GLOB._kbMap[new_key]

	var/full_key
	switch(new_key)
		if("Alt")
			full_key = "[new_key][CtrlMod][ShiftMod]"
		if("Ctrl")
			full_key = "[AltMod][new_key][ShiftMod]"
		if("Shift")
			full_key = "[AltMod][CtrlMod][new_key]"
		else
			full_key = "[AltMod][CtrlMod][ShiftMod][NPad][new_key]"

	if(kb_name in key_bindings[full_key])
		return

	if(kb_name in key_bindings[old_key])
		key_bindings[old_key] -= kb_name
		if(!length(key_bindings[old_key]))
			key_bindings -= old_key
	else
		var/bound_keys = 0
		for(var/key in key_bindings)
			if(kb_name in key_bindings[key])
				bound_keys++
		if(bound_keys >= MAX_KEYS_PER_KEYBIND)
			return
	key_bindings[full_key] += list(kb_name)
	key_bindings[full_key] = sortList(key_bindings[full_key])

	parent.update_movement_keys()
	save_preferences()
	ShowChoices(user)
