GLOBAL_LIST_INIT(forced_mob_descriptors, list(
	"ryan180602" = list(/datum/mob_descriptor/trait/fecund, /datum/mob_descriptor/stature/axian),
	"ansari" = list(/datum/mob_descriptor/trait/gravid, /datum/mob_descriptor/stature/foxkin),
	"freestylalt" = list(/datum/mob_descriptor/trait/unique, /datum/mob_descriptor/stature/korean),
))

/datum/preferences/proc/validate_descriptors()
	var/list/valid_entries = list()
	var/list/seen_choice_types = list()
	for(var/datum/descriptor_entry/entry in descriptor_entries)
		if(!entry.descriptor_choice_type || seen_choice_types[entry.descriptor_choice_type])
			continue
		seen_choice_types[entry.descriptor_choice_type] = TRUE
		valid_entries += entry
	descriptor_entries = valid_entries

	for(var/choice_type in pref_species.descriptor_choices)
		var/datum/descriptor_choice/choice = DESCRIPTOR_CHOICE(choice_type)
		var/datum/descriptor_entry/entry = get_descriptor_entry_for_choice(choice_type)
		if(entry)
			continue
		entry = new /datum/descriptor_entry()
		if(choice.default_descriptor)
			entry.set_values(choice_type, choice.default_descriptor)
		else
			entry.set_values(choice_type, pick(choice.descriptors))
		descriptor_entries += entry

	for(var/datum/descriptor_entry/entry as anything in descriptor_entries)
		var/datum/descriptor_choice/choice = DESCRIPTOR_CHOICE(entry.descriptor_choice_type)
		if(!choice)
			continue
		if(entry.descriptor_type == null || !(entry.descriptor_type in choice.descriptors))
			if(choice.default_descriptor)
				entry.descriptor_type = choice.default_descriptor
			else
				entry.descriptor_type = pick(choice.descriptors)
	for(var/i in 1 to CUSTOM_DESCRIPTOR_AMOUNT)
		if(length(custom_descriptors) < i)
			custom_descriptors += new /datum/custom_descriptor_entry()
		else if(!istype(custom_descriptors[i], /datum/custom_descriptor_entry))
			custom_descriptors[i] = new /datum/custom_descriptor_entry()
	for(var/i in 1 to CUSTOM_DESCRIPTOR_AMOUNT)
		var/datum/custom_descriptor_entry/custom_entry = custom_descriptors[i]
		custom_entry.prefix_type = sanitize_integer(custom_entry.prefix_type, 1, CUSTOM_PREFIX_AMOUNT, CUSTOM_PREFIX_HAS_A)
		custom_entry.content_text = sanitize_custom_descriptor_text(UNLINT(html_decode(custom_entry.content_text)))

/datum/preferences/proc/reset_descriptors()
	descriptor_entries = list()
	custom_descriptors = list()
	for(var/choice_type in pref_species.descriptor_choices)
		var/datum/descriptor_choice/choice = DESCRIPTOR_CHOICE(choice_type)
		var/datum/descriptor_entry/entry = new /datum/descriptor_entry()
		if(choice.default_descriptor)
			entry.set_values(choice_type, choice.default_descriptor)
		else
			entry.set_values(choice_type, pick(choice.descriptors))
		descriptor_entries += entry
	for(var/i in 1 to CUSTOM_DESCRIPTOR_AMOUNT)
		var/datum/custom_descriptor_entry/custom_entry = new /datum/custom_descriptor_entry()
		custom_descriptors += custom_entry

/datum/preferences/proc/has_descriptor_type_in_entries(descriptor_type)
	if(length(descriptor_entries))
		for(var/datum/descriptor_entry/entry as anything in descriptor_entries)
			if(entry.descriptor_type != descriptor_type)
				continue
			return TRUE
	return FALSE

/datum/preferences/proc/get_descriptor_entry_for_choice(choice_type)
	if(length(descriptor_entries))
		for(var/datum/descriptor_entry/entry as anything in descriptor_entries)
			if(entry.descriptor_choice_type != choice_type)
				continue
			return entry
	return null

/datum/preferences/proc/apply_descriptors(mob/living/character)
	character.clear_mob_descriptors()
	for(var/choice_type in pref_species.descriptor_choices)
		var/datum/descriptor_entry/entry = get_descriptor_entry_for_choice(choice_type)
		character.add_mob_descriptor(entry.descriptor_type)
	var/list/forced_descriptors = parent ? GLOB.forced_mob_descriptors[parent.ckey] : null
	for(var/forced_type in forced_descriptors)
		var/datum/mob_descriptor/forced_descriptor = MOB_DESCRIPTOR(forced_type)
		character.remove_mob_descriptor(character.get_descriptor_of_slot(forced_descriptor.slot, character.mob_descriptors))
		character.add_mob_descriptor(forced_type)
	character.custom_descriptors = list()
	for(var/datum/custom_descriptor_entry/entry as anything in custom_descriptors)
		var/datum/custom_descriptor_entry/new_entry = new /datum/custom_descriptor_entry()
		new_entry.prefix_type = entry.prefix_type
		new_entry.content_text = entry.content_text
		character.custom_descriptors += new_entry
