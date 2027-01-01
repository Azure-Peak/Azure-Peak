#define CLASS_SELECT_REOPEN_DELAY (3 SECONDS)
#define CLASS_SELECT_REOPEN_LIMIT 10

/*
	Here we go, the class select handler
*/
/datum/class_select_handler
	var/client/linked_client //the ss will link it!
	//Well, we basically need to fill out our options

/*
	This list is organized like so
	class_cat_alloc_attempts = list(CTAG_PILGRIM = 5, CTAG_ADVENTURER = 3, etc)
	Wherein you will have this datum attempt to roll you up 5 pilgrim category classes, and 3 adventurer class categories
*/
	var/list/class_cat_alloc_attempts

	// Whether we bypass reqs on class cat alloc attempts
	var/class_cat_alloc_bypass_reqs = FALSE

/*
	This list is organized exactly like the class_cat_alloc_attempts the numbers dictate how many plusboosts we give to the category
	class_cat_alloc_attempts = list(CTAG_PILGRIM = 3, CTAG_ADVENTURER = 2, etc)
	If you put a number in, it will attempt to allocate it to the cat
*/
	var/list/class_cat_plusboost_attempts

/*
	This list is organized like so
	forced_class_additions = list(datum/advclass/filled_class)
	Wherein the class will just be forced onto the list to be displayed
*/
	var/list/forced_class_additions

	// Whether we bypass reqs on these forced classes
	var/forced_class_bypass_reqs = TRUE

	// If this has a number above 0 we will plusboost this many guys
	var/forced_class_plusboost = 0




/*
	Working Vars - aka we are using these to just do work
*/
	// Special session queue classes - aka a connector to the special_session_queue
	var/list/special_session_queue

	// Local cache of sorted shit
	var/list/local_sorted_class_cache = list()

	//Current class we lookin at and its boost power
	var/datum/advclass/cur_picked_class
	var/plus_power = 0
	// If this is set to true we don't run some other menu updating shit in the off-chance we max out our stupid shit
	var/special_selected = FALSE

	// If this is set to true we display all the challenge classes
	var/showing_combat_classes = FALSE

	//classes we rolled, basically you get a datum followed by a number in here on how many times you rerolled it.
	var/list/rolled_classes = list()

	// The register id we use
	var/register_id = null

	var/mob/living/carbon/human/linked_mob
	var/owner_ckey
	var/list/job_preview
	var/finished = FALSE
	var/reopen_attempts = 0

/datum/class_select_handler/proc/link_to(mob/living/carbon/human/H)
	linked_client = H.client
	owner_ckey = H.client.ckey
	if(linked_mob == H)
		return
	if(linked_mob)
		UnregisterSignal(linked_mob, COMSIG_MOB_LOGIN)
		SStgui.close_user_uis(linked_mob, src)
		if(register_id)
			SSrole_class_handler.remove_class_register_listener(register_id, linked_mob)
			SSrole_class_handler.add_class_register_listener(register_id, H)
	linked_mob = H
	var/datum/job/current_job = SSjob.GetJob(H.job)
	job_preview = current_job?.get_preview_data()
	RegisterSignal(H, COMSIG_MOB_LOGIN, PROC_REF(on_mob_login))

/datum/class_select_handler/proc/on_mob_login(mob/source)
	SIGNAL_HANDLER
	if(finished || !source.client || source.client.ckey != owner_ckey)
		return
	linked_client = source.client
	addtimer(CALLBACK(src, PROC_REF(second_step)), 2 SECONDS, TIMER_UNIQUE)

/// The normal route for first use of this list. Returns TRUE if there is more than one advclass (need user input), FALSE - if just one (no need for select menu)
/datum/class_select_handler/proc/initial_setup()
	if(register_id)
		SSrole_class_handler.add_class_register_listener(register_id, linked_mob)
	if(!assemble_the_CLASSES())
		return FALSE
	second_step()
	return TRUE

