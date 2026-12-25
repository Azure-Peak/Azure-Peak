/atom/movable/weather_visual
	name = ""
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	plane = WEATHER_EFFECT_PLANE
	vis_flags = VIS_INHERIT_PLANE
	alpha = 0
	var/active = FALSE
	var/icon_large
	var/icon_small
	var/datum/weather_motion/motion
	var/list/atom/movable/weather_sprite/sprites
	var/tier

/atom/movable/weather_visual/Initialize(mapload)
	. = ..()
	var/list/view_size = getviewsize(world.view)
	pixel_x = -((view_size[1] - 1) / 2) * world.icon_size
	pixel_y = -((view_size[2] - 1) / 2) * world.icon_size

/atom/movable/weather_visual/proc/show_blocks(new_icon_large, new_icon_small, new_tier, new_color)
	icon_large = new_icon_large
	icon_small = new_icon_small
	tier = null
	set_tier(new_tier)
	fade_in(new_color)

/atom/movable/weather_visual/proc/show_sprites(motion_type, new_tier, new_color)
	motion = new motion_type
	tier = new_tier
	var/list/view_size = getviewsize(world.view)
	var/shown = motion.sprite_count(tier, view_size)
	sprites = list()
	for(var/i in 1 to motion.sprite_count(length(motion.densities), view_size))
		var/atom/movable/weather_sprite/sprite = new
		sprite.alpha = i <= shown ? 255 : 0
		sprite.start_motion(motion, view_size[1] * world.icon_size, view_size[2] * world.icon_size)
		sprites += sprite
	vis_contents = sprites.Copy(1, shown + 1)
	fade_in(new_color)

/atom/movable/weather_visual/proc/fade_in(new_color)
	color = new_color
	active = TRUE
	animate(src, alpha = 255, time = WEATHER_TILE_FADE_IN_TIME)

/atom/movable/weather_visual/proc/set_tier(new_tier)
	if(tier == new_tier)
		return
	tier = new_tier
	if(motion)
		set_sprite_count(motion.sprite_count(tier, getviewsize(world.view)))
		return
	var/list/blocks = list()
	add_blocks(blocks, icon_large, WEATHER_TILE_LATTICE_LARGE)
	add_blocks(blocks, icon_small, WEATHER_TILE_LATTICE_SMALL)
	overlays = blocks

/atom/movable/weather_visual/proc/add_blocks(list/blocks, block_icon, lattice)
	if(!block_icon)
		return
	var/list/view_size = getviewsize(world.view)
	var/block_size = lattice * world.icon_size
	for(var/offset_x = 0; offset_x < view_size[1] * world.icon_size; offset_x += block_size)
		for(var/offset_y = 0; offset_y < view_size[2] * world.icon_size; offset_y += block_size)
			var/mutable_appearance/block = mutable_appearance(block_icon, "[tier]")
			block.pixel_x = offset_x
			block.pixel_y = offset_y
			blocks += block

/atom/movable/weather_visual/proc/set_sprite_count(count)
	for(var/i in 1 to length(sprites))
		var/atom/movable/weather_sprite/sprite = sprites[i]
		if(i > count)
			sprite.fade_to(0)
			continue
		if(!(sprite in vis_contents))
			vis_contents += sprite
		sprite.fade_to(255)
	addtimer(CALLBACK(src, PROC_REF(drop_hidden_sprites)), WEATHER_SPRITE_FADE_TIME)

/atom/movable/weather_visual/proc/drop_hidden_sprites()
	for(var/atom/movable/weather_sprite/sprite as anything in sprites)
		if(!sprite.alpha)
			vis_contents -= sprite

/atom/movable/weather_visual/proc/fade_out()
	animate(src, alpha = 0, time = WEATHER_TILE_FADE_OUT_TIME)

/atom/movable/weather_visual/proc/clear()
	active = FALSE
	animate(src)
	alpha = 0
	overlays.Cut()
	vis_contents.Cut()
	QDEL_LIST(sprites)
	sprites = null
	QDEL_NULL(motion)
	icon_large = null
	icon_small = null
	color = null
	tier = null

