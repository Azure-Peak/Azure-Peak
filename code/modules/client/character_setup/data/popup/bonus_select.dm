/datum/preferences/proc/ui_data_popup_bonus_select(mob/user)
	var/list/virtues_data = list()
	for(var/datum/virtue/V as anything in get_all_virtues())
		UNTYPED_LIST_ADD(virtues_data, bonus_select_data(V.name, V.extra_choices, V.picked_choices, V.max_choices, V.choice_costs, V.choice_tooltips))

	var/list/vices_data = list()
	for(var/cf_type in charflaws)
		var/datum/charflaw/cf = GLOB.character_flaws_singletons[cf_type]
		if(!cf?.max_choices)
			continue
		vices_data["[cf_type]"] = bonus_select_data(cf.name, cf.extra_choices, LAZYACCESS(charflaw_choices, cf_type), cf.max_choices)

	return list(
		"bonus_virtues" = virtues_data,
		"bonus_vices" = vices_data,
	)

/datum/preferences/proc/bonus_select_data(name, list/choices, list/picked, max_choices, list/costs, list/tooltips)
	var/list/options = list()
	for(var/choice in choices)
		UNTYPED_LIST_ADD(options, list(
			"name" = "[choice]",
			"tooltip" = LAZYACCESS(tooltips, choice),
			"picked" = (choice in picked) ? TRUE : FALSE,
		))
	return list(
		"name" = name,
		"max_choices" = max_choices,
		"costs" = costs || list(),
		"options" = options,
	)
