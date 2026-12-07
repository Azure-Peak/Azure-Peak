/mob/living/proc/is_drawing_ranged()
	if(client)
		return client.charging && used_intent?.tranged && !used_intent.tshield
	var/datum/ai_controller/controller = ai_controller
	if(!controller)
		return FALSE
	var/list/board = controller.blackboard
	if(!board || !board[BB_ARCHER_NPC_BOW])
		return FALSE
	var/release_at = board[BB_ARCHER_NPC_AIM_RELEASE]
	if(release_at && world.time < release_at)
		return TRUE
	var/next_shot = board[BB_ARCHER_NPC_NEXT_SHOT]
	return next_shot && world.time < next_shot

/mob/living/proc/checkdefense(datum/intent/attack_intent, mob/living/user)
	SEND_SIGNAL(src, COMSIG_MOB_CHECKDEFENSE, attack_intent, user)

	// this used to be in /mob/living/attackby. however that didn't cover a lot of cases (like unarmed attacks) that really should be covered, and this does. all this does is send a COMSIG so it's not as bad as it looks
	for(var/obj/item/worn_thing in get_equipped_items(include_pockets = TRUE))
		// Things that are supposed to be worn, being held = cannot block; things that are supposed to be held, being worn = cannot block
		if(isclothing(worn_thing) != (worn_thing in held_items))
			continue
		worn_thing.hit_response(src, user) //checks if clothing has hit response. Refer to Items.dm

	// We check for a disruptable swingdelay first.
	var/datum/status_effect/swingdelay/disrupt/SW = has_status_effect(/datum/status_effect/swingdelay/disrupt)
	if(SW)
		if(!SW.is_disrupted())
			SW.attacked()
			swing_state = FALSE
			return FALSE

	if(mid_climb)
		interrupt_climb()

	changeNext_inCombat(IN_COMBAT_DELAY)
	user.changeNext_inCombat(IN_COMBAT_DELAY)

	if(!cmode)
		return FALSE
	if(stat)
		return FALSE
	if(!canparry && !candodge) //mob can do neither of these
		return FALSE
	if(user == src)
		return FALSE
	var/mounted = ismob(buckled) && buckled.buckle_lying <= 0
	if(mounted ? incapacitated() : !(mobility_flags & MOBILITY_MOVE))
		return FALSE

	if(is_drawing_ranged())
		return FALSE

	if(channeling_spell?.blocks_defense_while_channeling)
		return FALSE

	if(has_flaw(/datum/charflaw/addiction/thrillseeker))
		var/datum/component/arousal/CAR = GetComponent(/datum/component/arousal)
		if(CAR)
			CAR.adjust_arousal_special(src, 2)

	if(has_status_effect(/datum/status_effect/debuff/vulnerable))
		if(!has_status_effect(/datum/status_effect/buff/weapon_binded) && !has_status_effect(/datum/status_effect/debuff/weapon_binded))
			if(ishuman(src) && user.get_tempo_bonus(TEMPO_TAG_BINDABLE) && mind && user?.mind)
				var/held = get_active_held_item()
				if(istype(held, /obj/item/rogueweapon))
					if(check_bait_subzone(zone_selected) == check_bait_subzone(user.zone_selected) && zone_selected != BODY_ZONE_CHEST)
						var/mob/living/carbon/human/HL = src
						if(HL.try_bind(held, user, TRUE))
							remove_status_effect(/datum/status_effect/debuff/vulnerable)
							return TRUE

	switch(d_intent)
		if(INTENT_PARRY)
			. = attempt_parry(attack_intent, user)
		if(INTENT_DODGE)
			if(!mounted)
				. = attempt_dodge(attack_intent, user)
	if(.)
		SEND_SIGNAL(src, COMSIG_LIVING_DEFENDED, user)
		SEND_SIGNAL(user, COMSIG_LIVING_ATTACK_DEFENDED, src)

/mob/living/proc/start_climb()
	if(doing || mid_climb)
		return FALSE
	mid_climb = TRUE
	return TRUE

/mob/living/proc/end_climb()
	mid_climb = FALSE
	return TRUE

/mob/living/proc/climb_check()
	return mid_climb

/mob/living/proc/climb_check_callback()
	return CALLBACK(src, PROC_REF(climb_check))

/mob/living/proc/interrupt_climb()
	if(!mid_climb)
		return FALSE
	end_climb()
	playsound(src, 'sound/combat/swingdelay_disrupted.ogg', 100, TRUE)
	visible_message(span_warning("[src]'s grip is broken!"), span_warning("My grip is broken!"))
	return TRUE
