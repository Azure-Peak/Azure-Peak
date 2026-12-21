/datum/action/cooldown/spell/mass_displace
	button_icon = 'icons/mob/actions/mage_kinesis.dmi'
	name = "Mass Displace"
	desc = "Applies force around a 3x3 area, fetching them 3 tiles toward your direction when it was cast, and applying a brief slowdown for 3 seconds on anyone struck. In Repel mode, it repels them 3 tiles away from your direction instead."
	button_icon_state = "mass_fetch"
	sound = 'sound/magic/magnet.ogg'
	expose_caster_on_deflect = FALSE
	spell_color = GLOW_COLOR_KINESIS
	glow_intensity = GLOW_INTENSITY_MEDIUM
	attunement_school = ASPECT_NAME_KINESIS

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_GROUND
	impact_radius = 1

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_MINOR_PROJECTILE

	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	weapon_cast_penalized = TRUE
	charge_time = CHARGETIME_MINOR
	charge_swingdelay_type = SWINGDELAY_PENALTY
	hold_drain = 1
	charge_slowdown = CHARGING_SLOWDOWN_MEDIUM
	charge_sound = 'sound/magic/charging.ogg'
	cooldown_time = 20 SECONDS

	associated_skill = /datum/skill/magic/arcane
	spell_tier = 2
	spell_impact_intensity = SPELL_IMPACT_MEDIUM
	displayed_damage = SPELL_DMG(40)

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

	var/telegraph_delay = 1 SECONDS
	var/displace_damage = SPELL_DMG(40)
	var/displace_dist = 3
	var/slow_time = 3 SECONDS
	var/pulls_to_caster = TRUE
	modes = list(
		list("name" = "Fetch", "tag" = "PULL", "maptext_x" = 2, "icon" = "mass_fetch", "sound" = 'sound/magic/magnet.ogg', "invocation" = "Recolligere!", "pulls" = TRUE),
		list("name" = "Repel", "tag" = "PUSH", "maptext_x" = 2, "icon" = "mass_repel", "sound" = 'sound/magic/unmagnet.ogg', "invocation" = "Exmoveo!", "pulls" = FALSE),
	)

/datum/action/cooldown/spell/mass_displace/apply_mode()
	. = ..()
	if(!LAZYLEN(modes))
		return
	pulls_to_caster = modes[current_mode]["pulls"]

/datum/action/cooldown/spell/mass_displace/get_impact_turfs(atom/center)
	return kinetic_area_turfs(get_turf(center), impact_radius)

/datum/action/cooldown/spell/mass_displace/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	var/turf/centre = get_turf(cast_on)
	if(!centre)
		return FALSE

	if(!(centre in get_hear(cast_range, get_turf(H))))
		to_chat(H, span_warning("I can't cast where I can't see!"))
		return FALSE

	var/turf/anchor = get_turf(H)
	var/cast_dir = H.dir
	var/pulls = pulls_to_caster
	var/list/strike_turfs = get_impact_turfs(centre)
	for(var/turf/T as anything in strike_turfs)
		var/throw_dir = get_displace_dir(anchor, T, cast_dir, pulls)
		if(!throw_dir)
			new /obj/effect/temp_visual/telegraph/kinesis(T, telegraph_delay)
			continue
		var/obj/effect/temp_visual/telegraph/kinesis/push/marker = new(T, telegraph_delay)
		marker.setDir(throw_dir)
	playsound(centre, 'sound/magic/gravity.ogg', 40, TRUE, soundping = FALSE)
	addtimer(CALLBACK(src, PROC_REF(displace_strike), centre, strike_turfs, H, anchor, cast_dir, pulls), telegraph_delay)
	return TRUE

/datum/action/cooldown/spell/mass_displace/proc/get_displace_dir(turf/anchor, turf/T, cast_dir, pulls)
	if(!pulls)
		return get_dir(anchor, T) || cast_dir
	if(get_dist(T, anchor) <= 1)
		return null
	return get_dir(T, anchor)

/datum/action/cooldown/spell/mass_displace/proc/displace_strike(turf/centre, list/strike_turfs, mob/living/carbon/human/caster, turf/anchor, cast_dir, pulls)
	if(QDELETED(caster) || !anchor)
		return
	kinetic_impact_sound(centre)
	var/list/victims = list()
	for(var/turf/T as anything in strike_turfs)
		new /obj/effect/temp_visual/kinetic_blast(T)
		kinetic_structure_damage(T, displace_damage)
		for(var/mob/living/L in T)
			if(L.stat != DEAD)
				victims += L
	for(var/mob/living/L as anything in victims)
		if(L.anti_magic_check())
			L.visible_message(span_warning("The force fades away around [L]!"))
			playsound(get_turf(L), 'sound/magic/magic_nulled.ogg', 100)
			continue
		if(spell_guard_check(L, TRUE))
			L.visible_message(span_warning("[L] stands firm against the force!"))
			continue
		if(arcyne_strike(caster, L, null, displace_damage, caster.zone_selected || BODY_ZONE_CHEST, BCLASS_BLUNT, \
			spell_name = name, damage_type = BRUTE, \
			skip_animation = TRUE, spell_aim = TRUE, SPELL_STRIKE_SCALING) == ARCYNE_STRIKE_WARDED)
			continue
		new /obj/effect/temp_visual/spell_impact(get_turf(L), spell_color, spell_impact_intensity)
		var/adapted = L.kinetic_adaptation_left()
		if(adapted)
			L.balloon_alert_to_viewers("<font color='[GLOW_COLOR_KINESIS]'>force adapted ([round(adapted / 10)]s)!</font>")
			continue
		L.mob_timers[MT_KINETIC_ADAPTATION] = world.time
		L.apply_slowdown(slow_time)
		if(!kinetic_displace(L, anchor, displace_dist, pulls, caster, cast_dir))
			continue
		if(L == caster)
			to_chat(L, span_userdanger("I am caught in my own spell!"))
		else if(pulls)
			to_chat(L, span_userdanger("I am pulled toward [caster]!"))
		else
			to_chat(L, span_userdanger("I am thrown back!"))
