/datum/action/cooldown/spell/projectile/divine_blast
	background_icon = 'icons/mob/actions/genericmiracles.dmi'
	button_icon = 'icons/mob/actions/genericmiracles.dmi'
	button_icon_state = "dblast"
	name = "Divine Blast"
	desc = "Release a blast of sheer divine energy at your enemies. Deals more damage to apostates, undead, and simple-minded creatures. Once every 30 seconds, your God may smite the target, inflicting debilitating effects that are especially potent against the mindless. Incapacitated mindless are disintegrated by the blast.<br><br>Toggle firing mode (Shift+G): Focus or Arc."
	fluff_desc = "Among the first miracles bestowed upon the faithful is the ability to channel their patron's essence into a focused blast of divine power. Though simple in execution, it is a versatile expression of a deity's will, carrying forth a fragment of the patron's true nature."
	sound = 'sound/magic/vlightning.ogg'
	spell_color = GLOW_COLOR_LIGHTNING
	glow_intensity = GLOW_INTENSITY_LOW
	projectile_type = /obj/projectile/energy/divineblast
	cast_range = SPELL_RANGE_PROJECTILE

	primary_resource_type = SPELL_COST_DEVOTION
	primary_resource_cost = SPELLCOST_MIRACLE
	secondary_resource_type = SPELL_COST_ENERGY
	secondary_resource_cost = SPELLCOST_MINOR_SKILL
	invocation_type = INVOCATION_SHOUT
	charge_required = TRUE
	charge_time = CHARGETIME_MINOR + (0.25 SECONDS)
	hold_drain = 1
	charge_slowdown = CHARGING_SLOWDOWN_SMALL
	charge_swingdelay_type = SWINGDELAY_PENALTY
	charge_sound = 'sound/magic/charging.ogg'

	cooldown_time = 15 SECONDS
	associated_skill = /datum/skill/magic/holy
	spell_impact_intensity = SPELL_IMPACT_LOW
	spell_requirements = SPELL_REQUIRES_HUMAN
	var/next_bonus_time = 0
	/// Whether this spell replaced an acolyte's Divine Bolt through the Fragmented tree.
	var/church_replaces_divine_bolt = FALSE
	modes = list(
		list("name" = "Focus", "tag" = "", "proj" = /obj/projectile/energy/divineblast, "invocation" = "Sakral Strahl!", "color" = "#00ccff"),
		list("name" = "Arc", "tag" = "ARC", "proj" = /obj/projectile/energy/divineblast/arc, "invocation" = "Sakral Strahlum!", "color" = "#00ccff"),
	)

/datum/action/cooldown/spell/projectile/divine_blast/get_display_desc(mob/user)
	. = ..()
	if(!isliving(user))
		return .
	var/mob/living/caster = user
	if(church_replaces_divine_bolt && GLOB.church_devotion?.has_fragmented_upgrade(caster.patron, "miracles_2"))
		. += "<br>" + span_honeyyellow("<b>Miracles II:</b> This replaces Divine Bolt for acolytes of [caster.patron.name].")

/obj/projectile/energy/divineblast
	name = "divine blast"
	tracer_type = /obj/effect/projectile/tracer/tracer/beam_rifle
	muzzle_type = null
	impact_type = null
	hitscan = TRUE
	movement_type = UNSTOPPABLE
	light_color = LIGHT_COLOR_WHITE
	damage = 25
	max_range = MAGE_LONG_PROJ_RANGE
	damage_type = BURN
	guard_deflectable = TRUE
	expose_caster_on_deflect = TRUE
	speed = 0.3
	flag = "fire"
	light_outer_range = 4
	color = "#00f7ff"

/obj/projectile/energy/divineblast/arc
	name = "arced divine blast"
	damage = 20
	arcshot = TRUE

/obj/projectile/energy/divineblast/on_hit(target, blocked = FALSE)
	. = ..()
	if(ismob(target))
		var/mob/M = target
		if(M.anti_magic_check())
			visible_message(span_warning("[src] dissipates harmlessly against [target]!"))
			playsound(get_turf(target), 'sound/magic/magic_nulled.ogg', 100)
			qdel(src)
			return BULLET_ACT_BLOCK
		if(isliving(M))
			var/mob/living/L = M
			if(out_of_effective_range())
				qdel(src)
				return
			var/mob/living/carbon/human/caster = firer
			if(L.guard_deflect_spell("Divine Blast", TRUE, caster))
				qdel(src)
				return BULLET_ACT_BLOCK
			if(blocked < 100)
				if(!L.mind && L.stat && ishuman(L)) // executes HUMAN NPCs that are incapacitated, to make cleaning up blockades a lil better
					var/turf/target_turf = get_turf(L)
					new /obj/effect/temp_visual/thunderstrike_actual(target_turf)
					playsound(target_turf, 'sound/magic/lightning.ogg', 50)
					L.dust(drop_items = TRUE) // divines are polite & leave stuff for necrans
					qdel(src)
					return
				if(HAS_TRAIT(L, TRAIT_SILVER_WEAK))
					L.stuttering += 10
					L.visible_message(span_silver("Divine power staggers [L]!"))
					if(HAS_TRAIT(L, TRAIT_NOPAIN) || HAS_TRAIT(L, TRAIT_IRONMAN))
						L.emote("scream")
					else
						L.emote("paincrit")
				apply_divine_damage(L)
				var/datum/action/cooldown/spell/projectile/divine_blast/S = source_spell
				if(S && S.can_apply_god_bonus() && L.patron.associated_faith != caster.patron.associated_faith)
					apply_god_bonus(L)
					S.consume_god_bonus()
				if(!L.mind)
					L.adjust_fire_stacks(1, /datum/status_effect/fire_handler/fire_stacks/divine)
					L.ignite_mob()
	qdel(src)

