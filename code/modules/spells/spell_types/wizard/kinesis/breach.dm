/datum/action/cooldown/spell/breach
	button_icon = 'icons/mob/actions/mage_kinesis.dmi'
	name = "Breach"
	expose_caster_on_deflect = FALSE
	desc = "Compress force onto a 3x3 area. It is telegraphed and can be walked out of. It will render struck target VULNERABLE.\n\n\
	Deals PIERCING damage and can bleed."
	button_icon_state = "crush"
	sound = 'sound/magic/repulse.ogg'
	spell_color = GLOW_COLOR_KINESIS
	glow_intensity = GLOW_INTENSITY_HIGH
	attunement_school = ASPECT_NAME_KINESIS

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_GROUND
	impact_radius = 1

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_MAJOR_PROJECTILE

	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	weapon_cast_penalized = TRUE
	charge_time = CHARGETIME_POKE
	charge_swingdelay_type = SWINGDELAY_PENALTY
	hold_drain = 1
	charge_slowdown = CHARGING_SLOWDOWN_SMALL
	charge_sound = 'sound/magic/charging.ogg'
	cooldown_time = 8 SECONDS

	associated_skill = /datum/skill/magic/arcane
	spell_tier = 2
	spell_impact_intensity = SPELL_IMPACT_HIGH
	displayed_damage = SPELL_DMG(80)

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

	var/telegraph_delay = 1.5 SECONDS
	var/breach_damage = SPELL_DMG(80)
	var/vulnerable_time = 2 SECONDS
	var/chant_root = "Conterere"
	modes = list(
		list("name" = "Mass", "tag" = "MSS", "maptext_x" = 5, "radius" = 1, "cooldown" = 8 SECONDS, "chant" = "Multos"),
		list("name" = "Single", "tag" = "SNG", "maptext_x" = 5, "radius" = 0, "cooldown" = 6 SECONDS, "chant" = "Unum"),
	)

/datum/action/cooldown/spell/breach/apply_mode()
	. = ..()
	if(LAZYLEN(modes))
		invocations = kinetic_mode_chant(chant_root, modes[current_mode])

/datum/action/cooldown/spell/breach/get_spell_statistics(mob/living/user)
	var/list/stats = ..()
	stats += span_info("Telegraph: [DisplayTimeText(telegraph_delay)]")
	stats += span_info("Vulnerable: [DisplayTimeText(vulnerable_time)]")
	stats += kinetic_mode_summary(modes, chant_root)
	return stats

/datum/action/cooldown/spell/breach/get_impact_turfs(atom/center)
	return kinetic_area_turfs(get_turf(center), impact_radius)

/datum/action/cooldown/spell/breach/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	var/turf/T = get_turf(cast_on)
	if(!T)
		return FALSE

	var/turf/source_turf = get_turf(H)
	if(T.z > H.z)
		source_turf = get_step_multiz(source_turf, UP)
	if(T.z < H.z)
		source_turf = get_step_multiz(source_turf, DOWN)
	if(!(T in get_hear(cast_range, source_turf)))
		to_chat(H, span_warning("I can't cast where I can't see!"))
		return FALSE

	for(var/turf/affected as anything in get_impact_turfs(T))
		new /obj/effect/temp_visual/telegraph/kinesis/breach(affected, telegraph_delay)
	playsound(T, 'sound/magic/gravity.ogg', 60, TRUE, soundping = FALSE)
	addtimer(CALLBACK(src, PROC_REF(breach_strike), T, H), telegraph_delay)
	return TRUE

/datum/action/cooldown/spell/breach/proc/breach_strike(turf/T, mob/living/carbon/human/caster)
	if(QDELETED(caster))
		return
	playsound(T, 'sound/magic/repulse.ogg', 100, TRUE, soundping = FALSE)
	for(var/turf/affected as anything in get_impact_turfs(T))
		kinetic_breach(src, affected, caster, breach_damage, null, vulnerable_time, caster.zone_selected, 0)
