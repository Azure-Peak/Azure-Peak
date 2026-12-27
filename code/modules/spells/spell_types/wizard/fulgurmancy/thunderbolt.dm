/datum/action/cooldown/spell/projectile/thunderbolt
	button_icon = 'icons/mob/actions/mage_fulgurmancy.dmi'
	name = "Thunderbolt"
	desc = "Hurl a fast bolt of lightning that pierces up to three targets in a line, searing everyone it hits. It will not lose any damage from piercing a target. In Heaven's Strike mode, call down a bolt on a spot you can see after a brief warning instead, striking the aimed body part."
	button_icon_state = "thunderbolt"
	sound = 'sound/magic/lightning.ogg'
	spell_color = GLOW_COLOR_LIGHTNING
	glow_intensity = GLOW_INTENSITY_LOW

	projectile_type = /obj/projectile/magic/thunderbolt
	cast_range = SPELL_RANGE_PROJECTILE

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_MINOR_PROJECTILE

	invocations = list("Fulgur!")
	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	weapon_cast_penalized = TRUE
	charge_time = CHARGETIME_POKE
	hold_drain = 1
	charge_slowdown = CHARGING_SLOWDOWN_SMALL
	charge_swingdelay_type = SWINGDELAY_NORMAL
	charge_sound = 'sound/magic/charging.ogg'
	cooldown_time = SPELL_COOLDOWN_POKE
	attunement_school = ASPECT_NAME_FULGURMANCY

	associated_skill = /datum/skill/magic/arcane
	spell_impact_intensity = SPELL_IMPACT_LOW

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN

	modes = list(
		list("name" = "Thunderbolt", "tag" = "BOLT", "icon" = "thunderbolt", "invocation" = "Fulgur!"),
		list("name" = "Heaven's Strike", "tag" = "SMITE", "icon" = "heavens_strike", "invocation" = "Caelum Feri!", "ground" = TRUE),
	)
	var/strike_range = SPELL_RANGE_GROUND
	var/strike_delay = TELEGRAPH_SKILLSHOT
	var/strike_damage = SPELL_DMG(65)

/datum/action/cooldown/spell/projectile/thunderbolt/apply_mode()
	..()
	var/ground = modes[current_mode]["ground"]
	cast_range = ground ? strike_range : initial(cast_range)
	impact_radius = ground ? 0 : null
	displayed_damage = ground ? strike_damage : 0

/datum/action/cooldown/spell/projectile/thunderbolt/get_impact_turfs(atom/center)
	. = list()
	var/turf/start = get_turf(owner)
	var/turf/epicenter = get_turf(center)
	if(!start || !epicenter)
		return
	if(modes[current_mode]["ground"])
		return list(epicenter)
	if(start == epicenter)
		return
	epicenter = get_turf_in_angle(Get_Angle(start, epicenter), start, cast_range) || epicenter
	. = getline(start, epicenter)
	. -= start

/datum/action/cooldown/spell/projectile/thunderbolt/cast(atom/cast_on)
	if(modes[current_mode]["ground"])
		var/turf/target_turf = get_turf(cast_on)
		if(!target_turf || !(target_turf in get_hear(cast_range, get_turf(owner))))
			to_chat(owner, span_warning("I can't cast where I can't see!"))
			return FALSE
	return ..()

/datum/action/cooldown/spell/projectile/thunderbolt/fire_projectile(atom/target)
	if(!modes[current_mode]["ground"])
		return ..()
	var/turf/target_turf = get_turf(target)
	if(!target_turf)
		return FALSE
	new /obj/effect/temp_visual/telegraph/thunderstrike(target_turf, strike_delay)
	addtimer(CALLBACK(src, PROC_REF(heavens_strike), target_turf), strike_delay)
	return TRUE

/datum/action/cooldown/spell/projectile/thunderbolt/proc/heavens_strike(turf/T)
	if(QDELETED(src) || QDELETED(T))
		return
	new /obj/effect/temp_visual/thunderstrike_actual(T)
	playsound(T, 'sound/magic/lightning.ogg', 80)
	T.fire_act(maxlevel = 1)
	for(var/atom/A in T.contents)
		if(!ismob(A))
			A.fire_act()
	var/mob/living/caster = owner
	var/target_zone = caster?.zone_selected || pick(BODY_ZONE_HEAD, BODY_ZONE_L_ARM, BODY_ZONE_R_ARM)
	for(var/mob/living/L in T.contents)
		if(L.anti_magic_check())
			L.visible_message(span_warning("The lightning fades away around [L]!"))
			playsound(T, 'sound/magic/magic_nulled.ogg', 100)
			continue
		if(spell_guard_check(L, TRUE))
			L.visible_message(span_warning("[L] weathers the lightning strike!"))
			continue
		if(!QDELETED(caster) && ishuman(L))
			if(arcyne_strike(caster, L, null, strike_damage, target_zone, \
				BCLASS_BURN, spell_name = "Heaven's Strike", \
				damage_type = BURN, \
				skip_animation = TRUE, spell_aim = TRUE, SPELL_STRIKE_SCALING) == ARCYNE_STRIKE_WARDED)
				continue
		else
			L.electrocute_act(SPELL_DMG_VS(L, strike_damage), src, 1, SHOCK_NOSTUN)
		L.electrocute_act(0, src, 1, SHOCK_NOSTUN|SHOCK_VISUAL_ONLY)
		new /obj/effect/temp_visual/spell_impact(get_turf(L), spell_color, SPELL_IMPACT_MEDIUM)

/obj/projectile/magic/thunderbolt
	name = "thunderbolt"
	collision_element = PROJECTILE_ELEMENT_LIGHTNING
	icon = 'icons/obj/projectiles.dmi'
	icon_state = "heavylaser"
	light_color = GLOW_COLOR_LIGHTNING
	light_outer_range = 3
	damage = SPELL_DMG(55)
	intdamfactor = SPELL_INTDAM(1)
	spell_damage_scaled = TRUE
	range = SPELL_RANGE_PROJECTILE
	max_range = MAGE_LONG_PROJ_RANGE
	damage_type = BURN
	woundclass = BCLASS_BURN
	nodamage = FALSE
	guard_deflectable = TRUE
	expose_caster_on_deflect = TRUE
	speed = 0.8
	movement_type = UNSTOPPABLE
	flag = "fire"
	var/hits = 0
	var/max_hits = 3

/obj/projectile/magic/thunderbolt/Initialize(mapload)
	. = ..()
	color = list(0.374, 0.314, 0.135, 0.734, 0.616, 0.264, 0.143, 0.12, 0.051)

/obj/projectile/magic/thunderbolt/on_hit(target, blocked = FALSE)
	if(ismob(target))
		var/mob/M = target
		if(M.anti_magic_check())
			visible_message(span_warning("[src] fizzles on contact with [target]!"))
			playsound(get_turf(target), 'sound/magic/magic_nulled.ogg', 100)
			qdel(src)
			return BULLET_ACT_BLOCK
	. = ..()
	if(isliving(target))
		var/mob/living/L = target
		if(!out_of_effective_range() && blocked < 100)
			L.electrocute_act(1, src, 1, SHOCK_NOSTUN)
		hits++
		if(hits >= max_hits)
			qdel(src)
			return . || BULLET_ACT_HIT
		return BULLET_ACT_FORCE_PIERCE
	if(isturf(target))
		var/turf/T = target
		T.fire_act(maxlevel = 1)
	else if(isatom(target))
		var/atom/A = target
		A.fire_act()
	qdel(src)
	return . || BULLET_ACT_HIT
