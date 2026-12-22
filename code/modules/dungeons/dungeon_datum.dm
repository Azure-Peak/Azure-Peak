/datum/dungeon
	var/name
	var/list/area_types = list()
	var/list/occupations = list()
	var/state = DUNGEON_STATE_EMPTY
	var/datum/quest_faction/occupant
	var/obj/effect/landmark/dungeon_boss/boss_spawn
	var/datum/weakref/boss_ref
	var/list/guard_spawns = list()
	var/list/guard_refs = list()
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
	var/mob/living/boss = spawn_dungeon_mob(boss_type, boss_spawn)
	boss_ref = WEAKREF(boss)
	RegisterSignal(boss, COMSIG_MOB_DEATH, PROC_REF(on_boss_death))
	spawn_guards(faction)
	occupant = faction
	state = DUNGEON_STATE_OCCUPIED
	boss_fight_active = FALSE
	set_fog(TRUE)
	return TRUE

/datum/dungeon/proc/spawn_guards(datum/quest_faction/faction)
	if(!length(faction.mob_types))
		return
	var/list/ranged_types = list()
	for(var/path in faction.mob_types)
		if(is_ranged_mob_type(path))
			ranged_types[path] = faction.mob_types[path]
	for(var/obj/effect/landmark/dungeon_guard/guard_spawn as anything in guard_spawns)
		var/list/candidates = (guard_spawn.ranged && length(ranged_types)) ? ranged_types : faction.mob_types
		var/list/picks = compose_threat_picks(candidates, DUNGEON_GUARD_SPOT_BUDGET, DUNGEON_GUARD_SPOT_MAX_MOBS)
		var/list/spawn_turfs = guard_spawn.get_spawn_turfs()
		for(var/i in 1 to length(picks))
			var/turf/spawn_turf = spawn_turfs[(i - 1) % length(spawn_turfs) + 1]
			guard_refs += WEAKREF(spawn_dungeon_mob(picks[i], spawn_turf))

/datum/dungeon/proc/spawn_dungeon_mob(mob_type, atom/spawn_point)
	var/mob/living/spawned = new mob_type(get_turf(spawn_point))
	claim_mob(spawned)
	return spawned

/datum/dungeon/proc/claim_mob(mob/living/claimed)
	claimed.faction |= FACTION_DUNGEON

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
	for(var/datum/weakref/guard_ref as anything in guard_refs)
		var/mob/living/guard = guard_ref.resolve()
		if(guard && guard.stat != DEAD)
			qdel(guard)
	guard_refs.Cut()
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
