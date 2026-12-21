/datum/action/cooldown/spell/projectile/azurean_pilum
	source_aspect = /datum/magic_aspect/pseudo/spellblade
	name = "Azurean Pilum"
	desc = "A borrowed art - spellblades of the Azurean tradition learned to imbue their throw with ice essence, \
		flash-chilling the target on impact. Applies 1 frost stack on hit. \
		At 3+ momentum: consumes 3 for a heavier throw that applies 3 stacks, guaranteeing a freeze on any frosted target. \
		Toggle arc mode (Shift+G) to arc over allies."
	button_icon = 'icons/mob/actions/classuniquespells/spellblade.dmi'
	button_icon_state = "azurean_javelin"
	sound = 'sound/combat/wooshes/bladed/wooshsmall (1).ogg'
	spell_color = GLOW_COLOR_ARCANE
	glow_intensity = GLOW_INTENSITY_LOW

	projectile_type = /obj/projectile/magic/azurean_pilum
	projectile_type_arc = /obj/projectile/magic/azurean_pilum/arc
	cast_range = 15

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_MINOR_PROJECTILE

	invocations = list("Pilum Azureum!")
	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	weapon_cast_penalized = FALSE
	charge_time = CHARGETIME_POKE
	hold_drain = 1
	charge_slowdown = CHARGING_SLOWDOWN_NONE
	charge_sound = 'sound/magic/charging.ogg'
	cooldown_time = 10 SECONDS

	associated_skill = /datum/skill/magic/arcane
	spell_tier = 2
	spell_impact_intensity = SPELL_IMPACT_MEDIUM
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN

	var/base_damage = 35
	var/empowered_damage = 50
	var/momentum_cost = 3
	var/cached_damage = 0
	var/cached_empowered = FALSE

/datum/action/cooldown/spell/projectile/azurean_pilum/momentum_empower_threshold()
	return momentum_cost

/datum/action/cooldown/spell/projectile/azurean_pilum/cast(atom/cast_on)
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	if(!arcyne_get_weapon(H))
		to_chat(H, span_warning("I need my bound weapon in hand!"))
		return FALSE

	cached_empowered = FALSE
	var/datum/status_effect/buff/arcyne_momentum/M = H.has_status_effect(/datum/status_effect/buff/arcyne_momentum)
	if(M && M.stacks >= momentum_cost)
		M.consume_stacks(momentum_cost)
		cached_empowered = TRUE
		to_chat(H, span_notice("[momentum_cost] momentum released - empowered pilum!"))

	cached_damage = cached_empowered ? empowered_damage : base_damage

	if(cached_empowered)
		projectile_type = /obj/projectile/magic/azurean_pilum/empowered
		projectile_type_arc = /obj/projectile/magic/azurean_pilum/empowered/arc
	else
		projectile_type = /obj/projectile/magic/azurean_pilum
		projectile_type_arc = /obj/projectile/magic/azurean_pilum/arc

	. = ..()

/datum/action/cooldown/spell/projectile/azurean_pilum/ready_projectile(obj/projectile/to_fire, atom/target, mob/user, iteration)
	..()
	to_fire.damage = cached_damage

/obj/projectile/magic/azurean_pilum
	name = "Azurean Pilum"
	collision_element = PROJECTILE_ELEMENT_ARCYNE
	icon = 'icons/obj/magic_projectiles.dmi'
	icon_state = "air_blade_stab"
	color = "#88BFFF"
	expose_caster_on_deflect = TRUE
	damage = 35
	damage_type = BRUTE
	flag = "piercing"
	woundclass = BCLASS_STAB
	nodamage = FALSE
	speed = 1.5
	hitsound = 'sound/combat/hits/bladed/genthrust (1).ogg'
	/// How many frost stacks to apply on hit
	var/frost_stacks = 1

/obj/projectile/magic/azurean_pilum/on_hit(target, blocked = FALSE)
	. = ..()
	if(ismob(target))
		var/mob/M = target
		if(M.anti_magic_check())
			visible_message(span_warning("[src] fizzles on contact with \the [target]!"))
			playsound(get_turf(target), 'sound/magic/magic_nulled.ogg', 100)
			qdel(src)
			return BULLET_ACT_BLOCK
		if(isliving(target) && !out_of_effective_range())
			var/mob/living/L = target
			if(L.on_fire)
				L.adjust_fire_stacks(-1)
				L.visible_message(span_warning("The frost dampens the flames on [L]!"))
			apply_frost_stack(L, frost_stacks)
			playsound(get_turf(L), pick('sound/combat/fracture/fracturedry (1).ogg', 'sound/combat/fracture/fracturedry (2).ogg', 'sound/combat/fracture/fracturedry (3).ogg'), 80, TRUE)
			new /obj/effect/temp_visual/snap_freeze(get_turf(L))
			to_chat(L, span_danger("An icy pilum strikes true - the cold seeps into my bones!"))
			if(firer)
				log_combat(firer, L, "pilum-struck", zone=def_zone)
	else if(isobj(target))
		var/obj/O = target
		O.extinguish()
		var/turf/target_turf = get_turf(target)
		var/obj/effect/hotspot/hotspot = (locate(/obj/effect/hotspot) in target_turf)
		if(hotspot)
			new /obj/effect/temp_visual/small_smoke(target_turf)
			qdel(hotspot)
	qdel(src)

/obj/projectile/magic/azurean_pilum/empowered
	name = "Empowered Azurean Pilum"
	icon_state = "youreyesonly"
	color = "#4CADEE"
	frost_stacks = 3

/obj/projectile/magic/azurean_pilum/arc
	name = "Arced Azurean Pilum"
	damage = 26
	arcshot = TRUE

/obj/projectile/magic/azurean_pilum/empowered/arc
	name = "Empowered Arced Azurean Pilum"
	damage = 26
	arcshot = TRUE
