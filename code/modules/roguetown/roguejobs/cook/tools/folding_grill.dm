/obj/item/folding_grill_stored
	name = "folding grill"
	desc = "A fold-out iron grill, made for cooking beneath the open sky in good company. Be it the deep woods of Dendor, the shores of Abyssor's realm, \
	or the high walls of a keep beneath Astrata's bright light, the fire burns best with friends gathered around it. \
	Just remember to invite plenty of them, and to buy the ale."
	icon = 'icons/roguetown/misc/gadgets.dmi'
	icon_state = "grill_lock"
	w_class = WEIGHT_CLASS_NORMAL
	grid_width = 64
	grid_height = 64
	resistance_flags = FIRE_PROOF
	smeltresult = /obj/item/ingot/iron
	var/stored_fuel = 0

/obj/item/folding_grill_stored/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Middle-click folds it up for carrying, putting out the fire. The fuel stays inside and whatever was on the grill falls out.")

/obj/item/folding_grill_stored/attack_self(mob/user)
	. = ..()
	var/turf/target_turf = get_step(user, user.dir)
	if(!isopenturf(target_turf) || target_turf.is_blocked_turf(TRUE) || (locate(/mob/living) in target_turf))
		to_chat(user, span_danger("I can't set the grill up here!"))
		return
	user.visible_message(span_notice("[user] begins unfolding [src]."), span_notice("I begin unfolding [src]."))
	if(!do_after(user, 2 SECONDS, target = src))
		return
	if(QDELETED(src) || get_step(user, user.dir) != target_turf || target_turf.is_blocked_turf(TRUE) || (locate(/mob/living) in target_turf))
		to_chat(user, span_danger("I can't set the grill up here!"))
		return
	var/obj/machinery/light/rogue/folding_grill/grill = new(target_turf)
	grill.fueluse = min(stored_fuel, 30 MINUTES)
	grill.update_icon()
	qdel(src)
	return TRUE

/obj/machinery/light/rogue/folding_grill
	name = "folding grill"
	desc = "A fold-out iron grill, made for cooking beneath the open sky in good company. Be it the deep woods of Dendor, the shores of Abyssor's realm, \
	or the high walls of a keep beneath Astrata's bright light, the fire burns best with friends gathered around it. \
	Just remember to invite plenty of them, and to buy the ale."
	icon = 'icons/roguetown/misc/gadgets.dmi'
	icon_state = "grill_unlock"
	base_state = "grill"
	density = TRUE
	anchored = TRUE
	layer = TABLE_LAYER
	on = FALSE
	roundstart_forbid = TRUE
	brightness = 5
	bulb_colour = "#ffa35c"
	fueluse = 30 MINUTES
	max_integrity = 100
	soundloop = /datum/looping_sound/fireloop

/obj/machinery/light/rogue/folding_grill/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/storage/concrete/grid/food/cooking/grill)
	AddComponent(/datum/component/container_craft, get_container_craft_family(/datum/container_craft/grill))
	AddComponent(/datum/component/food_burner, 2 MINUTES, TRUE, CALLBACK(src, PROC_REF(can_burn)))
	update_icon()

/obj/machinery/light/rogue/folding_grill/Destroy()
	emptyGrill()
	return ..()

/obj/machinery/light/rogue/folding_grill/proc/can_burn()
	return on

/obj/machinery/light/rogue/folding_grill/seton(s)
	var/was_on = on
	. = ..()
	if(on && !was_on)
		on_ignited()

/obj/machinery/light/rogue/folding_grill/on_ignited()
	SEND_SIGNAL(src, COMSIG_STORAGE_CLOSED)

/obj/machinery/light/rogue/folding_grill/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Left-click with food to lay it on the grill. Left-click with an empty hand to see what is on it.")
	. += span_info("Middle-click folds it up for carrying, putting out the fire. The fuel stays inside and whatever was on the grill falls out. Folding a lit grill takes longer and burns bare hands.")

