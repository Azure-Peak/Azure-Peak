GLOBAL_LIST_INIT(projectile_collision_counters, list(
	PROJECTILE_ELEMENT_EARTH = list(PROJECTILE_ELEMENT_LIGHTNING),
	PROJECTILE_ELEMENT_LIGHTNING = list(PROJECTILE_ELEMENT_IRON),
	PROJECTILE_ELEMENT_IRON = list(PROJECTILE_ELEMENT_EARTH),
	PROJECTILE_ELEMENT_FIRE = list(PROJECTILE_ELEMENT_FROST),
	PROJECTILE_ELEMENT_WATER = list(PROJECTILE_ELEMENT_FIRE)
	))

GLOBAL_LIST_INIT(projectile_collision_opposed, list(
	PROJECTILE_ELEMENT_HOLY = PROJECTILE_ELEMENT_PROFANE,
	PROJECTILE_ELEMENT_PROFANE = PROJECTILE_ELEMENT_HOLY
	))

/obj/projectile
	var/collision_element
	var/collision_power
	var/collision_bursts = FALSE
	var/colliding = FALSE
	var/datum/weakref/last_collision

/obj/projectile/proc/can_collide_with(obj/projectile/other)
	if(!collision_element || !other.collision_element)
		return FALSE
	if(QDELETED(src) || QDELETED(other) || !isturf(loc) || loc != other.loc)
		return FALSE
	if(!fired || !other.fired || paused || other.paused || colliding || other.colliding)
		return FALSE
	if(hitscan || other.hitscan || arcshot || other.arcshot)
		return FALSE
	if(firer && firer == other.firer)
		return FALSE
	if(last_collision?.resolve() == other || other.last_collision?.resolve() == src)
		return FALSE
	return abs(closer_angle_difference(Angle, other.Angle)) >= PROJECTILE_COLLISION_MIN_ANGLE

/obj/projectile/proc/collision_base_power()
	return isnull(collision_power) ? damage : collision_power

/obj/projectile/proc/collision_power_against(obj/projectile/other)
	. = collision_base_power()
	var/list/beats = GLOB.projectile_collision_counters[collision_element]
	if(beats && (other.collision_element in beats))
		. *= PROJECTILE_COLLISION_COUNTER_MULT

/obj/projectile/proc/collision_color()
	if(istext(color))
		return color
	return light_color || "#FFFFFF"

/obj/projectile/magic/collision_color()
	return spell_impact_color || ..()

/obj/projectile/proc/begin_collision(obj/projectile/other)
	colliding = TRUE
	other.colliding = TRUE
	paused = TRUE
	other.paused = TRUE
	var/turf/T = get_turf(src)
	new /obj/effect/temp_visual/spell_impact(T, collision_color(), SPELL_IMPACT_HIGH)
	new /obj/effect/temp_visual/spell_impact(T, other.collision_color(), SPELL_IMPACT_HIGH)
	playsound(T, pick('sound/combat/parry/shield/magicshield (1).ogg', 'sound/combat/parry/shield/magicshield (2).ogg', 'sound/combat/parry/shield/magicshield (3).ogg'), 100, TRUE)
	do_sparks(clamp(round((collision_base_power() + other.collision_base_power()) / PROJECTILE_COLLISION_SPARK_POWER), 2, 6), FALSE, T)
	collision_shudder()
	other.collision_shudder()
	addtimer(CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(resolve_projectile_collision), src, other), PROJECTILE_COLLISION_STRUGGLE)

/obj/projectile/proc/collision_shudder()
	if(trajectory)
		pixel_x = trajectory.return_px()
		pixel_y = trajectory.return_py()
	var/base_x = pixel_x
	var/base_y = pixel_y
	animate(src, pixel_x = base_x + round(sin(Angle) * 4), pixel_y = base_y + round(cos(Angle) * 4), time = 1, loop = 2, flags = ANIMATION_END_NOW)
	animate(pixel_x = base_x, pixel_y = base_y, time = 0.5)

/obj/projectile/proc/end_collision()
	colliding = FALSE
	paused = FALSE
	last_projectile_move = world.time
	time_offset = 0

