/datum/action/cooldown/spell/fulmination
	button_icon = 'icons/mob/actions/mage_fulgurmancy.dmi'
	name = "Fulmination"
	expose_caster_on_deflect = FALSE
	desc = "Cast down storm on your enemy. Blanket a wide 5x5 area, striking all of it at once for flat damage after a long warning."
	button_icon_state = "thunderstrike"
	sound = 'sound/magic/lightning.ogg'
	spell_color = GLOW_COLOR_LIGHTNING
	glow_intensity = GLOW_INTENSITY_HIGH
	attunement_school = ASPECT_NAME_FULGURMANCY

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_GROUND

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_MAJOR_AOE

	invocations = list("Feri Fulmine Hostem!")
	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	charge_swingdelay_type = SWINGDELAY_PENALTY
	weapon_cast_penalized = TRUE
	charge_time = CHARGETIME_MAJOR
	hold_drain = 1
	charge_slowdown = CHARGING_SLOWDOWN_HEAVY
	charge_sound = 'sound/magic/charging.ogg'
	cooldown_time = 20 SECONDS

	associated_skill = /datum/skill/magic/arcane
	spell_tier = 3
	spell_impact_intensity = SPELL_IMPACT_HIGH

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN

	displayed_damage = SPELL_DMG(80)
	var/ts_damage = SPELL_DMG(80)
	var/ts_radius = 2
	var/ts_telegraph = TELEGRAPH_ULTIMATE

/datum/action/cooldown/spell/fulmination/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	var/turf/centerpoint = get_turf(cast_on)
	if(!centerpoint)
		return FALSE

	var/turf/source_turf = get_turf(H)
	if(centerpoint.z > H.z)
		source_turf = get_step_multiz(source_turf, UP)
	if(centerpoint.z < H.z)
		source_turf = get_step_multiz(source_turf, DOWN)
	if(!(centerpoint in get_hear(cast_range, source_turf)))
		to_chat(H, span_warning("I can't cast where I can't see!"))
		return FALSE

	cast_thunderstrike(centerpoint)
	return TRUE

/datum/action/cooldown/spell/fulmination/get_impact_turfs(atom/center)
	var/turf/epicenter = get_turf(center)
	if(!epicenter)
		return list()
	return get_visible_area_turfs(epicenter, ts_radius)

/datum/action/cooldown/spell/fulmination/proc/cast_thunderstrike(turf/centerpoint)
	for(var/turf/T as anything in get_impact_turfs(centerpoint))
		new /obj/effect/temp_visual/telegraph/thunderstrike/fadein(T, ts_telegraph)
	playsound(centerpoint, 'sound/magic/charging.ogg', 80, TRUE)
	addtimer(CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(thunderstrike_erupt), centerpoint, owner, ts_radius, ts_damage, src, "Thunderstrike", SPELL_DAMAGE_INTEGRITY_MODIFIER), ts_telegraph)

/proc/thunderstrike_erupt(turf/centerpoint, mob/living/caster, radius = 2, damage = 50, datum/action/cooldown/spell/guard_source, spell_name = "Thunderstrike", intdamage_mult = 1)
	if(!centerpoint)
		return
	playsound(centerpoint, 'sound/magic/lightning.ogg', 100, TRUE, 8)
	var/static/list/random_zones = list(BODY_ZONE_HEAD, BODY_ZONE_L_ARM, BODY_ZONE_R_ARM)
	for(var/turf/T as anything in get_visible_area_turfs(centerpoint, radius))
		new /obj/effect/temp_visual/thunderstrike_actual(T)
		T.fire_act(maxlevel = 1)
		for(var/atom/A in T.contents)
			if(!ismob(A))
				A.fire_act()
		for(var/mob/living/L in T.contents)
			if(L.anti_magic_check())
				L.visible_message(span_warning("The lightning fades away around [L]!"))
				playsound(T, 'sound/magic/magic_nulled.ogg', 100)
				continue
			if(guard_source && !QDELETED(guard_source) && guard_source.spell_guard_check(L, TRUE))
				L.visible_message(span_warning("[L] weathers the lightning strike!"))
				continue
			if(!QDELETED(caster) && ishuman(L))
				if(arcyne_strike(caster, L, null, damage, pick(random_zones), \
					BCLASS_BURN, spell_name = spell_name, \
					damage_type = BURN, \
					skip_animation = TRUE, intdamage_mult = intdamage_mult) == ARCYNE_STRIKE_WARDED)
					continue
			else
				L.electrocute_act(SPELL_DMG_VS(L, damage), caster, 1, SHOCK_NOSTUN)
			L.electrocute_act(0, caster, 1, SHOCK_NOSTUN|SHOCK_VISUAL_ONLY)
			new /obj/effect/temp_visual/spell_impact(get_turf(L), GLOW_COLOR_LIGHTNING, SPELL_IMPACT_HIGH)
