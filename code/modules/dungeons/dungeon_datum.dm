/datum/dungeon
	var/name
	var/list/area_types = list()
	var/list/occupations = list()
	var/state = DUNGEON_STATE_EMPTY
	var/datum/quest_faction/occupant
	var/obj/effect/landmark/dungeon_boss/boss_spawn
	var/datum/weakref/boss_ref
	var/list/fog_walls = list()
	var/boss_fight_active = FALSE

/datum/dungeon/proc/setup()
	if(boss_spawn)
		occupy(roll_occupant())

/datum/dungeon/proc/roll_occupant()
	if(!length(occupations))
		return null
	var/datum/quest_faction/picked = get_quest_faction(pickweight(occupations))
	return picked?.roll_variant()

/datum/dungeon/proc/occupy(datum/quest_faction/faction)
	if(!faction)
		return FALSE
	var/boss_type = pick_boss_type(faction)
	if(!boss_type)
		return FALSE
	var/mob/living/boss = new boss_type(get_turf(boss_spawn))
	boss_ref = WEAKREF(boss)
	RegisterSignal(boss, COMSIG_MOB_DEATH, PROC_REF(on_boss_death))
	occupant = faction
	state = DUNGEON_STATE_OCCUPIED
	boss_fight_active = FALSE
	set_fog(TRUE)
	return TRUE

/datum/dungeon/proc/activate_boss_fight(mob/living/activator)
	if(state != DUNGEON_STATE_OCCUPIED || boss_fight_active)
		return
	boss_fight_active = TRUE
	log_game("Dungeon [name] boss fight started by [key_name(activator)].")
	message_admins("Dungeon [name] boss fight started by [key_name_admin(activator)].")

/datum/dungeon/proc/evict()
	var/mob/living/boss = boss_ref?.resolve()
	if(boss && boss.stat != DEAD)
		UnregisterSignal(boss, COMSIG_MOB_DEATH)
		qdel(boss)
	boss_ref = null
	occupant = null
	state = DUNGEON_STATE_EMPTY
	set_fog(FALSE)

/datum/dungeon/proc/set_fog(raised)
	for(var/obj/effect/oneway/dungeon_fog/fog as anything in fog_walls)
		fog.set_raised(raised)

/datum/dungeon/proc/pick_boss_type(datum/quest_faction/faction)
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

/datum/dungeon/proc/on_boss_death(mob/living/source)
	SIGNAL_HANDLER
	UnregisterSignal(source, COMSIG_MOB_DEATH)
	complete()

/datum/dungeon/proc/complete()
	state = DUNGEON_STATE_CLEARED
	set_fog(FALSE)
	log_game("Dungeon [name] cleared of [occupant.name_plural].")
	message_admins("Dungeon [name] cleared of [occupant.name_plural].")
