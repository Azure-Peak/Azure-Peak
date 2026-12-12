/client/proc/cmd_admin_add_divine_favor()
	set category = "Admin.Special"
	set name = "Add Divine Favor"
	set desc = "Add divine favor to the church's shared pool."

	if(!check_rights(R_ADMIN))
		return

	var/amount = input(usr, "How much divine favor should be added?", "Add Divine Favor") as num|null
	if(isnull(amount) || !check_rights(R_ADMIN))
		return
	if(!GLOB.church_favor.add(amount, "DIVINE BLESSING"))
		to_chat(src, span_warning("Enter an amount greater than zero."))
		return

	log_admin("[key_name(src)] added [amount] divine favor to the church.")
	message_admins(span_adminnotice("[key_name_admin(src)] added [amount] divine favor to the church."))
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Add Divine Favor")

/client/proc/cmd_admin_drop_everything(mob/M in GLOB.mob_list)
	set category = null
	set name = "Drop Everything"
	if(!check_rights(R_ADMIN))
		return

	var/confirm = alert(src, "Make [M] drop everything?", "Message", "Yes", "No")
	if(confirm != "Yes")
		return

	for(var/obj/item/W in M)
		if(!M.dropItemToGround(W))
			qdel(W)
			M.regenerate_icons()

	log_admin("[key_name(usr)] made [key_name(M)] drop everything!")
	var/msg = "[key_name_admin(usr)] made [ADMIN_LOOKUPFLW(M)] drop everything!"
	message_admins(msg)
	admin_ticket_log(M, msg)
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Drop Everything") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/cmd_admin_subtle_message(mob/M in GLOB.mob_list)
	set category = "Admin.Special"
	set name = "Subtle Message"

	if(!ismob(M))
		return
	if(!check_rights(R_ADMIN))
		return

	message_admins("[key_name_admin(src)] has started answering [ADMIN_LOOKUPFLW(M)]'s prayer.")
	var/msg = input(usr, "Message:", text("Subtle PM to [M.key]")) as text|null

	if(!msg)
		message_admins("[key_name_admin(src)] decided not to answer [ADMIN_LOOKUPFLW(M)]'s prayer")
		return
	if(usr)
		if (usr.client)
			if(usr.client.holder)
				to_chat(M, "<i>I hear a voice in my head...\n<b>[msg]</i></b>")

	log_admin("SubtlePM: [key_name(usr)] -> [key_name(M)] : [msg]")
	msg = span_adminnotice("<b> SubtleMessage: [key_name_admin(usr)] -> [key_name_admin(M)] :</b> [msg]")
	message_admins(msg)
	admin_ticket_log(M, msg)
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Subtle Message") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/cmd_admin_mod_antag_rep(client/C in GLOB.clients, operation)
	set category = "Admin.Special"
	set name = "Modify Antagonist Reputation"

	if(!check_rights(R_ADMIN))
		return

	var/msg = ""
	var/log_text = ""

	if(operation == "zero")
		log_text = "Set to 0"
		SSpersistence.antag_rep -= C.ckey
	else
		var/prompt = "Please enter the amount of reputation to [operation]:"

		if(operation == "set")
			prompt = "Please enter the new reputation value:"

		msg = input(usr, "Message:", prompt) as num|null

		if (!msg)
			return

		var/ANTAG_REP_MAXIMUM = CONFIG_GET(number/antag_rep_maximum)

		if(operation == "set")
			log_text = "Set to [num2text(msg)]"
			SSpersistence.antag_rep[C.ckey] = max(0, min(msg, ANTAG_REP_MAXIMUM))
		else if(operation == "add")
			log_text = "Added [num2text(msg)]"
			SSpersistence.antag_rep[C.ckey] = min(SSpersistence.antag_rep[C.ckey]+msg, ANTAG_REP_MAXIMUM)
		else if(operation == "subtract")
			log_text = "Subtracted [num2text(msg)]"
			SSpersistence.antag_rep[C.ckey] = max(SSpersistence.antag_rep[C.ckey]-msg, 0)
		else
			to_chat(src, "Invalid operation for antag rep modification: [operation] by user [key_name(usr)]")
			return

		if(SSpersistence.antag_rep[C.ckey] <= 0)
			SSpersistence.antag_rep -= C.ckey

	log_admin("[key_name(usr)]: Modified [key_name(C)]'s antagonist reputation [log_text]")
	message_admins(span_adminnotice("[key_name_admin(usr)]: Modified [key_name(C)]'s antagonist reputation ([log_text])"))
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Modify Antagonist Reputation") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/cmd_admin_mod_triumphs(mob/M in GLOB.mob_list, operation)
	set category = "Admin.Special"
	set name = "Adjust Triumphs..."

	if(!check_rights(R_ADMIN))
		return

	var/msg = ""
	var/log_text = ""
	var/old_triumphs = M.get_triumphs()

	var/prompt = "Please enter the amount of triumphs to add/remove:"

	msg = input(usr, "Message:", prompt) as num|null

	if (!msg)
		return

	M.adjust_triumphs(msg, TRUE, "Adjust Triumphs (admin verb) by [usr.ckey]")
	log_text = "by [msg], from [old_triumphs] to [old_triumphs + msg]"

	log_admin("[key_name(usr)]: Modified [M.ckey]'s Triumphs [log_text]")
	message_admins(span_adminnotice("[key_name_admin(usr)]: Modified [M.ckey]'s Triumphs ([log_text])"))
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Modify Triumphs") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/cmd_admin_mod_pq(mob/M in GLOB.mob_list, operation)
	set name = "Adjust PQ"
	set hidden = 1

	if(!check_rights(R_ADMIN))
		return

	var/amt = ""
	var/reason = ""
	var/prompt = "Please enter the amount of PQ to add/remove:"

	amt = input(usr, "Message:", prompt) as num|null

	if(!amt)
		return

	prompt = "Please specify a reason for the adjustment:"
	reason = input(usr, "Message:", prompt) as text|null
	if(!reason)
		reason = "Player Panel Adjustment"

	adjust_playerquality(amt, M.ckey, usr, reason)

	//Admin log happens in child proc
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Modify Player Quality") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/cmd_admin_world_narrate()
	set category = "Game Master.Narration"
	set name = "Narrate - Global"

	if(!check_rights(R_ADMIN))
		return

	var/msg = input(usr, "Message:", text("Enter the text you wish to appear to everyone:")) as message|null

	if (!msg)
		return
	msg = parse_admin_spans(msg)
	to_world(msg)
	log_admin("GlobalNarrate: [key_name(usr)] : [msg]")
	message_admins(span_adminnotice("[key_name_admin(usr)] Sent a global narrate"))
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Global Narrate") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/cmd_admin_direct_narrate(mob/M)
	set category = "Game Master.Narration"
	set name = "Narrate - Direct"

	if(!check_rights(R_ADMIN))
		return

	if(!M)
		M = input(usr, "Direct narrate to whom?", "Active Players") as null|anything in GLOB.player_list

	if(!M)
		return

	var/msg = input(usr, "Message:", text("Enter the text you wish to appear to your target:")) as message|null

	if( !msg )
		return

	msg = parse_admin_spans(msg)
	to_chat(M, msg)
	log_admin("DirectNarrate: [key_name(usr)] to ([M.name]/[M.key]) at [AREACOORD(M)]: [msg]")
	msg = span_adminnotice("<b> DirectNarrate: [key_name(usr)] to ([M.name]/[M.key]) at [ADMIN_VERBOSEJMP(M)]:</b> [msg]<BR>")
	message_admins(msg)
	admin_ticket_log(M, msg)
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Direct Narrate") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/cmd_admin_local_narrate(atom/A)
	set category = "Game Master.Narration"
	set name = "Narrate - Local"

	if(!check_rights(R_ADMIN))
		return
	if(!A)
		return
	var/range = input(usr, "Range:", "Narrate to mobs within how many tiles:", 7) as num|null
	if(!range)
		return
	var/msg = input(usr, "Message:", text("Enter the text you wish to appear to everyone within view:")) as message|null
	if (!msg)
		return
	msg = parse_admin_spans(msg)
	for(var/mob/M in view(range,A))
		to_chat(M, msg)

	log_admin("LocalNarrate: [key_name(usr)] at [AREACOORD(A)]: [msg]")
	message_admins(span_adminnotice("<b> LocalNarrate: [key_name_admin(usr)] at [ADMIN_VERBOSEJMP(A)]:</b> [msg]<BR>"))
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Local Narrate") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/cmd_admin_narrate_inview()
	set category = "Game Master.Narration"
	set name = "Narrate - In View"

	if(!check_rights(R_ADMIN))
		return

	var/msg = input(usr, "Message:", text("Enter the text you wish to appear to everyone in your view:")) as message|null
	if(!msg)
		return
	msg = parse_admin_spans(msg)

	for(var/mob/M in view(usr.client))
		to_chat(M, msg)

	log_admin("NarrateInView: [key_name(usr)] at [AREACOORD(usr)]: [msg]")
	message_admins(span_adminnotice("<b> NarrateInView: [key_name_admin(usr)] at [ADMIN_VERBOSEJMP(usr)]:</b> [msg]<BR>"))
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Narrate In View") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/cmd_admin_narrate_object(obj/selected in world)
	set category = "Game Master.Narration"
	set name = "Narrate - Object"

	if(!check_rights(R_ADMIN))
		return
	if(!selected)
		return

	var/type = tgui_input_list(usr, "What type of narration?", "Narration", list("Say", "Me", "Direct"))
	if(!type)
		return

	var/msg = input(usr, "What should it say?", "Narrating as [selected.name]") as message|null
	if(!msg)
		return
	msg = parse_admin_spans(msg)

	switch(type)
		if("Say")
			selected.say(msg)
		if("Me")
			selected.visible_message("<b>[selected]</b> [msg]")
		if("Direct")
			selected.visible_message(msg)

	log_admin("ObjectNarrate: [key_name(usr)] as [selected] at [AREACOORD(selected)] ([type]): [msg]")
	message_admins(span_adminnotice("<b> ObjectNarrate: [key_name_admin(usr)] as [selected] at [ADMIN_VERBOSEJMP(selected)] ([type]):</b> [msg]<BR>"))
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Object Narrate") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/cmd_admin_godmode(mob/M in GLOB.mob_list)
	set category = "Admin.Special"
	set name = "Godmode"
	if(!check_rights(R_ADMIN))
		return

	M.status_flags ^= GODMODE
	to_chat(usr, span_adminnotice("Toggled [(M.status_flags & GODMODE) ? "ON" : "OFF"]"))

	log_admin("[key_name(usr)] has toggled [key_name(M)]'s nodamage to [(M.status_flags & GODMODE) ? "On" : "Off"]")
	var/msg = "[key_name_admin(usr)] has toggled [ADMIN_LOOKUPFLW(M)]'s nodamage to [(M.status_flags & GODMODE) ? "On" : "Off"]"
	message_admins(msg)
	admin_ticket_log(M, msg)
	SSblackbox.record_feedback("nested tally", "admin_toggle", 1, list("Godmode", "[M.status_flags & GODMODE ? "Enabled" : "Disabled"]")) //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/cmd_admin_godmode_targetable(mob/M in GLOB.mob_list)
	set category = null
	set name = "Toggle Godmode"
	if(!check_rights(R_ADMIN))
		return

	if(M.status_flags & GODMODE_TARGETABLE)
		M.status_flags &= ~(GODMODE|GODMODE_TARGETABLE)
	else
		M.status_flags |= (GODMODE|GODMODE_TARGETABLE)
	var/enabled = (M.status_flags & GODMODE_TARGETABLE)
	to_chat(usr, span_adminnotice("Toggled GODMODE [enabled ? "ON" : "OFF"]"))

	log_admin("[key_name(usr)] has toggled [key_name(M)]'s targetable nodamage to [enabled ? "On" : "Off"]")
	var/msg = "[key_name_admin(usr)] has toggled [ADMIN_LOOKUPFLW(M)]'s targetable nodamage to [enabled ? "On" : "Off"]"
	message_admins(msg)
	admin_ticket_log(M, msg)
	SSblackbox.record_feedback("nested tally", "admin_toggle", 1, list("Godmode Targetable", "[enabled ? "Enabled" : "Disabled"]"))


