GLOBAL_LIST_INIT(vanderlin_weather, list(PARTICLEWEATHER_RAIN, PARTICLEWEATHER_BLOODRAIN, PARTICLEWEATHER_LEAVES))
SUBSYSTEM_DEF(ParticleWeather)
	name = "Particle Weather"
	flags = SS_BACKGROUND
	wait = 10
	runlevels = RUNLEVEL_GAME
	var/list/elligble_weather = list()
	var/datum/particle_weather/runningWeather
	// var/list/next_hit = list() //Used by barometers to know when the next storm is coming

	var/particles/weather/particleEffect
	var/obj/weatherEffect
	var/atom/movable/fog_visual/fog_visual
	var/list/atom/movable/screen/plane_master/weather_effect/weather_planes = list()
	var/list/atom/movable/weather_tile/weather_tiles
	var/list/weather_tile_variants = list()
	var/list/weather_tile_phases = list()

	var/list/turfs_to_process = list()
	var/list/weathered_turfs = list()

	var/list/currentrun_mobs
	var/list/currentrun_objs

	var/obj_act_interval = 3 SECONDS
	var/next_obj_act = 0

/datum/controller/subsystem/ParticleWeather/fire(resumed = FALSE)
	// process active weather
	if(!runningWeather || !runningWeather.running)
		return

	if(!resumed)
		runningWeather.tick()
		currentrun_mobs = GLOB.player_list.Copy()
		// Every registered obj's weather_act_on() gates on PARTICLEWEATHER_RAIN, and target_trait is
		// what we pass it - so only rain-trait weather (incl. fog) can affect objs. Skip the whole
		// sweep for leaves/snow/blood rain, and throttle it otherwise.
		if(runningWeather.target_trait == PARTICLEWEATHER_RAIN && world.time >= next_obj_act)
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
/datum/controller/subsystem/ParticleWeather/Initialize(start_timeofday)
	for(var/V in subtypesof(/datum/particle_weather))
		var/datum/particle_weather/W = V
		var/probability = initial(W.probability)
		var/target_trait = initial(W.target_trait)

		// any weather with a probability set may occur at random
		if (prob(probability) && (target_trait in GLOB.vanderlin_weather)) //TODO VANDERLIN: Map trait this.
			LAZYINITLIST(elligble_weather)
			elligble_weather[W] = probability
	return ..()

/datum/controller/subsystem/ParticleWeather/proc/run_weather(datum/particle_weather/weather_datum_type, force = 0, color)
	if(runningWeather)
		if(force)
			runningWeather.end()
		else
			return
	if (istext(weather_datum_type))
		for (var/V in subtypesof(/datum/particle_weather))
			var/datum/particle_weather/W = V
			if (initial(W.name) == weather_datum_type)
				weather_datum_type = V
				break
	if (!ispath(weather_datum_type, /datum/particle_weather))
		CRASH("run_weather called with invalid weather_datum_type: [weather_datum_type || "null"]")

	runningWeather = new weather_datum_type()

	if(force)
		runningWeather.start(color)
	else
		var/randTime = rand(0, 6000) + initial(runningWeather.weather_duration_upper)
		addtimer(CALLBACK(runningWeather, /datum/particle_weather/proc/start), randTime, TIMER_UNIQUE|TIMER_STOPPABLE) //Around 0-10 minutes between weathers


/datum/controller/subsystem/ParticleWeather/proc/make_eligible(possible_weather)
	elligble_weather = possible_weather
//	next_hit = null

/datum/controller/subsystem/ParticleWeather/proc/getweatherEffect()
	if(!weatherEffect)
		weatherEffect = new /obj()
		weatherEffect.particles = particleEffect
		weatherEffect.filters += filter(type="alpha", render_source=WEATHER_RENDER_TARGET)
		weatherEffect.mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	return weatherEffect

/datum/controller/subsystem/ParticleWeather/proc/get_fog_visual()
	if(!fog_visual)
		fog_visual = new
	return fog_visual

/datum/controller/subsystem/ParticleWeather/proc/show_fog(color_low, color_high, max_alpha)
	var/atom/movable/fog_visual/visual = get_fog_visual()
	visual.show(color_low, color_high, max_alpha)
	for(var/atom/movable/screen/plane_master/weather_effect/weather_plane as anything in weather_planes)
		weather_plane.apply_fog_masks()

/datum/controller/subsystem/ParticleWeather/proc/fade_fog()
	fog_visual?.fade_out()

/datum/controller/subsystem/ParticleWeather/proc/clear_fog()
	if(!fog_visual?.active)
		return
	fog_visual.clear()
	for(var/atom/movable/screen/plane_master/weather_effect/weather_plane as anything in weather_planes)
		weather_plane.remove_fog_masks()

/datum/controller/subsystem/ParticleWeather/proc/get_weather_tiles()
	if(!weather_tiles)
		weather_tiles = list()
		for(var/slot in 0 to WEATHER_TILE_VARIANTS * WEATHER_TILE_ROWS - 1)
			var/atom/movable/weather_tile/tile = new
			tile.slot = slot
			weather_tiles += tile
	return weather_tiles

/datum/controller/subsystem/ParticleWeather/proc/get_weather_tile(turf/target)
	while(length(weather_tile_variants) < target.x)
		weather_tile_variants += rand(0, WEATHER_TILE_VARIANTS - 1)
		weather_tile_phases += rand(0, WEATHER_TILE_ROWS - 1)
	var/row = (target.y + weather_tile_phases[target.x]) % WEATHER_TILE_ROWS
	var/list/tiles = get_weather_tiles()
	return tiles[weather_tile_variants[target.x] + row * WEATHER_TILE_VARIANTS + 1]

/datum/controller/subsystem/ParticleWeather/proc/show_weather_tiles(kind, tier, tile_color)
	for(var/atom/movable/weather_tile/tile as anything in get_weather_tiles())
		tile.show(kind, tier, tile_color)

/datum/controller/subsystem/ParticleWeather/proc/set_weather_tile_tier(tier)
	for(var/atom/movable/weather_tile/tile as anything in weather_tiles)
		tile.set_tier(tier)

/datum/controller/subsystem/ParticleWeather/proc/fade_weather_tiles()
	for(var/atom/movable/weather_tile/tile as anything in weather_tiles)
		tile.fade_out()

/datum/controller/subsystem/ParticleWeather/proc/clear_weather_tiles()
	for(var/atom/movable/weather_tile/tile as anything in weather_tiles)
		tile.clear()

/datum/controller/subsystem/ParticleWeather/proc/SetparticleEffect(particles/P, blend_type, filter_type, color, secondary_filter_type)
	particleEffect = P
	weatherEffect.particles = particleEffect
	if(color)
		weatherEffect.color = color
	if(!blend_type)
		weatherEffect.blend_mode = BLEND_DEFAULT
	else
		weatherEffect.blend_mode = blend_type
	weatherEffect.filters = list()
	weatherEffect.filters += filter(type="alpha", render_source=WEATHER_RENDER_TARGET)
	if(filter_type)
		weatherEffect.filters += filter_type
	if(secondary_filter_type)
		weatherEffect.filters += secondary_filter_type

/datum/controller/subsystem/ParticleWeather/proc/stopWeather()
	for(var/obj/act_on as anything in GLOB.weather_act_upon_list)
		act_on.weather = FALSE
	clear_fog()
	clear_weather_tiles()
	weatherEffect.particles = null
	QDEL_NULL(runningWeather)
	QDEL_NULL(particleEffect)
