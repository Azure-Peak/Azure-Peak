/datum/dungeon/proc/register_boss(mob/living/boss)
	boss.add_filter(DUNGEON_BOSS_OUTLINE, 1, list("type" = "drop_shadow", "color" = DUNGEON_BOSS_OUTLINE_COLOR, "size" = 0.1))
	if(ishuman(boss))
		ADD_TRAIT(boss, TRAIT_TEMPO, TRAIT_GENERIC)
		ADD_TRAIT(boss, TRAIT_ZOMBIE_IMMUNE, TRAIT_GENERIC)
	living_bosses += WEAKREF(boss)
	all_boss_refs += WEAKREF(boss)
	RegisterSignals(boss, list(COMSIG_MOB_DEATH, COMSIG_PARENT_QDELETING), PROC_REF(on_boss_death))
	RegisterSignal(boss, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(on_boss_attacked))
	RegisterSignal(boss, COMSIG_LIVING_HEALTH_UPDATE, PROC_REF(on_boss_health_update))
	RegisterSignal(boss, COMSIG_MOVABLE_PRE_MOVE, PROC_REF(on_boss_pre_move))

/datum/dungeon/proc/on_boss_pre_move(mob/living/source, atom/newloc)
	SIGNAL_HANDLER
	if(is_type_in_list(get_area(source), area_types) && !is_type_in_list(get_area(newloc), area_types))
		return COMPONENT_MOVABLE_BLOCK_PRE_MOVE

/datum/dungeon/proc/hold_boss()
	var/mob/living/boss = boss_ref?.resolve()
	if(!boss?.ai_controller)
		return
	boss_held = TRUE
	boss.ai_controller.PauseAi(INFINITY)

/datum/dungeon/proc/release_boss()
	if(!boss_held)
		return
	boss_held = FALSE
	var/mob/living/boss = boss_ref?.resolve()
	boss?.ai_controller?.PauseAi(0)

/datum/dungeon/proc/on_boss_attacked(mob/living/source, atom/attacker, damage)
	SIGNAL_HANDLER
	if(ismob(attacker))
		var/mob/attacking_mob = attacker
		if((FACTION_DUNGEON in attacking_mob.faction) || (FACTION_DUNGEON_2 in attacking_mob.faction))
			return
	provoke_boss()

/datum/dungeon/proc/on_boss_health_update(mob/living/source)
	SIGNAL_HANDLER
	if(boss_fight_active || occupier2 || !active)
		return
	if(source.getBruteLoss() + source.getFireLoss() + source.getToxLoss() + source.getOxyLoss() > 0)
		provoke_boss()

/datum/dungeon/proc/provoke_boss()
	if(state != DUNGEON_STATE_OCCUPIED || boss_fight_active || challenge)
		return
	set_boss_gates_open(TRUE)
	activate_boss_fight()

/datum/dungeon/proc/protect_boss_room()
	var/list/room = find_boss_room()
	if(!length(room))
		log_mapping("[name] has no enclosed boss room to make unbreakable")
		return
	var/list/shell = list()
	for(var/turf/tile as anything in room)
		for(var/turf/neighbor in range(1, tile))
			shell[neighbor] = TRUE
	for(var/turf/tile as anything in shell)
		protect_boss_room_tile(tile)
		var/turf/above = GET_TURF_ABOVE(tile)
		if(above)
			protect_boss_room_tile(above)
	for(var/obj/structure/boss_gate as anything in boss_gates)
		boss_gate.resistance_flags |= INDESTRUCTIBLE

/datum/dungeon/proc/protect_boss_room_tile(turf/tile)
	tile.turf_flags |= TURF_UNBREAKABLE
	for(var/obj/structure/barrier in tile)
		if(istype(barrier, /obj/structure/bars) || istype(barrier, /obj/structure/roguewindow))
			barrier.resistance_flags |= INDESTRUCTIBLE

