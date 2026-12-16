#define SAWMILL_TRAY_CAPACITY 20
#define SAWMILL_FEED_ANIM_TIME (0.8 SECONDS)
#define SAWMILL_SAFE_ENGINEERING 3

/obj/structure/sawmill
	name = "mechanical sawmill"
	desc = "A complex contraption of gears, belts, and a large bandsaw blade. It can be used to cut logs into planks with ease; just.. don't stick your hand in it."
	icon = 'icons/obj/sawmill.dmi'
	icon_state = "logsplitter"
	anchored = TRUE
	density = TRUE
	climbable = TRUE
	max_integrity = 400
	rotation_structure = TRUE
	initialize_dirs = CONN_DIR_FORWARD | CONN_DIR_RIGHT | CONN_DIR_FLIP | CONN_DIR_Z_DOWN
	debris = list(/obj/item/roguegear = 2, /obj/item/natural/wood/plank = 4, /obj/item/ingot/iron = 1)

	var/obj/structure/sawmill_tray/tray
	var/obj/effect/overlay/sawmill_feed/feed_effect

	var/working = FALSE
	var/setting_dowels = FALSE
	var/obj/item/current_item
	var/progress = 0
	var/rotations_required = 8
	var/empty_alert = FALSE
	var/visual_key

	var/static/list/saw_recipes = list(
		/obj/item/grown/log/tree = list("planks" = 6, "dowels" = 8, "work" = 80),
		/obj/item/grown/log/tree/small = list("planks" = 3, "dowels" = 4, "work" = 40),
		/obj/item/natural/wood/plank = list("planks" = 0, "dowels" = 3, "work" = 16),
		/obj/item/grown/log/tree/stick = list("planks" = 0, "dowels" = 1, "work" = 8),
	)

/obj/structure/sawmill/Initialize(mapload)
	. = ..()
	tray = new(get_step(src, EAST))
	tray.parent = src
	feed_effect = new(null)
	vis_contents += feed_effect
	var/static/list/loc_connections = list(
		COMSIG_ATOM_EXITED = PROC_REF(on_loc_contents_changed),
		COMSIG_ATOM_ENTERED = PROC_REF(on_loc_contents_changed),
	)
	AddElement(/datum/element/connect_loc, loc_connections)
	START_PROCESSING(SSobj, src)

/obj/structure/sawmill/Destroy()
	STOP_PROCESSING(SSobj, src)
	current_item = null
	vis_contents -= feed_effect
	QDEL_NULL(feed_effect)
	QDEL_NULL(tray)
	return ..()

/obj/structure/sawmill/examine(mob/user)
	. = ..()
	. += span_notice(working ? "It is switched <b>on</b>." : "It is switched <b>off</b>.")
	if(has_power_flow())
		. += span_notice("RPM: [rotations_per_minute]")
	else
		. += span_warning("It is not drawing any rotational power.")
	. += span_info("It is set to cut [setting_dowels ? "dowels" : "planks"].")

/obj/structure/sawmill/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Left-click it with an empty hand to switch it on or off. Right-click it with an empty hand to switch between planks and dowels.")
	. += span_info("Below Journeyman Engineering, handling it while it runs can catch your hand in the blade.")
	. += span_info("It cuts wood loaded into the tray beside it and drops the result on its own tile. It needs a powered rotational network at [rotations_required] RPM or more, and cuts faster at higher RPM.")
	. += span_info("Planks: a log gives 6, a small log gives 3. Dowels: a log gives 8, a small log gives 4, a plank gives 3, a stick gives 1.")
	. += span_info("Climbing over it while it runs will injure your legs. A grabbed person can be forced onto the running blade.")

/obj/structure/sawmill/attack_hand(mob/user)
	. = ..()
	if(.)
		return
	toggle_machine(user)

/obj/structure/sawmill/attack_right(mob/user, list/modifiers)
	. = ..()
	if(.)
		return
	if(user.get_active_held_item())
		return
	toggle_production(user)
	return TRUE

