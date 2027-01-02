#define BOUNTY_POSTER_QUESTION "Bounty Poster"
#define BOUNTY_AMOUNT_QUESTION "Bounty Amount"
#define BOUNTY_CRIME_QUESTION "Crime"

/// A bounty a class posts on itself at spawn. Asks only what the player's bounty presets leave unanswered.
/datum/wanted_bounty
	var/subpref_job
	var/preset_severity_var
	var/list/severities
	var/severity_prompt = "How severe are your crimes?"
	var/default_crime = "crimes against the Crown"
	var/list/outlawing_severities
	var/opt_in_question
	var/opt_in_prompt
	var/list/opt_in_options
	var/opt_in_trait

	var/poster_key
	var/severity_key
	var/crime
	var/posted = FALSE

/datum/wanted_bounty/New(mob/living/carbon/human/H)
	var/datum/preferences/prefs = H?.client?.prefs
	var/list/roleprefs = subpref_job ? prefs?.job_subprefs?[subpref_job] : null
	poster_key = roleprefs?["bounty_poster_key"]
	severity_key = roleprefs?["bounty_severity_key"]
	crime = roleprefs?["my_crime"]
	if(prefs?.preset_bounty_enabled)
		poster_key ||= prefs.preset_bounty_poster_key
		severity_key ||= prefs.vars[preset_severity_var]
		crime ||= prefs.preset_bounty_crime
	if(poster_key && !GLOB.bounty_posters[poster_key])
		poster_key = null
	if(severity_key && !severities[severity_key])
		severity_key = null

/datum/wanted_bounty/proc/add_questions(list/questions, list/requires, list/descriptions, list/option_descriptions)
	var/list/gate
	if(opt_in_question)
		questions[opt_in_question] = opt_in_options
		descriptions[opt_in_question] = opt_in_prompt
		gate = list()
		gate[opt_in_question] = opt_in_options[1]

	if(!poster_key)
		var/list/posters = list()
		for(var/key in GLOB.bounty_posters)
			posters[GLOB.bounty_posters[key]] = key
		questions[BOUNTY_POSTER_QUESTION] = posters
		descriptions[BOUNTY_POSTER_QUESTION] = "Who placed a bounty on you?"
		if(gate)
			requires[BOUNTY_POSTER_QUESTION] = gate

	if(!severity_key)
		var/list/amounts = list()
		var/list/ranges = list()
		for(var/key in severities)
			var/list/severity = severities[key]
			amounts[severity["name"]] = key
			ranges[severity["name"]] = "[severity["min"]] to [severity["max"]] mammon"
		questions[BOUNTY_AMOUNT_QUESTION] = amounts
		descriptions[BOUNTY_AMOUNT_QUESTION] = severity_prompt
		option_descriptions[BOUNTY_AMOUNT_QUESTION] = ranges
		if(gate)
			requires[BOUNTY_AMOUNT_QUESTION] = gate

	if(!crime)
		questions[BOUNTY_CRIME_QUESTION] = MAX_NOTE_SIZE
		descriptions[BOUNTY_CRIME_QUESTION] = "What is your crime?"
		if(gate)
			requires[BOUNTY_CRIME_QUESTION] = gate

/datum/wanted_bounty/proc/ask(mob/living/carbon/human/H)
	var/list/questions = list()
	var/list/requires = list()
	var/list/descriptions = list()
	var/list/option_descriptions = list()
	add_questions(questions, requires, descriptions, option_descriptions)
	var/list/answers
	if(length(questions))
		answers = tgui_input_choices(H, null, "Bounty", questions, requires, null, null, descriptions, option_descriptions)
	apply(H, answers)