/datum/dungeon/proc/find_boss_room()
	. = list()
	var/list/seen = list()
	var/list/frontier = list()
	for(var/obj/structure/gate/gate as anything in GLOB.biggates)
		if(SSdungeons.get_dungeon_at(gate) != src)
			continue
		for(var/turf/gate_tile as anything in gate.turfsy)
			seen[gate_tile] = TRUE
	for(var/obj/effect/landmark/dungeon_boss/spot in list(boss_spawn, boss_spawn2))
		var/turf/start = get_turf(spot)
		seen[start] = TRUE
		frontier += start
	while(length(frontier))
		var/turf/tile = frontier[length(frontier)]
		frontier.len--
		. += tile
		if(length(.) > DUNGEON_BOSS_ROOM_MAX_TILES)
			return list()
		for(var/direction in GLOB.cardinals)
			var/turf/neighbor = get_step(tile, direction)
			if(!neighbor || seen[neighbor])
				continue
			seen[neighbor] = TRUE
			if(!is_boss_room_edge(neighbor))
				frontier += neighbor

/datum/dungeon/proc/is_boss_room_edge(turf/tile)
	var/static/list/edge_types = list(
		/obj/effect/oneway/dungeon_fog,
		/obj/effect/dungeon_fight_trigger,
		/obj/structure/bars,
		/obj/structure/roguewindow,
	)
	if(tile.density || !is_type_in_list(get_area(tile), area_types))
		return TRUE
	for(var/obj/blocker in tile)
		if(is_type_in_list(blocker, edge_types) && !istype(blocker, /obj/structure/bars/pipe))
			return TRUE
	return FALSE

/datum/dungeon/proc/unregister_bosses()
	release_boss()
	for(var/datum/weakref/living_ref as anything in living_bosses)
		var/mob/living/boss = living_ref.resolve()
		if(boss)
			UnregisterSignal(boss, DUNGEON_BOSS_SIGNALS)
	living_bosses.Cut()
	all_boss_refs.Cut()

/datum/dungeon/proc/is_boss(mob/living/target)
	return target == boss_ref?.resolve() || (WEAKREF(target) in all_boss_refs)

/datum/dungeon/proc/get_other_bosses()
	. = list()
	var/mob/living/main_boss = boss_ref?.resolve()
	for(var/datum/weakref/living_ref as anything in living_bosses)
		var/mob/living/boss = living_ref.resolve()
		if(boss && boss != main_boss && boss.stat != DEAD && !boss.key && !(FACTION_DUNGEON_2 in boss.faction))
			. += boss

/datum/dungeon/proc/get_ghost_extra_boss_count()
	var/fighters = count_fighters()
	var/allowed = length(ghost_extra_bosses) ? ghost_extra_bosses[get_fight_rung(fighters) + 1] : 0
	return min(allowed, get_extra_boss_count(fighters) + length(get_other_bosses()))

/datum/dungeon/proc/get_extra_boss_count(fighters = count_fighters())
	if(!length(extra_bosses) || !occupier?.extra_boss_allowed)
		return 0
	return min(extra_bosses[get_fight_rung(fighters) + 1], max(DUNGEON_FIGHT_MAX_BOSSES - length(living_bosses), 0))

/datum/dungeon/proc/drop_boss(mob/living/fallen)
	for(var/datum/weakref/living_ref as anything in living_bosses.Copy())
		var/mob/living/boss = living_ref.resolve()
		if(!boss || boss == fallen || boss.stat == DEAD)
			living_bosses -= living_ref

/datum/dungeon/proc/get_boss_title(mob/living/boss)
	var/title = get_npc_class_name(boss)
	if(!title)
		return null
	var/datum/npc_archetype/archetype = get_npc_part(boss.npc_archetype)
	if(archetype?.job && findtext(title, "Boss"))
		title = archetype.job
	title = splittext(title, " (")[1]
	return findtext(boss.real_name || boss.name, title) ? null : title

/datum/dungeon/proc/show_boss_intro()
	var/mob/living/main_boss = boss_ref?.resolve()
	if(state != DUNGEON_STATE_OCCUPIED || !boss_fight_active || !main_boss || main_boss.stat == DEAD)
		return
	var/title = get_boss_title(main_boss)
	var/list/lines = list("<span style='[DUNGEON_BOSS_INTRO_NAME_STYLE]'>[capitalize(main_boss.real_name || main_boss.name)]</span>")
	if(title)
		lines += "<span style='[DUNGEON_BOSS_INTRO_CLASS_STYLE]'>[title]</span>"
	for(var/datum/weakref/living_ref as anything in living_bosses)
		var/mob/living/other = living_ref.resolve()
		if(!other || other == main_boss || other.stat == DEAD)
			continue
		title = get_boss_title(other)
		lines += "<span style='[DUNGEON_BOSS_INTRO_EXTRA_STYLE]'>[capitalize(other.real_name || other.name)][title ? ", [title]" : ""]</span>"
	var/text = lines.Join("<br>")
	for(var/mob/living/player as anything in get_players())
		if(!is_boss(player))
			player.show_area_text(text)

