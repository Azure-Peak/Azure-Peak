/datum/dungeon
	var/name
	var/threat_region
	var/list/area_types = list()
	var/list/occupying_factions = list()
	var/list/fixed_boss_types = list()
	var/list/layouts = list()
	var/list/portal_regions = list()
	var/datum/map_template/dungeon_layout/layout
	var/turf/layout_corner
	var/obj/structure/fluff/traveltile/dungeon/unknown_portal/portal
	var/list/layout_tiles = list()
	var/list/layout_objects = list()
	var/list/layout_clutter = list()
	var/empty_timer
	var/run_timer
	var/run_deadline = 0
	var/turf/exit_turf
	var/list/belongings = list()
	var/obj/structure/fluff/traveltile/dungeon/pocket_exit/exit_portal
	var/list/cleared_ckeys = list()
	var/state = DUNGEON_STATE_EMPTY
	var/rolled_occupation
	var/datum/dungeon_faction/occupier
	var/datum/dungeon_faction/occupier2
	var/obj/effect/landmark/dungeon_boss/boss_spawn
	var/obj/effect/landmark/dungeon_boss/faction2/boss_spawn2
	var/datum/weakref/boss_ref
	var/list/living_bosses = list()
	var/list/all_boss_refs = list()
	var/list/guard_spawns = list()
	var/list/boss_fight_spawns = list()
	var/list/extra_bosses = DUNGEON_EXTRA_BOSSES
	var/list/ghost_extra_bosses = DUNGEON_GHOST_EXTRA_BOSSES
	var/horde_boss_fight = FALSE
	var/fight_scale = 0
	var/challenge_beaten = FALSE
	var/guard_spot_budget = DUNGEON_GUARD_SPOT_BUDGET
	var/mook_spot_budget = DUNGEON_MOOK_SPOT_BUDGET
	var/elite_spot_budget = DUNGEON_ELITE_SPOT_BUDGET
	var/guard_spot_share = DUNGEON_GUARD_SPOT_SHARE
	var/list/garrison_weights = DUNGEON_GARRISON_WEIGHTS
	var/garrison = DUNGEON_GARRISON_NORMAL
	var/garrison_multiplier = 1
	var/forced_garrison
	var/list/fog_walls = list()
	var/list/boss_levers = list()
	var/list/lock_levers = list()
	var/list/boss_gates = list()
	var/boss_gates_open = FALSE
	var/list/chests = list()
	var/clear_value = 0
	var/clear_value_max = 0
	var/artifact_rolls = DUNGEON_ARTIFACT_ROLLS
	var/min_unique_rolls = DUNGEON_MIN_UNIQUE_ROLLS
	var/global_gear_chance = DUNGEON_GLOBAL_GEAR_CHANCE
	var/obj/effect/spawner/lootdrop/guaranteed_valuable
	var/guaranteed_valuable_min = 0
	var/guaranteed_valuable_max = 0
	var/major = FALSE
	var/threat_bands_cleared = DUNGEON_CLEAR_THREAT_BANDS
	var/recommended_size
	var/clear_count = 0
	var/datum/dungeon_challenge/challenge
	var/datum/challenge_vote/dungeon/challenge_vote
	var/list/spawned_refs = list()
	var/list/fight_refs = list()
	var/list/boss_room_clutter = list()
	var/list/claimed_spawn_turfs = list()
	var/queued_mobs = 0
	var/queued_casters = 0
	var/queued_archers = 0
	var/list/changed_tiles = list()
	var/list/mapped_mobs = list()
	var/list/fixtures = list()
	var/list/mapped_loot = list()
	var/list/loot_containers = list()
	var/list/loot_refs = list()
	var/list/stash_spots = list()
	var/list/room_turfs = list()
	var/list/lever_records = list()
	var/list/picked_lever_rooms = list()
	var/list/picked_stash_rooms = list()
	var/list/room_types = DUNGEON_ROOM_TYPES
	var/list/picked_room_types = list()
	var/list/picked_room_twists = list()
	var/forced_room_type
	var/list/ambushes = list()
	/// How many lever rooms are picked each run. A lever room is a room with a lever that gates the boss fight, and usually comes with extra guards and loot.
	var/lever_rooms = 0
	var/lever_room_loot = 0
	var/lever_room_guards = 0
	/// How many stash rooms are picked each run. See /obj/effect/landmark/dungeon_stash.
	var/stash_rooms = 0
	var/stash_room_loot = 0
	var/stash_room_guards = 0
	var/boss_fight_active = FALSE
	var/boss_waits = FALSE
	var/boss_held = FALSE
	var/active = FALSE
	var/presence_timer
	var/downed_since = 0
	var/occupation_count = 0
	var/repopulates = TRUE
	var/drops_artifacts = TRUE
	var/reoccupy_delay = DUNGEON_REOCCUPY_DELAY
	var/reoccupy_timer
	var/reoccupy_pending = FALSE
	var/obj/structure/dungeon_banner/banner
	var/list/holders = list()
	var/last_holder_visit = 0
	var/hold_warning_timer
	var/hold_warned = FALSE
	var/report_state
	var/report_holder
	var/report_garrison
	var/report_time
	var/rough_location
	var/rumored_artifact
	var/list/reward_refs = list()
	var/list/spawn_queue = list()
	var/spawn_timer

