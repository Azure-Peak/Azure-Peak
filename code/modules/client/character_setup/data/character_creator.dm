// In this folder, all of our different pages are split up into separate sub-procs

/datum/preferences/proc/ui_data_character_creator(mob/user)
	var/list/data = list()

	data += ui_data_character_creator_all_pages(user)
	data += ui_data_character_creator_appearance(user)
	if(LAZYACCESS(tgui_shared_states, "charactercreatorsubtab") == PREFERENCE_SUBTAB_CLASS)
		data += ui_data_character_creator_classes(user)
	data += ui_data_character_creator_descriptors(user)
	if(LAZYACCESS(tgui_shared_states, "charactercreatorsubtab") == PREFERENCE_SUBTAB_FAMILIAR)
		data += ui_data_character_creator_familiar(user)
	data += ui_data_character_creator_identity(user)
	if(LAZYACCESS(tgui_shared_states, "charactercreatorsubtab") == PREFERENCE_SUBTAB_LOADOUT)
		data += ui_data_character_creator_loadout(user)
	data += ui_data_character_creator_politics(user)
	data += ui_data_character_creator_villain(user)

	return data

/* INSTRUCTIONS FOR DOWNSTREAM:
Add a new override in your modular folder that looks like this:
/datum/preferences/ui_data_character_creator(mob/user)
	var/list/data = ..()
	data += ui_data_downstream(user)
	return data
*/

/datum/preferences/proc/ui_data_character_creator_all_pages(mob/user)
	return list(
		"character_preview_view" = character_preview_view?.assigned_map,
		"preview_background" = character_preview_view?.preview_background.icon_state,
		"preview_four_facings" = character_preview_view?.four_facings,
		"preview_boner_state" = find_key_by_value(ERECT_STATES_BY_NAME, preview_boner_state),

		"loaded_slot" = loaded_slot,
		"real_name" = real_name,
		"headshot_link" = headshot_link,
		"headshot_artist_credit" = headshot_artist_credit,
		"headshot_artist_link" = headshot_artist_link,
	)

// INSTRUCTIONS FOR DOWNSTREAM: Override in your modular folder!
/datum/preferences/proc/should_hide_pq_for(mob/user)
	return FALSE
