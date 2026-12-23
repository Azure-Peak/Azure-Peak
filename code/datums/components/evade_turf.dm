/datum/component/active_evade
	var/slow_dur = 1.5 SECONDS
	var/turf_duration = 11 SECONDS
	var/turf/parent_turf

	/// Everyone sees this icon
	var/obj/effect/temp_visual/public_icon

	/// Caster-specific icon, looks different
	var/obj/effect/temp_visual/private_icon
	var/mob/living/carbon/human/howner

	var/selfdel_timer
	var/default_windup = 0.4 SECONDS
	var/active = TRUE

	/// Specific exception that requires a return value elsewhere, but also a deletion of ourselves.
	var/marked_for_deletion = FALSE

/datum/component/active_evade/Initialize(mob/living/new_owner, windup)
	if(!isturf(parent))
		return COMPONENT_INCOMPATIBLE
	if(!ishuman(new_owner))
		return COMPONENT_INCOMPATIBLE

	howner = new_owner
	parent_turf = parent

	// this makes self-testing way easier
	if(howner.client.is_localhost())
		turf_duration = 60 SECONDS

	if(!windup)
		public_icon = new /obj/effect/temp_visual/custom(parent_turf, turf_duration, 'icons/effects/effects.dmi', "mandodge", null, 0, -4, turf_duration, 3.8)
		private_icon = new /obj/effect/temp_visual/stress_event/invisible(parent_turf, new_owner, 'icons/effects/effects.dmi', "mandodge_private", null, 0, -4, turf_duration, 3.9)
	else
		active = FALSE
		addtimer(CALLBACK(src, PROC_REF(activate)), default_windup)
		public_icon = new /obj/effect/temp_visual/custom(parent_turf, turf_duration, 'icons/effects/effects.dmi', "mandodge_windup", null, 0, -4, turf_duration, 4)

	selfdel_timer = world.time + turf_duration
	RegisterSignal(parent_turf, COMSIG_TURF_ENTERED, PROC_REF(entered_react))
	RegisterSignal(parent_turf, COMSIG_TURF_ATTACKED, PROC_REF(hit_react))
	RegisterSignal(parent_turf, COMSIG_ATOM_BULLET_ACT, PROC_REF(projectile_react))

	START_PROCESSING(SSdcs, src)

/datum/component/active_evade/process()
	if(marked_for_deletion)
		self_delete()
	if(world.time >= selfdel_timer || !adjacency_check())
		self_delete_all()

/datum/component/active_evade/proc/activate()
	active = TRUE
	private_icon = new /obj/effect/temp_visual/stress_event/invisible(parent_turf, howner, 'icons/effects/effects.dmi', "mandodge_private", null, 0, -4, turf_duration, 3.9)
	if(public_icon)
		public_icon.icon_state = "mandodge"
		public_icon.layer = 3.8

	for(var/mob/living/L in parent_turf.contents)
		if(L && L != howner && (L.m_intent == MOVE_INTENT_RUN || L.is_jumping))
			apply_entry_punishment(L)

/// This is rolling with the assumption there's only ever 2 tiles. It'll need a rewrite if we get more complex than that.
/datum/component/active_evade/proc/adjacency_check()
	if(get_dist(parent_turf, howner) <= 1)
		return TRUE
	else
		for(var/turf/T in orange(2, parent_turf))
			var/datum/component/active_evade/AE = T.GetComponent(/datum/component/active_evade)
			if(AE)
				if(AE.howner == howner)
					if(get_dist(AE.parent_turf, howner) <= 1)
						return TRUE
					else
						return FALSE
		return FALSE


/datum/component/active_evade/proc/entered_react(atom/source, atom/movable/entered_movable, atom/oldloc)
	if(!isliving(entered_movable))
		return

	if(!active)
		return

	var/mob/living/L = entered_movable
	var/friendly_turf = (L == howner)

	if(isturf(oldloc))
		var/turf/Told = oldloc
		var/datum/component/active_evade/AE = Told.GetComponent(/datum/component/active_evade)
		if(AE)
			if(AE.howner == L && friendly_turf)	// We're walking FROM and TO friendly active_evade turfs. Nothing happens.
				return							// We want to avoid juking in / out of it. Walking on it is fine.

	if(!friendly_turf)
		apply_entry_punishment(L)
	else
		halftime()

/datum/component/active_evade/proc/apply_entry_punishment(mob/living/target)
	play_animation_success()
	// We RAN into this. AKA worst outcome.
	if(target.m_intent == MOVE_INTENT_RUN || target.is_jumping)
		apply_debuffs_sprint(target)
	else
		apply_debuffs_walk(target)
	self_delete()

/// We denied a Special / AOE effect.
/datum/component/active_evade/proc/denied_aoe()
	play_animation_success()
	self_delete()

/datum/component/active_evade/proc/hit_react(atom/parent, mob/living/carbon/human/H)
	if(!ishuman(H))
		return
	if(!active)
		return
	apply_debuffs_hit(H)
	play_animation_defuse()
	marked_for_deletion = TRUE
	return COMPONENT_TURF_DENY_ATTACK

