#define TRIUMPH_LEADERBOARD_FILE "data/triumph_leaderboards/triumphs_leaderboard.json"

SUBSYSTEM_DEF(triumphs)
	name = "Triumphs"
	flags = SS_NO_FIRE
	init_order = INIT_ORDER_TRIUMPHS

	// List of top twenty triumph holders
	var/list/triumph_leaderboard = list()
	var/triumph_leaderboard_positions_tracked = 21
	/// Assoc list of ckeys with at least 3 hours of living playtime. Null until loaded, stays null without a database.
	var/list/leaderboard_eligible_ckeys
	var/triumph_average
	var/pq_average
	var/total_player_deaths
	var/list/most_played_classes = list()
	var/total_hours_lived

	// A cache for triumphs
	// Basically when client first hops in for the session we will cram their ckey in and retrieve from file
	// When the server session is about to end we will write it all in.
	var/list/triumph_amount_cache = list()

/*
	TRIUMPH BUY MENU THINGS
*/
	// Whether triumph buys are enabled
	var/triumph_buys_enabled = FALSE
	//init list to hold triumph buy menus for the session (aka menu data)
	// Assc list "ckey" = datum
	var/list/active_triumph_menus = list()

	// display limit per page in a category on the user menu
	var/page_display_limit = 12

	// This represents the triumph buy organization on the main SS for triumphs
	// Each key is a category name
	// And then the list will have a number in a string that leads to a list of datums
	var/list/list/list/central_state_data = list(
		TRIUMPH_CAT_ROUND_EFX = 0,
		TRIUMPH_CAT_CHARACTER = 0,
		TRIUMPH_CAT_MISC = 0,
		TRIUMPH_CAT_ACTIVE_DATUMS = 0
	)
	var/list/legacy_triumphs = null


/*
	TRIUMPH BUY DATUM THINGS
*/

	var/current_refund_percentage = 0.50 // Current refund percentage is 50%
	//this is basically the total list of triumph buy datums on init
	var/list/triumph_buy_datums = list()

	// This is a list of all active datums
	var/list/active_triumph_buy_queue = list()

	// These get on_activate() called in /datum/outfit/job/roguetown/post_equip() in roguetown.dm
	var/list/post_equip_calls = list()

/datum/controller/subsystem/triumphs/Initialize(mapload)
	. = ..()

	prep_the_triumphs_leaderboard()
	addtimer(CALLBACK(src, PROC_REF(load_leaderboard_stats)), 10 SECONDS)

	for(var/cur_path in subtypesof(/datum/triumph_buy))
		var/datum/triumph_buy/cur_datum = new cur_path // We will do this
		triumph_buy_datums += cur_datum
		central_state_data[cur_datum.category] += 1 // Tally up the totals here to save on a total of one loop

	// Make a local copy I guess?
	var/list/copy_list = triumph_buy_datums.Copy()

	//Figure out how many lists we are about to make to represent the pages
	for(var/catty_key in central_state_data)
		var/page_count = ceil(central_state_data[catty_key]/page_display_limit) // Get the page count total
		central_state_data[catty_key] = list() // Now we swap the numbers out for lists on each cat as it will contain lists representing one page

		// Now fill in the lists starting at index "1"
		for(var/page_numba in 1 to page_count)
			central_state_data[catty_key]["[page_numba]"] = list()
			for(var/ii = copy_list.len, ii > 0, ii--)
				var/datum/triumph_buy/current_triumph_buy_datum = copy_list[ii]
				if(current_triumph_buy_datum.category == catty_key)
					central_state_data[catty_key]["[page_numba]"] += current_triumph_buy_datum
					copy_list -= current_triumph_buy_datum
				if(central_state_data[catty_key]["[page_numba]"].len == page_display_limit)
					break

