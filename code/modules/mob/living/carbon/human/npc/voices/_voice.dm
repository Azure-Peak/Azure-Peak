GLOBAL_LIST_INIT(npc_voices, build_npc_voices())

/proc/build_npc_voices()
	. = list()
	for(var/voice_type in subtypesof(/datum/npc_voice))
		.[voice_type] = new voice_type()

/datum/npc_voice
	var/list/engage
	var/list/taunt

/datum/npc_voice/proc/lines_for(event)
	switch(event)
		if(NPC_BARK_ENGAGE)
			return engage
		if(NPC_BARK_TAUNT)
			return taunt
