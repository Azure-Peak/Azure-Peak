/datum/ai_behavior/basic_melee_attack
	action_cooldown = 0.2 SECONDS // We gotta check unfortunately often because we're in a race condition with nextmove
	behavior_flags = AI_BEHAVIOR_REQUIRE_MOVEMENT | AI_BEHAVIOR_REQUIRE_REACH | AI_BEHAVIOR_CAN_PLAN_DURING_EXECUTION
	var/sidesteps_after = TRUE
	var/sidestep_chance = 15
	var/list/sidestep_offsets
	var/sidestep_seeks_flank = FALSE

/datum/ai_behavior/basic_melee_attack/setup(datum/ai_controller/controller, target_key, targetting_datum_key, hiding_location_key)
	. = ..()
	var/datum/targetting_datum/targetting_datum = controller.blackboard[targetting_datum_key]
	if(isnull(targetting_datum))
		CRASH("No target datum was supplied in the blackboard for [controller.pawn]")

	//Hiding location is priority
	var/atom/target = controller.blackboard[hiding_location_key] || controller.blackboard[target_key]
	if(QDELETED(target))
		return FALSE
	set_movement_target(controller, target)

/datum/ai_behavior/basic_melee_attack/perform(delta_time, datum/ai_controller/controller, target_key, targetting_datum_key, hiding_location_key)
	var/mob/living/simple_animal/basic_mob = controller.pawn
	//targetting datum will kill the action if not real anymore
	var/atom/target = controller.blackboard[target_key]
	var/datum/targetting_datum/targetting_datum = controller.blackboard[targetting_datum_key]

	if(!targetting_datum.can_attack(basic_mob, target))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/hiding_target = targetting_datum.find_hidden_mobs(basic_mob, target) //If this is valid, theyre hidden in something!

	controller.set_blackboard_key(hiding_location_key, hiding_target)

	if(target == basic_mob)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
	basic_mob.face_atom(target)
	var/forced_zone = controller.blackboard[BB_FORCED_ATTACK_ZONE]
	if(forced_zone)
		basic_mob.zone_selected = forced_zone
	basic_mob.a_intent = basic_mob.choose_attack_intent(target)
	basic_mob.used_intent = basic_mob.a_intent

	var/atom/swing_at = resolve_swing_target(controller, basic_mob, target, target_key, hiding_target)
	if(!swing_at)
		return AI_BEHAVIOR_DELAY
	if(world.time >= basic_mob.next_move && !basic_mob.claim_pack_swing(target))
		return AI_BEHAVIOR_DELAY
	basic_mob.ClickOn(swing_at, list())

	if(sidesteps_after && prob(sidestep_chance))
		basic_mob.combat_sidestep(target, sidestep_offsets, sidestep_seeks_flank)
	return AI_BEHAVIOR_DELAY

/datum/ai_behavior/basic_melee_attack/circler
	sidestep_seeks_flank = TRUE

/datum/ai_behavior/basic_melee_attack/finish_action(datum/ai_controller/controller, succeeded, target_key, targetting_datum_key, hiding_location_key)
	. = ..()
	if(!succeeded)
		// Don't clear target if the aggro board still tracks a valid threat — let find_aggro re-evaluate instead
		if(!controller.blackboard[BB_HIGHEST_THREAT_MOB])
			controller.clear_blackboard_key(target_key)

/datum/ai_behavior/basic_melee_attack/proc/resolve_swing_target(datum/ai_controller/controller, mob/living/pawn, atom/target, target_key, atom/hiding_target)
	var/turf/locked_turf = get_turf(target)
	// Hates using sleep but it works, timer spam is worse anyway
	sleep(pawn.npc_reaction_time())

	if(QDELETED(pawn) || QDELETED(target) || QDELETED(controller) || controller.pawn != pawn)
		return null

	. = pawn.pick_swing_target(target, locked_turf, hiding_target)
	if(!.)
		finish_action(controller, FALSE, target_key)

/mob/living/proc/npc_reaction_time()
	var/datum/npc_tactics/tactics = get_npc_tactics()
	return tactics.melee_reaction

