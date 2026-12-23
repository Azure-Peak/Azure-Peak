#define MOB_ABILITY_RETRY_DELAY (4 SECONDS)

/**
 * # Targeted Mob Ability
 * Attempts to use a mob's cooldown ability on a target
 */
/datum/ai_behavior/targeted_mob_ability
	action_cooldown = 5 SECONDS

/datum/ai_behavior/targeted_mob_ability/perform(seconds_per_tick, datum/ai_controller/controller, ability_key, target_key)
	//var/obj/effect/proc_holder/spell/ability = controller.blackboard[ability_key]
	var/datum/action/cooldown/ability = controller.blackboard[ability_key]
	var/mob/living/target = controller.blackboard[target_key]
	if(QDELETED(ability) || QDELETED(target))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
	var/mob/living/pawn = controller.pawn
	var/turf/locked_turf = get_turf(target)
	var/datum/npc_tactics/tactics
	if(isliving(pawn) && isliving(target) && target != pawn && !pawn.faction_check_mob(target))
		tactics = pawn.get_npc_tactics()
		sleep(tactics.spell_reaction)
		if(QDELETED(controller) || controller.pawn != pawn || QDELETED(pawn) || QDELETED(ability) || QDELETED(target))
			return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
	var/atom/cast_at = ability.npc_cast_target(target)
	if(tactics && cast_at != pawn && get_turf(target) != locked_turf && !prob(tactics.spell_track_chance))
		cast_at = locked_turf
	pre_trigger(controller, ability, target)
	pawn.face_atom(cast_at == pawn ? target : cast_at)
	ability.set_ai_aim_lock(locked_turf)
	var/result = ability.Trigger(target = cast_at)
	if(result)
		var/commit = ability.ai_commit_time()
		if(commit > 0)
			controller.set_blackboard_key(BB_ABILITY_COMMITTED_UNTIL, world.time + commit)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_SUCCEEDED

	ability.npc_retry_at = world.time + MOB_ABILITY_RETRY_DELAY
	//var/result = ability.perform(list(target), TRUE, pawn)
	return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

/datum/ai_behavior/targeted_mob_ability/proc/pre_trigger(datum/ai_controller/controller, datum/action/cooldown/ability, atom/target)
	return

/datum/ai_behavior/targeted_mob_ability/finish_action(datum/ai_controller/controller, succeeded, ability_key, target_key)
	. = ..()
	var/atom/target = controller.blackboard[target_key]
	if (QDELETED(target))
		controller.clear_blackboard_key(target_key)
/**
 * # Try Mob Ability and clear target
 * Attempts to use a mob's cooldown ability on a target and releases the target when the action completes
 */
/datum/ai_behavior/targeted_mob_ability/and_clear_target
/datum/ai_behavior/targeted_mob_ability/and_clear_target/finish_action(datum/ai_controller/controller, succeeded, ability_key, target_key)
	. = ..()
	controller.clear_blackboard_key(target_key)
/datum/ai_behavior/targeted_mob_ability/proc/get_ability_to_use(datum/ai_controller/controller, ability_key)
	return controller.blackboard[ability_key]
/**
 * Attempts to move into the provided range and then use a mob's cooldown ability on a target
 */
/datum/ai_behavior/targeted_mob_ability/min_range
	required_distance = 6
	behavior_flags = AI_BEHAVIOR_REQUIRE_MOVEMENT
	var/datum/ai_movement/new_movement
/datum/ai_behavior/targeted_mob_ability/min_range/setup(datum/ai_controller/controller, ability_key, target_key)
	. = ..()
	var/atom/target = controller.blackboard[target_key]
	if(QDELETED(target))
		return FALSE
	set_movement_target(controller, target, new_movement)

#undef MOB_ABILITY_RETRY_DELAY
