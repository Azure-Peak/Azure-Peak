/datum/preferences/proc/ui_data_character_creator_classes(mob/user)
	var/list/data = list(
		"joblessrole" = joblessrole,
		"joblessrole_options" = list(RETURNTOLOBBY, BERANDOMJOB),
		"classes" = list()
	)

	// just in case, force SSjob to load
	SSjob.GetJob()

	var/list/classes_data = list()
	for(var/datum/job/job as anything in SSjob.occupations)
		if(!job.shown_in_class_setup())
			continue

		UNTYPED_LIST_ADD(classes_data, ui_data_for_class(user, job))
	data["classes"] = classes_data

	return data

/// Turn info about datum/job/job into a list suitable for TGUI consumption
/datum/preferences/proc/ui_data_for_class(mob/user, datum/job/job)
	var/list/data = job.ui_data(user)

	data["unavailable"] = JOB_AVAILABLE
	data["unavailable_details"] = ""
	data["pref"] = job_preferences[job.title]
	data["subprefs_set"] = has_set_subprefs(job)

	if(is_banned_from(user.ckey, job.title))
		data["unavailable"] = JOB_UNAVAILABLE_BANNED
		return data
	var/required_playtime_remaining = job.required_playtime_remaining(user.client)
	if(required_playtime_remaining)
		data["unavailable"] = JOB_UNAVAILABLE_PLAYTIME
		data["unavailable_details"] = "\[ [get_exp_format(required_playtime_remaining)] as [job.get_exp_req_type()] \]"
		return data
	if(!job.player_old_enough(user.client))
		var/available_in_days = job.available_in_days(user.client)
		data["unavailable"] = JOB_UNAVAILABLE_ACCOUNTAGE
		data["unavailable_details"] = "\[IN [(available_in_days)] DAYS\]"
		return data
	#ifdef USES_PQ
	if(job.below_min_pq(user.ckey))
		data["unavailable"] = JOB_UNAVAILABLE_PQ
		data["unavailable_details"] = "(Min PQ: [job.min_pq])"
		return data
	#endif
	if(!isnull(job.max_pq) && (get_playerquality(user.ckey) > job.max_pq))
		data["unavailable"] = JOB_UNAVAILABLE_PQ
		data["unavailable_details"] = "(Max PQ: [job.max_pq])"
		return data
	var/virtue_vice_details = job.get_unavailable_details(JOB_UNAVAILABLE_VIRTUESVICE, src)
	if(virtue_vice_details)
		data["unavailable"] = JOB_UNAVAILABLE_VIRTUESVICE
		data["unavailable_details"] = virtue_vice_details
		return data
	var/job_unavailable = JOB_AVAILABLE
	if(isnewplayer(parent?.mob))
		var/mob/dead/new_player/new_player = parent.mob
		job_unavailable = new_player.IsJobUnavailable(job.title, latejoin = FALSE)
	var/static/list/acceptable_unavailables = list(
		JOB_AVAILABLE,
		JOB_UNAVAILABLE_SLOTFULL,
	)
	if(!(job_unavailable in acceptable_unavailables))
		data["unavailable"] = job_unavailable
		data["unavailable_details"] = job.get_unavailable_details(job_unavailable, src) || ""
		return data

	return data
