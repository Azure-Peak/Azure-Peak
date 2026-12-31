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
			show_commends(ui.user)
			return TRUE
		if("curses")
			show_curses(ui.user)
			return TRUE

/datum/reference_window/player_quality/proc/show_commends(mob/user)
	log_admin_view(GLOB.directory[target_ckey] || target_ckey, "had their commends viewed")
	var/list/lines = list("<center>[target_ckey]</center>")
	var/list/commends = read_save_json("commends.json")
	for(var/giver in commends)
		lines += "[giver]: [commends[giver]]<br>"
	var/datum/browser/noclose/popup = new(user, "commendscheck", "", 370, 220)
	popup.set_content(lines.Join())
	popup.open()

/datum/reference_window/player_quality/proc/show_curses(mob/user)
	log_admin_view(GLOB.directory[target_ckey] || target_ckey, "had their curses viewed")
	var/list/lines = list("<center>[target_ckey]</center>")
	var/list/curses = read_save_json("curses.json")
	for(var/curse in CURSE_MASTER_LIST)
		lines += "[curse] [curses[curse] ? "ENABLED" : "DISABLED"]<br>"
	var/datum/browser/noclose/popup = new(user, "cursecheck", "", 370, 220)
	popup.set_content(lines.Join())
	popup.open()

/datum/reference_window/player_quality/proc/read_save_json(file_name)
	var/json_file = file("data/player_saves/[copytext(target_ckey, 1, 2)]/[target_ckey]/[file_name]")
	if(!fexists(json_file))
		return list()
	return json_decode(file2text(json_file))
