// Copypasta of bordercontrol system

GLOBAL_LIST_EMPTY(donatorCkeys)
GLOBAL_LIST_EMPTY(donatorTier2Ckeys)
GLOBAL_VAR_INIT(donatorCkeysSaveFile, new /savefile("data/donators.db"))
GLOBAL_VAR_INIT(donatorLoaded, 0)

/proc/donator_tier_list(tier)
	if(!GLOB.donatorLoaded)
		load_donators()
	if(tier == DONATOR_TIER_TWO)
		return GLOB.donatorTier2Ckeys
	return GLOB.donatorCkeys

/proc/donator_tier_name(tier)
	if(tier == DONATOR_TIER_TWO)
		return "Tier 2 Donator"
	return "Donator"

/proc/get_donator_tier(key)
	key = ckey(key)
	if(!key)
		return DONATOR_TIER_NONE
	if(key in donator_tier_list(DONATOR_TIER_TWO))
		return DONATOR_TIER_TWO
	if(key in donator_tier_list(DONATOR_TIER_ONE))
		return DONATOR_TIER_ONE
	return DONATOR_TIER_NONE

/proc/is_donator(key)
	return get_donator_tier(key) > DONATOR_TIER_NONE

/proc/donator_loadout_bonus(tier)
	switch(tier)
		if(DONATOR_TIER_TWO)
			return DONATOR_LOADOUT_BONUS_T2
		if(DONATOR_TIER_ONE)
			return DONATOR_LOADOUT_BONUS_T1
	return 0

/proc/donator_triumph_discount(tier)
	switch(tier)
		if(DONATOR_TIER_TWO)
			return DONATOR_TRIUMPH_DISCOUNT_T2
		if(DONATOR_TIER_ONE)
			return DONATOR_TRIUMPH_DISCOUNT_T1
	return 0

/proc/donator_badge_hidden(key)
	var/datum/preferences/prefs = GLOB.preferences_datums[ckey(key)]
	return prefs && (prefs.toggles & DONATOR_BADGE_HIDDEN)

/proc/shows_donator_badge(key)
	return is_donator(key) && !donator_badge_hidden(key)

/proc/donator_chat_badge(key)
	if(get_donator_tier(key) < DONATOR_TIER_TWO || donator_badge_hidden(key))
		return ""
	return "<i class='fa-solid fa-crown' style='color:#DAA520' title='Donator'></i> "

/proc/donator_addkey(key, tier = DONATOR_TIER_ONE)
	key = ckey(key)
	if(!key)
		return FALSE
	var/list/tier_list = donator_tier_list(tier)
	if(key in tier_list)
		return FALSE
	ADD_SORTED(tier_list, key, /proc/cmp_text_asc)
	save_donators()
	return TRUE

/proc/donator_removekey(key, tier = DONATOR_TIER_ONE)
	key = ckey(key)
	var/list/tier_list = donator_tier_list(tier)
	if(key in tier_list)
		tier_list -= key
		save_donators()
	return TRUE

/proc/load_donators()
	var/list/tier_one
	var/list/tier_two
	if(GLOB.donatorCkeysSaveFile)
		GLOB.donatorCkeysSaveFile["donatorCkeys"] >> tier_one
		GLOB.donatorCkeysSaveFile["donatorTier2Ckeys"] >> tier_two
	GLOB.donatorCkeys = SANITIZE_LIST(tier_one)
	GLOB.donatorTier2Ckeys = SANITIZE_LIST(tier_two)
	GLOB.donatorLoaded = TRUE

/proc/save_donators()
	if(!GLOB.donatorCkeysSaveFile)
		return FALSE
	GLOB.donatorCkeysSaveFile["donatorCkeys"] << GLOB.donatorCkeys
	GLOB.donatorCkeysSaveFile["donatorTier2Ckeys"] << GLOB.donatorTier2Ckeys
	return TRUE

/client/proc/refresh_donator_status()
	is_donator = is_donator(ckey)
	var/has_toggle = (/client/proc/toggle_donator_badge in verbs)
	if(is_donator && !has_toggle)
		add_verb(src, /client/proc/toggle_donator_badge)
	else if(!is_donator && has_toggle)
		remove_verb(src, /client/proc/toggle_donator_badge)

/client/proc/toggle_donator_badge()
	set name = "Toggle Donator Badge"
	set category = "OOC"
	set desc = "Show or hide your donator badge in OOC, LOOC and on your examine panel."
	if(!prefs)
		return
	prefs.toggles ^= DONATOR_BADGE_HIDDEN
	prefs.save_preferences()
	to_chat(src, span_notice("Your donator badge is now [(prefs.toggles & DONATOR_BADGE_HIDDEN) ? "hidden" : "shown"]."))

// Procs goes here
/datum/admins/proc/admin_add_donator_verb()
	set name = "BC - Add Donator Ckey"
	set category = "Server"
	prompt_add_donator(usr, DONATOR_TIER_ONE)

/datum/admins/proc/admin_remove_donator_verb()
	set name = "BC - Remove Donator Ckey"
	set category = "Server"
	prompt_remove_donator(usr, DONATOR_TIER_ONE)

/datum/admins/proc/admin_add_donator_tier2_verb()
	set name = "BC - Add Tier 2 Donator Ckey"
	set category = "Server"
	prompt_add_donator(usr, DONATOR_TIER_TWO)

/datum/admins/proc/admin_remove_donator_tier2_verb()
	set name = "BC - Remove Tier 2 Donator Ckey"
	set category = "Server"
	prompt_remove_donator(usr, DONATOR_TIER_TWO)

/proc/prompt_add_donator(mob/user, tier)
	var/list_name = donator_tier_name(tier)
	var/key = input(user, "CKey to Add", "Add [list_name] CKey") as null|text
	if(!key)
		return
	if(alert(user, "Add [key] to the [lowertext(list_name)] list?", , "Yes", "No") != "Yes")
		return
	donator_addkey(key, tier)
	announce_donator_change(user, key, "added [key] to the [lowertext(list_name)] list.")

/proc/prompt_remove_donator(mob/user, tier)
	var/list_name = donator_tier_name(tier)
	var/key = input(user, "CKey to Remove", "Remove [list_name] CKey") as null|anything in donator_tier_list(tier)
	if(!key)
		return
	if(alert(user, "Remove [key] from the [lowertext(list_name)] list?", , "Yes", "No") != "Yes")
		return
	donator_removekey(key, tier)
	announce_donator_change(user, key, "removed [key] from the [lowertext(list_name)] list.")

/proc/announce_donator_change(mob/user, key, action_text)
	message_admins("[key_name(user)] [action_text]")
	log_admin("[key_name(user)] [action_text]")
	if(CONFIG_GET(string/chat_announce_donator))
		send2chat(new /datum/tgs_message_content("[key_name(user)] [action_text]"), CONFIG_GET(string/chat_announce_donator))
	var/client/C = GLOB.directory[ckey(key)]
	C?.refresh_donator_status()
