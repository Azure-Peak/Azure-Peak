GLOBAL_LIST_INIT(vanderlin_weather, list(WEATHER_RAIN, WEATHER_BLOODRAIN, WEATHER_LEAVES))
SUBSYSTEM_DEF(weather)
	name = "Weather"
	flags = SS_BACKGROUND
	wait = 10
	runlevels = RUNLEVEL_GAME
	var/list/elligble_weather = list()
	var/datum/weather/runningWeather
	// var/list/next_hit = list() //Used by barometers to know when the next storm is coming

	var/atom/movable/fog_visual/fog_visual
	var/list/atom/movable/screen/plane_master/weather_effect/weather_planes = list()
	var/atom/movable/weather_visual/weather_visual

	var/list/turfs_to_process = list()
	var/list/weathered_turfs = list()

	var/list/currentrun_mobs
	var/list/currentrun_objs

	var/obj_act_interval = 3 SECONDS
	var/next_obj_act = 0

/datum/controller/subsystem/weather/fire(resumed = FALSE)
	// process active weather
	if(!runningWeather || !runningWeather.running)
		return

	if(!resumed)
		runningWeather.tick()
		currentrun_mobs = GLOB.player_list.Copy()
		// Every registered obj's weather_act_on() gates on WEATHER_RAIN, and target_trait is
		// what we pass it - so only rain-trait weather (incl. fog) can affect objs. Skip the whole
		// sweep for leaves/snow/blood rain, and throttle it otherwise.
		if(runningWeather.target_trait == WEATHER_RAIN && world.time >= next_obj_act)
			next_obj_act = world.time + obj_act_interval
			currentrun_objs = GLOB.weather_act_upon_list.Copy()
		else
			currentrun_objs = null

	var/list/curr_mobs = currentrun_mobs
	while(curr_mobs.len)
		var/mob/act_on = curr_mobs[curr_mobs.len]
		curr_mobs.len--
		if(isliving(act_on))
			runningWeather.try_weather_act(act_on)
		if(MC_TICK_CHECK)
			return

	var/list/curr_objs = currentrun_objs
	while(curr_objs?.len)
		var/obj/act_on = curr_objs[curr_objs.len]
		curr_objs.len--
		runningWeather.weather_obj_act(act_on)
		if(MC_TICK_CHECK)
			return


//This has been mangled - currently only supports 1 weather effect serverwide so I can finish this
/datum/controller/subsystem/weather/Initialize(start_timeofday)
	for(var/V in subtypesof(/datum/weather))
		var/datum/weather/W = V
		var/probability = initial(W.probability)
		var/target_trait = initial(W.target_trait)

		// any weather with a probability set may occur at random
		if (prob(probability) && (target_trait in GLOB.vanderlin_weather)) //TODO VANDERLIN: Map trait this.
			LAZYINITLIST(elligble_weather)
			elligble_weather[W] = probability
	return ..()

/datum/controller/subsystem/weather/proc/run_weather(datum/weather/weather_datum_type, force = 0, color)
	if(runningWeather)
		if(force)
			runningWeather.end()
		else
			return
	if (istext(weather_datum_type))
		for (var/V in subtypesof(/datum/weather))
			var/datum/weather/W = V
			if (initial(W.name) == weather_datum_type)
				weather_datum_type = V
				break
	if (!ispath(weather_datum_type, /datum/weather))
		CRASH("run_weather called with invalid weather_datum_type: [weather_datum_type || "null"]")

	runningWeather = new weather_datum_type()

	if(force)
		runningWeather.start(color)
	else
		var/randTime = rand(0, 6000) + initial(runningWeather.weather_duration_upper)
		addtimer(CALLBACK(runningWeather, /datum/weather/proc/start), randTime, TIMER_UNIQUE|TIMER_STOPPABLE) //Around 0-10 minutes between weathers


/datum/controller/subsystem/weather/proc/make_eligible(possible_weather)
	elligble_weather = possible_weather
//	next_hit = null

/datum/controller/subsystem/weather/proc/get_fog_visual()
	if(!fog_visual)
		fog_visual = new
	return fog_visual

/datum/controller/subsystem/weather/proc/show_fog(color_low, color_high, max_alpha)
	var/atom/movable/fog_visual/visual = get_fog_visual()
	visual.show(color_low, color_high, max_alpha)
	update_weather_masks()

/datum/controller/subsystem/weather/proc/fade_fog()
	fog_visual?.fade_out()

/datum/controller/subsystem/weather/proc/clear_fog()
	if(!fog_visual?.active)
		return
	fog_visual.clear()
	update_weather_masks()

/datum/controller/subsystem/weather/proc/get_weather_visual()
	if(!weather_visual)
		weather_visual = new
	return weather_visual

/datum/controller/subsystem/weather/proc/show_weather_blocks(icon_large, icon_small, tier, tile_color)
	var/atom/movable/weather_visual/visual = get_weather_visual()
	visual.show_blocks(icon_large, icon_small, tier, tile_color)
	update_weather_masks()

/datum/controller/subsystem/weather/proc/show_weather_sprites(motion_type, tier, tile_color)
	var/atom/movable/weather_visual/visual = get_weather_visual()
	visual.show_sprites(motion_type, tier, tile_color)
	update_weather_masks()

/datum/controller/subsystem/weather/proc/set_weather_visual_tier(tier)
	weather_visual?.set_tier(tier)

/datum/controller/subsystem/weather/proc/fade_weather_visual()
	weather_visual?.fade_out()

/datum/controller/subsystem/weather/proc/clear_weather_visual()
	if(!weather_visual?.active)
		return
	weather_visual.clear()
	update_weather_masks()

/datum/controller/subsystem/weather/proc/update_weather_masks()
	for(var/atom/movable/screen/plane_master/weather_effect/weather_plane as anything in weather_planes)
		weather_plane.update_masks()

/datum/controller/subsystem/weather/proc/stopWeather()
	for(var/obj/act_on as anything in GLOB.weather_act_upon_list)
		act_on.weather = FALSE
	clear_fog()
	clear_weather_visual()
	QDEL_NULL(runningWeather)
