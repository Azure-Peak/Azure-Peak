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
	primary_resource_cost = SPELLCOST_MINOR_AOE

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

	var/telegraph_delay = TELEGRAPH_DODGEABLE
	var/mass_damage = SPELL_DMG(80)
	var/edge_damage = SPELL_DMG(50)
	var/single_damage = SPELL_DMG(80)
	var/vulnerable_time = 2 SECONDS
	var/chant_root = "Conterere"
	modes = list(
		list("name" = "Mass", "tag" = "MSS", "maptext_x" = 5, "radius" = 1, "cooldown" = 8 SECONDS, "cost" = SPELLCOST_MINOR_AOE, "telegraph" = TELEGRAPH_DODGEABLE, "chant" = "Multos"),
		list("name" = "Single", "tag" = "SNG", "maptext_x" = 5, "radius" = 0, "cooldown" = 6 SECONDS, "cost" = SPELLCOST_MINOR_PROJECTILE, "telegraph" = TELEGRAPH_SKILLSHOT, "chant" = "Unum"),
	)

/datum/action/cooldown/spell/breach/apply_mode()
	. = ..()
	if(!LAZYLEN(modes))
		return
	var/list/mode = modes[current_mode]
	invocations = kinetic_mode_chant(chant_root, mode)
	telegraph_delay = mode["telegraph"] || initial(telegraph_delay)
	displayed_damage = impact_radius ? mass_damage : single_damage

/datum/action/cooldown/spell/breach/get_spell_statistics(mob/living/user)
	var/list/stats = ..()
	stats += span_info("Telegraph: [DisplayTimeText(telegraph_delay)]")
	stats += span_info("Damage: Mass [mass_damage] at the centre and [edge_damage] on the edge, Single [single_damage]")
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

	var/list/strike_turfs = get_impact_turfs(T)
	for(var/turf/affected as anything in strike_turfs)
		new /obj/effect/temp_visual/telegraph/kinesis/breach(affected, telegraph_delay)
	playsound(T, 'sound/magic/gravity.ogg', 40, TRUE, soundping = FALSE)
	var/centre_damage = impact_radius ? mass_damage : single_damage
	addtimer(CALLBACK(src, PROC_REF(breach_strike), T, strike_turfs, centre_damage, H), telegraph_delay)
	return TRUE

/datum/action/cooldown/spell/breach/proc/breach_strike(turf/T, list/strike_turfs, centre_damage, mob/living/carbon/human/caster)
	if(QDELETED(caster))
		return
	kinetic_impact_sound(T)
	for(var/turf/affected as anything in strike_turfs)
		kinetic_breach(src, affected, caster, (affected == T) ? centre_damage : edge_damage, null, vulnerable_time, caster.zone_selected, 0)
