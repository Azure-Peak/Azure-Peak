/datum/preferences
	var/datum/loadout_menu/loadout_menu

/datum/preferences/proc/get_loadout_menu()
	if(!loadout_menu)
		loadout_menu = new(src)
	return loadout_menu

/datum/preferences/proc/ui_data_character_creator_loadout(mob/user)
	var/datum/loadout_menu/menu = get_loadout_menu()
	return list("loadout" = menu.build_ui_data())