/*
	This occurs when you try to buy a triumph condition and sets it up
*/
/datum/controller/subsystem/triumphs/proc/attempt_to_buy_triumph_condition(client/C, datum/triumph_buy/ref_datum)
	// This segments the payment part
	if(can_afford(C.ckey, ref_datum.triumph_cost))
		triumph_adjust(ref_datum.triumph_cost*-1, C.ckey, "triumph buy: [ref_datum.type]")

		var/datum/triumph_buy/stick_it_in = new ref_datum.type

		stick_it_in.key_of_buyer = C.key
		stick_it_in.ckey_of_buyer = C.ckey
		active_triumph_buy_queue += stick_it_in

		// The thing someone is buying conflicts with things
		if(stick_it_in.conflicts_with.len)
			for(var/cur_check_path in stick_it_in.conflicts_with) // Time to refund anything already bought it personally hates
				for(var/datum/triumph_buy/active_datum in active_triumph_buy_queue)
					if(ispath(cur_check_path, active_datum.type))
						// Give the person who originally bought it a 50% refund
						var/ckey_cur_owna = active_datum.ckey_of_buyer
						var/refund_amount = round(active_datum.triumph_cost * current_refund_percentage)
						triumph_adjust(refund_amount, ckey_cur_owna, "conflict refund: [active_datum.type]")

						if(GLOB.directory[ckey_cur_owna]) // If they are still logged into the game, inform them they got refunded
							to_chat(GLOB.directory[ckey_cur_owna], span_redtext("You were refunded [refund_amount] triumphs due to CONFLICTS."))

						// Cleanup Time
						active_datum.on_removal()
						active_triumph_buy_queue -= active_datum


		stick_it_in.on_buy()
		call_menu_refresh()
/*
	This occurs when you try to unbuy a triumph condition and removes it
*/
/datum/controller/subsystem/triumphs/proc/attempt_to_unbuy_triumph_condition(client/C, datum/triumph_buy/pull_it_out)
	if(can_afford(C.ckey, pull_it_out.triumph_cost))
		triumph_adjust(pull_it_out.triumph_cost*-1, C.ckey, "triumph unbuy: [pull_it_out.type]")

		// Give the person who originally bought it a 50% refund
		var/ckey_prev_owna = pull_it_out.ckey_of_buyer
		var/refund_amount = round(pull_it_out.triumph_cost * current_refund_percentage)
		triumph_adjust(refund_amount, ckey_prev_owna, "unbuy refund: [pull_it_out.type]")

		if(GLOB.directory[ckey_prev_owna]) // If they are still logged into the game, inform them they got refunded
			to_chat(GLOB.directory[ckey_prev_owna], span_redtext("You were refunded [refund_amount] triumphs due to a UNBUY."))

		pull_it_out.on_removal()

		active_triumph_buy_queue -= pull_it_out

// Same deal as the role class stuff, we are only really just caching this to update displays as people buy stuff.
// So we have to be careful to not leave it in when unneeded otherwise we will have to keep track of which menus are actually open.
/datum/controller/subsystem/triumphs/proc/startup_triumphs_menu(client/C)
	if(!triumph_buys_enabled)
		return
	if(C)
		var/datum/triumph_buy_menu/check_this = active_triumph_menus[C.ckey]
		if(check_this)
			check_this.linked_client = C
			check_this.triumph_menu_startup_slop()
		else
			var/datum/triumph_buy_menu/BIGBOY = new()
			BIGBOY.linked_client = C
			active_triumph_menus[C.ckey] = BIGBOY
			BIGBOY.triumph_menu_startup_slop()

/*
	This tells all alive triumph datums to re_update their visuals, shitty but ya
*/
/datum/controller/subsystem/triumphs/proc/call_menu_refresh()
	for(var/MENS in active_triumph_menus)
		var/datum/triumph_buy_menu/current_view = active_triumph_menus[MENS]
		if(!current_view) // Insure we actually have something yes?
			active_triumph_menus.Remove(MENS)
			continue

		if(!current_view.linked_client) // We have something and it has no client
			active_triumph_menus.Remove(MENS)
			qdel(current_view)
			continue

		current_view.show_menu()


// We cleanup the datum thats just holding the stuff for displaying the menu.
/datum/controller/subsystem/triumphs/proc/remove_triumph_buy_menu(client/C)
	if(C && active_triumph_menus[C.ckey])
		var/datum/triumph_buy_menu/me_local = active_triumph_menus[C.ckey]
		C << browse(null, "window=triumph_buy_window")
		active_triumph_menus.Remove(C.ckey)
		qdel(me_local)

