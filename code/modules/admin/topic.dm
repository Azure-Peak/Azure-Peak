/datum/admins/proc/CheckAdminHref(href, href_list)
	var/auth = href_list["admin_token"]
	. = auth && (auth == href_token || auth == GLOB.href_token)
	if(.)
		return
	var/msg = !auth ? "no" : "a bad"
	message_admins("[key_name_admin(usr)] clicked an href with [msg] authorization key!")
	if(CONFIG_GET(flag/debug_admin_hrefs))
		message_admins("Debug mode enabled, call not blocked. Please ask my coders to review this round's logs.")
		log_world("UAH: [href]")
		return TRUE
	log_admin_private("[key_name(usr)] clicked an href with [msg] authorization key! [href]")

/datum/admins/Topic(href, href_list)
	..()

	if(usr.client != src.owner || !check_rights(0))
		message_admins("[usr.key] has attempted to override the admin panel!")
		log_admin("[key_name(usr)] tried to use the admin panel without authorization.")
		return

	if(!CheckAdminHref(href, href_list))
		return

	if(href_list["read_letter"])
		var/index = text2num(href_list["read_letter"])
		if(index >= 1 && index <= length(SSroguemachine.letter_archive))
			var/datum/letter_record/R = SSroguemachine.letter_archive[index]
			log_admin("[key_name(usr)] read letter #[index] from [R.sender_key] to [R.recipient].")
			R.show_letter(usr)
		return

	if(href_list["letter_log"])
		log_admin("[key_name(usr)] opened the letter archive.")
		show_letter_log()
		return

	// Open Heal Panel from Player Panel
	if(href_list["heal_panel"])
		var/mob/living/M = locate(href_list["heal_panel"])
		if(M)
			show_heal_panel(M)
		return

	// Open Inventory Panel from Player Panel
	if(href_list["inventory_panel"])
		var/mob/living/M = locate(href_list["inventory_panel"])
		if(M)
			show_inventory_panel(M)
		return

	if(href_list["character_panel"])
		var/mob/living/M = locate(href_list["character_panel"])
		if(M)
			show_character_panel(M)
		return

	// Open Secrets from Player Panel
	if(href_list["secrets_panel"])
		if(!check_rights(R_ADMIN))
			return

		var/mob/living/carbon/human/H = locate(href_list["secrets_panel"])
		if(!H)
			return

		log_admin_view(H, "had their secrets viewed")
		var/list/all_secrets = H.get_secrets_for(usr)
		if(!length(all_secrets))
			to_chat(usr, span_info("This one has no secrets recorded."))
			return

		var/static/list/secret_labels = list(
			"assassin" = "Assassin (Targeted)",
			"bandit" = "Bandit",
			"dreamwalker" = "Dreamwalker (Marked)",
			"gnoll" = "Gnoll (Hunted)",
			"hag" = "Hag",
			"lich" = "Lich",
			"maniac" = "Maniac",
			"peasant_rebel" = "Rebel",
			"vampire" = "Vampire",
			"werewolf" = "Werewolf",
			"wretch" = "Wretch",
		)

		var/secret_recall_msg = "<b>You recall the secrets recorded about [H]...</b><br>"
		var/has_secret = FALSE

		for(var/secret_type in all_secrets)
			var/secret = all_secrets[secret_type]
			if(!secret)
				continue
			if(has_secret)
				secret_recall_msg += "<br><br>"

			var/secret_label = secret_labels[secret_type]
			if(!secret_label)
				secret_label = "[secret_type]"

			var/parsed_secret = parsemarkdown_basic(html_encode(secret), hyperlink = TRUE)
			secret_recall_msg += "<b>[secret_label]:</b><br>[parsed_secret]"
			has_secret = TRUE

		if(!has_secret)
			to_chat(usr, span_info("This one has no secrets recorded."))
			return
		to_chat(usr, "<span class='info'>[secret_recall_msg]</span>")
		return

	// Heal panel actions
	if(href_list["heal_target"])
		var/mob/living/M = locate(href_list["heal_target"])
		if(M)
			M.fully_heal(admin_revive = TRUE)
			message_admins("[key_name_admin(usr)] fully healed [key_name_admin(M)].")
			M.log_message("was fully healed by [key_name(usr)] via the heal panel", LOG_ADMIN)
			show_heal_panel(M)
		return

	if(href_list["heal_revive"])
		var/mob/living/M = locate(href_list["heal_revive"])
		if(M)
			M.revive(full_heal = FALSE, admin_revive = TRUE)
			message_admins("[key_name_admin(usr)] revived [key_name_admin(M)].")
			M.log_message("was revived by [key_name(usr)] via the heal panel", LOG_ADMIN)
			show_heal_panel(M)
		return

	if(href_list["heal_refresh"])
		var/mob/living/M = locate(href_list["heal_refresh"])
		if(M)
			show_heal_panel(M)
		return

	if(href_list["heal_modify_organs"])
		var/mob/living/carbon/M = locate(href_list["heal_modify_organs"])
		if(M)
			usr.client.manipulate_organs(M)
			show_heal_panel(M)
		return

	if(href_list["heal_blood_add100"])
		var/mob/living/M = locate(href_list["heal_blood_add100"])
		if(M && ishuman(M))
			var/mob/living/carbon/human/H = M
			var/old = H.blood_volume
			H.blood_volume = min(H.blood_volume + 100, BLOOD_VOLUME_MAXIMUM)
			message_admins("[key_name_admin(usr)] added 100 blood to [key_name_admin(M)].")
			M.log_message("had blood volume changed from [old] to [H.blood_volume] by [key_name(usr)] via the heal panel", LOG_ADMIN)
			show_heal_panel(M)
		return

	if(href_list["heal_blood_add50"])
		var/mob/living/M = locate(href_list["heal_blood_add50"])
		if(M && ishuman(M))
			var/mob/living/carbon/human/H = M
			var/old = H.blood_volume
			H.blood_volume = min(H.blood_volume + 50, BLOOD_VOLUME_MAXIMUM)
			message_admins("[key_name_admin(usr)] added 50 blood to [key_name_admin(M)].")
			M.log_message("had blood volume changed from [old] to [H.blood_volume] by [key_name(usr)] via the heal panel", LOG_ADMIN)
			show_heal_panel(M)
		return

	if(href_list["heal_blood_sub50"])
		var/mob/living/M = locate(href_list["heal_blood_sub50"])
		if(M && ishuman(M))
			var/mob/living/carbon/human/H = M
			var/old = H.blood_volume
			H.blood_volume = max(H.blood_volume - 50, 0)
			message_admins("[key_name_admin(usr)] removed 50 blood from [key_name_admin(M)].")
			M.log_message("had blood volume changed from [old] to [H.blood_volume] by [key_name(usr)] via the heal panel", LOG_ADMIN)
			show_heal_panel(M)
		return

	if(href_list["heal_blood_sub100"])
		var/mob/living/M = locate(href_list["heal_blood_sub100"])
		if(M && ishuman(M))
			var/mob/living/carbon/human/H = M
			var/old = H.blood_volume
			H.blood_volume = max(H.blood_volume - 100, 0)
			message_admins("[key_name_admin(usr)] removed 100 blood from [key_name_admin(M)].")
			M.log_message("had blood volume changed from [old] to [H.blood_volume] by [key_name(usr)] via the heal panel", LOG_ADMIN)
			show_heal_panel(M)
		return

	if(href_list["heal_blood_set"])
		var/mob/living/M = locate(href_list["heal_blood_set"])
		if(M && ishuman(M))
			var/mob/living/carbon/human/H = M
			var/new_amount = input(usr, "Set blood volume to:", "Blood Volume", H.blood_volume) as num|null
			if(new_amount != null)
				var/old = H.blood_volume
				H.blood_volume = clamp(new_amount, 0, BLOOD_VOLUME_MAXIMUM)
				message_admins("[key_name_admin(usr)] set [key_name_admin(M)]'s blood volume to [H.blood_volume].")
				M.log_message("had blood volume set from [old] to [H.blood_volume] by [key_name(usr)] via the heal panel", LOG_ADMIN)
				show_heal_panel(M)
		return

	if(href_list["heal_edit_simple"])
		var/mob/living/M = locate(href_list["heal_edit_simple"])
		if(M && !ishuman(M))
			var/damage_type = href_list["damage_type"]
			var/current_value = 0
			if(damage_type == "brute")
				current_value = M.getBruteLoss()
			else if(damage_type == "burn")
				current_value = M.getFireLoss()
			else if(damage_type == "toxin")
				current_value = M.getToxLoss()
			else if(damage_type == "oxy")
				current_value = M.getOxyLoss()

			var/new_value = input(usr, "Set [damage_type] damage:", "Edit Damage", current_value) as num|null
			if(new_value != null)
				new_value = max(0, new_value)
				if(damage_type == "brute")
					M.adjustBruteLoss(new_value - current_value)
				else if(damage_type == "burn")
					M.adjustFireLoss(new_value - current_value)
				else if(damage_type == "toxin")
					M.adjustToxLoss(new_value - current_value)
				else if(damage_type == "oxy")
					M.adjustOxyLoss(new_value - current_value)
				message_admins("[key_name_admin(usr)] set [damage_type] damage to [new_value] on [key_name_admin(M)].")
				M.log_message("had [damage_type] damage set from [current_value] to [new_value] by [key_name(usr)] via the heal panel", LOG_ADMIN)
				show_heal_panel(M)
		return

	if(href_list["heal_edit_overall"])
		var/mob/living/M = locate(href_list["heal_edit_overall"])
		if(M && ishuman(M))
			var/mob/living/carbon/human/H = M
			var/damage_type = href_list["damage_type"]
			var/current_value = 0
			if(damage_type == "toxin")
				current_value = H.getToxLoss()
			else if(damage_type == "oxy")
				current_value = H.getOxyLoss()

			var/new_value = input(usr, "Set [damage_type] damage:", "Edit Damage", current_value) as num|null
			if(new_value != null)
				new_value = max(0, new_value)
				if(damage_type == "toxin")
					H.setToxLoss(new_value)
				else if(damage_type == "oxy")
					H.setOxyLoss(new_value)
				message_admins("[key_name_admin(usr)] set [damage_type] damage to [new_value] on [key_name_admin(M)].")
				M.log_message("had [damage_type] damage set from [current_value] to [new_value] by [key_name(usr)] via the heal panel", LOG_ADMIN)
				show_heal_panel(M)
		return

	if(href_list["heal_edit_damage"])
		var/mob/living/M = locate(href_list["heal_edit_damage"])
		var/obj/item/bodypart/BP = locate(href_list["bodypart"])
		if(M && BP && ishuman(M))
			var/damage_type = href_list["damage_type"]
			var/current_value = 0
			if(damage_type == "brute")
				current_value = BP.brute_dam
			else if(damage_type == "burn")
				current_value = BP.burn_dam

			var/new_value = input(usr, "Set [damage_type] damage for [BP.name]:", "Edit Damage", current_value) as num|null
			if(new_value != null)
				new_value = max(0, new_value)
				if(damage_type == "brute")
					BP.brute_dam = new_value
				else if(damage_type == "burn")
					BP.burn_dam = new_value
				BP.update_limb()
				message_admins("[key_name_admin(usr)] set [BP.name] [damage_type] damage to [new_value] on [key_name_admin(M)].")
				M.log_message("had [BP.name] [damage_type] damage set from [current_value] to [new_value] by [key_name(usr)] via the heal panel", LOG_ADMIN)
				show_heal_panel(M)
		return

	if(href_list["heal_fix_bodypart"])
		var/mob/living/M = locate(href_list["heal_fix_bodypart"])
		var/obj/item/bodypart/BP = locate(href_list["bodypart"])
		if(M && BP && ishuman(M))
			M.log_message("had [BP.name] healed from [BP.brute_dam] brute and [BP.burn_dam] burn by [key_name(usr)] via the heal panel", LOG_ADMIN)
			BP.brute_dam = 0
			BP.burn_dam = 0
			BP.update_limb()
			message_admins("[key_name_admin(usr)] healed [BP.name] on [key_name_admin(M)].")
			show_heal_panel(M)
		return

	if(href_list["heal_add_wound"])
		var/mob/living/M = locate(href_list["heal_add_wound"])
		var/obj/item/bodypart/BP = locate(href_list["bodypart"])
		if(M && BP && ishuman(M))
			var/list/wound_types = list(
				"Fracture" = /datum/wound/fracture,
				"Slash" = /datum/wound/slash,
				"Puncture" = /datum/wound/puncture,
				"Bruise" = /datum/wound/bruise,
				"Artery" = /datum/wound/artery,
				"Integrity" = /datum/wound/integrity,
				"Bite" = /datum/wound/bite,
				"Dislocation" = /datum/wound/dislocation
			)
			var/wound_choice = input(usr, "Select wound type:", "Add Wound") as null|anything in wound_types
			if(wound_choice)
				var/wound_path = wound_types[wound_choice]
				// Apply body-part-specific wound variants

				if(wound_choice == "Fracture")
					if(BP.body_zone == BODY_ZONE_HEAD)
						wound_path = /datum/wound/fracture/head
					else if(BP.body_zone == BODY_ZONE_CHEST)
						wound_path = /datum/wound/fracture/chest

				else if(wound_choice == "Artery")
					if(BP.body_zone == BODY_ZONE_HEAD)
						wound_path = /datum/wound/artery/neck
					else if(BP.body_zone == BODY_ZONE_CHEST)
						wound_path = /datum/wound/artery/chest

				else if(wound_choice == "Integrity")
					if(BP.body_zone == BODY_ZONE_HEAD)
						wound_path = /datum/wound/integrity/neck
					else if(BP.body_zone == BODY_ZONE_CHEST)
						wound_path = /datum/wound/integrity/chest

				else if(wound_choice == "Dislocation")
					if(BP.body_zone == BODY_ZONE_HEAD)
						wound_path = /datum/wound/dislocation/neck

				// Check for wound subtypes (like small/large punctures, small/large slashes, etc.)
				var/list/wound_subtypes = list()
				for(var/subtype in subtypesof(wound_path))
					var/datum/wound/W = subtype
					var/wound_name = initial(W.name)
					if(wound_name && wound_name != initial(wound_path:name))
						wound_subtypes[wound_name] = subtype

				// If there are subtypes, let the user choose
				if(wound_subtypes.len > 0)
					var/subtype_choice = input(usr, "Select wound severity:", "Wound Tier") as null|anything in wound_subtypes
					if(subtype_choice)
						wound_path = wound_subtypes[subtype_choice]
					else
						show_heal_panel(M)
						return

				BP.add_wound(wound_path)
				var/datum/wound/applied_wound = wound_path
				var/wound_display_name = initial(applied_wound:name)
				message_admins("[key_name_admin(usr)] added [wound_display_name] wound to [BP.name] on [key_name_admin(M)].")
				M.log_message("had a [wound_display_name] wound ([wound_path]) added to [BP.name] by [key_name(usr)] via the heal panel", LOG_ADMIN)
			show_heal_panel(M)
		return

	if(href_list["heal_remove_bodypart"])
		var/mob/living/M = locate(href_list["heal_remove_bodypart"])
		var/obj/item/bodypart/BP = locate(href_list["bodypart"])
		if(M && BP && ishuman(M))
			// Special case for chest - just gib them
			if(BP.body_zone == BODY_ZONE_CHEST)
				var/confirm = alert(usr, "Removing the chest will gib [M.name], leaving behind all body parts except the chest. Continue?", "Gib Mob", "Yes", "Cancel")
				if(confirm == "Yes")
					message_admins("[key_name_admin(usr)] gibbed [key_name_admin(M)] by removing the chest.")
					M.log_message("was gibbed by [key_name(usr)] removing their chest via the heal panel", LOG_ADMIN)
					M.gib(no_brain = FALSE, no_organs = FALSE, no_bodyparts = FALSE)
				return
			// Special case for head - properly remove it
			else if(BP.body_zone == BODY_ZONE_HEAD)
				var/removal_type = alert(usr, "How to remove [BP.name]?", "Remove Bodypart", "Chop", "Safely Amputate", "Cancel")
				if(removal_type == "Chop")
					BP.drop_limb()
					message_admins("[key_name_admin(usr)] chopped off [BP.name] from [key_name_admin(M)].")
					M.log_message("had [BP.name] chopped off by [key_name(usr)] via the heal panel", LOG_ADMIN)
				else if(removal_type == "Safely Amputate")
					BP.drop_limb()
					message_admins("[key_name_admin(usr)] safely amputated [BP.name] from [key_name_admin(M)].")
					M.log_message("had [BP.name] safely amputated by [key_name(usr)] via the heal panel", LOG_ADMIN)
				show_heal_panel(M)
			// All other limbs
			else
				var/removal_type = alert(usr, "How to remove [BP.name]?", "Remove Bodypart", "Chop", "Safely Amputate", "Cancel")
				if(removal_type == "Chop")
					// Use admin-only dismember that bypasses all armor checks
					BP.dismember(skip_checks = TRUE)
					message_admins("[key_name_admin(usr)] chopped off [BP.name] from [key_name_admin(M)].")
					M.log_message("had [BP.name] chopped off by [key_name(usr)] via the heal panel", LOG_ADMIN)
				else if(removal_type == "Safely Amputate")
					BP.drop_limb()
					message_admins("[key_name_admin(usr)] safely amputated [BP.name] from [key_name_admin(M)].")
					M.log_message("had [BP.name] safely amputated by [key_name(usr)] via the heal panel", LOG_ADMIN)
				show_heal_panel(M)
		return

	if(href_list["heal_remove_wound"])
		var/mob/living/M = locate(href_list["heal_remove_wound"])
		var/datum/wound/W = locate(href_list["wound"])
		if(M && W && ishuman(M))
			var/mob/living/carbon/human/H = M
			for(var/obj/item/bodypart/BP in H.bodyparts)
				if(W in BP.wounds)
					BP.remove_wound(W)
					message_admins("[key_name_admin(usr)] removed wound [W.name] from [key_name_admin(M)].")
					M.log_message("had a [W.name] wound removed from [BP.name] by [key_name(usr)] via the heal panel", LOG_ADMIN)
					break
			show_heal_panel(M)
		return

	if(href_list["inventory_action"])
		if(handle_inventory_panel_topic(href_list))
			return

	if(href_list["loadout_action"])
		if(usr.client.handle_loadout_action(href_list))
			return

	if(href_list["ahelp"])
		if(!check_rights(R_ADMIN, TRUE))
			return

		var/ahelp_ref = href_list["ahelp"]
		var/datum/admin_help/AH = locate(ahelp_ref)
		if(AH)
			AH.Action(href_list["ahelp_action"])
		else
			to_chat(usr, "Ticket [ahelp_ref] has been deleted!")

	else if(href_list["ahelp_tickets"])
		GLOB.ahelp_tickets.BrowseTickets(text2num(href_list["ahelp_tickets"]))

	else if(href_list["stickyban"])
		stickyban(href_list["stickyban"],href_list)

	else if(href_list["getplaytimewindow"])
		if(!check_rights(R_ADMIN))
			return
		var/mob/M = locate(href_list["getplaytimewindow"]) in GLOB.mob_list
		if(!M)
			to_chat(usr, span_danger("ERROR: Mob not found."))
			return
		show_exp_panel(M.client)

	else if(href_list["toggleexempt"])
		if(!check_rights(R_ADMIN))
			return
		var/client/C = locate(href_list["toggleexempt"]) in GLOB.clients
		if(!C)
			to_chat(usr, span_danger("ERROR: Client not found."))
			return
		toggle_exempt_status(C)

	else if(href_list["forceevent"])
		if(!check_rights(R_FUN))
			return
		var/datum/round_event_control/E = locate(href_list["forceevent"]) in SSevents.control
		if(E)
			E.admin_setup(usr)
			var/datum/round_event/event = E.runEvent()
			if(event.announceWhen>0)
				event.processing = FALSE
				var/prompt = alert(usr, "Would you like to alert the crew?", "Alert", "Yes", "No", "Cancel")
				switch(prompt)
					if("Yes")
						event.announceChance = 100
					if("Cancel")
						event.kill()
						return
					if("No")
						event.announceChance = 0
				event.processing = TRUE
			message_admins("[key_name_admin(usr)] has triggered an event. ([E.name])")
			log_admin("[key_name(usr)] has triggered an event. ([E.name])")
		return

	else if(href_list["editrightsbrowser"])
		edit_admin_permissions(0)

	else if(href_list["editrightsbrowserlog"])
		edit_admin_permissions(1, href_list["editrightstarget"], href_list["editrightsoperation"], href_list["editrightspage"])

	if(href_list["editrightsbrowsermanage"])
		if(href_list["editrightschange"])
			change_admin_rank(ckey(href_list["editrightschange"]), href_list["editrightschange"], TRUE)
		else if(href_list["editrightsremove"])
			remove_admin(ckey(href_list["editrightsremove"]), href_list["editrightsremove"], TRUE)
		else if(href_list["editrightsremoverank"])
			remove_rank(href_list["editrightsremoverank"])
		edit_admin_permissions(2)

	else if(href_list["editrights"])
		edit_rights_topic(href_list)

	else if(href_list["gamemode_panel"])
		if(!check_rights(R_ADMIN))
			return
		forceGamemode(usr)

	else if(href_list["delay_round_end"])
		if(!check_rights(R_SERVER))
			return
		if(!SSticker.delay_end)
			SSticker.admin_delay_notice = input(usr, "Enter a reason for delaying the round end", "Round Delay Reason") as null|text
			if(isnull(SSticker.admin_delay_notice))
				return
		else
			if(alert(usr, "Really cancel current round end delay? The reason for the current delay is: \"[SSticker.admin_delay_notice]\"", "Undelay round end", "Yes", "No") != "Yes")
				return
			SSticker.admin_delay_notice = null
		SSticker.delay_end = !SSticker.delay_end
		var/reason = SSticker.delay_end ? "for reason: [SSticker.admin_delay_notice]" : "."//laziness
		var/msg = "[SSticker.delay_end ? "delayed" : "undelayed"] the round end [reason]"
		log_admin("[key_name(usr)] [msg]")
		message_admins("[key_name_admin(usr)] [msg]")
		if(SSticker.ready_for_reboot && !SSticker.delay_end) //we undelayed after standard reboot would occur
			SSticker.standard_reboot()

	else if(href_list["end_round"])
		if(!check_rights(R_ADMIN))
			return

		message_admins(span_adminnotice("[key_name_admin(usr)] is considering ending the round."))
		if(alert(usr, "This will end the round, are you SURE you want to do this?", "Confirmation", "Yes", "No") == "Yes")
			if(alert(usr, "Final Confirmation: End the round NOW?", "Confirmation", "Yes", "No") == "Yes")
				message_admins(span_adminnotice("[key_name_admin(usr)] has ended the round."))
				log_admin("[key_name(usr)] has ended the round.")
				SSticker.force_ending = 1 //Yeah there we go APC destroyed mission accomplished
				return
			else
				message_admins(span_adminnotice("[key_name_admin(usr)] decided against ending the round."))
		else
			message_admins(span_adminnotice("[key_name_admin(usr)] decided against ending the round."))

	else if(href_list["simplemake"])
		if(!check_rights(R_SPAWN))
			return

		var/mob/M = locate(href_list["mob"])
		if(!ismob(M))
			to_chat(usr, "This can only be used on instances of type /mob.")
			return

		var/delmob = TRUE
		if(!isobserver(M))
			switch(alert(usr, "Delete old mob?","Message","Yes","No","Cancel"))
				if("Cancel")
					return
				if("No")
					delmob = FALSE

		log_admin("[key_name(usr)] has used rudimentary transformation on [key_name(M)]. Transforming to [href_list["simplemake"]].; deletemob=[delmob]")
		message_admins("<span class='adminnotice'>[key_name_admin(usr)] has used rudimentary transformation on [key_name_admin(M)]. Transforming to [href_list["simplemake"]].; deletemob=[delmob]</span>")
		switch(href_list["simplemake"])
			if("observer")
				M.change_mob_type( /mob/dead/observer , null, null, delmob )
			if("human")
				var/posttransformoutfit = usr.client.robust_dress_shop()
				if (!posttransformoutfit)
					return
				var/mob/living/carbon/human/newmob = M.change_mob_type( /mob/living/carbon/human , null, null, delmob )
				if(posttransformoutfit && istype(newmob))
					newmob.equipOutfit(posttransformoutfit)
			if("cat")
				M.change_mob_type( /mob/living/simple_animal/pet/cat , null, null, delmob )
			if("runtime")
				M.change_mob_type( /mob/living/simple_animal/pet/cat/Runtime , null, null, delmob )
			if("corgi")
				M.change_mob_type( /mob/living/simple_animal/pet/dog/corgi , null, null, delmob )
			if("ian")
				M.change_mob_type( /mob/living/simple_animal/pet/dog/corgi/Ian , null, null, delmob )
			if("pug")
				M.change_mob_type( /mob/living/simple_animal/pet/dog/pug , null, null, delmob )

	else if(href_list["boot2"])
		if(!check_rights(R_BAN))
			return
		var/mob/M = locate(href_list["boot2"])
		if(ismob(M))
			if(!check_if_greater_rights_than(M.client))
				to_chat(usr, span_danger("Error: They have more rights than you do."))
				return
			if(alert(usr, "Kick [key_name(M)]?", "Confirm", "Yes", "No") != "Yes")
				return
			if(!M)
				to_chat(usr, span_danger("Error: [M] no longer exists!"))
				return
			if(!M.client)
				to_chat(usr, span_danger("Error: [M] no longer has a client!"))
				return
			to_chat(M, span_danger("I have been kicked from the server by [usr.client.holder.fakekey ? "an Administrator" : "[usr.client.key]"]."))
			log_admin("[key_name(usr)] kicked [key_name(M)].")
			message_admins(span_adminnotice("[key_name_admin(usr)] kicked [key_name_admin(M)]."))
			qdel(M.client)

	else if(href_list["addmessage"])
		if(!check_rights(R_BAN))
			return
		var/target_key = href_list["addmessage"]
		create_message(type = "message", target_key = target_key)

	else if(href_list["addnote"])
		if(!check_rights(R_BAN))
			return
		var/target_key = href_list["addnote"]
		create_message(type = "note", target_key = target_key)

	else if(href_list["addwatch"])
		if(!check_rights(R_BAN))
			return
		var/target_key = href_list["addwatch"]
		create_message(type = "watchlist entry", target_key = target_key)

	else if(href_list["addmemo"])
		if(!check_rights(R_BAN))
			return
		create_message(type = "memo", browse = TRUE)

	else if(href_list["addmessageempty"])
		if(!check_rights(R_BAN))
			return
		create_message(type = "message")

	else if(href_list["addnoteempty"])
		if(!check_rights(R_BAN))
			return
		create_message(type = "note")

	else if(href_list["addwatchempty"])
		if(!check_rights(R_BAN))
			return
		create_message(type = "watchlist entry")

	else if(href_list["deletemessage"])
		if(!check_rights(R_BAN))
			return
		var/safety = alert(usr, "Delete message/note?",,"Yes","No");
		if (safety == "Yes")
			var/message_id = href_list["deletemessage"]
			delete_message(message_id)

	else if(href_list["deletemessageempty"])
		if(!check_rights(R_BAN))
			return
		var/safety = alert(usr, "Delete message/note?",,"Yes","No");
		if (safety == "Yes")
			var/message_id = href_list["deletemessageempty"]
			delete_message(message_id, browse = TRUE)

	else if(href_list["editmessage"])
		if(!check_rights(R_BAN))
			return
		var/message_id = href_list["editmessage"]
		edit_message(message_id)

	else if(href_list["editmessageempty"])
		if(!check_rights(R_BAN))
			return
		var/message_id = href_list["editmessageempty"]
		edit_message(message_id, browse = TRUE)

	else if(href_list["editmessageexpiry"])
		if(!check_rights(R_BAN))
			return
		var/message_id = href_list["editmessageexpiry"]
		edit_message_expiry(message_id)

	else if(href_list["editmessageexpiryempty"])
		if(!check_rights(R_BAN))
			return
		var/message_id = href_list["editmessageexpiryempty"]
		edit_message_expiry(message_id, browse = TRUE)

	else if(href_list["editmessageseverity"])
		if(!check_rights(R_BAN))
			return
		var/message_id = href_list["editmessageseverity"]
		edit_message_severity(message_id)

	else if(href_list["secretmessage"])
		if(!check_rights(R_BAN))
			return
		var/message_id = href_list["secretmessage"]
		toggle_message_secrecy(message_id)

	else if(href_list["searchmessages"])
		if(!check_rights(R_BAN))
			return
		var/target = href_list["searchmessages"]
		browse_messages(index = target)

	else if(href_list["nonalpha"])
		if(!check_rights(R_BAN))
			return
		var/target = href_list["nonalpha"]
		target = text2num(target)
		browse_messages(index = target)

	else if(href_list["showmessages"])
		if(!check_rights(R_BAN))
			return
		var/target = href_list["showmessages"]
		browse_messages(index = target)

	else if(href_list["showmemo"])
		if(!check_rights(R_BAN))
			return
		browse_messages("memo")

	else if(href_list["showwatch"])
		if(!check_rights(R_BAN))
			return
		log_admin("[key_name(usr)] viewed the watchlist.")
		browse_messages("watchlist entry")

	else if(href_list["showwatchfilter"])
		if(!check_rights(R_BAN))
			return
		log_admin("[key_name(usr)] viewed the watchlist.")
		browse_messages("watchlist entry", filter = TRUE)

	else if(href_list["showmessageckey"])
		if(!check_rights(R_BAN))
			return
		var/target = href_list["showmessageckey"]
		var/agegate = TRUE
		if (href_list["showall"])
			agegate = FALSE
		log_admin_view(GLOB.directory[target] || target, "had their notes viewed")
		browse_messages(target_ckey = target, agegate = agegate)

	else if(href_list["showmessageckeylinkless"])
		if(!check_rights(R_BAN))
			return
		var/target = href_list["showmessageckeylinkless"]
		log_admin_view(GLOB.directory[target] || target, "had their notes viewed")
		browse_messages(target_ckey = target, linkless = TRUE)

	else if(href_list["messageedits"])
		if(!check_rights(R_BAN))
			return
		log_admin("[key_name(usr)] viewed the edit history of note #[href_list["messageedits"]].")
		var/datum/DBQuery/query_get_message_edits = SSdbcore.NewQuery(
			"SELECT edits FROM [format_table_name("messages")] WHERE id = :message_id",
			list("message_id" = href_list["messageedits"])
		)
		if(!query_get_message_edits.warn_execute())
			qdel(query_get_message_edits)
			return
		if(query_get_message_edits.NextRow())
			var/edit_log = query_get_message_edits.item[1]
			if(!QDELETED(usr))
				var/datum/browser/browser = new(usr, "Note edits", "Note edits")
				browser.set_content(jointext(edit_log, ""))
				browser.open()
		qdel(query_get_message_edits)

	else if(href_list["mute"])
		if(!check_rights(R_BAN))
			return
		cmd_admin_mute(href_list["mute"], text2num(href_list["mute_type"]))

	else if(href_list["c_mode"])
		return HandleCMode()

	else if(href_list["f_secret"])
		return HandleFSecret()

	else if(href_list["c_mode2"])
		if(!check_rights(R_ADMIN|R_SERVER))
			return

		if (SSticker.HasRoundStarted())
			if (askuser(usr, "The game has already started. Would you like to save this as the default mode effective next round?", "Save mode", "Yes", "Cancel", Timeout = null) == 1)
				SSticker.save_mode(href_list["c_mode2"])
			HandleCMode()
			return
		GLOB.master_mode = href_list["c_mode2"]
		log_admin("[key_name(usr)] set the mode as [GLOB.master_mode].")
		message_admins(span_adminnotice("[key_name_admin(usr)] set the mode as [GLOB.master_mode]."))
		to_world(span_adminnotice("<b>The mode is now: [GLOB.master_mode]</b>"))
		Game() // updates the main game menu
		if (askuser(usr, "Would you like to save this as the default mode for the server?", "Save mode", "Yes", "No", Timeout = null) == 1)
			SSticker.save_mode(GLOB.master_mode)
		HandleCMode()

	else if(href_list["f_secret2"])
		if(!check_rights(R_ADMIN|R_SERVER))
			return

		if(SSticker.HasRoundStarted())
			return alert(usr, "The game has already started.", null, null, null, null)
		if(GLOB.master_mode != "secret")
			return alert(usr, "The game mode has to be secret!", null, null, null, null)
		GLOB.secret_force_mode = href_list["f_secret2"]
		log_admin("[key_name(usr)] set the forced secret mode as [GLOB.secret_force_mode].")
		message_admins(span_adminnotice("[key_name_admin(usr)] set the forced secret mode as [GLOB.secret_force_mode]."))
		Game() // updates the main game menu
		HandleFSecret()

	else if(href_list["corgione"])
		if(!check_rights(R_SPAWN))
			return

		var/mob/living/carbon/human/H = locate(href_list["corgione"])
		if(!istype(H))
			to_chat(usr, "This can only be used on instances of type /mob/living/carbon/human.")
			return

		log_admin("[key_name(usr)] attempting to corgize [key_name(H)].")
		message_admins(span_adminnotice("[key_name_admin(usr)] attempting to corgize [key_name_admin(H)]."))
		H.corgize()


	else if(href_list["forcespeech"])
		if(!check_rights(R_FUN))
			return

		var/mob/M = locate(href_list["forcespeech"])
		if(!ismob(M))
			to_chat(usr, "this can only be used on instances of type /mob.")

		var/speech = input(usr, "What will [key_name(M)] say?", "Force speech", "")// Don't need to sanitize, since it does that in say(), we also trust our admins.
		if(!speech)
			return
		M.say(speech, forced = "admin speech")
		speech = sanitize(speech) // Nah, we don't trust them
		log_admin("[key_name(usr)] forced [key_name(M)] to say: [speech]")
		message_admins(span_adminnotice("[key_name_admin(usr)] forced [key_name_admin(M)] to say: [speech]"))

	else if(href_list["sendtoprison"])
		if(!check_rights(R_BAN))
			return

		var/mob/M = locate(href_list["sendtoprison"])
		if(!ismob(M))
			to_chat(usr, "This can only be used on instances of type /mob.")
			return

		if(alert(usr, "Send [key_name(M)] to Prison?", "Message", "Yes", "No") != "Yes")
			return

		M.forceMove(pick(GLOB.prisonwarp))
		to_chat(M, span_adminnotice("I have been sent to Prison!"))

		log_admin("[key_name(usr)] has sent [key_name(M)] to Prison!")
		message_admins("[key_name_admin(usr)] has sent [key_name_admin(M)] to Prison!")

	else if(href_list["sendbacktolobby"])
		if(!check_rights(R_ADMIN))
			return

		var/mob/M = locate(href_list["sendbacktolobby"])

		if(alert(usr, "Send [key_name(M)] back to Lobby?", "Message", "Yes", "No") != "Yes")
			return
		var/living = isliving(M)
		if(living)
			if(alert(usr, "[key_name(M)] is a LIVING MOB. Are you sure you want to send him back?", "Message", "Yes", "No") != "Yes")
				return
		if(!M.client)
			to_chat(usr, span_warning("[M] doesn't seem to have an active client."))
			return
		if(living)
			var/mob/living/carbon/human/H = M
			if(!istype(H))
				to_chat(usr, span_warning("Only human living mobs can be sent back to the lobby."))
				return
			var/delete_character = FALSE
			if(alert(usr, "Would you like to also delete the living mob [key_name(M)]?", "Message", "Yes", "No") == "Yes")
				log_admin("[key_name(usr)] has chosen to delete the [M] mob while sending the client to lobby.")
				delete_character = TRUE
			H.admin_send_back_to_lobby(usr, delete_character)
		else
			message_admins(span_danger("[key_name_admin(usr)] sent [key_name_admin(M)] back to the lobby."))
			log_admin("[key_name(usr)] sent [key_name(M)] back to the lobby.")
			SSdroning.kill_droning(M.client)
			SSdroning.kill_loop(M.client)
			SSdroning.kill_rain(M.client)
			var/mob/dead/new_player/NP = new()
			NP.ckey = M.ckey
			qdel(M)


	else if(href_list["ssd_sendbacktolobby"])
		if(!check_rights(R_ADMIN))
			return

		var/mob/living/carbon/human/H = locate(href_list["ssd_sendbacktolobby"])
		if(!istype(H))
			to_chat(usr, span_warning("This can only be used on instances of type /mob/living/carbon/human."))
			return
		if(H.client || !H.last_logout_time)
			to_chat(usr, span_warning("[H] is no longer in a deep slumber."))
			return
		if(alert(usr, "Fartravel slumbering [key_name(H)] and delete their character?", "Message", "Yes", "No") != "Yes")
			return
		log_admin("[key_name(usr)] has fartraveled slumbering [key_name(H)] after [DisplayTimeText(world.time - H.last_logout_time, 1)] in a deep slumber.")
		message_admins(span_adminnotice("[key_name_admin(usr)] has fartraveled slumbering [key_name_admin(H)] after [DisplayTimeText(world.time - H.last_logout_time, 1)] in a deep slumber."))
		H.admin_send_back_to_lobby(usr, TRUE)

	else if(href_list["revive"])
		if(!check_rights(R_ADMIN))
			return

		var/mob/living/L = locate(href_list["revive"])
		if(!istype(L))
			to_chat(usr, "This can only be used on instances of type /mob/living.")
			return

		L.revive(full_heal = TRUE, admin_revive = TRUE)
		message_admins(span_danger("Admin [key_name_admin(usr)] healed / revived [key_name_admin(L)]!"))
		log_admin("[key_name(usr)] healed / Revived [key_name(L)].")

	else if(href_list["makeanimal"])
		if(!check_rights(R_SPAWN))
			return

		var/mob/M = locate(href_list["makeanimal"])
		if(isnewplayer(M))
			to_chat(usr, "This cannot be used on instances of type /mob/dead/new_player.")
			return

		usr.client.cmd_admin_animalize(M)

	else if(href_list["adminplayeropts"])
		var/mob/M = locate(href_list["adminplayeropts"])
		show_player_panel(M)

	else if(href_list["adminplayerobservefollow"])
		if(!isobserver(usr) && !check_rights(R_ADMIN))
			return

		usr.client?.admin_follow(locate(href_list["adminplayerobservefollow"]))

	else if(href_list["adminplayerobservecoodjump"])
		if(!isobserver(usr) && !check_rights(R_ADMIN))
			return

		var/x = text2num(href_list["X"])
		var/y = text2num(href_list["Y"])
		var/z = text2num(href_list["Z"])

		var/client/C = usr.client
		if(!isobserver(usr))
			C.admin_ghost()
		sleep(2)
		C.jumptocoord(x,y,z)

	else if(href_list["adminmoreinfo"])
		var/mob/M = locate(href_list["adminmoreinfo"]) in GLOB.mob_list
		if(!ismob(M))
			to_chat(usr, "This can only be used on instances of type /mob.")
			return
		log_admin_view(M, "had their admin info checked")

		var/location_description = ""
		var/special_role_description = ""
		var/health_description = ""
		var/gender_description = ""
		var/turf/T = get_turf(M)

		//Location
		if(isturf(T))
			if(isarea(T.loc))
				location_description = "([M.loc == T ? "at coordinates " : "in [M.loc] at coordinates "] [T.x], [T.y], [T.z] in area <b>[T.loc]</b>)"
			else
				location_description = "([M.loc == T ? "at coordinates " : "in [M.loc] at coordinates "] [T.x], [T.y], [T.z])"

		//Job + antagonist
		if(M.mind)
			special_role_description = "Role: <b>[M.mind.assigned_role]</b>; Antagonist: <font color='red'><b>[M.mind.special_role]</b></font>"
		else
			special_role_description = "Role: <i>Mind datum missing</i> Antagonist: <i>Mind datum missing</i>"

		//Health
		if(isliving(M))
			var/mob/living/L = M
			var/status
			switch (M.stat)
				if(CONSCIOUS)
					status = "Alive"
				if(SOFT_CRIT)
					status = "<font color='orange'><b>Dying</b></font>"
				if(UNCONSCIOUS)
					status = "<font color='orange'><b>[L.InCritical() ? "Unconscious and Dying" : "Unconscious"]</b></font>"
				if(DEAD)
					status = "<font color='red'><b>Dead</b></font>"
			health_description = "Status = [status]"
			health_description += "<BR>Oxy: [L.getOxyLoss()] - Tox: [L.getToxLoss()] - Fire: [L.getFireLoss()] - Brute: [L.getBruteLoss()] - Clone: [L.getCloneLoss()] - Brain: [L.getOrganLoss(ORGAN_SLOT_BRAIN)] - Stamina: [L.getStaminaLoss()]"
		else
			health_description = "This mob type has no health to speak of."

		//Gender
		switch(M.gender)
			if(MALE,FEMALE,PLURAL)
				gender_description = "[M.gender]"
			else
				gender_description = "<font color='red'><b>[M.gender]</b></font>"

		to_chat(src.owner, "<b>Info about [M.name]:</b> ")
		to_chat(src.owner, "Mob type = [M.type]; Gender = [gender_description] Damage = [health_description]")
		to_chat(src.owner, "Name = <b>[M.name]</b>; Real_name = [M.real_name]; Mind_name = [M.mind?"[M.mind.name]":""]; Key = <b>[M.key]</b>;")
		to_chat(src.owner, "Location = [location_description];")
		to_chat(src.owner, "[special_role_description]")
		to_chat(src.owner, ADMIN_FULLMONTY_NONAME(M))

	else if(href_list["addjobslot"])
		if(!check_rights(R_ADMIN))
			return

		var/Add = href_list["addjobslot"]
		log_admin("[key_name(usr)] added a [Add] job slot.")

		for(var/datum/job/job in SSjob.occupations)
			if(job.title == Add)
				job.total_positions += 1
				job.spawn_positions = job.total_positions
				if(job.uses_storyteller_slot_caps())
					job.admin_slot_override = TRUE
				break

		src.manage_free_slots()


	else if(href_list["customjobslot"])
		if(!check_rights(R_ADMIN))
			return

		var/Add = href_list["customjobslot"]
		log_admin("[key_name(usr)] is setting custom [Add] job slots.")

		for(var/datum/job/job in SSjob.occupations)
			if(job.title == Add)
				var/newtime = null
				newtime = input(usr, "How many jebs do you want?", "Add wanted posters", "[newtime]") as num|null
				if(!newtime)
					to_chat(src.owner, "Setting to amount of positions filled for the job")
					job.total_positions = job.current_positions
					job.spawn_positions = job.total_positions
					if(job.uses_storyteller_slot_caps())
						job.admin_slot_override = TRUE
					break
				job.total_positions = newtime
				job.spawn_positions = newtime
				if(job.uses_storyteller_slot_caps())
					job.admin_slot_override = TRUE

		src.manage_free_slots()

	else if(href_list["removejobslot"])
		if(!check_rights(R_ADMIN))
			return

		var/Remove = href_list["removejobslot"]
		log_admin("[key_name(usr)] removed a [Remove] job slot.")

		for(var/datum/job/job in SSjob.occupations)
			if(job.title == Remove && job.total_positions - job.current_positions > 0)
				job.total_positions -= 1
				job.spawn_positions = job.total_positions
				if(job.uses_storyteller_slot_caps())
					job.admin_slot_override = TRUE
				break

		src.manage_free_slots()

	else if(href_list["unlimitjobslot"])
		if(!check_rights(R_ADMIN))
			return

		var/Unlimit = href_list["unlimitjobslot"]
		log_admin("[key_name(usr)] made [Unlimit] job slots unlimited.")

		for(var/datum/job/job in SSjob.occupations)
			if(job.title == Unlimit)
				job.total_positions = -1
				job.spawn_positions = -1
				if(job.uses_storyteller_slot_caps())
					job.admin_slot_override = TRUE
				break

		src.manage_free_slots()

	else if(href_list["limitjobslot"])
		if(!check_rights(R_ADMIN))
			return

		var/Limit = href_list["limitjobslot"]
		log_admin("[key_name(usr)] limited [Limit] job slots to the filled amount.")

		for(var/datum/job/job in SSjob.occupations)
			if(job.title == Limit)
				job.total_positions = job.current_positions
				job.spawn_positions = job.total_positions
				if(job.uses_storyteller_slot_caps())
					job.admin_slot_override = TRUE
				break

		src.manage_free_slots()

	else if(href_list["setsubclassslot"])
		if(!check_rights(R_ADMIN))
			return

		var/datum/advclass/subclass = locate(href_list["setsubclassslot"])
		if(!istype(subclass))
			return

		var/new_max = input(usr, "Maximum slots for [subclass.name] ([subclass.total_slots_occupied] currently filled). -1 for unlimited.", "Set subclass slots", subclass.maximum_possible_slots) as num|null
		if(isnull(new_max))
			return
		new_max = round(new_max)
		if(new_max < -1)
			new_max = -1
		log_admin("[key_name(usr)] set the slots for subclass [subclass.name] from [subclass.maximum_possible_slots] to [new_max].")
		message_admins("[key_name_admin(usr)] set the slots for subclass [subclass.name] from [subclass.maximum_possible_slots] to [new_max].")
		subclass.maximum_possible_slots = new_max

		src.manage_free_slots()

	else if(href_list["unlimitsubclassslot"])
		if(!check_rights(R_ADMIN))
			return

		var/datum/advclass/subclass = locate(href_list["unlimitsubclassslot"])
		if(!istype(subclass))
			return

		log_admin("[key_name(usr)] made subclass [subclass.name] unlimited.")
		message_admins("[key_name_admin(usr)] made subclass [subclass.name] unlimited.")
		subclass.maximum_possible_slots = -1

		src.manage_free_slots()

	else if(href_list["adminsmite"])
		if(!check_rights(R_BAN|R_FUN))
			return

		var/mob/living/carbon/human/H = locate(href_list["adminsmite"]) in GLOB.mob_list
		if(!H || !istype(H))
			to_chat(usr, "This can only be used on instances of type /mob/living/carbon/human")
			return

		usr.client.smite(H)
