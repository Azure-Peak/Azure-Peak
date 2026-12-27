/datum/quest/kill
	var/streams = FALSE
	var/stream_noun = "band"
	var/fight_started = FALSE
	var/list/stream_reserve
	var/stream_pool_tp = 0
	var/stream_sent_tp = 0
	var/stream_refill_tp = 0
	var/next_reinforce_at = 0
	var/final_wave_at = 0
	var/final_wave_started = FALSE
	var/stream_won = FALSE
	var/stream_boss_reserved = TRUE
	var/final_boss_type
	var/datum/weakref/final_boss_ref
	var/final_boss_name
	var/stream_tick_id
	var/deadline_timer_id
	var/deadline_warn_first_id
	var/deadline_warn_second_id
	var/deadline_warn_third_id
	var/datum/weakref/stream_landmark_ref
	var/current_archetype = QUEST_STREAM_ARCHETYPE_WARBAND
	var/opening_archetype = QUEST_STREAM_ARCHETYPE_WARBAND

/datum/quest/kill/proc/start_stream(obj/effect/landmark/quest_spawner/landmark)
	if(failed || complete || fight_started)
		return
	if(!landmark)
		fail_hunt(stream_fail_text())
		return
	fight_started = TRUE
	stream_landmark_ref = WEAKREF(landmark)
	compose_pool()
	if(!length(stream_reserve))
		fail_hunt(stream_fail_text())
		return
	if(kills_count_progress)
		progress_current = 0
		progress_required = length(stream_reserve) + 1
	stream_refill_tp = round(stream_pool_tp * QUEST_STREAM_OPENING_SHARE)
	release_reserve(stream_refill_tp, QUEST_STREAM_FIELD_MAX_MOBS)
	next_reinforce_at = world.time + QUEST_STREAM_REINFORCE_INTERVAL
	final_wave_at = world.time + rand(QUEST_STREAM_FINAL_WAVE_TIME_MIN, QUEST_STREAM_FINAL_WAVE_TIME_MAX)
	start_stream_timers()
	play_stream_sound('sound/items/horn/rghorn.ogg')
	if(proclaimed)
		announce_to_defenders("<b>Your foes have prepared for your arrival!</b> Prepare for a harder fight!")
	current_archetype = opening_archetype
	announce_to_defenders("<b>The [stream_noun]</b> [wave_flavor()] More will follow until their leader takes the field. You have [QUEST_STREAM_TIMER_DS / 600] minutes.")
	quest_scroll?.update_quest_text()

/datum/quest/kill/proc/compose_pool()
	stream_reserve = list()
	stream_pool_tp = 0
	final_boss_type = ringleader_type
	if(!final_boss_type && faction)
		final_boss_type = faction.pick_boss_mob_type() || priciest_mob_type()
	var/pool_budget = tp_budget
	if(stream_boss_reserved && final_boss_type)
		pool_budget = max(round(tp_budget / 2), tp_budget - initial_threat_point(final_boss_type))
	var/groups = max(1, round(pool_budget / QUEST_STREAM_GROUP_TP))
	var/saved_budget = tp_budget
	tp_budget = round(pool_budget / groups)
	for(var/i in 1 to groups)
		current_archetype = pickweight(QUEST_STREAM_ARCHETYPE_WEIGHTS)
		if(i == 1)
			opening_archetype = current_archetype
		for(var/path in compose_warband())
			stream_reserve += path
			stream_pool_tp += initial_threat_point(path)
	tp_budget = saved_budget

/datum/quest/kill/proc/archetype_weights(list/base)
	if(current_archetype == QUEST_STREAM_ARCHETYPE_WARBAND)
		return base
	var/favor_expensive = (current_archetype == QUEST_STREAM_ARCHETYPE_ELITE)
	var/list/out = list()
	for(var/path in base)
		var/tp = max(initial_threat_point(path), 1)
		var/ratio = favor_expensive ? (tp / QUEST_STREAM_ARCHETYPE_PIVOT_TP) : (QUEST_STREAM_ARCHETYPE_PIVOT_TP / tp)
		out[path] = max(1, round(base[path] * (ratio ** QUEST_STREAM_ARCHETYPE_BIAS_STRENGTH)))
	return out

/datum/quest/kill/proc/stream_threat_budget()
	return round(tp_budget * fellowship_threat_mult * proclamation_threat_mult())

