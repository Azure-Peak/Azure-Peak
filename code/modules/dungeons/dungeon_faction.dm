/datum/dungeon_faction
	var/name
	var/faction_id
	var/list/boss_types = list()
	var/list/boss_guard_types = list()
	var/list/excluded_guard_types = list()
	var/list/completion_pool = list()
	var/list/valuables = list()

/datum/dungeon_faction/proc/roll_quest_faction()
	if(!faction_id)
		return null
	var/datum/quest_faction/base = get_quest_faction(faction_id)
	return base?.roll_variant()

/datum/dungeon_faction/proc/pick_boss_type(datum/quest_faction/faction)
	if(length(boss_types))
		return pickweight(boss_types)
	if(!faction)
		return null
	var/boss_type = faction.pick_boss_mob_type()
	if(boss_type)
		return boss_type
	var/highest_tp = 0
	for(var/path in faction.mob_types)
		var/tp = initial_threat_point(path)
		if(tp > highest_tp)
			highest_tp = tp
			boss_type = path
	return boss_type
