GLOBAL_LIST_INIT(npc_bark_rules, list(
	NPC_BARK_ENGAGE = list("chance" = NPC_BARK_ALWAYS, "cooldown" = NPC_BARK_CD_LONG),
	NPC_BARK_FOUND_TARGET = list("chance" = NPC_BARK_OFTEN, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_LOST_TARGET = list("chance" = NPC_BARK_OFTEN, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_GAVE_UP = list("chance" = NPC_BARK_OFTEN, "cooldown" = NPC_BARK_CD_LONG),
	NPC_BARK_LET_GO = list("chance" = NPC_BARK_ALWAYS, "cooldown" = NPC_BARK_CD_LONG, "urgent" = TRUE),
	NPC_BARK_TARGET_FLED = list("chance" = NPC_BARK_OFTEN, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_CALL_HELP = list("chance" = NPC_BARK_ALWAYS, "cooldown" = NPC_BARK_CD_SHORT, "urgent" = TRUE),
	NPC_BARK_SAW_CASTER = list("chance" = NPC_BARK_ALWAYS, "cooldown" = NPC_BARK_CD_MEDIUM, "urgent" = TRUE, "order" = TRUE),
	NPC_BARK_SAW_PRIEST = list("chance" = NPC_BARK_ALWAYS, "cooldown" = NPC_BARK_CD_MEDIUM, "urgent" = TRUE, "order" = TRUE),
	NPC_BARK_SAW_ARCHER = list("chance" = NPC_BARK_ALWAYS, "cooldown" = NPC_BARK_CD_MEDIUM, "urgent" = TRUE, "order" = TRUE),
	NPC_BARK_WEAKPOINT = list("chance" = NPC_BARK_ALWAYS, "cooldown" = NPC_BARK_CD_MEDIUM, "urgent" = TRUE, "order" = TRUE),
	NPC_BARK_ARMOR_READ = list("chance" = NPC_BARK_OFTEN, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_AIM = list("chance" = NPC_BARK_SOMETIMES, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_CAST = list("chance" = NPC_BARK_SOMETIMES, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_THROW_ITEM = list("chance" = NPC_BARK_OFTEN, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_KICK = list("chance" = NPC_BARK_SOMETIMES, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_LEAP = list("chance" = NPC_BARK_OFTEN, "cooldown" = NPC_BARK_CD_SHORT),
	NPC_BARK_SPECIAL = list("chance" = NPC_BARK_SOMETIMES, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_TARGET_STAGGERED = list("chance" = NPC_BARK_OFTEN, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_WOUNDED_TARGET = list("chance" = NPC_BARK_SOMETIMES, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_TARGET_DOWN = list("chance" = NPC_BARK_OFTEN, "cooldown" = NPC_BARK_CD_LONG),
	NPC_BARK_DEFENDED = list("chance" = NPC_BARK_SOMETIMES, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_ATTACK_EVADED = list("chance" = NPC_BARK_ALWAYS, "cooldown" = NPC_BARK_CD_MEDIUM, "urgent" = TRUE),
	NPC_BARK_OUTPLAYED = list("chance" = NPC_BARK_ALWAYS, "cooldown" = NPC_BARK_CD_MEDIUM, "urgent" = TRUE),
	NPC_BARK_CRIT_TAKEN = list("chance" = NPC_BARK_ALWAYS, "cooldown" = NPC_BARK_CD_MEDIUM, "urgent" = TRUE),
	NPC_BARK_DODGED_SHOT = list("chance" = NPC_BARK_OFTEN, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_HIT_HEAVY = list("chance" = NPC_BARK_OFTEN, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_ARMOR_HELD = list("chance" = NPC_BARK_SOMETIMES, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_GRABBED = list("chance" = NPC_BARK_OFTEN, "cooldown" = NPC_BARK_CD_MEDIUM, "urgent" = TRUE),
	NPC_BARK_BROKE_FREE = list("chance" = NPC_BARK_OFTEN, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_ALLY_DOWN = list("chance" = NPC_BARK_OFTEN, "cooldown" = NPC_BARK_CD_MEDIUM, "urgent" = TRUE),
	NPC_BARK_LAST_STANDING = list("chance" = NPC_BARK_ALWAYS, "cooldown" = NPC_BARK_CD_LONG, "urgent" = TRUE),
	NPC_BARK_TAUNT = list("chance" = NPC_BARK_RARELY, "cooldown" = NPC_BARK_CD_MEDIUM),
	NPC_BARK_IDLE = list("chance" = NPC_BARK_IDLE_CHANCE, "cooldown" = NPC_BARK_CD_IDLE),
))

/datum/component/npc_barks
	var/datum/npc_voice/voice
	var/next_bark_at = 0
	var/last_spoke_at = -1
	var/hushed_until = 0
	var/engage_ready_at = 0
	var/datum/weakref/held_target_ref
	var/datum/weakref/lost_target_ref
	var/lost_target_at = 0
	var/list/event_ready_at = list()
	var/list/heard_until = list()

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
	RegisterSignal(parent, COMSIG_MOB_DEATH, PROC_REF(on_death))
	RegisterSignal(parent, COMSIG_LIVING_DEFENDED, PROC_REF(on_defended))
	RegisterSignal(parent, COMSIG_LIVING_ATTACK_DEFENDED, PROC_REF(on_attack_defended))
	RegisterSignals(parent, list(COMSIG_LIVING_RIPOSTED, COMSIG_LIVING_BAITED), PROC_REF(on_outplayed))
	RegisterSignal(parent, COMSIG_LIVING_CRIT_TAKEN, PROC_REF(on_crit_taken))
	RegisterSignal(parent, COMSIG_CARBON_DAMAGE_AFTER_ARMOR, PROC_REF(on_damage_after_armor))

/datum/component/npc_barks/UnregisterFromParent()
	UnregisterSignal(parent, list(
		COMSIG_LIVING_NPC_BARK,
		COMSIG_AI_BLACKBOARD_KEY_SET(BB_BASIC_MOB_CURRENT_TARGET),
		COMSIG_AI_BLACKBOARD_KEY_CLEARED(BB_BASIC_MOB_CURRENT_TARGET),
		COMSIG_MOB_DEATH,
		COMSIG_LIVING_DEFENDED,
		COMSIG_LIVING_ATTACK_DEFENDED,
		COMSIG_LIVING_RIPOSTED,
		COMSIG_LIVING_BAITED,
		COMSIG_LIVING_CRIT_TAKEN,
		COMSIG_CARBON_DAMAGE_AFTER_ARMOR,
	))

/datum/component/npc_barks/proc/on_bark(mob/living/source, event, atom/subject, detail, obj/item/item)
	SIGNAL_HANDLER
	if(bark(event, subject, detail, item))
		return COMPONENT_NPC_BARKED

/datum/component/npc_barks/proc/on_target_set(mob/living/source)
	SIGNAL_HANDLER
	var/atom/target = source.ai_controller?.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(!isliving(target))
		return
	held_target_ref = WEAKREF(target)
	if(world.time >= engage_ready_at)
		bark(NPC_BARK_ENGAGE, target, point_at = target)
	else if(world.time > lost_target_at && target == lost_target_ref?.resolve())
		bark(NPC_BARK_FOUND_TARGET, target, point_at = target)

// Setting the key always clears it first, so a set in the same tick as a clear is the same fight.
/datum/component/npc_barks/proc/on_target_cleared(mob/living/source)
	SIGNAL_HANDLER
	if(!held_target_ref)
		return
	lost_target_ref = held_target_ref
	lost_target_at = world.time
	held_target_ref = null
	engage_ready_at = world.time + NPC_BARK_ENGAGE_MEMORY

/datum/component/npc_barks/proc/on_defended(mob/living/source, mob/living/attacker)
	SIGNAL_HANDLER
	bark(NPC_BARK_DEFENDED, attacker)

/datum/component/npc_barks/proc/on_attack_defended(mob/living/source, mob/living/defender)
	SIGNAL_HANDLER
	bark(NPC_BARK_ATTACK_EVADED, defender)

/datum/component/npc_barks/proc/on_outplayed(mob/living/source, mob/living/opponent)
	SIGNAL_HANDLER
	bark(NPC_BARK_OUTPLAYED, opponent)

/datum/component/npc_barks/proc/on_crit_taken(mob/living/source, mob/living/attacker)
	SIGNAL_HANDLER
	bark(NPC_BARK_CRIT_TAKEN, attacker)

/datum/component/npc_barks/proc/on_damage_after_armor(mob/living/source, damage, damagetype, def_zone, blocked)
	SIGNAL_HANDLER
	if(damagetype != BRUTE && damagetype != BURN)
		return
	if(damage <= 0)
		if(blocked > 0)
			bark(NPC_BARK_ARMOR_HELD)
		return
	if(damage >= source.maxHealth * NPC_BARK_HEAVY_HIT_RATIO)
		bark(NPC_BARK_HIT_HEAVY)

/datum/component/npc_barks/proc/on_death(mob/living/source)
	SIGNAL_HANDLER
	if(source.client)
		return
	var/list/allies = list()
	for(var/mob/living/ally in hearers(NPC_BARK_GROUP_RANGE, source))
		if(ally != source && ally.stat == CONSCIOUS && !ally.client && source.faction_check_mob(ally))
			allies += ally
	if(prob(voice.death_chance))
		var/death_line = voice.pick_death_line(length(allies), is_outnumbered(source))
		if(death_line)
			source.visible_message(span_say("[source] gasps, \"[death_line]\""))
	var/witness_event = length(allies) == 1 ? NPC_BARK_LAST_STANDING : NPC_BARK_ALLY_DOWN
	for(var/mob/living/ally as anything in shuffle(allies))
		var/datum/component/npc_barks/ally_barks = ally.GetComponent(/datum/component/npc_barks)
		if(ally_barks?.bark(witness_event, source))
			return

/datum/component/npc_barks/proc/is_outnumbered(mob/living/source)
	var/enemies = 0
	for(var/mob/living/enemy in view(NPC_BARK_OUTNUMBERED_RANGE, source))
		if(enemy == source || enemy.stat != CONSCIOUS || source.faction_check_mob(enemy))
			continue
		if(enemy.client || enemy.ai_controller?.blackboard[BB_BASIC_MOB_CURRENT_TARGET] == source)
			enemies++
	return enemies >= 2

/datum/component/npc_barks/proc/bark(event, atom/subject, detail, obj/item/item, atom/point_at)
	var/mob/living/speaker = parent
	if(speaker.client || speaker.stat != CONSCIOUS || speaker.rogue_sneaking || world.time == last_spoke_at)
		return FALSE
	var/list/rules = GLOB.npc_bark_rules[event]
	if(!rules || world.time < event_ready_at[event] || world.time < heard_until["[event][REF(subject)]"])
		return FALSE
	if(!rules["urgent"] && world.time < max(next_bark_at, hushed_until))
		return FALSE
	if(!prob(rules["chance"]))
		return FALSE
	var/line = voice.pick_line(event, detail)
	if(line)
		line = voice.fill_tokens(line, subject, detail, item)
	if(!line)
		return FALSE
	if(!point_at && rules["order"] && ismob(subject))
		point_at = subject
	event_ready_at[event] = world.time + rules["cooldown"]
	next_bark_at = world.time + NPC_BARK_PERSONAL_GAP
	last_spoke_at = world.time
	spread_bark(speaker, event, subject, rules["order"])
	AI_THINK(speaker, "BARK: [event] \"[line]\"")
	INVOKE_ASYNC(src, PROC_REF(speak), line, point_at)
	return TRUE

/datum/component/npc_barks/proc/spread_bark(mob/living/speaker, event, atom/subject, is_order)
	for(var/mob/living/listener in hearers(NPC_BARK_GROUP_RANGE, speaker))
		if(listener.client || listener.stat != CONSCIOUS)
			continue
		if(listener != speaker)
			if(!speaker.faction_check_mob(listener))
				continue
			var/datum/component/npc_barks/listener_barks = listener.GetComponent(/datum/component/npc_barks)
			if(listener_barks)
				listener_barks.hushed_until = max(listener_barks.hushed_until, world.time + NPC_BARK_GROUP_GAP)
				listener_barks.heard_until["[event][REF(subject)]"] = world.time + NPC_BARK_CALLOUT_SHARE
		if(is_order && istype(listener.ai_controller, /datum/ai_controller/human_npc))
			var/datum/ai_controller/human_npc/listener_ai = listener.ai_controller
			listener_ai.hear_order(event, speaker, subject)

/datum/component/npc_barks/proc/speak(line, atom/point_at)
	var/mob/living/speaker = parent
	speaker.say(line, forced = "npc bark", npc_speech = TRUE)
	if(point_at)
		speaker.linepoint(point_at)