/proc/cmd_admin_mute(whom, mute_type, automute = 0)
	if(!whom)
		return

	var/muteunmute
	var/mute_string
	var/feedback_string
	switch(mute_type)
		if(MUTE_IC)
			mute_string = "IC (say and emote)"
			feedback_string = "IC"
		if(MUTE_OOC)
			mute_string = "OOC"
			feedback_string = "OOC"
		if(MUTE_LOOC)
			mute_string = "LOOC"
			feedback_string = "LOOC"
		if(MUTE_PRAY)
			mute_string = "pray"
			feedback_string = "Pray"
		if(MUTE_ADMINHELP)
			mute_string = "adminhelp, admin PM and ASAY"
			feedback_string = "Adminhelp"
		if(MUTE_DEADCHAT)
			mute_string = "deadchat and DSAY"
			feedback_string = "Deadchat"
		if(MUTE_ALL)
			mute_string = "everything"
			feedback_string = "Everything"
		else
			return

	var/client/C
	if(istype(whom, /client))
		C = whom
	else if(istext(whom))
		C = GLOB.directory[whom]
	else
		return

	var/datum/preferences/P
	if(C)
		P = C.prefs
	else
		P = GLOB.preferences_datums[whom]
	if(!P)
		return

	if(automute)
		if(!CONFIG_GET(flag/automute_on))
			return
	else
		if(!check_rights())
			return

	if(automute)
		muteunmute = "auto-muted"
		P.muted |= mute_type
		log_admin("SPAM AUTOMUTE: [muteunmute] [key_name(whom)] from [mute_string]")
		message_admins("SPAM AUTOMUTE: [muteunmute] [key_name_admin(whom)] from [mute_string].")
		if(C)
			to_chat(C, "You have been [muteunmute] from [mute_string] by the SPAM AUTOMUTE system. Contact an admin.")
		SSblackbox.record_feedback("nested tally", "admin_toggle", 1, list("Auto Mute [feedback_string]", "1")) //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!
		return

	if(P.muted & mute_type)
		muteunmute = "unmuted"
		P.muted &= ~mute_type
	else
		muteunmute = "muted"
		P.muted |= mute_type

	log_admin("[key_name(usr)] has [muteunmute] [key_name(whom)] from [mute_string]")
	message_admins("[key_name_admin(usr)] has [muteunmute] [key_name_admin(whom)] from [mute_string].")
	if(C)
		to_chat(C, "You have been [muteunmute] from [mute_string] by [key_name(usr, include_name = FALSE)].")
	SSblackbox.record_feedback("nested tally", "admin_toggle", 1, list("Mute [feedback_string]", "[P.muted & mute_type]")) //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/*
