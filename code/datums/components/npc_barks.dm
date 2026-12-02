GLOBAL_LIST_INIT(npc_bark_rules, list(
	NPC_BARK_ENGAGE = list("chance" = NPC_BARK_ENGAGE_CHANCE, "cooldown" = NPC_BARK_ENGAGE_COOLDOWN),
	NPC_BARK_TAUNT = list("chance" = NPC_BARK_TAUNT_CHANCE, "cooldown" = NPC_BARK_TAUNT_COOLDOWN),
))

/datum/component/npc_barks
	var/datum/npc_voice/voice
	var/quiet_until = 0
	var/engage_ready_at = 0
	var/holding_target = FALSE
	var/list/event_ready_at = list()

/datum/component/npc_barks/Initialize(voice_type)
	if(!isliving(parent))
		return COMPONENT_INCOMPATIBLE
	voice = GLOB.npc_voices[voice_type]
	if(!voice)
		stack_trace("npc_barks given an unknown voice: [voice_type]")
		return COMPONENT_INCOMPATIBLE

/datum/component/npc_barks/RegisterWithParent()
	RegisterSignal(parent, COMSIG_LIVING_NPC_BARK, PROC_REF(on_bark))
	RegisterSignal(parent, COMSIG_AI_BLACKBOARD_KEY_SET(BB_BASIC_MOB_CURRENT_TARGET), PROC_REF(on_target_set))
	RegisterSignal(parent, COMSIG_AI_BLACKBOARD_KEY_CLEARED(BB_BASIC_MOB_CURRENT_TARGET), PROC_REF(on_target_cleared))

/datum/component/npc_barks/UnregisterFromParent()
	UnregisterSignal(parent, list(
		COMSIG_LIVING_NPC_BARK,
		COMSIG_AI_BLACKBOARD_KEY_SET(BB_BASIC_MOB_CURRENT_TARGET),
		COMSIG_AI_BLACKBOARD_KEY_CLEARED(BB_BASIC_MOB_CURRENT_TARGET),
	))

/datum/component/npc_barks/proc/on_bark(mob/living/source, event)
	SIGNAL_HANDLER
	bark(event)

/datum/component/npc_barks/proc/on_target_set(mob/living/source)
	SIGNAL_HANDLER
	holding_target = TRUE
	if(world.time < engage_ready_at)
		return
	var/atom/target = source.ai_controller?.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(isliving(target))
		bark(NPC_BARK_ENGAGE, target)

// Switching targets clears then sets the key, so a set right after a clear is the same fight.
/datum/component/npc_barks/proc/on_target_cleared(mob/living/source)
	SIGNAL_HANDLER
	if(!holding_target)
		return
	holding_target = FALSE
	engage_ready_at = world.time + NPC_BARK_ENGAGE_MEMORY

/datum/component/npc_barks/proc/bark(event, atom/point_at)
	var/mob/living/speaker = parent
	if(speaker.client || speaker.stat != CONSCIOUS || speaker.rogue_sneaking)
		return FALSE
	if(world.time < quiet_until || world.time < event_ready_at[event])
		return FALSE
	var/list/lines = voice.lines_for(event)
	if(!length(lines))
		return FALSE
	var/list/rules = GLOB.npc_bark_rules[event]
	if(!prob(rules["chance"]))
		return FALSE
	var/line = pick(lines)
	event_ready_at[event] = world.time + rules["cooldown"]
	quiet_until = world.time + NPC_BARK_PERSONAL_GAP
	hush_allies(speaker)
	AI_THINK(speaker, "BARK: [event] \"[line]\"")
	INVOKE_ASYNC(src, PROC_REF(speak), line, point_at)
	return TRUE

/datum/component/npc_barks/proc/hush_allies(mob/living/speaker)
	for(var/mob/living/ally in hearers(NPC_BARK_GROUP_RANGE, speaker))
		if(ally == speaker || !speaker.faction_check_mob(ally))
			continue
		var/datum/component/npc_barks/ally_barks = ally.GetComponent(/datum/component/npc_barks)
		if(ally_barks)
			ally_barks.quiet_until = max(ally_barks.quiet_until, world.time + NPC_BARK_GROUP_GAP)

/datum/component/npc_barks/proc/speak(line, atom/point_at)
	var/mob/living/speaker = parent
	speaker.say(line, forced = "npc bark", npc_speech = TRUE)
	if(point_at)
		speaker.linepoint(point_at)