/datum/quest/kill/proc/release_reserve(tp_wanted, max_count)
	var/obj/effect/landmark/quest_spawner/landmark = stream_landmark_ref?.resolve()
	if(!landmark)
		return 0
	var/room = QUEST_STREAM_FIELD_MAX_MOBS - count_field_mobs()
	var/released_tp = 0
	var/released = 0
	while(length(stream_reserve) && released_tp < tp_wanted && released < max_count && room > 0)
		var/path = stream_reserve[1]
		stream_reserve.Cut(1, 2)
		var/tp = initial_threat_point(path)
		if(!spawn_hidden_mob(landmark, path))
			stream_pool_tp -= tp
			if(kills_count_progress)
				progress_required = max(0, progress_required - 1)
			continue
		released_tp += tp
		stream_sent_tp += tp
		released++
		room--
	if(released)
		pop_all_spawners()
	return released

/datum/quest/kill/proc/count_field_mobs()
	. = 0
	for(var/datum/weakref/W in tracked_atoms)
		var/mob/living/M = W.resolve()
		if(istype(M) && M.stat != DEAD)
			.++

/datum/quest/kill/proc/standing_tp()
	. = 0
	var/mob/living/boss = final_boss_ref?.resolve()
	for(var/datum/weakref/W in tracked_atoms)
		var/mob/living/M = W.resolve()
		if(!istype(M) || M == boss || M.stat != CONSCIOUS)
			continue
		. += initial_threat_point(M.type)

/datum/quest/kill/proc/stream_tick()
	if(failed || complete)
		clear_stream_timers()
		return
	if(final_wave_started)
		if(length(stream_reserve))
			release_reserve(INFINITY, QUEST_STREAM_FIELD_MAX_MOBS)
		else
			stop_stream_tick()
		return
	var/standing = standing_tp()
	if(!length(stream_reserve) || world.time >= final_wave_at || (stream_sent_tp - standing) >= stream_pool_tp * QUEST_STREAM_FINAL_WAVE_BROKEN_SHARE)
		start_final_wave()
		return
	if(world.time >= next_reinforce_at)
		next_reinforce_at = world.time + QUEST_STREAM_REINFORCE_INTERVAL
		if(release_reserve(round(stream_pool_tp * QUEST_STREAM_REINFORCE_SHARE), QUEST_STREAM_FIELD_MAX_MOBS))
			announce_to_defenders("More [faction ? faction.name_plural : "raiders"] join the fight.")
		return
	if(standing < stream_refill_tp)
		release_reserve(stream_refill_tp - standing, QUEST_STREAM_BATCH_MAX)

/datum/quest/kill/proc/start_final_wave()
	if(final_wave_started || failed || complete)
		return
	final_wave_started = TRUE
	var/obj/effect/landmark/quest_spawner/landmark = stream_landmark_ref?.resolve()
	if(landmark)
		spawn_final_boss(landmark)
	release_reserve(INFINITY, QUEST_STREAM_FIELD_MAX_MOBS)
	pop_all_spawners()
	play_stream_sound('sound/items/horn/rghorn.ogg')
	announce_to_defenders("<b>[final_boss_name || "Their leader"] charges</b> with the last of the [faction ? faction.name_plural : "raiders"].")
	quest_scroll?.update_quest_text()
	if(!final_boss_ref)
		stream_progress_update()

/datum/quest/kill/proc/priciest_mob_type()
	var/best_path
	var/best_tp = 0
	for(var/path in faction.mob_types)
		var/tp = initial_threat_point(path)
		if(tp > best_tp)
			best_tp = tp
			best_path = path
	return best_path

/datum/quest/kill/proc/spawn_final_boss(obj/effect/landmark/quest_spawner/landmark)
	var/boss_type = final_boss_type
	var/mob/living/boss = boss_type ? spawn_hidden_mob(landmark, boss_type) : null
	if(!boss)
		if(kills_count_progress)
			progress_required = max(0, progress_required - 1)
		return
	final_boss_ref = WEAKREF(boss)
	if(boss_type == ringleader_type && band_leader_name)
		final_boss_name = band_leader_name
	else if(faction?.boss_name_file)
		final_boss_name = faction.generate_boss_name(boss_type)
	if(final_boss_name)
		addtimer(CALLBACK(src, PROC_REF(rename_quest_boss), WEAKREF(boss), final_boss_name), QUEST_BOSS_RENAME_DELAY)

/datum/quest/kill/on_progress_update()
	if(!streams || !kills_count_progress)
		return ..()
	stream_progress_update()

/datum/quest/kill/proc/stream_progress_update()
	if(failed || complete || stream_won || !final_wave_started)
		return
	if(final_boss_ref)
		var/mob/living/boss = final_boss_ref.resolve()
		if(!QDELETED(boss) && boss.stat != DEAD)
			return
	else if(length(stream_reserve) || any_guardians_alive())
		return
	on_boss_killed()

