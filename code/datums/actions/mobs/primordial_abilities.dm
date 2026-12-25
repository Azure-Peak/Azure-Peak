/*
*/
/datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/primordial
	abstract_type = /datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/primordial
	button_icon = 'icons/mob/actions/mage_conjure.dmi'
	button_icon_state = "primordial_mark"
	cooldown_time = 20 SECONDS
	npc_min_range = 0
	npc_max_range = 4
	use_chance = 55

/*
*/
/datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/primordial/flame
	name = "Searing Blast"
	button_icon = 'icons/mob/actions/mage_pyromancy.dmi'
	button_icon_state = "fire_blast"
	desc = "Breathes a searing blast of fire across the ground ahead."

	damage = SPELL_DMG(65)
	cone_range = 4
	push_dist = 2
	scorch_stacks = 1

/*
*/
/datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/primordial/deluge
	name = "Deluge"
	desc = "Draws the moisture out of the land and spends it in a single surging torrent."
	telegraph_type = /obj/effect/temp_visual/telegraph/primordial/water
	telegraph_sound = list('sound/misc/undertow.ogg')

	damage = SPELL_DMG(25)
	strike_damage_type = BRUTE
	blade_class = BCLASS_BLUNT
	strike_armor_pen = PEN_NONE
	cone_range = 3
	push_dist = 0
	scorch_stacks = 0
	ignite_pattern = FALSE
	strike_sound = 'sound/misc/undertow.ogg'
	detonate_sound = null
	hit_sound = null
	var/victim_slowdown = 7 SECONDS
	var/flood_duration = 15 SECONDS
	var/list/flooded

/datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/primordial/deluge/on_pattern_turf(turf/T, mob/living/H, facing)
	LAZYADD(flooded, T)

/datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/primordial/deluge/on_hit_target(mob/living/H, mob/living/L, facing)
	. = ..()
	if(victim_slowdown)
		L.apply_slowdown(victim_slowdown)

/datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/primordial/deluge/on_strike_complete(mob/living/H, hit_count, deflected)
	. = ..()
	if(length(flooded))
		new /obj/effect/deluge(flooded[1], flooded, flood_duration)
	flooded = null

/*
*/
/datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/primordial/gale
	name = "Gale"
	desc = "Exhales a violent gust that hurls anything in front of it away."
	cooldown_time = 18 SECONDS
	windup_time = TELEGRAPH_HIGH_IMPACT
	telegraph_type = /obj/effect/temp_visual/telegraph/primordial/air
	telegraph_sound = list('sound/weather/rain/wind_6.ogg')

	damage = SPELL_DMG(20)
	strike_damage_type = BRUTE
	blade_class = BCLASS_BLUNT
	strike_armor_pen = PEN_NONE
	cone_range = 3
	cone_half_width = 1
	sweep_by_ring = TRUE
	sweep_step = 2
	push_dist = 3
	scorch_stacks = 0
	ignite_pattern = FALSE
	strike_sound = 'sound/weather/rain/wind_6.ogg'
	detonate_sound = null
	hit_sound = null

/datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/primordial/gale/on_pattern_turf(turf/T, mob/living/H, facing)
	new /obj/effect/temp_visual/dir_setting/gust(T, facing)

/datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/primordial/gale/on_hit_target(mob/living/H, mob/living/L, facing)
	. = ..()
	L.apply_status_effect(/datum/status_effect/buff/windswept)

/datum/action/cooldown/spell/projectile/spitfire/primordial
	panel = null
	use_chance = 100
	npc_min_range = 2
	retrigger_after_cooldown = FALSE
	invocations = list()
	invocation_type = INVOCATION_NONE
	primary_resource_type = SPELL_COST_NONE
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC
	associated_stat = null
	attunement_school = null
	has_visual_effects = FALSE
	hold_drain = 0

/datum/action/cooldown/spell/projectile/spitfire/primordial/npc_use_chance(atom/target)
	. = ..()
	if(.)
		return use_chance

/datum/action/cooldown/spell/projectile/spitfire/primordial/cast(atom/cast_on)
	if(npc_controlled() && !modes[current_mode]["ground"] && npc_line_blocked(cast_on))
		return FALSE
	return ..()

