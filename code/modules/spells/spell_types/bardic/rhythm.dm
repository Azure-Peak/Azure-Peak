#define RHYTHM_FILTER "rhythm_glow"

/proc/rhythm_name(rhythm_type)
	switch(rhythm_type)
		if(RHYTHM_RESONATING)
			return "Resonating"
		if(RHYTHM_CONCUSSIVE)
			return "Concussive"
		if(RHYTHM_FRIGID)
			return "Frigid"
		if(RHYTHM_REGENERATING)
			return "Regenerating"
	return "Unknown"

// ---- Rhythm Tracker (shared across all rhythm spells on one bard) ----

/datum/rhythm_tracker
	var/greater_stacks = 0
	var/last_rhythm_type = RHYTHM_NONE
	var/last_proc_time = 0
	var/datum/action/cooldown/spell/crescendo/crescendo_action = null

/datum/rhythm_tracker/proc/on_rhythm_proc(rhythm_path)
	last_rhythm_type = rhythm_path
	last_proc_time = world.time
	greater_stacks = min(greater_stacks + 1, CRESCENDO_STACKS)
	update_crescendo_button()

/datum/rhythm_tracker/proc/check_decay()
	if(greater_stacks > 0 && (world.time - last_proc_time) >= CRESCENDO_DECAY)
		greater_stacks = 0
		last_rhythm_type = RHYTHM_NONE
		update_crescendo_button()

/datum/rhythm_tracker/proc/update_crescendo_button()
	if(crescendo_action)
		crescendo_action.build_all_button_icons(UPDATE_BUTTON_STATUS)

/datum/rhythm_tracker/Destroy()
	if(crescendo_action)
		QDEL_NULL(crescendo_action)
	return ..()

// ---- Base Rhythm Spell (activated - primes your next melee hit) ----

/datum/action/cooldown/spell/rhythm
	source_aspect = /datum/magic_aspect/pseudo/bardic
	name = "Rhythm"
	desc = "Attune your blade to a rhythm. Your next melee hit within 8 seconds will trigger its effect."
	button_icon = 'icons/mob/actions/bardsongs.dmi'
	button_icon_state = "rhythm_resonating"
	spell_color = GLOW_COLOR_BARDIC
	glow_intensity = GLOW_INTENSITY_LOW

	click_to_activate = FALSE
	self_cast_possible = TRUE

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = RHYTHM_ACTIVATION_COST

	charge_required = FALSE
	cooldown_time = RHYTHM_COOLDOWN

	shared_cooldown = RHYTHM_SHARED_COOLDOWN

	invocation_type = INVOCATION_NONE
	spell_requirements = SPELL_REQUIRES_HUMAN

	associated_skill = /datum/skill/misc/music

	var/rhythm_type = RHYTHM_NONE
	var/primed = FALSE
	var/prime_timer_id = null
	var/datum/rhythm_tracker/tracker = null
	var/prime_alert = "Rhythm!"
	var/prime_signal = COMSIG_MOB_ITEM_ATTACK_POST_SWINGDELAY
	var/unarmed_prime_signal = COMSIG_HUMAN_MELEE_UNARMED_ATTACK
	var/builds_crescendo = TRUE

/// Check if user is holding an instrument in either hand
/datum/action/cooldown/spell/rhythm/proc/has_instrument(mob/living/carbon/human/user)
	for(var/obj/item/held in user.held_items)
		if(istype(held, /obj/item/rogue/instrument))
			return TRUE
	return FALSE

/datum/action/cooldown/spell/rhythm/can_cast_spell(feedback = TRUE)
	. = ..()
	if(!.)
		return FALSE
	if(!ishuman(owner))
		return FALSE
	var/mob/living/carbon/human/H = owner
	if(!has_instrument(H))
		if(feedback)
			to_chat(H, span_warning("I need an instrument in hand to perform!"))
		return FALSE
	return TRUE

/datum/action/cooldown/spell/rhythm/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!ishuman(H))
		return FALSE

	// Prime the next hit
	primed = TRUE
	H.add_filter(RHYTHM_FILTER, 2, list("type" = "outline", "color" = GLOW_COLOR_BARDIC, "alpha" = 100, "size" = 1))
	to_chat(H, span_info("I attune my weapon to a [name] rhythm."))
	H.visible_message(span_warning("[H]'s weapon resonates with a [name] rhythm."))
	H.balloon_alert_to_viewers(prime_alert)
	playsound(H, 'sound/magic/buffrollaccent.ogg', 30, TRUE)

	// Register for the next melee hit
	RegisterSignal(H, prime_signal, PROC_REF(on_melee_hit))
	RegisterSignal(H, unarmed_prime_signal, PROC_REF(on_unarmed_hit))

	// Start the window timer
	prime_timer_id = addtimer(CALLBACK(src, PROC_REF(rhythm_fizzle)), RHYTHM_WINDOW, TIMER_STOPPABLE)
	return TRUE

