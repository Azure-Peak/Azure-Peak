/datum/dungeon/proc/get_entry_block(mob/living/user)
	if(!is_eligible(user))
		if(user.has_flaw(/datum/charflaw/hunted))
			return "Hunted players may not enter a portaled dungeon."
		return "I have already cleared this ruin."
	if(state == DUNGEON_STATE_CLEARED)
		return "This ruin has been cleared already. It is closed for now."
	if(user.is_in_combat())
		return "I cannot enter while in combat."
	if(length(party))
		return (WEAKREF(user) in party) ? null : "Another fellowship is inside."
	var/fellowship_size = length(user.current_fellowship?.get_members())
	if(fellowship_size < min_party)
		return "I need a fellowship of [min_party] to enter. [fellowship_size ? "Mine only has [fellowship_size]." : "I am not in one."]"
	if(!user.current_fellowship.is_leader(user))
		return "Only the leader of my fellowship can open the portal."
	var/present = count_present(user.current_fellowship)
	if(present < min_party)
		return "I need [min_party] of my fellowship near the portal to enter. Only [present] can go."
	return null

/datum/dungeon/proc/can_enter(mob/living/user)
	return !get_entry_block(user)

/datum/dungeon/proc/is_eligible(mob/living/user)
	return !user.has_flaw(/datum/charflaw/hunted) && !(user.ckey in cleared_ckeys)

/datum/dungeon/proc/count_present(datum/fellowship/fellowship)
	. = 0
	for(var/mob/living/member as anything in fellowship.get_members())
		if(member.client && member.stat != DEAD && !member.is_in_combat() && is_eligible(member) && get_dist(member, portal) <= DUNGEON_PARTY_RANGE && member.z == portal.z)
			.++

/datum/dungeon/proc/start_run(datum/fellowship/fellowship)
	run_leader = fellowship.leader
	for(var/mob/living/member as anything in fellowship.get_members())
		if(is_eligible(member))
			party += WEAKREF(member)
	run_deadline = world.time + DUNGEON_RUN_TIME + DUNGEON_RUN_WARNING
	run_timer = addtimer(CALLBACK(src, PROC_REF(warn_party)), DUNGEON_RUN_TIME, TIMER_STOPPABLE)

/datum/dungeon/proc/enter_run(mob/living/user)
	if(!length(party))
		start_run(user.current_fellowship)
	if(user.ckey)
		entered_ckeys |= user.ckey

/datum/dungeon/proc/release_party()
	party.Cut()
	entered_ckeys.Cut()
	deltimer(run_timer)
	run_timer = null
	run_deadline = 0
	exit_turf = null
	run_leader = null

/datum/dungeon/proc/tell_players(message)
	for(var/mob/living/player as anything in get_players())
		to_chat(player, message)

/datum/dungeon/proc/warn_party()
	run_timer = addtimer(CALLBACK(src, PROC_REF(end_run)), DUNGEON_RUN_WARNING, TIMER_STOPPABLE)
	tell_players(span_userdanger("The portal will throw me out in [DisplayTimeText(DUNGEON_RUN_WARNING)]."))

/datum/dungeon/proc/start_looting()
	var/loot_time = DUNGEON_LOOT_TIME
	if(run_deadline)
		loot_time = clamp(run_deadline - world.time, 1, DUNGEON_LOOT_TIME)
	deltimer(run_timer)
	run_timer = addtimer(CALLBACK(src, PROC_REF(end_run)), loot_time, TIMER_STOPPABLE)
	tell_players(span_userdanger("The ruin has been cleared. The portal will throw me out in [DisplayTimeText(loot_time)]."))

/datum/dungeon/proc/end_run()
	run_timer = null
	challenge?.end()
	toss_players()
	if(state == DUNGEON_STATE_OCCUPIED)
		reoccupy()

/datum/dungeon/proc/get_exit_turf()
	if(exit_turf)
		return exit_turf
	var/list/spots = list()
	for(var/obj/effect/landmark/forlorne/spot as anything in GLOB.forlorne_landmarks)
		var/area/spot_area = get_area(spot)
		if(isturf(spot.loc) && spot_area.threat_region == threat_region)
			spots += spot.loc
	exit_turf = length(spots) ? pick(spots) : portal.get_front_turf()
	return exit_turf

/datum/dungeon/proc/get_return_block(mob/living/user)
	if(user == boss_ref?.resolve())
		return "I cannot leave [name]."
	var/mob/living/leader = run_leader?.resolve()
	if(!leader || leader == user || leader.stat == DEAD || !leader.client || !is_type_in_list(get_area(leader), area_types))
		return null
	return "Only the leader of my fellowship can open the portal."

/datum/dungeon/proc/open_return()
	send_return_area(state == DUNGEON_STATE_CLEARED ? get_exit_turf() : portal.get_front_turf())

/datum/dungeon/proc/send_return_area(turf/destination)
	var/list/untouched = get_untouched_objects()
	for(var/turf/tile in range(DUNGEON_RETURN_RANGE, get_turf(exit_portal)))
		for(var/obj/spoils in tile)
			if(!isitem(spoils) && !isstructure(spoils))
				continue
			if(!spoils.anchored && !untouched[spoils] && !is_fixed_object(spoils))
				spoils.forceMove(destination)
		for(var/mob/living/occupant in tile)
			if(can_return(occupant))
				send_out(occupant, destination)

/datum/dungeon/proc/get_untouched_objects()
	. = list()
	for(var/datum/dungeon_layout_object/record as anything in layout_objects)
		var/obj/mapped = record.object_ref.resolve()
		if(mapped?.loc == record.home)
			.[mapped] = TRUE

/datum/dungeon/proc/can_return(mob/living/occupant)
	if(occupant.stat == DEAD)
		return TRUE
	if(occupant == boss_ref?.resolve())
		return FALSE
	return occupant.client || occupant.mind || had_player(occupant) || is_tame(occupant)

/datum/dungeon/proc/toss_players()
	tell_players(span_warning("The portal throws me out."))
	send_return_area(get_exit_turf())
	var/mob/living/boss = boss_ref?.resolve()
	for(var/mob/living/player as anything in GLOB.mob_living_list.Copy())
		if(player == boss || !is_type_in_list(get_area(player), area_types))
			continue
		if(isbrain(player))
			if(player.mind)
				toss_brain(player)
			continue
		if(player.client || player.mind || had_player(player) || is_tame(player))
			send_out(player, get_exit_turf())

/datum/dungeon/proc/had_player(mob/living/carbon/body)
	return istype(body) && body.last_mind

/datum/dungeon/proc/send_out(mob/living/player, turf/destination)
	player.buckled?.unbuckle_mob(player, TRUE)
	player.recent_travel = world.time
	player.forceMove(destination)
	if(player.stat == DEAD)
		return
	ADD_TRAIT(player, TRAIT_NO_AMBUSH, "dungeon_exit")
	addtimer(CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(___TraitRemove), player, TRAIT_NO_AMBUSH, "dungeon_exit"), DUNGEON_EXIT_NO_AMBUSH)

/datum/dungeon/proc/toss_brain(mob/living/brain/player)
	var/atom/movable/holder = player
	while(isitem(holder.loc))
		holder = holder.loc
	if(holder != player && !ismob(holder.loc))
		holder.forceMove(get_exit_turf())
