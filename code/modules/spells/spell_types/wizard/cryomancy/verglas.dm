#define VERGLAS_MODE_LAY 1
#define VERGLAS_MODE_HOLD 2
#define VERGLAS_MODE_SKATE 3
#define VERGLAS_SKATE_LIFESPAN 5
#define VERGLAS_DURATION (15 SECONDS)

/datum/action/cooldown/spell/verglas
	button_icon = 'icons/mob/actions/mage_cryomancy.dmi'
	name = "Verglas"
	desc = "Lay a 7x7 patch of treacherous ice; anyone who steps onto it slides in the direction they were moving until they run off. \
	Use the Alt Mode keybind to switch between Lay (cast and forget), Hold (maintained by concentration for as long as you like, but shattered the instant you are struck or cast another spell), or Skate (as Hold, but only a small area under you, which follows you so long as you do not lose concentration or stop moving. Note: be ready to move quickly after you cast this! Cannot be used in combat mode.)."
	button_icon_state = "snap_freeze"
	sound = 'sound/spellbooks/crystal.ogg'
	spell_color = GLOW_COLOR_ICE
	glow_intensity = GLOW_INTENSITY_MEDIUM
	attunement_school = ASPECT_NAME_CRYOMANCY

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_GROUND

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_MAJOR_AOE

	invocations = list("Gelu Fallax!")
	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	weapon_cast_penalized = TRUE
	charge_time = CHARGETIME_MAJOR
	charge_swingdelay_type = SWINGDELAY_PENALTY
	hold_drain = 1
	charge_slowdown = CHARGING_SLOWDOWN_MEDIUM
	charge_sound = 'sound/magic/charging.ogg'
	cooldown_time = 20 SECONDS

	associated_skill = /datum/skill/magic/arcane
	spell_tier = 2
	point_cost = 3
	spell_impact_intensity = SPELL_IMPACT_MEDIUM

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z
	ignore_combat_tag = TRUE // otherwise it breaks immediately on cast

	default_maptext_x = 5
	modes = list(list("tag" = "LAY", name = "Lay", "color" = GLOW_COLOR_ICE), list("tag" = "HOLD", name = "Hold", "color" = "#ff6a3d"), list("tag" = "SKATE", name = "Skate", "color" = "#ff6a3d"))
	var/verglas_radius = 3
	var/telegraph_delay = 1.5 SECONDS
	var/spread_step = 0.1 SECONDS

/datum/action/cooldown/spell/verglas/get_impact_turfs(atom/center)
	return get_visible_area_turfs(get_turf(center), verglas_radius)

/datum/action/cooldown/spell/verglas/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	if(current_mode != VERGLAS_MODE_LAY)
		if(H.has_status_effect(/datum/status_effect/verglas_concentration))
			H.remove_status_effect(/datum/status_effect/verglas_concentration)
			return FALSE

		if(H.has_status_effect(/datum/status_effect/verglas_concentration/skate))
			H.remove_status_effect(/datum/status_effect/verglas_concentration/skate)
			return FALSE

	if(current_mode == VERGLAS_MODE_SKATE)
		var/turf/turf = get_turf(H)
		playsound(turf, 'sound/spellbooks/crystal.ogg', 80, TRUE)
		var/init = new /obj/effect/verglas/temp(turf)
		if(init)
			H.apply_status_effect(/datum/status_effect/verglas_concentration/skate)
			return TRUE
		return FALSE

	var/turf/centerpoint = get_turf(cast_on)
	if(!centerpoint)
		return FALSE

	var/turf/source_turf = get_turf(H)
	if(centerpoint.z > H.z)
		source_turf = get_step_multiz(source_turf, UP)
	if(centerpoint.z < H.z)
		source_turf = get_step_multiz(source_turf, DOWN)
	if(!(centerpoint in get_hear(cast_range, source_turf)))
		to_chat(H, span_warning("I can't cast where I can't see!"))
		return FALSE

	var/hold = (current_mode == VERGLAS_MODE_HOLD)
	var/list/rings = list()
	for(var/i in 0 to verglas_radius)
		rings += list(list())
	var/patch_size = 0
	for(var/turf/T in get_hear(verglas_radius, centerpoint))
		if(!(T in get_hear(cast_range, source_turf)))
			continue
		if(T.density)
			continue
		if(istype(T, /turf/open/water))
			continue
		var/ring = clamp(get_dist(centerpoint, T), 0, verglas_radius)
		var/list/band = rings[ring + 1]
		band += T
		patch_size++
		new /obj/effect/temp_visual/telegraph/ice(T, telegraph_delay + ring * spread_step)

	if(!patch_size)
		return TRUE
	var/datum/status_effect/verglas_concentration/concentration
	if(hold)
		concentration = H.apply_status_effect(/datum/status_effect/verglas_concentration, list(), centerpoint)
		if(!concentration)
			return TRUE
	for(var/i in 1 to length(rings))
		addtimer(CALLBACK(src, PROC_REF(form_ring), rings[i], hold, concentration, (i == 1) ? centerpoint : null, i == length(rings)), telegraph_delay + (i - 1) * spread_step)
	return TRUE

