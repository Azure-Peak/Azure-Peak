/datum/dungeon
	var/name
	var/threat_region
	var/list/area_types = list()
	var/list/occupying_factions = list()
	var/list/layouts = list()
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
	var/obj/structure/fluff/traveltile/dungeon/pocket_exit/exit_portal
	var/list/cleared_ckeys = list()
	var/state = DUNGEON_STATE_EMPTY
	var/datum/dungeon_faction/occupier
	var/datum/quest_faction/quest_faction
	var/obj/effect/landmark/dungeon_boss/boss_spawn
	var/datum/weakref/boss_ref
	var/list/living_bosses = list()
	var/list/guard_spawns = list()
	var/list/boss_fight_spawns = list()
	var/list/boss_guards = list()
	var/list/ghost_boss_guards = list()
	var/list/extra_bosses = list()
	var/fight_scale = 0
	var/challenge_beaten = FALSE
	var/guard_spot_budget = DUNGEON_GUARD_SPOT_BUDGET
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
	var/clear_count = 0
	var/datum/dungeon_challenge/challenge
	var/list/spawned_refs = list()
	var/list/mapped_mobs = list()
	var/list/fixtures = list()
	var/list/mapped_loot = list()
	var/list/loot_refs = list()
	var/boss_fight_active = FALSE
	var/boss_waits = FALSE
	var/boss_held = FALSE
	var/active = FALSE
	var/presence_timer
	var/occupation_count = 0
	var/reoccupy_delay = DUNGEON_REOCCUPY_DELAY
	var/reoccupy_timer
	var/reoccupy_pending = FALSE
	var/report_state
	var/report_holder
	var/report_time
	var/list/reward_refs = list()
	var/list/spawn_queue = list()
	var/spawn_timer

/datum/dungeon/proc/setup()
	for(var/area/dungeon_area as anything in GLOB.areas)
		if(is_type_in_list(dungeon_area, area_types))
			RegisterSignal(dungeon_area, COMSIG_AREA_ENTERED, PROC_REF(on_area_entered))
	if(layout)
		record_layout()
	if(!boss_spawn)
		respawn_mapped_loot()
		return
	occupy(roll_occupier())

/datum/dungeon/proc/on_area_entered(area/source, atom/movable/arrived)
	SIGNAL_HANDLER
	if(!isliving(arrived))
		return
	var/mob/living/arrived_mob = arrived
	if(!arrived_mob.client || arrived_mob.stat == DEAD)
		return
	challenge?.enlist(arrived_mob)
	if(!active)
		activate()

/datum/dungeon/proc/activate()
	active = TRUE
	deltimer(empty_timer)
	empty_timer = null
	presence_timer = addtimer(CALLBACK(src, PROC_REF(check_presence)), DUNGEON_PRESENCE_CHECK, TIMER_STOPPABLE)
	file_report()

/datum/dungeon/proc/check_presence()
	presence_timer = null
	if(!has_players())
		deactivate()
		return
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
	else if(layout && state == DUNGEON_STATE_OCCUPIED && !reoccupy_timer)
		if(has_fallen_players())
			end_run()
			return
		empty_timer = addtimer(CALLBACK(src, PROC_REF(on_empty_due)), DUNGEON_POCKET_EMPTY_DELAY, TIMER_STOPPABLE)

/datum/dungeon/proc/roll_occupier(skip)
	var/list/choices = occupying_factions.Copy()
	if(skip && length(choices) > 1)
		choices -= skip
	if(!length(choices))
		return null
	return pickweight(choices)

/datum/dungeon/proc/on_reoccupy_due()
	reoccupy_timer = null
	if(run_timer)
		end_run()
	if(active)
		reoccupy_pending = TRUE
		return
	reoccupy()

/datum/dungeon/proc/reoccupy()
	var/skip = occupier?.type
	evict()
	reset_fixtures()
	return_survivors()
	occupy(roll_occupier(skip))

/datum/dungeon/proc/occupy(faction_type)
	if(!faction_type)
		return FALSE
	var/datum/dungeon_faction/rolled = new faction_type()
	var/datum/quest_faction/faction = rolled.roll_quest_faction()
	var/boss_type = rolled.pick_boss_type(faction)
	if(!boss_type)
		return FALSE
	populate(rolled, faction, boss_type)
	seal_chests()
	respawn_mapped_loot()
	return TRUE