If a guy was gibbed and you want to revive him, this is a good way to do so.
Works kind of like entering the game with a new character. Character receives a new mind if they didn't have one.
Traitors and the like can also be revived with the previous role mostly intact.
/N */
/client/proc/respawn_character()
	set category = "Debug"
	set name = "Respawn Character"
	set desc = ""
	if(!check_rights(R_ADMIN))
		return

	var/input = ckey(input(src, "Please specify which key will be respawned.", "Key", ""))
	if(!input)
		return

	var/mob/dead/observer/G_found
	for(var/mob/dead/observer/G in GLOB.player_list)
		if(isscryeye(G))
			continue
		if(G.ckey == input)
			G_found = G
			break

	if(!G_found)//If a ghost was not found.
		to_chat(usr, "<font color='red'>There is no active key like that in the game or the person is not currently a ghost.</font>")
		return

	//Ok, it's not a xeno or a monkey. So, spawn a human.
	var/mob/living/carbon/human/new_character = new//The mob being spawned.
	new_character.flags_1 |= ANTAGOOC_ACCESS_1
	SSjob.SendToLateJoin(new_character)

	var/datum/data/record/record_found			//Referenced to later to either randomize or not randomize the character.
	if(G_found.mind && !G_found.mind.active)	//mind isn't currently in use by someone/something
		/*Try and locate a record for the person being respawned through GLOB.data_core.
		This isn't an exact science but it does the trick more often than not.*/
		var/id = md5("[G_found.real_name][G_found.mind.assigned_role]")

		record_found = find_record("id", id, GLOB.data_core.locked)

	if(record_found)//If they have a record we can determine a few things.
		new_character.real_name = record_found.fields["name"]
		new_character.gender = record_found.fields["gender"]
		new_character.age = record_found.fields["age"]
		new_character.hardset_dna(record_found.fields["identity"], record_found.fields["enzymes"], record_found.fields["name"], record_found.fields["blood_type"], new record_found.fields["species"], record_found.fields["features"])
	else
		var/datum/preferences/A = new()
		A.copy_to(new_character)
		A.real_name = G_found.real_name
		new_character.dna.update_dna_identity()

	new_character.name = new_character.real_name

	if(G_found.mind && !G_found.mind.active)
		G_found.mind.transfer_to(new_character)	//be careful when doing stuff like this! I've already checked the mind isn't in use
	else
		new_character.mind_initialize()
	if(!new_character.mind.assigned_role)
		new_character.mind.assigned_role = "Adventurer"//If they somehow got a null assigned role.

	new_character.key = G_found.key

	/*
	The code below functions with the assumption that the mob is already a traitor if they have a special role.
	So all it does is re-equip the mob with powers and/or items. Or not, if they have no special role.
	If they don't have a mind, they obviously don't have a special role.
	*/

	//Two variables to properly announce later on.
	var/admin = key_name_admin(src)
	var/player_key = G_found.key

	//Now for special roles and equipment.
	var/datum/antagonist/traitor/traitordatum = new_character.mind.has_antag_datum(/datum/antagonist/traitor)
	if(traitordatum)
		SSjob.EquipRank(new_character, new_character.mind.assigned_role, 1)
		traitordatum.equip()


	SSjob.EquipRank(new_character, new_character.mind.assigned_role, 1)//Or we simply equip them.

	var/msg = span_adminnotice("[admin] has respawned [player_key] as [new_character.real_name].")
	message_admins(msg)
	log_admin("[key_name(src)] has respawned [player_key] as [new_character.real_name].")
	admin_ticket_log(new_character, msg)

	to_chat(new_character, "You have been fully respawned. Enjoy the game.")

	SSblackbox.record_feedback("tally", "admin_verb", 1, "Respawn Character") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!
	return new_character