/datum/action/cooldown/spell/projectile/primordial
	abstract_type = /datum/action/cooldown/spell/projectile/primordial
	panel = null
	use_chance = 100
	npc_min_range = 2
	npc_max_range = 9
	retrigger_after_cooldown = FALSE
	cast_range = SPELL_RANGE_PROJECTILE
	invocations = list()
	invocation_type = INVOCATION_NONE
	primary_resource_type = SPELL_COST_NONE
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC
	associated_stat = null
	has_visual_effects = FALSE
	charge_required = TRUE
	charge_time = CHARGETIME_POKE
	charge_swingdelay_type = SWINGDELAY_NORMAL
	charge_slowdown = CHARGING_SLOWDOWN_SMALL
	charge_sound = 'sound/magic/charging.ogg'
	hold_drain = 0
	cooldown_time = 5.5 SECONDS

/datum/action/cooldown/spell/projectile/primordial/npc_use_chance(atom/target)
	return isliving(target) ? use_chance : 0

/datum/action/cooldown/spell/projectile/primordial/frost_bolt
	name = "Frost Bolt"
	desc = "A shard of frozen energy that slows and damages a target. \
	Applies one stack of frost on hit. \
	Toggle arc mode (Shift+G) while the spell is active to fire it over intervening mobs. Arced attacks deal 25% less damage."
	button_icon = 'icons/mob/actions/mage_cryomancy.dmi'
	button_icon_state = "frost_bolt"
	sound = 'sound/spellbooks/icicle.ogg'
	spell_color = GLOW_COLOR_ICE
	glow_intensity = GLOW_INTENSITY_LOW
	spell_impact_intensity = SPELL_IMPACT_LOW
	projectile_type = /obj/projectile/magic/frostbolt
	projectile_type_arc = /obj/projectile/magic/frostbolt/arc

/datum/action/cooldown/spell/projectile/primordial/arcyne_bolt
	name = "Greater Arcyne Bolt"
	desc = "Fire a concentrated bolt of arcyne energy at a single target. \
	Toggle arc mode (Shift+G) while the spell is active to lob it over obstacles at reduced damage."
	button_icon = 'icons/mob/actions/mage_shared.dmi'
	button_icon_state = "greater_arcyne_bolt"
	sound = 'sound/magic/vlightning.ogg'
	spell_color = GLOW_COLOR_ARCANE
	glow_intensity = GLOW_INTENSITY_MEDIUM
	spell_impact_intensity = SPELL_IMPACT_MEDIUM
	projectile_type = /obj/projectile/magic/primordial_gale
	projectile_type_arc = /obj/projectile/magic/primordial_gale/arc

/obj/projectile/magic/primordial_gale
	name = "primordial gale"
	collision_element = PROJECTILE_ELEMENT_ARCYNE
	icon = 'icons/obj/magic_projectiles.dmi'
	icon_state = "arcyne_bolt"
	guard_deflectable = TRUE
	expose_caster_on_deflect = TRUE
	damage = SPELL_DMG(54)
	damage_type = BRUTE
	flag = "blunt"
	woundclass = BCLASS_BLUNT
	intdamfactor = SPELL_INTDAM(1)
	spell_damage_scaled = TRUE
	nodamage = FALSE
	speed = MAGE_PROJ_FAST
	max_range = MAGE_LONG_PROJ_RANGE
	hitsound = 'sound/combat/hits/blunt/shovel_hit2.ogg'

/obj/projectile/magic/primordial_gale/arc
	name = "arced primordial gale"
	damage = SPELL_DMG(41)
	arcshot = TRUE

/obj/projectile/magic/primordial_gale/on_hit(target)
	hitsound = pick('sound/combat/hits/blunt/shovel_hit.ogg', 'sound/combat/hits/blunt/shovel_hit2.ogg', 'sound/combat/hits/blunt/shovel_hit3.ogg')
	if(ismob(target))
		var/mob/M = target
		if(M.anti_magic_check())
			visible_message(span_warning("[src] fizzles on contact with [target]!"))
			playsound(get_turf(target), 'sound/magic/magic_nulled.ogg', 100)
			qdel(src)
			return BULLET_ACT_BLOCK
		playsound(get_turf(target), hitsound, 80, TRUE)
	return ..()