/*
	else if(href_list["CentComReply"])
		if(!check_rights(R_ADMIN))
			return

		var/mob/M = locate(href_list["CentComReply"])
		usr.client.admin_headset_message(M, RADIO_CHANNEL_CENTCOM)

	else if(href_list["SyndicateReply"])
		if(!check_rights(R_ADMIN))
			return

		var/mob/M = locate(href_list["SyndicateReply"])
		usr.client.admin_headset_message(M, RADIO_CHANNEL_SYNDICATE)

	else if(href_list["HeadsetMessage"])
		if(!check_rights(R_ADMIN))
			return

		var/mob/M = locate(href_list["HeadsetMessage"])
		usr.client.admin_headset_message(M)
*/
	else if(href_list["jumpto"])
		if(!isobserver(usr) && !check_rights(R_ADMIN))
			return

		var/mob/M = locate(href_list["jumpto"])
		usr.client.jumptomob(M)

	else if(href_list["getmob"])
		if(!check_rights(R_ADMIN))
			return

		if(alert(usr, "Confirm?", "Message", "Yes", "No") != "Yes")
			return
		var/mob/M = locate(href_list["getmob"])
		usr.client.Getmob(M)

	else if(href_list["increase_skill"] || href_list["decrease_skill"])
		if(!check_rights(R_ADMIN))
			return
		var/up = !!href_list["increase_skill"]
		var/mob/M = locate(href_list[up ? "increase_skill" : "decrease_skill"])
		var/skill_path = text2path(href_list["skill"])
		var/datum/skill/skill = GetSkillRef(skill_path)
		if(!M || !skill)
			return
		var/old = M.get_skill_level(skill_path)
		M.adjust_skillrank(skill_path, up ? 1 : -1)
		var/cur = M.get_skill_level(skill_path)
		message_admins(span_danger("Admin [key_name_admin(usr)] [up ? "increased" : "decreased"] [key_name_admin(M)]'s [skill.name] from [skill_to_string(old)] to [skill_to_string(cur)]"))
		M.log_message("had [skill.name] [up ? "raised" : "lowered"] from [skill_to_string(old)] ([old]) to [skill_to_string(cur)] ([cur]) by [key_name(usr)] via the player panel", LOG_ADMIN)
		show_player_panel_next(M, "skills")

	else if(href_list["set_skill"])
		if(!check_rights(R_ADMIN))
			return
		var/mob/M = locate(href_list["set_skill"])
		var/skill_path = text2path(href_list["skill"])
		var/datum/skill/skill = GetSkillRef(skill_path)
		var/current_level = M.get_skill_level(skill_path)
		var/new_level = input(usr, "Set [skill.name] to (0-6):", "Set Skill", current_level) as num|null
		if(new_level != null && M)
			new_level = clamp(new_level, 0, 6)
			var/difference = new_level - current_level
			if(difference != 0)
				M.adjust_skillrank(skill_path, difference, TRUE)
				var/cur = M.get_skill_level(skill_path)
				message_admins(span_danger("Admin [key_name_admin(usr)] set [key_name_admin(M)]'s [skill.name] to [skill_to_string(cur)] (was [skill_to_string(current_level)])"))
				M.log_message("had [skill.name] set from [skill_to_string(current_level)] ([current_level]) to [skill_to_string(cur)] ([cur]) by [key_name(usr)] via the player panel", LOG_ADMIN)
			show_player_panel_next(M, "skills")

	else if(href_list["add_language"] || href_list["remove_language"])
		if(!check_rights(R_ADMIN))
			return
		var/add = !!href_list["add_language"]
		var/mob/M = locate(href_list[add ? "add_language" : "remove_language"])
		var/datum/language/lang = text2path(href_list["language"])
		if(!M || !lang)
			return
		if(add)
			M.grant_language(lang)
		else
			M.remove_language(lang)
		message_admins(span_danger("Admin [key_name_admin(usr)] [add ? "granted" : "removed"] [initial(lang.name)] [add ? "to" : "from"] [key_name_admin(M)]"))
		M.log_message("had the [initial(lang.name)] language [add ? "granted" : "removed"] by [key_name(usr)] via the player panel", LOG_ADMIN)
		show_player_panel_next(M, "languages")

	else if(href_list["add_stat"] || href_list["lower_stat"])
		if(!check_rights(R_ADMIN))
			return
		var/up = !!href_list["add_stat"]
		var/mob/living/M = locate(href_list[up ? "add_stat" : "lower_stat"])
		var/statkey = href_list["stat"]
		if(!isliving(M) || !(statkey in MOBSTATS))
			return
		var/old = M.get_stat(statkey)
		M.change_stat(statkey, up ? 1 : -1)
		var/cur = M.get_stat(statkey)
		message_admins(span_danger("Admin [key_name_admin(usr)] [up ? "raised" : "lowered"] [key_name_admin(M)]'s [statkey] from [old] to [cur]"))
		M.log_message("had [statkey] [up ? "raised" : "lowered"] from [old] to [cur] by [key_name(usr)] via the player panel", LOG_ADMIN)
		show_player_panel_next(M, "stats")

	else if(href_list["set_stat"])
		if(!check_rights(R_ADMIN))
			return
		var/mob/living/M = locate(href_list["set_stat"])
		var/statkey = href_list["stat"]
		var/current_value = M.get_stat(statkey)
		var/new_value = input(usr, "Set [statkey] to:", "Set Stat", current_value) as num|null
		if(new_value != null && M)
			new_value = clamp(round(new_value), 1, 20)
			var/difference = new_value - current_value
			if(difference != 0)
				M.change_stat(statkey, difference)
				var/cur = M.get_stat(statkey)
				message_admins(span_danger("Admin [key_name_admin(usr)] set [key_name_admin(M)]'s [statkey] to [cur] (was [current_value])"))
				M.log_message("had [statkey] set from [current_value] to [cur] by [key_name(usr)] via the player panel", LOG_ADMIN)
			show_player_panel_next(M, "stats")

	else if(href_list["set_patron"])
		if(!check_rights(R_ADMIN))
			return
		var/mob/living/M = locate(href_list["set_patron"])
		if(!isliving(M))
			to_chat(usr, span_warning("Target must be a living mob."))
			return
		var/patron_type = text2path(href_list["patron"])
		if(!patron_type)
			return

		// For divine spellcasters (those with devotion), we need to handle spells specially
		var/is_divine_caster = FALSE
		if(ishuman(M))
			var/mob/living/carbon/human/H = M
			if(H.devotion)
				is_divine_caster = TRUE

		var/old = M.patron ? M.patron.name : "none"
		// Remove old patron bonuses/spells
		if(M.patron)
			M.patron.on_loss(M)

			// For divine casters, remove devotion spells from old patron
			if(is_divine_caster && ishuman(M))
				var/mob/living/carbon/human/H = M
				if(H.devotion && M.patron.miracles)
					for(var/spell_type in M.patron.miracles)
						if(H.mind?.has_spell(spell_type))
							H.mind.RemoveSpell(spell_type)

		// Set new patron
		M.set_patron(patron_type)

		// For divine casters, grant new patron's devotion spells
		if(is_divine_caster && ishuman(M))
			var/mob/living/carbon/human/H = M
			if(H.devotion)
				// Reinitialize devotion with new patron
				H.devotion.patron = M.patron
				// Update the level to trigger spell granting
				H.devotion.try_add_spells(silent = FALSE)

		message_admins(span_danger("Admin [key_name_admin(usr)] changed [key_name_admin(M)]'s patron to [initial(M.patron.name)]"))
		M.log_message("had their patron changed from [old] to [M.patron?.name] by [key_name(usr)] via the player panel", LOG_ADMIN)
		show_player_panel_next(M, "patron")

	else if(href_list["sendmob"])
		if(!check_rights(R_ADMIN))
			return

		var/mob/M = locate(href_list["sendmob"])
		usr.client.sendmob(M)

	else if(href_list["narrateto"])
		if(!check_rights(R_ADMIN))
			return

		var/mob/M = locate(href_list["narrateto"])
		usr.client.cmd_admin_direct_narrate(M)

	else if(href_list["subtlemessage"])
		if(!check_rights(R_ADMIN))
			return

		var/mob/M = locate(href_list["subtlemessage"])
		usr.client.cmd_admin_subtle_message(M)

	else if(href_list["individuallog"])
		if(!check_rights(R_BAN))
			return

		var/mob/M = locate(href_list["individuallog"]) in GLOB.mob_list
		if(!ismob(M))
			to_chat(usr, "This can only be used on instances of type /mob.")
			return

		log_admin_view(M, "had their individual logs viewed")
		if(text2num(href_list["log_type"]) == INDIVIDUAL_SUBTLE_LOG)
			log_admin_view(M, "had their subtle logs viewed", TRUE)
		show_individual_logging_panel(M, href_list["log_src"], href_list["log_type"])
	else if(href_list["examine_player"])
		if(!check_rights(R_ADMIN))
			return

		var/mob/living/target = locate(href_list["examine_player"]) in GLOB.mob_list
		if(!isliving(target))
			return

		log_admin_view(target, "had their flavor text panel opened")
		var/datum/examine_panel/mob_examine_panel = new(target)
		mob_examine_panel.viewing = usr
		mob_examine_panel.ui_interact(usr)
	else if(href_list["languagemenu"])
		if(!check_rights(R_ADMIN))
			return

		var/mob/M = locate(href_list["languagemenu"]) in GLOB.mob_list
		if(!ismob(M))
			to_chat(usr, "This can only be used on instances of type /mob.")
			return
		var/datum/language_holder/H = M.get_language_holder()
		H.open_language_menu(usr)

	else if(href_list["traitor"])
		if(!check_rights(R_BAN))
			return

		if(!SSticker.HasRoundStarted())
			alert(usr, "The game hasn't started yet!")
			return

		var/mob/M = locate(href_list["traitor"])
		if(!ismob(M))
			var/datum/mind/D = M
			if(!istype(D))
				to_chat(usr, "This can only be used on instances of type /mob and /mind")
				return
			else
				D.traitor_panel()
		else
			show_traitor_panel(M)

	else if(href_list["initmind"])
		if(!check_rights(R_ADMIN))
			return
		var/mob/M = locate(href_list["initmind"])
		if(!ismob(M) || M.mind)
			to_chat(usr, "This can only be used on instances on mindless mobs")
			return
		M.mind_initialize()
		message_admins(span_danger("[key_name_admin(usr)] initialized a mind for [key_name_admin(M)]."))
		M.log_message("had a mind initialized by [key_name(usr)]", LOG_ADMIN)

	else if(href_list["create_object"])
		if(!check_rights(R_SPAWN))
			return
		return create_object(usr)

	else if(href_list["quick_create_object"])
		if(!check_rights(R_SPAWN))
			return
		return quick_create_object(usr)

	else if(href_list["create_turf"])
		if(!check_rights(R_SPAWN))
			return
		return create_turf(usr)

	else if(href_list["create_mob"])
		if(!check_rights(R_SPAWN))
			return
		return create_mob(usr)

	else if(href_list["dupe_marked_datum"])
		if(!check_rights(R_SPAWN))
			return
		log_admin("[key_name(usr)] duplicated the marked datum [marked_datum] ([marked_datum?.type]) at [AREACOORD(usr)].")
		return DuplicateObject(marked_datum, perfectcopy=1, newloc=get_turf(usr))

	else if(href_list["object_list"])			//this is the laggiest thing ever
		if(!check_rights(R_SPAWN))
			return

		var/atom/loc = usr.loc

		var/dirty_paths
		if (istext(href_list["object_list"]))
			dirty_paths = list(href_list["object_list"])
		else if (istype(href_list["object_list"], /list))
			dirty_paths = href_list["object_list"]

		var/paths = list()

		for(var/dirty_path in dirty_paths)
			var/path = text2path(dirty_path)
			if(!path)
				continue
			else if(!ispath(path, /obj) && !ispath(path, /turf) && !ispath(path, /mob))
				continue
			paths += path

		if(!paths)
			alert(usr, "The path list you sent is empty.")
			return
		if(length(paths) > 5)
			alert(usr, "Select fewer object types, (max 5).")
			return

		var/list/offset = splittext(href_list["offset"],",")
		var/number = CLAMP(text2num(href_list["object_count"]), 1, ADMIN_SPAWN_CAP)
		var/X = offset.len > 0 ? text2num(offset[1]) : 0
		var/Y = offset.len > 1 ? text2num(offset[2]) : 0
		var/Z = offset.len > 2 ? text2num(offset[3]) : 0
		var/obj_dir = text2num(href_list["object_dir"])
		if(obj_dir && !(obj_dir in list(1,2,4,8,5,6,9,10)))
			obj_dir = null
		var/obj_name = sanitize(href_list["object_name"])
		var/quality_raw = href_list["object_quality"]
		var/obj_quality = null
		var/obj_quality_set = FALSE
		if(length(quality_raw))
			obj_quality = text2num(quality_raw)
			if(!isnull(obj_quality) && obj_quality >= ITEM_QUALITY_RUINED && obj_quality <= ITEM_QUALITY_MASTERWORK)
				obj_quality_set = TRUE
			else
				obj_quality = null


		var/atom/target //Where the object will be spawned
		var/where = href_list["object_where"]
		if (!( where in list("onfloor","frompod","inhand","inmarked") ))
			where = "onfloor"

		var/faction_override
		var/faction_preset = href_list["faction_preset"]
		if(faction_preset == "__custom__")
			var/custom = trim(href_list["faction_custom"])
			if(length(custom))
				faction_override = sanitize(custom)
		else if(length(faction_preset))
			faction_override = faction_preset


		switch(where)
			if("inhand")
				if (!iscarbon(usr))
					to_chat(usr, "Can only spawn in hand when you're a carbon mob or cyborg.")
					where = "onfloor"
				target = usr

			if("onfloor", "frompod")
				switch(href_list["offset_type"])
					if ("absolute")
						target = locate(0 + X,0 + Y,0 + Z)
					if ("relative")
						target = locate(loc.x + X,loc.y + Y,loc.z + Z)
			if("inmarked")
				if(!marked_datum)
					to_chat(usr, "You don't have any object marked. Abandoning spawn.")
					return
				else if(!istype(marked_datum, /atom))
					to_chat(usr, "The object you have marked cannot be used as a target. Target must be of type /atom. Abandoning spawn.")
					return
				else
					target = marked_datum

		var/obj/structure/closet/supplypod/centcompod/pod

		if(target)
			if(where == "frompod")
				pod = new()

			for (var/path in paths)
				for (var/i = 0; i < number; i++)
					if(path in typesof(/turf))
						var/turf/O = target
						var/turf/N = O.ChangeTurf(path)
						if(N && obj_name)
							N.name = obj_name
					else
						var/atom/O
						if(where == "frompod")
							O = new path(pod)
						else
							O = new path(target)

						if(!QDELETED(O))
							O.flags_1 |= ADMIN_SPAWNED_1 | ANTAGOOC_ACCESS_1
							if(obj_dir)
								O.setDir(obj_dir)
							if(obj_quality_set && istype(O, /obj/item))
								var/obj/item/spawned_item = O
								if(istype(spawned_item, /obj/item/ingot))
									var/obj/item/ingot/ING = spawned_item
									ING.apply_smelt_quality(obj_quality)
								else if(spawned_item.has_item_quality)
									spawned_item.apply_quality(null, null, obj_quality)
							if(obj_name)
								O.name = obj_name
								if(ismob(O))
									var/mob/M = O
									M.real_name = obj_name
							if(href_list["disable_ai"] && ismob(O))
								var/mob/spawned_mob = O
								ADD_TRAIT(spawned_mob, TRAIT_AI_DISABLED, ADMIN_TRAIT)
								if(spawned_mob.ai_controller)
									QDEL_NULL(spawned_mob.ai_controller)
							if(faction_override && ismob(O))
								var/mob/spawned_mob = O
								spawned_mob.faction = list(faction_override)
							if((href_list["dust_on_death"] || href_list["dust_leave_head"] || href_list["dust_delete_gear"]) && isliving(O))
								var/mob/living/living_mob = O
								ADD_TRAIT(living_mob, TRAIT_DUSTABLE, TRAIT_GENERIC)
								if(href_list["dust_leave_head"])
									ADD_TRAIT(living_mob, TRAIT_DUST_LEAVE_HEAD, TRAIT_GENERIC)
								if(href_list["dust_delete_gear"])
									ADD_TRAIT(living_mob, TRAIT_DUST_DELETE_GEAR, TRAIT_GENERIC)
							if(ishuman(O))
								var/mob/living/carbon/human/spawned_human = O
								spawned_human.taints_loot = !!href_list["taints_loot"]
								if(!spawned_human.taints_loot)
									for(var/obj/item/I in spawned_human.get_equipped_items(TRUE) + spawned_human.held_items)
										I.unmark_as_looted()
							if(where == "inhand" && isliving(usr) && isitem(O))
								var/mob/living/L = usr
								var/obj/item/I = O
								L.put_in_hands(I)

		if(pod)
			new /obj/effect/DPtarget(target, pod)

		var/faction_suffix = faction_override ? " with faction [faction_override]" : ""
		if (number == 1)
			log_admin("[key_name(usr)] created a [english_list(paths)][faction_suffix]")
			spawn_message_admins("[key_name_admin(usr)] created a [english_list(paths)][faction_suffix]")
		else
			log_admin("[key_name(usr)] created [number]ea [english_list(paths)][faction_suffix]")
			spawn_message_admins("[key_name_admin(usr)] created [number]ea [english_list(paths)][faction_suffix]")
		return

	else if(href_list["secrets"])
		Secrets_topic(href_list["secrets"],href_list)

	else if(href_list["check_antagonist"])
		if(!check_rights(R_BAN))
			return
		usr.client.check_antagonists()

	else if(href_list["kick_all_from_lobby"])
		if(!check_rights(R_BAN))
			return
		if(SSticker.IsRoundInProgress())
			var/afkonly = text2num(href_list["afkonly"])
			if(alert(usr, "Are you sure you want to kick all [afkonly ? "AFK" : ""] clients from the lobby??","Message","Yes","Cancel") != "Yes")
				to_chat(usr, "Kick clients from lobby aborted")
				return
			var/list/listkicked = kick_clients_in_lobby(span_danger("I was kicked from the lobby by [usr.client.holder.fakekey ? "an Administrator" : "[usr.client.key]"]."), afkonly)

			var/strkicked = ""
			for(var/name in listkicked)
				strkicked += "[name], "
			message_admins("[key_name_admin(usr)] has kicked [afkonly ? "all AFK" : "all"] clients from the lobby. [length(listkicked)] clients kicked: [strkicked ? strkicked : "--"]")
			log_admin("[key_name(usr)] has kicked [afkonly ? "all AFK" : "all"] clients from the lobby. [length(listkicked)] clients kicked: [strkicked ? strkicked : "--"]")
		else
			to_chat(usr, "You may only use this when the game is running.")

	else if(href_list["create_outfit_finalize"])
		if(!check_rights(R_ADMIN))
			return
		create_outfit_finalize(usr,href_list)
	else if(href_list["load_outfit"])
		if(!check_rights(R_ADMIN))
			return
		load_outfit(usr)
	else if(href_list["create_outfit_menu"])
		if(!check_rights(R_ADMIN))
			return
		create_outfit(usr)
	else if(href_list["delete_outfit"])
		if(!check_rights(R_ADMIN))
			return
		var/datum/outfit/O = locate(href_list["chosen_outfit"]) in GLOB.custom_outfits
		delete_outfit(usr,O)
	else if(href_list["save_outfit"])
		if(!check_rights(R_ADMIN))
			return
		var/datum/outfit/O = locate(href_list["chosen_outfit"]) in GLOB.custom_outfits
		save_outfit(usr,O)

	else if(href_list["viewruntime"])
		var/datum/error_viewer/error_viewer = locate(href_list["viewruntime"])
		if(!istype(error_viewer))
			to_chat(usr, span_warning("That runtime viewer no longer exists."))
			return

		if(href_list["viewruntime_backto"])
			error_viewer.show_to(owner, locate(href_list["viewruntime_backto"]), href_list["viewruntime_linear"])
		else
			error_viewer.show_to(owner, null, href_list["viewruntime_linear"])

	else if(href_list["showrelatedacc"])
		if(!check_rights(R_ADMIN))
			return
		var/client/C = locate(href_list["client"]) in GLOB.clients
		if(!C)
			return
		log_admin_view(C, "had their related accounts by [uppertext(href_list["showrelatedacc"])] viewed")
		var/thing_to_check
		if(href_list["showrelatedacc"] == "cid")
			thing_to_check = C.related_accounts_cid
		else
			thing_to_check = C.related_accounts_ip
		thing_to_check = splittext(thing_to_check, ", ")


		var/list/dat = list("Related accounts by [uppertext(href_list["showrelatedacc"])]:")
		dat += thing_to_check

		usr << browse(dat.Join("<br>"), "window=related_[C];size=420x300")

	else if(href_list["modantagrep"])
		if(!check_rights(R_ADMIN))
			return

		var/mob/M = locate(href_list["mob"]) in GLOB.mob_list
		var/client/C = M.client
		usr.client.cmd_admin_mod_antag_rep(C, href_list["modantagrep"])
		show_player_panel(M)

	else if(href_list["modtriumphs"])
		if(!check_rights(R_BAN))
			return
		var/mob/M = locate(href_list["mob"]) in GLOB.mob_list
		usr.client.cmd_admin_mod_triumphs(M, href_list["modtriumphs"])
		show_player_panel(M)

	else if(href_list["modpq"])
		if(!check_rights(R_BAN))
			return
		var/mob/M = locate(href_list["mob"]) in GLOB.mob_list
		usr.client.cmd_admin_mod_pq(M, href_list["modpq"])
		show_player_panel(M)

	else if(href_list["slowquery"])
		if(!check_rights(R_ADMIN))
			return
		var/answer = href_list["slowquery"]
		if(answer == "yes")
			log_query_debug("[usr.key] | Reported a server hang")
			if(alert(usr, "Had you just press any admin buttons?", "Query server hang report", "Yes", "No") == "Yes")
				var/response = input(usr,"What were you just doing?","Query server hang report") as null|text
				if(response)
					log_query_debug("[usr.key] | [response]")
		else if(answer == "no")
			log_query_debug("[usr.key] | Reported no server hang")

	else if(href_list["rebootworld"])
		if(!check_rights(R_ADMIN))
			return
		var/confirm = alert(usr, "Are you sure you want to reboot the server?", "Confirm Reboot", "Yes", "No")
		if(confirm == "No")
			return
		if(confirm == "Yes")
			restart()

	else if(href_list["check_teams"])
		if(!check_rights(R_ADMIN))
			return
		check_teams()

	else if(href_list["team_command"])
		if(!check_rights(R_ADMIN))
			return
		switch(href_list["team_command"])
			if("create_team")
				admin_create_team(usr)
			if("rename_team")
				var/datum/team/T = locate(href_list["team"]) in GLOB.antagonist_teams
				if(T)
					T.admin_rename(usr)
			if("communicate")
				var/datum/team/T = locate(href_list["team"]) in GLOB.antagonist_teams
				if(T)
					T.admin_communicate(usr)
			if("delete_team")
				var/datum/team/T = locate(href_list["team"]) in GLOB.antagonist_teams
				if(T)
					T.admin_delete(usr)
			if("add_objective")
				var/datum/team/T = locate(href_list["team"]) in GLOB.antagonist_teams
				if(T)
					T.admin_add_objective(usr)
			if("remove_objective")
				var/datum/team/T = locate(href_list["team"]) in GLOB.antagonist_teams
				if(!T)
					return
				var/datum/objective/O = locate(href_list["tobjective"]) in T.objectives
				if(O)
					T.admin_remove_objective(usr,O)
			if("add_member")
				var/datum/team/T = locate(href_list["team"]) in GLOB.antagonist_teams
				if(T)
					T.admin_add_member(usr)
			if("remove_member")
				var/datum/team/T = locate(href_list["team"]) in GLOB.antagonist_teams
				if(!T)
					return
				var/datum/mind/M = locate(href_list["tmember"]) in T.members
				if(M)
					T.admin_remove_member(usr,M)
		check_teams()

	else if(href_list["editpq"])
		if(!check_rights(R_BAN))
			return
		var/mob/M = locate(href_list["mob"]) in GLOB.mob_list
		var/client/mob_client = M.client
		var/amt2change = input(usr, "How much to modify the PQ by? (20 to -20, or 0 to just add a note)") as null|num
		if(!check_rights(R_BAN,0))
			amt2change = CLAMP(amt2change, -20, 20)
		var/raisin = stripped_input(usr, "State a short reason for this change", "Game Master", "", null)
		if((!isnull(amt2change) && amt2change != 0) && !raisin)
			return
		adjust_playerquality(amt2change, mob_client.ckey, usr.ckey, raisin)
		for(var/client/C in GLOB.clients) // I hate this, but I'm not refactoring the cancer above this point.
			if(LOWER_TEXT(C.key) == LOWER_TEXT(mob_client.ckey))
				to_chat(C, "<span class=\"admin\"><span class=\"prefix\">ADMIN LOG:</span> <span class=\"message linkify\">Your PQ has been adjusted by [amt2change] by [usr.key] for reason: [raisin]</span></span>")
				return
	else if(href_list["showpq"])
		if(!check_rights(R_BAN))
			return
		var/mob/M = locate(href_list["mob"]) in GLOB.mob_list
		var/client/mob_client = M.client
		check_pq_menu(mob_client.key)

	else if(href_list["edittriumphs"])
		if(!check_rights(R_BAN))
			return
		var/mob/M = (locate(href_list["mob"]) in GLOB.mob_list)
		if(!M?.key)
			alert(usr, "[M] does not have a key.")
			return

		var/amt2change = input(usr, "How much to modify the Triumphs by? (100 to -100)") as null|num
		amt2change = clamp(amt2change, -100, 100)
		var/raisin = stripped_input(usr, "State a short reason for this change", "Game Master", null, null)
		if(!amt2change || !raisin)
			return
		M.adjust_triumphs(amt2change, FALSE, "Edit Triumphs (Game Master panel) by [usr.key]: [raisin]")
		message_admins("[usr.key] adjusted [M.key]'s triumphs by [amt2change] with [!raisin ? "no reason given" : "reason: [raisin]"].")
		log_admin("[usr.key] adjusted [M.key]'s triumphs by [amt2change] with [!raisin ? "no reason given" : "reason: [raisin]"].")

	else if(href_list["newbankey"])
		var/player_key = href_list["newbankey"]
		var/player_ip = href_list["newbanip"]
		var/player_cid = href_list["newbancid"]
		ban_panel(player_key, player_ip, player_cid)

	else if(href_list["intervaltype"]) //check for ban panel, intervaltype is used as it's the only value which will always be present
		if(href_list["roleban_delimiter"])
			ban_parse_href(href_list)
		else
			ban_parse_href(href_list, TRUE)

	else if(href_list["searchunbankey"] || href_list["searchunbanadminkey"] || href_list["searchunbanip"] || href_list["searchunbancid"])
		var/player_key = href_list["searchunbankey"]
		var/admin_key = href_list["searchunbanadminkey"]
		var/player_ip = href_list["searchunbanip"]
		var/player_cid = href_list["searchunbancid"]
		log_admin("[key_name(usr)] searched bans for key \"[player_key]\", admin \"[admin_key]\", IP \"[player_ip]\", CID \"[player_cid]\".")
		unban_panel(player_key, admin_key, player_ip, player_cid)

	else if(href_list["unbanpagecount"])
		var/page = href_list["unbanpagecount"]
		var/player_key = href_list["unbankey"]
		var/admin_key = href_list["unbanadminkey"]
		var/player_ip = href_list["unbanip"]
		var/player_cid = href_list["unbancid"]
		unban_panel(player_key, admin_key, player_ip, player_cid, page)

	else if(href_list["editbanid"])
		var/edit_id = href_list["editbanid"]
		var/player_key = href_list["editbankey"]
		var/player_ip = href_list["editbanip"]
		var/player_cid = href_list["editbancid"]
		var/role = href_list["editbanrole"]
		var/duration = href_list["editbanduration"]
		var/applies_to_admins = text2num(href_list["editbanadmins"])
		var/reason = url_decode(href_list["editbanreason"])
		var/page = href_list["editbanpage"]
		var/admin_key = href_list["editbanadminkey"]
		ban_panel(player_key, player_ip, player_cid, role, duration, applies_to_admins, reason, edit_id, page, admin_key)

	else if(href_list["unbanid"])
		var/ban_id = href_list["unbanid"]
		var/player_key = href_list["unbankey"]
		var/player_ip = href_list["unbanip"]
		var/player_cid = href_list["unbancid"]
		var/role = href_list["unbanrole"]
		var/page = href_list["unbanpage"]
		var/admin_key = href_list["unbanadminkey"]
		unban(ban_id, player_key, player_ip, player_cid, role, page, admin_key)

	else if(href_list["unbanlog"])
		var/ban_id = href_list["unbanlog"]
		ban_log(ban_id)

	else if(href_list["beakerpanel"])
		beaker_panel_act(href_list)

	else if(href_list["reloadpolls"])
		if(!check_rights(R_POLL))
			return
		GLOB.polls.Cut()
		GLOB.poll_options.Cut()
		load_poll_data()
		poll_list_panel()

	else if(href_list["newpoll"])
		if(!check_rights(R_POLL))
			return
		poll_management_panel()

	else if(href_list["editpoll"])
		if(!check_rights(R_POLL))
			return
		var/datum/poll_question/poll = locate(href_list["editpoll"]) in GLOB.polls
		poll_management_panel(poll)

	else if(href_list["resultspoll"])
		var/datum/poll_question/poll = locate(href_list["resultspoll"]) in GLOB.polls
		var/start_index = text2num(href_list["startat"]) || 0
		poll_results_panel(poll, start_index)

	else if(href_list["deletepoll"])
		if(!check_rights(R_POLL))
			return
		var/datum/poll_question/poll = locate(href_list["deletepoll"]) in GLOB.polls
		poll.delete_poll()
		poll_list_panel()

	else if(href_list["initializepoll"])
		if(!check_rights(R_POLL))
			return
		poll_parse_href(href_list)

	else if(href_list["submitpoll"])
		if(!check_rights(R_POLL))
			return
		var/datum/poll_question/poll = locate(href_list["submitpoll"]) in GLOB.polls
		poll_parse_href(href_list, poll)

	else if(href_list["clearpollvotes"])
		if(!check_rights(R_POLL))
			return
		var/datum/poll_question/poll = locate(href_list["clearpollvotes"]) in GLOB.polls
		poll.clear_poll_votes()
		poll_management_panel(poll)

	else if(href_list["addpolloption"])
		if(!check_rights(R_POLL))
			return
		var/datum/poll_question/poll = locate(href_list["addpolloption"]) in GLOB.polls
		poll_option_panel(poll)

	else if(href_list["editpolloption"])
		if(!check_rights(R_POLL))
			return
		var/datum/poll_option/option = locate(href_list["editpolloption"]) in GLOB.poll_options
		var/datum/poll_question/poll = locate(href_list["parentpoll"]) in GLOB.polls
		poll_option_panel(poll, option)

	else if(href_list["deletepolloption"])
		if(!check_rights(R_POLL))
			return
		var/datum/poll_option/option = locate(href_list["deletepolloption"]) in GLOB.poll_options
		var/datum/poll_question/poll = option.delete_option()
		poll_management_panel(poll)

	else if(href_list["submitoption"])
		if(!check_rights(R_POLL))
			return
		var/datum/poll_option/option = locate(href_list["submitoption"]) in GLOB.poll_options
		var/datum/poll_question/poll = locate(href_list["submitoptionpoll"]) in GLOB.polls
		poll_option_parse_href(href_list, poll, option)

	else if(href_list["readcommends"])
		if(!check_rights(R_ADMIN))
			return
		var/the_key = ckey(href_list["readcommends"])
		if(!the_key)
			return
		log_admin_view(GLOB.directory[the_key] || the_key, "had their commends viewed")
		var/popup_window_data = "<center>[the_key]</center>"

		var/json_file = file("data/player_saves/[copytext(the_key,1,2)]/[the_key]/commends.json")
		if(!fexists(json_file))
			WRITE_FILE(json_file, "{}")
		var/list/json = json_decode(file2text(json_file))
		for(var/giver in json)
			popup_window_data += "[giver]: [json[giver]]<br>"

		var/datum/browser/noclose/popup = new(usr, "commendscheck", "", 370, 220)
		popup.set_content(popup_window_data)
		popup.open()

	else if(href_list["cursemenu"])
		if(!check_rights(R_ADMIN))
			return
		var/the_key = ckey(href_list["cursemenu"])
		if(!the_key)
			return
		log_admin_view(GLOB.directory[the_key] || the_key, "had their curses viewed")
		var/popup_window_data = "<center>[the_key]</center>"

		var/json_file = file("data/player_saves/[copytext(the_key,1,2)]/[the_key]/curses.json")
		if(!fexists(json_file))
			WRITE_FILE(json_file, "{}")
		var/list/json = json_decode(file2text(json_file))
		for(var/curse in CURSE_MASTER_LIST)
			var/yes_cursed
			for(var/X in json)
				if(X == curse)
					yes_cursed = TRUE
					break
			if(yes_cursed)
				popup_window_data += "[curse] ENABLED<br>"
			else
				popup_window_data += "[curse] DISABLED<br>"

		var/datum/browser/noclose/popup = new(usr, "cursecheck", "", 370, 220)
		popup.set_content(popup_window_data)
		popup.open()

