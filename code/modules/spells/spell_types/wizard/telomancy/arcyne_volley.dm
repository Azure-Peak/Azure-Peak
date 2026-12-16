/datum/action/cooldown/spell/projectile/arcyne_volley
	button_icon = 'icons/mob/actions/mage_telomancy.dmi'
	name = "Magister's Dart"
	desc = "Advanced Offensive Magyck, refined over millennium and turned into a true Telomancer's ultimate thesis! Toggle firing mode (Shift+G) while the spell is active: \
	Cascade looses a rapid stream of bolts at a single foe, Seeker sends homing orbs that pass harmlessly through all but their mark, and Soulshot fires a piercing beam through several foes.\ Only riposting the first bolt would expose the caster, while follow on bolts will simply fizzle."
	button_icon_state = "arcyne_bolt"
	sound = 'sound/magic/vlightning.ogg'
	spell_color = GLOW_COLOR_ARCANE
	glow_intensity = GLOW_INTENSITY_MEDIUM
	attunement_school = ASPECT_NAME_TELOMANCY

	projectile_type = /obj/projectile/magic/greater_arcyne_bolt/flurry
	cast_range = SPELL_RANGE_PROJECTILE
	point_cost = 3

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_MINOR_PROJECTILE

	invocations = list("Telum Magistri!")
	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	weapon_cast_penalized = TRUE
	charge_time = CHARGETIME_POKE
	charge_swingdelay_type = SWINGDELAY_NORMAL
	hold_drain = 1
	charge_slowdown = CHARGING_SLOWDOWN_SMALL
	charge_sound = 'sound/magic/charging.ogg'
	cooldown_time = 5.5 SECONDS

	associated_skill = /datum/skill/magic/arcane
	spell_tier = 2
	spell_impact_intensity = SPELL_IMPACT_MEDIUM

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN

	var/flurry_shots = 4
	var/flurry_shot_delay = 2
	var/flurry_spread = 10
	var/seeker_max_spread = 90
	modes = list(
		list("name" = "Cascade", "tag" = "CASC", "fire" = "stream", "proj" = /obj/projectile/magic/greater_arcyne_bolt/flurry, "per_fire" = 1, "cost" = SPELLCOST_MINOR_PROJECTILE, "cooldown" = 5.5 SECONDS, "charge" = CHARGETIME_POKE, "slowdown" = CHARGING_SLOWDOWN_SMALL, "color" = "#00ccff", "sound" = 'sound/magic/vlightning.ogg', "invocation" = "Telum Magistri!", "icon" = "arcyne_bolt"),
		list("name" = "Seeker", "tag" = "SEEK", "fire" = "homing", "proj" = /obj/projectile/magic/seeker_orb/greater, "per_fire" = 5, "cost" = SPELLCOST_MINOR_PROJECTILE, "cooldown" = 5.5 SECONDS, "charge" = CHARGETIME_POKE, "slowdown" = CHARGING_SLOWDOWN_SMALL, "color" = "#00ccff", "sound" = 'sound/magic/vlightning.ogg', "invocation" = "Sequere, Telum!", "icon" = "seeker"),
		list("name" = "Soulshot", "tag" = "SOUL", "fire" = "single", "proj" = /obj/projectile/magic/soulshot, "per_fire" = 1, "cost" = SPELLCOST_MAJOR_PROJECTILE, "cooldown" = 10 SECONDS, "charge" = CHARGETIME_MAJOR, "slowdown" = CHARGING_SLOWDOWN_SMALL, "color" = "#00ccff", "sound" = 'sound/magic/soulshot.ogg', "invocation" = "Animus Ictus!", "icon" = "soulshot"),
	)

/datum/action/cooldown/spell/projectile/arcyne_volley/get_impact_turfs(atom/center)
	. = list()
	var/turf/start = get_turf(owner)
	var/turf/epicenter = get_turf(center)
	if(!start || !epicenter || start == epicenter)
		return
	switch(modes[current_mode]["fire"])
		if("homing")
			return
		if("single")
			epicenter = get_turf_in_angle(Get_Angle(start, epicenter), start, cast_range) || epicenter
	. = getline(start, epicenter)
	. -= start

/datum/action/cooldown/spell/projectile/arcyne_volley/fire_projectile(atom/target)
	switch(modes[current_mode]["fire"])
		if("stream")
			INVOKE_ASYNC(src, PROC_REF(fire_stream), target)
			return TRUE
		if("homing")
			return fire_seeker_volley(target)
	return ..()