/datum/action/cooldown/spell/verglas/proc/form_ring(list/band, hold, datum/status_effect/verglas_concentration/concentration, turf/sound_turf, last)
	if(hold && QDELETED(concentration))
		return
	if(sound_turf)
		playsound(sound_turf, 'sound/spellbooks/crystal.ogg', 80, TRUE)
	for(var/turf/T as anything in band)
		if(T.density || (locate(/obj/effect/verglas) in T))
			continue
		var/obj/effect/verglas/ice = new(T, hold ? 0 : VERGLAS_DURATION)
		if(hold)
			concentration.tiles += ice
	if(hold && last && !length(concentration.tiles))
		qdel(concentration)

/obj/effect/verglas
	name = "verglas"
	desc = "A slick glaze of ice."
	icon = 'icons/effects/water.dmi'
	icon_state = "ice_floor"
	anchored = TRUE
	density = FALSE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	light_outer_range = 1
	light_color = GLOW_COLOR_ICE
	///turf fuel held back while the ice covers it
	var/fuel = 0

/obj/effect/verglas/Initialize(mapload, lifespan = 0)
	. = ..()
	var/turf/T = get_turf(src)
	RegisterSignal(T, COMSIG_ATOM_ENTERED, PROC_REF(on_entered))
	fuel = T.quench(TRUE)
	if(lifespan)
		QDEL_IN(src, lifespan)

/obj/effect/verglas/Destroy()
	var/turf/T = get_turf(src)
	UnregisterSignal(T, COMSIG_ATOM_ENTERED)
	T?.burn_power += fuel
	return ..()

/obj/effect/verglas/proc/on_entered(datum/source, atom/movable/AM, atom/old_loc)
	SIGNAL_HANDLER
	if(!isliving(AM))
		return
	var/mob/living/L = AM
	if(L.force_moving || L.throwing || L.buckled || L.IsImmobilized())
		return
	if(L.is_flying())
		return
	if(L.has_status_effect(/datum/status_effect/ice_slide))
		return
	var/slide_dir = get_dir(get_turf(old_loc), get_turf(L)) || L.dir
	if(!slide_dir)
		return
	L.apply_status_effect(/datum/status_effect/ice_slide, slide_dir)

/datum/status_effect/ice_slide
	id = "ice_slide"
	duration = -1
	tick_interval = 1
	alert_type = null
	var/slide_dir = 0

/datum/status_effect/ice_slide/on_creation(mob/living/new_owner, _slide_dir)
	slide_dir = _slide_dir
	. = ..()

/datum/status_effect/ice_slide/proc/steer(new_dir)
	var/turf/ahead = get_step(get_turf(owner), new_dir)
	if(!ahead || ahead.density)
		return
	slide_dir = new_dir
	owner.setDir(new_dir)

/datum/status_effect/ice_slide/tick()
	if(QDELETED(owner) || !slide_dir)
		qdel(src)
		return
	if(owner.force_moving || owner.throwing)
		return
	if(owner.is_flying() || owner.buckled || owner.IsImmobilized())
		qdel(src)
		return
	var/turf/here = get_turf(owner)
	if(!isturf(here) || !(locate(/obj/effect/verglas) in here))
		qdel(src)
		return
	var/turf/ahead = get_step(here, slide_dir)
	if(!ahead || ahead.density)
		qdel(src)
		return
	owner.set_glide_size(DELAY_TO_GLIDE_SIZE(SSfastprocess.wait))
	if(!step(owner, slide_dir))
		qdel(src)