/obj/structure/sawmill/attackby(obj/item/I, mob/living/user, list/modifiers)
	if(!istype(I, /obj/item/grabbing) || !is_spinning())
		return ..()
	var/obj/item/grabbing/grab = I
	var/mob/living/carbon/victim = grab.grabbed
	if(!istype(victim))
		return ..()
	user.visible_message(span_danger("[user] starts forcing [victim] onto [src]!"), span_danger("You start forcing [victim] onto [src]!"))
	if(!do_after(user, 10 SECONDS, src))
		return TRUE
	if(QDELETED(grab) || grab.grabbed != victim || !is_spinning())
		return TRUE
	playsound(src, pick('sound/combat/gib (1).ogg', 'sound/combat/gib (2).ogg'), 200, FALSE, 3)
	if(user.get_skill_level(/datum/skill/craft/engineering) < SAWMILL_SAFE_ENGINEERING && prob(50))
		user.visible_message(span_danger("[user] gets an arm caught in [src] instead!"), span_danger("You get your arm caught in [src]!"))
		user.apply_damage(4 * max(1, rotations_per_minute / 8), BRUTE, active_hand_zone(user))
		return TRUE
	victim.visible_message(span_danger("[victim] is forced onto [src]'s blade!"), span_userdanger("You are forced onto [src]'s blade!"))
	victim.apply_damage(10 * (rotations_per_minute / 8), BRUTE, BODY_ZONE_CHEST)
	victim.emote("painscream")
	return TRUE

/obj/structure/sawmill/Crossed(atom/movable/AM, oldloc)
	. = ..()
	if(!ishuman(AM) || !is_spinning())
		return
	var/mob/living/carbon/human/H = AM
	if(H.movement_type & (FLYING|FLOATING))
		return
	playsound(src, pick('sound/combat/gib (1).ogg', 'sound/combat/gib (2).ogg'), 200, FALSE, 3)
	var/list/legs = list()
	for(var/zone in list(BODY_ZONE_L_LEG, BODY_ZONE_R_LEG))
		var/obj/item/bodypart/leg = H.get_bodypart(zone)
		if(leg)
			legs += leg
	if(!length(legs))
		H.visible_message(span_danger("[H] falls onto [src]'s blade!"), span_userdanger("You fall onto [src]'s blade!"))
		H.apply_damage(10 * (rotations_per_minute / 8), BRUTE, BODY_ZONE_CHEST)
		var/obj/item/bodypart/chest = H.get_bodypart(BODY_ZONE_CHEST)
		chest?.add_wound(/datum/wound/slash/disembowel)
		H.emote("painscream")
		return
	var/obj/item/bodypart/caught = pick(legs)
	H.visible_message(span_danger("[H] gets a leg caught in [src]'s blade!"), span_userdanger("You get a leg caught in [src]'s blade!"))
	if(prob(25))
		caught.dismember(skip_checks = TRUE)
	else
		caught.add_wound(/datum/wound/slash/large)
	H.emote("painscream")

/obj/structure/sawmill/process()
	if(!working)
		return
	if(!tray || !is_spinning())
		update_visuals()
		return
	if(QDELETED(current_item) || current_item.loc != tray || !get_yield(current_item))
		current_item = find_sawable()
		progress = 0
	if(!current_item)
		notify_empty()
		update_visuals()
		return
	empty_alert = FALSE
	progress += rotations_per_minute
	var/list/recipe = saw_recipes[current_item.type]
	if(progress >= recipe["work"])
		saw_current()
	update_visuals()

/obj/structure/sawmill/proc/get_yield(obj/item/candidate)
	var/list/recipe = saw_recipes[candidate.type]
	if(!recipe)
		return 0
	return recipe[setting_dowels ? "dowels" : "planks"]

/obj/structure/sawmill/proc/find_sawable()
	if(!tray)
		return null
	for(var/obj/item/candidate in tray)
		if(get_yield(candidate))
			return candidate
	return null

/obj/structure/sawmill/proc/saw_current()
	var/amount = get_yield(current_item)
	var/single_type = setting_dowels ? /obj/item/grown/log/tree/stick/dowel : /obj/item/natural/wood/plank
	var/bundle_type = setting_dowels ? /obj/item/natural/bundle/stick/dowel : /obj/item/natural/bundle/plank
	qdel(current_item)
	current_item = null
	progress = 0
	playsound(src, 'sound/foley/sawing.ogg', 80, TRUE, -1)
	flick("+log_feed", feed_effect)
	addtimer(CALLBACK(src, PROC_REF(deposit_output), single_type, bundle_type, amount), SAWMILL_FEED_ANIM_TIME)
	if(!find_sawable())
		notify_empty()