/client/proc/cmd_admin_rejuvenate(mob/living/M in GLOB.mob_list)
	set category = "Admin.Special"
	set name = "Rejuvenate"

	if(!check_rights(R_ADMIN))
		return

	if(!mob)
		return
	if(!istype(M))
		alert(usr, "Cannot revive a ghost")
		return
	M.revive(full_heal = TRUE, admin_revive = TRUE)

	log_admin("[key_name(usr)] healed / revived [key_name(M)]")
	var/msg = span_danger("Admin [key_name_admin(usr)] healed / revived [ADMIN_LOOKUPFLW(M)]!")
	message_admins(msg)
	admin_ticket_log(M, msg)
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Rejuvinate") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/cmd_admin_create_centcom_report()
	set category = "Server"
	set name = "Create Command Report"

	if(!check_rights(R_ADMIN))
		return

	var/input = input(usr, "Enter a Command Report. Ensure it makes sense IC.", "What?", "") as message|null
	if(!input)
		return

	var/confirm = alert(src, "Do you want to announce the contents of the report to the crew?", "Announce", "Yes", "No", "Cancel")
	switch(confirm)
		if("Yes")
			priority_announce(input, null, 'sound/blank.ogg')
		if("Cancel")
			return

	log_admin("[key_name(src)] has created a command report: [input]")
	message_admins("[key_name_admin(src)] has created a command report")
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Create Command Report") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/cmd_change_command_name()
	set name = "Change Command Name"
	set hidden = 1 // May have uses?

	if(!check_rights(R_ADMIN))
		return

	var/input = input(usr, "Please input a new name for Central Command.", "What?", "") as text|null
	if(!input)
		return
	change_command_name(input)
	message_admins("[key_name_admin(src)] has changed Central Command's name to [input]")
	log_admin("[key_name(src)] has changed the Central Command name to: [input]")

/client/proc/cmd_admin_delete(atom/A as obj|mob|turf in world)
	set category = "Game Master.Misc"
	set name = "Delete..."

	if(!check_rights(R_SPAWN|R_DEBUG))
		return

	admin_delete(A)

/client/proc/cmd_admin_list_open_jobs()
	set category = "Server"
	set name = "Manage Job Slots"

	if(!check_rights(R_DEBUG))
		return
	holder.manage_free_slots()
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Manage Job Slots") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/cmd_admin_explosion(atom/O as obj|mob|turf in world)
	set category = "Admin.Special"
	set name = "Explosion"

	if(!check_rights(R_ADMIN))
		return

	var/devastation = input(usr, "Range of total devastation. -1 to none", text("Input"))	as num|null
	if(devastation == null)
		return
	var/heavy = input(usr, "Range of heavy impact. -1 to none", text("Input"))	as num|null
	if(heavy == null)
		return
	var/light = input(usr, "Range of light impact. -1 to none", text("Input"))	as num|null
	if(light == null)
		return
	var/flash = input(usr, "Range of flash. -1 to none", text("Input"))	as num|null
	if(flash == null)
		return
	var/flames = input(usr, "Range of flames. -1 to none", text("Input"))	as num|null
	if(flames == null)
		return

	if ((devastation != -1) || (heavy != -1) || (light != -1) || (flash != -1) || (flames != -1))
		if ((devastation > 20) || (heavy > 20) || (light > 20) || (flames > 20))
			if (alert(src, "Are you sure you want to do this? It will laaag.", "Confirmation", "Yes", "No") == "No")
				return

		explosion(O, devastation, heavy, light, flash, null, null,flames)
		log_admin("[key_name(usr)] created an explosion ([devastation],[heavy],[light],[flames]) at [AREACOORD(O)]")
		message_admins("[key_name_admin(usr)] created an explosion ([devastation],[heavy],[light],[flames]) at [AREACOORD(O)]")
		SSblackbox.record_feedback("tally", "admin_verb", 1, "Explosion") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!
		return
	else
		return

/client/proc/cmd_admin_emp(atom/O as obj|mob|turf in world)
	set category = "Admin.Special"
	set name = "EM Pulse"

	if(!check_rights(R_ADMIN))
		return

	var/heavy = input(usr, "Range of heavy pulse.", text("Input"))	as num|null
	if(heavy == null)
		return
	var/light = input(usr, "Range of light pulse.", text("Input"))	as num|null
	if(light == null)
		return

	if (heavy || light)

		empulse(O, heavy, light)
		log_admin("[key_name(usr)] created an EM Pulse ([heavy],[light]) at [AREACOORD(O)]")
		message_admins("[key_name_admin(usr)] created an EM Pulse ([heavy],[light]) at [AREACOORD(O)]")
		SSblackbox.record_feedback("tally", "admin_verb", 1, "EM Pulse") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

		return
	else
		return

