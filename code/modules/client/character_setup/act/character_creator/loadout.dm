/datum/preferences/proc/ui_act_character_creator_loadout(action, list/params, datum/tgui/ui, datum/ui_state/state)
	if(findtext(action, "loadout_") != 1)
		return FALSE
	var/datum/loadout_menu/menu = get_loadout_menu()
	menu.handle_act(action, params, ui.user)
	return CHARACTER_ACT_DATA_UPDATE