/**
 * Shitty weather by Gomble
 * Causes weather to occur on a z level in certain area types
 *
 * The effects of weather occur across an entire z-level. For instance, lavaland has periodic ash storms that scorch most unprotected creatures.
 * Weather always occurs on different z levels at different times, regardless of weather type.
 * Can have custom durations, targets, and can automatically protect indoor areas.
 *
 */


/datum/weather

	// ==== Modify these ====

	/// name of weather
	var/name = "space wind"
	/// description of weather
	var/desc = "Heavy gusts of wind blanket the area, periodically knocking down anyone caught in the open."

	//messages to send at different severities
	var/list/weather_messages = list()

	// Sounds to play at different severities - order from lowest to highest
	var/list/weather_sounds = list()
	var/list/indoor_weather_sounds = list()

	//Scale volume with severity - good for if you only have 1 sound
	var/scale_vol_with_severity = FALSE

	var/tile_icon_large
	var/tile_icon_small
	var/tile_color
	var/sprite_motion


	/// See above - this is the lowest possible duration
	var/weather_duration_lower = 1 MINUTES
	/// See above - this is the highest possible duration
	var/weather_duration_upper = 3 MINUTES

	// Keep this between 1 and 100
	// Gentle rain shouldn't use the max rain wind speed, nor should a storm be a gentle breeze
	var/minSeverity = 1
	var/maxSeverity = 100
	//We will increase or decrease our severity by a random amount up to this value
	//If 0, we will pick a random value between min and max
	var/maxSeverityChange = 20
	//The number of times we will change our severity over the duration
	var/severitySteps = 5
	/// Used by mobs to prevent them from being affected by the weather
	var/immunity_type = TRAIT_WEATHER_IMMUNE
	/// Weight amongst other eligible weather. If zero, will never happen randomly.
	var/probability = 0

	/// The map weather type to target
	var/target_trait = WEATHER_RAIN

	// ==== Dont modify these ====

	//Times we have stepped severity
	var/severityStepsTaken = 0

	var/running = FALSE

	//Current severity - used for scaling effects, tile density, etc.
	var/severity = 0

	/// Whether a barometer can predict when the weather will happen
	var/barometer_predictable = FALSE
	/// For barometers to know when the next storm will hit
	var/next_hit_time = 0

	/// In deciseconds, how long the weather lasts once it begins
	var/weather_duration = 0

	/// assoc list of mob=looping_sound
	var/list/currentSounds = list()

	/// assoc list of mob=timestamp -> Next time we can send a message
	var/list/messagedMobs = list()

	/// How often (deciseconds) the heavy weather_act effect (soak/wash/etc) runs per mob
	var/weather_act_interval = 3 SECONDS
	/// assoc list of mob=timestamp -> Next time we may run weather_act on them
	var/list/actCooldowns = list()

	var/last_message = ""

/datum/weather/proc/severityMod()
	return max(0.3, severity / maxSeverity)

/datum/weather/proc/tile_tier()
	var/severity_mod = severityMod()
	if(severity_mod >= WEATHER_TILE_HEAVY_SEVERITY_MOD)
		return 3
	if(severity_mod >= WEATHER_TILE_MEDIUM_SEVERITY_MOD)
		return 2
	return 1
/*
* arbitrary effects to run every time the weather SS ticks
* for storms this might be a random chance for lightning, etc.
*/
/datum/weather/proc/tick()
	return

/datum/weather/Destroy()
	for(var/S in currentSounds)
		var/datum/looping_sound/looping_sound = currentSounds[S]
		if(istype(looping_sound))
			looping_sound.stop()
			qdel(looping_sound)
	return ..()

/**
 * Starts the actual weather and effects from it
 *
 * Updates area overlays and sends sounds and messages to mobs to notify them
 * Begins dealing effects from weather to mobs in the area
 *
 */
