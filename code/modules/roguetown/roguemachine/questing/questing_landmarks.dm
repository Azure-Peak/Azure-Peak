/obj/effect/landmark/quest_spawner
	name = "quest landmark"
	icon = 'code/modules/roguetown/roguemachine/questing/questing.dmi'
	icon_state = "quest_marker"
	var/region
	var/datum/weakref/claimed_by
	var/locked_at = 0
	var/cooldown_until = 0

/obj/effect/landmark/quest_spawner/Initialize(mapload)
	. = ..()
	GLOB.quest_landmarks_list += src
	if(!region)
		var/area/A = get_area(src)
		if(A)
			region = A.threat_region

/obj/effect/landmark/quest_spawner/Destroy()
	GLOB.quest_landmarks_list -= src
	return ..()

/obj/effect/landmark/quest_spawner/proc/get_safe_spawn_turf()
	var/turf/origin = get_turf(src)
	if(!origin)
		return null
	var/list/possible_turfs = get_safe_spawn_turfs()
	return length(possible_turfs) ? pick(possible_turfs) : origin

/obj/effect/landmark/quest_spawner/proc/get_safe_spawn_turfs()
	var/list/possible_turfs = list()
	var/turf/origin = get_turf(src)
	if(!origin)
		return possible_turfs
	for(var/turf/open/floor/T in view(QUEST_SPAWN_RADIUS, src))
		if(T.z != origin.z)
			continue

		if(T.density)
			continue

		if(get_area(T) != get_area(src)) //No more spawning in guild room...
			continue

		var/blocked = FALSE
		for(var/obj/O in T)
			if(O.density) //No more spawning in metal bars or trees...
				blocked = TRUE
				break
		if(blocked)
			continue

		possible_turfs += T
	return possible_turfs

/obj/effect/landmark/quest_spawner/generic
	name = "generic quest landmark"
	icon_state = "quest_marker_low"

/obj/effect/landmark/quest_spawner/proc/is_available_for_quest()
	if(claimed_by?.resolve())
		return FALSE
	if(world.time < cooldown_until)
		return FALSE
	return TRUE

/obj/effect/landmark/quest_spawner/proc/has_players_nearby()
	for(var/mob/living/M in GLOB.player_list)
		var/turf/T = get_turf(M)
		if(M.stat != DEAD && T?.z == z && get_dist(T, src) <= QUEST_LANDMARK_PLAYER_RANGE)
			return TRUE
	return FALSE

/proc/prefer_unoccupied_landmarks(list/landmarks)
	var/list/unoccupied = list()
	for(var/obj/effect/landmark/quest_spawner/landmark as anything in landmarks)
		if(!landmark.has_players_nearby())
			unoccupied += landmark
	return length(unoccupied) ? unoccupied : landmarks

/proc/find_unoccupied_landmark(region)
	var/list/unoccupied = list()
	for(var/obj/effect/landmark/quest_spawner/landmark as anything in GLOB.quest_landmarks_list)
		if(!QDELETED(landmark) && landmark.region == region && landmark.is_available_for_quest() && !landmark.has_players_nearby())
			unoccupied += landmark
	return length(unoccupied) ? pick(unoccupied) : null

/obj/effect/landmark/quest_spawner/proc/can_overbook()
	var/datum/quest/holder = claimed_by?.resolve()
	if(!holder)
		return TRUE
	return !holder.materialized && holder.source == QUEST_SOURCE_POOL

/proc/count_available_quest_landmarks(region)
	. = 0
	for(var/obj/effect/landmark/quest_spawner/landmark as anything in GLOB.quest_landmarks_list)
		if(QDELETED(landmark) || landmark.region != region)
			continue
		if(landmark.is_available_for_quest())
			.++

/proc/find_quest_landmark(type, region = null, datum/quest/claiming_quest = null)
	var/list/candidates = GLOB.quest_landmarks_list
	if(!length(candidates))
		return null

	var/obj/effect/landmark/quest_spawner/picked

	if(region)
		var/list/region_matches = list()
		for(var/obj/effect/landmark/quest_spawner/landmark as anything in candidates)
			if(QDELETED(landmark))
				continue
			if(landmark.region != region)
				continue
			if(!landmark.is_available_for_quest())
				continue
			region_matches += landmark
		if(length(region_matches))
			picked = pick(prefer_unoccupied_landmarks(region_matches))

	if(!picked && !region)
		var/list/type_matches = list()
		for(var/obj/effect/landmark/quest_spawner/landmark as anything in candidates)
			if(QDELETED(landmark))
				continue
			if(!landmark_region_allows_type(landmark, type))
				continue
			if(!landmark.is_available_for_quest())
				continue
			type_matches += landmark
		if(length(type_matches))
			picked = pick(prefer_unoccupied_landmarks(type_matches))

	if(!picked && !region)
		var/list/any_type_match = list()
		for(var/obj/effect/landmark/quest_spawner/landmark as anything in candidates)
			if(QDELETED(landmark))
				continue
			if(!landmark_region_allows_type(landmark, type))
				continue
			any_type_match += landmark
		if(length(any_type_match))
			picked = pick(prefer_unoccupied_landmarks(any_type_match))

	if(picked && claiming_quest)
		picked.claimed_by = WEAKREF(claiming_quest)

	return picked

/proc/peek_region_landmark(region)
	if(!region)
		return null
	var/list/free = list()
	var/list/taken = list()
	for(var/obj/effect/landmark/quest_spawner/landmark as anything in GLOB.quest_landmarks_list)
		if(QDELETED(landmark) || landmark.region != region)
			continue
		if(landmark.is_available_for_quest())
			free += landmark
		else
			taken += landmark
	if(length(free))
		return pick(free)
	if(length(taken))
		return pick(taken)
	return null

/proc/landmark_region_allows_type(obj/effect/landmark/quest_spawner/landmark, quest_type)
	if(!landmark.region)
		return TRUE
	var/datum/threat_region/TR = SSregionthreat.get_region(landmark.region)
	if(!TR)
		return TRUE
	return TR.allows_quest_type(quest_type)
