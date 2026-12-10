/datum/action/cooldown/spell/terrorhog_onslaught
	name = "Phantom Onslaught"
	desc = "The Terrorhog summons phantoms to knock down nearby targets, possibly goring them if they are downed."
	button_icon = 'icons/mob/actions/mob_actions.dmi'
	button_icon_state = "mob_ability"
	panel = null
	cooldown_time = 35 SECONDS
	npc_max_range = 7
	use_chance = 100
	shared_cooldown = "mob_special"
	lockout_time = 5 SECONDS
	click_to_activate = TRUE
	retrigger_after_cooldown = FALSE
	self_cast_possible = FALSE
	charge_required = FALSE
	invocation_type = INVOCATION_NONE
	sound = null
	primary_resource_type = SPELL_COST_NONE
	spell_requirements = SPELL_REQUIRES_SAME_Z
	associated_stat = null
	has_visual_effects = FALSE
	var/dam = 40
	var/duration_of_special = 4 SECONDS
	var/stagger_delay = 0.5 SECONDS
	var/max_phantoms = 5
	var/search_range = 7

/datum/action/cooldown/spell/terrorhog_onslaught/cast(atom/cast_on)
	. = ..()
	var/mob/living/hog = owner
	if(!isliving(hog) || hog.stat == DEAD)
		return FALSE

	hog.visible_message(span_danger("[hog] stomps the ground furiously as phantoms dive out of the shadows!"))
	playsound(hog, 'modular/Creechers/sound/pighangry.ogg', 100, TRUE)
	hog.Immobilize(duration_of_special)

	var/list/valid_targets = list()
	for(var/mob/living/L in orange(search_range, hog))
		if(L.stat == DEAD || hog.faction_check_mob(L))
			continue
		valid_targets += L

	if(length(valid_targets))
		INVOKE_ASYNC(src, PROC_REF(launch_phantoms), hog, valid_targets)
	return TRUE

/datum/action/cooldown/spell/terrorhog_onslaught/proc/launch_phantoms(mob/living/hog, list/valid_targets)
	var/ambushes_launched = 0
	var/list/spawned_phantom_turfs = list()

	while(length(valid_targets) && ambushes_launched < max_phantoms)
		if(QDELETED(hog) || hog.stat == DEAD)
			return

		var/mob/living/victim = pick(valid_targets)
		valid_targets -= victim

		var/turf/victim_turf = get_turf(victim)
		if(!victim_turf)
			continue
		var/list/filtered_spots = list()
		for(var/turf/T in orange(3, victim_turf) - orange(2, victim_turf))
			if(T.density || (T in spawned_phantom_turfs))
				continue
			filtered_spots += T

		if(!length(filtered_spots))
			continue

		var/turf/spawn_turf = pick(filtered_spots)
		spawned_phantom_turfs += spawn_turf
		ambushes_launched++

		new /obj/projectile/bullet/terrorhog_phantom(spawn_turf, victim, hog, dam)
		sleep(stagger_delay)

/obj/projectile/bullet/terrorhog_phantom
	name = "spectral phantom"
	desc = "A terrifying, spectral image of a charging boar!"
	icon = 'icons/mob/unique_shapeshifts/boar_shape.dmi'
	icon_state = "boar"

	color = "#777777"
	alpha = 220
	pixel_x = -16

	var/damage_value = 40
	var/mob/living/master_hog
	speed = 2

/obj/projectile/bullet/terrorhog_phantom/Initialize(mapload, mob/living/target, mob/living/boss_source, base_damage)
	. = ..()
	if(!target || !boss_source)
		return INITIALIZE_HINT_QDEL

	master_hog = boss_source
	firer = boss_source
	damage_value = base_damage
	def_zone = BODY_ZONE_CHEST

	var/raw_dir = get_dir(src, target)
	if(raw_dir & (NORTH|SOUTH))
		raw_dir &= (NORTH|SOUTH)
	else if(raw_dir & (EAST|WEST))
		raw_dir &= (EAST|WEST)
	src.dir = raw_dir

	playsound(src, 'sound/vo/mobs/boar/boar_charge.ogg', 50, TRUE)

	var/turf/destination = get_turf(target)
	addtimer(CALLBACK(src, PROC_REF(start_phantom_drive), destination), 0.8 SECONDS)

/obj/projectile/bullet/terrorhog_phantom/proc/start_phantom_drive(turf/destination)
	if(QDELETED(src) || !destination)
		qdel(src)
		return

	var/firing_angle = Get_Angle(src, destination)
	fire(firing_angle)

/obj/projectile/bullet/terrorhog_phantom/on_hit(atom/target, blocked)
	explode_payload()
	return BULLET_ACT_HIT

/obj/projectile/bullet/terrorhog_phantom/proc/explode_payload()
	var/turf/landing_zone = get_turf(src)
	if(!landing_zone)
		qdel(src)
		return

	var/list/affected_turfs = range(1, landing_zone)
	for(var/turf/T in affected_turfs)
		var/obj/effect/temp_visual/special_intent/fx = new(T, 0.5 SECONDS)
		fx.icon = 'icons/effects/effects.dmi'
		fx.icon_state = "sweep_fx"

	playsound(landing_zone, 'sound/combat/hits/onwood/fence_hit3.ogg', 70, TRUE)

	for(var/turf/T in affected_turfs)
		for(var/mob/living/L in T)
			if(L == master_hog)
				continue

			var/shared_faction = FALSE
			if(L.faction && master_hog.faction)
				for(var/F in L.faction)
					if(F in master_hog.faction)
						shared_faction = TRUE
						break
			if(shared_faction)
				continue

			// Gore only if a target is downed and hit by a shockwave
			// You can dodge the projectiles by ducking, but it is risky!
			if(!(L.mobility_flags & MOBILITY_STAND))
				L.visible_message(span_userdanger("[src] ruthlessly gores [L]!"))
				if(iscarbon(L))
					var/mob/living/carbon/C = L
					var/obj/item/bodypart/chest = C.get_bodypart(BODY_ZONE_CHEST)
					if(chest)
						chest.add_wound(/datum/wound/slash/boar_gore)
				L.Stun(2 SECONDS)
				L.apply_status_effect(/datum/status_effect/debuff/exposed, 10 SECONDS)
				L.adjustBruteLoss(50)
				playsound(L, 'sound/combat/crit.ogg', 75, TRUE)
			else
				L.visible_message("<span class='warning'>The shockwave from [src]'s impact knocks [L] off their feet!</span>")
				L.Knockdown(3 SECONDS)
				L.apply_status_effect(/datum/status_effect/debuff/dazed)
				L.adjustBruteLoss(damage_value)
	qdel(src)