/client/proc/cmd_admin_gib(mob/M in GLOB.mob_list)
	set category = "Admin.Special"
	set name = "Gib..."

	if(!check_rights(R_ADMIN))
		return

	var/confirm = alert(src, "Drop a brain?", "Confirm", "Yes", "No","Cancel")
	if(confirm == "Cancel")
		return
	//Due to the delay here its easy for something to have happened to the mob
	if(!M)
		return

	log_admin("[key_name(usr)] has gibbed [key_name(M)]")
	message_admins("[key_name_admin(usr)] has gibbed [key_name_admin(M)]")

	if(isobserver(M))
		new /obj/effect/gibspawner/generic(get_turf(M))
		return
	if(confirm == "Yes")
		M.gib()
	else
		M.gib(1)
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Gib") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/cmd_admin_gib_self()
	set name = "Gibself"
	set category = "Game Master.Misc"

	var/confirm = alert(src, "You sure?", "Confirm", "Yes", "No")
	if(confirm == "Yes")
		log_admin("[key_name(usr)] used gibself.")
		message_admins(span_adminnotice("[key_name_admin(usr)] used gibself."))
		SSblackbox.record_feedback("tally", "admin_verb", 1, "Gib Self") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!
		mob.gib(1, 1, 1)

/client/proc/cmd_admin_check_contents(mob/living/M in GLOB.mob_list)
	set category = "Admin.Special"
	set name = "Check Contents"

	if(!check_rights(R_ADMIN))
		return
	log_admin_view(M, "had their contents checked")
	var/list/L = M.get_contents()
	for(var/t in L)
		to_chat(usr, "[t]")
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Check Contents") //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/toggle_view_range()
	set category = "Admin.Special"
	set name = "Change View Range"
	set desc = ""

	if(view == CONFIG_GET(string/default_view))
		change_view(input(usr, "Select view range:", "FUCK YE", 7) in list(1,2,3,4,5,6,7,8,9,10,11,12,13,14,128))
	else
		change_view(CONFIG_GET(string/default_view))

	log_admin("[key_name(usr)] changed their view range to [view].")
	//message_admins("\blue [key_name_admin(usr)] changed their view range to [view].")	//why? removed by order of XSI

	SSblackbox.record_feedback("nested tally", "admin_toggle", 1, list("Change View Range", "[view]")) //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!



/client/proc/toggle_random_events()
	set category = "Server"
	set name = "Toggle random events on/off"
	set desc = ""
	var/new_are = !CONFIG_GET(flag/allow_random_events)
	CONFIG_SET(flag/allow_random_events, new_are)
	if(new_are)
		to_chat(usr, "Random events enabled")
		message_admins("Admin [key_name_admin(usr)] has enabled random events.")
		log_admin("[key_name(usr)] has enabled random events.")
	else
		to_chat(usr, "Random events disabled")
		message_admins("Admin [key_name_admin(usr)] has disabled random events.")
		log_admin("[key_name(usr)] has disabled random events.")
	SSblackbox.record_feedback("nested tally", "admin_toggle", 1, list("Toggle Random Events", "[new_are ? "Enabled" : "Disabled"]")) //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!


/client/proc/toggle_combo_hud()
	set name = "Toggle Combo HUD"
	set desc = ""
	set hidden = 1 // If somebody loves this, I'm sorry, you can unhide it

	if(!check_rights(R_ADMIN))
		return

	var/adding_hud = !has_antag_hud()

	for(var/datum/atom_hud/antag/H in GLOB.huds) // add antag huds
		(adding_hud) ? H.add_hud_to(usr) : H.remove_hud_from(usr)

	if(prefs.toggles & COMBOHUD_LIGHTING)
		if(adding_hud)
			mob.lighting_alpha = LIGHTING_PLANE_ALPHA_INVISIBLE
		else
			mob.lighting_alpha = initial(mob.lighting_alpha)

	mob.update_sight()

	to_chat(usr, "You toggled your admin combo HUD [adding_hud ? "ON" : "OFF"].")
	message_admins("[key_name_admin(usr)] toggled their admin combo HUD [adding_hud ? "ON" : "OFF"].")
	log_admin("[key_name(usr)] toggled their admin combo HUD [adding_hud ? "ON" : "OFF"].")
	SSblackbox.record_feedback("nested tally", "admin_toggle", 1, list("Toggle Combo HUD", "[adding_hud ? "Enabled" : "Disabled"]")) //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!


/client/proc/has_antag_hud()
	var/datum/atom_hud/A = GLOB.huds[ANTAG_HUD_TRAITOR]
	return A.hudusers[mob]


/client/proc/run_weather()
	set name = "Run Weather"
	set desc = ""
	set hidden = 1 //Replaced by particle weather

	if(!holder)
		return

	var/weather_type = input(usr, "Choose a weather", "Weather")	as null|anything in sortList(subtypesof(/datum/weather), GLOBAL_PROC_REF(cmp_typepaths_asc))
	if(!weather_type)
		return

	var/turf/T = get_turf(mob)
	var/z_level = input(usr, "Z-Level to target?", "Z-Level", T?.z) as num|null
	if(!isnum(z_level))
		return

	SSweather.run_weather(weather_type, z_level)

	message_admins("[key_name_admin(usr)] started weather of type [weather_type] on the z-level [z_level].")
	log_admin("[key_name(usr)] started weather of type [weather_type] on the z-level [z_level].")
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Run Weather")

/client/proc/show_tip()
	set category = "Admin.Admin"
	set name = "Show Tip"
	set desc = "Sends a tip (that you specify) to all players. After all \
		you're the experienced player here."

	if(!check_rights(R_ADMIN|R_DEBUG))
		return

	var/input = input(usr, "Please specify your tip that you want to send to the players.", "Tip", "") as message|null
	if(!input)
		return

	if(!SSticker)
		return

	SSticker.send_tip_of_the_round(input)

	message_admins("[key_name_admin(usr)] sent a tip of the round.")
	log_admin("[key_name(usr)] sent \"[input]\" as the Tip of the Round.")
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Show Tip")

