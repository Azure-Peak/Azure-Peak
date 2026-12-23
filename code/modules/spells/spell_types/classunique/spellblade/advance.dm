/datum/action/cooldown/spell/advance
	source_aspect = /datum/magic_aspect/pseudo/spellblade
	name = "Advance!"
	desc = "Leap up to 4 tiles onto the aimed tile, striking anyone on it, and then slash a 3x1 area in front of you. \
		At 3+ momentum: consumes 3 to double damage. \
		Strikes your aimed bodypart. Can be deflected by Defend stance."
	button_icon = 'icons/mob/actions/classuniquespells/spellblade.dmi'
	button_icon_state = "advance"
	sound = 'sound/combat/wooshes/bladed/wooshsmall (1).ogg'
	spell_color = GLOW_COLOR_ARCANE
	glow_intensity = GLOW_INTENSITY_MEDIUM

	cast_range = 15

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_SB_MOBILITY

	invocations = list()
	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	weapon_cast_penalized = FALSE
	charge_time = CHARGETIME_POKE
	hold_drain = 0
	charge_slowdown = CHARGING_SLOWDOWN_NONE
	charge_sound = 'sound/magic/charging.ogg'
	cooldown_time = 15 SECONDS

	associated_skill = /datum/skill/magic/arcane
	spell_tier = 2
	spell_impact_intensity = SPELL_IMPACT_LOW
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

	var/leap_range = 4
	var/base_damage = 30
	var/landing_damage = 40
	var/empowered_mult = 2
	var/momentum_cost = 3
	var/step_delay = 1
	var/slash_delay = TELEGRAPH_SKILLSHOT

/datum/action/cooldown/spell/advance/momentum_empower_threshold()
	return momentum_cost

/datum/action/cooldown/spell/advance/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	var/obj/item/held_weapon = arcyne_get_weapon(H)
	if(!held_weapon)
		to_chat(H, span_warning("I need my bound weapon in hand!"))
		return FALSE

	H.say("Procede!", forced = "spell", language = /datum/language/common)

	var/turf/start = get_turf(H)
	var/turf/aim = get_aim_turf(start, cast_on)
	var/def_zone = H.zone_selected || BODY_ZONE_CHEST

	var/first_dir = next_leap_dir(start, start, aim)
	if(!first_dir || !can_leap_into(get_step(start, first_dir)))
		to_chat(H, span_warning("There's no room to leap!"))
		return FALSE

	var/empowered = FALSE
	var/datum/status_effect/buff/arcyne_momentum/M = H.has_status_effect(/datum/status_effect/buff/arcyne_momentum)
	if(M && M.stacks >= momentum_cost)
		M.consume_stacks(momentum_cost)
		empowered = TRUE
		to_chat(H, span_notice("[momentum_cost] momentum released - empowered advance!"))

	var/damage = empowered ? (base_damage * empowered_mult) : base_damage
	var/impact_damage = empowered ? (landing_damage * empowered_mult) : landing_damage

	var/list/landing_mark = list()
	var/list/plan = simulate_leap(start, aim)
	var/turf/predicted = plan[1]
	if(predicted != start)
		telegraph_apply(landing_mark, list(predicted), /obj/effect/temp_visual/telegraph/arcyne)

	if(H.buckled)
		H.buckled.unbuckle_mob(H, TRUE)

	H.visible_message(
		span_warning("[H] lowers [H.p_their()] [held_weapon.name] and leaps forward!"),
		span_notice("I advance!"))
	playsound(start, pick('sound/combat/wooshes/bladed/wooshsmall (1).ogg', 'sound/combat/wooshes/bladed/wooshsmall (2).ogg'), 60, TRUE)

	// Leap phase - pass through mobs with jump arc animation
	var/old_pass = H.pass_flags
	var/datum/thrownthing/leap = new(H, thrower = H)
	H.pass_flags |= PASSMOB
	H.throwing = leap
	var/prev_pixel_z = H.pixel_z

	animate(H, pixel_z = prev_pixel_z + 18, time = 1, easing = EASE_OUT)

	var/steps_taken = 0
	var/last_dir = first_dir
	for(var/i in 1 to leap_range)
		if(H.stat != CONSCIOUS || H.IsParalyzed() || H.IsStun() || QDELETED(H))
			break
		var/turf/before = get_turf(H)
		var/step_dir = next_leap_dir(before, start, aim)
		if(!step_dir)
			break
		if(i > 1)
			sleep(step_delay)
		var/completed = leap_step(H, step_dir)
		if(get_turf(H) != before) // a blocked diagonal can still leave us on the corner tile
			steps_taken++
			last_dir = step_dir
		if(!completed)
			break

	// Slam down - fast drop with impact tilt
	var/land_angle = pick(-20, -15, 15, 20)
	var/matrix/prev_transform = matrix(H.transform)
	animate(H, pixel_z = prev_pixel_z, transform = turn(prev_transform, land_angle), time = 1, easing = EASE_IN)
	animate(transform = prev_transform, time = 2)

	H.pass_flags = old_pass
	qdel(leap)
	telegraph_clear(landing_mark)

	var/turf/landing = get_turf(H)
	if(landing?.zFall(H))
		return TRUE

	if(steps_taken == 0)
		to_chat(H, span_warning("My leap is blocked!"))
		return TRUE

	var/hit_count = 0
	var/deflected = FALSE
	var/list/struck = list()
	new /obj/effect/temp_visual/kinetic_blast(landing)
	for(var/mob/living/victim in landing)
		if(victim == H || victim.stat == DEAD)
			continue
		if(spell_guard_check(victim, FALSE, H, punish_caster = deflected ? FALSE : null))
			deflected = TRUE
			continue
		arcyne_strike(H, victim, held_weapon, impact_damage, def_zone, BCLASS_STAB, spell_name = "Advance!", skip_animation = TRUE)
		struck += victim
		hit_count++

	var/slash_dir = last_dir
	H.setDir(slash_dir)
	var/list/slash_turfs = get_slash_turfs(landing, slash_dir)
	var/list/indicator = list()
	telegraph_apply(indicator, slash_turfs, /obj/effect/temp_visual/telegraph/arcyne)
	H.changeNext_move(slash_delay)
	H.Immobilize(slash_delay, ignore_canstun = TRUE)
	sleep(slash_delay)
	telegraph_clear(indicator)
	if(QDELETED(H))
		return TRUE
	H.SetImmobilized(0, ignore_canstun = TRUE)
	if(H.stat != CONSCIOUS || H.IsParalyzed() || H.IsStun())
		return TRUE
	var/turf/slash_center = get_step(landing, slash_dir)
	if(slash_center)
		H.do_attack_animation(slash_center, ATTACK_EFFECT_SLASH, held_weapon, item_animation_override = ATTACK_ANIMATION_SWIPE, used_intent = H.a_intent)
	for(var/turf/T in slash_turfs)
		var/obj/effect/temp_visual/special_intent/fx = new(T, 0.5 SECONDS)
		fx.icon = 'icons/effects/effects.dmi'
		fx.icon_state = "sweep_fx"
	playsound(landing, pick('sound/combat/hits/bladed/largeslash (1).ogg', 'sound/combat/hits/bladed/largeslash (2).ogg', 'sound/combat/hits/bladed/largeslash (3).ogg'), 70, TRUE)

	for(var/turf/T in slash_turfs)
		for(var/mob/living/victim in T)
			if(victim == H || victim.stat == DEAD || (victim in struck))
				continue
			if(spell_guard_check(victim, FALSE, H, punish_caster = deflected ? FALSE : null))
				deflected = TRUE
				continue
			arcyne_strike(H, victim, held_weapon, damage, def_zone, BCLASS_CUT, spell_name = "Advance!", skip_animation = TRUE)
			struck += victim
			hit_count++

	if(!hit_count)
		H.visible_message(span_notice("[H] lands with a slash at the air."))
	else
		H.visible_message(span_danger("[H] lands and sweeps [H.p_their()] [held_weapon.name] in a wide arc!"))

	log_combat(H, null, "used Advance! ([hit_count] hits)")
	return TRUE

