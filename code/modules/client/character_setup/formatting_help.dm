/datum/formatting_help

/datum/formatting_help/Destroy(force)
	SStgui.close_uis(src)
	return ..()

/datum/formatting_help/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "FormattingHelp", "Formatting Help")
		ui.set_autoupdate(FALSE)
		ui.open()

/datum/formatting_help/ui_state(mob/user)
	return GLOB.tgui_always_state

/datum/formatting_help/ui_close(mob/user)
	. = ..()
	qdel(src)

/datum/preferences/proc/open_formatting_help(mob/user)
	for(var/datum/tgui/open_ui as anything in user.tgui_open_uis)
		if(istype(open_ui.src_object, /datum/formatting_help) && open_ui.window)
			winset(user, open_ui.window.id, "focus=true")
			return
	var/datum/formatting_help/help = new
	help.ui_interact(user)
