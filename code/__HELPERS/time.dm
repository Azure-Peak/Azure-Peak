GLOBAL_LIST_INIT(time_change_tips, world.file2list("strings/rt/timechangetips.txt"))
GLOBAL_LIST_INIT(time_change_quotes, world.file2list("strings/rt/timechangequotes.txt"))

//Returns the world time in english
/proc/worldtime2text()
	return gameTimestamp("hh:mm:ss", world.time)

/proc/time_stamp(format = "hh:mm:ss", show_ds)
	var/time_string = time2text(world.timeofday, format)
	return show_ds ? "[time_string]:[world.timeofday % 10]" : time_string

/proc/time_stamp_metric()
	var/date_portion = time2text(world.timeofday, "YYYY-MM-DD")
	var/time_portion = time2text(world.timeofday, "hh:mm:ss")
	return "[date_portion][time_portion]"

/proc/gameTimestamp(format = "hh:mm:ss", wtime=null)
	if(!wtime)
		wtime = world.time
	return time2text(wtime - GLOB.timezoneOffset, format)

/proc/station_time(display_only = FALSE, wtime=world.time)
	return ((((wtime - SSticker.round_start_time) * SSticker.station_time_rate_multiplier) + SSticker.gametime_offset) % 864000) - (display_only? GLOB.timezoneOffset : 0)

/proc/station_time_timestamp(format = "hh:mm:ss", wtime)
	return time2text(station_time(TRUE, wtime), format)

/proc/seconds_until_dawn()
	if(!SSnightshift || !SSticker)
		return 0
	var/current_station_time = station_time()
	var/dawn_at = SSnightshift.nightshift_dawn_start
	var/game_ds_until_dawn
	if(current_station_time < dawn_at)
		game_ds_until_dawn = dawn_at - current_station_time
	else
		game_ds_until_dawn = (864000 - current_station_time) + dawn_at
	var/rate = SSticker.station_time_rate_multiplier || 1
	if(rate <= 0)
		rate = 1
	return round((game_ds_until_dawn / rate) / 10)

GLOBAL_VAR_INIT(tod, FALSE)
GLOBAL_VAR_INIT(forecast, FALSE)
GLOBAL_VAR_INIT(todoverride, FALSE)
GLOBAL_VAR_INIT(dayspassed, 0)

GLOBAL_VAR_INIT(date_override_enabled, FALSE)
GLOBAL_VAR_INIT(date_override_day, 1)
GLOBAL_VAR_INIT(date_override_month, 1)
GLOBAL_VAR_INIT(date_override_offset, 0)

// Rain is the spring/summer/autumn precipitation, replaced entirely by snow in winter. This scales
// the old flat per-tod rain chances: common in Spring (100%), sort of common in Summer (60%),
// less common in Autumn (30%), and never in Winter.
/proc/get_rain_scale_for_season(season)
	switch(season)
		if(SEASON_SPRING)
			return 100
		if(SEASON_SUMMER)
			return 60
		if(SEASON_AUTUMN)
			return 30
	return 0

/proc/roll_dawn_weather(season, rain_scale)
	if(prob(25 * rain_scale / 100))
		GLOB.forecast = PARTICLEWEATHER_RAIN
	if(season == SEASON_WINTER && prob(25))
		GLOB.forecast = PARTICLEWEATHER_SNOW
	if(season == SEASON_AUTUMN && prob(5))
		GLOB.forecast = PARTICLEWEATHER_SNOW //rare early flurry
	if(season == SEASON_SPRING && prob(20))
		GLOB.forecast = PARTICLEWEATHER_SAKURA

/proc/roll_day_weather(season, rain_scale)
	if(prob(20 * rain_scale / 100))
		GLOB.forecast = PARTICLEWEATHER_RAIN
	if(season == SEASON_WINTER && prob(20))
		GLOB.forecast = PARTICLEWEATHER_SNOW
	if(season == SEASON_AUTUMN)
		if(prob(45))
			GLOB.forecast = PARTICLEWEATHER_LEAVES
		if(prob(5))
			GLOB.forecast = PARTICLEWEATHER_SNOW //rare early flurry
	if(season == SEASON_SPRING && prob(20))
		GLOB.forecast = PARTICLEWEATHER_SAKURA

