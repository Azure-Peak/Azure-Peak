/datum/chronicle/proc/portraits_unsealed()
	return SSticker.current_state == GAME_STATE_FINISHED

/datum/chronicle/proc/notable_entry(title, color, unit, stat_name, stat)
	var/list/entry = list("title" = title, "color" = color, "unit" = unit, "person" = null)
	var/mob/living/holder = get_chronicle_stat_holder(stat_name)
	if(!istype(holder))
		return entry
	entry["person"] = list(
		"name" = plain_text(holder.real_name),
		"job" = holder.job ? plain_text(holder.job) : null,
		"value" = stat ? holder.get_stat(stat) : get_mammons_in_atom(holder),
		"portrait" = portraits_unsealed() ? get_headshot_base64(holder) : null,
	)
	return entry

/datum/chronicle/proc/build_notables_snapshot()
	var/list/people = list()
	people += list(notable_entry("Strongman", "#bd1717", "strength", CHRONICLE_STATS_STRONGEST_PERSON, STAT_STRENGTH))
	people += list(notable_entry("Genius", "#5eb6e6", "intelligence", CHRONICLE_STATS_WISEST_PERSON, STAT_INTELLIGENCE))
	people += list(notable_entry("Magnate", "#d8dd90", "mammons", CHRONICLE_STATS_RICHEST_PERSON))
	people += list(notable_entry("Lucky Devil", "#54d666", "luck", CHRONICLE_STATS_LUCKIEST_PERSON, STAT_FORTUNE))
	people += list(notable_entry("Speedster", "#54d6c2", "speed", CHRONICLE_STATS_FASTEST_PERSON, STAT_SPEED))
	people += list(notable_entry("Idiot", "#e67e22", "intelligence", CHRONICLE_STATS_DUMBEST_PERSON, STAT_INTELLIGENCE))
	people += list(notable_entry("Turtle", "#a569bd", "speed", CHRONICLE_STATS_SLOWEST_PERSON, STAT_SPEED))
	people += list(notable_entry("Walking Disaster", "#e74c3c", "luck", CHRONICLE_STATS_UNLUCKIEST_PERSON, STAT_FORTUNE))
	return list(
		"sealed" = !portraits_unsealed(),
		"people" = people,
	)

/datum/chronicle/proc/outlaw_portrait(outlaw_name)
	var/list/credit = GLOB.credits_icons[outlaw_name]
	if(!credit?["icon"])
		return null
	var/icon/portrait = icon(credit["icon"])
	portrait.Crop(1, 49, 96, 96)
	return icon2base64(portrait)

/datum/chronicle/proc/build_outlaws_snapshot()
	var/list/names = list()
	for(var/mob/living/carbon/human/outlaw in GLOB.human_list)
		if(outlaw.real_name in GLOB.outlawed_players)
			names |= outlaw.real_name
	var/list/posters = list()
	for(var/outlaw_name in names)
		posters += list(list(
			"name" = plain_text(outlaw_name),
			"portrait" = portraits_unsealed() ? outlaw_portrait(outlaw_name) : null,
		))
	return list(
		"sealed" = !portraits_unsealed(),
		"posters" = posters,
	)