/datum/dungeon/proc/setup()
	for(var/area/dungeon_area as anything in GLOB.areas)
		if(is_type_in_list(dungeon_area, area_types))
			RegisterSignal(dungeon_area, COMSIG_AREA_ENTERED, PROC_REF(on_area_entered))
			dungeon_area.dungeon = src
	if(layout)
		record_layout()
	if(!boss_spawn)
		respawn_mapped_loot()
		return
	record_rooms()
	protect_boss_room()
	occupy(roll_occupier())

/datum/dungeon/proc/on_area_entered(area/source, atom/movable/arrived)
	SIGNAL_HANDLER
	if(!isliving(arrived))
		return
	var/mob/living/arrived_mob = arrived
	if(!arrived_mob.client || arrived_mob.stat == DEAD)
		return
	challenge?.enlist(arrived_mob)
	challenge_vote?.invite(arrived_mob)
	if(arrived_mob.mind in holders)
		mark_holder_present()
	if(!active)
		activate()

/datum/dungeon/proc/activate()
	active = TRUE
	downed_since = 0
	deltimer(empty_timer)
	empty_timer = null
	presence_timer = addtimer(CALLBACK(src, PROC_REF(check_presence)), DUNGEON_PRESENCE_CHECK, TIMER_STOPPABLE)
	file_report()

/datum/dungeon/proc/check_presence()
	presence_timer = null
	if(!has_players())
		deactivate()
		return
	if(length(holders))
		note_holders()
	check_downed()
	presence_timer = addtimer(CALLBACK(src, PROC_REF(check_presence)), DUNGEON_PRESENCE_CHECK, TIMER_STOPPABLE)

/datum/dungeon/proc/has_players()
	return length(get_players())

/datum/dungeon/proc/get_players()
	. = list()
	for(var/mob/living/player in GLOB.player_list)
		if(player.stat != DEAD && is_type_in_list(get_area(player), area_types))
			. += player

/datum/dungeon/proc/deactivate()
	active = FALSE
	deltimer(presence_timer)
	presence_timer = null
	if(reoccupy_pending)
		reoccupy()
	else if(state == DUNGEON_STATE_OCCUPIED && !reoccupy_timer)
		if(layout && has_fallen_players())
			end_run()
			return
		if(layout || boss_fight_active)
			empty_timer = addtimer(CALLBACK(src, PROC_REF(on_empty_due)), DUNGEON_EMPTY_DELAY, TIMER_STOPPABLE)

/datum/dungeon/proc/roll_occupier(skip)
	var/list/choices = occupying_factions.Copy()
	if(skip && length(choices) > 1)
		choices -= list(skip)
	if(!length(choices))
		return null
	var/list/held = SSdungeons.count_holders(src)
	for(var/occupation in choices)
		var/repeats = 0
		for(var/datum/dungeon_faction/side as anything in (islist(occupation) ? occupation : list(occupation)))
			repeats = max(repeats, held[initial(side.family) || side])
		choices[occupation] = max(round(choices[occupation] * 100 * DUNGEON_REPEAT_HOLDER_MULT ** repeats), 1)
	return pickweight(choices)

/datum/dungeon/proc/on_reoccupy_due()
	reoccupy_timer = null
	if(extend_hold())
		return
	if(run_timer)
		end_run()
	if(active)
		reoccupy_pending = TRUE
		return
	reoccupy()

/datum/dungeon/proc/reoccupy()
	var/skip = rolled_occupation
	evict()
	restore_changed_tiles()
	reset_fixtures()
	return_survivors()
	occupy(roll_occupier(skip))

/datum/dungeon/proc/occupy(occupation)
	if(!occupation)
		return FALSE
	var/list/sides = islist(occupation) ? occupation : list(occupation)
	var/datum/dungeon_faction/rolled = create_occupier(sides[1])
	var/boss_type = pick_boss_type(rolled)
	if(!boss_type)
		return FALSE
	rolled_occupation = occupation
	occupier = rolled
	if(length(sides) > 1 && has_faction2_spots())
		occupier2 = create_occupier(sides[2])
	roll_garrison()
	pick_rooms()
	populate(boss_type)
	file_report()
	seal_chests()
	respawn_mapped_loot()
	return TRUE

