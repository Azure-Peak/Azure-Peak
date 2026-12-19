
//Used for all kinds of weather, ex. lavaland ash storms.
SUBSYSTEM_DEF(weather)
	name = "Weather"
	priority = 1
	wait = 1
	runlevels = RUNLEVEL_GAME
	var/list/processing = list()
	var/list/currentrun = list()
	processing_flag = PROCESSING_WEATHER


/datum/controller/subsystem/weather/fire(resumed = 0)
	if (!resumed)
		currentrun = processing.Copy()
	var/list/current_run = currentrun

	while(current_run.len)
		var/atom/thing = current_run[current_run.len]
		current_run.len--
		if(!thing || QDELETED(thing))
			processing -= thing
		else
			STOP_PROCESSING(src, thing)
		if(MC_TICK_CHECK)
			return