/datum/weather/proc/start(color)
	if(running)
		return //some cheeky git has started you early
	weather_duration = rand(weather_duration_lower, weather_duration_upper)
	running = TRUE
	addtimer(CALLBACK(src, PROC_REF(wind_down)), weather_duration)

	if(tile_icon_large)
		SSweather.show_weather_blocks(tile_icon_large, tile_icon_small, tile_tier(), color || tile_color)
	else if(sprite_motion)
		SSweather.show_weather_sprites(sprite_motion, tile_tier(), color || tile_color)

	//Always step severity to start
	ChangeSeverity()


/datum/weather/proc/ChangeSeverity()
	if(!running)
		return
	severityStepsTaken++

	if(maxSeverityChange == 0)
		severity = rand(minSeverity, maxSeverity)
	else
		var/newSeverity = severity + rand(-maxSeverityChange,maxSeverityChange)
		newSeverity = min(max(newSeverity,minSeverity), maxSeverity)
		severity = newSeverity


	if(tile_icon_large || sprite_motion)
		SSweather.set_weather_visual_tier(tile_tier())

	//Send new severity message if the message has changed
	if(last_message != scale_range_pick(minSeverity, maxSeverity, severity, weather_messages))
		messagedMobs = list()

	//Tick on
	if(severityStepsTaken < severitySteps)
		addtimer(CALLBACK(src, PROC_REF(ChangeSeverity)), weather_duration / severitySteps)


/**
 * Weather enters the winding down phase, stops effects
 *
 * Updates areas to be in the winding down phase
 * Sends sounds and messages to mobs to notify them
 *
 */
/datum/weather/proc/wind_down()
	severity = 0
	if(tile_icon_large || sprite_motion)
		SSweather.fade_weather_visual()
		addtimer(CALLBACK(src, PROC_REF(end)), WEATHER_TILE_FADE_OUT_TIME)



/**
 * Fully ends the weather
 *
 * Effects no longer occur and visuals are cleared
 * Removes weather from processing completely
 *
 */
/datum/weather/proc/end()
	running = FALSE
	for(var/mob/living/M in currentSounds)
		if(M.client)
			stop_weather_sound_effect(M)
	SSweather.stopWeather()


/**
 * Returns TRUE if the living mob can hear the weather (you might be immune, but you get to listen to the pitter patter)
 */
/datum/weather/proc/can_weather(mob/living/mob_to_check)
	var/datum/component/area_ambience/area_amb = mob_to_check.GetComponent(/datum/component/area_ambience)
	if(area_amb)
		return area_amb.is_outside

	var/turf/mob_turf = get_turf(mob_to_check)

	if(!mob_turf)
		return FALSE
	if(!mob_turf.outdoor_effect || mob_turf.outdoor_effect.weatherproof)
		return FALSE

	return TRUE

/**
 * Returns TRUE if the living mob can be affected by the weather
 */
/datum/weather/proc/can_weather_effect(mob/living/mob_to_check)

	//If mob is not in a turf
	var/turf/mob_turf = get_turf(mob_to_check)
	var/atom/loc_to_check = mob_to_check.loc
	while(loc_to_check != mob_turf)
		if((immunity_type && HAS_TRAIT(loc_to_check, immunity_type)) || HAS_TRAIT(loc_to_check, TRAIT_WEATHER_IMMUNE))
			return
		loc_to_check = loc_to_check.loc

	return TRUE

/**
 * Try to do weather effects - if we can hear sound, play it
 * If we are affected by weather (i.e damage), do effect and send severity message
 */
/datum/weather/proc/try_weather_act(mob/living/L)
	if(!L.mind)
		return
	if(!can_weather(L))
		weather_sound_effect(L, FALSE)
		messagedMobs[L] = 0 //resend a message next time they go outside
		return

	weather_sound_effect(L)
	if(can_weather_effect(L))
		if(!actCooldowns[L] || world.time >= actCooldowns[L])
			actCooldowns[L] = world.time + weather_act_interval
			weather_act(L)
		if(!messagedMobs[L] || world.time > messagedMobs[L])
			weather_message(L) //Try not to spam


