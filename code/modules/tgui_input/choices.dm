/// Returns null if the user has no client.
/proc/tgui_input_choices(mob/user, message, title = "Select", list/questions, list/requires, list/defaults, ui_state = GLOB.tgui_always_state)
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

	var/datum/tgui_choices_input/input = new(message, title, questions, requires, defaults, ui_state)
	input.ui_interact(user)
	input.wait()
	. = input.get_shown_answers()
	qdel(input)

/datum/tgui_choices_input
	var/title
	var/message
	var/list/questions = list()
	var/list/requires = list()
	var/list/answers = list()
	var/closed
	var/datum/ui_state/state

/datum/tgui_choices_input/New(message, title, list/questions, list/requires, list/defaults, ui_state)
	src.title = title
	src.message = message
	for(var/question in questions)
		var/list/options = list()
		for(var/option in questions[question])
			options += option
		if(!length(options))
			continue
		src.questions[question] = options
		var/default = defaults?[question]
		answers[question] = (default in options) ? default : options[1]
	if(requires)
		src.requires = requires.Copy()
	state = ui_state

/datum/tgui_choices_input/Destroy(force)
	SStgui.close_uis(src)
	state = null
	return ..()

/datum/tgui_choices_input/proc/wait()
	while(!closed && !QDELETED(src))
		stoplag(1)

/datum/tgui_choices_input/proc/is_shown(question)
	var/list/needed = requires[question]
	for(var/other in needed)
		if(answers[other] != needed[other])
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

/datum/tgui_choices_input/ui_close(mob/user)
	. = ..()
	closed = TRUE

/datum/tgui_choices_input/ui_state(mob/user)
	return state

/datum/tgui_choices_input/ui_static_data(mob/user)
	var/list/question_data = list()
	for(var/question in questions)
		question_data += list(list(
			"name" = question,
			"options" = questions[question],
			"requires" = requires[question],
		))
	return list(
		"title" = title,
		"message" = message,
		"questions" = question_data,
	)

/datum/tgui_choices_input/ui_data(mob/user)
	return list("answers" = answers)

/datum/tgui_choices_input/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	switch(action)
		if("select")
			var/question = params["question"]
			if(!istext(question) || !(question in questions))
				return FALSE
			var/list/options = questions[question]
			if(!(params["option"] in options))
				return FALSE
			answers[question] = params["option"]
			return TRUE
		if("submit")
			closed = TRUE
			SStgui.close_uis(src)
			return TRUE
	return FALSE