/datum/action/cooldown/spell/rhythm/proc/on_unarmed_hit(mob/living/source, atom/target, proximity)
	SIGNAL_HANDLER
	if(!proximity)
		return
	if(!istype(owner.used_intent, INTENT_HARM))
		return
	on_melee_hit(owner, target, owner, null)

/// Melee hit while primed - fire the rhythm effect
/datum/action/cooldown/spell/rhythm/proc/on_melee_hit(mob/living/source, mob/living/target, mob/living/user, obj/item/weapon)
	SIGNAL_HANDLER
	if(!primed)
		return
	if(!isliving(target) || target == owner || target.stat == DEAD)
		return

	primed = FALSE
	UnregisterSignal(owner, list(prime_signal, unarmed_prime_signal))
	if(prime_timer_id)
		deltimer(prime_timer_id)
		prime_timer_id = null
	owner.remove_filter(RHYTHM_FILTER)

	apply_rhythm(target, owner)

	// Build Crescendo stacks (T2 only, via shared tracker)
	if(tracker)
		var/mob/living/carbon/human/H = owner
		if(ishuman(H) && H.inspiration && H.inspiration.level >= BARD_T2)
			if(builds_crescendo)
				tracker.on_rhythm_proc(rhythm_type)
				if(tracker.greater_stacks >= CRESCENDO_STACKS)
					H.balloon_alert_to_viewers("<font color = '#44bb44'>Crescendo ready!</font>")
				else
					H.balloon_alert_to_viewers("Crescendo [tracker.greater_stacks]/[CRESCENDO_STACKS]")
			// Allegro: every 5th rhythm proc restores energy (Maestro - Wretch Bard only)
			if(H.inspiration.allegro_enabled)
				H.inspiration.allegro_counter++
				if(H.inspiration.allegro_counter >= 5)
					H.inspiration.allegro_counter = 0
					INVOKE_ASYNC(src, PROC_REF(allegro_feedback), H)

/// Rhythm window expired without hitting
/datum/action/cooldown/spell/rhythm/proc/rhythm_fizzle()
	if(!primed)
		return
	primed = FALSE
	prime_timer_id = null
	UnregisterSignal(owner, list(prime_signal, unarmed_prime_signal))
	owner.remove_filter(RHYTHM_FILTER)
	to_chat(owner, span_warning("I failed to strike in time. My song goes unheard."))

/// Blocking feedback deferred out of SIGNAL_HANDLER via INVOKE_ASYNC
/datum/action/cooldown/spell/rhythm/proc/allegro_feedback(mob/living/carbon/human/H)
	H.energy_add(25)
	to_chat(H, span_notice("The crowd roars! You feel a surge of energy."))
	H.balloon_alert_to_viewers("<font color='#ffdd44'>Allegro!</font>")
	playsound(H, 'sound/magic/inspire_02.ogg', 50, TRUE)

/// Override in subtypes to apply the rhythm's effect
/datum/action/cooldown/spell/rhythm/proc/apply_rhythm(mob/living/target, mob/living/user)
	new /obj/effect/temp_visual/song_telltale/buff(get_turf(user))
	INVOKE_ASYNC(src, PROC_REF(apply_rhythm_sfx), target, user)

/// Blocking feedback (messages + sounds) deferred out of SHOULD_NOT_SLEEP chain. Override in subtypes.
/datum/action/cooldown/spell/rhythm/proc/apply_rhythm_sfx(mob/living/target, mob/living/user)
	return

/datum/action/cooldown/spell/rhythm/Remove(mob/remove_from)
	if(primed)
		primed = FALSE
		UnregisterSignal(remove_from, list(prime_signal, unarmed_prime_signal))
		if(prime_timer_id)
			deltimer(prime_timer_id)
			prime_timer_id = null
		remove_from.remove_filter(RHYTHM_FILTER)
	. = ..()

// ---- Rhythm Subtypes ----

/datum/action/cooldown/spell/rhythm/resonating
	name = "Resonating"
	desc = "Parry-bypassing brute damage that reverberates through the target. Armor still applies."
	button_icon_state = "rhythm_resonating"
	rhythm_type = RHYTHM_RESONATING
	prime_alert = "Rhythm: Resonate!"