/obj/projectile/proc/collision_deflect(turn, obj/projectile/other)
	last_collision = WEAKREF(other)
	setAngle(SIMPLIFY_DEGREES(Angle + turn))
	original = get_turf_in_angle(Angle, get_turf(src), max(range, 1))
	end_collision()

/obj/projectile/proc/collision_burst()
	if(!collision_bursts)
		new /obj/effect/temp_visual/spell_impact(get_turf(src), collision_color(), SPELL_IMPACT_MEDIUM)
	else if(collision_detonate())
		colliding = FALSE
		return
	if(!QDELETED(src))
		qdel(src)

/obj/projectile/proc/collision_detonate()
	on_hit(get_turf(src))
	return FALSE

/obj/projectile/proc/collision_weaken(fraction)
	damage = round(damage * fraction)
	if(!isnull(collision_power))
		collision_power = round(collision_power * fraction)

/obj/projectile/proc/collision_signature(turf/center)
	switch(collision_element)
		if(PROJECTILE_ELEMENT_FIRE)
			for(var/turf/T as anything in RANGE_TURFS(1, center))
				new /obj/effect/temp_visual/fire(T)
				T.fire_act(maxlevel = 1)
				for(var/obj/O in T)
					O.fire_act()
		if(PROJECTILE_ELEMENT_FROST)
			for(var/turf/T as anything in RANGE_TURFS(1, center))
				new /obj/effect/temp_visual/snap_freeze(T)
				projectile_collision_douse(T)
				for(var/mob/living/L in T)
					if(L.stat != DEAD && !L.anti_magic_check())
						apply_frost_stack(L, 1)
		if(PROJECTILE_ELEMENT_WATER)
			new /obj/effect/temp_visual/small_smoke(center)
			for(var/turf/T as anything in RANGE_TURFS(1, center))
				projectile_collision_douse(T)
		if(PROJECTILE_ELEMENT_LIGHTNING)
			collision_arcs(center)
		if(PROJECTILE_ELEMENT_EARTH)
			collision_fragments(center, /obj/projectile/magic/gravel_blast, "gravel fragment")
		if(PROJECTILE_ELEMENT_IRON)
			collision_fragments(center, /obj/projectile/energy/stygian, "iron shard")
		if(PROJECTILE_ELEMENT_ARCYNE)
			for(var/mob/living/L in range(1, center))
				if(L.stat == DEAD || L.anti_magic_check())
					continue
				var/push_dir = get_dir(center, L)
				if(!push_dir)
					push_dir = pick(GLOB.cardinals)
				L.safe_throw_at(get_ranged_target_turf(L, push_dir, 1), 1, 1, ismob(firer) ? firer : null, force = MOVE_FORCE_STRONG)
		if(PROJECTILE_ELEMENT_HOLY, PROJECTILE_ELEMENT_PROFANE)
			new /obj/effect/temp_visual/spell_impact(center, collision_color(), SPELL_IMPACT_HIGH)

/proc/projectile_collision_douse(turf/T)
	T.quench()
	for(var/atom/movable/A as anything in T)
		if(istype(A, /obj/machinery/light/rogue))
			var/obj/machinery/light/rogue/light = A
			if(light.on)
				light.extinguish()
		else if(isobj(A))
			var/obj/O = A
			if((O.resistance_flags & ON_FIRE) && O.extinguishable)
				O.extinguish()
		else if(isliving(A))
			var/mob/living/M = A
			if(M.fire_stacks > 0)
				M.adjust_fire_stacks(-10)
				if(M.fire_stacks <= 0)
					M.extinguish_mob()

