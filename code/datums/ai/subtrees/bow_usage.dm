/datum/ai_planning_subtree/ranged_attack_subtree
	parent_type = /datum/ai_planning_subtree/archer_base

/datum/ai_planning_subtree/ranged_attack_subtree/SelectBehaviors(datum/ai_controller/controller, delta_time)
	if(!validate_archer_equipment(controller))
		return
	var/mob/living/carbon/human/pawn = controller.pawn
	var/atom/target = controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(!isliving(target))
		_restore_stashed_weapon(controller, pawn)
		return

	var/obj/item/quiver/Q = controller.blackboard[BB_ARCHER_NPC_QUIVER]
	var/obj/item/gun/ballistic/revolver/grenadelauncher/bow = controller.blackboard[BB_ARCHER_NPC_BOW]
	if(!length(Q?.arrows) && !bow?.chambered)
		AI_THINK(pawn, "BOW: out of arrows - falling back to melee")
		_restore_stashed_weapon(controller, pawn, draw_sidearm = TRUE)
		return

	if(_archer_closed_in(controller, pawn, target))
		AI_THINK(pawn, "BOW: closed in at dist [get_dist(pawn, target)] - drawing steel")
		_restore_stashed_weapon(controller, pawn, draw_sidearm = TRUE)
		return

	if(_archer_breaking_off(controller, pawn, target))
		AI_THINK(pawn, "BOW: breaking off from [target]")
		controller.queue_behavior(/datum/ai_behavior/back_off_facing, BB_BASIC_MOB_CURRENT_TARGET)
		return SUBTREE_RETURN_FINISH_PLANNING

	controller.queue_behavior(/datum/ai_behavior/ranged_attack_bow, BB_BASIC_MOB_CURRENT_TARGET)
	if(LAZYACCESS(controller.current_behaviors, GET_AI_BEHAVIOR(/datum/ai_behavior/ranged_attack_bow)))
		return SUBTREE_RETURN_FINISH_PLANNING
	AI_THINK(pawn, "BOW: ranged_attack_bow setup FAILED - could not enter bow stance")
	_restore_stashed_weapon(controller, pawn)

// Make the archer kite away in a burst of movement, stand still after a shot, and continue doing so, which should reduce player frustration with stutterstepping that makes it nearly impossible to hit
/datum/ai_behavior/ranged_attack_bow
	behavior_flags = AI_BEHAVIOR_CAN_PLAN_DURING_EXECUTION | AI_BEHAVIOR_REQUIRE_MOVEMENT | AI_BEHAVIOR_MOVE_AND_PERFORM
	action_cooldown = 0.2 SECONDS
	required_distance = 0

/datum/ai_behavior/ranged_attack_bow/setup(datum/ai_controller/controller, target_key)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/carbon/human/pawn = controller.pawn
	var/mob/living/target = controller.blackboard[target_key]
	if(!isliving(target))
		return FALSE
	if(pawn.incapacitated())
		return FALSE

	var/obj/item/gun/ballistic/revolver/grenadelauncher/bow = _find_archer_bow(pawn)
	if(!bow)
		AI_THINK(pawn, "BOW-STANCE: _find_archer_bow found nothing (bow not in hands/worn)")
		return FALSE

	if(pawn.get_active_held_item() != bow)
		_enter_bow_stance(controller, pawn, bow)
		var/obj/item/blocker = pawn.get_active_held_item()
		if(blocker != bow)
			AI_THINK(pawn, "BOW-STANCE: could not draw bow, active hand blocked by [blocker || "nothing"][blocker && HAS_TRAIT(blocker, TRAIT_NODROP) ? " (NODROP)" : ""]")
			return FALSE

	var/turf/retreat
	if(get_dist(pawn, target) <= ARCHER_NPC_KITE_RANGE)
		retreat = _archer_retreat_turf(pawn, target)
		if(retreat)
			_archer_commit_burst(controller, pawn, retreat)
	set_movement_target(controller, retreat || get_turf(pawn))
	SEND_SIGNAL(controller.pawn, COMSIG_COMBAT_TARGET_SET, TRUE)
	if(istype(bow, /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow))
		controller.set_blackboard_key(BB_ARCHER_NPC_NEXT_SHOT, world.time)
	else
		if(!_chamber_from_quiver(pawn, bow))
			return FALSE
		if(controller.blackboard[BB_ARCHER_NPC_NEXT_SHOT] < world.time) // a future stamp is a draw already in progress - replanning must not restart it
			_archer_start_draw(controller, pawn, bow)
	return TRUE