/datum/admins/proc/HandleCMode()
	if(!check_rights(R_ADMIN))
		return

	var/dat = {"<B>What mode do you wish to play?</B><HR>"}
	for(var/mode in config.modes)
		dat += {"<A href='?src=[REF(src)];[HrefToken()];c_mode2=[mode]'>[config.mode_names[mode]]</A><br>"}
	dat += {"<A href='?src=[REF(src)];[HrefToken()];c_mode2=secret'>Secret</A><br>"}
	dat += {"<A href='?src=[REF(src)];[HrefToken()];c_mode2=random'>Random</A><br>"}
	dat += {"Now: [GLOB.master_mode]"}
	usr << browse(dat, "window=c_mode")

/datum/admins/proc/HandleFSecret()
	if(!check_rights(R_ADMIN))
		return

	if(SSticker.HasRoundStarted())
		return alert(usr, "The game has already started.", null, null, null, null)
	if(GLOB.master_mode != "secret")
		return alert(usr, "The game mode has to be secret!", null, null, null, null)
	var/dat = {"<B>What game mode do you want to force secret to be? Use this if you want to change the game mode, but want the players to believe it's secret. This will only work if the current game mode is secret.</B><HR>"}
	for(var/mode in config.modes)
		dat += {"<A href='?src=[REF(src)];[HrefToken()];f_secret2=[mode]'>[config.mode_names[mode]]</A><br>"}
	dat += {"<A href='?src=[REF(src)];[HrefToken()];f_secret2=secret'>Random (default)</A><br>"}
	dat += {"Now: [GLOB.secret_force_mode]"}
	usr << browse(dat, "window=f_secret")