/datum/status_effect/verglas_concentration
	id = "verglas_concentration"
	duration = -1
	alert_type = /atom/movable/screen/alert/status_effect/verglas_concentration
	var/list/tiles
	var/atom/field_center
	var/datum/beam/link_beam

/datum/status_effect/verglas_concentration/on_creation(mob/living/new_owner, list/field_tiles, atom/center)
	tiles = field_tiles
	field_center = center
	. = ..()

/datum/status_effect/verglas_concentration/on_apply()
	. = ..()
	RegisterSignal(owner, COMSIG_MOB_APPLY_DAMGE, PROC_REF(on_struck))
	RegisterSignal(owner, COMSIG_MOB_CAST_SPELL, PROC_REF(on_cast))
	if(field_center)
		link_beam = owner.Beam(field_center, "b_beam", 'icons/effects/beam.dmi', INFINITY, 32, /obj/effect/ebeam/verglas_link)
	owner.balloon_alert_to_viewers("<font color='#ff6a3d'>concentrating - fragile!</font>")

/datum/status_effect/verglas_concentration/on_remove()
	. = ..()
	QDEL_NULL(link_beam)
	field_center = null
	UnregisterSignal(owner, COMSIG_MOB_APPLY_DAMGE)
	UnregisterSignal(owner, COMSIG_MOB_CAST_SPELL)
	QDEL_LIST(tiles)
	to_chat(owner, span_warning("My concentration breaks and the verglas melts away!"))

/obj/effect/ebeam/verglas_link
	color = "#ff6a3d"

/datum/status_effect/verglas_concentration/proc/on_struck(mob/source, damage, damagetype, def_zone)
	SIGNAL_HANDLER
	if(!damage)
		return
	owner.remove_status_effect(/datum/status_effect/verglas_concentration)

/datum/status_effect/verglas_concentration/proc/on_cast(mob/source, datum/action/cooldown/spell/spell, atom/cast_on)
	SIGNAL_HANDLER
	if(istype(spell, /datum/action/cooldown/spell/verglas))
		return
	owner.remove_status_effect(/datum/status_effect/verglas_concentration)

/atom/movable/screen/alert/status_effect/verglas_concentration
	name = "Verglas Concentration"
	desc = "I am concentrating to hold the verglas in place. A single blow or casting another spell will shatter it."
	icon_state = "debuff"

/datum/status_effect/verglas_concentration/skate/on_apply()
	. = ..()
	RegisterSignal(owner, COMSIG_MOVABLE_TURF_ENTERED, PROC_REF(on_enter))

/datum/status_effect/verglas_concentration/skate/on_remove()
	. = ..()
	UnregisterSignal(owner, COMSIG_MOVABLE_TURF_ENTERED)

/datum/status_effect/verglas_concentration/skate/proc/on_enter(mob/living/carbon/human/H, turf/entered)
	if(!(locate(/obj/effect/verglas/temp) in entered))
		owner.remove_status_effect(/datum/status_effect/verglas_concentration/skate)

/datum/status_effect/verglas_concentration/skate/tick()
	. = ..()
	if(owner.is_in_combat()) // if you're ever "in combat" it breaks
		owner.remove_status_effect(/datum/status_effect/verglas_concentration/skate)
	if(!owner.stamina_add(2))
		owner.remove_status_effect(/datum/status_effect/verglas_concentration/skate)

/obj/effect/verglas/temp/Initialize(mapload, lifespan = 0)
	. = ..(mapload, lifespan || VERGLAS_SKATE_LIFESPAN)
	RegisterSignal(get_turf(src), COMSIG_ATOM_EXIT, PROC_REF(on_exit))

/obj/effect/verglas/temp/proc/on_exit(turf/exited, atom/movable/exiting, atom/newloc)
	SIGNAL_HANDLER
	var/mob/living/carbon/human/H = exiting
	if(ishuman(exiting) && H.has_status_effect(/datum/status_effect/verglas_concentration))
		new /obj/effect/verglas/temp(get_turf(newloc))

/obj/effect/verglas/temp/Destroy()
	UnregisterSignal(get_turf(src),	COMSIG_ATOM_EXIT)
	return ..()

#undef VERGLAS_MODE_LAY
#undef VERGLAS_MODE_HOLD
#undef VERGLAS_MODE_SKATE
#undef VERGLAS_SKATE_LIFESPAN
#undef VERGLAS_DURATION
