/obj/projectile/magic/lightning
	name = "bolt of lightning"
	tracer_type = /obj/effect/projectile/tracer/stun
	muzzle_type = null
	impact_type = null
	hitscan = TRUE
	movement_type = UNSTOPPABLE
	guard_deflectable = TRUE
	expose_caster_on_deflect = TRUE
	light_color = LIGHT_COLOR_WHITE
	damage = SPELL_DMG(60)
	intdamfactor = SPELL_INTDAM(1)
	spell_damage_scaled = TRUE
	damage_type = BURN
	nodamage = FALSE
	speed = 0.3
	flag = "fire"
	light_outer_range = 7
	var/pierces = FALSE
	var/struck_first = FALSE

/obj/projectile/magic/lightning/piercing
	range = SPELL_RANGE_PROJECTILE
	pierces = TRUE

/obj/projectile/magic/lightning/on_hit(target, blocked = FALSE)
	. = ..()
	if(ismob(target))
		var/mob/M = target
		if(M.anti_magic_check())
			visible_message(span_warning("[src] fizzles on contact with [target]!"))
			playsound(get_turf(target), 'sound/magic/magic_nulled.ogg', 100)
			qdel(src)
			return BULLET_ACT_BLOCK
		if(isliving(target))
			var/mob/living/L = target
			var/first = !struck_first
			struck_first = TRUE
			if(first && !out_of_effective_range() && blocked < 100)
				L.lightning_shock(src)
			if(pierces)
				return BULLET_ACT_FORCE_PIERCE
			if(out_of_effective_range())
				return
	else if(isturf(target))
		var/turf/T = target
		T.fire_act(maxlevel = 1)
	else if(isatom(target))
		var/atom/A = target
		A.fire_act()
	qdel(src)