/datum/action/cooldown/spell/advance/proc/can_leap_into(turf/T)
	if(!T || T.density || T.GetComponent(/datum/component/active_evade))
		return FALSE
	for(var/obj/structure/S in T.contents)
		if(S.density && !S.climbable)
			return FALSE
	return TRUE

/datum/action/cooldown/spell/advance/proc/leap_step(mob/living/carbon/human/H, dir)
	var/turf/current = get_turf(H)
	var/turf/destination = get_step(current, dir)
	if(!can_leap_into(destination))
		return FALSE
	if(!(dir & (dir - 1)))
		return step(H, dir)

	var/vertical = dir & (NORTH|SOUTH)
	var/horizontal = dir & (EAST|WEST)
	for(var/list/halves in list(list(vertical, horizontal), list(horizontal, vertical)))
		if(!can_leap_into(get_step(current, halves[1])))
			continue
		if(!step(H, halves[1]))
			continue
		step(H, halves[2])
		return get_turf(H) == destination
	return FALSE

/datum/action/cooldown/spell/advance/proc/get_aim_turf(turf/start, atom/aimed)
	var/turf/aim = get_turf(aimed)
	if(aim && aim != start)
		return aim
	return get_ranged_target_turf(start, owner.dir, leap_range)

/datum/action/cooldown/spell/advance/proc/next_leap_dir(turf/current, turf/start, turf/aim)
	if(!current || !aim || current == aim)
		return 0
	var/step_dir = get_dir(current, aim)
	var/turf/next = get_step(current, step_dir)
	if(!next || get_dist_euclidian(start, next) > leap_range + 0.5)
		return 0
	return step_dir

/datum/action/cooldown/spell/advance/get_impact_turfs(atom/center)
	. = list()
	var/turf/start = get_turf(owner)
	if(!start)
		return
	var/turf/aim = get_aim_turf(start, center)
	if(!aim)
		return
	var/list/plan = simulate_leap(start, aim)
	var/turf/landing = plan[1]
	if(landing == start)
		return
	. += landing
	. += get_slash_turfs(landing, plan[2])

/datum/action/cooldown/spell/advance/proc/simulate_leap(turf/start, turf/aim)
	var/turf/landing = start
	var/last_dir = 0
	for(var/i in 1 to leap_range)
		var/step_dir = next_leap_dir(landing, start, aim)
		if(!step_dir)
			break
		var/turf/next = get_step(landing, step_dir)
		if(!can_leap_into(next))
			break
		if((step_dir & (step_dir - 1)) && !can_leap_into(get_step(landing, step_dir & (NORTH|SOUTH))) && !can_leap_into(get_step(landing, step_dir & (EAST|WEST))))
			break
		landing = next
		last_dir = step_dir
	return list(landing, last_dir)

/datum/action/cooldown/spell/advance/proc/get_slash_turfs(turf/landing, facing)
	. = list()
	if(!landing || !facing)
		return
	for(var/slash_dir in list(turn(facing, 45), facing, turn(facing, -45)))
		var/turf/T = get_step(landing, slash_dir)
		if(T && !T.density)
			. += T