/datum/ai_behavior/ranged_attack_bow/perform(delta_time, datum/ai_controller/controller, target_key)
	var/mob/living/carbon/human/pawn = controller.pawn
	var/mob/living/target = controller.blackboard[target_key]

	if(pawn.incapacitated())
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	if(!isliving(target) || target.stat == DEAD)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
	if(_archer_closed_in(controller, pawn, target) || _archer_breaking_off(controller, pawn, target))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
	var/obj/item/gun/ballistic/revolver/grenadelauncher/bow = pawn.get_active_held_item()
	if(!istype(bow))
		bow = _find_archer_bow(pawn)
		if(!bow)
			return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
		_enter_bow_stance(controller, pawn, bow)
		if(pawn.get_active_held_item() != bow)
			return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/dist = get_dist(pawn, target)
	var/is_crossbow = istype(bow, /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow)

	var/has_sight = controller.track_target_sight(target)
	if(!has_sight && controller.target_sight_lapsed(target) && !controller.in_hot_pursuit(target))
		AI_THINK(pawn, "BOW: lost track of [target]")
		controller.forget_target(target)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	if(!bow.chambered)
		if(is_crossbow)
			if(!_quiver_has_ammo(pawn))
				return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
			if(!_reload_crossbow(controller, pawn, bow, target))
				return AI_BEHAVIOR_DELAY
		else if(!_chamber_from_quiver(pawn, bow))
			return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	pawn.face_atom(target)

	var/has_lane = _archer_has_firing_lane(get_turf(pawn), target)
	var/has_los = has_sight && dist <= ARCHER_NPC_SHOOT_RANGE

	if(has_lane && bow.chambered && world.time >= controller.blackboard[BB_ARCHER_NPC_NEXT_SHOT] && has_los)
		var/release_at = controller.blackboard[BB_ARCHER_NPC_AIM_RELEASE]
		if(!release_at)
			var/aim_window = pawn.get_ranged_aim_window()
			controller.set_blackboard_key(BB_ARCHER_NPC_AIM_LOCK_TURF, get_turf(target))
			controller.set_blackboard_key(BB_ARCHER_NPC_AIM_RELEASE, world.time + aim_window)
			if(is_crossbow)
				pawn.notify_ranged_windup(aim_window, RANGED_EVADE_BOW_REACTION_MULT)
		else if(world.time >= release_at)
			_loose_arrow(pawn, target, bow, controller.blackboard[BB_ARCHER_NPC_AIM_LOCK_TURF])
			controller.clear_blackboard_key(BB_ARCHER_NPC_AIM_LOCK_TURF)
			controller.clear_blackboard_key(BB_ARCHER_NPC_AIM_RELEASE)
			if(is_crossbow)
				controller.set_blackboard_key(BB_ARCHER_NPC_NEXT_SHOT, world.time)
			else
				_archer_start_draw(controller, pawn, bow)
			if(dist > ARCHER_NPC_JUKE_MIN_DIST)
				var/turf/juke = _archer_reposition_turf(pawn, target)
				if(juke)
					_archer_commit_burst(controller, pawn, juke)

	var/draw_slow = _bow_draw_slowdown(bow)
	if(draw_slow && !is_crossbow)
		pawn.add_movespeed_modifier(MOVESPEED_ID_CHARGING, update = TRUE, priority = 100, override = TRUE, multiplicative_slowdown = draw_slow, movetypes = GROUND)
	else
		pawn.remove_movespeed_modifier(MOVESPEED_ID_CHARGING)

	if(!has_lane && has_sight)
		controller.clear_blackboard_key(BB_ARCHER_NPC_AIM_LOCK_TURF)
		controller.clear_blackboard_key(BB_ARCHER_NPC_AIM_RELEASE)
		var/turf/lane = _archer_firing_lane_turf(pawn, target)
		if(lane)
			set_movement_target(controller, lane)
			return AI_BEHAVIOR_DELAY

	if(dist > ARCHER_NPC_SHOOT_RANGE)
		set_movement_target(controller, has_sight ? target : controller.last_seen_position(target))
		return AI_BEHAVIOR_DELAY
	var/turf/juke_to = controller.blackboard[BB_ARCHER_NPC_REPOSITION_TURF]
	if(juke_to && world.time < controller.blackboard[BB_ARCHER_NPC_REPOSITION_UNTIL] && get_turf(pawn) != juke_to && !juke_to.is_blocked_turf(exclude_mobs = TRUE))
		set_movement_target(controller, juke_to)
		return AI_BEHAVIOR_DELAY
	if(juke_to)
		_archer_end_burst(controller, dist > ARCHER_NPC_KITE_FLOOR)

	if(!has_los && dist > ARCHER_NPC_KITE_RANGE)
		var/turf/last_seen = controller.last_seen_position(target)
		var/turf/vantage = _archer_los_turf(pawn, last_seen)
		set_movement_target(controller, vantage || last_seen) // sight blocked - sidestep for an angle, or push in until one opens
		return AI_BEHAVIOR_DELAY

	var/plant_until = controller.blackboard[BB_ARCHER_NPC_HOLD_UNTIL]
	if(plant_until && dist > ARCHER_NPC_KITE_FLOOR)
		if(world.time < plant_until)
			controller.ai_movement.stop_moving_towards(controller)
			return AI_BEHAVIOR_DELAY
		controller.clear_blackboard_key(BB_ARCHER_NPC_HOLD_UNTIL)

	if(dist > ARCHER_NPC_KITE_RANGE)
		controller.ai_movement.stop_moving_towards(controller) // in the pocket (kite < dist <= shoot) - hold and loose
		if(!controller.blackboard[BB_ARCHER_NPC_AIM_RELEASE] && COOLDOWN_FINISHED(controller, movement_cooldown) && ai_strafe_step(controller, target, ARCHER_NPC_KITE_RANGE + 1))
			set_movement_target(controller, get_turf(pawn))
		return AI_BEHAVIOR_DELAY
	var/turf/retreat = _archer_retreat_turf(pawn, target)
	if(retreat)
		_archer_commit_burst(controller, pawn, retreat)
		set_movement_target(controller, retreat)
	else
		controller.ai_movement.stop_moving_towards(controller) // boxed in but they're not adjacent - stand and shoot
	return AI_BEHAVIOR_DELAY

