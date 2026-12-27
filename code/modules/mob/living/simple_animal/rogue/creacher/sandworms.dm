/mob/living/simple_animal/hostile/retaliate/rogue/sandworm
	name = "sandworm"
	desc = "A monstrous worm that swims effortlessly through the desert."

	icon = 'icons/roguetown/mob/monster/sandworm.dmi'
	icon_state = "worm"
	icon_living = "worm"
	icon_dead = "worm_dead"

	see_in_dark = 8
	base_intents = list(/datum/intent/simple/bite, /datum/intent/simple/claw)
	move_base_delay = MOVEMENT_DELAY_SPD_3

	environment_smash = ENVIRONMENT_SMASH_NONE

	footstep_type = null

	faction = list("sandworm")

	mob_biotypes = MOB_ORGANIC|MOB_BEAST

	aggressive = TRUE

	food = 0

	ai_controller = /datum/ai_controller/sandworm
	var/burrow_ability = /datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/sandworm_burrow
	var/burrow_anim_time = 12
	var/burrowed = FALSE
	var/burrow_fx_state = "leave-hatchling"
	var/emerge_fx_state = "invade-hatchling"
	var/static/list/burrow_turfs = typecacheof(list(
		/turf/open/floor/rogue/dunes,
		/turf/open/floor/rogue/AzureSand,
		/turf/open/floor/rogue/citybrick,
		/turf/open/floor/rogue/sandbrick,
		/turf/open/floor/rogue/darkpath,
	))

/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/ai_aggro_system)
	if(burrow_ability)
		var/datum/action/cooldown/spell/telegraphed_strike/burrow = new burrow_ability(src)
		burrow.Grant(src)

/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/death(gibbed)
	emerge()
	return ..()

/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/proc/can_burrow(turf/Turf)
	if(!Turf)
		Turf = get_turf(src)
	return isturf(Turf) && is_type_in_typecache(Turf, burrow_turfs)

/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/proc/burrow(duration)
	if(burrowed)
		return
	burrowed = TRUE
	visible_message(span_warning("[src] burrows into the ground!"))
	play_burrow_fx(burrow_fx_state)
	addtimer(CALLBACK(src, PROC_REF(go_underground)), min(burrow_anim_time, duration))
	addtimer(CALLBACK(src, PROC_REF(emerge)), duration + 1 SECONDS)

/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/proc/go_underground()
	if(!burrowed)
		return
	status_flags |= GODMODE
	invisibility = INVISIBILITY_MAXIMUM
	density = FALSE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/proc/emerge(turf/destination)
	if(!burrowed)
		return
	burrowed = FALSE
	status_flags &= ~GODMODE
	invisibility = initial(invisibility)
	density = initial(density)
	mouse_opacity = initial(mouse_opacity)
	if(destination && can_burrow(destination))
		forceMove(destination)
	visible_message(span_danger("[src] erupts from the ground!"))
	play_burrow_fx(emerge_fx_state)

/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/proc/play_burrow_fx(state)
	var/image/fx = image(icon, loc = src, icon_state = state)
	fx.layer = FLY_LAYER
	fx.plane = plane

	var/list/client/show_to = list()
	for(var/mob/M as anything in viewers(src))
		if(M.client)
			show_to += M.client

	flick_overlay(fx, show_to, burrow_anim_time)

/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/proc/get_flank_turf(atom/A)
	if(!isliving(A))
		return get_turf(A)
	var/mob/living/Living = A
	var/behind_dir = turn(Living.dir, 180)
	var/turf/behind = get_step(Living, behind_dir)
	if(behind && can_burrow(behind))
		return behind
	return get_turf(Living)

/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/wormling
	name = "sand wormling"
	threat_point = THREAT_LOW
	icon_state = "hatchling"
	icon_living = "hatchling"
	icon_dead = "hatchling-dead"
	health = 65
	maxHealth = 65
	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 1)
	melee_damage_lower = 8
	melee_damage_upper = 14
	move_base_delay = MOVEMENT_DELAY_SPD_17
	STASPD = 11
	STASTR = 6
	STACON = 5
	burrow_anim_time = 8

/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/stalker
	name = "sand stalker"
	threat_point = THREAT_DANGEROUS
	icon_living = "juvenile"
	icon_state = "juvenile"
	icon_dead = "juvenile-dead"
	health = 400
	maxHealth = 400
	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 3)
	melee_damage_lower = 22
	melee_damage_upper = 32
	move_base_delay = MOVEMENT_DELAY_SPD_10
	STASTR = 12
	STACON = 11
	STASPD = 10
	burrow_ability = /datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/sandworm_burrow/stalker
	burrow_fx_state = "leave-juvenile"
	emerge_fx_state = "invade-juvenile"

/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/elder
	name = "elder sandworm"
	threat_point = THREAT_DEADLY
	icon_living = "adult"
	icon_state = "adult"
	icon_dead = "adult-dead"
	icon = 'icons/roguetown/mob/monster/adultsandworm.dmi'
	health = 620
	maxHealth = 620
	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 5)
	melee_damage_lower = 35
	melee_damage_upper = 55
	move_base_delay = MOVEMENT_DELAY_SLOW
	STASTR = 15
	STACON = 12
	STASPD = 8
	burrow_ability = /datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/sandworm_burrow/elder
	burrow_fx_state = "leave-adult"
	emerge_fx_state = "invade-adult"
	var/slam_ability = /datum/action/cooldown/spell/telegraphed_strike/mob_ability/sandworm_slam
	var/charge_ability = /datum/action/cooldown/spell/telegraphed_strike/mob_ability/deepone_pounce/sandworm_charge

/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/elder/Initialize(mapload)
	. = ..()
	if(slam_ability)
		var/datum/action/cooldown/spell/telegraphed_strike/slam = new slam_ability(src)
		slam.Grant(src)
	if(charge_ability)
		var/datum/action/cooldown/spell/telegraphed_strike/charge = new charge_ability(src)
		charge.Grant(src)