/datum/dungeon/proc/announce_boss_death(mob/living/fallen)
	var/boss_name = fallen.real_name || fallen.name
	var/bosses_left = length(living_bosses)
	tell_players(span_danger("<b>[capitalize(boss_name)] has fallen![bosses_left ? " [bosses_left] [bosses_left == 1 ? "boss remains" : "bosses remain"]." : ""]</b>"))
	var/list/fighters = list()
	for(var/mob/living/player as anything in get_players())
		if(!is_boss(player))
			fighters += key_name(player)
	log_game("DUNGEON BOSS: [fallen.key ? key_name(fallen) : boss_name] died in [name] ([threat_region]), [bosses_left] left. Adventurers: [english_list(fighters, nothing_text = "none")].")
	if(fallen.key)
		message_admins("[key_name_admin(fallen)] died as a boss of [name] at [ADMIN_COORDJMP(fallen)] ([threat_region]).")

/datum/dungeon/proc/announce_clear()
	for(var/mob/living/player as anything in get_players())
		player.show_area_text("DUNGEON CLEARED")
		if(!layout)
			to_chat(player, span_boldnotice("[name] has been cleared."))

/datum/dungeon/proc/count_fighters()
	var/list/fighters = get_players()
	var/mob/living/boss = boss_ref?.resolve()
	if(boss)
		fighters -= boss
	return min(length(fighters), FELLOWSHIP_MAX_MEMBERS)

/datum/dungeon/proc/scale_boss_fight()
	if(!length(boss_guards) && !length(extra_bosses))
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
	var/extra_count = get_extra_boss_count(fight_scale)
	var/guard_count = length(guard_counts) ? guard_counts[rung] : 0
	if(extra_count)
		spawn_boss_fighters(boss_spots, extra_count, TRUE)
		guard_count = max(guard_count - extra_count, 0)
		if(!horde_boss_fight)
			guard_count = min(guard_count, max(fight_scale - length(living_bosses), 0))
	if(challenge)
		var/ghost_extras = challenge.fill_extra_bosses(get_other_bosses())
		guard_count = max(guard_count - ghost_extras * DUNGEON_GHOST_EXTRA_BOSS_GUARDS + min(ghost_extras, extra_count), 0)
	spawn_boss_fighters(guard_spots, guard_count)

/datum/dungeon/proc/spawn_boss_fighters(list/spots, count, are_bosses = FALSE)
	if(!length(spots) && !are_bosses)
		return
	for(var/i in 1 to count)
		if(state != DUNGEON_STATE_OCCUPIED)
			return
		var/obj/effect/landmark/dungeon_guard/boss_fight/spot = length(spots) ? spots[(i - 1) % length(spots) + 1] : null
		var/on_side2 = spot?.faction2 && occupier2
		var/datum/dungeon_faction/holder = on_side2 ? occupier2 : occupier
		var/mob_type = are_bosses ? holder.pick_extra_boss_type() : holder.pick_boss_guard_type(spot.ranged)
		if(!mob_type)
			return
		var/atom/spawn_point = spot
		if(!spot)
			spawn_point = get_boss_side_turf()
		else if(i > length(spots))
			spawn_point = pick(get_group_turfs(spot))
		var/mob/living/spawned = spawn_dungeon_mob(mob_type, spawn_point, on_side2)
		if(are_bosses)
			register_boss(spawned)
		challenge?.hold_fighter(spawned)

/datum/dungeon/proc/get_boss_side_turf()
	var/list/turfs = get_group_turfs(boss_spawn)
	if(length(turfs) > 1)
		turfs.Cut(1, 2)
	return pick(turfs)

/datum/dungeon/proc/get_fight_rung(fighters)
	return min(FLOOR(fighters / DUNGEON_FIGHT_PLAYERS_PER_RUNG, 1), DUNGEON_FIGHT_MAX_RUNG)

/datum/dungeon/proc/scale_clear_budget(budget)
	return round(budget * garrison_multiplier * (1 + DUNGEON_FIGHT_VALUE_PER_RUNG * get_fight_rung(fight_scale)))
