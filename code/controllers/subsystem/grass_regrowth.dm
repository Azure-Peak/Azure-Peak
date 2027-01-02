// System for regorwing grass after it has been grazed or cut down. FIFO. Stop on the first ineligible grass to save performance.
SUBSYSTEM_DEF(grass_regrowth)
	name = "Grass Regrowth"
	priority = FIRE_PRIORITY_SLOW_OBJECTS
	flags = SS_NO_INIT | SS_BACKGROUND
	runlevels = RUNLEVEL_GAME
	wait = GRASS_REGROW_CHECK
	var/list/stubble_queue = list()

/datum/controller/subsystem/grass_regrowth/fire(resumed)
	var/regrown = 0
	for(var/obj/structure/flora/grass_stubble/stubble as anything in stubble_queue)
		if(world.time < stubble.regrows_at)
			break
		regrown++
		stubble.regrow()
		if(MC_TICK_CHECK)
			break
	if(regrown)
		stubble_queue.Cut(1, regrown + 1)