/mob/living/simple_animal/proc/choose_attack_intent(atom/target)
	if(swinging && istype(a_intent, /datum/intent))
		return a_intent
	var/distance = get_dist(src, target)
	var/datum/intent/red = ready_red_swing()
	if(red && distance <= red.reach)
		return red
	var/list/plain = list()
	for(var/datum/intent/option in possible_a_intents)
		if(option.is_red_swing() || distance > option.reach)
			continue
		if(option.ai_ready())
			plain += option
	if(length(plain))
		return pick(plain)
	return possible_a_intents[1]

/mob/living/simple_animal/proc/ready_reaching_swing(atom/target)
	if(client || swinging || !istype(a_intent, /datum/intent))
		return
	var/distance = get_dist(src, target)
	if(distance <= a_intent.reach)
		return
	for(var/datum/intent/option in possible_a_intents)
		if(option.is_red_swing() || distance > option.reach || !option.ai_ready())
			continue
		a_intent = option
		used_intent = option
		return

/mob/living/simple_animal/proc/choose_weapon_intent(atom/target)
	if(swinging || !length(possible_a_intents))
		return a_intent
	var/datum/intent/red = ready_red_swing()
	if(red)
		return red
	var/datum/intent/basic = possible_a_intents[1]
	var/list/piercing = list()
	var/datum/intent/crushing
	var/mob/living/carbon/human/victim = ishuman(target) ? target : null
	var/blocked = victim && !intent_gets_through(basic, victim)
	for(var/datum/intent/option in possible_a_intents)
		if(option == basic || option.is_red_swing() || get_dist(src, target) > option.reach)
			continue
		if(istype(option.cleave, /datum/cleave_pattern/frontal_arc))
			if(swipe_catches_more(option, target))
				return option
		else if(blocked && intent_gets_through(option, victim) && option.ai_ready())
			piercing += option
		else if(blocked && !crushing && option.item_d_type == "blunt" && basic.item_d_type != "blunt" && option.ai_ready())
			crushing = option
	if(length(piercing))
		return pick(piercing)
	return crushing || basic

/mob/living/simple_animal/proc/swipe_catches_more(datum/intent/swipe, atom/target)
	var/turf/origin = get_turf(target)
	if(!swipe.cleave || !origin)
		return FALSE
	for(var/turf/T in swipe.cleave.get_cleave_turfs(src, origin))
		for(var/mob/living/L in T)
			if(L == target || L == src || L.stat == DEAD || faction_check_mob(L))
				continue
			return TRUE
	return FALSE

/mob/living/simple_animal/proc/intent_gets_through(datum/intent/attack, mob/living/carbon/human/victim)
	var/d_type = attack.item_d_type
	var/obj/item/clothing/worn = victim.get_best_worn_armor(BODY_ZONE_CHEST, d_type)
	if(!worn)
		return TRUE
	if(d_type in ARMOR_DR_TYPES)
		return FALSE
	return attack.penfactor > worn.armor.getRating(d_type)

/mob/living/simple_animal/proc/ready_red_swing()
	if(!last_swing_stopped)
		return null
	for(var/datum/intent/option in possible_a_intents)
		if(option.is_red_swing() && option.ai_ready())
			return option
	return null

/mob/living/simple_animal/proc/note_swing_result(datum/intent/swung, atom/struck, landed)
	if(!istype(swung))
		return
	swung.mark_ai_used()
	if(swung.is_red_swing())
		last_swing_stopped = FALSE
	else if(isliving(struck))
		last_swing_stopped = !landed

/mob/living/proc/pick_swing_target(atom/target, turf/locked_turf, atom/hiding_target)
	var/swing_reach = used_intent?.reach || 1
	if(!CanReach(target, get_active_held_item()) && locked_turf && get_dist(src, locked_turf) > swing_reach)
		return null

	if(hiding_target)
		return hiding_target
	if(!locked_turf || get_dist(src, locked_turf) > swing_reach)
		return target

	var/datum/npc_tactics/tactics = get_npc_tactics()
	if(get_turf(target) != locked_turf)
		if(prob(tactics.melee_track_chance))
			AI_THINK(src, "WHIFF: target moved but we tracked - hit anyway")
			return target
		AI_THINK(src, "WHIFF: target stepped off [locked_turf], swinging at empty tile")
		return locked_turf

	if(!prob(tactics.melee_whiff_chance))
		return target

	var/list/nearby = list()
	for(var/turf/candidate in range(1, locked_turf))
		if(candidate == locked_turf || candidate.density)
			continue
		if(get_dist(src, candidate) > swing_reach)
			continue
		nearby += candidate
	if(!length(nearby))
		return target

	var/turf/sloppy = pick(nearby)
	AI_THINK(src, "WHIFF: sloppy swing, hit [sloppy] instead of target")
	return sloppy

