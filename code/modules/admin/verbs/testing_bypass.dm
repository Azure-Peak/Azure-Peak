GLOBAL_VAR(testing_bypass)

/proc/testing_bypass_enabled()
	if(isnull(GLOB.testing_bypass))
		GLOB.testing_bypass = fexists(TESTING_BYPASS_FILE)
	return GLOB.testing_bypass

/client/proc/toggle_testing_bypass()
	set category = "Server"
	set name = TESTING_BYPASS_VERB
	if(!check_rights(R_SERVER))
		return

	var/enabled = !testing_bypass_enabled()
	GLOB.testing_bypass = enabled
	fdel(TESTING_BYPASS_FILE)
	if(enabled)
		text2file("1", TESTING_BYPASS_FILE)

	log_admin("[key_name(usr)] has toggled testing bypass, it is now [enabled ? "on" : "off"]")
	message_admins("[key_name_admin(usr)] has toggled testing bypass, it is now [enabled ? "enabled" : "disabled"].")
	for(var/client/local_client as anything in GLOB.clients)
		local_client.testing_bypass_notified = null
		local_client.announce_testing_bypass()
