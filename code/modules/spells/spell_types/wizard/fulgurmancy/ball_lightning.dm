/datum/action/cooldown/spell/projectile/ball_lightning
	button_icon = 'icons/mob/actions/mage_fulgurmancy.dmi'
	name = "Ball Lightning"
	desc = "Release a slow ball of lightning that stops on the first obstacle or person in its path. It will zap the nearest two people within 1 pace of it, you included, except for the first 2 tiles of travel. When it stops, it will leave a lingering field of lightning that zaps the two nearest, caster included."
	button_icon_state = "ball_lightning"
	sound = 'sound/magic/lightning.ogg'
	spell_color = GLOW_COLOR_LIGHTNING
	glow_intensity = GLOW_INTENSITY_MEDIUM
	attunement_school = ASPECT_NAME_FULGURMANCY

	projectile_type = /obj/projectile/magic/ball_lightning
	cast_range = SPELL_RANGE_PROJECTILE

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_MAJOR_PROJECTILE

	invocations = list("Fulmen!")
	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	weapon_cast_penalized = TRUE
	charge_time = CHARGETIME_MAJOR
	hold_drain = 1
	charge_slowdown = CHARGING_SLOWDOWN_MEDIUM
	charge_swingdelay_type = SWINGDELAY_PENALTY
	charge_sound = 'sound/magic/charging.ogg'
	cooldown_time = 15 SECONDS

	associated_skill = /datum/skill/magic/arcane
	spell_impact_intensity = SPELL_IMPACT_MEDIUM

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN

/datum/action/cooldown/spell/projectile/ball_lightning/get_impact_turfs(atom/center)
	return ball_lightning_impact_turfs(get_turf(owner), get_turf(center), cast_range, projectile_type)

/proc/ball_lightning_impact_turfs(turf/start, turf/aim, reach, obj/projectile/magic/ball_lightning/ball)
	. = list()
	if(!start || !aim || start == aim)
		return
	var/turf/epicenter = get_turf_in_angle(Get_Angle(start, aim), start, reach) || aim
	var/radius = initial(ball.zap_radius)
	for(var/turf/T as anything in getline(start, epicenter))
		if(T == start)
			continue
		. |= T
		for(var/turf/near in range(radius, T))
			. |= near
	for(var/turf/near in range(initial(ball.linger_radius), epicenter))
		. |= near
	for(var/turf/T in .)
		if(T.GetComponent(/datum/component/active_evade))
			. -= T
	. -= start

/obj/effect/temp_visual/telegraph/ball_lightning
	light_color = GLOW_COLOR_LIGHTNING
	light_outer_range = 0

/obj/projectile/magic/ball_lightning
	name = "ball lightning"
	collision_element = PROJECTILE_ELEMENT_LIGHTNING
	collision_bursts = TRUE
	icon = 'icons/obj/projectiles.dmi'
	icon_state = "tesla_projectile"
	nondirectional_sprite = TRUE
	light_color = LIGHT_COLOR_WHITE
	light_outer_range = 4
	damage = SPELL_DMG(50)
	intdamfactor = SPELL_INTDAM(1)
	spell_damage_scaled = TRUE
	range = SPELL_RANGE_PROJECTILE
	damage_type = BURN
	woundclass = BCLASS_BURN
	nodamage = FALSE
	guard_deflectable = TRUE
	expose_caster_on_deflect = TRUE
	speed = 6
	movement_type = UNSTOPPABLE
	flag = "fire"
	var/zap_name = "Ball Lightning"
	var/zap_damage = SPELL_DMG(20)
	var/zap_radius = 1
	var/zap_targets = 2
	var/caster_safe_distance = 2
	var/zap_interval = 1 SECONDS
	var/list/last_zapped = list()
	var/linger_time = 5 SECONDS
	var/linger_interval = 0.5 SECONDS
	var/linger_radius = 2
	var/lingering = FALSE
	var/rebounded = FALSE
	var/turf/wall_stop
	var/list/field
	var/list/field_marks
	var/settle_timer
	var/pulse_timer
	var/expire_timer

/obj/projectile/magic/ball_lightning/Destroy()
	end_linger()
	last_zapped = null
	wall_stop = null
	return ..()

/obj/projectile/magic/ball_lightning/Range()
	if(!rebounded)
		discharge()
	. = ..()
	if(QDELETED(src) || lingering)
		return
	var/turf/next = return_predicted_turf_after_moves(1)
	if(next && next != loc && next.density)
		begin_linger()

/obj/projectile/magic/ball_lightning/on_range()
	if(begin_linger())
		return
	return ..()

/obj/projectile/magic/ball_lightning/pixel_move(trajectory_multiplier, hitscanning = FALSE)
	if(lingering)
		return
	return ..()

/obj/projectile/magic/ball_lightning/Move(atom/newloc, dir = NONE)
	if(lingering)
		return FALSE
	return ..()

/obj/projectile/magic/ball_lightning/proc/begin_linger()
	if(lingering)
		return TRUE
	if(rebounded || !get_turf(src))
		return FALSE
	lingering = TRUE
	paused = TRUE
	settle_timer = addtimer(CALLBACK(src, PROC_REF(settle)), 1, TIMER_STOPPABLE)
	return TRUE

