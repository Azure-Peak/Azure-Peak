GLOBAL_DATUM(chronicle, /datum/chronicle)

/proc/get_chronicle()
	if(!GLOB.chronicle)
		GLOB.chronicle = new /datum/chronicle()
	return GLOB.chronicle

/proc/can_view_chronicle(mob/user)
	if(!user?.client)
		return FALSE
	if(SSticker.current_state == GAME_STATE_FINISHED)
		return TRUE
	return check_rights_for(user.client, R_ADMIN) || check_rights_for(user.client, R_DEBUG)

/datum/chronicle
	var/list/cached_sections = list()

/datum/chronicle/ui_state(mob/user)
	return GLOB.always_state

/datum/chronicle/ui_status(mob/user, datum/ui_state/state)
	if(!can_view_chronicle(user))
		return UI_CLOSE
	return ..()

/datum/chronicle/ui_interact(mob/user, datum/tgui/ui)
	if(!can_view_chronicle(user))
		return
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "Chronicle", "The Chronicle")
		ui.open()
		ui.set_autoupdate(FALSE)
	else
		update_static_data(user, ui)

/datum/chronicle/ui_static_data(mob/user)
	var/list/data = list()
	var/list/statistics = get_section("statistics")
	var/list/visible_featured = list()
	for(var/list/category as anything in statistics["featured"])
		if(category["admin_only"] && !user.client?.holder)
			continue
		visible_featured += list(category)
	data["statistics"] = list(
		"gods" = statistics["gods"],
		"general" = statistics["general"],
		"census" = statistics["census"],
		"featured" = visible_featured,
	)
	data["blood_toll"] = get_section("blood_toll")
	data["church"] = get_section("church")
	data["gods"] = get_section("gods")
	data["whispers"] = get_section("whispers")
	data["heroes"] = get_section("heroes")
	data["villains"] = get_section("villains")
	data["notables"] = get_section("notables")
	data["outlaws"] = get_section("outlaws")
	data["influences"] = get_section("influences")
	data["economics"] = get_section("economics")
	data["psydon_lives"] = psydon_lives_for(user)
	return data

/datum/chronicle/proc/get_section(section)
	if(cached_sections[section])
		return cached_sections[section]
	var/list/snapshot
	switch(section)
		if("statistics")
			snapshot = build_statistics_snapshot()
		if("blood_toll")
			snapshot = build_blood_toll_snapshot()
		if("church")
			snapshot = build_church_snapshot()
		if("gods")
			snapshot = build_gods_snapshot()
		if("whispers")
			snapshot = build_whispers_snapshot()
		if("heroes")
			snapshot = build_heroes_snapshot()
		if("villains")
			snapshot = build_villains_snapshot()
		if("notables")
			snapshot = build_notables_snapshot()
		if("outlaws")
			snapshot = build_outlaws_snapshot()
		if("influences")
			snapshot = build_influences_snapshot()
		if("economics")
			snapshot = build_economics_snapshot()
	if(SSticker.current_state == GAME_STATE_FINISHED)
		cached_sections[section] = snapshot
	return snapshot

/datum/chronicle/proc/build_statistics_snapshot()
	return list(
		"gods" = build_leading_gods_snapshot(),
		"general" = build_general_snapshot(),
		"census" = build_census_snapshot(),
		"featured" = build_featured_snapshot(),
	)

/datum/chronicle/proc/stat_row(label, color, list/stat_keys)
	var/total = 0
	for(var/stat_key in stat_keys)
		total += GLOB.azure_round_stats[stat_key] || 0
	return list("label" = label, "color" = color, "value" = round(total, 0.1))