/datum/ai_behavior/ranged_attack_bow/finish_action(datum/ai_controller/controller, succeeded, target_key)
	. = ..()
	var/mob/living/carbon/human/pawn = controller.pawn
	controller.clear_blackboard_key(BB_ARCHER_NPC_AIM_LOCK_TURF)
	controller.clear_blackboard_key(BB_ARCHER_NPC_AIM_RELEASE)
	controller.clear_blackboard_key(BB_ARCHER_NPC_HOLD_UNTIL)
	_archer_end_burst(controller, FALSE)
	_restore_stashed_weapon(controller, pawn)

/proc/_archer_commit_burst(datum/ai_controller/controller, mob/living/carbon/human/pawn, turf/destination)
	var/tiles = get_dist(get_turf(pawn), destination)
	controller.set_blackboard_key(BB_ARCHER_NPC_REPOSITION_TURF, destination)
	controller.set_blackboard_key(BB_ARCHER_NPC_REPOSITION_UNTIL, world.time + max(ARCHER_NPC_REPOSITION_TIME, tiles * ARCHER_NPC_BURST_PER_TILE))

/proc/_archer_end_burst(datum/ai_controller/controller, plant)
	controller.clear_blackboard_key(BB_ARCHER_NPC_REPOSITION_TURF)
	controller.clear_blackboard_key(BB_ARCHER_NPC_REPOSITION_UNTIL)
	if(plant)
		controller.set_blackboard_key(BB_ARCHER_NPC_HOLD_UNTIL, world.time + ARCHER_NPC_PLANT_TIME)

/proc/_archer_retreat_turf(mob/living/carbon/human/pawn, atom/target)
	var/away = get_dir(target, pawn)
	var/turf/best = null
	var/turf/probe = get_turf(pawn)
	for(var/i in 1 to ARCHER_NPC_RETREAT_PROJECT)
		var/turf/next = get_step(probe, away)
		if(!next || next.is_blocked_turf(exclude_mobs = TRUE))
			break
		if(get_dist(next, target) > ARCHER_NPC_SHOOT_RANGE)
			break
		best = next
		probe = next
	if(best)
		return best
	var/cur_dist = get_dist(pawn, target)
	var/list/dirs = GLOB.alldirs.Copy()
	dirs -= get_dir(pawn, target)
	shuffle_inplace(dirs)
	for(var/dir in dirs)
		var/turf/step = get_step(pawn, dir)
		if(!step || step.is_blocked_turf(exclude_mobs = TRUE))
			continue
		if(get_dist(step, target) >= cur_dist)
			return step
	return null