/obj/projectile/magic/ball_lightning/proc/end_linger()
	deltimer(settle_timer)
	deltimer(pulse_timer)
	deltimer(expire_timer)
	settle_timer = null
	pulse_timer = null
	expire_timer = null
	QDEL_LIST(field_marks)
	field = null
	lingering = FALSE

/obj/projectile/magic/ball_lightning/proc/settle()
	settle_timer = null
	if(wall_stop && loc != wall_stop)
		forceMove(wall_stop)
	var/turf/here = get_turf(src)
	if(!here)
		qdel(src)
		return
	field = list()
	field_marks = list()
	for(var/turf/T in get_hear(linger_radius, here))
		if(T.density)
			continue
		field += T
		field_marks += new /obj/effect/temp_visual/telegraph/ball_lightning(T, linger_time)
	expire_timer = QDEL_IN_STOPPABLE(src, linger_time)
	linger_pulse()

/obj/projectile/magic/ball_lightning/proc/linger_pulse()
	if(QDELETED(src) || !lingering)
		return
	for(var/turf/T as anything in field)
		for(var/mob/living/L in T)
			SEND_SIGNAL(L, COMSIG_LIVING_HAZARD_UNDER, field)
	discharge()
	pulse_timer = addtimer(CALLBACK(src, PROC_REF(linger_pulse)), linger_interval, TIMER_STOPPABLE)

/obj/projectile/magic/ball_lightning/on_guard_deflect(mob/living/defender, silent = FALSE)
	var/atom/movable/caster = firer
	var/was_lingering = lingering
	. = ..()
	if(QDELETED(src))
		return
	temporary_unstoppable_movement = FALSE
	expose_caster_on_deflect = !was_lingering
	rebounded = TRUE
	end_linger()
	paused = FALSE
	last_projectile_move = world.time
	time_offset = 0
	permutated = list()
	range = decayedRange
	var/turf/spot = get_turf(src)
	if(was_lingering && trajectory && spot)
		trajectory.initialize_location(spot.x, spot.y, spot.z, 0, 0)
	var/turf/here = get_turf(defender)
	var/turf/there = get_turf(caster)
	if(caster == defender || !here || !there || here == there || here.z != there.z)
		return
	original = caster
	xo = there.x - here.x
	yo = there.y - here.y
	setAngle(Get_Angle(here, there))

/obj/projectile/magic/ball_lightning/proc/discharge()
	var/turf/here = get_turf(src)
	if(!here)
		return
	var/spare_caster = !lingering && (!starting || get_dist(starting, here) <= caster_safe_distance)
	var/list/candidates = list()
	for(var/mob/living/L in shuffle(get_hear(lingering ? linger_radius : zap_radius, here)))
		if(L.stat == DEAD || (spare_caster && L == firer))
			continue
		candidates[L] = get_dist(here, L)
	sortTim(candidates, associative = TRUE)
	var/arcs = 0
	for(var/mob/living/L as anything in candidates)
		if(arcs >= zap_targets)
			break
		arcs++
		var/last = last_zapped[L]
		if(last && world.time < last + zap_interval)
			continue
		last_zapped[L] = world.time
		zap(L)

/obj/projectile/magic/ball_lightning/proc/zap(mob/living/L)
	Beam(L, icon_state = "lightning[rand(1, 12)]", time = 5)
	playsound(get_turf(L), 'sound/magic/lightning.ogg', 40, TRUE)
	if(L.anti_magic_check())
		L.visible_message(span_warning("The arc scatters around [L]!"))
		return
	if(L.has_status_effect(/datum/status_effect/buff/clash) || L.has_status_effect(/datum/status_effect/buff/parry_buffer))
		L.visible_message(span_warning("[L] guards against the arc!"))
		return
	var/mob/living/carbon/human/caster = firer
	if(istype(caster) && ishuman(L))
		if(arcyne_strike(caster, L, null, zap_damage, def_zone || BODY_ZONE_CHEST, BCLASS_BURN, \
			spell_name = zap_name, damage_type = BURN, \
			skip_animation = TRUE, spell_aim = TRUE, SPELL_STRIKE_SCALING) == ARCYNE_STRIKE_WARDED)
			return
	else
		L.electrocute_act(zap_damage, src, 1, SHOCK_NOSTUN)
	L.electrocute_act(0, src, 1, SHOCK_NOSTUN|SHOCK_VISUAL_ONLY)
	new /obj/effect/temp_visual/spell_impact(get_turf(L), spell_impact_color || light_color || "#FFFFFF", SPELL_IMPACT_LOW)

/obj/projectile/magic/ball_lightning/on_hit(target, blocked = FALSE)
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
		if(blocked < 100)
			L.electrocute_act(1, src, 1, SHOCK_NOSTUN)
		if(begin_linger())
			return . || BULLET_ACT_HIT
		qdel(src)
		return . || BULLET_ACT_HIT
	if(isturf(target))
		var/turf/T = target
		T.fire_act(maxlevel = 1)
		var/turf/open_side = get_turf(src)
		if(open_side && !open_side.density && begin_linger())
			wall_stop = open_side
			return . || BULLET_ACT_HIT
	else if(isatom(target))
		var/atom/A = target
		A.fire_act()
		if(begin_linger())
			return . || BULLET_ACT_HIT
	qdel(src)
	return . || BULLET_ACT_HIT

/obj/projectile/magic/ball_lightning/collision_detonate()
	return begin_linger()