/datum/component/active_evade/proc/projectile_react(obj/projectile/P)
	if(!active)
		return
	play_animation_success()
	var/obj/IP = P
	if(istype(P, /obj/projectile/bullet/reusable))
		var/obj/projectile/bullet/reusable/RP = P	//This will ensure it gets dropped as an item first. Otherwise a non-reusable projectile will get poofed in a cloud of sparks.
		var/temp = RP.handle_drop()
		qdel(RP)
		if(temp)
			IP = temp
	else if(istype(P, /obj/projectile))
		qdel(P)
	do_sparks(2, TRUE, get_turf(IP))
	if(IP)
		howner.visible_message(span_warning("[howner] blocks \the [IP]!"))
		if(istype(IP, /obj/item))
			var/obj/item/I = IP
			I.get_deflected(howner)
		self_delete()

// Generally one of the main ways to get rid of it.
/datum/component/active_evade/proc/apply_debuffs_hit(mob/living/carbon/human/H)
	H.apply_slowdown(slow_dur)
	var/stamcost = (H.max_stamina / 5)
	H.stamina_add(stamcost)
	var/held = H.get_active_held_item()
	var/obj/item/IU = held
	var/sharpnesspenalty = 3
	if(IU.blade_dulling == DULLING_SHAFT_CONJURED)
		sharpnesspenalty += 6
	if(IU.max_blade_int)
		IU.remove_bintegrity(sharpnesspenalty, H)
	else
		var/integdam = INTEG_PARRY_DECAY_NOSHARP
		if(IU.blade_dulling == DULLING_SHAFT_CONJURED)
			integdam *= 2
		IU.take_damage(integdam, BRUTE, "blunt")

// Least bad scenario. We simply walked into the turf. Nothing too serious.
/datum/component/active_evade/proc/apply_debuffs_walk(mob/living/carbon/human/H)
	if(H.get_tempo_bonus(TEMPO_MARK_SLOW))
		H.apply_slowdown(slow_dur)
	if(H.get_tempo_bonus(TEMPO_MARK_EFFECT))
		if(H.has_status_effect(/datum/status_effect/debuff/vulnerable))
			H.remove_status_effect(/datum/status_effect/debuff/vulnerable)
			H.apply_status_effect(/datum/status_effect/debuff/exposed, 3 SECONDS)
		else
			H.apply_status_effect(/datum/status_effect/debuff/vulnerable, 3 SECONDS)

// Worst case scenario. We sprinted into this. Explicit anti-charge tech.
/datum/component/active_evade/proc/apply_debuffs_sprint(mob/living/carbon/human/H)
	if(H.m_intent == MOVE_INTENT_RUN)
		H.toggle_rogmove_intent(MOVE_INTENT_WALK)
	/*var/held = H.get_active_held_item()
	if(isitem(held))
		H.disarmed(held)*/
	H.Knockdown(3 SECONDS)
	H.Stun(3 SECONDS)
	//H.drop_all_held_items()
	H.apply_status_effect(/datum/status_effect/debuff/exposed, 3 SECONDS)

/datum/component/active_evade/proc/self_delete()
	if(public_icon && !QDELETED(public_icon))
		qdel(public_icon)
	if(private_icon && !QDELETED(private_icon))
		qdel(private_icon)
	STOP_PROCESSING(SSdcs, src)
	qdel(src)

/datum/component/active_evade/proc/self_delete_all()
	for(var/turf/T in orange(1, parent_turf))
		if(T)
			var/datum/component/active_evade/AE = T.GetComponent(/datum/component/active_evade)
			if(AE && AE.howner == howner)
				AE.self_delete()
	self_delete()

/datum/component/active_evade/proc/play_animation_defuse()
	playsound(parent_turf, 'sound/combat/marked_step_defuse.ogg', 100, TRUE)
	// Setting these mostly to avoid duplicate calls for qdel. At this point it's getting deleted, anyway, just in a later proc.
	if(public_icon)
		public_icon.alpha = 0
	if(private_icon && !QDELETED(private_icon))	// Unfortunately the nature of the private icon makes it so alpha doesn't seem to work with it.
		qdel(private_icon)
	new /obj/effect/temp_visual/custom(parent_turf, 0.7 SECONDS, 'icons/effects/effects.dmi', "mandodge_defuse", -4, 3.9, null)

/datum/component/active_evade/proc/play_animation_success()
	playsound(parent_turf, 'sound/combat/marked_step_success.ogg', 100, TRUE)
	if(public_icon)
		public_icon.alpha = 0
	if(private_icon && !QDELETED(private_icon))
		qdel(private_icon)
	new /obj/effect/temp_visual/custom(parent_turf, 1.2 SECONDS, 'icons/effects/effects.dmi', "mandodge_success", -4, 3.9, null)

/// This halves (or removes) the special turf if we walk into it as the owner.
/// We don't want people juking through this like a CS:GO corner, so its duration is halved at minimum.
/// We shouldn't call this when the turf is entered from another active_evade turf. Walking along it doesn't count.
/datum/component/active_evade/proc/halftime(original = TRUE)
	if(original)
		for(var/turf/T in orange(1, parent_turf))
			if(T)
				var/datum/component/active_evade/AE = T.GetComponent(/datum/component/active_evade)
				if(AE && AE.howner == howner)
					AE.halftime(FALSE)
	var/timeleft = (selfdel_timer - world.time)
	if(timeleft > (turf_duration / 2))
		if(public_icon)
			public_icon.alpha = 80
		if(private_icon)
			qdel(private_icon)
		//if(private_icon) Would be nice if it worked, but it doesn't.
		//	private_icon.alpha = 130
		selfdel_timer -= (turf_duration / 2)
	else
		self_delete()
