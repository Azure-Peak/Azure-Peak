/datum/action/cooldown/spell/kinetic_pulse
	button_icon = 'icons/mob/actions/mage_kinesis.dmi'
	name = "Kinetic Pulse"
	expose_caster_on_deflect = FALSE
	desc = "Can only be cast on someone in your fellowship. After a short delay, deals damage in a 3x3 area around them and repels anyone struck by one tile."
	button_icon_state = "gravity_anchor"
	sound = 'sound/magic/repulse.ogg'
	spell_color = GLOW_COLOR_KINESIS
	glow_intensity = GLOW_INTENSITY_MEDIUM
	attunement_school = ASPECT_NAME_KINESIS

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_GROUND
	self_cast_possible = FALSE
	impact_radius = 1
	supports_fellowship_snap = TRUE

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_MINOR_PROJECTILE

	invocations = list("Impello!")
	invocation_type = INVOCATION_SHOUT

	charge_required = FALSE
	weapon_cast_penalized = TRUE
	cooldown_time = 12 SECONDS
	shared_cooldown = "kinetic_pulse"

	associated_skill = /datum/skill/magic/arcane
	spell_tier = 2
	spell_impact_intensity = SPELL_IMPACT_LOW
	displayed_damage = SPELL_DMG(20)

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

	var/telegraph_delay = TELEGRAPH_DODGEABLE
	var/pulse_damage = SPELL_DMG(20)
	var/push_dist = 1
	var/redraw_interval = 2

/datum/action/cooldown/spell/kinetic_pulse/self_pulse
	name = "Self-Pulse"
	desc = "A Kinetic Pulse, directed entirely at yourself"
	button_icon_state = "gravity"
	click_to_activate = FALSE
	self_cast_possible = TRUE
	supports_fellowship_snap = FALSE

/datum/action/cooldown/spell/kinetic_pulse/get_spell_statistics(mob/living/user)
	var/list/stats = ..()
	stats += span_info("Telegraph: [DisplayTimeText(telegraph_delay)]")
	stats += span_info("Knockback: [push_dist] tile")
	stats += span_info("Shares its cooldown with [shared_cooldown_partner_name()].")
	if(supports_fellowship_snap)
		stats += span_info("Fellowship Mode (toggle with Shift+G): An off-target cast snaps to your nearest fellowship member in range.")
	return stats

/datum/action/cooldown/spell/kinetic_pulse/proc/shared_cooldown_partner_name()
	return click_to_activate ? "Self-Pulse" : "Kinetic Pulse"

/datum/action/cooldown/spell/kinetic_pulse/retrigger()
	if(QDELETED(src) || QDELETED(owner) || owner.click_intercept == src)
		return ..()
	UnregisterSignal(owner, COMSIG_MOB_SPELL_ACTIVATED)

/datum/action/cooldown/spell/kinetic_pulse/get_impact_turfs(atom/center)
	var/turf/centre = get_turf(center)
	. = kinetic_area_turfs(centre, impact_radius)
	. -= centre

/datum/action/cooldown/spell/kinetic_pulse/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	if(!isliving(cast_on))
		to_chat(H, span_warning("That is not a valid target!"))
		return FALSE

	var/mob/living/target = cast_on
	if(target == H)
		if(!self_cast_possible)
			to_chat(H, span_warning("I can only direct this at my fellowship!"))
			return FALSE
	else if(!shares_fellowship(H, target))
		to_chat(H, span_warning("[target] is not of my fellowship!"))
		return FALSE

	if(!(get_turf(target) in get_hear(cast_range, get_turf(H))))
		to_chat(H, span_warning("I can't cast where I can't see!"))
		return FALSE

	INVOKE_ASYNC(src, PROC_REF(pulse_windup), H, target)
	return TRUE

/datum/action/cooldown/spell/kinetic_pulse/proc/pulse_windup(mob/living/carbon/human/caster, mob/living/target)
	var/list/indicator = list()
	var/turf/last_turf
	var/elapsed = 0
	while(elapsed < telegraph_delay)
		if(QDELETED(caster) || QDELETED(target))
			break
		var/turf/centre = get_turf(target)
		if(centre != last_turf)
			last_turf = centre
			telegraph_apply(indicator, get_impact_turfs(centre), /obj/effect/temp_visual/telegraph/kinesis/push)
			for(var/obj/effect/temp_visual/telegraph/marker as anything in indicator)
				marker.setDir(get_dir(centre, get_turf(marker)))
		sleep(redraw_interval)
		elapsed += redraw_interval
	telegraph_clear(indicator)
	if(QDELETED(caster) || QDELETED(target))
		return
	pulse_strike(caster, target)

/datum/action/cooldown/spell/kinetic_pulse/proc/pulse_strike(mob/living/carbon/human/caster, mob/living/target)
	var/turf/centre = get_turf(target)
	if(!centre)
		return
	playsound(centre, 'sound/magic/gravity.ogg', 80, TRUE, soundping = FALSE)
	var/list/victims = list()
	for(var/turf/T as anything in get_impact_turfs(centre))
		new /obj/effect/temp_visual/kinetic_blast(T)
		for(var/mob/living/L in T)
			if(L != target && L.stat != DEAD)
				victims += L
	for(var/mob/living/L as anything in victims)
		if(L.anti_magic_check())
			L.visible_message(span_warning("The force fades away around [L]!"))
			playsound(get_turf(L), 'sound/magic/magic_nulled.ogg', 100)
			continue
		if(spell_guard_check(L, TRUE))
			L.visible_message(span_warning("[L] stands firm against the force!"))
			continue
		if(arcyne_strike(caster, L, null, pulse_damage, caster.zone_selected || BODY_ZONE_CHEST, BCLASS_BLUNT, \
			spell_name = name, damage_type = BRUTE, \
			skip_animation = TRUE, SPELL_STRIKE_SCALING) == ARCYNE_STRIKE_WARDED)
			continue
		new /obj/effect/temp_visual/spell_impact(get_turf(L), spell_color, spell_impact_intensity)
		kinetic_displace(L, centre, push_dist, FALSE, caster)
