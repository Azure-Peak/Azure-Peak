#define FROST_BOLT_DAMAGE 40 // Making it slightly weaker than spitfire due to powerful rider effect
#define FROST_BOLT_ARC_DAMAGE 30

/obj/projectile/magic/frostbolt
	name = "frost bolt"
	collision_element = PROJECTILE_ELEMENT_FROST
	expose_caster_on_deflect = TRUE
	icon_state = "ice_2"
	damage = SPELL_DMG(FROST_BOLT_DAMAGE)
	intdamfactor = SPELL_INTDAM(1)
	spell_damage_scaled = TRUE
	damage_type = BURN
	woundclass = BCLASS_BURN
	flag = "fire"
	range = SPELL_RANGE_PROJECTILE
	speed = MAGE_PROJ_FAST
	nodamage = FALSE

/obj/projectile/magic/frostbolt/arc
	name = "arced frost bolt"
	damage = SPELL_DMG(FROST_BOLT_ARC_DAMAGE)
	arcshot = TRUE

/obj/projectile/magic/frostbolt/on_hit(target, blocked = FALSE)
	. = ..()
	if(ismob(target))
		var/mob/M = target
		if(M.anti_magic_check())
			visible_message(span_warning("[src] fizzles on contact with \the [target]!"))
			playsound(get_turf(target), 'sound/magic/magic_nulled.ogg', 100)
			qdel(src)
			return BULLET_ACT_BLOCK
		if(isliving(target))
			var/mob/living/L = target
			if(out_of_effective_range())
				return
			if(blocked >= 100)
				return
			if(L.on_fire)
				L.adjust_fire_stacks(-1)
				L.visible_message(span_warning("The frost dampens the flames on [L]!"))
			apply_frost_stack(L)
			playsound(get_turf(L), pick('sound/combat/fracture/fracturedry (1).ogg', 'sound/combat/fracture/fracturedry (2).ogg', 'sound/combat/fracture/fracturedry (3).ogg'), 80, TRUE)
			new /obj/effect/temp_visual/snap_freeze(get_turf(L))
	else
		if(isobj(target))
			var/obj/O = target
			O.extinguish()
		var/turf/target_turf = get_turf(target)
		target_turf.quench()
	qdel(src)

#undef FROST_BOLT_DAMAGE
#undef FROST_BOLT_ARC_DAMAGE