/datum/action/cooldown/spell/rhythm/resonating/apply_rhythm(mob/living/target, mob/living/user)
	var/def_zone = user.zone_selected || BODY_ZONE_CHEST
	var/armor_block = target.run_armor_check(def_zone, "slash", armor_penetration = PEN_NONE, damage = RHYTHM_RESONATING_DAMAGE)
	target.apply_damage(RHYTHM_RESONATING_DAMAGE, BRUTE, def_zone, armor_block)
	new /obj/effect/temp_visual/kinetic_blast(get_turf(target))
	target.balloon_alert_to_viewers("resonant strike - [parse_zone(def_zone)]!")
	..()

/datum/action/cooldown/spell/rhythm/resonating/apply_rhythm_sfx(mob/living/target, mob/living/user)
	target.visible_message(
		span_danger("Rhythmic force reverberates through [target]!"),
		span_userdanger("Rhythmic force reverberates through my body!"))
	playsound(target, 'sound/magic/blade_burst.ogg', 50, TRUE)

/datum/action/cooldown/spell/rhythm/concussive
	name = "Concussive"
	desc = "Repels the target backward on hit. Parried or dodged strikes don't trigger it."
	button_icon_state = "rhythm_concussive"
	rhythm_type = RHYTHM_CONCUSSIVE
	prime_alert = "Rhythm: Concuss!"
	prime_signal = COMSIG_MOB_ITEM_ATTACK_SUCCESS
	unarmed_prime_signal = COMSIG_HUMAN_MELEE_UNARMED_ATTACK_SUCCESS

/datum/action/cooldown/spell/rhythm/concussive/apply_rhythm(mob/living/target, mob/living/user)
	new /obj/effect/temp_visual/kinetic_blast(get_turf(target))
	if(!(target.move_resist >= MOVE_FORCE_STRONG || target.anchored))
		var/push_dir = get_dir(user, target)
		if(!push_dir)
			push_dir = user.dir
		target.safe_throw_at(get_ranged_target_turf(target, push_dir, 1), 1, 1, user, force = MOVE_FORCE_STRONG)
	..()

/datum/action/cooldown/spell/rhythm/concussive/apply_rhythm_sfx(mob/living/target, mob/living/user)
	target.visible_message(
		span_danger("[user]'s strike repels [target] backward!"),
		span_userdanger("[user]'s strike repels me backward!"))
	playsound(target, 'sound/magic/repulse.ogg', 50, TRUE)

/datum/action/cooldown/spell/rhythm/frigid
	name = "Frigid"
	desc = "Applies a frost stack to the target, slowing and eventually freezing them. Parried or dodged strikes don't trigger it. Doesn't build toward Crescendo."
	button_icon_state = "rhythm_frigid"
	rhythm_type = RHYTHM_FRIGID
	prime_alert = "Rhythm: Chill!"
	prime_signal = COMSIG_MOB_ITEM_ATTACK_SUCCESS
	unarmed_prime_signal = COMSIG_HUMAN_MELEE_UNARMED_ATTACK_SUCCESS
	builds_crescendo = FALSE

/datum/action/cooldown/spell/rhythm/frigid/apply_rhythm(mob/living/target, mob/living/user)
	apply_frost_stack(target)
	new /obj/effect/temp_visual/snap_freeze(get_turf(target))
	..()

/datum/action/cooldown/spell/rhythm/frigid/apply_rhythm_sfx(mob/living/target, mob/living/user)
	target.visible_message(
		span_danger("[user]'s strike chills [target]!"),
		span_userdanger("A deathly chill seeps into my body from [user]'s strike!"))
	playsound(target, 'sound/spellbooks/crystal.ogg', 50, TRUE)

/datum/action/cooldown/spell/rhythm/regenerating
	name = "Regenerating"
	desc = "Grants a heal-over-time on yourself when you land a hit."
	button_icon_state = "rhythm_regenerating"
	rhythm_type = RHYTHM_REGENERATING
	prime_alert = "Rhythm: Mend!"

/datum/action/cooldown/spell/rhythm/regenerating/apply_rhythm(mob/living/target, mob/living/user)
	user.apply_status_effect(/datum/status_effect/buff/healing/rhythm_regen)
	new /obj/effect/temp_visual/heal_rogue(get_turf(user))
	..()

/datum/action/cooldown/spell/rhythm/regenerating/apply_rhythm_sfx(mob/living/target, mob/living/user)
	to_chat(user, span_info("A soothing rhythm mends my wounds."))
	playsound(user, 'sound/magic/heal.ogg', 40, TRUE)

// Rhythm Regenerating - minor heal-over-time, worse than a miracle
/datum/status_effect/buff/healing/rhythm_regen
	id = "rhythm_regen"
	alert_type = /atom/movable/screen/alert/status_effect/buff/healing
	duration = RHYTHM_REGEN_DURATION
	healing_on_tick = RHYTHM_REGEN_TICK
	outline_colour = GLOW_COLOR_BARDIC

#undef RHYTHM_FILTER
