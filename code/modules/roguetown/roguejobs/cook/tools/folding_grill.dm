/obj/item/folding_grill
	name = "folding grill"
	desc = "A fold-out iron grill, made for cooking beneath the open sky in good company. Be it the deep woods of Dendor, the shores of Abyssor's realm, \
	or the high walls of a keep beneath Astrata's bright light, the fire burns best with friends gathered around it. \
	Just remember to invite plenty of them, and to buy the ale."
	icon = 'icons/roguetown/misc/gadgets.dmi'
	icon_state = "grill_lock"
	w_class = WEIGHT_CLASS_NORMAL
	grid_width = 64
	grid_height = 96
	resistance_flags = FIRE_PROOF
	smeltresult = /obj/item/ingot/iron
	var/stored_fuel = 0

/obj/item/folding_grill/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Middle-click folds it up for carrying, putting out the fire; the fuel stays inside and whatever was on the rack falls out.")

/obj/item/folding_grill/attack_self(mob/user)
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
	var/obj/machinery/light/rogue/hearth/folding_grill/grill = new(target_turf)
	grill.fueluse = min(stored_fuel, 30 MINUTES)
	grill.update_icon()
	qdel(src)
	return TRUE

/// The pan built into the grill. Invisible on its own: only the food laid on it is drawn over the grill sprite.
/obj/item/cooking/pan/grill_rack
	name = "grate"
	desc = "The grate of a folding grill."
	icon_state = null

/obj/machinery/light/rogue/hearth/folding_grill
	name = "folding grill"
	desc = "A fold-out iron grill, made for cooking beneath the open sky in good company. Be it the deep woods of Dendor, the shores of Abyssor's realm, \
	or the high walls of a keep beneath Astrata's bright light, the fire burns best with friends gathered around it. \
	Just remember to invite plenty of them, and to buy the ale."
	icon = 'icons/roguetown/misc/gadgets.dmi'
	icon_state = "grill_unlock"
	base_state = "grill"
	brightness = 5
	bulb_colour = "#ffa35c"
	fueluse = 30 MINUTES
	max_integrity = 100

/obj/machinery/light/rogue/hearth/folding_grill/Initialize(mapload)
	. = ..()
	attachment = new /obj/item/cooking/pan/grill_rack(src)
	update_icon()

/obj/machinery/light/rogue/hearth/folding_grill/Destroy()
	drop_rack_contents()
	QDEL_NULL(attachment)
	return ..()

/obj/machinery/light/rogue/hearth/folding_grill/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Middle-click folds it up for carrying, putting out the fire; the fuel stays inside and whatever was on the rack falls out.")

/obj/machinery/light/rogue/hearth/folding_grill/update_icon()
	cut_overlays()
	icon_state = on ? "[base_state]_fire" : "[base_state]_unlock"
	if(attachment)
		var/obj/item/rack = attachment
		rack.pixel_x = 0
		rack.pixel_y = 0
		add_overlay(new /mutable_appearance(rack))

/obj/machinery/light/rogue/hearth/folding_grill/take_attachment(mob/user)
	return FALSE

/obj/machinery/light/rogue/hearth/folding_grill/proc/drop_rack_contents()
	if(attachment && length(attachment.contents))
		SEND_SIGNAL(attachment, COMSIG_TRY_STORAGE_QUICK_EMPTY, drop_location())
		update_icon()

/obj/machinery/light/rogue/hearth/folding_grill/MiddleClick(mob/user, params)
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
		var/obj/item/bodypart/affecting = H.get_bodypart("[(H.active_hand_index % 2 == 0) ? "r" : "l" ]_arm")
		to_chat(H, span_warning("HOT! I burned myself!"))
		if(affecting && affecting.receive_damage(0, 5))
			H.update_damage_overlays()
	fold_up(user)
	return TRUE

/obj/machinery/light/rogue/hearth/folding_grill/proc/fold_up(mob/user)
	drop_rack_contents()
	if(on)
		extinguish()
	var/obj/item/folding_grill/folded = new(drop_location())
	folded.stored_fuel = fueluse
	if(user && !user.put_in_hands(folded))
		folded.forceMove(drop_location())
	qdel(src)
