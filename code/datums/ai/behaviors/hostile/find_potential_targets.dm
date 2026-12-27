/// Static typecache list of things we are interested in
/// Consider this a union of the for loop and the hearers call from below
/// Must be kept up to date with the contents of hostile_machines
GLOBAL_LIST_INIT(target_interested_atoms, typecacheof(list(/mob)))

/datum/ai_behavior/find_potential_targets
	action_cooldown = 2 SECONDS
	/// How far can we see stuff?
	var/vision_range = 9
	/// If TRUE, also scan one z-level up through transparent ceilings (treetops, open dungeon floors).
	/// Sneak detection is skipped for targets found above - you can't passively spot a sneaker through a floor.
	var/find_targets_above = TRUE

/datum/ai_behavior/find_potential_targets/perform(seconds_per_tick, datum/ai_controller/controller, target_key, targetting_datum_key, hiding_location_key)
	var/mob/living/living_mob = controller.pawn
	if(living_mob.pet_passive)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
	var/datum/targetting_datum/targetting_datum = controller.blackboard[targetting_datum_key]

	if(!targetting_datum)
		CRASH("No target datum was supplied in the blackboard for [controller.pawn]")

	var/atom/current_target = controller.blackboard[target_key]
	var/atom/quarry = current_target || controller.search_quarry()
	if(controller.pursue_across_z(quarry))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
	if (targetting_datum.can_attack(living_mob, quarry))
		if(controller.track_target_sight(quarry))
			controller.clear_blackboard_key(BB_TARGET_SEARCH_TURF)
			if(quarry != current_target)
				controller.set_blackboard_key(target_key, quarry)
			return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
		if(!controller.target_sight_lapsed(quarry) || controller.in_hot_pursuit(quarry))
			controller.search_for_target(quarry)
			return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
		AI_THINK(living_mob, "SIGHT: lost track of [quarry]")
	if(quarry)
		controller.forget_target(quarry)

	controller.clear_blackboard_key(target_key)

	// Wake/sleep is gated by spatial-grid cell tracking on the base controller.
	// When no clients are in our cells we don't tick, so scanning here is cheap.
	var/list/potential_targets = viewers(vision_range, controller.pawn) - living_mob
	var/list/targets_from_above
	if(find_targets_above)
		var/turf/turf_above = GET_TURF_ABOVE(get_turf(controller.pawn))
		if(turf_above && istransparentturf(turf_above))
			var/list/above_targets = viewers(vision_range, turf_above) - living_mob
			if(above_targets.len)
				targets_from_above = above_targets
				potential_targets |= above_targets

	if(!potential_targets.len)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/list/filtered_targets = list()
	var/low_hp = (living_mob.health <= living_mob.maxHealth * 0.5)

	for(var/atom/pot_target in potential_targets)
		if(targetting_datum.can_attack(living_mob, pot_target))//Can we attack it?
			filtered_targets += pot_target
			continue

	for(var/mob/living/living_target in filtered_targets)
		if(living_target.stat == DEAD)
			filtered_targets -= living_target
			continue
		if(HAS_TRAIT(living_target, TRAIT_RUN_FOR_IT))
			filtered_targets -= living_target
			continue
		if(!living_target.rogue_sneaking)
			continue
		// Don't passively spot sneakers through a floor - matches old _npc.dm carve-out.
		if(targets_from_above && (living_target in targets_from_above))
			filtered_targets -= living_target
			continue
		var/extra_chance = low_hp ? 30 : 0
		if (!living_mob.npc_detect_sneak(living_target, extra_chance))
			filtered_targets -= living_target

	if(!filtered_targets.len)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/atom/target = pick_final_target(controller, filtered_targets)
	controller.set_blackboard_key(target_key, target)
	controller.remember_target_at(target)

	var/atom/potential_hiding_location = targetting_datum.find_hidden_mobs(living_mob, target)

	if(potential_hiding_location) //If they're hiding inside of something, we need to know so we can go for that instead initially.
		controller.set_blackboard_key(hiding_location_key, potential_hiding_location)

	return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_SUCCEEDED

/datum/ai_behavior/find_potential_targets/finish_action(datum/ai_controller/controller, succeeded, target_key, targeting_strategy_key, hiding_location_key)
	. = ..()
	if (succeeded)
		controller.CancelActions()
		controller.modify_cooldown(src, world.time + get_cooldown(controller))

/// Returns the desired final target from the filtered list of targets
/datum/ai_behavior/find_potential_targets/proc/pick_final_target(datum/ai_controller/controller, list/filtered_targets)
	return pick(filtered_targets)

/datum/ai_behavior/find_potential_targets/human
	vision_range = 7

/datum/ai_behavior/find_potential_targets/rat
	vision_range = 2

/datum/ai_behavior/find_potential_targets/spider
	vision_range = 5

/datum/ai_behavior/find_potential_targets/mimic
	vision_range = 1

/datum/ai_behavior/find_potential_targets/mimic/finish_action(datum/ai_controller/controller, succeeded, ...)
	. = ..()
	if (succeeded)
		controller.CancelActions()
		var/mob/living/simple_animal/hostile/retaliate/rogue/mimic/mimic_pawn = controller.pawn
		mimic_pawn.undisguise()


/datum/ai_behavior/find_potential_targets/mole
	vision_range = 9

/datum/ai_behavior/find_potential_targets/troll
	vision_range = 7

/datum/ai_behavior/find_potential_targets/bog_troll
	vision_range = 3

/datum/ai_behavior/find_potential_targets/bog_troll/finish_action(datum/ai_controller/controller, succeeded, ...)
	. = ..()
	if(succeeded)
		if(istype(controller.pawn, /mob/living/simple_animal/hostile/retaliate/rogue/troll))
			var/mob/living/simple_animal/hostile/retaliate/rogue/troll/mob = controller.pawn
			mob.ambush()
