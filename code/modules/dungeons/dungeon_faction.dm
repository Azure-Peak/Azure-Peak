/datum/dungeon_faction
	var/name
	var/faction_id
	var/faction_variant
	var/datum/quest_faction/quest_faction
	var/list/boss_types = list()
	var/list/boss_guard_types = list()
	var/list/guard_types = list()
	var/list/extra_guard_types = list()
	var/list/mook_types = list()
	var/list/elite_types = list()
	var/list/excluded_guard_types = list()
	var/list/completion_pool = list()
	var/list/valuables = list()

/datum/dungeon_faction/proc/roll_quest_faction()
	if(!faction_id)
		return
	var/datum/quest_faction/base = get_quest_faction(faction_id)
	quest_faction = faction_variant ? base?.variant_factions[faction_variant] : base?.roll_variant()

/datum/dungeon_faction/proc/pick_boss_type()
	if(length(boss_types))
		return pickweight(boss_types)
	if(!quest_faction)
		return null
	var/boss_type = quest_faction.pick_boss_mob_type()
	if(boss_type)
		return boss_type
	var/highest_tp = 0
	for(var/path in quest_faction.mob_types)
		var/tp = initial_threat_point(path)
		if(tp > highest_tp)
			highest_tp = tp
			boss_type = path
	return boss_type

/datum/dungeon_faction/proc/get_guard_types(ranged = FALSE, tier = DUNGEON_SPOT_GUARD)
	var/list/candidates = list()
	if(tier == DUNGEON_SPOT_MOOK && length(mook_types))
		candidates = mook_types.Copy()
	else if(tier == DUNGEON_SPOT_ELITE && length(elite_types))
		candidates = elite_types.Copy()
	else if(length(guard_types))
		candidates = guard_types.Copy()
	else if(quest_faction)
		candidates = quest_faction.mob_types.Copy()
		candidates -= excluded_guard_types
		for(var/path in extra_guard_types)
			candidates[path] += extra_guard_types[path]
	return ranged ? prefer_ranged(candidates) : candidates

/datum/dungeon_faction/proc/pick_boss_guard_type(ranged = FALSE)
	var/list/candidates
	if(length(boss_guard_types))
		candidates = boss_guard_types.Copy()
	else
		candidates = get_guard_types()
		candidates -= quest_faction?.boss_mob_types
	if(!length(candidates))
		return null
	return pickweight(ranged ? prefer_ranged(candidates) : candidates)

/datum/dungeon_faction/proc/prefer_ranged(list/candidates)
	var/list/ranged_types = list()
	for(var/path in candidates)
		if(is_ranged_mob_type(path))
			ranged_types[path] = candidates[path]
	return length(ranged_types) ? ranged_types : candidates

/datum/dungeon_faction/proc/pick_stand_in(mob_type)
	var/list/candidates = get_guard_types()
	for(var/list/tier_types as anything in list(mook_types, elite_types))
		for(var/path in tier_types)
			candidates[path] = tier_types[path]
	if(is_ranged_mob_type(mob_type))
		candidates = prefer_ranged(candidates)
	var/threat = initial_threat_point(mob_type)
	var/closest = INFINITY
	for(var/path in candidates)
		closest = min(closest, abs(initial_threat_point(path) - threat))
	var/list/matches = list()
	for(var/path in candidates)
		if(abs(initial_threat_point(path) - threat) <= closest + DUNGEON_STAND_IN_THREAT_MARGIN)
			matches[path] = candidates[path]
	return length(matches) ? pickweight(matches) : null

/datum/dungeon_faction/proc/get_valuables()
	return length(valuables) ? valuables : GLOB.dungeon_valuables