// The second step, aka we just want to make sure the resources are there and that the menu is being displayed
/datum/class_select_handler/proc/second_step()
	if(finished || !linked_client)
		return
	reopen_attempts = 0
	var/datum/tgui/open_ui = SStgui.get_open_ui(linked_mob, src)
	if(open_ui)
		open_ui.send_full_update()
		if(open_ui.window)
			winset(linked_client, open_ui.window.id, "focus=true")
		return
	open_menu()

/datum/class_select_handler/Destroy()
	if(register_id)
		SSrole_class_handler.remove_class_register_listener(register_id, linked_mob)
	ForceCloseMenus() // force menus closed
	if(SSrole_class_handler.class_select_handlers[owner_ckey] == src)
		SSrole_class_handler.class_select_handlers.Remove(owner_ckey)
	// Cleanup anything holding references, aka these lists holding refs to class datums and the other two
	linked_client = null
	linked_mob = null
	cur_picked_class = null
	class_cat_alloc_attempts = null
	forced_class_additions = null
	. = ..()

// I hope to god you have a client before you call this, cause the checks on the SS
/// Returns TRUE if there is more than one advclass, FALSE - if just one (no need for select menu)
/datum/class_select_handler/proc/assemble_the_CLASSES()
	var/mob/living/carbon/human/H = linked_client.mob

	// Time to sort and find our viable classes depending on what conditions we gotta deal w
	if(class_cat_alloc_attempts && class_cat_alloc_attempts.len)
		for(var/SORT_CAT_KEY in class_cat_alloc_attempts)
			var/list/subsystem_ctag_list = SSrole_class_handler.sorted_class_categories[SORT_CAT_KEY]
			var/list/local_insert_sortlist = list()

			if(class_cat_alloc_bypass_reqs)
				for(var/datum/advclass/CUR_AZZ in subsystem_ctag_list)
					if(rolled_classes[CUR_AZZ])
						continue
					local_insert_sortlist += CUR_AZZ

			else // If we are not bypassing reqs, time to do a req check
				for(var/datum/advclass/CUR_AZZ in subsystem_ctag_list)
					if(rolled_classes[CUR_AZZ])

						continue
					if(CUR_AZZ.check_requirements(H))

						local_insert_sortlist += CUR_AZZ

			// Time to do some picking, make sure we got things in the list we dealin with
			if(local_insert_sortlist.len)
				// Make sure we aren't going to attempt to pick more than what we even have avail
				if(class_cat_alloc_attempts[SORT_CAT_KEY] != local_insert_sortlist.len)

					class_cat_alloc_attempts[SORT_CAT_KEY] = local_insert_sortlist.len //equivalence assures all valid rolled_classes are displayed here

				for(var/i in 1 to class_cat_alloc_attempts[SORT_CAT_KEY])

					rolled_classes[local_insert_sortlist[i]] = 0

				// We are plusboosting too
				if(class_cat_plusboost_attempts && (SORT_CAT_KEY in class_cat_plusboost_attempts))
					if(class_cat_plusboost_attempts[SORT_CAT_KEY])
						for(var/i in 1 to class_cat_plusboost_attempts[SORT_CAT_KEY])
							var/datum/advclass/boostclass = pick(local_insert_sortlist)
							if(boostclass in rolled_classes)
								rolled_classes[boostclass] += 1

				local_sorted_class_cache[SORT_CAT_KEY] = local_insert_sortlist

	// If we got forced class additions
	if(forced_class_additions && forced_class_additions.len)
		if(forced_class_bypass_reqs)
			for(var/uninstanced_azz_types in forced_class_additions)
				var/datum/advclass/FORCE_IT_IN = new uninstanced_azz_types
				if(rolled_classes[FORCE_IT_IN])
					continue
				rolled_classes[FORCE_IT_IN] = 0
		else
			for(var/uninstanced_azz_types in forced_class_additions)
				var/datum/advclass/FORCE_IT_IN = new uninstanced_azz_types
				if(rolled_classes[FORCE_IT_IN])
					continue
				if(FORCE_IT_IN.check_requirements(H))
					rolled_classes[FORCE_IT_IN] = 0

		if(forced_class_plusboost)
			for(var/i in 1 to forced_class_plusboost)
				var/datum/advclass/boostclass = pick(rolled_classes)
				if(boostclass.type in forced_class_additions)
					rolled_classes[boostclass] += 1


	if(!rolled_classes.len)
		linked_client.mob.returntolobby()
		message_admins("CLASS_SELECT_HANDLER HAD PERSON WITH 0 CLASS SELECT OPTIONS. THIS IS REALLY BAD! RETURNED THEM TO LOBBY")
		qdel(src)
		return FALSE

	var/list/subprefs = linked_client.prefs?.job_subprefs
	if(!SSrole_class_handler.roll_losers.Remove(linked_client.ckey) && subprefs && subprefs[H.job] && subprefs[H.job]["favorite_advclass"])
		var/datum/advclass/get_your_fav = subprefs[H.job]["favorite_advclass"] // actually a path w/e
		for(var/datum/advclass/candidate in rolled_classes)
			if(candidate.type == get_your_fav) // the favorite class is in fact valid n has an open slot
				SSrole_class_handler.finish_class_handler(linked_client.mob, candidate, src, plus_power, special_selected)
				return FALSE

	if(rolled_classes.len == 1)
		SSrole_class_handler.finish_class_handler(linked_client.mob, pick(rolled_classes), src, plus_power, special_selected)
		return FALSE

	return TRUE