/client/proc/toggle_hub()
	set category = "Server"
	set name = "Toggle Hub"

	world.update_hub_visibility(!GLOB.hub_visibility)

	log_admin("[key_name(usr)] has toggled the server's hub status for the round, it is now [(GLOB.hub_visibility?"on":"off")] the hub.")
	message_admins("[key_name_admin(usr)] has toggled the server's hub status for the round, it is now [(GLOB.hub_visibility?"on":"off")] the hub.")
	if (GLOB.hub_visibility && !world.reachable)
		message_admins("WARNING: The server will not show up on the hub because byond is detecting that a filewall is blocking incoming connections.")

	SSblackbox.record_feedback("nested tally", "admin_toggle", 1, list("Toggled Hub Visibility", "[GLOB.hub_visibility ? "Enabled" : "Disabled"]")) //If you are copy-pasting this, ensure the 2nd parameter is unique to the new proc!

/client/proc/smite(mob/living/target as mob)
	set name = "Smite"
	set category = "Game Master.Misc"
	if(!check_rights(R_ADMIN) || !check_rights(R_FUN))
		return
	var/static/list/punishment_list = list(
		ADMIN_PUNISHMENT_LIGHTNING,
		ADMIN_PUNISHMENT_BRAINDAMAGE,
		ADMIN_PUNISHMENT_GIB,
		ADMIN_PUNISHMENT_BSA,
		ADMIN_PUNISHMENT_CBT,
		ADMIN_PUNISHMENT_NECKSNAP,
		ADMIN_PUNISHMENT_LIAM,
		ADMIN_PUNISHMENT_THROWMOB,
		ADMIN_PUNISHMENT_CRIPPLE,
		ADMIN_PUNISHMENT_PSYDON,
		ADMIN_PUNISHMENT_DIVINE_WRATH,
		ADMIN_PUNISHMENT_CHANDELIER,
		ADMIN_PUNISHMENT_ANNOYING_VOICE,
		ADMIN_PUNISHMENT_NECKBOLT,
		ADMIN_PUNISHMENT_NECKBOLT_LETHAL,
	)

	var/punishment = input(usr, "Choose a punishment", "DIVINE SMITING") as null|anything in sortList(punishment_list)

	if(QDELETED(target) || !punishment)
		return

	switch(punishment)
		if(ADMIN_PUNISHMENT_LIGHTNING)
			var/turf/T = get_step(get_step(target, NORTH), NORTH)
			T.Beam(target, icon_state="lightning[rand(1,12)]", time = 5)
			target.adjustFireLoss(75)
			if(ishuman(target))
				var/mob/living/carbon/human/H = target
				H.electrocution_animation(40)
			record_round_statistic(STATS_PEOPLE_SMITTEN)
			to_chat(target, span_danger("The gods have punished you for your sins!"))
		if(ADMIN_PUNISHMENT_BRAINDAMAGE)
			target.adjustOrganLoss(ORGAN_SLOT_BRAIN, 199, 199)
		if(ADMIN_PUNISHMENT_PSYDON)
			sleep(60)
			target.psydo_nyte()
			target.playsound_local(target, 'sound/misc/psydong.ogg', 100, FALSE)
			sleep(20)
			target.psydo_nyte()
			target.playsound_local(target, 'sound/misc/psydong.ogg', 100, FALSE)
			sleep(15)
			target.psydo_nyte()
			target.playsound_local(target, 'sound/misc/psydong.ogg', 100, FALSE)
			sleep(10)
			target.gib(FALSE)
		if(ADMIN_PUNISHMENT_GIB)
			target.gib(FALSE)
		if(ADMIN_PUNISHMENT_BSA)
			bluespace_artillery(target)
		if(ADMIN_PUNISHMENT_CBT)
			if(!ishuman(target))
				to_chat(usr,span_warning("Target must be human!"))
				return
			var/mob/living/carbon/human/humie = target
			var/obj/item/bodypart/affecting = humie.get_bodypart(BODY_ZONE_CHEST)
			if(!affecting)
				to_chat(usr,span_warning("Target must have a chest!"))
				return
			affecting.add_wound(/datum/wound/cbt/permanent)
		if(ADMIN_PUNISHMENT_NECKSNAP)
			if(!ishuman(target))
				to_chat(usr,span_warning("Target must be human!"))
				return
			var/mob/living/carbon/human/humie = target
			var/obj/item/bodypart/affecting = humie.get_bodypart(BODY_ZONE_HEAD)
			if(!affecting)
				to_chat(usr,span_warning("Target must have a head!"))
				return
			affecting.add_wound(/datum/wound/fracture/neck)
		if(ADMIN_PUNISHMENT_CRIPPLE)
			if(!ishuman(target))
				to_chat(usr,span_warning("Target must be human!"))
				return
			var/limbs_to_cripple = list(BODY_ZONE_L_LEG, BODY_ZONE_R_LEG, BODY_ZONE_L_ARM, BODY_ZONE_R_ARM)
			var/mob/living/carbon/human/humie = target

			for(var/limb in limbs_to_cripple)
				var/obj/item/bodypart/limb_to_cripple = humie.get_bodypart(limb)
				limb_to_cripple.add_wound(/datum/wound/fracture)
		if(ADMIN_PUNISHMENT_THROWMOB)
			if(!ismob(target))
				to_chat(usr,span_warning("Target must be a mob!"))
				return
			var/list/directions = list("North" = NORTH, "South" = SOUTH, "East" = EAST, "West" = WEST, "Northeast" = NORTHEAST, "Northwest" = NORTHWEST, "Southeast" = SOUTHEAST, "Southwest" = SOUTHWEST)
			var/direction = input(usr, "Which direction?") in directions
			direction = directions[direction]
			var/target_tile = target.loc
			for (var/i = 0; i < 10; i++)
				var/turf/next_tile = get_step(target_tile, direction)
				if (!next_tile)
					break
				target_tile = next_tile
			to_chat(target,span_warning("You are flung by a mysterious force..."))
			target.throw_at(target = target_tile, range = 10, speed = 3, thrower = target, spin = 9, diagonals_first = FALSE, callback = null, force = 20)
		if(ADMIN_PUNISHMENT_LIAM)
			if(!ishuman(target))
				to_chat(usr,span_warning("NO...IT COULDN'T BE... (Needs to be a carbon!)"))
				return
			var/mob/living/carbon/human/humie = target
			playsound(humie, 'sound/villain/dreamer_win.ogg', 100, FALSE, -1)
			humie.gender = MALE
			humie.skin_tone = "ffe0d1"
			humie.hair_color = "999999"
			humie.hairstyle = "Plain Long"
			humie.facial_hair_color = "999999"
			humie.facial_hairstyle = "Knowledge"
			humie.age = AGE_OLD
			humie.equipOutfit(/datum/outfit/treyliam)
			humie.regenerate_icons()
			humie.SetSleeping(25 SECONDS)
			humie.add_stress(/datum/stressevent/maniac_woke_up)
			to_chat(humie, span_deadsay("<span class='reallybig'>... WHERE AM I? ...</span>"))
			var/static/list/slop_lore = list(
				span_deadsay("... Azure Peak? No ... It doesn't exist ..."),
				span_deadsay("... My name is Trey. Trey Liam, Liamtific Troverseer ..."),
				span_deadsay("... I'm on NT Liam, a self Treystaining ship, used to Treyserve what Liamains of roguemanity ..."),
				span_deadsay("... Launched into the Grim Darkness, War and Grim Darkness preserves their grimness ... Their edge ..."),
				span_deadsay("... Keeps them alive in the grimdark future, where there is only war	..."),
				span_deadsay("... There is no hope left. Only the Space Station 13 (TRADEMARK TITLE DROP) lets me live in the Trey Liam ..."),
				span_deadsay("... What have I done!? ..."),
				span_reallybig("... OH SHIT WHY IS THERE A TALKING DOG?! ..."),
		)
			for(var/slop in slop_lore)
				to_chat(humie, slop)
				sleep(3 SECONDS)
		if(ADMIN_PUNISHMENT_DIVINE_WRATH)
			if(!ishuman(target))
				to_chat(usr,span_warning("Target must be human!"))
				return
			divine_wrath(target)
		if(ADMIN_PUNISHMENT_CHANDELIER)
			if(!ishuman(target))
				to_chat(usr,span_warning("Target must be human!"))
				return

			var/mob/living/carbon/human/humie = target
			var/obj/item/bodypart/affecting = humie.get_bodypart(BODY_ZONE_HEAD)
			if(!affecting)
				to_chat(usr,span_warning("Target must have a head!"))
				return

			var/obj/machinery/light/rogue/chand/chandelier = new /obj/machinery/light/rogue/chand(get_turf(humie))
			chandelier.layer = ABOVE_MOB_LAYER
			playsound(get_turf(humie), 'sound/combat/hits/blunt/frying_pan(4).ogg', 100, FALSE)
			affecting.add_wound(/datum/wound/fracture/head)
			humie.visible_message(span_userdanger("There is a sickening CRUNCH as a chandelier crashes down onto [humie]!"))
		if(ADMIN_PUNISHMENT_ANNOYING_VOICE)
			if(!ishuman(target))
				to_chat(usr,span_warning("Target must be human!"))
				return
			var/mob/living/carbon/human/humie = target
			var/datum/component/annoying_voice/prev_voice = humie.GetComponent(/datum/component/annoying_voice)
			if(prev_voice)
				qdel(prev_voice)
				message_admins("[humie] has been freed from their annoying voice!")
				return
			humie.AddComponent(/datum/component/annoying_voice)
			message_admins("[humie] has been given an annoying voice!")
		if(ADMIN_PUNISHMENT_NECKBOLT, ADMIN_PUNISHMENT_NECKBOLT_LETHAL)
			var/angle = rand(0, 359)
			var/dx = sin(angle)
			var/dy = cos(angle)
			var/dist = 8 / max(abs(dx), abs(dy)) // one tile past the 15x15 view edge
			var/turf/start = locate(CLAMP(target.x + round(dx * dist), 1, world.maxx), CLAMP(target.y + round(dy * dist), 1, world.maxy), target.z)
			var/obj/projectile/bullet/reusable/bolt/smite/bolt = new(start)
			bolt.lethal = (punishment == ADMIN_PUNISHMENT_NECKBOLT_LETHAL)
			bolt.def_zone = BODY_ZONE_PRECISE_NECK
			bolt.preparePixelProjectile(target, start)
			bolt.fire()
	punish_log(target, punishment)

