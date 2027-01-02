/datum/class_preview
	var/title
	var/list/classes
	var/datum/job/job
	var/selected

/datum/class_preview/New(title, list/classes, datum/job/job, selected)
	src.title = title
	src.classes = classes
	src.job = job
	src.selected = selected

/datum/class_preview/Destroy(force)
	SStgui.close_uis(src)
	classes = null
	job = null
	return ..()

/datum/class_preview/proc/open(mob/user)
	for(var/datum/tgui/ui as anything in user.tgui_open_uis.Copy())
		if(istype(ui.src_object, /datum/class_preview) && ui.src_object != src)
			ui.close()
	ui_interact(user)

/datum/class_preview/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "ClassPreview")
		ui.open()

/datum/class_preview/ui_state(mob/user)
	return GLOB.always_state

/datum/class_preview/ui_close(mob/user)
	. = ..()
	qdel(src)

/datum/class_preview/ui_static_data(mob/user)
	var/list/job_data = job?.get_preview_data()
	var/list/class_data = list()
	if(!job_data?["obscured"])
		for(var/datum/advclass/advclass as anything in classes)
			class_data += list(advclass.get_preview_data())
	return list(
		"title" = title,
		"job" = job_data,
		"classes" = class_data,
		"selected" = selected,
	)