/datum/dungeon/proc/populate(datum/dungeon_faction/rolled, datum/quest_faction/faction, boss_type)
	occupation_count++
	var/mob/living/boss = spawn_dungeon_mob(boss_type, boss_spawn)
	register_boss(boss)
	if(faction)
		queue_guards(faction, rolled.excluded_guard_types)
	queue_mapped_mobs()
	start_spawning()
	boss_ref = WEAKREF(boss)
	occupier = rolled
	quest_faction = faction
	state = DUNGEON_STATE_OCCUPIED
	boss_fight_active = FALSE
	fight_scale = 0
	challenge_beaten = FALSE
	set_fog(TRUE)
	reset_boss_levers()
	set_boss_gates_open(FALSE)
	if(boss_waits)
		hold_boss()

/datum/dungeon/proc/queue_guards(datum/quest_faction/faction, list/excluded_types)
	var/list/guard_types = faction.mob_types.Copy()
	guard_types -= excluded_types
	if(!length(guard_types))
		return
	var/list/ranged_types = list()
	for(var/path in guard_types)
		if(is_ranged_mob_type(path))
			ranged_types[path] = guard_types[path]
	for(var/obj/effect/landmark/dungeon_guard/guard_spawn as anything in guard_spawns)
		var/list/candidates = (guard_spawn.ranged && length(ranged_types)) ? ranged_types : guard_types
		queue_group(candidates, guard_spot_budget, DUNGEON_GUARD_SPOT_MAX_MOBS, guard_spawn)

/datum/dungeon/proc/queue_group(list/candidates, budget, max_mobs, atom/spawn_point)
	var/list/picks = compose_threat_picks(candidates, budget, max_mobs)
	var/list/spawn_turfs = get_group_turfs(spawn_point)
	for(var/i in 1 to length(picks))
		spawn_queue += new /datum/dungeon_spawn_order(picks[i], spawn_turfs[(i - 1) % length(spawn_turfs) + 1])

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
			spawn_dungeon_mob(order.mob_type, order.spawn_turf)
		qdel(order)
	start_spawning()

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
	addtimer(CALLBACK(src, PROC_REF(tag_gear), WEAKREF(claimed)), CONTRACT_GEAR_MARK_DELAY)

/datum/dungeon/proc/tag_gear(datum/weakref/mob_ref)
	var/mob/living/owner = mob_ref.resolve()
	if(!owner)
		return
	for(var/obj/item/gear in owner.GetAllContents(/obj/item))
		gear.AddComponent(/datum/component/dungeon_gear, src)

/datum/dungeon/proc/claim_mapped_mob(mob/living/mapped)
	claim_mob(mapped)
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
	claim_mob(restored)
	restored.mark_contract_spawned(head_bounty = TRUE)
	record.mob_ref = WEAKREF(restored)

/datum/dungeon/proc/respawn_mapped_loot()
	for(var/datum/weakref/loot_ref as anything in loot_refs)
		var/obj/loot = loot_ref.resolve()
		if(loot && (isturf(loot.loc) || istype(loot.loc, /obj/structure/closet)) && is_type_in_list(get_area(loot), area_types))
			qdel(loot)
	loot_refs.Cut()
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
	release_boss()
	if(length(boss_fight_spawns))
		INVOKE_ASYNC(src, PROC_REF(scale_boss_fight))

/datum/dungeon/proc/can_challenge()
	if(state != DUNGEON_STATE_OCCUPIED || boss_fight_active || challenge)
		return FALSE
	var/mob/living/boss = boss_ref?.resolve()
	return boss && boss.stat != DEAD && !boss.key

