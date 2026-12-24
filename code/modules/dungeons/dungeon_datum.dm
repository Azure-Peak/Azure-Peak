/datum/dungeon
	var/name
	var/list/area_types = list()
	var/list/occupations = list()
	var/state = DUNGEON_STATE_EMPTY
	var/datum/quest_faction/occupant
	var/obj/effect/landmark/dungeon_boss/boss_spawn
	var/datum/weakref/boss_ref
	var/list/guard_spawns = list()
	var/list/fog_walls = list()
	var/list/spawned_refs = list()
	var/list/mapped_mobs = list()
	var/boss_fight_active = FALSE
	var/active = FALSE
	var/presence_timer
	var/occupation_count = 0
	var/reoccupy_timer
	var/reoccupy_pending = FALSE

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
	if(reoccupy_pending)
		reoccupy()

/datum/dungeon/proc/roll_occupant(skip_id)
	var/list/choices = occupations.Copy()
	if(length(choices) > 1)
		choices -= skip_id
	if(!length(choices))
		return null
	var/datum/quest_faction/picked = get_quest_faction(pickweight(choices))
	return picked?.roll_variant()

/datum/dungeon/proc/on_reoccupy_due()
	reoccupy_timer = null
	if(active)
		reoccupy_pending = TRUE
		return
	reoccupy()

/datum/dungeon/proc/reoccupy()
	var/skip_id = occupant?.id
	evict()
	occupy(roll_occupant(skip_id))

/datum/dungeon/proc/occupy(datum/quest_faction/faction)
	if(!faction)
		return FALSE
	var/boss_type = pick_boss_type(faction)
	if(!boss_type)
		return FALSE
	occupation_count++
	var/mob/living/boss = spawn_dungeon_mob(boss_type, boss_spawn)
	boss_ref = WEAKREF(boss)
	RegisterSignals(boss, list(COMSIG_MOB_DEATH, COMSIG_PARENT_QDELETING), PROC_REF(on_boss_death))
	spawn_guards(faction)
	restore_mapped_mobs()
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
	if(occupation_count > 1)
		spawned.mark_contract_spawned(head_bounty = TRUE)
	spawned_refs += WEAKREF(spawned)
	return spawned

/datum/dungeon/proc/claim_mob(mob/living/claimed)
	claimed.faction |= FACTION_DUNGEON

/datum/dungeon/proc/claim_mapped_mob(mob/living/mapped)
	claim_mob(mapped)
	mapped_mobs += new /datum/dungeon_mapped_mob(mapped)

/datum/dungeon/proc/restore_mapped_mobs()
	for(var/datum/dungeon_mapped_mob/record as anything in mapped_mobs)
		var/mob/living/current = record.mob_ref?.resolve()
		if(current && current.stat != DEAD)
			continue
		if(current && !current.mind)
			qdel(current)
		var/mob/living/restored = new record.mob_type(record.home)
		claim_mob(restored)
		restored.mark_contract_spawned(head_bounty = TRUE)
		record.mob_ref = WEAKREF(restored)

/datum/dungeon/proc/activate_boss_fight(mob/living/activator)
	if(state != DUNGEON_STATE_OCCUPIED || boss_fight_active)
		return
	boss_fight_active = TRUE
	log_game("Dungeon [name] boss fight started by [key_name(activator)].")
	message_admins("Dungeon [name] boss fight started by [key_name_admin(activator)].")

/datum/dungeon/proc/evict()
	var/mob/living/boss = boss_ref?.resolve()
	if(boss)
		UnregisterSignal(boss, list(COMSIG_MOB_DEATH, COMSIG_PARENT_QDELETING))
	boss_ref = null
	deltimer(reoccupy_timer)
	reoccupy_timer = null
	reoccupy_pending = FALSE
	for(var/datum/weakref/spawned_ref as anything in spawned_refs)
		var/mob/living/spawned = spawned_ref.resolve()
		if(spawned && (spawned.stat != DEAD || !spawned.mind))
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
	UnregisterSignal(source, list(COMSIG_MOB_DEATH, COMSIG_PARENT_QDELETING))
	complete()

/datum/dungeon/proc/complete()
	state = DUNGEON_STATE_CLEARED
	set_fog(FALSE)
	reoccupy_timer = addtimer(CALLBACK(src, PROC_REF(on_reoccupy_due)), DUNGEON_REOCCUPY_DELAY, TIMER_STOPPABLE)
	log_game("Dungeon [name] cleared of [occupant.name_plural].")
	message_admins("Dungeon [name] cleared of [occupant.name_plural].")

/datum/dungeon_mapped_mob
	var/mob_type
	var/turf/home
	var/datum/weakref/mob_ref

/datum/dungeon_mapped_mob/New(mob/living/mapped)
	mob_type = mapped.type
	home = get_turf(mapped)
	mob_ref = WEAKREF(mapped)
