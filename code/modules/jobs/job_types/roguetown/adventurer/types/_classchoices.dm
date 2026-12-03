/datum/class_choice
	var/name
	var/desc
	/// An option maps to a row of outfit vars and "skills", "stats", "traits", "spells", "desc", or to a bare item path for `slot`.
	var/list/options
	var/slot
	var/list/requires

/datum/class_choice/proc/get_row(option)
	var/entry = options[option]
	if(islist(entry))
		return entry
	if(!ispath(entry))
		return null
	if(!slot)
		stack_trace("class choice [type] option [option] is an item path but the choice has no slot")
		return null
	var/list/row = list()
	row[slot] = entry
	return row

/datum/class_choice/proc/requires_met(list/answers)
	for(var/other in requires)
		if(answers[other] != requires[other])
			return FALSE
	return TRUE

/datum/class_choice/proc/given_met(list/given)
	for(var/other in requires)
		if((other in given) && given[other] != requires[other])
			return FALSE
	return TRUE

/datum/class_choice/proc/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	var/list/row = get_row(option)
	for(var/key in row)
		var/list/value = row[key]
		switch(key)
			if("desc")
				continue
			if("skills")
				for(var/skill in value)
					H.adjust_skillrank_up_to(skill, value[skill], TRUE)
			if("stats")
				for(var/stat in value)
					H.change_stat(stat, value[stat])
			if("traits")
				for(var/trait in value)
					ADD_TRAIT(H, trait, JOB_TRAIT)
			if("spells")
				if(H.mind)
					for(var/spell in value)
						H.mind.AddSpell(new spell)
			if("backpack_contents")
				LAZYINITLIST(outfit.backpack_contents)
				for(var/path in value)
					outfit.backpack_contents[path] += value[path] || 1
			else
				if(!(key in outfit.vars))
					stack_trace("class choice [type] option [option] sets unknown outfit var [key]")
					continue
				outfit.vars[key] = row[key]

/datum/class_choice/proc/get_option_summary(option)
	var/list/row = get_row(option)
	var/list/effects = list()
	var/list/skills = row?["skills"]
	for(var/datum/skill/skill as anything in skills)
		effects += "[initial(skill.name)] [SSskills.level_names_plain[skills[skill]]]"
	var/list/stats = row?["stats"]
	for(var/stat in stats)
		effects += "[capitalize(stat)] [stats[stat] > 0 ? "+" : ""][stats[stat]]"
	for(var/trait in row?["traits"])
		effects += trait
	for(var/datum/action/spell as anything in row?["spells"])
		effects += initial(spell.name)
	var/summary = effects.Join(", ")
	var/option_desc = row?["desc"]
	if(option_desc)
		summary = summary ? "[summary]. [option_desc]" : option_desc
	return summary

/datum/class_choice/proc/get_option_descriptions()
	. = list()
	for(var/option in options)
		var/summary = get_option_summary(option)
		if(summary)
			.[option] = summary

/datum/class_choice/proc/get_preview_data()
	var/list/option_data = list()
	for(var/option in options)
		option_data += list(list("name" = option, "summary" = get_option_summary(option)))
	return list(
		"name" = name,
		"desc" = desc,
		"options" = option_data,
	)

/datum/class_choice/proc/get_preview_string()
	var/list/parts = list()
	for(var/option in options)
		var/summary = get_option_summary(option)
		parts += summary ? "[option] ([summary])" : option
	return "<font color ='#7a4d0a'>[name]:</font> [desc ? "<i>[desc]</i> " : ""]<font color ='#d4b164'>[parts.Join(", ")]</font><br>"

/datum/class_choice/implement
	name = "Implement"
	slot = "backr"
	var/tier = "lesser"

/datum/class_choice/implement/New()
	options = GLOB.implement_choices[tier]
	return ..()

/datum/class_choice/implement/greater
	tier = "greater"

/datum/class_choice/implement/grand
	tier = "grand"
