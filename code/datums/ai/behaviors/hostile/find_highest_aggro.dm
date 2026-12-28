/datum/ai_behavior/find_aggro_targets
	// Was every 1 seconds, but now 2 seconds
	// Players should barely notice the differences
	// But it would means a literal 50% improvement
	// In one of the more expensive proc
	action_cooldown = 2 SECONDS
	behavior_flags = AI_BEHAVIOR_CAN_PLAN_DURING_EXECUTION

/datum/ai_behavior/find_aggro_targets/perform(seconds_per_tick, datum/ai_controller/controller, target_key, targetting_datum_key, hiding_location_key)
	var/mob/living/living_mob = controller.pawn
	if(!living_mob)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/datum/targetting_datum/targetting_datum = controller.blackboard[targetting_datum_key]

	if(!targetting_datum)
		CRASH("No target datum was supplied in the blackboard for [controller.pawn]")

	var/mob/living/commanded_target = controller.blackboard[BB_CURRENT_PET_TARGET]
	if(commanded_target)
		if(!QDELETED(commanded_target) && !commanded_target.stat && targetting_datum.can_attack(living_mob, commanded_target))
			if(commanded_target == controller.blackboard[target_key])
				return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
			controller.set_blackboard_key(target_key, commanded_target)
			return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_SUCCEEDED
		controller.clear_blackboard_key(BB_CURRENT_PET_TARGET)
		if(controller.blackboard[target_key] == commanded_target)
			controller.clear_blackboard_key(target_key)

	var/mob/current_target = controller.blackboard[BB_HIGHEST_THREAT_MOB]

	// Validate existing threat target
	if(current_target && istype(current_target, /mob/living))
		var/mob/living/living_target = current_target

		if(QDELETED(living_target) || living_target.stat == DEAD)
			controller.clear_blackboard_key(BB_HIGHEST_THREAT_MOB)
			controller.clear_blackboard_key(target_key)
			current_target = null
		else if(controller.pursue_across_z(living_target))
			return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
		else
			var/maintain_range = controller.blackboard[BB_AGGRO_MAINTAIN_RANGE] || 12

			if (!targetting_datum.can_attack(living_mob, current_target))
				controller.clear_blackboard_key(BB_HIGHEST_THREAT_MOB)
				current_target = null

			// Hot-pursuit grace: if we were recently shot by this exact mob, keep them as
			// our threat regardless of melee-leash distance so we chase the sniper.
			if(current_target && get_dist(living_mob, living_target) > maintain_range && !controller.in_hot_pursuit(current_target))
				controller.clear_blackboard_key(BB_HIGHEST_THREAT_MOB)
				current_target = null

	if(current_target && !controller.track_target_sight(current_target))
		if(!controller.target_sight_lapsed(current_target) || controller.in_hot_pursuit(current_target))
			controller.search_for_target(current_target)
			return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
		AI_THINK(living_mob, "SIGHT: lost track of [current_target]")
		controller.forget_target(current_target)
		current_target = null

	if(current_target)
		controller.clear_blackboard_key(BB_TARGET_SEARCH_TURF)
		if(current_target == controller.blackboard[target_key])
			if(target_running_away(living_mob, current_target))
				SEND_SIGNAL(living_mob, COMSIG_LIVING_NPC_BARK, NPC_BARK_TARGET_FLED, current_target)
			return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
		AI_THINK(living_mob, "SCAN: locking [current_target]")
		AI_WORLD_THINK(living_mob, "LOCKED target [current_target]")
		controller.set_blackboard_key(target_key, current_target)

		var/atom/potential_hiding_location = find_hiding_location(living_mob, current_target)
		if(potential_hiding_location)
			controller.set_blackboard_key(hiding_location_key, potential_hiding_location)
		else
			controller.clear_blackboard_key(hiding_location_key)

		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_SUCCEEDED

	controller.clear_blackboard_key(target_key)
	controller.clear_blackboard_key(BB_TARGET_SEARCH_TURF)

	if(living_mob.pet_passive)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	return scan_for_new_targets(controller, living_mob, target_key, targetting_datum, hiding_location_key, targetting_datum_key)