/proc/roll_dusk_weather(season, rain_scale)
	if(prob(30 * rain_scale / 100))
		GLOB.forecast = PARTICLEWEATHER_RAIN
	if(season == SEASON_WINTER && prob(30))
		GLOB.forecast = PARTICLEWEATHER_SNOW
	if(season == SEASON_AUTUMN)
		if(prob(40))
			GLOB.forecast = PARTICLEWEATHER_LEAVES
		if(prob(5))
			GLOB.forecast = PARTICLEWEATHER_SNOW //rare early flurry

/proc/roll_night_weather(season, rain_scale)
	if(prob(40 * rain_scale / 100))
		GLOB.forecast = PARTICLEWEATHER_RAIN
	if(season == SEASON_WINTER && prob(40))
		GLOB.forecast = PARTICLEWEATHER_SNOW
	if(season == SEASON_AUTUMN)
		if(prob(35))
			GLOB.forecast = PARTICLEWEATHER_LEAVES
		if(prob(5))
			GLOB.forecast = PARTICLEWEATHER_SNOW //rare early flurry
	if(prob(40) && (SSgamemode.current_storyteller.name == "Zizo" || SSgamemode.current_storyteller.name == "Graggar"))
		GLOB.forecast = PARTICLEWEATHER_BLOODRAIN

/proc/settod()
	var/time = station_time()
	var/oldtod = GLOB.tod
	if(time >= SSnightshift.nightshift_start_time || time <= SSnightshift.nightshift_dawn_start)
		GLOB.tod = "night"
	if(time > SSnightshift.nightshift_dawn_start && time <= SSnightshift.nightshift_day_start)
		GLOB.tod = "dawn"
	if(time > SSnightshift.nightshift_day_start && time <= SSnightshift.nightshift_dusk_start)
		GLOB.tod = "day"
	if(time > SSnightshift.nightshift_dusk_start && time <= SSnightshift.nightshift_start_time)
		GLOB.tod = "dusk"
	if(GLOB.todoverride)
		GLOB.tod = GLOB.todoverride
	if((GLOB.tod != oldtod) && !GLOB.todoverride && (GLOB.dayspassed>1)) //weather check on tod changes
		var/season = get_current_season()
		if(!GLOB.forecast)
			var/rain_scale = get_rain_scale_for_season(season)
			switch(GLOB.tod)
				if("dawn")
					roll_dawn_weather(season, rain_scale)
				if("day")
					roll_day_weather(season, rain_scale)
				if("dusk")
					roll_dusk_weather(season, rain_scale)
				if("night")
					roll_night_weather(season, rain_scale)
			if(GLOB.forecast != SSParticleWeather?.runningWeather?.target_trait)
				switch(GLOB.forecast)
					if(PARTICLEWEATHER_RAIN)
						SSParticleWeather?.run_weather(pick(/datum/particle_weather/rain_gentle, /datum/particle_weather/rain_storm,/datum/particle_weather/fog))
					if(PARTICLEWEATHER_LEAVES)
						SSParticleWeather?.run_weather(pick(/datum/particle_weather/leaves_gentle, /datum/particle_weather/leaves_storm))
					if(PARTICLEWEATHER_BLOODRAIN)
						SSParticleWeather?.run_weather(pick(/datum/particle_weather/blood_rain_gentle, /datum/particle_weather/blood_rain_storm))
					if(PARTICLEWEATHER_SAKURA)
						SSParticleWeather?.run_weather(pick(/datum/particle_weather/sakura_gentle, /datum/particle_weather/sakura_storm))
					if(PARTICLEWEATHER_SNOW)
						// The Autumn "rare early flurry" is always light; true Winter snow can be either tier.
						if(season == SEASON_AUTUMN)
							SSParticleWeather?.run_weather(/datum/particle_weather/snow_gentle)
						else
							SSParticleWeather?.run_weather(pick(/datum/particle_weather/snow_gentle, /datum/particle_weather/snow_storm))

		else
			switch(GLOB.forecast) //end the weather now
				if(PARTICLEWEATHER_RAIN)
					if(GLOB.tod == "day" && season == SEASON_AUTUMN)
						GLOB.forecast = PARTICLEWEATHER_LEAVES
					else
						GLOB.forecast = null
				else
					GLOB.forecast = null //clears leaves/snow/sakura/bloodrain forecasts too

	if(GLOB.tod != oldtod)
		if(GLOB.tod == "dawn" && SSticker?.current_state == GAME_STATE_PLAYING)
			GLOB.dayspassed++
			SSseason?.check_season_change()
			scom_announce_new_dawn()
			if(SStreasury?.initialized)
				SStreasury.tick_rural_tax()
				SSeconomy?.pay_estates()
				SStreasury.distribute_daily_payments()
				SSeconomy?.daily_tick()
				SStreasury.tick_burgher_pledge()
				SStreasury.tick_rumor_points()
				SStreasury.tick_loans()
				SStreasury.tick_poll_levy_arrears()
				SStreasury.royal_subsidy_spent = list()
			SScity_assembly?.on_day_tick()
		for(var/mob/living/player in GLOB.mob_list)
			if(player.stat != DEAD && player.client)
				player.do_time_change()

	if(GLOB.tod)
		return GLOB.tod
	else

		return null