/datum/dungeon/proc/roll_garrison()
	var/static/list/multipliers = DUNGEON_GARRISON_MULTIPLIERS
	garrison = forced_garrison || pickweight(garrison_weights)
	forced_garrison = null
	garrison_multiplier = multipliers[garrison]

/datum/dungeon/proc/pick_boss_type(datum/dungeon_faction/holder)
	if(length(fixed_boss_types))
		return pickweight(fixed_boss_types)
	return holder.pick_boss_type()

/datum/dungeon/proc/create_occupier(faction_type)
	var/datum/dungeon_faction/created = new faction_type()
	created.roll_quest_faction()
	return created

/datum/dungeon/proc/get_occupation_name(occupation)
	var/list/names = list()
	for(var/datum/dungeon_faction/side as anything in (islist(occupation) ? occupation : list(occupation)))
		names += initial(side.name)
	return names.Join(" vs ")

/datum/dungeon/proc/has_faction2_spots()
	if(boss_spawn2)
		return TRUE
	for(var/obj/effect/landmark/dungeon_guard/spot as anything in guard_spawns + boss_fight_spawns)
		if(spot.faction2)
			return TRUE
	return FALSE

/datum/dungeon/proc/get_holder_name()
	return occupier2 ? "[occupier.name] vs [occupier2.name]" : occupier?.name

/datum/dungeon/proc/spawn_bosses(boss_type)
	occupation_count++
	var/mob/living/boss = spawn_dungeon_mob(boss_type, boss_spawn)
	register_boss(boss)
	boss_ref = WEAKREF(boss)
	var/boss_type2 = boss_spawn2 ? occupier2?.pick_boss_type() : null
	if(boss_type2)
		register_boss(spawn_dungeon_mob(boss_type2, boss_spawn2, TRUE))

/datum/dungeon/proc/populate(boss_type)
	spawn_bosses(boss_type)
	claimed_spawn_turfs.Cut()
	queued_mobs = 0
	queued_casters = 0
	queued_archers = 0
	queue_guards()
	queue_room_guards()
	queue_mapped_mobs()
	start_spawning()
	state = DUNGEON_STATE_OCCUPIED
	reset_levers(boss_levers + lock_levers)
	ready_boss_fight()

/datum/dungeon/proc/ready_boss_fight()
	boss_fight_active = FALSE
	fight_scale = 0
	challenge_beaten = FALSE
	set_fog(TRUE)
	set_boss_gates_open(FALSE)
	if(boss_waits)
		hold_boss()

/datum/dungeon/proc/queue_guards()
	var/list/carried = list()
	var/list/spots = shuffle(guard_spawns)
	spots.Cut(round(length(spots) * guard_spot_share) + 1)
	for(var/obj/effect/landmark/dungeon_guard/spot as anything in spots)
		var/on_side2 = spot.faction2 && occupier2
		var/datum/dungeon_faction/holder = on_side2 ? occupier2 : occupier
		var/list/candidates = holder.get_garrison_types(spot.ranged, spot.tier)
		if(!length(candidates))
			continue
		var/budget = guard_spot_budget
		var/max_mobs = DUNGEON_GUARD_SPOT_MAX_MOBS
		switch(spot.tier)
			if(DUNGEON_SPOT_MOOK)
				budget = mook_spot_budget
				max_mobs = DUNGEON_MOOK_SPOT_MAX_MOBS
			if(DUNGEON_SPOT_ELITE)
				budget = elite_spot_budget
				max_mobs = DUNGEON_ELITE_SPOT_MAX_MOBS
		budget = round(budget * garrison_multiplier)
		var/carry_key = "[spot.tier][on_side2 ? 2 : 1]"
		var/funds = budget + carried[carry_key]
		if(funds <= 0)
			carried[carry_key] = funds
			continue
		var/datum/dungeon_room_twist/twist = roll_spot_twist(spot, holder)
		var/spent = queue_group(candidates, funds, twist ? twist.max_guards : max_mobs, spot, on_side2, twist, holder)
		carried[carry_key] = min(funds - spent, budget)

/datum/dungeon/proc/queue_group(list/candidates, budget, max_mobs, atom/spawn_point, on_side2 = FALSE, datum/dungeon_room_twist/twist, datum/dungeon_faction/holder)
	. = 0
	var/list/spawn_turfs = list()
	for(var/turf/tile as anything in get_group_turfs(spawn_point))
		if(can_claim_spawn_turf(tile))
			spawn_turfs += tile
	if(!length(spawn_turfs))
		return
	var/mob_cap = min(max_mobs, length(spawn_turfs))
	var/list/picks = twist ? compose_twisted_guards(twist, holder, DUNGEON_SPOT_GUARD, budget, mob_cap) : compose_guards(candidates, budget, mob_cap)
	for(var/i in 1 to length(picks))
		. += max(initial_threat_point(picks[i]), 1)
		claimed_spawn_turfs += spawn_turfs[i]
		spawn_queue += new /datum/dungeon_spawn_order(picks[i], spawn_turfs[i], null, on_side2)