// Called from the place its slopped in in SSticker, this will occur right after the gamemode starts ideally, aka roundstart.
/datum/controller/subsystem/triumphs/proc/fire_on_PostSetup()
	call_menu_refresh()

/datum/controller/subsystem/triumphs/proc/end_triumph_saving_time()
	to_world(span_boldannounce(" Recording VICTORIES to the WORLD END MACHINE. "))
	var/encoded = json_encode(triumph_leaderboard)
	if(!length(encoded))
		return
	rustg_file_write(encoded, TRIUMPH_LEADERBOARD_FILE)



/datum/controller/subsystem/triumphs/proc/triumph_save_dir(target_ckey)
	return "data/player_saves/[copytext(target_ckey, 1, 2)]/[target_ckey]/"

/datum/controller/subsystem/triumphs/proc/read_triumph_file(path)
	if(!fexists(path))
		return null
	var/raw = trim(file2text(path))
	if(!length(raw))
		return null
	var/list/decoded
	try
		decoded = json_decode(raw)
	catch
		return null
	if(!islist(decoded) || !isnum(decoded["triumph_count"]))
		return null
	return decoded

/datum/controller/subsystem/triumphs/proc/save_triumphs(target_ckey, amount)
	if(!target_ckey || !isnum(amount))
		return FALSE
	var/encoded = json_encode(list("triumph_count" = amount))
	if(!length(encoded))
		return FALSE
	var/dir = triumph_save_dir(target_ckey)
	var/target_file = "[dir]triumphs.json"
	if(read_triumph_file(target_file))
		var/backup_file = "[dir]triumphs.bak.json"
		fdel(backup_file)
		fcopy(target_file, backup_file)
	rustg_file_write(encoded, target_file)
	return TRUE

/datum/controller/subsystem/triumphs/proc/can_afford(target_ckey, cost)
	if(get_triumphs(target_ckey) >= cost)
		return TRUE
	var/client/spender = GLOB.directory[target_ckey]
	return !!spender?.testing_bypass(TESTING_BYPASS_TRIUMPHS)

/datum/controller/subsystem/triumphs/proc/triumph_adjust(amt, target_ckey)
	if(!target_ckey || !amt)
		return
	if(!(target_ckey in triumph_amount_cache))
		get_triumphs(target_ckey)
	if(!(target_ckey in triumph_amount_cache))
		return
	if(amt < 0 && triumph_amount_cache[target_ckey] + amt < 0)
		var/client/spender = GLOB.directory[target_ckey]
		if(spender?.testing_bypass(TESTING_BYPASS_TRIUMPHS))
			return
	triumph_amount_cache[target_ckey] += amt
	save_triumphs(target_ckey, triumph_amount_cache[target_ckey])

/// Gets the legacy triumph value to inherit the old triumphs, assuming legacy data was converted to ckeys
/datum/controller/subsystem/triumphs/proc/get_legacy_triumph_value(target_ckey)
	if(legacy_triumphs == null)
		legacy_triumphs = list()
		var/legacy_path = "data/triumphs.json"
		if(fexists(legacy_path))
			var/raw = trim(file2text(legacy_path))
			var/list/json
			if(length(raw))
				try
					json = json_decode(raw)
				catch
					json = null
			for(var/player_key in json)
				legacy_triumphs[ckey(player_key)] = json[player_key]
	if(isnum(legacy_triumphs[target_ckey]))
		return legacy_triumphs[target_ckey]
	return 0

