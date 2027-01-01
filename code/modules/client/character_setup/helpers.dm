/// Get the currently used voicepack accounting for species and prefs
/datum/preferences/proc/get_effective_voicepack()
	if(voice_pack == VOICE_PACK_CUSTOM)
		return new /datum/voicepack/custom(custom_voice_lines, get_default_voicepack())
	if(voice_pack != "Default")
		var/datum/voicepack/VP = GLOB.voice_packs[GLOB.voice_packs_list[voice_pack]]
		return VP

	return get_default_voicepack()

/// Default voicepack for this species and voice type, used if the player didn't pick one
/datum/preferences/proc/get_default_voicepack()
	var/datum/voicepack/VP
	if(gender == FEMALE && pref_species.soundpack_f)
		VP = pref_species.soundpack_f
	else if(pref_species.soundpack_m)
		VP = pref_species.soundpack_m
	if(voice_type)
		switch(voice_type)
			if(VOICE_TYPE_MASC)
				VP = pref_species.soundpack_m
			else
				if(pref_species.soundpack_f)
					VP = pref_species.soundpack_f
				else
					VP = pref_species.soundpack_m

	if(!istype(VP))
		VP = GLOB.voice_packs[VP]
	if(!istype(VP))
		VP = GLOB.voice_packs[/datum/voicepack/male]

	return VP

/datum/preferences/proc/get_submitted_text(list/params, max_length, encode = FALSE)
	var/value = params["value"]
	if(!istext(value))
		return null
	if(encode)
		value = html_encode(value)
	return trim(value, PREVENT_CHARACTER_TRIM_LOSS(max_length))

/datum/preferences/proc/pick_character_color(mob/user, message, title, default, include_crunch = TRUE)
	var/slot_before = default_slot
	var/picked = tgui_color_picker(user, message, title, default, include_crunch = include_crunch)
	if(slot_before != default_slot)
		return null
	return picked

/// Lets the user hear a line, nobody else does. One channel for all previews so they don't overlap.
/datum/preferences/proc/preview_voice_line(mob/user, datum/voicepack/source, key)
	var/modifier
	if(age == AGE_OLD)
		modifier = "old"

	var/voiceline = source.get_sound(key, modifier)
	if(islist(voiceline))
		voiceline = pick(voiceline)
	if(!voiceline)
		return

	user.playsound_local(user, voiceline, 100, frequency = voice_pitch, channel = CHANNEL_VOICE_PREVIEW)

/// Pack names our current species is allowed to take lines from
/datum/preferences/proc/get_available_voice_line_sources()
	. = list()
	var/list/species_packs = list(initial(pref_species.soundpack_m), initial(pref_species.soundpack_f))
	for(var/source_name in GLOB.voice_line_sources)
		var/is_racial = (source_name in GLOB.racial_voice_line_sources)
		var/is_own_pack = (GLOB.voice_line_sources[source_name] in species_packs)
		if(is_racial && !is_own_pack && !(source_name in pref_species.extra_voice_line_sources))
			continue
		. += source_name

/datum/preferences/proc/can_use_voice_line(key, source_name)
	if(!(source_name in get_available_voice_line_sources()))
		return FALSE
	return is_valid_voice_line(key, source_name)

/// Throws out saved lines that don't exist anymore or that our current species can't use
/datum/preferences/proc/validate_custom_voice_lines()
	custom_voice_lines = SANITIZE_LIST(custom_voice_lines)
	for(var/key in custom_voice_lines.Copy())
		if(!istext(key) || !can_use_voice_line(key, custom_voice_lines[key]))
			custom_voice_lines -= key

/// This closes all of the possible subwindows we might have opened
/datum/preferences/proc/close_subwindows(mob/user)
	if(!user?.client)
		return

	user << browse(null, "window=triumph_leaderboard")
	user << browse(null, "window=classhelp")
	user << browse(null, "window=capturekeypress")

	user.close_reference_windows()

	migrant.hide_ui()
	SStriumphs.remove_triumph_buy_menu(user.client)


/// This proc is used in every single act() to notify the user what they have changed.
/// Keeps a history log for this session viewable in the menu.
/datum/preferences/proc/verbose_pref_log(user, log_entry, chat_log_entry)
	if(verbose_character_creator)
		to_chat(user, chat_log_entry)
	history_log += "[worldtime2text()]: [log_entry]"
	if(LAZYLEN(history_log) > MAX_HISTORY_ENTRIES)
		history_log.Cut(1,2)

/datum/preferences/proc/stylize_log_entry(log_entry, span)
	switch(span)
		if("notice")
			. = span_notice(log_entry)
		if("warning")
			. = span_warning(log_entry)
		if("danger")
			. = span_danger(log_entry)
		else
			// Notice is the default but log an error.
			stack_trace("Invalid span \"[span]\". Did you forget to pass one?")
			. = span_notice(log_entry)
	. = "[span_notice("Character Creator:")] [.]"

/datum/preferences/proc/verbose_pref_log_change(user, span, pref, before, after)
	var/log_entry = "\"[real_name]\" updated. \"[pref]\" switched from \"[before]\" to \"[after]\"."
	verbose_pref_log(user, log_entry, stylize_log_entry(log_entry, span))

/datum/preferences/proc/verbose_pref_log_notification(user, span, message)
	var/log_entry = "\"[real_name]\" updated. [message]."
	verbose_pref_log(user, log_entry, stylize_log_entry(log_entry, span))