/datum/dungeon/proc/compose_guards(list/candidates, budget, max_mobs)
	var/casters_full = queued_casters >= queued_mobs * DUNGEON_CASTER_SHARE
	var/archers_full = queued_archers >= queued_mobs * DUNGEON_ARCHER_SHARE
	if(casters_full || archers_full)
		var/list/others = list()
		for(var/path in candidates)
			if((casters_full && is_caster_mob_type(path)) || (archers_full && is_ranged_mob_type(path)))
				continue
			others[path] = candidates[path]
		if(length(others))
			candidates = others
	. = compose_threat_picks(candidates, budget, max_mobs)
	queued_mobs += length(.)
	for(var/path in .)
		if(is_caster_mob_type(path))
			queued_casters++
		else if(is_ranged_mob_type(path))
			queued_archers++

/datum/dungeon/proc/can_claim_spawn_turf(turf/tile)
	if(tile in claimed_spawn_turfs)
		return FALSE
	for(var/obj/structure/ladder/ladder in range(DUNGEON_LADDER_CLEARANCE, tile))
		return FALSE
	return TRUE

/datum/dungeon/proc/start_spawning()
	if(spawn_timer || !length(spawn_queue))
		return
	spawn_timer = addtimer(CALLBACK(src, PROC_REF(spawn_next_batch)), DUNGEON_SPAWN_INTERVAL, TIMER_STOPPABLE)

/datum/dungeon/proc/spawn_next_batch()
	spawn_timer = null
	for(var/i in 1 to min(DUNGEON_SPAWN_BATCH, length(spawn_queue)))
		var/datum/dungeon_spawn_order/order = popleft(spawn_queue)
		if(order.record)
			restore_mapped_mob(order.record)
		else
			spawn_dungeon_mob(order.mob_type, order.spawn_turf, order.on_side2)
		qdel(order)
	start_spawning()

/datum/dungeon/proc/get_group_turfs(atom/spawn_point)
	var/turf/origin = get_turf(spawn_point)
	. = list(origin)
	for(var/turf/open/neighbor in shuffle(orange(1, origin)))
		if(get_area(neighbor) == get_area(origin) && !neighbor.is_blocked_turf())
			. += neighbor

/datum/dungeon/proc/spawn_dungeon_mob(mob_type, atom/spawn_point, on_side2 = FALSE)
	var/mob/living/spawned = new mob_type(get_turf(spawn_point))
	claim_mob(spawned, on_side2 ? FACTION_DUNGEON_2 : FACTION_DUNGEON)
	if(occupation_count > 1)
		spawned.mark_contract_spawned(head_bounty = TRUE)
	spawned_refs += WEAKREF(spawned)
	return spawned

/datum/dungeon/proc/claim_mob(mob/living/claimed, side)
	set_side(claimed, side)
	addtimer(CALLBACK(src, PROC_REF(finish_claim), WEAKREF(claimed)), CONTRACT_GEAR_MARK_DELAY)

/datum/dungeon/proc/finish_claim(datum/weakref/mob_ref)
	var/mob/living/claimed = mob_ref.resolve()
	if(!claimed)
		return
	claimed.faction -= FACTION_CABAL
	tag_gear(mob_ref)

/datum/dungeon/proc/set_side(mob/living/claimed, side)
	claimed.faction -= list(FACTION_DUNGEON, FACTION_DUNGEON_2)
	claimed.faction |= side
	if(occupier2)
		claimed.faction -= DUNGEON_SHARED_FACTIONS

/datum/dungeon/proc/tag_gear(datum/weakref/mob_ref)
	var/mob/living/owner = mob_ref.resolve()
	if(!owner)
		return
	for(var/obj/item/gear in owner.GetAllContents(/obj/item))
		gear.AddComponent(/datum/component/dungeon_gear, src)

/datum/dungeon/proc/claim_mapped_mob(mob/living/mapped)
	if(!repopulates)
		addtimer(CALLBACK(src, PROC_REF(tag_gear), WEAKREF(mapped)), CONTRACT_GEAR_MARK_DELAY)
		return
	claim_mob(mapped, list(FACTION_DUNGEON, FACTION_DUNGEON_2))
	mapped_mobs += new /datum/dungeon_mapped_mob(mapped)