/datum/quest/kill/proc/on_boss_killed()
	stream_won = TRUE
	clear_stream_timers()
	announce_to_defenders("<b>[final_boss_name || "Their leader"] has fallen.</b> The [faction ? faction.name_plural : "raiders"] break and flee.")
	despawn_live_hunt_mobs()
	on_stream_won()

/datum/quest/kill/proc/on_stream_won()
	mark_complete()

/datum/quest/kill/proc/get_defenders()
	var/list/defenders = list()
	var/mob/living/bearer = quest_receiver_reference?.resolve()
	if(!QDELETED(bearer))
		defenders |= bearer
		if(bearer.current_fellowship)
			for(var/mob/living/M as anything in bearer.current_fellowship.get_members())
				if(!QDELETED(M))
					defenders |= M
	return defenders

/datum/quest/kill/proc/announce_to_defenders(msg)
	for(var/mob/living/M as anything in get_defenders())
		to_chat(M, span_notice(msg))

/datum/quest/kill/proc/play_stream_sound(soundin)
	var/obj/effect/landmark/quest_spawner/landmark = stream_landmark_ref?.resolve()
	var/turf/center = landmark ? get_turf(landmark) : null
	if(!center)
		return
	playsound(center, soundin, 100, FALSE, QUEST_STREAM_HORN_EXTRARANGE)

/datum/quest/kill/proc/wave_flavor()
	var/who = faction ? faction.name_plural : "raiders"
	switch(current_archetype)
		if(QUEST_STREAM_ARCHETYPE_SWARM)
			return "breaks over you - a tide of [who]."
		if(QUEST_STREAM_ARCHETYPE_ELITE)
			return "advances - a hardened [faction ? faction.group_word : "band"] of [who]."
	return "descends on you - a [faction ? faction.group_word : "band"] of [who]."

/datum/quest/kill/proc/stream_fail_text()
	return "<b>The [stream_noun] holds.</b> The scroll smolders and crumbles in your grip."

/datum/quest/kill/proc/start_stream_timers()
	clear_stream_timers()
	stream_tick_id = addtimer(CALLBACK(src, PROC_REF(stream_tick)), QUEST_STREAM_TICK, TIMER_STOPPABLE | TIMER_LOOP | TIMER_DELETE_ME)
	deadline_timer_id = addtimer(CALLBACK(src, PROC_REF(on_stream_timeout)), QUEST_STREAM_TIMER_DS, TIMER_STOPPABLE)
	if(QUEST_STREAM_TIMER_DS > QUEST_STREAM_WARN_FIRST)
		deadline_warn_first_id = addtimer(CALLBACK(src, PROC_REF(warn_stream_time_left), DisplayTimeText(QUEST_STREAM_WARN_FIRST)), QUEST_STREAM_TIMER_DS - QUEST_STREAM_WARN_FIRST, TIMER_STOPPABLE)
	if(QUEST_STREAM_TIMER_DS > QUEST_STREAM_WARN_SECOND)
		deadline_warn_second_id = addtimer(CALLBACK(src, PROC_REF(warn_stream_time_left), DisplayTimeText(QUEST_STREAM_WARN_SECOND)), QUEST_STREAM_TIMER_DS - QUEST_STREAM_WARN_SECOND, TIMER_STOPPABLE)
	if(QUEST_STREAM_TIMER_DS > QUEST_STREAM_WARN_THIRD)
		deadline_warn_third_id = addtimer(CALLBACK(src, PROC_REF(warn_stream_time_left), DisplayTimeText(QUEST_STREAM_WARN_THIRD)), QUEST_STREAM_TIMER_DS - QUEST_STREAM_WARN_THIRD, TIMER_STOPPABLE)

/datum/quest/kill/proc/warn_stream_time_left(label)
	if(failed || complete)
		return
	announce_to_defenders("<b>[label]</b> left to break the [stream_noun].")

/datum/quest/kill/proc/stop_stream_tick()
	if(stream_tick_id)
		deltimer(stream_tick_id)
		stream_tick_id = null

/datum/quest/kill/proc/clear_stream_timers()
	stop_stream_tick()
	if(deadline_timer_id)
		deltimer(deadline_timer_id)
		deadline_timer_id = null
	if(deadline_warn_first_id)
		deltimer(deadline_warn_first_id)
		deadline_warn_first_id = null
	if(deadline_warn_second_id)
		deltimer(deadline_warn_second_id)
		deadline_warn_second_id = null
	if(deadline_warn_third_id)
		deltimer(deadline_warn_third_id)
		deadline_warn_third_id = null

/datum/quest/kill/proc/on_stream_timeout()
	deadline_timer_id = null
	if(failed || complete)
		return
	fail_hunt(stream_fail_text())
