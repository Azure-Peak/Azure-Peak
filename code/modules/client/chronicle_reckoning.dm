/datum/chronicle/proc/objective_rows(list/objectives)
	var/list/rows = list()
	var/number = 0
	for(var/datum/objective/objective in objectives)
		number++
		rows += list(list(
			"number" = number,
			"text" = plain_text(objective.explanation_text),
			"completed" = !!objective.check_completion(),
		))
	return rows

/datum/chronicle/proc/person_entry(datum/mind/person, list/objectives)
	var/mob/living/body = person.current
	if(!body)
		return list("known" = FALSE, "objectives" = objectives)
	var/role = person.special_role
	if(!role)
		var/datum/job/job = person.assigned_role
		role = istype(job) ? job.get_informed_title(body) : job
	return list(
		"known" = TRUE,
		"player" = get_display_ckey(person.key),
		"name" = plain_text(person.name),
		"role" = role ? plain_text(role) : null,
		"dead" = body.stat == DEAD,
		"objectives" = objectives,
	)

/datum/chronicle/proc/build_heroes_snapshot()
	var/list/heroes = list()
	for(var/datum/mind/hero in GLOB.personal_objective_minds)
		if(!length(hero.personal_objectives))
			continue
		heroes += list(person_entry(hero, objective_rows(hero.personal_objectives)))
	return heroes

/datum/chronicle/proc/build_villains_snapshot()
	var/list/confessors = list()
	for(var/confessor in GLOB.confessors)
		var/confessor_name = plain_text(confessor)
		if(copytext(confessor_name, 1, 3) == ", ")
			confessor_name = copytext(confessor_name, 3)
		confessors += confessor_name

	var/list/groups = list()
	var/list/team_minds = list()
	for(var/datum/team/team in GLOB.antagonist_teams)
		if(team.type == /datum/team || !length(team.members))
			continue
		var/list/members = list()
		for(var/datum/mind/member in team.members)
			team_minds |= member
			var/list/objectives = list()
			for(var/datum/antagonist/role in member.antag_datums)
				objectives += objective_rows(role.objectives)
			members += list(person_entry(member, objectives))
		groups += list(list("name" = capitalize(plain_text(team.name)), "members" = members))

	var/list/loners = list()
	for(var/datum/antagonist/villain in GLOB.antagonists)
		if(!villain.owner || villain.type == /datum/antagonist)
			continue
		if(!(villain.storyteller_antag_flags & STORYTELLER_ANTAG_VILLAIN))
			continue
		if(length(villain.owner.antag_datums) == 1 && (villain.owner in team_minds))
			continue
		loners |= villain
	sortTim(loners, GLOBAL_PROC_REF(cmp_antag_category))

	var/current_category
	var/list/category_members
	for(var/datum/antagonist/villain as anything in loners)
		if(!category_members || villain.roundend_category != current_category)
			current_category = villain.roundend_category
			category_members = list()
			groups += list(list("name" = capitalize(plain_text(current_category)), "members" = category_members))
		category_members += list(person_entry(villain.owner, objective_rows(villain.objectives)))

	return list(
		"confessors" = confessors,
		"groups" = groups,
		"false_rumours" = plain_text_list(SSgamemode.false_rumours),
	)
