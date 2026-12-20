/obj/effect/temp_visual/gravity
	icon = 'icons/effects/effects.dmi'
	icon_state = "hierophant_squares"
	name = "gravity magic"
	desc = "Get out of the way!"
	randomdir = FALSE
	duration = 3 SECONDS
	layer = MASSIVE_OBJ_LAYER
	light_outer_range = 2
	light_color = GLOW_COLOR_KINESIS

/obj/effect/temp_visual/kinetic_cross
	icon = 'icons/effects/effects.dmi'
	icon_state = "hierophant_blast"
	name = "kinetic burst"
	desc = "Get out of the way!"
	randomdir = FALSE
	duration = 9
	layer = MASSIVE_OBJ_LAYER
	light_outer_range = 2
	light_color = GLOW_COLOR_KINESIS

/obj/effect/temp_visual/telegraph/kinesis
	color = TELEGRAPH_COLOR_KINESIS
	light_color = TELEGRAPH_COLOR_KINESIS
	duration = 3 SECONDS

/obj/effect/temp_visual/telegraph/kinesis/Initialize(mapload, custom_duration)
	. = ..()
	var/target_alpha = alpha
	alpha = 0
	animate(src, alpha = target_alpha, time = min(4, duration * 0.25))

/obj/effect/temp_visual/telegraph/kinesis/breach
	icon_state = "pull_grey"

/obj/effect/temp_visual/telegraph/kinesis/push
	icon_state = "push_grey"

/proc/kinetic_mode_chant(chant_root, list/mode)
	return list("[chant_root] [mode["chant"]]!")

/proc/kinetic_impact_sound(turf/T, volume = 100)
	playsound(T, 'sound/magic/gravity.ogg', volume, TRUE, soundping = FALSE)
	playsound(T, 'sound/magic/repulse.ogg', volume, TRUE, soundping = FALSE)

/proc/kinetic_structure_damage(turf/T, damage)
	for(var/obj/structure/S in T)
		S.take_damage(damage * SPELL_DAMAGE_INTEGRITY_MODIFIER, BRUTE, "blunt", FALSE)

/proc/kinetic_area_turfs(turf/centre, radius)
	. = list()
	for(var/turf/T as anything in get_visible_area_turfs(centre, radius))
		if(!T.density)
			. += T

/proc/kinetic_tile_blocked(turf/T)
	for(var/obj/structure/S in T)
		if(S.density && !S.climbable)
			return TRUE
	return FALSE

/proc/kinetic_line_turfs(turf/centre, list/dirs, reach)
	. = list()
	if(!centre)
		return
	. += centre
	for(var/dir in dirs)
		var/turf/current = centre
		for(var/i in 1 to reach)
			if(kinetic_tile_blocked(current))
				break
			var/turf/next = get_step(current, dir)
			if(!next || next.density)
				break
			if(ISDIAGONALDIR(dir))
				var/turf/side_a = get_step(current, dir & (NORTH|SOUTH))
				var/turf/side_b = get_step(current, dir & (EAST|WEST))
				if((!side_a || side_a.density) && (!side_b || side_b.density))
					break
			. |= next
			current = next

/proc/kinetic_force_tile(datum/action/cooldown/spell/source, turf/T, mob/living/caster, damage, def_zone, adapt_key)
	if(QDELETED(source) || QDELETED(caster) || !T)
		return
	kinetic_structure_damage(T, damage)
	for(var/mob/living/L in T)
		if(L.stat == DEAD)
			continue
		if(adapt_key)
			var/adapted = L.kinetic_adaptation_left(adapt_key)
			if(adapted)
				L.balloon_alert_to_viewers("<font color='[GLOW_COLOR_KINESIS]'>force adapted ([round(adapted / 10)]s)!</font>")
				continue
		if(L.anti_magic_check())
			L.visible_message(span_warning("The force fades away around [L]!"))
			playsound(get_turf(L), 'sound/magic/magic_nulled.ogg', 100)
			continue
		if(source.spell_guard_check(L, TRUE))
			L.visible_message(span_warning("[L] stands firm against the force!"))
			continue
		if(arcyne_strike(caster, L, null, damage, def_zone || BODY_ZONE_CHEST, BCLASS_BLUNT, \
			spell_name = source.name, damage_type = BRUTE, \
			skip_animation = TRUE, SPELL_STRIKE_SCALING) == ARCYNE_STRIKE_WARDED)
			continue
		new /obj/effect/temp_visual/spell_impact(get_turf(L), source.spell_color, source.spell_impact_intensity)
		if(adapt_key)
			L.mob_timers[adapt_key] = world.time

/proc/kinetic_breach(datum/action/cooldown/spell/source, turf/T, mob/living/caster, damage, intdamage_factor, def_zone, volume = 100)
	if(QDELETED(source) || QDELETED(caster) || !T)
		return
	new /obj/effect/temp_visual/gravity(T)
	if(volume)
		kinetic_impact_sound(T, volume)
	kinetic_structure_damage(T, damage)
	for(var/mob/living/L in T.contents)
		if(L.anti_magic_check())
			L.visible_message(span_warning("The gravity fades away around [L]!"))
			playsound(get_turf(L), 'sound/magic/magic_nulled.ogg', 100)
			continue
		if(source.spell_guard_check(L, TRUE))
			L.visible_message(span_warning("[L] stands firm against the crushing force!"))
			continue

		if(arcyne_strike(caster, L, null, damage, def_zone || pick(BODY_ZONE_HEAD, BODY_ZONE_CHEST), BCLASS_PIERCE, \
			spell_name = "Crushing Force", damage_type = BRUTE, \
			skip_animation = TRUE, \
			intdamage_factor = intdamage_factor, SPELL_STRIKE_SCALING) == ARCYNE_STRIKE_WARDED)
			continue
		to_chat(L, span_userdanger("Gravitational force compresses around me!"))
		new /obj/effect/temp_visual/spell_impact(get_turf(L), source.spell_color, source.spell_impact_intensity)

/mob/living/proc/kinetic_adaptation_left(timer_key = MT_KINETIC_ADAPTATION)
	var/last = mob_timers[timer_key]
	if(!last)
		return 0
	return max(0, last + KINETIC_ADAPTATION_COOLDOWN - world.time)

/proc/kinetic_displace(mob/living/victim, turf/anchor, dist, toward_anchor = FALSE, mob/living/thrower, fallback_dir)
	var/turf/landing = get_turf(victim)
	if(!landing || !anchor || dist <= 0)
		return FALSE
	var/push_dir = get_dir(anchor, landing) || fallback_dir
	var/steps = 0
	for(var/i in 1 to dist)
		var/step_dir = toward_anchor ? get_dir(landing, anchor) : push_dir
		if(!step_dir)
			break
		var/turf/next = get_step(landing, step_dir)
		if(!next || (toward_anchor && next == anchor))
			break
		var/turf/below = GET_TURF_BELOW(next)
		if(below && next.can_zFall(victim, 1, below))
			break
		landing = next
		steps++
	if(!steps)
		return FALSE
	victim.safe_throw_at(landing, steps, 2, thrower, force = MOVE_FORCE_STRONG)
	return TRUE