/datum/action/cooldown/spell/projectile/divine_blast/proc/can_apply_god_bonus()
	return world.time >= next_bonus_time

/datum/action/cooldown/spell/projectile/divine_blast/proc/consume_god_bonus()
	next_bonus_time = world.time + 45 SECONDS

/obj/projectile/energy/divineblast/proc/apply_divine_damage(mob/living/L)
	var/damage_to_do = damage
	if((L.patron?.type in ALL_INHUMEN_PATRONS) || (L.patron?.type in OLD_GOD_PATRON))
		damage_to_do += 20
	if(L.mob_biotypes & MOB_UNDEAD || HAS_TRAIT(L, TRAIT_SILVER_WEAK))
		damage_to_do += 20
	if(!L.mind)
		damage_to_do += 60
	var/mob/living/carbon/human/caster = firer
	if(istype(caster) && ishuman(L))
		if(!L.mind)
			if(arcyne_strike(caster, L, null, damage_to_do, def_zone, BCLASS_BURN, PEN_MEDIUM, spell_name = "Divine Blast", damage_type = BURN, skip_animation = TRUE) == ARCYNE_STRIKE_WARDED)
				return
		if(arcyne_strike(caster, L, null, damage_to_do, def_zone, BCLASS_BURN, PEN_NONE, spell_name = "Divine Blast", damage_type = BURN, skip_animation = TRUE) == ARCYNE_STRIKE_WARDED)
			return
	else
		L.apply_damage(damage_to_do, BURN)

/obj/projectile/energy/divineblast/proc/apply_god_bonus(mob/living/L)
	var/mob/living/carbon/human/caster = firer
	if(!istype(caster))
		return
	L.visible_message(span_divine("--Divine Smite!!"))
	var/godless = !L.mind
	var/fire_stacks = godless ? 4 : 2
	if(godless)
		if(iscarbon(L))
			L.emote("superagony")
		L.Immobilize(3 SECONDS)
		L.apply_status_effect(/datum/status_effect/debuff/exposed, 3 SECONDS)
	var/turf/target_turf = get_turf(L)
	new /obj/effect/temp_visual/thunderstrike_actual(target_turf)
	playsound(target_turf, 'sound/magic/lightning.ogg', 50)
	L.adjust_fire_stacks(fire_stacks, /datum/status_effect/fire_handler/fire_stacks/divine)
	L.ignite_mob()

/datum/action/cooldown/spell/projectile/divine_blast/get_spell_statistics(mob/living/user)
	var/list/stats = ..()
	stats += span_info("Firing mode (Shift+G): Focus (standard blast) / Arc (lobs over obstacles with reduced damage).")
	return stats

/datum/action/cooldown/spell/projectile/divine_blast/inhumen
	name = "Profane Blast"
	desc = "Release a blast of sheer divine energy at your enemies. Deals more damage to conformists, undead, and simple-minded creatures. Once every 30 seconds, your God may smite the target, inflicting debilitating effects that are especially potent against the mindless. Incapacitated mindless are brutally executed by the blast.<br><br>Toggle firing mode (Shift+G): Focus or Arc."
	modes = list(
		list("name" = "Focus", "tag" = "", "proj" = /obj/projectile/energy/divineblast/inhumen, "invocation" = "Sakral Strahl!"),
		list("name" = "Arc", "tag" = "ARC", "proj" = /obj/projectile/energy/divineblast/inhumen/arc, "invocation" = "Sakral Strahlum!"),
	)

/obj/projectile/energy/divineblast/inhumen // yes, that's really the only change
	color = "#ff0000"

/obj/projectile/energy/divineblast/inhumen/arc
	name = "arced divine blast"
	damage = 20
	arcshot = TRUE

/obj/projectile/energy/divineblast/inhumen/apply_divine_damage(mob/living/L)
	var/damage_to_do = damage
	if((L.patron?.type in ALL_DIVINE_PATRONS) || (L.patron?.type in OLD_GOD_PATRON))
		damage_to_do += 30
	if(L.mob_biotypes & MOB_UNDEAD || HAS_TRAIT(L, TRAIT_SILVER_WEAK))
		damage_to_do += 10
	if(!L.mind)
		damage_to_do += 60
	var/mob/living/carbon/human/caster = firer
	if(istype(caster) && ishuman(L))
		if(!L.mind)
			if(arcyne_strike(caster, L, null, damage_to_do, def_zone, BCLASS_BURN, PEN_MEDIUM, spell_name = "Divine Blast", damage_type = BURN, skip_animation = TRUE) == ARCYNE_STRIKE_WARDED)
				return
		if(arcyne_strike(caster, L, null, damage_to_do, def_zone, BCLASS_BURN, PEN_NONE, spell_name = "Divine Blast", damage_type = BURN, skip_animation = TRUE) == ARCYNE_STRIKE_WARDED)
			return
	else
		L.apply_damage(damage_to_do, BURN)