//Overload with weather effects
/datum/weather/proc/weather_act(mob/living/L)
	return

//weather effects for objects
/datum/weather/proc/weather_obj_act(obj/L)
	if(can_weather_act_obj(L))
		L.weather = TRUE
		L.weather_act_on(target_trait, severity)
	else
		L.weather = FALSE

//Not using looping_sounds properly. somebody smart should fix this //actually this kind of works, just done a bit backwards
/datum/weather/proc/weather_sound_effect(mob/living/L, outside = TRUE)
	var/datum/looping_sound/currentSound = currentSounds[L]
	if(currentSound)
		//SET VOLUME
		if(scale_vol_with_severity)
			currentSound.volume = initial(currentSound.volume) * severityMod()
		if(!currentSound.loop_started) //don't restart already playing sounds
			currentSound.start()
		return

	var/tempSound

	if(!outside)
		tempSound = scale_range_pick(minSeverity, maxSeverity, severity, indoor_weather_sounds)
	else
		tempSound = scale_range_pick(minSeverity, maxSeverity, severity, weather_sounds)

	if(tempSound)
		currentSound = new tempSound(L, FALSE, TRUE, CHANNEL_WEATHER)
		currentSounds[L] = currentSound
		//SET VOLUME
		if(scale_vol_with_severity)
			currentSound.volume = initial(currentSound.volume) * severityMod()
		currentSound.start()

/datum/weather/proc/stop_weather_sound_effect(mob/living/L)
	var/datum/looping_sound/currentSound = currentSounds[L]
	if(currentSound)
		currentSounds[L] = null
		currentSound.stop()
		qdel(currentSound)

/datum/weather/proc/weather_message(mob/living/L)
	messagedMobs[L] = world.time + 30 SECONDS //Chunky delay - this spams otherwise - Severity changes and going indoors resets this timer
	last_message = scale_range_pick(minSeverity, maxSeverity, severity, weather_messages)
	if(last_message)
		to_chat(L, last_message)

/datum/weather/proc/can_weather_act_obj(obj/obj_to_check)
	var/turf/obj_turf = get_turf(obj_to_check)

	if(!obj_turf)
		return

	if(!obj_turf.outdoor_effect)
		return

	if(obj_turf.outdoor_effect?.weatherproof)
		return

	return TRUE

/client/proc/run_weather()
	set category = "Game Master.Events"
	set name = "Weather - Run"
	set desc = "Triggers a weather"


	if(!holder)
		return

	var/weather_type = input(usr, "Choose a weather", "Weather")	as null|anything in sortList(subtypesof(/datum/weather), /proc/cmp_typepaths_asc)
	if(!weather_type)
		return

	SSweather.run_weather(weather_type, TRUE)

	message_admins("[key_name_admin(usr)] started weather of type [weather_type].")
	log_admin("[key_name(usr)] started weather of type [weather_type].")
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Run Weather")

/client/proc/run_custom_weather()
	set category = "Game Master.Events"
	set name = "Weather - Run Colored"
	set desc = "Triggers a weather"



	if(!holder)
		return

	var/weather_type = input(usr, "Choose a weather", "Weather")	as null|anything in sortList(subtypesof(/datum/weather), /proc/cmp_typepaths_asc)
	if(!weather_type)
		return

	var/static/list/selectable_colors = list(
	"Base Rain" = "#ccffff",
	"Base Snow" = "#ffffff",
	"Black" = "#414143",
	"Olive" = "#98bf64",
	"Green" = "#428138",
	"Magenta" = "#962e5c",
	"Red" = "#a32121",
	"Gold" = "#f9a602"
	)

	var/color = input(usr, "Choose a weather color", "Weather")	as null|anything in selectable_colors
	if(!color )
		color = "#ccffff" //base rain color

	SSweather.run_weather(weather_type, TRUE, color)

	message_admins("[key_name_admin(usr)] started weather of type [weather_type].")
	log_admin("[key_name(usr)] started weather of type [weather_type].")
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Run Custom Weather")