/datum/dungeon/proc/offer_challenge(mob/living/user, obj/structure/trigger)
	if(challenge?.polling)
		to_chat(user, span_warning("[trigger] seems stuck."))
		return DUNGEON_TRIGGER_BLOCKED
	if(is_boss_locked())
		to_chat(user, span_warning("You try to pull the [trigger.name], but it won't move. [get_lock_hint(trigger)]"))
		return DUNGEON_TRIGGER_BLOCKED
	if(!can_challenge())
		return DUNGEON_TRIGGER_PROCEED
	var/accepted = tgui_alert(user, "You pull at the [trigger.name]... DO YOU WISH TO SUMMON A GREATER CHALLENGE?", name, list("Yes", "No")) == "Yes"
	if(QDELETED(trigger) || !user.Adjacent(trigger) || !can_challenge())
		return DUNGEON_TRIGGER_BLOCKED
	if(!accepted)
		return DUNGEON_TRIGGER_PROCEED
	challenge = new /datum/dungeon_challenge(src)
	return DUNGEON_TRIGGER_CHALLENGED

/datum/dungeon/proc/evict()
	challenge?.end()
	unregister_bosses()
	boss_ref = null
	deltimer(reoccupy_timer)
	reoccupy_timer = null
	reoccupy_pending = FALSE
	deltimer(empty_timer)
	empty_timer = null
	deltimer(spawn_timer)
	spawn_timer = null
	QDEL_LIST(spawn_queue)
	for(var/datum/weakref/reward_ref as anything in reward_refs)
		var/atom/movable/reward = reward_ref.resolve()
		if(!reward)
			continue
		if((reward.loc in chests) || (isturf(reward.loc) && is_type_in_list(get_area(reward), area_types)))
			qdel(reward)
	reward_refs.Cut()
	clear_spawned_mobs()
	occupier = null
	quest_faction = null
	state = DUNGEON_STATE_EMPTY
	set_fog(FALSE)
	if(layout)
		clean_layout()
		release_party()

/datum/dungeon/proc/clear_spawned_mobs()
	for(var/datum/weakref/spawned_ref as anything in spawned_refs)
		var/mob/living/spawned = spawned_ref.resolve()
		if(spawned && (spawned.stat != DEAD || !spawned.mind))
			qdel(spawned)
	spawned_refs.Cut()

/datum/dungeon/proc/set_fog(raised)
	for(var/obj/effect/oneway/dungeon_fog/fog as anything in fog_walls)
		fog.set_raised(raised)

/datum/dungeon/proc/reset_boss_levers()
	for(var/obj/structure/lever/lever as anything in boss_levers + lock_levers)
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
	UnregisterSignal(source, list(COMSIG_MOB_DEATH, COMSIG_PARENT_QDELETING))
	source.remove_filter(DUNGEON_BOSS_OUTLINE)
	if(challenge?.taken && source == boss_ref?.resolve())
		challenge_beaten = TRUE
	drop_boss(source)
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
	reoccupy_timer = addtimer(CALLBACK(src, PROC_REF(on_reoccupy_due)), reoccupy_delay, TIMER_STOPPABLE)
	file_report()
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
	var/list/global_gear = GLOB.dungeon_global_gear.Copy()
	var/list/global_utilities = GLOB.dungeon_global_utilities.Copy()
	var/list/faction_pool = occupier?.completion_pool?.Copy()
	var/has_faction_reward = length(faction_pool)
	if(has_faction_reward)
		global_gear -= faction_pool
		global_utilities -= faction_pool
	for(var/i in 1 to artifact_rolls + extra_rolls)
		add_reward((i <= min_unique_rolls && length(faction_pool)) ? take_dungeon_loot(faction_pool) : take_global_dungeon_loot(global_gear, global_utilities, global_gear_chance))
	if(has_faction_reward && prob(DUNGEON_GLOBAL_LOOT_CHANCE))
		add_reward(take_global_dungeon_loot(global_gear, global_utilities, global_gear_chance))
	if(prob(DUNGEON_BONUS_LOOT_CHANCE))
		add_reward(pickweight(GLOB.dungeon_bonus_loot))
	spawn_valuables()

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
	var/list/faction_valuables = occupier?.valuables
	var/list/candidates = length(faction_valuables) ? faction_valuables.Copy() : GLOB.dungeon_valuables.Copy()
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

/datum/dungeon_spawn_order/New(mob_type, turf/spawn_turf, datum/dungeon_mapped_mob/record)
	src.mob_type = mob_type
	src.spawn_turf = spawn_turf
	src.record = record