/proc/_archer_closed_in(datum/ai_controller/controller, mob/living/carbon/human/pawn, atom/target)
	var/dist = get_dist(pawn, target)
	if(world.time < controller.blackboard[BB_ARCHER_NPC_MELEE_UNTIL])
		return dist <= ARCHER_NPC_KITE_RANGE
	if(dist > ARCHER_NPC_KITE_FLOOR)
		return FALSE
	var/turf/retreat = _archer_retreat_turf(pawn, target)
	if(retreat && (world.time < controller.blackboard[BB_ARCHER_NPC_DISENGAGE_UNTIL] || !_archer_has_sidearm(controller, pawn)))
		return FALSE
	var/melee_until = world.time + rand(ARCHER_NPC_MELEE_COMMIT_MIN, ARCHER_NPC_MELEE_COMMIT_MAX)
	controller.set_blackboard_key(BB_ARCHER_NPC_MELEE_UNTIL, melee_until)
	controller.set_blackboard_key(BB_ARCHER_NPC_DISENGAGE_UNTIL, melee_until + ARCHER_NPC_DISENGAGE_TIME)
	return TRUE

/proc/_archer_breaking_off(datum/ai_controller/controller, mob/living/carbon/human/pawn, atom/target)
	return world.time < controller.blackboard[BB_ARCHER_NPC_DISENGAGE_UNTIL] && get_dist(pawn, target) <= ARCHER_NPC_KITE_FLOOR

/proc/_archer_has_sidearm(datum/ai_controller/controller, mob/living/carbon/human/pawn)
	var/obj/item/stashed = controller.blackboard[BB_ARCHER_NPC_STASHED_WEAPON]
	return !QDELETED(stashed) || ai_find_stowed_weapon(pawn)

/proc/_archer_has_firing_lane(turf/from, atom/target)
	var/turf/tt = get_turf(target)
	if(!isturf(from) || !tt)
		return FALSE
	for(var/turf/T in getline(from, tt))
		if(T == from || T == tt)
			continue
		if(T.is_blocked_turf(exclude_mobs = TRUE))
			return FALSE
	return TRUE

/proc/_archer_firing_lane_turf(mob/living/carbon/human/pawn, atom/target)
	var/list/dirs = GLOB.alldirs.Copy()
	shuffle_inplace(dirs)
	for(var/dir in dirs)
		var/turf/probe = get_turf(pawn)
		for(var/i in 1 to ARCHER_NPC_LANE_SEARCH)
			var/turf/next = get_step(probe, dir)
			if(!next || next.is_blocked_turf(exclude_mobs = TRUE))
				break
			probe = next
			if(_archer_has_firing_lane(probe, target))
				return probe
	return null

/proc/_archer_reposition_turf(mob/living/carbon/human/pawn, atom/target)
	var/cur_dist = get_dist(pawn, target)
	var/list/dirs = GLOB.alldirs.Copy()
	dirs -= get_dir(pawn, target)
	dirs -= get_dir(target, pawn)
	shuffle_inplace(dirs)
	for(var/dir in dirs)
		var/turf/best = null
		var/turf/probe = get_turf(pawn)
		for(var/i in 1 to rand(2, 3))
			var/turf/next = get_step(probe, dir)
			if(!next || next.is_blocked_turf(exclude_mobs = TRUE))
				break
			best = next
			probe = next
		if(best && get_dist(best, target) >= cur_dist && get_dist(best, target) <= ARCHER_NPC_SHOOT_RANGE)
			return best
	return null

/proc/_archer_los_turf(mob/living/carbon/human/pawn, atom/target)
	var/list/dirs = GLOB.alldirs.Copy()
	dirs -= get_dir(pawn, target)
	dirs -= get_dir(target, pawn)
	shuffle_inplace(dirs)
	for(var/dir in dirs)
		var/turf/probe = get_turf(pawn)
		for(var/i in 1 to 3)
			var/turf/next = get_step(probe, dir)
			if(!next || next.is_blocked_turf(exclude_mobs = TRUE))
				break
			probe = next
			if(get_dist(probe, target) > ARCHER_NPC_SHOOT_RANGE)
				break
			if(can_see(probe, target, ARCHER_NPC_SHOOT_RANGE))
				return probe
	return null

/proc/_archer_start_draw(datum/ai_controller/controller, mob/living/carbon/human/pawn, obj/item/gun/ballistic/revolver/grenadelauncher/bow)
	var/draw_time = bow.get_npc_chargetime(pawn)
	controller.set_blackboard_key(BB_ARCHER_NPC_NEXT_SHOT, world.time + draw_time)
	pawn.notify_ranged_windup(draw_time + pawn.get_ranged_aim_window(), RANGED_EVADE_BOW_REACTION_MULT)
	SEND_SIGNAL(pawn, COMSIG_LIVING_NPC_BARK, NPC_BARK_AIM, controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET])