/datum/action/cooldown/spell/projectile/arcyne_volley/proc/fire_seeker_volley(atom/target)
	var/list/volley = list()
	for(var/i in 1 to projectiles_per_fire)
		var/obj/projectile/to_fire = new projectile_type(owner.loc)
		ready_projectile(to_fire, target, owner, i)
		if(istype(to_fire, /obj/projectile/magic/seeker_orb/greater))
			var/obj/projectile/magic/seeker_orb/greater/orb = to_fire
			orb.volley = volley
			volley += orb
		to_fire.fire()
	return TRUE

/datum/action/cooldown/spell/projectile/arcyne_volley/proc/fire_stream(atom/target)
	var/datum/cascade_stream/stream = new
	for(var/i in 1 to flurry_shots)
		if(QDELETED(src) || QDELETED(owner) || !isturf(owner.loc))
			return
		var/obj/projectile/to_fire = new projectile_type(owner.loc)
		ready_projectile(to_fire, target, owner, i)
		if(istype(to_fire, /obj/projectile/magic/greater_arcyne_bolt/flurry))
			var/obj/projectile/magic/greater_arcyne_bolt/flurry/bolt = to_fire
			bolt.stream = stream
		if(flurry_spread)
			var/base_angle = to_fire.Angle
			if(isnull(base_angle))
				base_angle = Get_Angle(owner, target)
			to_fire.setAngle(base_angle + rand(-flurry_spread, flurry_spread))
		to_fire.fire()
		if(i < flurry_shots)
			sleep(flurry_shot_delay)

/datum/action/cooldown/spell/projectile/arcyne_volley/ready_projectile(obj/projectile/to_fire, atom/target, mob/user, iteration)
	. = ..()
	if(istype(to_fire, /obj/projectile/magic/seeker_orb))
		var/obj/projectile/magic/seeker_orb/orb = to_fire
		orb.set_homing_target(isliving(target) ? target : get_turf(target))
		orb.Angle += clamp((iteration - (projectiles_per_fire + 1) / 2) * 60, -seeker_max_spread, seeker_max_spread)
		if(iteration != (projectiles_per_fire + 1) / 2)
			orb.woundclass = null

/datum/action/cooldown/spell/projectile/arcyne_volley/get_spell_statistics(mob/living/user)
	var/list/stats = ..()
	for(var/i in stats.Copy())
		if(findtext(i, "Damage:") || findtext(i, "Arc Mode"))
			stats -= i
	stats += span_info("Firing mode (Shift+G): Cascade (4x16 stream) / Seeker (5x12 homing, marks) / Soulshot (64 piercing beam).")
	return stats

/obj/projectile/magic/greater_arcyne_bolt/flurry
	name = "arcyne bolt"
	damage = SPELL_DMG(20)
	flag = "piercing"
	woundclass = BCLASS_PIERCE
	speed = MAGE_PROJ_MEDIUM
	hitsound = 'sound/combat/hits/bladed/genthrust (1).ogg'
	impact_sounds = list('sound/combat/hits/bladed/genthrust (1).ogg', 'sound/combat/hits/bladed/genthrust (2).ogg')
	var/datum/cascade_stream/stream
	var/rebounded = FALSE

/obj/projectile/magic/greater_arcyne_bolt/flurry/Destroy()
	stream = null
	return ..()

/obj/projectile/magic/greater_arcyne_bolt/flurry/on_hit(target, blocked = FALSE)
	. = ..()
	if(stream && !rebounded && isliving(target) && blocked < 100 && . != BULLET_ACT_BLOCK)
		stream.landed = TRUE

/obj/projectile/magic/greater_arcyne_bolt/flurry/on_guard_deflect(mob/living/defender, silent = FALSE)
	if(silent)
		qdel(src)
		return TRUE
	if(stream?.landed)
		expose_caster_on_deflect = FALSE
	rebounded = TRUE
	return ..()

/datum/cascade_stream
	var/landed = FALSE

/obj/projectile/magic/seeker_orb/greater
	damage = SPELL_DMG(15)
	flag = "piercing"
	woundclass = BCLASS_PIERCE
	speed = 5
	hitsound = 'sound/combat/hits/bladed/genthrust (1).ogg'
	impact_sounds = list('sound/combat/hits/bladed/genthrust (1).ogg', 'sound/combat/hits/bladed/genthrust (2).ogg')
	var/list/volley

/obj/projectile/magic/seeker_orb/greater/on_guard_deflect(mob/living/defender, silent = FALSE)
	var/mob/living/caster = firer
	var/list/flight = volley
	. = ..()
	if(!isliving(caster) || QDELETED(caster) || !flight)
		return
	for(var/obj/projectile/magic/seeker_orb/greater/orb in flight)
		if(QDELETED(orb))
			continue
		orb.firer = defender
		orb.original = caster
		orb.set_homing_target(caster)