/obj/projectile/bullet/reusable/bolt/smite
	armor_penetration = PEN_BSTEEL
	pass_flags = PASSTABLE | PASSMOB
	steady_aim = TRUE
	aim_peak = 110 // offsets the -10 farsight penalty at 8 tiles
	var/lethal = FALSE

// Phase through walls, doors and anything else that isn't the target
/obj/projectile/bullet/reusable/bolt/smite/Bump(atom/A)
	if(A == original)
		return ..()
	trajectory_ignore_forcemove = TRUE
	forceMove(trajectory.return_turf())
	trajectory_ignore_forcemove = FALSE
	if(can_hit_target(original, permutated))
		return ..(original)

/obj/projectile/bullet/reusable/bolt/smite/on_hit(atom/target, blocked = FALSE)
	. = ..()
	if(lethal && target == original && isliving(target))
		var/mob/living/L = target
		L.death()

// ANNOYING VOICE DATUM TO HANDLE ANNOYING VOICE.
/datum/component/annoying_voice
	var/sans_or_papyrus

/datum/component/annoying_voice/Initialize()
	sans_or_papyrus = rand(0,1) // 1 = sans 0 = payprus
	RegisterSignal(parent, COMSIG_MOB_SAY, PROC_REF(handle_speech))
	ADD_TRAIT(parent, TRAIT_ANNOYINGVOICE, ADMIN_TRAIT)