/datum/ai_behavior/find_aggro_targets/proc/scan_for_new_targets(datum/ai_controller/controller, mob/living/living_mob, target_key, datum/targetting_datum/targetting_datum, hiding_location_key, targetting_datum_key)
	var/aggro_range = controller.blackboard[BB_AGGRO_RANGE] || 9
	// Avoid can_see iteration with using hearers
	var/list/potential_targets = viewers(aggro_range, living_mob) - living_mob

	if(!potential_targets.len)
		failed_to_find_anyone(controller, target_key, targetting_datum_key, hiding_location_key)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/list/filtered_targets = list()
	var/list/client_targets = list()
	var/list/ally_focus = list()
	var/low_hp = (living_mob.health <= living_mob.maxHealth * 0.5)

	for(var/mob/living/pot_target in potential_targets)
		if(QDELETED(pot_target) || pot_target.stat == DEAD)
			continue
		if(HAS_TRAIT(pot_target, TRAIT_RUN_FOR_IT))
			continue
		if(!targetting_datum.can_attack(living_mob, pot_target))
			var/datum/ai_controller/ally_controller = pot_target.ai_controller
			if(ally_controller && living_mob.faction_check_mob(pot_target, FALSE))
				var/atom/ally_target = ally_controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
				if(ally_target)
					ally_focus[ally_target] += 1
			continue
		if(pot_target.rogue_sneaking)
			var/extra_chance = low_hp ? 30 : 0
			if(!living_mob.npc_detect_sneak(pot_target, extra_chance))
				continue

		filtered_targets += pot_target
		if(pot_target.client)
			client_targets += pot_target

	if(!filtered_targets.len)
		AI_THINK(living_mob, "SCAN: nobody in range [aggro_range]")
		failed_to_find_anyone(controller, target_key, targetting_datum_key, hiding_location_key)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/mob/living/chosen_target = pick_spread_target(living_mob, length(client_targets) ? client_targets : filtered_targets, ally_focus)
	if(!chosen_target)
		chosen_target = pick(filtered_targets)

	var/datum/component/ai_aggro_system/aggro_comp = living_mob.GetComponent(/datum/component/ai_aggro_system)
	if(aggro_comp)
		aggro_comp.add_threat_to_mob_capped(chosen_target, 15, 15)
		aggro_comp.add_threat_to_mob(chosen_target, 3)

	var/mob/highest_threat = controller.blackboard[BB_HIGHEST_THREAT_MOB]

	if(QDELETED(highest_threat) || (highest_threat && highest_threat.stat == DEAD))
		controller.clear_blackboard_key(BB_HIGHEST_THREAT_MOB)
		controller.clear_blackboard_key(target_key)
		highest_threat = null

	if(highest_threat)
		controller.set_blackboard_key(target_key, highest_threat)
		return AI_BEHAVIOR_DELAY
	else if(chosen_target && !QDELETED(chosen_target))
		controller.set_blackboard_key(BB_HIGHEST_THREAT_MOB, chosen_target)
		controller.set_blackboard_key(target_key, chosen_target)
		controller.remember_target_at(chosen_target)
		var/atom/potential_hiding_location = find_hiding_location(living_mob, chosen_target)
		if(potential_hiding_location)
			controller.set_blackboard_key(hiding_location_key, potential_hiding_location)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_SUCCEEDED
	return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

/datum/ai_behavior/find_aggro_targets/proc/pick_spread_target(mob/living/living_mob, list/candidates, list/ally_focus)
	if(!length(candidates))
		return null
	if(length(candidates) == 1)
		return candidates[1]

	var/crowd_penalty = HAS_TRAIT(living_mob, TRAIT_CONTRACT_SPAWNED) ? AGGRO_CROWD_PENALTY_WARBAND : AGGRO_CROWD_PENALTY_BASE
	var/list/weights = list()

	for(var/mob/living/candidate as anything in candidates)
		var/weight = max(AGGRO_PICK_WEIGHT_MIN, AGGRO_PICK_WEIGHT_BASE - (get_dist(living_mob, candidate) * AGGRO_PICK_DISTANCE_FALLOFF))
		var/crowd = ally_focus[candidate]
		if(crowd)
			weight = weight / (1 + (crowd * crowd_penalty))
		weights[candidate] = max(1, round(weight))

	return pickweight(weights)

/// Base does nothing - field creation was removed in favor of spatial-grid wake/sleep.
/datum/ai_behavior/find_aggro_targets/proc/failed_to_find_anyone(datum/ai_controller/controller, target_key, targeting_strategy_key, hiding_location_key)
	return

/datum/ai_behavior/find_aggro_targets/proc/target_running_away(mob/living/chaser, mob/living/target)
	if(!isliving(target) || get_dist(chaser, target) < NPC_BARK_FLEE_DISTANCE)
		return FALSE
	if(HAS_TRAIT(target, TRAIT_RUN_FOR_IT))
		return TRUE
	return target.m_intent == MOVE_INTENT_RUN && (target.dir & get_dir(chaser, target))

/datum/ai_behavior/find_aggro_targets/proc/find_hiding_location(mob/living/source, mob/living/target)
	if(!target)
		return null
	if(istype(target.loc, /obj/item) || istype(target.loc, /obj/structure) || istype(target.loc, /obj/machinery))
		return target.loc
	return null

/datum/ai_behavior/find_aggro_targets/finish_action(datum/ai_controller/controller, succeeded, ...)
	. = ..()
	if(succeeded)
		var/mob/living/pawn = controller.pawn
		if(pawn)
			pawn.cmode = TRUE
		controller.CancelActions()
		controller.modify_cooldown(src, world.time + get_cooldown(controller))

/datum/ai_behavior/find_aggro_targets/species_hostile/finish_action(datum/ai_controller/controller, succeeded, ...)
	. = ..()
	if(succeeded)
		var/mob/living/pawn = controller.pawn
		pawn.emote("rage")
		// TODO: Port species_hostile aggro lines for corrupted/feral human NPCs
		// pawn.say(pick(GLOB.species_hostile))
