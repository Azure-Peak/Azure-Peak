/// A question maps to its options, or to a max length for a text answer (returned html encoded).
/proc/tgui_input_choices(mob/user, message, title = "Select", list/questions, list/requires, list/defaults, list/validators, list/descriptions, list/option_descriptions, ui_state = GLOB.tgui_always_state)
	if(!user)
		user = usr
	if(!length(questions))
		return null
	if(!istype(user))
		if(istype(user, /client))
			var/client/client = user
			user = client.mob
		else
			return null
	if(isnull(user.client))
		return null

	var/datum/tgui_choices_input/input = new(message, title, questions, requires, defaults, validators, descriptions, option_descriptions, ui_state)
	input.ui_interact(user)
	if(input.wait(user))
		. = input.get_shown_answers()
	qdel(input)

/// A requirement is one answer or a list of allowed answers.
/proc/choice_requirement_met(answer, needed)
	return islist(needed) ? (answer in needed) : answer == needed

/datum/tgui_choices_input
	var/title
	var/message
	var/list/questions = list()
	var/list/text_limits = list()
	var/list/requires = list()
	var/list/validators = list()
	var/list/descriptions = list()
	var/list/option_descriptions = list()
	var/list/answers = list()
	var/list/errors = list()
	var/submitted
	var/datum/ui_state/state

/datum/tgui_choices_input/New(message, title, list/questions, list/requires, list/defaults, list/validators, list/descriptions, list/option_descriptions, ui_state)
	src.title = title
	src.message = message
	for(var/question in questions)
		var/default = defaults?[question]
		if(isnum(questions[question]))
			text_limits[question] = questions[question]
			src.questions[question] = null
			answers[question] = istext(default) ? html_encode(default) : ""
			continue
		var/list/options = list()
		for(var/option in questions[question])
			options += option
		if(!length(options))
			continue
		src.questions[question] = options
		answers[question] = (default in options) ? default : options[1]
	if(requires)
		src.requires = requires.Copy()
	if(validators)
		src.validators = validators.Copy()
	if(descriptions)
		src.descriptions = descriptions.Copy()
	if(option_descriptions)
		src.option_descriptions = option_descriptions.Copy()
	state = ui_state

/datum/tgui_choices_input/Destroy(force)
	SStgui.close_uis(src)
	state = null
	validators = null
	return ..()

/datum/tgui_choices_input/proc/wait(mob/user)
	var/client/seen_client = user.client
	var/reopen_at = 0
	var/give_up_at = 0
	while(!submitted && !QDELETED(src) && !QDELETED(user))
		if(user.client != seen_client)
			seen_client = user.client
			reopen_at = world.time + 2 SECONDS
			give_up_at = seen_client ? 0 : world.time + TGUI_CHOICES_DISCONNECT_TIMEOUT
		if(give_up_at && world.time >= give_up_at)
			return FALSE
		if(seen_client && world.time >= reopen_at && !SStgui.get_open_ui(user, src))
			ui_interact(user)
		sleep(seen_client ? 0.2 SECONDS : 1 SECONDS)
	return TRUE

/datum/tgui_choices_input/proc/is_shown(question)
	var/list/needed = requires[question]
	for(var/other in needed)
		if(!choice_requirement_met(answers[other], needed[other]))
			return FALSE
	return TRUE

/datum/tgui_choices_input/proc/get_shown_answers()
	. = list()
	for(var/question in answers)
		if(is_shown(question))
			.[question] = answers[question]

/datum/tgui_choices_input/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "ChoicesInputModal")
		ui.open()

/datum/tgui_choices_input/ui_state(mob/user)
	return state

/datum/tgui_choices_input/ui_static_data(mob/user)
	var/list/question_data = list()
	for(var/question in questions)
		question_data += list(list(
			"name" = question,
			"options" = questions[question],
			"max_length" = text_limits[question],
			"requires" = requires[question],
			"desc" = descriptions[question],
			"option_descs" = option_descriptions[question],
		))
	return list(
		"title" = title,
		"message" = message,
		"questions" = question_data,
	)

/datum/tgui_choices_input/ui_data(mob/user)
	return list(
		"answers" = answers,
		"errors" = errors,
	)

/datum/tgui_choices_input/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	switch(action)
		if("select")
			var/question = params["question"]
			if(!istext(question) || !islist(questions[question]))
				return FALSE
			var/list/options = questions[question]
			if(!(params["option"] in options))
				return FALSE
			answers[question] = params["option"]
			errors -= question
			return TRUE
		if("submit")
			var/list/texts = params["texts"]
			var/list/raw_texts = list()
			for(var/question in text_limits)
				var/raw = islist(texts) ? texts[question] : null
				raw = istext(raw) ? trim(raw, PREVENT_CHARACTER_TRIM_LOSS(text_limits[question])) : ""
				raw_texts[question] = raw
				answers[question] = html_encode(raw)
			errors = list()
			for(var/question in validators)
				if(!(question in answers) || !is_shown(question))
					continue
				var/datum/callback/validator = validators[question]
				var/error = validator.Invoke((question in raw_texts) ? raw_texts[question] : answers[question])
				if(error)
					errors[question] = error
			if(length(errors))
				return TRUE
			submitted = TRUE
			SStgui.close_uis(src)
			return TRUE
	return FALSE