/obj/structure/sawmill/proc/deposit_output(single_type, bundle_type, amount)
	var/turf/output_turf = get_turf(src)
	if(!output_turf)
		return
	for(var/obj/item/loose in output_turf)
		if(loose.type == single_type)
			amount++
			qdel(loose)
	for(var/obj/item/natural/bundle/existing in output_turf)
		if(amount <= 0)
			break
		if(existing.type != bundle_type || existing.amount >= existing.maxamount)
			continue
		var/added = min(amount, existing.maxamount - existing.amount)
		existing.amount += added
		existing.update_bundle()
		amount -= added
	while(amount >= 2)
		var/obj/item/natural/bundle/fresh = new bundle_type(output_turf)
		fresh.amount = min(amount, fresh.maxamount)
		fresh.update_bundle()
		amount -= fresh.amount
	if(amount == 1)
		new single_type(output_turf)
	update_visuals()

/obj/structure/sawmill/proc/has_output()
	for(var/obj/item/product in loc)
		if(istype(product, /obj/item/natural/wood/plank) || istype(product, /obj/item/natural/bundle/plank))
			return TRUE
		if(istype(product, /obj/item/grown/log/tree/stick/dowel) || istype(product, /obj/item/natural/bundle/stick/dowel))
			return TRUE
	return FALSE

/obj/structure/sawmill/proc/on_loc_contents_changed(datum/source, atom/movable/changed)
	SIGNAL_HANDLER
	if(changed == src || !isitem(changed))
		return
	update_visuals()

/obj/structure/sawmill/proc/notify_empty()
	if(empty_alert)
		return
	empty_alert = TRUE
	playsound(src, 'sound/items/steamrelease.ogg', 100, FALSE)

/obj/structure/sawmill/proc/has_power_flow()
	return rotation_network && !rotation_network.overstressed && rotations_per_minute

/obj/structure/sawmill/proc/is_spinning()
	return working && has_power_flow() && rotations_per_minute >= rotations_required

/obj/structure/sawmill/proc/stop_work()
	working = FALSE
	current_item = null
	progress = 0
	update_visuals()

/obj/structure/sawmill/proc/update_visuals()
	var/spinning = is_spinning() ? TRUE : FALSE
	var/output = has_output()
	var/new_key = "[spinning]-[output]"
	if(new_key == visual_key)
		return
	visual_key = new_key
	cut_overlays()
	if(output)
		add_overlay(mutable_appearance(icon, "+finished_planks"))
	if(spinning)
		add_overlay(mutable_appearance(icon, "+sawing"))

/obj/structure/sawmill/update_animation_effect()
	update_visuals()

/obj/structure/sawmill/set_rotations_per_minute(speed)
	. = ..()
	if(!.)
		return
	if(!speed && working)
		stop_work()
	set_stress_use(64 * (speed / 8))
	update_visuals()

/obj/structure/sawmill/rotation_break()
	if(working)
		stop_work()
	return ..()

/obj/structure/sawmill/proc/active_hand_zone(mob/living/user)
	if(user?.active_hand_index == 1)
		return BODY_ZONE_L_ARM
	return BODY_ZONE_R_ARM

/obj/structure/sawmill/proc/catch_hand(mob/living/user)
	if(!is_spinning())
		return FALSE
	var/engineering_skill = user.get_skill_level(/datum/skill/craft/engineering)
	if(engineering_skill >= SAWMILL_SAFE_ENGINEERING || !prob(10))
		return FALSE
	user.visible_message(span_danger("[user] gets a hand caught in [src]'s blade!"), span_danger("You get your hand caught in [src]'s blade!"))
	user.apply_damage(max(2, round((4 * max(1, rotations_per_minute / 8)) / max(1, engineering_skill), 1)), BRUTE, active_hand_zone(user))
	playsound(src, 'sound/foley/sawing.ogg', 100, FALSE)
	return TRUE

/obj/structure/sawmill/proc/toggle_production(mob/living/user)
	if(!istype(user) || !user.Adjacent(src))
		return
	var/new_product = setting_dowels ? "planks" : "dowels"
	user.visible_message(span_notice("[user] starts to set [src] to cut [new_product]."), span_notice("You start to set [src] to cut [new_product]."))
	if(!do_after(user, 1.2 SECONDS, src))
		return
	if(catch_hand(user))
		return
	setting_dowels = !setting_dowels
	current_item = null
	progress = 0
	empty_alert = FALSE
	to_chat(user, span_notice("You set [src] to cut [new_product]."))