/obj/projectile/proc/collision_arcs(turf/center)
	var/list/candidates = list()
	for(var/mob/living/L in shuffle(get_hear(3, center)))
		if(L.stat == DEAD)
			continue
		candidates[L] = get_dist(center, L)
	sortTim(candidates, associative = TRUE)
	var/mob/living/carbon/human/caster = firer
	var/arcs = 0
	for(var/mob/living/L as anything in candidates)
		if(arcs >= 2)
			break
		arcs++
		center.Beam(L, icon_state = "lightning[rand(1, 12)]", time = 5)
		playsound(get_turf(L), 'sound/magic/lightning.ogg', 40, TRUE)
		if(L.anti_magic_check())
			continue
		if(L.has_status_effect(/datum/status_effect/buff/clash) || L.has_status_effect(/datum/status_effect/buff/parry_buffer))
			continue
		if(istype(caster) && !QDELETED(caster) && ishuman(L))
			if(arcyne_strike(caster, L, null, PROJECTILE_COLLISION_EFFECT_DAMAGE, def_zone || BODY_ZONE_CHEST, BCLASS_BURN, \
				spell_name = name, damage_type = BURN, \
				skip_animation = TRUE, spell_aim = TRUE, SPELL_STRIKE_SCALING) == ARCYNE_STRIKE_WARDED)
				continue
		else
			L.electrocute_act(PROJECTILE_COLLISION_EFFECT_DAMAGE, src, 1, SHOCK_NOSTUN)
		L.electrocute_act(0, src, 1, SHOCK_NOSTUN|SHOCK_VISUAL_ONLY)
		new /obj/effect/temp_visual/spell_impact(get_turf(L), collision_color(), SPELL_IMPACT_LOW)

/obj/projectile/proc/collision_fragments(turf/center, fragment_type, fragment_name)
	var/base_angle = rand(0, 359)
	for(var/i in 0 to 3)
		var/obj/projectile/frag = new fragment_type(center)
		frag.damage = PROJECTILE_COLLISION_EFFECT_DAMAGE
		frag.range = 3
		frag.ricochets_max = 0
		frag.ricochet_chance = 0
		frag.firer = firer
		frag.name = fragment_name
		frag.fire(SIMPLIFY_DEGREES(base_angle + i * 90))

/proc/projectile_collision_outcome(obj/projectile/first, obj/projectile/second)
	var/first_power = first.collision_power_against(second)
	var/second_power = second.collision_power_against(first)
	var/winning_power = max(first_power, second_power)
	if(winning_power <= 0)
		return list(null, null, 0)
	var/remainder = (winning_power - min(first_power, second_power)) / winning_power
	if(remainder < PROJECTILE_COLLISION_MIN_REMAINDER)
		return list(null, null, 0)
	if(first_power >= second_power)
		return list(first, second, remainder)
	return list(second, first, remainder)

/proc/projectile_collision_effects_ready(turf/center, combined_power)
	if(!center || combined_power < PROJECTILE_COLLISION_EFFECT_POWER)
		return FALSE
	if(TIMER_COOLDOWN_RUNNING(center, COOLDOWN_PROJECTILE_COLLISION))
		return FALSE
	TIMER_COOLDOWN_START(center, COOLDOWN_PROJECTILE_COLLISION, PROJECTILE_COLLISION_EFFECT_COOLDOWN)
	return TRUE

/proc/log_projectile_collision(obj/projectile/first, obj/projectile/second, result)
	if(first.firer && second.firer)
		log_combat(first.firer, second.firer, "collided spells with", null, "([first.name] vs [second.name]: [result])")

/proc/resolve_projectile_collision(obj/projectile/first, obj/projectile/second)
	var/first_gone = QDELETED(first)
	var/second_gone = QDELETED(second)
	if(first_gone || second_gone)
		if(!first_gone)
			first.end_collision()
		if(!second_gone)
			second.end_collision()
		return
	var/turf/center = get_turf(first)
	if(GLOB.projectile_collision_opposed[first.collision_element] == second.collision_element)
		log_projectile_collision(first, second, "both burst")
		first.collision_signature(center)
		second.collision_signature(center)
		first.collision_burst()
		second.collision_burst()
		return
	var/list/outcome = projectile_collision_outcome(first, second)
	var/obj/projectile/winner = outcome[1]
	var/obj/projectile/loser = outcome[2]
	var/remainder = outcome[3]
	if(!winner)
		log_projectile_collision(first, second, "both deflected")
		var/turn = pick(90, -90)
		first.collision_deflect(turn, second)
		second.collision_deflect(turn, first)
		return
	log_projectile_collision(first, second, "[winner.name] won, keeping [round(remainder * 100)]%")
	if(!loser.collision_bursts && projectile_collision_effects_ready(center, first.collision_base_power() + second.collision_base_power()))
		loser.collision_signature(center)
	loser.collision_burst()
	winner.collision_weaken(remainder)
	winner.end_collision()
