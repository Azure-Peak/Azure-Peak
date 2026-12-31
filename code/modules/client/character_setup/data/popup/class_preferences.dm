/datum/preferences/proc/ui_data_popup_class_preferences(mob/user)
	var/list/data = list(
		"class_prefs" = list(),
		"titles_pref" = titles_pref,
	)

	SSjob.GetJob()

	var/list/class_prefs = list()
	for(var/datum/job/job as anything in SSjob.occupations)
		if(!job.shown_in_class_setup() || !job.uses_subprefs())
			continue
		var/list/roleprefs = job_subprefs?[job.title] || list()
		var/list/fields = list()
		for(var/datum/job_subpref/subpref as anything in job.get_subprefs())
			if(subpref.is_shown(roleprefs))
				UNTYPED_LIST_ADD(fields, subpref.get_ui_data(job, roleprefs))
		UNTYPED_LIST_ADD(class_prefs, list(
			"title" = job.title,
			"pref" = job_preferences[job.title],
			"is_set" = has_set_subprefs(job),
			"fields" = fields,
		))
	data["class_prefs"] = class_prefs

	return data

/datum/preferences/proc/has_set_subprefs(datum/job/job)
	var/list/roleprefs = job_subprefs?[job.title]
	for(var/key in roleprefs)
		var/value = roleprefs[key]
		if(islist(value) ? length(value) : value)
			return TRUE
	return FALSE