// Something is calling to tell this datum a class it rolled is currently maxed out.
// More shitcode!
/datum/class_select_handler/proc/rolled_class_is_full(datum/advclass/filled_class)
	// Fun fact, if you don't remove the class that is maxed they just get new choices infinitely
	// Also all the checks are done causing this to be called anyways
	rolled_classes.Remove(filled_class)

	var/list/possible_list = list()
	for(var/CTAG_CAT in filled_class.category_tags)
		for(var/datum/advclass/new_age_datum in local_sorted_class_cache[CTAG_CAT])
			if(new_age_datum in rolled_classes)
				continue
			if(new_age_datum in possible_list) // In the offchance we got the datum in two cats, we don't want to cuck them by doubling up the chance to get it
				continue
			possible_list += new_age_datum

	if(possible_list.len)
		rolled_classes[pick(possible_list)] = 0

	if(cur_picked_class == filled_class)
		if(special_session_queue && (cur_picked_class in special_session_queue))
			special_selected = FALSE
		cur_picked_class = null

	SStgui.update_uis(src)

/datum/class_select_handler/proc/open_menu()
	if(finished || !linked_client || linked_client.mob != linked_mob)
		return
	if(SStgui.get_open_ui(linked_mob, src))
		return
	INVOKE_ASYNC(src, TYPE_PROC_REF(/datum, ui_interact), linked_mob)

/datum/class_select_handler/proc/queue_reopen()
	if(finished || QDELETED(src) || reopen_attempts >= CLASS_SELECT_REOPEN_LIMIT)
		return
	reopen_attempts++
	addtimer(CALLBACK(src, PROC_REF(open_menu)), CLASS_SELECT_REOPEN_DELAY, TIMER_UNIQUE)

/datum/class_select_handler/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "ClassSelection", "Class Selection")
		ui.set_autoupdate(FALSE)
		if(!ui.open())
			queue_reopen()

/datum/class_select_handler/ui_state(mob/user)
	return GLOB.always_state

/datum/class_select_handler/ui_status(mob/user, datum/ui_state/state)
	if(finished || !linked_client || user != linked_mob || user.client != linked_client)
		return UI_CLOSE
	return UI_INTERACTIVE

/datum/class_select_handler/ui_close(mob/user)
	. = ..()
	queue_reopen()

/datum/class_select_handler/ui_static_data(mob/user)
	return list("job" = job_preview)

/datum/class_select_handler/ui_data(mob/user)
	return list(
		"groups" = get_class_groups(),
		"selected" = get_selected_data(),
		"can_toggle" = linked_mob?.job == "Drifter",
		"showing_pilgrims" = showing_combat_classes,
	)

