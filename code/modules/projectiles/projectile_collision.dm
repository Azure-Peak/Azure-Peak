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
	return abs(closer_angle_difference(Angle, other.Angle)) >= PROJECTILE_COLLISION_MIN_ANGLE

/obj/projectile/proc/collision_power_against(obj/projectile/other)
	. = isnull(collision_power) ? damage : collision_power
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

/proc/projectile_collision_outcome(obj/projectile/first, obj/projectile/second)
	if(GLOB.projectile_collision_opposed[first.collision_element] == second.collision_element)
		return list(null, null, 0)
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

/proc/resolve_projectile_collision(obj/projectile/first, obj/projectile/second)
	var/first_gone = QDELETED(first)
	var/second_gone = QDELETED(second)
	if(first_gone || second_gone)
		if(!first_gone)
			first.end_collision()
		if(!second_gone)
			second.end_collision()
		return
	var/list/outcome = projectile_collision_outcome(first, second)
	var/obj/projectile/winner = outcome[1]
	var/obj/projectile/loser = outcome[2]
	var/remainder = outcome[3]
	var/turf/T = get_turf(first)
	if(first.firer && second.firer)
		log_combat(first.firer, second.firer, "collided spells with", null, "([first.name] vs [second.name]: [winner ? "[winner.name] won, keeping [round(remainder * 100)]%" : "both burst"])")
	if(!winner)
		T?.visible_message(span_danger("[first] and [second] cancel out!"))
		first.collision_burst()
		second.collision_burst()
		return
	loser.collision_burst()
	winner.collision_weaken(remainder)
	winner.end_collision()
