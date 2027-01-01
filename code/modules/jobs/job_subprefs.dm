/datum/job_subpref
	var/key
	var/label
	var/note
	var/footnote
	var/input_type

/datum/job_subpref/proc/is_shown(list/roleprefs)
	return TRUE

/datum/job_subpref/proc/get_ui_data(datum/job/job, list/roleprefs)
	return list(
		"key" = key,
		"label" = label,
		"note" = note,
		"footnote" = footnote,
		"type" = input_type,
	)

/datum/job_subpref/proc/set_value(datum/job/job, list/roleprefs, list/params, mob/user)
	return FALSE

/datum/job_subpref/choice
	input_type = "choice"
	var/list/choices

/datum/job_subpref/choice/proc/get_choices(datum/job/job)
	. = list()
	for(var/name in choices)
		.[name] = name

/datum/job_subpref/choice/proc/get_choice_name(datum/job/job, stored)
	if(isnull(stored))
		return null
	var/list/available = get_choices(job)
	for(var/name in available)
		if(available[name] == stored)
			return name
	return null

/datum/job_subpref/choice/get_ui_data(datum/job/job, list/roleprefs)
	. = ..()
	var/list/names = list()
	for(var/name in get_choices(job))
		names += name
	.["options"] = names
	.["value"] = get_choice_name(job, roleprefs[key])

/datum/job_subpref/choice/set_value(datum/job/job, list/roleprefs, list/params, mob/user)
	var/name = params["value"]
	if(isnull(name))
		roleprefs[key] = null
		return TRUE
	var/list/available = get_choices(job)
	if(!istext(name) || !(name in available))
		return FALSE
	roleprefs[key] = available[name]
	return TRUE

/datum/job_subpref/choice/subclass
	key = "favorite_advclass"
	label = "Subclass"
	note = "You can choose a favorite subclass here. You'll automatically select this subclass on roundstart if possible."

/datum/job_subpref/choice/subclass/get_choices(datum/job/job)
	. = list()
	for(var/ctag in job.advclass_cat_rolls)
		for(var/datum/advclass/subclass as anything in SSrole_class_handler.sorted_class_categories[ctag])
			.[subclass.name] = subclass.type

/datum/job_subpref/choice/subclass/get_ui_data(datum/job/job, list/roleprefs)
	. = ..()
	var/list/groups = list()
	for(var/ctag in job.advclass_cat_rolls)
		for(var/datum/advclass/subclass as anything in SSrole_class_handler.sorted_class_categories[ctag])
			groups[subclass.name] = subclass.class_select_category
	.["groups"] = groups

/datum/job_subpref/choice/subclass/get_choice_name(datum/job/job, stored)
	var/datum/advclass/favorite = stored
	return favorite ? favorite::name : null

/datum/job_subpref/choice/bounty_poster
	key = "bounty_poster_key"
	label = "Bounty Poster"

/datum/job_subpref/choice/bounty_poster/get_choices(datum/job/job)
	return get_bounty_choices(GLOB.bounty_posters)

/datum/job_subpref/choice/bounty_severity
	key = "bounty_severity_key"
	label = "Bounty Severity"

/datum/job_subpref/text
	input_type = "text"
	var/max_length = MAX_NAME_LEN
	var/multiline = FALSE
	var/encode = TRUE

/datum/job_subpref/text/proc/get_preview(list/roleprefs)
	return null

/datum/job_subpref/text/get_ui_data(datum/job/job, list/roleprefs)
	. = ..()
	var/stored = roleprefs[key]
	.["value"] = encode && stored ? UNLINT(html_decode(stored)) : stored
	.["max_length"] = max_length
	.["multiline"] = multiline
	.["preview"] = get_preview(roleprefs)

/datum/job_subpref/text/set_value(datum/job/job, list/roleprefs, list/params, mob/user)
	var/value = params["value"]
	if(!istext(value))
		return FALSE
	value = trim(value, PREVENT_CHARACTER_TRIM_LOSS(max_length))
	roleprefs[key] = (encode ? html_encode(value) : value) || null
	return TRUE

/datum/job_subpref/text/bounty_crime
	key = "my_crime"
	label = "Bounty Reason"
	max_length = MAX_NOTE_SIZE
	multiline = TRUE
	encode = FALSE

/datum/job_subpref/toggles
	input_type = "toggles"

/datum/job_subpref/toggles/proc/get_options()
	return list()

/datum/job_subpref/toggles/proc/get_picked(list/roleprefs)
	return roleprefs[key] || list()

/datum/job_subpref/toggles/proc/get_locked_reason(list/roleprefs)
	return null

/datum/job_subpref/toggles/get_ui_data(datum/job/job, list/roleprefs)
	. = ..()
	.["options"] = get_options()
	.["picked"] = get_picked(roleprefs)
	.["locked_reason"] = get_locked_reason(roleprefs)

/datum/job_subpref/toggles/set_value(datum/job/job, list/roleprefs, list/params, mob/user)
	var/option = params["value"]
	if(!(option in get_options()) || get_locked_reason(roleprefs))
		return FALSE
	var/list/picked = get_picked(roleprefs)
	picked = picked.Copy()
	if(option in picked)
		picked -= option
	else
		picked += option
	roleprefs[key] = picked
	return TRUE
