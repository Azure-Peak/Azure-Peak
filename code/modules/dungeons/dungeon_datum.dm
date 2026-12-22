/datum/dungeon
	var/name
	var/list/area_types = list()
	var/list/occupations = list()
	var/state = DUNGEON_STATE_EMPTY
	var/datum/quest_faction/occupant
	var/obj/effect/landmark/dungeon_boss/boss_spawn
	var/datum/weakref/boss_ref
	var/list/guard_spawns = list()
	var/list/patrol_spawns = list()
	var/list/patrol_points = list()
	var/list/fog_walls = list()
	var/list/spawned_refs = list()
	var/list/patrols = list()
	var/boss_fight_active = FALSE
	var/active = FALSE
	var/presence_timer

/datum/dungeon/proc/setup()
	for(var/area/dungeon_area as anything in GLOB.areas)
		if(is_type_in_list(dungeon_area, area_types))
			RegisterSignal(dungeon_area, COMSIG_AREA_ENTERED, PROC_REF(on_area_entered))
	if(boss_spawn)
		occupy(roll_occupant())

/datum/dungeon/proc/on_area_entered(area/source, atom/movable/arrived)
	SIGNAL_HANDLER
	if(active || !isliving(arrived))
		return
	var/mob/living/arrived_mob = arrived
	if(arrived_mob.client && arrived_mob.stat != DEAD)
		activate()

/datum/dungeon/proc/activate()
	active = TRUE
	for(var/datum/dungeon_patrol/patrol as anything in patrols)
		patrol.start()
	presence_timer = addtimer(CALLBACK(src, PROC_REF(check_presence)), DUNGEON_PRESENCE_CHECK, TIMER_STOPPABLE)

/datum/dungeon/proc/check_presence()
	presence_timer = null
	if(!has_players())
		deactivate()
		return
	presence_timer = addtimer(CALLBACK(src, PROC_REF(check_presence)), DUNGEON_PRESENCE_CHECK, TIMER_STOPPABLE)

/datum/dungeon/proc/has_players()
	for(var/mob/living/player in GLOB.player_list)
		if(player.stat != DEAD && is_type_in_list(get_area(player), area_types))
			return TRUE
	return FALSE

/datum/dungeon/proc/deactivate()
	active = FALSE
	deltimer(presence_timer)
	presence_timer = null
	for(var/datum/dungeon_patrol/patrol as anything in patrols)
		patrol.stop()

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
	spawn_patrols(faction)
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
		spawn_group(candidates, DUNGEON_GUARD_SPOT_BUDGET, DUNGEON_GUARD_SPOT_MAX_MOBS, guard_spawn)

/datum/dungeon/proc/spawn_patrols(datum/quest_faction/faction)
	if(!length(faction.mob_types))
		return
	for(var/obj/effect/landmark/dungeon_patrol/patrol_spawn as anything in patrol_spawns)
		var/list/members = spawn_group(faction.mob_types, DUNGEON_PATROL_BUDGET, DUNGEON_PATROL_MAX_MOBS, patrol_spawn)
		var/datum/dungeon_patrol/patrol = new(src, patrol_spawn, members)
		patrols += patrol
		if(active)
			patrol.start()

/datum/dungeon/proc/spawn_group(list/candidates, budget, max_mobs, atom/spawn_point)
	var/list/group = list()
	var/list/picks = compose_threat_picks(candidates, budget, max_mobs)
	var/list/spawn_turfs = get_group_turfs(spawn_point)
	for(var/i in 1 to length(picks))
		group += spawn_dungeon_mob(picks[i], spawn_turfs[(i - 1) % length(spawn_turfs) + 1])
	return group

/datum/dungeon/proc/get_group_turfs(atom/spawn_point)
	var/turf/origin = get_turf(spawn_point)
	. = list(origin)
	for(var/turf/open/neighbor in shuffle(orange(1, origin)))
		if(get_area(neighbor) == get_area(origin) && !neighbor.is_blocked_turf())
			. += neighbor

/datum/dungeon/proc/spawn_dungeon_mob(mob_type, atom/spawn_point)
	var/mob/living/spawned = new mob_type(get_turf(spawn_point))
	claim_mob(spawned)
	spawned_refs += WEAKREF(spawned)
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
	if(boss)
		UnregisterSignal(boss, COMSIG_MOB_DEATH)
	boss_ref = null
	QDEL_LIST(patrols)
	for(var/datum/weakref/spawned_ref as anything in spawned_refs)
		var/mob/living/spawned = spawned_ref.resolve()
		if(spawned && spawned.stat != DEAD)
			qdel(spawned)
	spawned_refs.Cut()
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