/datum/controller/subsystem/triumphs/proc/get_triumphs(target_ckey)
	if(!target_ckey)
		return 0
	if(target_ckey in triumph_amount_cache)
		return triumph_amount_cache[target_ckey]

	var/dir = triumph_save_dir(target_ckey)
	var/target_file = "[dir]triumphs.json"
	var/had_file = fexists(target_file)

	var/list/stored = read_triumph_file(target_file)
	var/recovered = FALSE
	if(!stored)
		for(var/fallback in list("[dir]triumphs.bak.json", "[dir]triumphs.backup.json"))
			stored = read_triumph_file(fallback)
			if(stored)
				recovered = TRUE
				log_admin("TRIUMPHS: recovered [target_ckey] from [fallback] ([stored["triumph_count"]]).")
				break

	var/triumph_amount
	if(stored)
		triumph_amount = stored["triumph_count"]
	else
		triumph_amount = get_legacy_triumph_value(target_ckey)
		if(had_file)
			recovered = TRUE
			log_admin("TRIUMPHS: [target_ckey] had an unreadable file, rebuilt at [triumph_amount].")

	triumph_amount_cache[target_ckey] = triumph_amount
	if(recovered || !had_file)
		save_triumphs(target_ckey, triumph_amount)
	return triumph_amount


/*
	TRIUMPH LEADERBOARD STUFF
*/
// Display leaderboard browser popup
/datum/controller/subsystem/triumphs/proc/show_triumph_leaderboard(client/C)

	// PQ rank colors
	var/static/list/position_colors = list(
		"#0080FF", "#0C86FF", "#198CFF", "#0C70FF", "#0055FF",
		"#0064F2", "#0073E6", "#008EF2", "#00AAFF", "#00BFFF",
		"#00D5FF", "#00DDF2", "#00E6E6", "#00E6D2", "#00E6BF",
		"#00D9A3", "#00CC88", "#00BF70", "#00B359", "#00B33C",
	)

	var/webpagu = "<body style='background: black; color: red;'><B>CHAMPIONS OF AZURE</B><br>"
	webpagu += "<hr>"

	var/position_number = 0
	for(var/key in triumph_leaderboard)
		if(leaderboard_eligible_ckeys && !leaderboard_eligible_ckeys[ckey(key)])
			continue
		position_number++
		webpagu += "<span style='color: [position_colors[position_number]];'>[position_number]. [key] - [triumph_leaderboard[key]]</span><br>"
		if(position_number >= length(position_colors))
			break
	if(!position_number)
		webpagu += "The hall of triumphs is quite empty, Yes?<br>"

	webpagu += "<hr><div style='color: white;'>"
	webpagu += "Triumph average: <font color='red'>[isnull(triumph_average) ? "N/A" : triumph_average]</font><br>"
	webpagu += "PQ average: <font color='red'>[isnull(pq_average) ? "N/A" : pq_average]</font><br>"
	webpagu += "Total player deaths: <font color='red'>[isnull(total_player_deaths) ? "N/A" : total_player_deaths]</font><br>"
	webpagu += "Total hours lived: <font color='red'>[isnull(total_hours_lived) ? "N/A" : num2text(total_hours_lived, 10)]</font><br>"
	webpagu += "Most played classes:[length(most_played_classes) ? "" : " <font color='red'>N/A</font>"]<br>"
	for(var/i in 1 to length(most_played_classes))
		webpagu += "[i]. <font color='red'>[most_played_classes[i]]</font><br>"
	webpagu += "<hr>"
	webpagu += "<small>Only players with at least 3 hours of living playtime are eligible.</small></div></body>"

	C << browse(webpagu, "window=triumph_leaderboard;size=260x625")

