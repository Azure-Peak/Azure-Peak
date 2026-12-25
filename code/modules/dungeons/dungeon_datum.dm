/datum/dungeon
	var/name
	var/threat_region
	var/list/area_types = list()
	var/list/occupying_factions = list()
	var/state = DUNGEON_STATE_EMPTY
	var/datum/dungeon_faction/occupier
	var/datum/quest_faction/quest_faction
	var/obj/effect/landmark/dungeon_boss/boss_spawn
	var/datum/weakref/boss_ref
	var/list/guard_spawns = list()
	var/list/fog_walls = list()
	var/list/boss_levers = list()
	var/list/spawned_refs = list()
	var/list/mapped_mobs = list()
	var/boss_fight_active = FALSE
	var/active = FALSE
	var/presence_timer
	var/occupation_count = 0
	var/reoccupy_timer
	var/reoccupy_pending = FALSE
	var/report_state
	var/report_holder
	var/report_time
	var/clear_report_timer
	var/datum/weakref/reward_chest_ref

/datum/dungeon/proc/setup()
	for(var/area/dungeon_area as anything in GLOB.areas)
		if(is_type_in_list(dungeon_area, area_types))
			RegisterSignal(dungeon_area, COMSIG_AREA_ENTERED, PROC_REF(on_area_entered))
	if(!boss_spawn)
		return
	occupy(roll_occupier())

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
	if(!clear_report_timer)
		file_report()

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

/datum/dungeon/proc/roll_occupier(skip)
	var/list/choices = occupying_factions.Copy()
	if(skip && length(choices) > 1)
		choices -= skip
	if(!length(choices))
		return null
	return pickweight(choices)

/datum/dungeon/proc/on_reoccupy_due()
	reoccupy_timer = null
	if(active)
		reoccupy_pending = TRUE
		return
	reoccupy()

/datum/dungeon/proc/reoccupy()
	var/skip = occupier?.type
	evict()
	occupy(roll_occupier(skip))

/datum/dungeon/proc/occupy(faction_type)
	if(!faction_type)
		return FALSE
	var/datum/dungeon_faction/rolled = new faction_type()
	var/datum/quest_faction/faction = rolled.roll_quest_faction()
	var/boss_type = rolled.pick_boss_type(faction)
	if(!boss_type)
		return FALSE
	occupation_count++
	var/mob/living/boss = spawn_dungeon_mob(boss_type, boss_spawn)
	if(faction)
		spawn_guards(faction)
	restore_mapped_mobs()
	boss_ref = WEAKREF(boss)
	RegisterSignals(boss, list(COMSIG_MOB_DEATH, COMSIG_PARENT_QDELETING), PROC_REF(on_boss_death))
	occupier = rolled
	quest_faction = faction
	state = DUNGEON_STATE_OCCUPIED
	boss_fight_active = FALSE
	set_fog(TRUE)
	reset_boss_levers()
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
	deltimer(clear_report_timer)
	clear_report_timer = null
	var/obj/structure/closet/reward_chest = reward_chest_ref?.resolve()
	if(reward_chest)
		for(var/obj/item/left_behind in reward_chest)
			qdel(left_behind)
		qdel(reward_chest)
	reward_chest_ref = null
	for(var/datum/weakref/spawned_ref as anything in spawned_refs)
		var/mob/living/spawned = spawned_ref.resolve()
		if(spawned && (spawned.stat != DEAD || !spawned.mind))
			qdel(spawned)
	spawned_refs.Cut()
	occupier = null
	quest_faction = null
	state = DUNGEON_STATE_EMPTY
	set_fog(FALSE)

/datum/dungeon/proc/set_fog(raised)
	for(var/obj/effect/oneway/dungeon_fog/fog as anything in fog_walls)
		fog.set_raised(raised)

/datum/dungeon/proc/reset_boss_levers()
	for(var/obj/structure/lever/lever as anything in boss_levers)
		lever.reset_toggle()

/datum/dungeon/proc/on_boss_death(mob/living/source)
	SIGNAL_HANDLER
	UnregisterSignal(source, list(COMSIG_MOB_DEATH, COMSIG_PARENT_QDELETING))
	complete()

/datum/dungeon/proc/complete()
	state = DUNGEON_STATE_CLEARED
	set_fog(FALSE)
	reoccupy_timer = addtimer(CALLBACK(src, PROC_REF(on_reoccupy_due)), DUNGEON_REOCCUPY_DELAY, TIMER_STOPPABLE)
	clear_report_timer = addtimer(CALLBACK(src, PROC_REF(file_report)), DUNGEON_CLEAR_REPORT_DELAY, TIMER_STOPPABLE)
	spawn_reward_chest()
	log_game("Dungeon [name] cleared of [occupier?.name].")
	message_admins("Dungeon [name] cleared of [occupier?.name].")

/datum/dungeon/proc/spawn_reward_chest()
	if(!length(occupier?.completion_pool))
		return
	var/obj/structure/closet/crate/chest/neu_fancy/reward_chest = new(get_turf(boss_spawn))
	reward_chest.anchored = TRUE
	for(var/i in 1 to DUNGEON_COMPLETION_PICKS)
		var/reward_type = pickweight(occupier.completion_pool)
		new reward_type(reward_chest)
	reward_chest_ref = WEAKREF(reward_chest)

/datum/dungeon/proc/file_report()
	deltimer(clear_report_timer)
	clear_report_timer = null
	report_state = state
	report_holder = occupier?.name
	report_time = world.time

/datum/dungeon/proc/report_age_label()
	var/minutes = round((world.time - report_time) / (1 MINUTES))
	if(minutes < 1)
		return "just now"
	if(minutes < 60)
		return "[minutes]m ago"
	return "[round(minutes / 60)]h ago"

/datum/dungeon_mapped_mob
	var/mob_type
	var/turf/home
	var/datum/weakref/mob_ref

/datum/dungeon_mapped_mob/New(mob/living/mapped)
	mob_type = mapped.type
	home = get_turf(mapped)
	mob_ref = WEAKREF(mapped)