/obj/structure/sawmill/proc/toggle_machine(mob/living/user)
	if(!istype(user) || !user.Adjacent(src))
		return
	if(!working && !has_power_flow())
		to_chat(user, span_warning("[src] has no rotational power to draw on."))
		return
	var/was_working = working
	user.visible_message(span_notice("[user] starts to [was_working ? "shut down" : "start up"] [src]."), span_notice("You start to [was_working ? "shut down" : "start up"] [src]."))
	if(!do_after(user, 1.2 SECONDS, src))
		return
	if(was_working && catch_hand(user))
		return
	if(working)
		stop_work()
		to_chat(user, span_notice("You shut down [src]."))
	else
		working = TRUE
		empty_alert = FALSE
		update_visuals()
		to_chat(user, span_notice("You start up [src]."))

/obj/effect/overlay/sawmill_feed
	icon = 'icons/obj/sawmill.dmi'
	icon_state = null
	vis_flags = VIS_INHERIT_ID | VIS_INHERIT_LAYER | VIS_INHERIT_PLANE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/obj/structure/sawmill_tray
	name = "sawmill hopper"
	desc = "A lidless material hopper that feeds the sawmill."
	icon = 'icons/obj/sawmill.dmi'
	icon_state = "logtray"
	anchored = TRUE
	density = FALSE
	layer = BELOW_OBJ_LAYER
	resistance_flags = INDESTRUCTIBLE
	var/obj/structure/sawmill/parent
	var/capacity = SAWMILL_TRAY_CAPACITY

/obj/structure/sawmill_tray/Destroy()
	var/turf/drop_turf = get_turf(src)
	for(var/obj/item/held in src)
		if(drop_turf)
			held.forceMove(drop_turf)
		else
			qdel(held)
	if(parent?.tray == src)
		parent.tray = null
	parent = null
	return ..()

/obj/structure/sawmill_tray/examine(mob/user)
	. = ..()
	. += span_info("It holds [length(contents)] of [capacity] pieces of wood.")

/obj/structure/sawmill_tray/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Left-click it with a log, small log, plank or stick to load it. Right-click it with an empty hand to take the last piece back out.")

/obj/structure/sawmill_tray/proc/accepts(obj/item/candidate)
	return parent && parent.saw_recipes[candidate.type]

/obj/structure/sawmill_tray/attackby(obj/item/I, mob/living/user, list/modifiers)
	if(!accepts(I))
		return ..()
	if(length(contents) >= capacity)
		to_chat(user, span_warning("[src] is full."))
		return TRUE
	if(!user.transferItemToLoc(I, src))
		return TRUE
	user.visible_message(span_notice("[user] loads [I] onto [src]."), span_notice("You load [I] onto [src]."))
	playsound(src, 'sound/foley/dropsound/wooden_drop.ogg', 70, TRUE, -1)
	return TRUE

/obj/structure/sawmill_tray/attack_right(mob/user, list/modifiers)
	. = ..()
	if(.)
		return
	if(user.get_active_held_item() || !user.Adjacent(src))
		return
	if(!length(contents))
		to_chat(user, span_warning("[src] is empty."))
		return TRUE
	var/obj/item/taken = contents[length(contents)]
	taken.forceMove(drop_location())
	user.put_in_hands(taken)
	to_chat(user, span_notice("You take [taken] off [src]."))
	return TRUE

/obj/structure/sawmill_tray/Entered(atom/movable/AM, atom/oldLoc)
	. = ..()
	update_fill()

/obj/structure/sawmill_tray/Exited(atom/movable/AM, atom/newLoc)
	. = ..()
	update_fill()

/obj/structure/sawmill_tray/proc/update_fill()
	cut_overlays()
	var/held = length(contents)
	if(!held)
		return
	var/level = clamp(CEILING(held * 3 / capacity, 1), 1, 3)
	add_overlay(mutable_appearance(icon, "+logs_[level]"))

#undef SAWMILL_TRAY_CAPACITY
#undef SAWMILL_FEED_ANIM_TIME
#undef SAWMILL_SAFE_ENGINEERING
