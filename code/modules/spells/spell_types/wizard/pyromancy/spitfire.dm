#define SPITFIRE_DAMAGE 50
/datum/action/cooldown/spell/projectile/spitfire
	button_icon = 'icons/mob/actions/mage_pyromancy.dmi'
	name = "Spitfire"
	desc = "Shoot out a low-powered ball of fire that ignites a target with a small amount of fire on impact. \
	In Ultio mode, snap your fingers to ignite a spot you can see after a brief warning instead, for more damage and two scorched at a shorter range.\n\
	Fire spells apply scorched effects - at 4 scorched, an armor piercing wound is applied to the head or chest: whichever you are aiming at, and randomly if aiming elsewhere."
	fluff_desc = "The spell of Ultio were independently reinvented or refined by three traditions, differing largely in the gesture used to cast the spell - \
	The Orthodox Palm-Snap, the Finger-Throw, and the Ranesheni Clap. The orthodox palm-snap is a regular snap, utilizing an arcyne circle of fire at the tip of \
	the middle finger, snapping violently into the palm which contains another circle, to ignite the air, and originated in Grenzelhoft. The finger-throw is a \
	variation, built later on to more precisely control the distance, and weakens the circle on the finger and strengthen the one on the palm, followed by the \
	caster throwing their middle finger forth to point at the desired target - sacrificing cast time for tradition. Finally, the Ranesheni Clap uses both hands - \
	clasping them together before pushing it forward at the target, in an attempt to achieve power and precision both.\n\
	Over time, these gestures has become less and less literal as mages started using staff to assist casting and recapture energy. Nowadays, much of these \
	gestures are projected through virtual hands on the tip of the staff as they cast, but effective caster will often mimic part of the gesture with their grip \
	on the staff to ensure full effectiveness of the spell.\n\
	The Finger-Throw tradition is where the legend of this spell as flipping off an opponent to ignite them on fire comes from."
	button_icon_state = "spitfire"
	sound = 'sound/magic/whiteflame.ogg'
	spell_color = GLOW_COLOR_FIRE
	glow_intensity = GLOW_INTENSITY_LOW

	projectile_type = /obj/projectile/magic/spitfire
	cast_range = SPELL_RANGE_PROJECTILE

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_MINOR_PROJECTILE

	invocations = list("Evomere Flammas!")
	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	charge_swingdelay_type = SWINGDELAY_NORMAL
	weapon_cast_penalized = TRUE
	charge_time = CHARGETIME_POKE
	hold_drain = 1
	charge_slowdown = CHARGING_SLOWDOWN_SMALL
	charge_sound = 'sound/magic/charging_fire.ogg'
	cooldown_time = SPELL_COOLDOWN_POKE
	attunement_school = ASPECT_NAME_PYROMANCY

	associated_skill = /datum/skill/magic/arcane
	spell_impact_intensity = SPELL_IMPACT_LOW

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN

	modes = list(
		list("name" = "Spitfire", "tag" = "SPIT", "icon" = "spitfire", "invocation" = "Evomere Flammas!"),
		list("name" = "Ultio", "tag" = "ULTIO", "icon" = "ultio", "invocation" = "Ultio!", "ground" = TRUE),
	)
	var/ultio_range = SPELL_RANGE_GROUND
	var/ultio_delay = TELEGRAPH_SKILLSHOT
	var/ultio_damage = SPELL_DMG(65)
	var/ultio_scorch = 2

/datum/action/cooldown/spell/projectile/spitfire/apply_mode()
	..()
	var/ground = modes[current_mode]["ground"]
	cast_range = ground ? ultio_range : initial(cast_range)
	impact_radius = ground ? 0 : null
	displayed_damage = ground ? ultio_damage : 0

/datum/action/cooldown/spell/projectile/spitfire/cast(atom/cast_on)
	if(modes[current_mode]["ground"])
		var/turf/target_turf = get_turf(cast_on)
		if(!target_turf || !(target_turf in get_hear(cast_range, get_turf(owner))))
			to_chat(owner, span_warning("I can't cast where I can't see!"))
			return FALSE
	return ..()