/proc/_bow_draw_slowdown(obj/item/gun/ballistic/revolver/grenadelauncher/bow)
	for(var/datum/intent/intent_type as anything in bow.possible_item_intents)
		if(!ispath(intent_type, /datum/intent))
			continue
		var/slow = initial(intent_type.charging_slowdown)
		if(slow)
			return slow
	return 0

/proc/_find_archer_bow(mob/living/carbon/human/pawn)
	var/obj/item/active = pawn.get_active_held_item()
	if(istype(active, /obj/item/gun/ballistic/revolver/grenadelauncher))
		return active
	var/obj/item/inactive = pawn.get_inactive_held_item()
	if(istype(inactive, /obj/item/gun/ballistic/revolver/grenadelauncher))
		return inactive
	for(var/obj/item/worn in pawn.get_equipped_items())
		if(istype(worn, /obj/item/gun/ballistic/revolver/grenadelauncher))
			return worn
	return null

/proc/_find_archer_quiver(mob/living/carbon/human/pawn)
	var/obj/item/quiver/fallback = null
	for(var/obj/item/quiver/Q in pawn.get_equipped_items())
		if(length(Q.arrows))
			return Q
		fallback ||= Q
	return fallback

/proc/_draw_into_hand(mob/living/carbon/human/pawn, obj/item/it, active = TRUE)
	if(npc_click_locked(pawn))
		return FALSE
	var/was_worn = (it.loc == pawn)
	if(was_worn)
		pawn.temporarilyRemoveItemFromInventory(it, force = TRUE)
	. = active ? pawn.put_in_active_hand(it) : pawn.put_in_inactive_hand(it)
	if(!. && was_worn && it.loc == pawn)
		pawn.dropItemToGround(it, TRUE)

/proc/_enter_bow_stance(datum/ai_controller/controller, mob/living/carbon/human/pawn, obj/item/gun/ballistic/revolver/grenadelauncher/bow)
	if(npc_click_locked(pawn))
		return
	var/is_sling = istype(bow, /obj/item/gun/ballistic/revolver/grenadelauncher/sling)
	var/obj/item/active = pawn.get_active_held_item()
	if(active && active != bow && !istype(active, /obj/item/gun/ballistic/revolver/grenadelauncher))
		_stash_melee_weapon(controller, pawn, active, remember = TRUE)
	if(!is_sling)
		var/obj/item/offhand = pawn.get_inactive_held_item()
		if(offhand && offhand != bow && !istype(offhand, /obj/item/gun/ballistic/revolver/grenadelauncher))
			_stash_melee_weapon(controller, pawn, offhand, remember = FALSE)
	if(pawn.get_active_held_item() != bow)
		_draw_into_hand(pawn, bow, active = TRUE)

/proc/_stash_melee_weapon(datum/ai_controller/controller, mob/living/carbon/human/pawn, obj/item/weapon, remember = TRUE)
	var/stashed = ai_sheathe_weapon(pawn, weapon)
	if(!stashed && pawn.belt)
		for(var/slot in list(SLOT_BELT_R, SLOT_BELT_L))
			if(!pawn.get_item_by_slot(slot) && pawn.equip_to_slot_if_possible(weapon, slot, disable_warning = TRUE, bypass_equip_delay_self = TRUE))
				stashed = TRUE
				break
	if(!stashed)
		pawn.dropItemToGround(weapon, TRUE, TRUE)
	if(remember)
		controller.set_blackboard_key(BB_ARCHER_NPC_STASHED_WEAPON, weapon)

