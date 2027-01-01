#define THROW_WINDUP_TIME (0.7 SECONDS)
#define BB_THROW_NOTICED_AT "bb_throw_noticed_at"
#define BB_THROW_AIM_TURF "bb_throw_aim_turf"

/proc/ai_min_throw_dist(obj/item/throwable)
	if(istype(throwable, /obj/item/net))
		return THROW_NPC_NET_MIN_DIST
	return istype(throwable, /obj/item/explosive) ? 3 : 2

/proc/ai_max_throw_dist(obj/item/throwable)
	if(istype(throwable, /obj/item/net))
		return THROW_NPC_NET_MAX_DIST
	return throwable.throw_range

/proc/ai_worth_throwing(obj/item/throwable, mob/living/target)
	if(!istype(throwable, /obj/item/net))
		return TRUE
	if(!iscarbon(target))
		return FALSE
	var/mob/living/carbon/carbon_target = target
	if(carbon_target.legcuffed || carbon_target.get_num_legs(FALSE) < 2)
		return FALSE
	if(!(carbon_target.mobility_flags & MOBILITY_STAND))
		return FALSE
	return !carbon_target.has_status_effect(/datum/status_effect/debuff/netted)

/datum/ai_planning_subtree/use_throwable
	var/max_throw_dist = 7 // Only throw if within this distance

/datum/ai_planning_subtree/use_throwable/SelectBehaviors(datum/ai_controller/controller, delta_time)
	if(LAZYACCESS(controller.current_behaviors, GET_AI_BEHAVIOR(/datum/ai_behavior/use_throwable)))
		controller.queue_behavior(/datum/ai_behavior/use_throwable)
		return
	var/mob/living/target = controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(!target)
		return
	if(controller.blackboard[BB_HELD_CONSUMABLE])
		return

	var/datum/component/ai_inventory_manager/inv = controller.get_inventory()
	if(!inv)
		return

	var/mob/living/pawn = controller.pawn
	var/dist = get_dist(pawn, target)

	// Only throw within our sweet spot range
	if(dist > max_throw_dist)
		return

	var/obj/item/throwingknife = inv.get_throwable(target, dist)
	if(!throwingknife)
		return

	// Need line of sight to throw
	if(!can_see(pawn, target, max_throw_dist))
		return

	if(controller.behavior_cooldowns[GET_AI_BEHAVIOR(/datum/ai_behavior/use_throwable)] > world.time)
		return

	var/noticed_at = controller.blackboard[BB_THROW_NOTICED_AT]
	if(!noticed_at)
		controller.set_blackboard_key(BB_THROW_NOTICED_AT, world.time + rand(THROW_NPC_REACTION_MIN, THROW_NPC_REACTION_MAX))
		return
	if(world.time < noticed_at)
		return
	var/stale = world.time > noticed_at + THROW_NPC_REACTION_STALE
	if(!stale && pawn.next_move > world.time)
		return
	controller.clear_blackboard_key(BB_THROW_NOTICED_AT)
	if(stale)
		return

	controller.queue_behavior(/datum/ai_behavior/use_throwable, BB_HELD_CONSUMABLE, BB_BASIC_MOB_CURRENT_TARGET, throwingknife)

/datum/ai_planning_subtree/spacing/ranged/thrower
	finish_planning = TRUE
	honor_commit = FALSE

/datum/ai_planning_subtree/spacing/ranged/thrower/SelectBehaviors(datum/ai_controller/controller, seconds_per_tick)
	var/datum/component/ai_inventory_manager/inv = controller.get_inventory()
	var/mob/living/target = controller.blackboard[target_key]
	if(!isliving(target))
		return
	var/obj/item/throwable = controller.blackboard[BB_HELD_CONSUMABLE] || inv?.get_throwable(target)
	if(!throwable)
		return
	. = ..()
	if(is_ready_to_attack(controller, controller.pawn))
		controller.set_blackboard_key(BB_STRAFE_KEEP_DISTANCE, max(minimum_distance, ai_min_throw_dist(throwable)))

/datum/ai_planning_subtree/spacing/ranged/thrower/is_ready_to_attack(datum/ai_controller/controller, mob/living/living_pawn)
	return controller.behavior_cooldowns[GET_AI_BEHAVIOR(/datum/ai_behavior/use_throwable)] <= world.time

