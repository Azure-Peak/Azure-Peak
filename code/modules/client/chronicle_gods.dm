/datum/chronicle/proc/plain_text(text)
	var/static/regex/markup_tags = regex("<\[^>\]*>", "g")
	return STRIP_HTML_SIMPLE(html_decode(markup_tags.Replace("[text]", "")), MAX_MESSAGE_LEN)

/datum/chronicle/proc/plain_text_list(list/entries)
	var/list/cleaned = list()
	for(var/entry in entries)
		cleaned += plain_text(entry)
	return cleaned

/datum/chronicle/proc/build_whispers_snapshot()
	return list(
		"last_words" = plain_text_list(GLOB.last_words),
		"prayers" = plain_text_list(GLOB.prayers),
	)

/datum/chronicle/proc/build_gods_snapshot()
	var/list/interventions = list()
	for(var/datum/world_trait/trait in SSmapping.active_world_traits)
		interventions += list(list(
			"name" = plain_text(trait.name),
			"desc" = plain_text(trait.desc),
		))

	var/list/points_by_god = get_god_rankings()
	var/list/rankings = list()
	for(var/storyteller_type in SSgamemode.storytellers)
		var/datum/storyteller/god = SSgamemode.storytellers[storyteller_type]
		if(!god || istype(god, /datum/storyteller/gamemode))
			continue
		rankings += list(list(
			"name" = god.name,
			"color" = god.color_theme,
			"points" = points_by_god[god.name] || 0,
		))
	sortTim(rankings, GLOBAL_PROC_REF(cmp_god_ranking))

	var/list/events_by_track = list()
	for(var/datum/round_event_control/event_control in SSgamemode.control)
		var/occurrences = event_control.occurrences - event_control.last_round_occurrences
		if(occurrences <= 0)
			continue
		if(!events_by_track[event_control.track])
			events_by_track[event_control.track] = list()
		events_by_track[event_control.track] += list(list("label" = plain_text(event_control.name), "value" = occurrences))

	var/list/event_tracks = list()
	for(var/track in EVENT_TRACKS)
		event_tracks += list(list(
			"name" = track,
			"events" = events_by_track[track] || list(),
		))

	return list(
		"interventions" = interventions,
		"rankings" = rankings,
		"event_tracks" = event_tracks,
	)
