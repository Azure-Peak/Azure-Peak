/datum/class_choice
	var/name
	var/desc
	/// An option maps to a row of outfit vars and "skills", "stats", "traits", "spells", "languages", "cmode_music", "backpack_contents", "masc"/"femme" (sub-rows by clothing preference), "desc", "patron" (offered only to these patrons), or to a bare item path for `slot`.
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
		if(!choice_requirement_met(answers[other], requires[other]))
			return FALSE
	return TRUE

/datum/class_choice/proc/option_allowed(mob/living/carbon/human/H, option)
	var/patrons = get_row(option)?["patron"]
	if(!patrons)
		return TRUE
	for(var/patron_type in (islist(patrons) ? patrons : list(patrons)))
		if(istype(H.patron, patron_type))
			return TRUE
	return FALSE

/datum/class_choice/proc/get_options(mob/living/carbon/human/H)
	. = list()
	for(var/option in options)
		if(option_allowed(H, option))
			. += option

/datum/class_choice/proc/given_met(list/given)
	for(var/other in requires)
		if((other in given) && !choice_requirement_met(given[other], requires[other]))
			return FALSE
	return TRUE

/datum/class_choice/proc/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	apply_row(H, outfit, option, get_row(option))

/datum/class_choice/proc/apply_row(mob/living/carbon/human/H, datum/outfit/outfit, option, list/row)
	for(var/key in row)
		var/list/value = row[key]
		switch(key)
			if("desc", "patron")
				continue
			if("masc")
				if(should_wear_masc_clothes(H))
					apply_row(H, outfit, option, value)
			if("femme")
				if(should_wear_femme_clothes(H))
					apply_row(H, outfit, option, value)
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
			if("languages")
				for(var/language in value)
					H.grant_language(language)
			if("cmode_music")
				H.cmode_music = row[key]
			if("backpack_contents")
				LAZYINITLIST(outfit.backpack_contents)
				for(var/path in value)
					outfit.backpack_contents[path] += value[path] || 1
			else
				if(!(key in outfit.vars))
					stack_trace("class choice [type] option [option] sets unknown outfit var [key]")
					continue
				outfit.vars[key] = row[key]

/datum/class_choice/proc/post_equip(mob/living/carbon/human/H, option)
	return

/datum/class_choice/proc/get_option_summary(option)
	var/list/row = get_row(option)
	var/list/effects = list()
	var/patrons = row?["patron"]
	if(patrons)
		var/list/patron_names = list()
		for(var/datum/patron/patron_type as anything in (islist(patrons) ? patrons : list(patrons)))
			patron_names += initial(patron_type.name)
		effects += "[patron_names.Join("/")] only"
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
	for(var/datum/language/language as anything in row?["languages"])
		effects += initial(language.name)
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

/datum/class_choice/garrison_cloak
	name = "Cloak"
	slot = "cloak"
	var/owner_label
	var/name_word = 1

/datum/class_choice/garrison_cloak/post_equip(mob/living/carbon/human/H, option)
	var/obj/item/clothing/cloak/cloak = H.cloak
	if(!istype(cloak, options[option]))
		return
	var/list/name_words = splittext(H.real_name, " ")
	cloak.name = "[owner_label] [cloak.name] ([name_words[min(name_word, length(name_words))]])"
