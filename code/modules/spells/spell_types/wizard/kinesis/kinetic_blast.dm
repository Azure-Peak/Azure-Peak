/datum/action/cooldown/spell/kinetic_blast
	button_icon = 'icons/mob/actions/roguespells.dmi'
	name = "Kinetic Blast"
	expose_caster_on_deflect = FALSE
	desc = "Bombard an area with crosses of force that spiral randomly and hit in a diagonal or straight line. The center will always be struck, it is heavily telegraphed and can be avoided. It will strike five times, using different patterns. The same spell can only hit the same person twice."
	button_icon_state = "hierophant"
	sound = 'sound/magic/repulse.ogg'
	spell_color = GLOW_COLOR_KINESIS
	glow_intensity = GLOW_INTENSITY_HIGH
	attunement_school = ASPECT_NAME_KINESIS

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_GROUND

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_MINOR_AOE

	invocations = list("Pulsare!")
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

	var/blast_damage = SPELL_DMG(40)
	var/arm_length = 3
	var/beat_interval = 1 SECONDS
	var/beat_warning = TELEGRAPH_DODGEABLE
	var/beat_volume = 80
	var/list/beat_patterns = list("plus", "cross", "even", "odd", "star")

/datum/action/cooldown/spell/kinetic_blast/get_impact_turfs(atom/center)
	var/turf/centre = get_turf(center)
	return kinetic_area_turfs(centre, arm_length) | kinetic_line_turfs(centre, GLOB.alldirs, arm_length)

/datum/action/cooldown/spell/kinetic_blast/proc/pattern_turfs(turf/centre, pattern)
	switch(pattern)
		if("plus")
			return kinetic_line_turfs(centre, GLOB.cardinals, arm_length)
		if("cross")
			return kinetic_line_turfs(centre, GLOB.diagonals, arm_length)
		if("star")
			return kinetic_line_turfs(centre, GLOB.alldirs, arm_length)
		if("even", "odd")
			var/parity = (pattern == "odd") ? 1 : 0
			. = list(centre)
			for(var/turf/T as anything in kinetic_area_turfs(centre, arm_length))
				if(abs((T.x - centre.x) + (T.y - centre.y)) % 2 == parity)
					. |= T

/datum/action/cooldown/spell/kinetic_blast/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	var/turf/centre = get_turf(cast_on)
	if(!centre || centre.density)
		return FALSE

	if(!(centre in get_hear(cast_range, get_turf(H))))
		to_chat(H, span_warning("I can't cast where I can't see!"))
		return FALSE

	var/list/order = shuffle(beat_patterns)
	start_beat(centre, pattern_turfs(centre, order[1]), H)
	for(var/i in 2 to length(order))
		addtimer(CALLBACK(src, PROC_REF(start_beat), centre, pattern_turfs(centre, order[i]), H), (i - 1) * beat_interval)
	return TRUE

/datum/action/cooldown/spell/kinetic_blast/proc/start_beat(turf/centre, list/pattern, mob/living/carbon/human/caster)
	if(QDELETED(src) || QDELETED(caster))
		return
	for(var/turf/T as anything in pattern)
		new /obj/effect/temp_visual/telegraph/kinesis(T, beat_warning)
	playsound(centre, 'sound/magic/gravity.ogg', 40, TRUE, soundping = FALSE)
	addtimer(CALLBACK(src, PROC_REF(beat_strike), centre, pattern, caster), beat_warning)

/datum/action/cooldown/spell/kinetic_blast/proc/beat_strike(turf/centre, list/pattern, mob/living/carbon/human/caster)
	if(QDELETED(src) || QDELETED(caster))
		return
	kinetic_impact_sound(centre, beat_volume)
	for(var/turf/T as anything in pattern)
		new /obj/effect/temp_visual/kinetic_cross(T)
		kinetic_force_tile(src, T, caster, blast_damage, caster.zone_selected, MT_KINETIC_BLAST_ADAPTATION)
