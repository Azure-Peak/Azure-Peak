/datum/action/cooldown/spell/projectile/thunderbolt
	button_icon = 'icons/mob/actions/mage_fulgurmancy.dmi'
	name = "Thunderbolt"
	desc = "Hurl a fast bolt of lightning that pierces up to three targets in a line, searing everyone it hits. It will not lose any damage from piercing a target."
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
	cooldown_time = 6.5 SECONDS
	attunement_school = ASPECT_NAME_FULGURMANCY

	associated_skill = /datum/skill/magic/arcane
	spell_impact_intensity = SPELL_IMPACT_LOW

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN

/datum/action/cooldown/spell/projectile/thunderbolt/get_impact_turfs(atom/center)
	. = list()
	var/turf/start = get_turf(owner)
	var/turf/epicenter = get_turf(center)
	if(!start || !epicenter || start == epicenter)
		return
	epicenter = get_turf_in_angle(Get_Angle(start, epicenter), start, cast_range) || epicenter
	. = getline(start, epicenter)
	. -= start

/obj/projectile/magic/thunderbolt
	name = "thunderbolt"
	icon = 'icons/effects/beam.dmi'
	icon_state = "lightning1"
	light_color = LIGHT_COLOR_WHITE
	light_outer_range = 3
	damage = SPELL_DMG(60)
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
	icon_state = "lightning[rand(1, 12)]"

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
