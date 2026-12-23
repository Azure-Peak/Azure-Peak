/datum/action/cooldown/spell/projectile/greater_ball_lightning
	button_icon = 'icons/mob/actions/mage_fulgurmancy.dmi'
	name = "Greater Ball Lightning"
	desc = "Release a great, slow ball of lightning that zaps the four nearest within four paces of it and stops on the first one it strikes, burning them heavily. It spares you for its first four paces of travel. When it stops, it will leave a lingering field of lightning that zaps the four nearest, you included."
	button_icon_state = "greater_thunderstrike"
	sound = 'sound/magic/lightning.ogg'
	spell_color = GLOW_COLOR_LIGHTNING
	glow_intensity = GLOW_INTENSITY_VERY_HIGH
	attunement_school = ASPECT_NAME_FULGURMANCY

	projectile_type = /obj/projectile/magic/ball_lightning/greater
	cast_range = SPELL_RANGE_PROJECTILE

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_ULTIMATE

	invocations = list("Caelum Fulmine Immane!")
	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	weapon_cast_penalized = TRUE
	charge_time = CHARGETIME_HEAVY
	hold_drain = 1
	charge_slowdown = CHARGING_SLOWDOWN_HEAVY
	charge_swingdelay_type = SWINGDELAY_PENALTY
	charge_sound = 'sound/magic/charging.ogg'
	cooldown_time = 60 SECONDS

	associated_skill = /datum/skill/magic/arcane
	spell_impact_intensity = SPELL_IMPACT_HIGH

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN

/datum/action/cooldown/spell/projectile/greater_ball_lightning/get_impact_turfs(atom/center)
	return ball_lightning_impact_turfs(get_turf(owner), get_turf(center), cast_range, projectile_type)

/obj/projectile/magic/ball_lightning/greater
	name = "great ball lightning"
	light_outer_range = 6
	damage = SPELL_DMG(80)
	zap_name = "Greater Ball Lightning"
	zap_damage = SPELL_DMG(30)
	zap_radius = 4
	zap_targets = 4
	caster_safe_distance = 4
	linger_time = 8 SECONDS
	linger_radius = 3

/obj/projectile/magic/ball_lightning/greater/Initialize(mapload)
	. = ..()
	var/matrix/M = matrix()
	M.Scale(1.5)
	transform = M