/// Reads every eligible player's save files, so it runs once per round in the background.
/datum/controller/subsystem/triumphs/proc/load_leaderboard_stats()
	if(!SSdbcore.Connect())
		return
	var/datum/DBQuery/death_read = SSdbcore.NewQuery("SELECT COUNT(*) FROM [format_table_name("death")]")
	if(death_read.Execute() && death_read.NextRow())
		total_player_deaths = death_read.item[1]
	qdel(death_read)

	// Some old rows were saved with literal quotes around ckey and job. rust-g returns null for an uncast SUM()
	var/datum/DBQuery/class_read = SSdbcore.NewQuery("SELECT TRIM(BOTH '''' FROM job) AS job_name, CAST(SUM(minutes) AS UNSIGNED) AS total FROM [format_table_name("role_time")] GROUP BY job_name ORDER BY total DESC")
	if(class_read.Execute())
		while(class_read.NextRow())
			var/job_name = class_read.item[1]
			if(job_name == EXP_TYPE_LIVING)
				total_hours_lived = round(text2num(class_read.item[2]) / 60)
			else if(length(most_played_classes) < 3 && SSjob.name_occupations[job_name]) // Skips ghost, admin and antag time
				most_played_classes += job_name
	qdel(class_read)

	var/datum/DBQuery/playtime_read = SSdbcore.NewQuery(
		"SELECT TRIM(BOTH '''' FROM ckey) AS player_ckey FROM [format_table_name("role_time")] WHERE job = :job OR job = :quoted_job GROUP BY player_ckey HAVING SUM(minutes) >= :minutes",
		list("job" = EXP_TYPE_LIVING, "quoted_job" = "'[EXP_TYPE_LIVING]'", "minutes" = 180)
	)
	if(!playtime_read.Execute())
		qdel(playtime_read)
		return
	var/list/eligible = list()
	while(playtime_read.NextRow())
		eligible[playtime_read.item[1]] = TRUE
	qdel(playtime_read)

	var/counted = 0
	var/triumph_sum = 0
	var/pq_sum = 0
	for(var/player_ckey in eligible)
		CHECK_TICK
		var/player_pq
		try
			player_pq = get_playerquality(player_ckey)
		catch // Unreadable PQ file
			continue
		// Not get_triumphs(), which would cache and save a file for everyone
		var/list/stored = read_triumph_file("[triumph_save_dir(player_ckey)]triumphs.json")
		triumph_sum += stored ? stored["triumph_count"] : get_legacy_triumph_value(player_ckey)
		pq_sum += player_pq
		counted++

	leaderboard_eligible_ckeys = eligible
	if(counted)
		triumph_average = round(triumph_sum / counted, 0.1)
		pq_average = round(pq_sum / counted, 0.1)

// PREP THE BOARD
/datum/controller/subsystem/triumphs/proc/prep_the_triumphs_leaderboard()
	var/board_path = TRIUMPH_LEADERBOARD_FILE
	if(!fexists(board_path))
		board_path = find_legacy_leaderboard()
	if(!board_path)
		return

	var/raw = trim(file2text(board_path))
	if(!length(raw))
		return
	var/list/decoded
	try
		decoded = json_decode(raw)
	catch
		return
	if(!islist(decoded))
		return

	triumph_leaderboard = decoded
	sort_leaderboard()

/datum/controller/subsystem/triumphs/proc/find_legacy_leaderboard()
	var/regex/season_board = regex("^triumphs_leaderboard_season_(\\d+)\\.json$")
	var/best_path
	var/best_season = 0
	for(var/entry in flist("data/triumph_leaderboards/"))
		if(!season_board.Find(entry))
			continue
		var/season = text2num(season_board.group[1])
		if(season > best_season)
			best_season = season
			best_path = "data/triumph_leaderboards/[entry]"
	return best_path

// Adjust leaderboard
// I want a key here so it looks pretty
/datum/controller/subsystem/triumphs/proc/adjust_leaderboard(CLIENT_KEY_not_CKEY)
	var/user_key = CLIENT_KEY_not_CKEY
	var/triumph_total = triumph_amount_cache[ckey(CLIENT_KEY_not_CKEY)]

	if(5 > triumph_total) // You aren't tracked at all unless you got at least 5, no iterating a bunch of losers repeatedly
		return

	// You automatically get added in if we haven't filled in all the crap
	if(triumph_leaderboard_positions_tracked > triumph_leaderboard.len)
		triumph_leaderboard[user_key] = triumph_total

	else
		// Guy in last place is still greater than this guy
		if(triumph_leaderboard[triumph_leaderboard[triumph_leaderboard.len]] > triumph_total)
			return

		triumph_leaderboard.Cut(triumph_leaderboard.len) // Cut the end
		triumph_leaderboard[user_key] = triumph_total // Add our guy to the end

	sort_leaderboard() // Now sort it, sort it NOW!

// Sort what we got
/datum/controller/subsystem/triumphs/proc/sort_leaderboard()
	sortTim(triumph_leaderboard, cmp = /proc/cmp_numeric_dsc, associative = TRUE)

#undef TRIUMPH_LEADERBOARD_FILE