/datum/dungeon/proc/queue_mapped_mobs()
	for(var/datum/dungeon_mapped_mob/record as anything in mapped_mobs)
		var/mob/living/current = record.mob_ref?.resolve()
		if(current && current.stat != DEAD)
			continue
		if(current && !current.mind)
			qdel(current)
		spawn_queue += new /datum/dungeon_spawn_order(record.mob_type, record.home, record)

/datum/dungeon/proc/restore_mapped_mob(datum/dungeon_mapped_mob/record)
	var/mob/living/restored = new record.mob_type(record.home)
	claim_mob(restored, list(FACTION_DUNGEON, FACTION_DUNGEON_2))
	restored.mark_contract_spawned(head_bounty = TRUE)
	record.mob_ref = WEAKREF(restored)

/datum/dungeon/proc/respawn_mapped_loot()
	for(var/datum/weakref/loot_ref as anything in loot_refs)
		var/obj/loot = loot_ref.resolve()
		if(loot && (isturf(loot.loc) || istype(loot.loc, /obj/structure/closet)) && is_type_in_list(get_area(loot), area_types))
			qdel(loot)
	loot_refs.Cut()
	restore_loot_containers()
	var/list/pools = list()
	for(var/datum/dungeon_mapped_loot/record as anything in mapped_loot)
		record.reset_chest()
		var/key = get_area_pool_key(get_area(record.home))
		if(!pools[key])
			pools[key] = list()
		pools[key] += record
	for(var/key in pools)
		var/list/records = pools[key]
		var/datum/dungeon_mapped_loot/first = records[1]
		var/area/rogue/pool_area = get_area(first.home)
		roll_mapped_loot(records, pool_area.loot_budget)
	fill_rooms()
	remove_empty_containers()

/datum/dungeon/proc/claim_loot_containers(turf/home)
	var/static/list/excluded = list(
		/obj/structure/closet/crate/chest/dungeon,
		/obj/structure/closet/crate/chest/loot_chest,
		/obj/structure/closet/dirthole,
	)
	for(var/obj/structure/closet/container in home)
		if(is_type_in_list(container, excluded) || is_loot_container(container))
			continue
		loot_containers += new /datum/dungeon_layout_object(container, FALSE)

/datum/dungeon/proc/is_loot_container(obj/structure/closet/container)
	for(var/datum/dungeon_layout_object/record as anything in loot_containers)
		if(record.object_ref.resolve() == container)
			return TRUE
	return FALSE

/datum/dungeon/proc/restore_loot_containers()
	for(var/datum/dungeon_layout_object/record as anything in loot_containers)
		var/obj/structure/closet/standing = locate(record.object_type) in record.home
		if(standing)
			record.object_ref = WEAKREF(standing)
		record.restore(area_types)

/datum/dungeon/proc/remove_empty_containers()
	for(var/datum/dungeon_layout_object/record as anything in loot_containers)
		remove_if_empty(record.object_ref.resolve())
	for(var/datum/dungeon_mapped_loot/record as anything in mapped_loot)
		remove_if_empty(record.chest_ref?.resolve())

/datum/dungeon/proc/remove_if_empty(obj/structure/closet/container)
	if(container && !container.opened && !length(container.contents))
		qdel(container)

/datum/dungeon/proc/roll_mapped_loot(list/records, budget)
	var/unbudgeted = budget <= 0
	var/list/funded = list()
	for(var/datum/dungeon_mapped_loot/record as anything in shuffle(records))
		if(!unbudgeted)
			if(record.cost > budget)
				continue
			budget -= record.cost
		add_mapped_loot(record)
		if(!record.chest_ref)
			funded += record
	if(unbudgeted)
		return
	var/bonus_left = max(length(funded), 1)
	while(budget > 0 && bonus_left && length(funded))
		var/datum/dungeon_mapped_loot/record = pick(funded)
		if(record.cost > budget)
			funded -= record
			continue
		budget -= record.cost
		add_mapped_loot(record)
		bonus_left--

/datum/dungeon/proc/add_mapped_loot(datum/dungeon_mapped_loot/record)
	for(var/obj/loot in record.spawn_loot())
		loot_refs += WEAKREF(loot)

/datum/dungeon/proc/activate_boss_fight(mob/living/activator)
	if(state != DUNGEON_STATE_OCCUPIED || boss_fight_active)
		return
	boss_fight_active = TRUE
	challenge_vote?.finish()
	release_boss()
	INVOKE_ASYNC(src, PROC_REF(scale_boss_fight))
	if(!challenge)
		show_boss_intro()

/datum/dungeon/proc/can_challenge()
	if(state != DUNGEON_STATE_OCCUPIED || boss_fight_active || challenge)
		return FALSE
	var/mob/living/boss = boss_ref?.resolve()
	return boss && boss.stat != DEAD && !boss.key