/datum/admins/proc/show_letter_log()
	var/list/archive = SSroguemachine.letter_archive
	var/total = length(archive)
	if(!total)
		to_chat(usr, span_notice("No letters or packages have been archived this round."))
		return
	var/body = "<b style='font-size:15px'>HERMES Archive &mdash; [total] total</b><hr>"
	var/show_from = max(1, total - 99)
	for(var/i = total, i >= show_from, i--)
		var/datum/letter_record/R = archive[i]
		var/kind = R.is_package ? "<b>PACKAGE</b> " : ""
		var/recipient_label = "<b>[R.recipient]</b>"
		var/link = " <a href='?_src_=holder;[HrefToken()];read_letter=[i]'>\[[R.is_package ? "View Contents" : "Read"]\]</a>"
		body += "<div>#[i] &mdash; [kind][R.sender_key] &rarr; [recipient_label][link]</div>"
	usr << browse_rsc('html/book.png')
	var/page = {"<!DOCTYPE HTML PUBLIC \"-//W3C//DTD HTML 4.01 Transitional//EN\" \"http://www.w3.org/TR/html4/loose.dtd\">
<html><head><style type=\"text/css\">
body { background-image:url('book.png'); background-repeat: repeat; font-family: Verdana, Arial, sans-serif; font-size: 13px; font-style: normal; color: #1a1208; }
div { margin: 4px 0; padding: 6px 4px; border-bottom: 1px solid #8a7a5a; }
a { color: #0b2a6b; font-weight: bold; }
</style></head><body>"}
	page += body
	page += "</body></html>"
	usr << browse(page, "window=letter_log;size=650x480;can_close=1;can_resize=1;titlebar=1")