/datum/action/cooldown/spell/projectile/spitfire/fire_projectile(atom/target)
	if(!modes[current_mode]["ground"])
		return ..()
	var/turf/target_turf = get_turf(target)
	if(!target_turf)
		return FALSE
	new /obj/effect/temp_visual/telegraph/wall/fire/ultio(target_turf)
	addtimer(CALLBACK(src, PROC_REF(ultio_detonate), target_turf, owner.zone_selected || BODY_ZONE_CHEST), ultio_delay)
	return TRUE

/datum/action/cooldown/spell/projectile/spitfire/proc/ultio_detonate(turf/target_turf, def_zone)
	if(QDELETED(src) || QDELETED(owner) || QDELETED(target_turf))
		return
	var/mob/living/carbon/human/caster = owner
	playsound(target_turf, pick('sound/misc/explode/incendiary (1).ogg', 'sound/misc/explode/incendiary (2).ogg'), 100, TRUE, 4)
	new /obj/effect/temp_visual/spell_impact(target_turf, spell_color, spell_impact_intensity)
	new /obj/effect/temp_visual/dragonfire(target_turf)

	target_turf.fire_act(maxlevel = 1)
	for(var/atom/A in target_turf)
		if(ismob(A))
			continue
		A.fire_act()

	for(var/mob/living/L in target_turf)
		if(L.anti_magic_check())
			L.visible_message(span_warning("The flames sputter out around [L]!"))
			playsound(target_turf, 'sound/magic/magic_nulled.ogg', 100)
			continue
		if(spell_guard_check(L, TRUE, punish_caster = FALSE))
			L.visible_message(span_warning("[L] shrugs off the flames!"))
			continue
		if(istype(caster) && ishuman(L))
			if(arcyne_strike(caster, L, null, ultio_damage, def_zone, BCLASS_BURN, spell_name = "Ultio", damage_type = BURN, skip_animation = TRUE, spell_aim = TRUE, SPELL_STRIKE_SCALING) == ARCYNE_STRIKE_WARDED)
				continue
		else
			L.adjustFireLoss(SPELL_DMG_VS(L, ultio_damage))
		apply_scorch_stack(L, ultio_scorch, def_zone)

/obj/effect/temp_visual/telegraph/wall/fire/ultio
	duration = TELEGRAPH_SKILLSHOT

/obj/projectile/magic/spitfire
	name = "spitfire"
	collision_element = PROJECTILE_ELEMENT_FIRE
	expose_caster_on_deflect = TRUE
	icon_state = "fireball"
	light_color = "#f8af07"
	light_outer_range = 2
	speed = MAGE_PROJ_VERY_SLOW
	damage = SPELL_DMG(SPITFIRE_DAMAGE)
	intdamfactor = SPELL_INTDAM(1)
	spell_damage_scaled = TRUE
	damage_type = BURN
	woundclass = BCLASS_BURN
	nodamage = FALSE
	flag = "fire"
	hitsound = 'sound/blank.ogg'

/obj/projectile/magic/spitfire/on_hit(target, blocked = FALSE)
	..()
	var/turf/epicenter = get_turf(target)
	if(epicenter)
		new /obj/effect/temp_visual/explosion(epicenter)
		playsound(epicenter, pick('sound/magic/fireball.ogg', 'sound/misc/explode/bottlebomb (2).ogg'), 120, TRUE, 8)
		playsound(epicenter, pick('sound/misc/explode/incendiary (1).ogg', 'sound/misc/explode/incendiary (2).ogg'), 100, TRUE, 4)
	if(ismob(target))
		var/mob/living/M = target
		if(M.anti_magic_check())
			visible_message(span_warning("[src] fizzles on contact with [target]!"))
			playsound(get_turf(target), 'sound/magic/magic_nulled.ogg', 100)
			qdel(src)
			return BULLET_ACT_BLOCK
		if(out_of_effective_range())
			return
		if(blocked >= 100)
			return
		if(has_frost_stacks(M))
			remove_frost_stack(M)
			visible_message(span_warning("The fire thaws the frost on [target]!"))
			playsound(get_turf(target), 'sound/items/firesnuff.ogg', 100)
			new /obj/effect/temp_visual/snap_freeze(get_turf(M))
		apply_scorch_stack(M, 1, def_zone)
	else if(isturf(target))
		var/turf/T = target
		T.fire_act(maxlevel = 1)
	else if(isatom(target))
		var/atom/A = target
		A.fire_act()

#undef SPITFIRE_DAMAGE