/datum/dungeon/proc/offer_challenge(mob/living/user, obj/structure/trigger)
	if(challenge_vote)
		to_chat(user, span_warning("A vote for a greater challenge is underway."))
		return DUNGEON_TRIGGER_BLOCKED
	if(challenge?.polling)
		to_chat(user, span_warning("[trigger] seems stuck."))
		return DUNGEON_TRIGGER_BLOCKED
	if(is_boss_locked())
		to_chat(user, span_warning("You try to pull the [trigger.name], but it won't move. [get_lock_hint(trigger)]"))
		return DUNGEON_TRIGGER_BLOCKED
	if(!can_challenge())
		return DUNGEON_TRIGGER_PROCEED
	var/accepted = tgui_alert(user, "You pull at the [trigger.name]... DO YOU WISH TO CALL A VOTE FOR A GREATER CHALLENGE (PVP)?", name, list("Yes", "No")) == "Yes"
	if(QDELETED(trigger) || !user.Adjacent(trigger) || challenge_vote || !can_challenge())
		return DUNGEON_TRIGGER_BLOCKED
	if(!accepted)
		return DUNGEON_TRIGGER_PROCEED
	if(!hold_challenge_vote(user) || QDELETED(trigger) || !can_challenge())
		return DUNGEON_TRIGGER_BLOCKED
	challenge = new /datum/dungeon_challenge(src)
	return DUNGEON_TRIGGER_CHALLENGED

/datum/dungeon/proc/hold_challenge_vote(mob/living/user)
	challenge_vote = new(src)
	. = challenge_vote.hold(user)
	challenge_vote = null

/datum/dungeon/proc/evict()
	challenge?.end()
	unregister_bosses()
	boss_ref = null
	deltimer(reoccupy_timer)
	reoccupy_timer = null
	reoccupy_pending = FALSE
	remove_banner()
	deltimer(empty_timer)
	empty_timer = null
	deltimer(spawn_timer)
	spawn_timer = null
	QDEL_LIST(spawn_queue)
	ambushes.Cut()
	for(var/datum/weakref/reward_ref as anything in reward_refs)
		var/atom/movable/reward = reward_ref.resolve()
		if(!reward)
			continue
		if((reward.loc in chests) || (isturf(reward.loc) && is_type_in_list(get_area(reward), area_types)))
			qdel(reward)
	reward_refs.Cut()
	clear_spawned_mobs()
	occupier = null
	occupier2 = null
	state = DUNGEON_STATE_EMPTY
	set_fog(FALSE)
	if(layout)
		clean_layout()
		release_party()

/datum/dungeon/proc/clear_spawned_mobs()
	delete_mobs(spawned_refs)
	spawned_refs.Cut()
	fight_refs.Cut()

/datum/dungeon/proc/delete_mobs(list/mob_refs)
	for(var/datum/weakref/mob_ref as anything in mob_refs)
		var/mob/living/target = mob_ref.resolve()
		if(target && (target.stat != DEAD || !target.mind))
			qdel(target)

/datum/dungeon/proc/set_fog(raised)
	for(var/obj/effect/oneway/dungeon_fog/fog as anything in fog_walls)
		fog.set_raised(raised)

/datum/dungeon/proc/reset_levers(list/levers)
	for(var/obj/structure/lever/dungeon/lever as anything in levers)
		lever.reset_toggle()

/datum/dungeon/proc/set_boss_gates_open(open)
	boss_gates_open = open
	for(var/obj/structure/boss_gate as anything in boss_gates)
		boss_gate.set_gate_open(open)

/datum/dungeon/proc/seal_chests()
	for(var/obj/structure/closet/crate/chest/dungeon/chest as anything in chests)
		chest.seal()

/datum/dungeon/proc/unseal_chests()
	for(var/obj/structure/closet/crate/chest/dungeon/chest as anything in chests)
		chest.unseal()

/datum/dungeon/proc/on_boss_death(mob/living/source)
	SIGNAL_HANDLER
	UnregisterSignal(source, DUNGEON_BOSS_SIGNALS)
	source.remove_filter(DUNGEON_BOSS_OUTLINE)
	if(challenge?.taken && source == boss_ref?.resolve())
		challenge_beaten = TRUE
	drop_boss(source)
	announce_boss_death(source)
	if(!length(living_bosses))
		complete()