/datum/component/annoying_voice/Destroy()
	UnregisterSignal(parent, COMSIG_MOB_SAY)
	if(HAS_TRAIT_FROM(parent, TRAIT_ANNOYINGVOICE, ADMIN_TRAIT))
		REMOVE_TRAIT(parent, TRAIT_ANNOYINGVOICE, ADMIN_TRAIT)
	return ..()

/datum/component/annoying_voice/proc/handle_speech(mob/living/speaker, list/speech_args)
	if(sans_or_papyrus)
		speech_args[SPEECH_SPANS] |= SPAN_SANS
	else
		speech_args[SPEECH_SPANS] |= SPAN_PAPYRUS

/client/proc/punish_log(whom, punishment)
	var/msg = "[key_name_admin(usr)] punished [key_name_admin(whom)] with [punishment]."
	message_admins(msg)
	admin_ticket_log(whom, msg)
	log_admin("[key_name(usr)] punished [key_name(whom)] with [punishment].")

/client/proc/cmd_admin_check_player_exp()	//Allows admins to determine who the newer players are.
	set category = "Server"
	set name = "Player Playtime"
	if(!check_rights(R_ADMIN))
		return

	if(!CONFIG_GET(flag/use_exp_tracking))
		to_chat(usr, span_warning("Tracking is disabled in the server configuration file."))
		return

	log_admin("[key_name(usr)] viewed the playtime list")
	var/list/msg = list()
	msg += "<html><head><title>Playtime Report</title></head><body><b>Player Playtime</b><BR><UL>"
	for(var/client/C in GLOB.clients)
		msg += "<LI> - [key_name_admin(C)]: <A href='?_src_=holder;[HrefToken()];getplaytimewindow=[REF(C.mob)]'>View Playtime</A></LI>"
	msg += "</UL></BODY></HTML>"
	src << browse(msg.Join(), "window=Player_playtime_check")

/datum/admins/proc/show_exp_panel(client/C)
	if(!check_rights(R_ADMIN))
		return
	if(!C)
		to_chat(usr, span_danger("ERROR: Client not found."))
		return
	if(!CONFIG_GET(flag/use_exp_tracking))
		to_chat(usr, span_warning("Tracking is disabled in the server configuration file."))
		return

	log_admin_view(C, "had their playtime viewed")
	var/list/body = list()
	body += "<html><head><title>Playtime for [C.key]</title></head><BODY>"
	body += C.get_exp_breakdown()
	body += "<BR><A href='?_src_=holder;[HrefToken()];toggleexempt=[REF(C)]'>Toggle Exempt status</A>"
	body += "</BODY></HTML>"
	usr << browse(body.Join(), "window=playerplaytime[C.ckey];size=550x615")

/datum/admins/proc/toggle_exempt_status(client/C)
	if(!check_rights(R_ADMIN))
		return
	if(!C)
		to_chat(usr, span_danger("ERROR: Client not found."))
		return

	if(!C.set_db_player_flags())
		to_chat(usr, span_danger("ERROR: Unable read player flags from database. Please check logs."))
	var/dbflags = C.prefs.db_flags
	var/newstate = FALSE
	if(dbflags & DB_FLAG_EXEMPT)
		newstate = FALSE
	else
		newstate = TRUE

	if(C.update_flag_db(DB_FLAG_EXEMPT, newstate))
		to_chat(usr, span_danger("ERROR: Unable to update player flags. Please check logs."))
	else
		message_admins("[key_name_admin(usr)] has [newstate ? "activated" : "deactivated"] job exp exempt status on [key_name_admin(C)]")
		log_admin("[key_name(usr)] has [newstate ? "activated" : "deactivated"] job exp exempt status on [key_name(C)]")

/// Allow admin to add or remove traits of datum
/datum/admins/proc/modify_traits(datum/D)
	if(!D)
		return

	var/add_or_remove = input(usr, "Remove/Add?", "Trait Remove/Add") as null|anything in list("Add","Remove")
	if(!add_or_remove)
		return
	var/list/availible_traits = list()

	switch(add_or_remove)
		if("Add")
			for(var/key in GLOB.traits_by_type)
				if(istype(D,key))
					availible_traits += GLOB.traits_by_type[key]
		if("Remove")
			if(!GLOB.trait_name_map)
				GLOB.trait_name_map = generate_trait_name_map()
			for(var/trait in D.status_traits)
				var/name = GLOB.trait_name_map[trait] || trait
				availible_traits[name] = trait

	var/chosen_trait = input(usr, "Select trait to modify", "Trait") as null|anything in sortList(availible_traits)
	if(!chosen_trait)
		return

	var/source = TRAIT_GENERIC
	switch(add_or_remove)
		if("Add") //Not doing source choosing here intentionally to make this bit faster to use, you can always vv it.
			ADD_TRAIT(D,chosen_trait,source)
			message_admins("Admin [key_name_admin(usr)] add trait [chosen_trait] to [D]!")
			log_admin("Admin [key_name_admin(usr)] add trait [chosen_trait] to [D]!")
		if("Remove")
			var/specific = input(usr, "All or specific source ?", "Trait Remove/Add") as null|anything in list("All","Specific")
			if(!specific)
				return
			switch(specific)
				if("All")
					source = null
				if("Specific")
					source = input(usr, "Source to be removed","Trait Remove/Add") as null|anything in sortList(D.status_traits[chosen_trait])
					if(!source)
						return
			REMOVE_TRAIT(D,chosen_trait,source)
			message_admins("Admin [key_name_admin(usr)] remove trait [chosen_trait] from [D]!")
			log_admin("Admin [key_name_admin(usr)] remove trait [chosen_trait] from [D]!")