/proc/_restore_stashed_weapon(datum/ai_controller/controller, mob/living/carbon/human/pawn, draw_sidearm = FALSE)
	pawn.remove_movespeed_modifier(MOVESPEED_ID_CHARGING)
	controller.clear_blackboard_key(BB_ARCHER_NPC_REPOSITION_TURF)
	if(npc_click_locked(pawn))
		return
	var/obj/item/held = pawn.get_active_held_item()
	var/obj/item/stashed = controller.blackboard[BB_ARCHER_NPC_STASHED_WEAPON]
	if(QDELETED(stashed))
		controller.clear_blackboard_key(BB_ARCHER_NPC_STASHED_WEAPON)
		if(!draw_sidearm || (held && !istype(held, /obj/item/gun/ballistic/revolver/grenadelauncher)))
			return
		stashed = ai_find_stowed_weapon(pawn)
		if(!stashed)
			return
	if(istype(held, /obj/item/gun/ballistic/revolver/grenadelauncher)) // never drop the bow: it must stay in inventory to re-draw
		var/stowed = FALSE
		var/list/stow_slots = list(SLOT_BACK_R, SLOT_BACK_L)
		if(pawn.belt)
			stow_slots += list(SLOT_BELT_R, SLOT_BELT_L)
		for(var/slot in stow_slots)
			if(!pawn.get_item_by_slot(slot) && pawn.equip_to_slot_if_possible(held, slot, disable_warning = TRUE, bypass_equip_delay_self = TRUE))
				stowed = TRUE
				break
		if(!stowed && !pawn.get_inactive_held_item())
			_draw_into_hand(pawn, held, active = FALSE)
			stowed = TRUE
		if(!stowed)
			return
	ai_draw_stowed_weapon(pawn, stashed, active = TRUE)
	controller.clear_blackboard_key(BB_ARCHER_NPC_STASHED_WEAPON)

/proc/_quiver_has_ammo(mob/living/carbon/human/pawn)
	for(var/obj/item/quiver/Q in pawn.get_equipped_items())
		if(length(Q.arrows))
			return TRUE
	return FALSE


/proc/_reload_crossbow(datum/ai_controller/controller, mob/living/carbon/human/pawn, obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/bow, atom/target)
	if(get_dist(pawn, target) > (ARCHER_NPC_MIN_RANGE + 4))
		return FALSE
	controller.ai_movement.stop_moving_towards(controller)
	pawn.face_atom(target)
	if(!bow.cocked)
		if(pawn.doing)
			return FALSE
		if(bow.cock_sound)
			playsound(pawn, bow.cock_sound, 100, FALSE)
		if(!do_after(pawn, bow.get_npc_chargetime(pawn), pawn, progress = FALSE))
			return FALSE
		bow.cocked = TRUE
		bow.update_icon()
	. = _chamber_from_quiver(pawn, bow)
	if(. && bow.load_sound)
		playsound(pawn, bow.load_sound, bow.load_sound_volume, bow.load_sound_vary)

/proc/_chamber_from_quiver(mob/living/carbon/human/pawn, obj/item/gun/ballistic/revolver/grenadelauncher/bow)
	if(bow.chambered)
		return TRUE
	var/wanted_caliber = bow.magazine?.caliber
	for(var/obj/item/quiver/Q in pawn.get_equipped_items())
		for(var/obj/item/ammo_casing/arrow in Q.arrows)
			if(wanted_caliber && arrow.caliber != wanted_caliber)
				continue
			Q.arrows -= arrow
			Q.update_icon()
			arrow.newshot()
			arrow.forceMove(bow)
			bow.chambered = arrow
			bow.update_icon()
			return TRUE
	return FALSE

/proc/_loose_arrow(mob/living/carbon/human/pawn, atom/target, obj/item/gun/ballistic/revolver/grenadelauncher/bow, turf/locked_turf)
	var/atom/aim_at = target
	if(locked_turf)
		aim_at = pawn.get_ranged_lead_turf(target, locked_turf, bow.chambered?.BB?.speed) || target
	var/should_arc = FALSE
	var/turf/pt = get_turf(pawn)
	var/turf/tt = get_turf(aim_at)
	if(pt && tt)
		for(var/turf/T in getline(pt, tt))
			if(T == pt || T == tt)
				continue
			for(var/mob/living/M in T)
				if(M == pawn || M == target || M.stat == DEAD)
					continue
				if(pawn.faction_check_mob(M))
					should_arc = TRUE
					break
			if(should_arc)
				break
	bow.npc_force_arc = should_arc
	if(should_arc)
		aim_at = pawn.scatter_aim_turf(get_turf(aim_at), target, rand(1, ARCHER_NPC_ARC_MISS_TILES)) || aim_at
	var/bonus_spread = 0
	if(!HAS_TRAIT(pawn, TRAIT_CONJURED_SUMMON))
		bonus_spread = ARCHER_NPC_BASE_SPREAD + (max(0, ARCHER_NPC_SPREAD_BASELINE - pawn.STAPER) * ARCHER_NPC_SPREAD_PER_POINT)
	bow.process_fire(aim_at, pawn, TRUE, null, "", bonus_spread)
	bow.npc_force_arc = FALSE
