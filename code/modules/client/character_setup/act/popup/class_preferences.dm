/datum/preferences/proc/ui_act_popup_class_preferences(action, list/params, datum/tgui/ui, datum/ui_state/state)
	var/mob/user = ui.user

	switch(action)
		if("set_subpref")
			var/datum/job/job = get_subpref_job(params["job"])
			if(!job)
				return CHARACTER_ACT_DATA_UPDATE

			var/list/roleprefs = job.get_roleprefs(parent)
			for(var/datum/job_subpref/subpref as anything in job.get_subprefs())
				if(subpref.key != params["key"] || !subpref.is_shown(roleprefs))
					continue
				if(subpref.set_value(job, roleprefs, params, user))
					verbose_pref_log_notification(user, "notice", "[job.title] preference \"[subpref.label]\" changed")
				break
			return CHARACTER_ACT_DATA_UPDATE
		if("reset_subprefs")
			var/datum/job/job = get_subpref_job(params["job"])
			if(!job)
				return CHARACTER_ACT_DATA_UPDATE

			job_subprefs?.Remove(job.title)
			verbose_pref_log_notification(user, "warning", "[job.title] preferences reset")
			return CHARACTER_ACT_DATA_UPDATE

/datum/preferences/proc/get_subpref_job(title)
	if(!istext(title))
		return null
	var/datum/job/job = SSjob.GetJob(title)
	return job?.uses_subprefs() ? job : null