/datum/chronicle/proc/build_leading_gods_snapshot()
	var/max_influence = -INFINITY
	var/max_chosen = 0
	var/reigning_influence = -INFINITY
	var/datum/storyteller/most_influential
	var/datum/storyteller/most_frequent
	for(var/storyteller_type in SSgamemode.storytellers)
		var/datum/storyteller/god = SSgamemode.storytellers[storyteller_type]
		if(!god || istype(god, /datum/storyteller/gamemode))
			continue
		var/influence = SSgamemode.calculate_storyteller_influence(god.type)
		if(influence > max_influence)
			max_influence = influence
			most_influential = god
		if(god.times_chosen > max_chosen || (god.times_chosen == max_chosen && influence > reigning_influence))
			max_chosen = god.times_chosen
			reigning_influence = influence
			most_frequent = god
	return list(
		"influential" = max_influence > 0 ? list("name" = most_influential.name, "color" = most_influential.color_theme) : null,
		"reigning" = max_chosen > 0 ? list("name" = most_frequent.name, "color" = most_frequent.color_theme) : null,
	)

/datum/chronicle/proc/build_general_snapshot()
	var/list/rows = list()
	rows += list(stat_row("Total Deaths", "#9b6937", list(STATS_DEATHS)))
	rows += list(stat_row("Noble Deaths", "#6b5ba1", list(STATS_NOBLE_DEATHS)))
	rows += list(stat_row("Revivals", "#e6b327", list(STATS_ASTRATA_REVIVALS)))
	rows += list(stat_row("Lux Revivals", "#2dc5bd", list(STATS_LUX_REVIVALS)))
	rows += list(stat_row("Moat Fallers", "#825b1c", list(STATS_MOAT_FALLERS)))
	rows += list(stat_row("Ankles Broken", "#ac5d5d", list(STATS_ANKLES_BROKEN)))
	rows += list(stat_row("People Smitten", "#e6d927", list(STATS_PEOPLE_SMITTEN)))
	rows += list(stat_row("People Drowned", "#50aeb4", list(STATS_PEOPLE_DROWNED)))
	rows += list(stat_row("Drugs Snorted", "#c24bc2", list(STATS_DRUGS_SNORTED)))
	rows += list(stat_row("Laughs Had", "#90a037", list(STATS_LAUGHS_MADE)))
	rows += list(stat_row("Taxes Collected", "#f5c02e", list(STATS_TAXES_COLLECTED)))
	rows += list(stat_row("Triumphs Awarded", "#36959c", list(STATS_TRIUMPHS_AWARDED)))
	var/list/stolen = stat_row("Triumphs Stolen", "#a02fa4", list(STATS_TRIUMPHS_STOLEN))
	stolen["value"] = stolen["value"] * -1
	rows += list(stolen)
	rows += list(stat_row("Prayers Made", "#d7da2f", list(STATS_PRAYERS_MADE)))
	rows += list(stat_row("Graves Consecrated", "#bacfd6", list(STATS_GRAVES_CONSECRATED)))
	rows += list(stat_row("Active Deadites", "#9c3e46", list(STATS_DEADITES_ALIVE)))
	rows += list(stat_row("Beards Shaved", "#0f555c", list(STATS_BEARDS_SHAVED)))
	rows += list(stat_row("Skills Learned", "#6e7c81", list(STATS_SKILLS_LEARNED)))
	rows += list(stat_row("Plants Harvested", "#23af4d", list(STATS_PLANTS_HARVESTED)))
	rows += list(stat_row("Fish Caught", "#4492a5", list(STATS_FISH_CAUGHT)))
	rows += list(stat_row("Trees Felled", "#836033", list(STATS_TREES_CUT)))
	rows += list(stat_row("Organs Eaten", "#af2323", list(STATS_ORGANS_EATEN)))
	return rows

