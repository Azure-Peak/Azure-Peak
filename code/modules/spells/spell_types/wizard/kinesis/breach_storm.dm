/datum/action/cooldown/spell/breach_storm
	button_icon = 'icons/mob/actions/mage_kinesis.dmi'
	name = "Breach Storm"
	expose_caster_on_deflect = FALSE
	desc = "Compress force onto many points across a wide area, one after another. It is telegraphed and can be walked out of.\n\n\
	Deals PIERCING damage and can bleed."
	button_icon_state = "mass_gravity"
	sound = 'sound/magic/repulse.ogg'
	spell_color = GLOW_COLOR_KINESIS
	glow_intensity = GLOW_INTENSITY_VERY_HIGH
	attunement_school = ASPECT_NAME_KINESIS

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_GROUND
	impact_radius = 3

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_ULTIMATE

	invocations = list("Conterere Omnia!")
	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	weapon_cast_penalized = TRUE
	charge_time = CHARGETIME_HEAVY
	charge_swingdelay_type = SWINGDELAY_PENALTY
	hold_drain = 1
	charge_slowdown = CHARGING_SLOWDOWN_HEAVY
	charge_sound = 'sound/magic/charging.ogg'
	cooldown_time = 75 SECONDS

	associated_skill = /datum/skill/magic/arcane
	spell_impact_intensity = SPELL_IMPACT_HIGH
	displayed_damage = SPELL_DMG(80)

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

	var/telegraph_delay = 3 SECONDS
	var/strike_delay = TELEGRAPH_DODGEABLE
	var/strike_count = 48
	var/strike_spacing = 1
	var/strike_volume = 50
	var/breach_damage = SPELL_DMG(80)
	var/breach_intdamage_factor = 2
	var/vulnerable_time = 0

/datum/action/cooldown/spell/breach_storm/get_spell_statistics(mob/living/user)
	var/list/stats = ..()
	stats += span_info("Area: [impact_radius * 2 + 1]x[impact_radius * 2 + 1]")
	stats += span_info("Telegraph: [DisplayTimeText(telegraph_delay)], then [DisplayTimeText(strike_delay)] per strike")
	stats += span_info("Strikes: [strike_count], each on a random tile in the area")
	return stats

/datum/action/cooldown/spell/breach_storm/get_impact_turfs(atom/center)
	return kinetic_area_turfs(get_turf(center), impact_radius)

/datum/action/cooldown/spell/breach_storm/cast(atom/cast_on)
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

	var/list/storm_turfs = get_impact_turfs(centre)
	if(!length(storm_turfs))
		return FALSE

	for(var/turf/T as anything in storm_turfs)
		new /obj/effect/temp_visual/telegraph/kinesis/breach(T, telegraph_delay)
	playsound(centre, 'sound/magic/gravity.ogg', 80, TRUE, soundping = FALSE)
	INVOKE_ASYNC(src, PROC_REF(run_storm), storm_turfs, H)
	return TRUE

/datum/action/cooldown/spell/breach_storm/proc/run_storm(list/storm_turfs, mob/living/carbon/human/caster)
	sleep(telegraph_delay)
	for(var/i in 1 to strike_count)
		if(QDELETED(src) || QDELETED(caster))
			return
		var/turf/T = pick(storm_turfs)
		new /obj/effect/temp_visual/telegraph/kinesis/breach(T, strike_delay)
		addtimer(CALLBACK(src, PROC_REF(storm_strike), T, caster), strike_delay)
		sleep(strike_spacing)

/datum/action/cooldown/spell/breach_storm/proc/storm_strike(turf/T, mob/living/carbon/human/caster)
	var/static/list/strike_zones = list(BODY_ZONE_HEAD, BODY_ZONE_CHEST, BODY_ZONE_L_ARM, BODY_ZONE_R_ARM)
	kinetic_breach(src, T, caster, breach_damage, breach_intdamage_factor, vulnerable_time, pick(strike_zones), strike_volume)
