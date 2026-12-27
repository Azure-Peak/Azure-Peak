SUBSYSTEM_DEF(crediticons)
	name = "crediticons"
	wait = 6 SECONDS
	flags = SS_NO_INIT | SS_BACKGROUND
	priority = 1
	var/list/processing = list()
	var/list/currentrun = list()

/datum/controller/subsystem/crediticons/fire(resumed = 0)
	if (!resumed)
		src.currentrun = processing.Copy()

	//cache for sanic speed (lists are references anyways)
	var/list/currentrun = src.currentrun

	while (currentrun.len)
		var/queued_ckey = currentrun[currentrun.len]
		currentrun.len--
		var/client/queued_client = GLOB.directory[queued_ckey]
		var/mob/living/carbon/human/actor = queued_client?.mob
		if(!istype(actor) || QDELETED(actor))
			if (MC_TICK_CHECK)
				return
			continue
		actor.add_credit(processing[queued_ckey])
		processing -= queued_ckey
		return