/datum/chronicle/proc/build_census_snapshot()
	var/list/people = list()
	people += list(stat_row("Total Populace", "#4682B4", list(STATS_TOTAL_POPULATION)))
	people += list(stat_row("Nobility", "#ce4646", list(STATS_ALIVE_NOBLES)))
	people += list(stat_row("Garrison", "#556B2F", list(STATS_ALIVE_GARRISON)))
	people += list(stat_row("Clergy", "#DAA520", list(STATS_ALIVE_CLERGY)))
	people += list(stat_row("Inquisition", "#cbe1ec", list(STATS_ALIVE_INQUIS)))
	people += list(stat_row("Tradesmen", "#D2691E", list(STATS_ALIVE_TRADESMEN)))
	people += list(stat_row("Males", "#6b89e0", list(STATS_MALE_POPULATION)))
	people += list(stat_row("Females", "#d67daa", list(STATS_FEMALE_POPULATION)))
	people += list(stat_row("Non-binary", "#77d0cd", list(STATS_OTHER_GENDER)))
	people += list(stat_row("Adults", "#d0d67c", list(STATS_ADULT_POPULATION)))
	people += list(stat_row("Middle-Aged", "#FFD700", list(STATS_MIDDLEAGED_POPULATION)))
	people += list(stat_row("Elderly", "#C0C0C0", list(STATS_ELDERLY_POPULATION)))

	var/list/races = list()
	races += list(stat_row("Humens", "#8B4513", list(STATS_ALIVE_NORTHERN_HUMANS)))
	races += list(stat_row("Dwarves", "#808080", list(STATS_ALIVE_DWARVES)))
	races += list(stat_row("Pure & Half-Elves", "#87CEEB", list(STATS_ALIVE_WOOD_ELVES, STATS_ALIVE_SUN_ELVES, STATS_ALIVE_HALF_ELVES)))
	races += list(stat_row("Dark Elves", "#7729af", list(STATS_ALIVE_DARK_ELVES)))
	races += list(stat_row("Tieflings & Aasimars", "#e7e3d9", list(STATS_ALIVE_AASIMAR, STATS_ALIVE_TIEFLINGS)))
	races += list(stat_row("Half-Orcs & Goblins", "#228B22", list(STATS_ALIVE_HALF_ORCS, STATS_ALIVE_GOBLINS)))
	races += list(stat_row("Kobolds & Verminvolk", "#CD853F", list(STATS_ALIVE_KOBOLDS, STATS_ALIVE_VERMINFOLK)))
	races += list(stat_row("Zardmen & Dracon", "#FFD700", list(STATS_ALIVE_LIZARDS, STATS_ALIVE_DRACON)))
	races += list(stat_row("Half & Wildkins", "#d49d7c", list(STATS_ALIVE_HALFKIN, STATS_ALIVE_WILDKIN)))
	races += list(stat_row("Lupians/Venardines & Tabaxi", "#99dfd5", list(STATS_ALIVE_LUPIANS, STATS_ALIVE_VULPS, STATS_ALIVE_TABAXI)))
	races += list(stat_row("Constructs", "#c0c6c7", list(STATS_ALIVE_CONSTRUCTS)))
	races += list(stat_row("Fluvian & Axians", "#9ACD32", list(STATS_ALIVE_MOTHS, STATS_ALIVE_AXIAN)))

	var/ruler_patron = GLOB.azure_round_stats[STATS_MONARCH_PATRON]
	return list(
		"ruler_patron" = ruler_patron ? "[ruler_patron]" : "None",
		"people" = people,
		"races" = races,
	)

/datum/chronicle/proc/build_featured_snapshot()
	var/list/categories = list()
	for(var/category_key in GLOB.featured_stats)
		var/list/stat_data = GLOB.featured_stats[category_key]
		var/list/entries = list()
		for(var/entry_name in stat_data["entries"])
			entries += list(list(
				"name" = STRIP_HTML_SIMPLE(html_decode("[entry_name]"), MAX_MESSAGE_LEN),
				"count" = round(stat_data["entries"][entry_name]),
			))
		sortTim(entries, GLOBAL_PROC_REF(cmp_stat_count_desc))
		if(length(entries) > 14)
			entries.Cut(15)
		categories += list(list(
			"key" = category_key,
			"name" = stat_data["name"],
			"color" = stat_data["color"],
			"is_object" = !!stat_data["object_stat"],
			"admin_only" = !!stat_data["admin_only"],
			"entries" = entries,
		))
	return categories