/mob/living/proc/claim_pack_swing(atom/target)
	if(!isliving(target))
		return TRUE
	var/mob/living/victim = target
	if(world.time < victim.pack_swing_ready_at)
		return FALSE
	victim.pack_swing_ready_at = world.time + PACK_SWING_SPACING
	return TRUE

/datum/ai_behavior/basic_ranged_attack
	action_cooldown = 0.6 SECONDS
	behavior_flags = AI_BEHAVIOR_MOVE_AND_PERFORM
	required_distance = 3

/datum/ai_behavior/basic_ranged_attack/setup(datum/ai_controller/controller, target_key, targetting_datum_key, hiding_location_key)
	. = ..()
	var/atom/target = controller.blackboard[hiding_location_key] || controller.blackboard[target_key]
	if(QDELETED(target) || !target)
		return FALSE
	set_movement_target(controller, (target))


/datum/ai_behavior/basic_ranged_attack/perform(delta_time, datum/ai_controller/controller, target_key, targetting_datum_key, hiding_location_key)
	var/mob/living/simple_animal/basic_mob = controller.pawn
	//targetting datum will kill the action if not real anymore
	var/atom/target = controller.blackboard[target_key]
	var/datum/targetting_datum/targetting_datum = controller.blackboard[targetting_datum_key]


	if(!targetting_datum.can_attack(basic_mob, target))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
	if(target == basic_mob)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/atom/hiding_target = targetting_datum.find_hidden_mobs(basic_mob, target) //If this is valid, theyre hidden in something!

	controller.set_blackboard_key(hiding_location_key, hiding_target)

	var/atom/shoot_at = hiding_target || target
	if(!can_see(basic_mob, shoot_at, controller.max_target_distance))
		return AI_BEHAVIOR_DELAY
	basic_mob.face_atom(target)
	basic_mob.RangedAttack(shoot_at)
	return AI_BEHAVIOR_DELAY

/datum/ai_behavior/basic_ranged_attack/finish_action(datum/ai_controller/controller, succeeded, target_key, targetting_datum_key, hiding_location_key)
	. = ..()
	if(!succeeded)
		controller.clear_blackboard_key(target_key)

/datum/ai_behavior/opportunistic_ranged_attack
	behavior_flags = AI_BEHAVIOR_CAN_PLAN_DURING_EXECUTION
	required_distance = 0
	action_cooldown = 0.4 SECONDS

/datum/ai_behavior/opportunistic_ranged_attack/setup(datum/ai_controller/controller, target_key, targetting_datum_key, hiding_location_key)
	var/atom/target = controller.blackboard[target_key]
	return !QDELETED(target)

/datum/ai_behavior/opportunistic_ranged_attack/perform(delta_time, datum/ai_controller/controller, target_key, targetting_datum_key, hiding_location_key)
	var/mob/living/simple_animal/hostile/basic_mob = controller.pawn
	var/atom/target = controller.blackboard[target_key]
	var/datum/targetting_datum/targetting_datum = controller.blackboard[targetting_datum_key]
	if(!istype(basic_mob) || QDELETED(target) || target == basic_mob || !targetting_datum?.can_attack(basic_mob, target))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
	if(!can_see(basic_mob, target, controller.max_target_distance))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
	basic_mob.face_atom(target)
	basic_mob.RangedAttack(target)
	return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_SUCCEEDED


/datum/ai_behavior/basic_melee_attack/bog_troll/finish_action(datum/ai_controller/controller, succeeded, target_key, targetting_datum_key, hiding_location_key)
	. = ..()
	if(!succeeded)
		controller.clear_blackboard_key(target_key)
		controller.pawn.icon_state = "Trollso"

/datum/ai_behavior/basic_melee_attack/mimic/finish_action(datum/ai_controller/controller, succeeded, target_key, targetting_datum_key, hiding_location_key)
	. = ..()
	if(!succeeded)
		controller.clear_blackboard_key(target_key)
		var/mob/living/simple_animal/hostile/retaliate/rogue/mimic/mimic_pawn = controller.pawn
		mimic_pawn.disguise()