/datum/dungeon/proc/complete()
	state = DUNGEON_STATE_CLEARED
	clear_count++
	record_round_statistic(STATS_DUNGEONS_CLEARED)
	record_round_statistic(STATS_DUNGEON_THREAT_BANDS, threat_bands_cleared)
	if(challenge_beaten)
		record_round_statistic(STATS_DUNGEON_CHALLENGES_WON)
	set_fog(FALSE)
	set_boss_gates_open(TRUE)
	if(repopulates)
		reoccupy_timer = addtimer(CALLBACK(src, PROC_REF(on_reoccupy_due)), reoccupy_delay, TIMER_STOPPABLE)
	place_banner()
	file_report()
	announce_clear()
	if(layout)
		record_clearers()
		start_looting()
	unseal_chests()
	var/extra_rolls = challenge_beaten ? DUNGEON_CHALLENGE_EXTRA_ROLLS : 0
	if(fight_scale >= DUNGEON_FIGHT_EXTRA_ROLL_PLAYERS)
		extra_rolls++
	spawn_reward(extra_rolls)
	if(challenge)
		INVOKE_ASYNC(challenge, TYPE_PROC_REF(/datum/dungeon_challenge, end))
	if(major)
		SSeconomy.relieve_blockade(threat_region, "[name] has been cleared.")
	var/datum/threat_region/region = SSregionthreat.get_region(threat_region)
	region?.reduce_latent_ambush(threat_bands_cleared * THREAT_POINTS_PER_BAND)

/datum/dungeon/proc/spawn_reward(extra_rolls = 0)
	if(!drops_artifacts)
		spawn_valuables()
		return
	var/list/global_gear = GLOB.dungeon_global_gear.Copy()
	var/list/global_utilities = GLOB.dungeon_global_utilities.Copy()
	var/list/faction_pool = merge_loot(occupier?.completion_pool, occupier2?.completion_pool)
	var/list/faction_utilities = merge_loot(occupier?.utility_pool, occupier2?.utility_pool)
	faction_utilities -= SSdungeons.dropped_loot
	var/has_faction_reward = length(faction_pool)
	if(has_faction_reward)
		global_gear -= faction_pool
		global_utilities -= faction_pool
	var/first_roll = 1
	if(rumored_artifact)
		faction_pool -= rumored_artifact
		global_gear -= rumored_artifact
		global_utilities -= rumored_artifact
		add_reward(rumored_artifact)
		rumored_artifact = null
		first_roll = 2
	var/total_rolls = artifact_rolls + extra_rolls
	if(has_faction_reward && prob(DUNGEON_GLOBAL_LOOT_CHANCE))
		total_rolls++
	for(var/i in first_roll to total_rolls)
		if(i == DUNGEON_CURIO_ROLL || (i > DUNGEON_CURIO_ROLL && prob(DUNGEON_CURIO_CHANCE)))
			add_reward(/obj/item/trade_curio)
			continue
		if(i == 1 && global_gear_chance < 100 && prob(DUNGEON_FIRST_UTILITY_CHANCE))
			add_reward(take_dungeon_loot(length(faction_utilities) ? faction_utilities : global_utilities))
			continue
		add_reward((i <= min_unique_rolls && length(faction_pool)) ? take_dungeon_loot(faction_pool) : take_global_dungeon_loot(global_gear, global_utilities, global_gear_chance))
	if(prob(DUNGEON_BONUS_LOOT_CHANCE))
		add_reward(pickweight(GLOB.dungeon_bonus_loot))
	spawn_valuables()

/datum/dungeon/proc/roll_rumored_artifact(required_tag)
	if(required_tag)
		var/list/tagged = get_tagged_artifacts(required_tag)
		if(!length(tagged))
			return FALSE
		rumored_artifact = pick(tagged)
		SSdungeons.dropped_loot |= rumored_artifact
		return TRUE
	var/list/pools = list(
		"holder" = get_rumor_candidates(merge_loot(occupier?.completion_pool, occupier2?.completion_pool)),
		"tagged" = get_rumor_candidates(GLOB.dungeon_global_gear, tagged_only = TRUE) + get_rumor_candidates(GLOB.dungeon_global_utilities, tagged_only = TRUE),
		"global" = get_rumor_candidates(GLOB.dungeon_global_gear),
	)
	var/list/weights = list(
		"holder" = DUNGEON_RUMOR_HOLDER_WEIGHT,
		"tagged" = DUNGEON_RUMOR_TAGGED_WEIGHT,
		"global" = DUNGEON_RUMOR_GLOBAL_WEIGHT,
	)
	for(var/source in pools)
		if(!length(pools[source]))
			weights -= source
	if(!length(weights))
		return FALSE
	rumored_artifact = pick(pools[pickweight(weights)])
	SSdungeons.dropped_loot |= rumored_artifact
	return TRUE

/datum/dungeon/proc/get_rumor_name()
	if(!rumored_artifact)
		return null
	var/obj/rumored = rumored_artifact
	var/tag = initial(rumored.artifact_tag)
	return "[initial(rumored.name)][tag ? " ([tag])" : ""]"

