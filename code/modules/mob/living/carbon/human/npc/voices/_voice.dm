GLOBAL_LIST_INIT(npc_voices, build_npc_voices())

/proc/build_npc_voices()
	. = list()
	for(var/datum/npc_voice/voice_type as anything in subtypesof(/datum/npc_voice))
		if(IS_ABSTRACT(voice_type))
			continue
		.[voice_type] = new voice_type()

/datum/npc_voice
	abstract_type = /datum/npc_voice
	var/death_chance = NPC_BARK_DEATH_CHANCE
	var/parent_voice
	var/language
	var/list/engage
	var/list/taunt
	var/list/idle
	var/list/call_help
	var/list/saw_caster
	var/list/saw_priest
	var/list/saw_archer
	var/list/lost_target
	var/list/found_target
	var/list/gave_up
	var/list/target_fled
	var/list/weakpoint
	var/list/weakpoint_by_part
	var/list/armor_read
	var/list/armor_read_by_blade
	var/list/aim
	var/list/cast
	var/list/throw_item
	var/list/kick
	var/list/leap
	var/list/special
	var/list/target_staggered
	var/list/wounded_target
	var/list/target_down
	var/list/defended
	var/list/attack_evaded
	var/list/outplayed
	var/list/dodged_shot
	var/list/hit_heavy
	var/list/armor_held
	var/list/grabbed
	var/list/broke_free
	var/list/ally_down
	var/list/last_standing
	var/list/death
	var/list/death_allies_up
	var/list/death_outnumbered

/datum/npc_voice/proc/lines_for(event, detail)
	switch(event)
		if(NPC_BARK_ENGAGE)
			return engage
		if(NPC_BARK_TAUNT)
			return taunt
		if(NPC_BARK_IDLE)
			return idle
		if(NPC_BARK_CALL_HELP)
			return call_help
		if(NPC_BARK_SAW_CASTER)
			return saw_caster
		if(NPC_BARK_SAW_PRIEST)
			return saw_priest
		if(NPC_BARK_SAW_ARCHER)
			return saw_archer
		if(NPC_BARK_LOST_TARGET)
			return lost_target
		if(NPC_BARK_FOUND_TARGET)
			return found_target
		if(NPC_BARK_GAVE_UP, NPC_BARK_LET_GO)
			return gave_up
		if(NPC_BARK_TARGET_FLED)
			return target_fled
		if(NPC_BARK_WEAKPOINT)
			return keyed_lines(weakpoint_by_part, body_part_word(detail)) || weakpoint
		if(NPC_BARK_ARMOR_READ)
			return keyed_lines(armor_read_by_blade, blade_word(detail)) || armor_read
		if(NPC_BARK_AIM)
			return aim
		if(NPC_BARK_CAST)
			return cast
		if(NPC_BARK_THROW_ITEM)
			return throw_item
		if(NPC_BARK_KICK)
			return kick
		if(NPC_BARK_LEAP)
			return leap
		if(NPC_BARK_SPECIAL)
			return special
		if(NPC_BARK_TARGET_STAGGERED)
			return target_staggered
		if(NPC_BARK_WOUNDED_TARGET)
			return wounded_target
		if(NPC_BARK_TARGET_DOWN)
			return target_down
		if(NPC_BARK_DEFENDED)
			return defended
		if(NPC_BARK_ATTACK_EVADED)
			return attack_evaded
		if(NPC_BARK_OUTPLAYED)
			return outplayed
		if(NPC_BARK_DODGED_SHOT)
			return dodged_shot
		if(NPC_BARK_HIT_HEAVY, NPC_BARK_CRIT_TAKEN)
			return hit_heavy
		if(NPC_BARK_ARMOR_HELD)
			return armor_held
		if(NPC_BARK_GRABBED)
			return grabbed
		if(NPC_BARK_BROKE_FREE)
			return broke_free
		if(NPC_BARK_ALLY_DOWN)
			return ally_down
		if(NPC_BARK_LAST_STANDING)
			return last_standing

/datum/npc_voice/proc/keyed_lines(list/table, key)
	if(!table || !key)
		return null
	return table[key]

/datum/npc_voice/proc/fill_tokens(line, atom/subject, detail, obj/item/item)
	if(!findtext(line, "%"))
		return line
	var/list/words = list(
		"theyre" = subject ? subject.p_theyre() : "they're",
		"they" = subject ? subject.p_they() : "they",
		"them" = subject ? subject.p_them() : "them",
		"their" = subject ? subject.p_their() : "their",
		"part" = istext(detail) ? parse_zone(detail) : null,
		"armor" = item ? "[item]" : null,
	)
	for(var/token in words)
		if(!findtext(line, "%[token]"))
			continue
		var/word = words[token]
		if(!word)
			return null
		line = replacetextEx(line, "%[uppertext(token)]", uppertext(word))
		line = replacetextEx(line, "%[capitalize(token)]", capitalize(word))
		line = replacetextEx(line, "%[token]", word)
	return line

/datum/npc_voice/proc/pick_line(event, detail)
	var/datum/npc_voice/parent = GLOB.npc_voices[parent_voice]
	return pick_pooled(lines_for(event, detail), parent?.lines_for(event, detail), TRUE)

// Death lines print as an emote, so a language prefix would show up raw.
/datum/npc_voice/proc/pick_death_line(has_allies, outnumbered)
	var/datum/npc_voice/parent = GLOB.npc_voices[parent_voice]
	if(outnumbered)
		. = pick_pooled(death_outnumbered, parent?.death_outnumbered)
	if(!. && has_allies)
		. = pick_pooled(death_allies_up, parent?.death_allies_up)
	if(!.)
		. = pick_pooled(death, parent?.death)

/datum/npc_voice/proc/pick_pooled(list/own, list/inherited, use_language = FALSE)
	var/own_count = length(own)
	var/total = own_count + length(inherited)
	if(!total)
		return null
	var/index = rand(1, total)
	if(index <= own_count)
		return own[index]
	var/line = inherited[index - own_count]
	if(use_language && language && !(copytext(line, 1, 2) in list(",", "*")))
		line = "[language] [line]"
	return line

/datum/npc_voice/proc/body_part_word(zone)
	switch(zone)
		if(BODY_ZONE_HEAD)
			return "head"
		if(BODY_ZONE_PRECISE_NECK)
			return "neck"
		if(BODY_ZONE_CHEST)
			return "chest"
		if(BODY_ZONE_PRECISE_STOMACH)
			return "stomach"
		if(BODY_ZONE_PRECISE_GROIN)
			return "groin"
		if(BODY_ZONE_L_ARM, BODY_ZONE_R_ARM)
			return "arms"
		if(BODY_ZONE_PRECISE_L_HAND, BODY_ZONE_PRECISE_R_HAND)
			return "hands"
		if(BODY_ZONE_L_LEG, BODY_ZONE_R_LEG)
			return "legs"
		if(BODY_ZONE_PRECISE_L_FOOT, BODY_ZONE_PRECISE_R_FOOT)
			return "feet"

/datum/npc_voice/proc/blade_word(blade_class)
	switch(blade_class)
		if(BCLASS_PICK, BCLASS_DRILL)
			return "pick"
		if(BCLASS_STAB, BCLASS_PIERCE)
			return "stab"
		if(BCLASS_CUT, BCLASS_LASHING)
			return "cut"
		if(BCLASS_CHOP)
			return "chop"
		if(BCLASS_BLUNT, BCLASS_SMASH, BCLASS_PUNCH)
			return "smash"