/datum/wanted_bounty/proc/apply(mob/living/carbon/human/H, list/answers)
	if(opt_in_question && answers?[opt_in_question] != opt_in_options[1])
		return

	if(!poster_key)
		var/poster_name = answers?[BOUNTY_POSTER_QUESTION]
		for(var/key in GLOB.bounty_posters)
			if(GLOB.bounty_posters[key] == poster_name)
				poster_key = key
		poster_key ||= GLOB.bounty_posters[1]

	if(!severity_key)
		var/severity_name = answers?[BOUNTY_AMOUNT_QUESTION]
		for(var/key in severities)
			if(severities[key]["name"] == severity_name)
				severity_key = key
		severity_key ||= severities[1]

	crime ||= UNLINT(html_decode(answers?[BOUNTY_CRIME_QUESTION]))
	crime ||= default_crime

	if(severity_key in outlawing_severities)
		if(poster_key == "AZURIA")
			GLOB.outlawed_players += H.real_name
		else
			GLOB.excommunicated_players += H.real_name

	var/list/severity = severities[severity_key]
	var/list/descriptors = H.get_mob_descriptors()
	add_bounty(
		H.real_name,
		H.dna.species,
		H.gender,
		build_coalesce_description_nofluff(descriptors, H, list(MOB_DESCRIPTOR_SLOT_HEIGHT), "%DESC1%"),
		build_coalesce_description_nofluff(descriptors, H, list(MOB_DESCRIPTOR_SLOT_BODY), "%DESC1%"),
		build_coalesce_description_nofluff(descriptors, H, list(MOB_DESCRIPTOR_SLOT_VOICE), "%DESC1%"),
		rand(severity["min"], severity["max"]),
		crime,
		GLOB.bounty_posters[poster_key],
		null,
		TRUE
	)
	if(opt_in_trait)
		ADD_TRAIT(H, opt_in_trait, TRAIT_GENERIC)
	posted = TRUE

/datum/wanted_bounty/wretch
	subpref_job = "Wretch"
	preset_severity_var = "preset_bounty_severity_key"
	outlawing_severities = list("ATROCITY", "UNFORGIVABLE")
	severities = list(
		"MISDEED" = list("name" = "Misdeed", "min" = 100, "max" = 250), //T1 Debuff
		"HARM" = list("name" = "Harm towards lyfe", "min" = 250, "max" = 400), //T2 Debuff
		"ATROCITY" = list("name" = "Horrific atrocities", "min" = 400, "max" = 500), //T3 Debuff
		"UNFORGIVABLE" = list("name" = "Unforgivable sins against mankind", "min" = 501, "max" = 750), //Pacifism
	)

/datum/wanted_bounty/wretch/apply(mob/living/carbon/human/H, list/answers)
	. = ..()
	if(posted && H.has_flaw(/datum/charflaw/wanted))
		to_chat(H, span_danger("You are wanted; you have a price on your head. Expect conflict to find you whether you seek it or not."))
	else
		to_chat(H, span_danger("You are playing an Antagonist role. By choosing to spawn as a Wretch, you are expected to actively create conflict with other players. Failing to play this role with the appropriate gravitas may result in punishment for Low Roleplay standards."))

/datum/wanted_bounty/wretch/optional
	opt_in_question = "Wanted"
	opt_in_prompt = "Were you outed with a price on your head?"
	opt_in_options = list("Yes", "No")
	opt_in_trait = TRAIT_OUTLAW

/datum/wanted_bounty/bandit
	preset_severity_var = "preset_bounty_severity_b_key"
	severity_prompt = "How notorious are you?"
	default_crime = "Brigandry"
	opt_in_question = "Wanted"
	opt_in_prompt = "Are you a known criminal?"
	opt_in_options = list("I am a notorious criminal", "I am a nobody")
	opt_in_trait = TRAIT_KNOWNCRIMINAL
	severities = list(
		"FISH" = list("name" = "Small Fish", "min" = 250, "max" = 400), //T2 Debuff
		"BUTCHER" = list("name" = "Bay Butcher", "min" = 400, "max" = 500), //T3 Debuff
		"BOOGEYMAN" = list("name" = "Azurean Boogeyman", "min" = 501, "max" = 1000), //Pacifism
	)

/datum/wanted_bounty/vagabond
	subpref_job = "Vagabond"
	preset_severity_var = "preset_bounty_severity_v_key"
	outlawing_severities = list("HEFTY")
	severities = list(
		"MEAGER" = list("name" = "Meager", "min" = 100, "max" = 150), //T1 Debuff
		"MODERATE" = list("name" = "Moderate", "min" = 150, "max" = 200), //T1 Debuff
		"HEFTY" = list("name" = "Hefty", "min" = 200, "max" = 250), //T1 Debuff
	)

/datum/wanted_bounty/runaway_prisoner
	severities = list(
		"ESCAPED" = list("name" = "Escaped", "min" = 100, "max" = 200),
	)

/datum/wanted_bounty/runaway_prisoner/New(mob/living/carbon/human/H)
	var/datum/preferences/prefs = H?.client?.prefs
	if(prefs?.preset_bounty_enabled)
		crime = prefs.preset_bounty_crime
	poster_key = "AZURIA"
	severity_key = "ESCAPED"

#undef BOUNTY_POSTER_QUESTION
#undef BOUNTY_AMOUNT_QUESTION
#undef BOUNTY_CRIME_QUESTION
