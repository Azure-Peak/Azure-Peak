/datum/reference_window
	var/interface
	var/title

/datum/reference_window/Destroy(force)
	SStgui.close_uis(src)
	return ..()

/datum/reference_window/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, interface, title)
		ui.set_autoupdate(FALSE)
		ui.open()

/datum/reference_window/ui_state(mob/user)
	return GLOB.tgui_always_state

/datum/reference_window/ui_close(mob/user)
	. = ..()
	qdel(src)

/mob/proc/open_reference_window(window_type)
	for(var/datum/tgui/open_ui as anything in tgui_open_uis)
		if(istype(open_ui.src_object, window_type) && open_ui.window)
			winset(src, open_ui.window.id, "focus=true")
			return
	var/datum/reference_window/reference = new window_type
	reference.ui_interact(src)

/mob/proc/close_reference_windows(window_type = /datum/reference_window)
	for(var/datum/tgui/open_ui as anything in tgui_open_uis)
		if(istype(open_ui.src_object, window_type))
			open_ui.close()

/datum/reference_window/formatting_help
	interface = "FormattingHelp"
	title = "Formatting Help"

/datum/reference_window/player_quality
	interface = "PlayerQuality"
	title = "Player Quality"
	var/target_ckey

/datum/reference_window/player_quality/New(target_ckey)
	. = ..()
	src.target_ckey = ckey(target_ckey)

/datum/reference_window/player_quality/ui_static_data(mob/user)
	var/list/history = list()
	for(var/entry in world.file2list("data/player_saves/[copytext(target_ckey, 1, 2)]/[target_ckey]/playerquality.txt"))
		if(entry)
			history.Insert(1, entry)
	return list(
		"ckey" = target_ckey,
		"pq_name" = get_playerquality(target_ckey, TRUE),
		"pq" = "[get_playerquality(target_ckey, FALSE)]",
		"commends" = get_commends(target_ckey),
		"round_points" = get_roundpoints(target_ckey),
		"rounds_survived" = get_roundsplayed(target_ckey),
		"history" = history,
		"is_admin" = check_rights_for(user.client, R_ADMIN),
	)

/datum/reference_window/player_quality/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	if(!check_rights_for(ui.user.client, R_ADMIN))
		return
	switch(action)
		if("commends")
			open_record(ui.user, /datum/reference_window/player_record/commends, "had their commends viewed")
			return TRUE
		if("curses")
			open_record(ui.user, /datum/reference_window/player_record/curses, "had their curses viewed")
			return TRUE

/datum/reference_window/player_quality/proc/open_record(mob/user, record_type, log_text)
	log_admin_view(GLOB.directory[target_ckey] || target_ckey, log_text)
	user.close_reference_windows(record_type)
	var/datum/reference_window/player_record/record = new record_type(target_ckey)
	record.ui_interact(user)

/datum/reference_window/player_record
	interface = "PlayerRecord"
	var/target_ckey

/datum/reference_window/player_record/New(target_ckey)
	. = ..()
	src.target_ckey = ckey(target_ckey)

/datum/reference_window/player_record/ui_state(mob/user)
	return ADMIN_STATE(R_ADMIN)

/datum/reference_window/player_record/ui_static_data(mob/user)
	return list(
		"ckey" = target_ckey,
		"rows" = get_rows(),
	)

/datum/reference_window/player_record/proc/get_rows()
	return list()

/datum/reference_window/player_record/proc/read_save_json(file_name)
	var/json_file = file("data/player_saves/[copytext(target_ckey, 1, 2)]/[target_ckey]/[file_name]")
	if(!fexists(json_file))
		return list()
	return json_decode(file2text(json_file))

/datum/reference_window/player_record/commends
	title = "Commends"

/datum/reference_window/player_record/commends/get_rows()
	. = list()
	var/list/commends = read_save_json("commends.json")
	for(var/giver in commends)
		. += list(list("name" = giver, "value" = "[commends[giver]]"))

/datum/reference_window/player_record/curses
	title = "Curses"

/datum/reference_window/player_record/curses/get_rows()
	. = list()
	var/list/curses = read_save_json("curses.json")
	for(var/curse in CURSE_MASTER_LIST)
		. += list(list("name" = curse, "value" = curses[curse] ? "Enabled" : "Disabled"))