/obj/machinery/light/rogue/folding_grill/attackby(obj/item/W, mob/living/user, params)
	if(W.firefuel || (W.item_flags & ABSTRACT) || HAS_TRAIT(W, TRAIT_NODROP))
		return ..()
	if(SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, W, user, FALSE, FALSE))
		return TRUE
	if(!user.cmode && cookware_accepts_ingredient(src, W))
		to_chat(user, span_warning("There's no room left on [src]."))
		return TRUE
	return ..()

/obj/machinery/light/rogue/folding_grill/attack_hand(mob/user)
	. = ..()
	if(.)
		return
	if(length(contents))
		SEND_SIGNAL(src, COMSIG_TRY_STORAGE_SHOW, user, TRUE)
		return TRUE

/obj/machinery/light/rogue/folding_grill/MouseDrop(mob/over, src_location, over_location, src_control, over_control, params)
	. = ..()
	if(istype(over) && over == usr && over.CanReach(src))
		SEND_SIGNAL(src, COMSIG_TRY_STORAGE_SHOW, over, TRUE)

/obj/machinery/light/rogue/folding_grill/Crossed(atom/movable/AM, oldLoc)
	return

/obj/machinery/light/rogue/folding_grill/update_icon()
	var/static/list/slot_offsets = list(
		list(-5, 7),
		list(5, 7),
		list(-5, 3),
		list(5, 3),
		list(-5, -1),
		list(5, -1),
	)
	if(on)
		icon_state = "[base_state]_fire"
	else
		icon_state = "[base_state]_unlock"
	cut_overlays()
	var/slot = 1
	for(var/obj/item/food in contents)
		if(slot > length(slot_offsets))
			break
		var/list/offset = slot_offsets[slot]
		var/mutable_appearance/food_overlay = mutable_appearance(food.icon, food.icon_state)
		food_overlay.color = food.color
		food_overlay.transform *= 0.6
		food_overlay.pixel_x = offset[1]
		food_overlay.pixel_y = offset[2]
		add_overlay(food_overlay)
		slot++

/obj/machinery/light/rogue/folding_grill/proc/emptyGrill()
	if(length(contents))
		SEND_SIGNAL(src, COMSIG_TRY_STORAGE_QUICK_EMPTY, drop_location())

/obj/machinery/light/rogue/folding_grill/MiddleClick(mob/user, params)
	. = ..()
	if(.)
		return
	if(!isliving(user) || !user.CanReach(src) || user.incapacitated())
		return
	var/was_lit = on
	if(was_lit)
		user.visible_message(span_notice("[user] begins folding up [src]. It's still hot!"), span_warning("I begin folding up [src]. It's still hot!"))
	else
		user.visible_message(span_notice("[user] begins folding up [src]."), span_notice("I begin folding up [src]."))
	if(!do_after(user, was_lit ? 4 SECONDS : 2 SECONDS, target = src))
		return
	if(QDELETED(src))
		return
	if(was_lit && ishuman(user))
		var/mob/living/carbon/human/H = user
		if(H.gloves)
			to_chat(H, span_notice("My gloves keep the heat off my hands."))
		else
			var/obj/item/bodypart/affecting = H.get_bodypart("[(H.active_hand_index % 2 == 0) ? "r" : "l" ]_arm")
			to_chat(H, span_warning("HOT! I burned myself!"))
			if(affecting && affecting.receive_damage(0, 5))
				H.update_damage_overlays()
	foldUp(user)
	return TRUE

/obj/machinery/light/rogue/folding_grill/proc/foldUp(mob/user)
	emptyGrill()
	if(on)
		extinguish()
	var/obj/item/folding_grill_stored/folded = new(drop_location())
	folded.stored_fuel = fueluse
	if(user && !user.put_in_hands(folded))
		folded.forceMove(drop_location())
	qdel(src)