/mob/living/proc/do_time_change()

//first - tips/lore

	if(!mind)
		return
	if(GLOB.tod == "dawn")
		if(HAS_TRAIT(src, TRAIT_EXPLOSIVE_SUPPLY))
			to_chat(src, span_smallnotice("I need to check on HERMES. I think a new package has arrived."))
		if(HAS_TRAIT(src, TRAIT_DRUG_SUPPLY))
			to_chat(src, span_smallnotice("The Guild left something for me. I should check HERMES for my delivery."))
		var/weekday_line
		var/day_number = get_current_day_of_week()
		switch(day_number)
			if(1)
				weekday_line = "DAWN OF THE FIRST DAE\nMOON'S DAE"
			if(2)
				weekday_line = "DAWN OF THE SECOND DAE\nTRUCE'S DAE"
			if(3)
				weekday_line = "DAWN OF THE THIRD DAE\nWEDDING'S DAE"
			if(4)
				weekday_line = "DAWN OF THE FOURTH DAE\nTHUNDER'S DAE"
			if(5)
				weekday_line = "DAWN OF THE FIFTH DAE\nFEAST'S DAE"
			if(6)
				weekday_line = "DAWN OF THE SIXTH DAE\nPSYDON'S DAE"
			if(7)
				weekday_line = "DAWN OF THE SEVENTH DAE\nSUN'S DAE"
		if(!weekday_line)
			return
		var/text_to_show = "[weekday_line]\n[uppertext(get_ic_date_short_as_string())]"
		var/list/active_titles = get_active_calendar_event_titles()
		if(length(active_titles))
			text_to_show += "\n- [uppertext(active_titles.Join(" & "))] -"
		var/dedup_key = "calendar_dawn_[GLOB.dayspassed]"
		if(dedup_key in mind.areas_entered)
			return
		mind.areas_entered += dedup_key
		var/atom/movable/screen/area_text/T = new()
		client.screen += T
		// [NEW-DAWN-EDIT] - FONTS
		// T.maptext = {"<span style='vertical-align:top; text-align:center; // NEW-DAWN-EDIT - ORIGINAL
		// 			color: #7c5b10; font-size: 150%; // NEW-DAWN-EDIT - ORIGINAL
		// 			text-shadow: 1px 1px 2px black, 0 0 1em black, 0 0 0.2em black; // NEW-DAWN-EDIT - ORIGINAL
		// 			font-family: "Nosfer", "Pterra";'>[text_to_show]</span>"} // NEW-DAWN-EDIT - ORIGINAL
		T.maptext = {"<span style='vertical-align:top; text-align:center;
					color: #7c5b10; font-size: 150%;
					text-shadow: 1px 1px 2px black, 0 0 1em black, 0 0 0.2em black;
					font-family: "New Dawn Title", "New Dawn Body";'>[text_to_show]</span>"}
		// [/NEW-DAWN-EDIT]
		T.maptext_width = 205
		T.maptext_height = 209
		T.maptext_x = 12
		T.maptext_y = -120
		playsound_local(src, 'sound/misc/newday.ogg', 60, FALSE)
		animate(T, alpha = 255, time = 10, easing = EASE_IN)
		addtimer(CALLBACK(src, PROC_REF(clear_area_text), T), 35)
		// thanks to kat for the idea here :)
		var/static/list/tip_or_quote_list = list(
			GLOB.time_change_tips,
			GLOB.time_change_quotes
		)
		// needed for ternary in addition to accessing list #
		var/modulo_day = (day_number%2)
		// OK. we're going to do an even-odd system. you alternate between tips or quotes. minimizes chat-spam, maximizes FLAVOR *AND* UTILITY!
		var/rumor_or_tip = pick(tip_or_quote_list[(modulo_day + 1)])

		to_chat(client, span_notice("[modulo_day ? "<b>" : "<i>"][rumor_or_tip][modulo_day ? "</b>" : "</i>"]"))
	else if(GLOB.tod == "day")
		playsound_local(src, 'sound/misc/midday.ogg', 100, FALSE)
	else if(GLOB.tod == "night")
		playsound_local(src, 'sound/misc/nightfall.ogg', 100, FALSE)

	var/atom/movable/screen/daynight/D = new()
	D.alpha = 0
	client.screen += D
	animate(D, alpha = 255, time = 20, easing = EASE_IN)
	addtimer(CALLBACK(src, PROC_REF(clear_time_icon), D), 30)


/proc/station_time_debug(force_set)
	if(isnum(force_set))
		SSticker.gametime_offset = force_set
		return
	SSticker.gametime_offset = rand(0, 864000)		//hours in day * minutes in hour * seconds in minute * deciseconds in second
	if(prob(50))
		SSticker.gametime_offset = FLOOR(SSticker.gametime_offset, 3600)
	else
		SSticker.gametime_offset = CEILING(SSticker.gametime_offset, 3600)

//returns timestamp in a sql and a not-quite-compliant ISO 8601 friendly format
/proc/SQLtime(timevar)
	return time2text(timevar || world.timeofday, "YYYY-MM-DD hh:mm:ss")


GLOBAL_VAR_INIT(midnight_rollovers, 0)
GLOBAL_VAR_INIT(rollovercheck_last_timeofday, 0)
/proc/update_midnight_rollover()
	if (world.timeofday < GLOB.rollovercheck_last_timeofday) //TIME IS GOING BACKWARDS!
		return GLOB.midnight_rollovers++
	return GLOB.midnight_rollovers

/proc/weekdayofthemonth()
	var/DD = text2num(time2text(world.timeofday, "DD"))	// get the current day
	switch(DD)
		if(8 to 13)
			return 2
		if(14 to 20)
			return 3
		if(21 to 27)
			return 4
		if(28 to INFINITY)
			return 5
		else
			return 1

//Takes a value of time in deciseconds.
//Returns a text value of that number in hours, minutes, or seconds.
// Return them in daes / hours, IC units
/proc/station_duration_text(real_time)
	var/station_time = real_time * SSticker.station_time_rate_multiplier
	var/daes = round(station_time / (24 HOURS), 1)
	if(daes >= 1)
		return "[daes] dae[daes != 1 ? "s" : ""]"
	var/hours = max(round(station_time / (1 HOURS), 1), 1)
	return "[hours] hour[hours != 1 ? "s" : ""]"

/proc/DisplayTimeText(time_value, round_seconds_to = 0.1)
	var/second = FLOOR(time_value * 0.1, round_seconds_to)
	if(!second)
		return "right now"
	if(second < 60)
		return "[second] second[(second != 1)? "s":""]"
	var/minute = FLOOR(second / 60, 1)
	second = FLOOR(MODULUS(second, 60), round_seconds_to)
	var/secondT
	if(second)
		secondT = " and [second] second[(second != 1)? "s":""]"
	if(minute < 60)
		return "[minute] minute[(minute != 1)? "s":""][secondT]"
	var/hour = FLOOR(minute / 60, 1)
	minute = MODULUS(minute, 60)
	var/minuteT
	if(minute)
		minuteT = " and [minute] minute[(minute != 1)? "s":""]"
	if(hour < 24)
		return "[hour] hour[(hour != 1)? "s":""][minuteT][secondT]"
	var/day = FLOOR(hour / 24, 1)
	hour = MODULUS(hour, 24)
	var/hourT
	if(hour)
		hourT = " and [hour] hour[(hour != 1)? "s":""]"
	return "[day] day[(day != 1)? "s":""][hourT][minuteT][secondT]"


/proc/daysSince(realtimev)
	return round((world.realtime - realtimev) / (24 HOURS))

//returns time diff of two times normalized to time_rate_multiplier
/proc/daytimeDiff(timeA, timeB)

	//if the time is less than station time, add 24 hours (MIDNIGHT_ROLLOVER)
	var/time_diff = timeA > timeB ? (timeB + 24 HOURS) - timeA : timeB - timeA
	return time_diff / SSticker.station_time_rate_multiplier // normalise with the time rate multiplier