/datum/ai_behavior/use_throwable
	action_cooldown = 4 SECONDS
	behavior_flags = AI_BEHAVIOR_MOVE_AND_PERFORM | AI_BEHAVIOR_CAN_PLAN_DURING_EXECUTION | AI_BEHAVIOR_EXECUTE_ALONGSIDE

/datum/ai_behavior/use_throwable/perform(delta_time, datum/ai_controller/controller, consumable_key, target_key, obj/item/throwingknife)
	controller.set_blackboard_key(BB_HELD_CONSUMABLE, throwingknife)
	if(!throwingknife)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/mob/living/target = controller.blackboard[target_key]
	if(!target || QDELETED(target))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/mob/living/pawn = controller.pawn
	if(pawn.incapacitated())
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	if(HAS_TRAIT(pawn, TRAIT_DEADITE)) //deadites don't use throwing knives.
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	pawn.face_atom(target)
	var/min_dist = ai_min_throw_dist(throwingknife)
	var/max_dist = ai_max_throw_dist(throwingknife)
	var/windup_until = controller.blackboard[BB_THROW_WINDUP_UNTIL]

	if(windup_until && world.time < windup_until)
		if(!controller.blackboard[BB_THROW_AIM_TURF] && world.time >= windup_until - pawn.npc_reaction_time())
			controller.set_blackboard_key(BB_THROW_AIM_TURF, get_turf(target))
		windup_move(controller, target, min_dist)
		return AI_BEHAVIOR_INSTANT

	var/dist = get_dist(pawn, target)
	if(dist > max_dist || dist < min_dist || !ai_worth_throwing(throwingknife, target))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	if(!can_see(pawn, target, throwingknife.throw_range))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	if(!windup_until)
		var/datum/component/ai_inventory_manager/inv = controller.get_inventory()
		var/obj/item/usable = inv?.draw_usable_item(throwingknife, AI_ITEM_THROWING)
		if(!usable)
			return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
		controller.set_blackboard_key(BB_HELD_CONSUMABLE, usable)
		controller.set_blackboard_key(BB_THROW_WINDUP_UNTIL, world.time + THROW_WINDUP_TIME)
		SEND_SIGNAL(pawn, COMSIG_LIVING_NPC_BARK, NPC_BARK_THROW_ITEM, target)
		return AI_BEHAVIOR_INSTANT

	var/obj/item/in_hand = pawn.get_active_held_item()
	if(!in_hand || !(in_hand.flags_ai_inventory & AI_ITEM_THROWING))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED // lost the throwable mid-windup, bail and restore
	var/turf/target_turf = get_turf(target)
	var/turf/aim = controller.blackboard[BB_THROW_AIM_TURF] || target_turf
	if(aim != target_turf && (get_dist(pawn, aim) > max_dist || pawn.npc_tactic_prob(THROW_NPC_TRACK_CHANCE)))
		aim = target_turf
	pawn.throw_item(aim)
	return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_SUCCEEDED

/datum/ai_behavior/use_throwable/proc/windup_move(datum/ai_controller/controller, atom/target, min_dist)
	if(LAZYACCESS(controller.current_behaviors, GET_AI_BEHAVIOR(/datum/ai_behavior/strafe_target)))
		return
	if(controller.ai_movement.moving_controllers[controller])
		return
	if(!COOLDOWN_FINISHED(controller, movement_cooldown))
		return
	ai_strafe_step(controller, target, min_dist, TRUE)

/datum/ai_behavior/use_throwable/finish_action(datum/ai_controller/controller, succeeded, consumable_key, target_key)
	. = ..()
	controller.clear_blackboard_key(BB_HELD_CONSUMABLE)
	controller.clear_blackboard_key(BB_THROW_WINDUP_UNTIL)
	controller.clear_blackboard_key(BB_THROW_AIM_TURF)
	// Restore hands to whatever they were holding before
	var/datum/component/ai_inventory_manager/inv = controller.get_inventory()
	inv?.restore_hands()

#undef THROW_WINDUP_TIME
#undef BB_THROW_NOTICED_AT
#undef BB_THROW_AIM_TURF
