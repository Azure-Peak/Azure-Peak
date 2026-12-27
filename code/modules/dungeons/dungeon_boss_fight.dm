/datum/dungeon/proc/register_boss(mob/living/boss)
	boss.add_filter(DUNGEON_BOSS_OUTLINE, 1, list("type" = "drop_shadow", "color" = DUNGEON_BOSS_OUTLINE_COLOR, "size" = 0.1))
	if(ishuman(boss))
		ADD_TRAIT(boss, TRAIT_TEMPO, TRAIT_GENERIC)
	living_bosses += WEAKREF(boss)
	RegisterSignals(boss, list(COMSIG_MOB_DEATH, COMSIG_PARENT_QDELETING), PROC_REF(on_boss_death))

/datum/dungeon/proc/hold_boss()
	var/mob/living/boss = boss_ref?.resolve()
	if(!boss?.ai_controller)
		return
	boss_held = TRUE
	boss.ai_controller.PauseAi(INFINITY)
	RegisterSignal(boss, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(on_held_boss_attacked))

/datum/dungeon/proc/release_boss()
	if(!boss_held)
		return
	boss_held = FALSE
	var/mob/living/boss = boss_ref?.resolve()
	if(!boss)
		return
	UnregisterSignal(boss, COMSIG_ATOM_WAS_ATTACKED)
	boss.ai_controller?.PauseAi(0)

/datum/dungeon/proc/on_held_boss_attacked(mob/living/source, atom/attacker, damage)
	SIGNAL_HANDLER
	activate_boss_fight()

/datum/dungeon/proc/unregister_bosses()
	release_boss()
	for(var/datum/weakref/living_ref as anything in living_bosses)
		var/mob/living/boss = living_ref.resolve()
		if(boss)
			UnregisterSignal(boss, list(COMSIG_MOB_DEATH, COMSIG_PARENT_QDELETING))
	living_bosses.Cut()

/datum/dungeon/proc/drop_boss(mob/living/fallen)
	for(var/datum/weakref/living_ref as anything in living_bosses.Copy())
		var/mob/living/boss = living_ref.resolve()
		if(!boss || boss == fallen || boss.stat == DEAD)
			living_bosses -= living_ref

/datum/dungeon/proc/count_fighters()
	var/list/fighters = get_players()
	var/mob/living/boss = boss_ref?.resolve()
	if(boss)
		fighters -= boss
	return min(length(fighters), FELLOWSHIP_MAX_MEMBERS)

/datum/dungeon/proc/scale_boss_fight()
	if(!length(boss_guards))
		return
	fight_scale = count_fighters()
	var/rung = get_fight_rung(fight_scale) + 1
	var/mob/living/main_boss = boss_ref?.resolve()
	var/list/guard_counts = (main_boss?.key && length(ghost_boss_guards)) ? ghost_boss_guards : boss_guards
	var/list/guard_spots = list()
	var/list/boss_spots = list()
	for(var/obj/effect/landmark/dungeon_guard/boss_fight/spot as anything in shuffle(boss_fight_spawns))
		if(spot.extra_boss)
			boss_spots += spot
		else
			guard_spots += spot
	if(length(extra_bosses))
		spawn_boss_fighters(boss_spots, extra_bosses[rung], TRUE)
	spawn_boss_fighters(guard_spots, guard_counts[rung])

/datum/dungeon/proc/spawn_boss_fighters(list/spots, count, are_bosses = FALSE)
	if(!length(spots))
		return
	for(var/i in 1 to count)
		if(state != DUNGEON_STATE_OCCUPIED)
			return
		var/obj/effect/landmark/dungeon_guard/boss_fight/spot = spots[(i - 1) % length(spots) + 1]
		var/mob_type = are_bosses ? occupier.pick_boss_type(quest_faction) : occupier.pick_boss_guard_type(quest_faction, spot.ranged)
		if(!mob_type)
			return
		var/mob/living/spawned = spawn_dungeon_mob(mob_type, i > length(spots) ? pick(get_group_turfs(spot)) : spot)
		if(are_bosses)
			register_boss(spawned)

/datum/dungeon/proc/get_fight_rung(fighters)
	return FLOOR(fighters / DUNGEON_FIGHT_PLAYERS_PER_RUNG, 1)

/datum/dungeon/proc/scale_clear_budget(budget)
	return round(budget * (1 + DUNGEON_FIGHT_VALUE_PER_RUNG * get_fight_rung(fight_scale)))

/datum/dungeon_faction/proc/pick_boss_guard_type(datum/quest_faction/faction, ranged = FALSE)
	var/list/candidates = list()
	if(length(boss_guard_types))
		candidates = boss_guard_types.Copy()
	else if(faction)
		candidates = faction.mob_types.Copy()
		candidates -= faction.boss_mob_types
		candidates -= excluded_guard_types
	if(!length(candidates))
		return null
	if(ranged)
		var/list/ranged_types = list()
		for(var/path in candidates)
			if(is_ranged_mob_type(path))
				ranged_types[path] = candidates[path]
		if(length(ranged_types))
			candidates = ranged_types
	return pickweight(candidates)