/datum/class_select_handler/proc/get_class_groups()
	var/list/groups = list()
	var/required_tag
	var/use_categories = FALSE
	if(showing_combat_classes)
		required_tag = CTAG_PILGRIM
	else if(linked_mob?.job == "Drifter")
		required_tag = CTAG_ADVENTURER
	else
		var/datum/job/selected_job = SSjob.GetJob(linked_mob?.job)
		use_categories = selected_job?.class_categories

	var/list/entries_by_category = list()
	for(var/datum/advclass/rolled as anything in rolled_classes)
		if(required_tag && !(required_tag in rolled.category_tags))
			continue
		var/category = "Classes"
		if(use_categories)
			category = rolled.class_select_category || "Other"
		if(!entries_by_category[category])
			entries_by_category[category] = list()
		entries_by_category[category] += list(list(
			"id" = "[rolled.type]",
			"name" = rolled.name,
			"plus" = rolled_classes[rolled],
		))
	for(var/category in entries_by_category)
		groups += list(list("name" = category, "special" = FALSE, "classes" = entries_by_category[category]))

	if(length(special_session_queue))
		var/list/special_entries = list()
		for(var/datum/advclass/special as anything in special_session_queue)
			special_entries += list(list(
				"id" = "[special.type]",
				"name" = special.name,
				"plus" = 0,
			))
		groups += list(list("name" = "Special", "special" = TRUE, "classes" = special_entries))
	return groups

/datum/class_select_handler/proc/get_selected_data()
	if(!cur_picked_class)
		return null
	var/list/entry
	if(job_preview?["obscured"])
		entry = list("name" = cur_picked_class.name, "tutorial" = cur_picked_class.tutorial)
	else
		entry = cur_picked_class.get_preview_data()
	var/list/subclasses = list()
	for(var/subclass in cur_picked_class.classes)
		subclasses += list(list("name" = subclass, "desc" = cur_picked_class.classes[subclass]))
	return list(
		"id" = "[cur_picked_class.type]",
		"special" = special_selected,
		"entry" = entry,
		"subclasses" = subclasses,
	)

/datum/class_select_handler/proc/find_class(class_id, list/candidates)
	if(!istext(class_id))
		return null
	for(var/datum/advclass/candidate as anything in candidates)
		if("[candidate.type]" == class_id)
			return candidate
	return null

/datum/class_select_handler/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(. || finished)
		return
	if(action == "refresh")
		return TRUE
	reopen_attempts = 0
	switch(action)
		if("select_class")
			var/datum/advclass/challenge_class = find_class(params["id"], SSrole_class_handler.sorted_class_categories[CTAG_CHALLENGE])
			if(challenge_class)
				plus_power = 0
				special_selected = FALSE
				cur_picked_class = challenge_class
				return TRUE

			// Safety check. Make sure the thing that got rammed into the href is actually in the rolled list
			// Unless its a challenge class then everyone can jus see it via a click of the button anyways
			var/datum/advclass/rolled_class = find_class(params["id"], rolled_classes)
			if(rolled_class)
				plus_power = rolled_classes[rolled_class]	// Get the plus power too
				special_selected = FALSE
				cur_picked_class = rolled_class
			return TRUE

		if("select_special")
			var/datum/advclass/special_class = find_class(params["id"], special_session_queue)
			if(special_class)
				plus_power = 0
				special_selected = TRUE
				cur_picked_class = special_class
			return TRUE

		if("confirm_class")
			if(!cur_picked_class || params["id"] != "[cur_picked_class.type]")
				return TRUE
			SSrole_class_handler.finish_class_handler(linked_mob, cur_picked_class, src, plus_power, special_selected)
			return TRUE

		if("reject_class")
			plus_power = 0
			special_selected = FALSE
			cur_picked_class = null
			return TRUE

		if("toggle_combat_classes")
			if(linked_mob.job == "Drifter")
				showing_combat_classes = !showing_combat_classes
			return TRUE

/datum/class_select_handler/proc/ForceCloseMenus()
	finished = TRUE
	SStgui.close_uis(src)

#undef CLASS_SELECT_REOPEN_DELAY
#undef CLASS_SELECT_REOPEN_LIMIT