/datum/dungeon/proc/merge_loot(list/first, list/second)
	var/list/merged = list()
	for(var/path in first)
		merged[path] = first[path]
	for(var/path in second)
		merged[path] = max(merged[path], second[path])
	return merged

/datum/dungeon/proc/add_reward(reward_type)
	for(var/atom/movable/reward as anything in spawn_dungeon_loot(reward_type, get_turf(boss_spawn)))
		reward_refs += WEAKREF(reward)

/datum/dungeon/proc/spawn_valuables()
	var/budget = clear_value_max ? rand(clear_value, clear_value_max) : clear_value
	budget = scale_clear_budget(budget)
	var/starting_budget = budget
	var/drop_count = 0
	if(guaranteed_valuable)
		for(var/i in 1 to rand(guaranteed_valuable_min, guaranteed_valuable_max))
			budget -= initial(guaranteed_valuable.loot_value)
			drop_count++
			drop_valuable(guaranteed_valuable, drop_count)
	var/list/candidates = merge_loot(occupier?.get_valuables(), occupier2?.get_valuables())
	while(length(candidates))
		var/obj/effect/spawner/lootdrop/spawner_type = pickweight(candidates)
		var/cost = initial(spawner_type.loot_value)
		if(cost <= 0 || cost > budget)
			candidates -= spawner_type
			continue
		budget -= cost
		drop_count++
		drop_valuable(spawner_type, drop_count)
	record_round_statistic(STATS_DUNGEON_VALUABLES_VALUE, starting_budget - budget)

/datum/dungeon/proc/drop_valuable(spawner_type, drop_count)
	var/atom/destination = length(chests) ? chests[(drop_count - 1) % length(chests) + 1] : get_turf(boss_spawn)
	var/list/before = destination.contents.Copy()
	new spawner_type(destination)
	for(var/atom/movable/valuable as anything in destination.contents - before)
		reward_refs += WEAKREF(valuable)

/datum/dungeon/proc/file_report()
	report_state = state
	report_holder = get_holder_name()
	report_garrison = garrison
	report_time = world.time

/datum/dungeon/proc/build_report_row(location)
	var/portal_closed = layout && state == DUNGEON_STATE_OCCUPIED && (reoccupy_timer || reoccupy_pending)
	return list(
		"name" = name,
		"region" = threat_region || "",
		"location" = location || "",
		"rumor" = get_rumor_name() || "",
		"report" = portal_closed ? DUNGEON_REPORT_UNSTABLE : (report_state || ""),
		"holder" = report_holder ? capitalize(report_holder) : "",
		"threat" = report_garrison || "",
		"reported" = report_state ? report_age_label() : "",
		"major" = major,
		"size" = recommended_size || "",
		"bands" = threat_region ? threat_bands_cleared : 0,
	)

/datum/dungeon/proc/get_rough_location()
	if(!rough_location)
		rough_location = SSdungeons.get_rough_location(boss_spawn, threat_region)
	return rough_location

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

/datum/dungeon_mapped_loot
	var/loot_type
	var/turf/home
	var/cost
	var/datum/weakref/chest_ref

/datum/dungeon_mapped_loot/New(loot_type, turf/home, cost, obj/structure/closet/crate/chest/loot_chest/chest)
	src.loot_type = loot_type
	src.home = home
	src.cost = cost
	if(chest)
		chest_ref = WEAKREF(chest)

/datum/dungeon_mapped_loot/proc/reset_chest()
	if(!chest_ref)
		return
	var/obj/structure/closet/crate/chest/loot_chest/chest = chest_ref.resolve()
	if(QDELETED(chest))
		chest = new loot_type(home)
		GLOB.loot_chests_pending -= chest
		chest_ref = WEAKREF(chest)
	chest.close()
	chest.locked = initial(chest.locked)

/datum/dungeon_mapped_loot/proc/spawn_loot()
	var/obj/structure/closet/crate/chest/loot_chest/chest = chest_ref?.resolve()
	if(chest_ref && QDELETED(chest))
		return list()
	var/atom/holder = chest || home
	var/list/before = holder.contents.Copy()
	if(chest)
		chest.generate_loot()
	else
		new loot_type(home)
	. = holder.contents - before
	if(chest)
		return
	var/obj/structure/closet/closet = locate() in home
	if(!closet || closet.opened)
		return
	for(var/obj/item/loot in .)
		loot.forceMove(closet)

/datum/dungeon_spawn_order
	var/mob_type
	var/turf/spawn_turf
	var/datum/dungeon_mapped_mob/record
	var/on_side2

/datum/dungeon_spawn_order/New(mob_type, turf/spawn_turf, datum/dungeon_mapped_mob/record, on_side2 = FALSE)
	src.mob_type = mob_type
	src.spawn_turf = spawn_turf
	src.on_side2 = on_side2
	src.record = record
