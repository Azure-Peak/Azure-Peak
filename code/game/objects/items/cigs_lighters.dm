//cleansed 9/15/2012 17:48

/*
CONTAINS:
MATCHEStype_butt
CIGARETTES
CIGARS
SMOKING PIPES
CHEAP LIGHTERS
ZIPPO

CIGARETTE PACKETS ARE IN FANCY.DM
*/

///////////
//MATCHES//
///////////
/obj/item/match
	name = "match"
	desc = ""
	icon = 'icons/obj/cigarettes.dmi'
	icon_state = "match_unlit"
	var/lit = FALSE
	var/burnt = FALSE
	var/smoketime = 15 // 10 seconds
	w_class = WEIGHT_CLASS_TINY
	heat = 1000
	grind_results = list(/datum/reagent/phosphorus = 2)

/obj/item/match/process()
	smoketime--
	if(smoketime < 1)
		matchburnout()
	else
		open_flame(heat)

/obj/item/match/fire_act(added, maxstacks)
	matchignite()

/obj/item/match/spark_act()
	fire_act()

/obj/item/match/get_mechanics_examine(mob/user)
	. = ..()
	. += IGNITER_HINT

/obj/item/match/proc/matchignite()
	if(!lit && !burnt)

		playsound(src, "sound/items/match.ogg", 100, FALSE)
		lit = TRUE
		icon_state = "match_lit"

		damtype = "fire"
		force = 3
		set_light(3)
		hitsound = list('sound/blank.ogg')
		name = "lit [initial(name)]"
		desc = ""
		attack_verb = list("burnt","singed")
		START_PROCESSING(SSobj, src)

/obj/item/match/proc/matchburnout()
	if(lit)
		lit = FALSE
		burnt = TRUE
		set_light(0)
		damtype = "brute"
		force = initial(force)
		icon_state = "match_burnt"
		item_state = "cigoff"
		name = "burnt [initial(name)]"
		desc = ""
		attack_verb = list("flicked")
		STOP_PROCESSING(SSobj, src)

/obj/item/match/extinguish()
	matchburnout()

/obj/item/match/dropped(mob/user)
	matchburnout()
	. = ..()

/obj/item/match/afterattack(atom/movable/A, mob/user, proximity)
	. = ..()
	if(!proximity)
		return
	var/obj/O = A
	if(lit && !burnt && (user.cmode || !(isturf(A) || (isobj(A) && (O.resistance_flags & FLAMMABLE)))))
		A.spark_act()
		user.log_arson(A, src)

/obj/item/match/attack(mob/living/carbon/M, mob/living/carbon/user)
	if(!isliving(M))
		return
//	if(lit && M.ignite_mob())
//		message_admins("[ADMIN_LOOKUPFLW(user)] set [key_name_admin(M)] on fire with [src] at [AREACOORD(user)]")
//		log_game("[key_name(user)] set [key_name(M)] on fire with [src] at [AREACOORD(user)]")
	if(light_cig(M, user))
		return TRUE
	return ..()

/obj/item/proc/help_light_cig(mob/living/M)
	var/mask_item = M.get_item_by_slot(SLOT_MOUTH)
	if(istype(mask_item, /obj/item/clothing/mask/cigarette))
		return mask_item

/obj/item/proc/light_cig(mob/living/M, mob/living/user, flavor_text)
	if(user.zone_selected != BODY_ZONE_PRECISE_MOUTH || !get_temperature())
		return FALSE
	var/obj/item/clothing/mask/cigarette/cig = help_light_cig(M)
	if(!cig || cig == src)
		return FALSE
	if(cig.lit)
		to_chat(user, span_warning("[cig] is already lit!"))
	else if(M == user)
		cig.attackby(src, user)
	else
		cig.light(flavor_text || span_notice("[user] holds [src] out for [M], and lights [M.p_their()] [cig.name]."))
	return TRUE

/obj/item/match/get_temperature()
	return lit * heat

/obj/item/match/firebrand
	name = "firebrand"
	desc = ""
	smoketime = 20 //40 seconds
	grind_results = list(/datum/reagent/carbon = 2)

/obj/item/match/firebrand/Initialize(mapload)
	. = ..()
	matchignite()

//////////////////
//FINE SMOKABLES//
//////////////////
/obj/item/clothing/mask/cigarette
	name = "cigarette"
	desc = ""
	icon_state = "cigoff"
	throw_speed = 0.5
	item_state = "cigoff"
	w_class = WEIGHT_CLASS_TINY
	body_parts_covered = null
	grind_results = list()
	slot_flags = ITEM_SLOT_MOUTH
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/mouth_items.dmi'
	icon = 'icons/roguetown/items/lighting.dmi'
	heat = 1000
	spitoutmouth = FALSE
	light_outer_range = 1
	light_system = MOVABLE_LIGHT
	light_color = "#f5a885"
	light_on = FALSE

	grid_width = 32
	grid_height = 32

	var/dragtime = 100
	var/nextdragtime = 0
	var/nextpuff = 0
	/// alt sprite state
	var/upright = FALSE
	var/lit = FALSE
	var/starts_lit = FALSE
	var/icon_on = "cigon"	//Note - these are in masks.dmi not in cigarette.dmi
	var/icon_off = "cigoff"
	var/type_butt = /obj/item/cigbutt
	var/lastHolder = null
	/// The amount of time a smokeable will last for. Be careful: the higher the time, the less will be put into the mob per tick.
	var/smoketime = 180 // 1 is 2 seconds, so a single cigarette will last 6 minutes.
	var/chem_volume = 30
	var/smoke_all = TRUE /// Should we smoke all of the chems in the cig before it runs out. Splits each puff to take a portion of the overall chems so by the end you'll always have consumed all of the chems inside.
	var/list/list_reagents = list(/datum/reagent/drug/westleach = 15)

/obj/item/clothing/mask/cigarette/Initialize(mapload)
	. = ..()
	create_reagents(chem_volume, INJECTABLE | NO_REACT)
	if(list_reagents)
		reagents.add_reagent_list(list_reagents)
	if(starts_lit)
		light()
	AddComponent(/datum/component/knockoff,90,list(BODY_ZONE_PRECISE_MOUTH),list(SLOT_MOUTH))//90% to knock off when wearing a mask

/obj/item/clothing/mask/cigarette/update_icon_state()
	. = ..()
	if(lit)
		icon_state = icon_on
		item_state = icon_on
	else
		icon_state = icon_off
		item_state = icon_off
	return ..()

/obj/item/clothing/mask/cigarette/Destroy()
	STOP_PROCESSING(SSobj, src)
	. = ..()

/obj/item/clothing/mask/cigarette/attackby(obj/item/W, mob/user, params)
	if(!lit && smoketime > 0)
		var/lighting_text = W.ignition_effect(src, user)
		if(lighting_text)
			light(lighting_text)
	else
		return ..()

/obj/item/clothing/mask/cigarette/proc/light(flavor_text = null)
	if(lit)
		return
	if(smoketime <= 0)
		return
	if(!(flags_1 & INITIALIZED_1))
		icon_state = icon_on
		item_state = icon_on
		return

	lit = TRUE
	set_light_on(TRUE)
	name = "lit [name]"
	attack_verb = list("burnt", "singed")
	hitsound = list('sound/blank.ogg')
	damtype = "fire"
	force = 4
	if(reagents.get_reagent_amount(/datum/reagent/toxin/plasma)) // the plasma explodes when exposed to fire
		var/datum/effect_system/reagents_explosion/e = new()
		e.set_up(round(reagents.get_reagent_amount(/datum/reagent/toxin/plasma) / 2.5, 1), get_turf(src), 0, 0)
		e.start()
		qdel(src)
		return
	if(reagents.get_reagent_amount(/datum/reagent/fuel)) // the fuel explodes, too, but much less violently
		var/datum/effect_system/reagents_explosion/e = new()
		e.set_up(round(reagents.get_reagent_amount(/datum/reagent/fuel) / 5, 1), get_turf(src), 0, 0)
		e.start()
		qdel(src)
		return
	// allowing reagents to react after being lit
	DISABLE_BITFIELD(reagents.flags, NO_REACT)
	reagents.handle_reactions()
	update_icon()
	if(flavor_text)
		var/turf/T = get_turf(src)
		T.visible_message(flavor_text)
	START_PROCESSING(SSobj, src)

	//can't think of any other way to update the overlays :<
	if(ismob(loc))
		var/mob/M = loc
		M.update_inv_mouth()
		M.update_inv_hands()
		playsound(loc, 'sound/items/light_cig.ogg', 100, TRUE)

/obj/item/clothing/mask/cigarette/extinguish()
	if(!lit)
		return
	name = "[initial(name)]"
	attack_verb = null
	hitsound = null
	damtype = BRUTE
	force = 0
	update_icon_state()
	set_light_on(FALSE)
	STOP_PROCESSING(SSobj, src)
	ENABLE_BITFIELD(reagents.flags, NO_REACT)
	lit = FALSE
	if(ismob(loc))
		var/mob/living/M = loc
		to_chat(M, span_notice("My [name] goes out."))
		update_icon()
		M.update_inv_mouth()
		M.update_inv_hands()

/obj/item/clothing/mask/cigarette/proc/handle_reagents()
	if(reagents.total_volume)
		if(iscarbon(loc))
			var/mob/living/carbon/C = loc
			if (src == C.mouth) // if it's in the human/monkey mouth, transfer reagents to the mob
				inhale(C)
				return
		reagents.remove_any(REAGENTS_METABOLISM)

/obj/item/clothing/mask/cigarette/proc/inhale(mob/living/carbon/C)
	var/to_smoke = REAGENTS_METABOLISM
	var/fraction = min(REAGENTS_METABOLISM/reagents.total_volume, 1)
	/*
		* Given the amount of time the cig will last, and how often we take a hit, find the number
		* of chems to give them each time so they'll have smoked it all by the end.
		*/
	if (smoke_all)
		if(!smoketime)
			to_smoke = reagents.total_volume
		else
			to_smoke = reagents.total_volume/smoketime

	reagents.reaction(C, INGEST, fraction)
	if(!reagents.trans_to(C, to_smoke))
		reagents.remove_any(to_smoke)

/obj/item/clothing/mask/cigarette/process()
	var/turf/location = get_turf(src)
//	if(isliving(loc))
//		M.ignite_mob()
	smoketime--
	if(smoketime < 1)
		if(iscarbon(loc))
			var/mob/living/carbon/M = loc
			M.dropItemToGround(src, silent = TRUE)
			M.mouth = new type_butt(M)
			record_featured_stat(FEATURED_STATS_SMOKERS, M) //
			M.visible_message(span_warning("[M] spits out [M.mouth]."))
			if ((M.get_active_held_item() && M.get_inactive_held_item()) || M.cmode)
				M.dropItemToGround(M.mouth, silent = FALSE)
			else
				M.put_in_hands(M.mouth)
		else
			new type_butt(location)
		qdel(src)
		return
	if(soaked())
		extinguish()
		return
	open_flame()
	if((reagents && reagents.total_volume) && (nextdragtime <= world.time))
		nextdragtime = world.time + dragtime
		handle_reagents()

/obj/item/clothing/mask/cigarette/proc/soaked()
	var/turf/open/water/W = get_turf(src)
	if(!istype(W) || W.platform_atom_count)
		return FALSE
	if(W.water_level >= 3 || !isliving(loc))
		return TRUE
	var/mob/living/L = loc
	return !(L.mobility_flags & MOBILITY_STAND)

/obj/item/clothing/mask/cigarette/attack_self(mob/user)
	if(lit)
		user.visible_message(span_notice("[user] calmly drops and treads on \the [src], putting it out instantly."))
		new type_butt(user.loc)
		new /obj/item/natural/ash(user.loc)
		qdel(src)
	. = ..()

/obj/item/clothing/mask/cigarette/attack(mob/living/carbon/M, mob/living/carbon/user)
	if(!istype(M))
		return ..()
	if(M.on_fire && !lit)
		light(span_notice("[user] lights [src] with [M]'s burning body. What a cold-blooded badass."))
		return
	if(light_cig(M, user))
		return TRUE
	if(M == user && lit)
		user.changeNext_move(CLICK_CD_MELEE)
		if(!get_location_accessible(user, BODY_ZONE_PRECISE_MOUTH))
			to_chat(user, span_warning("My mouth is covered."))
		else if(world.time < nextpuff)
			to_chat(user, span_warning("I need a moment before another drag."))
		else if(!reagents.total_volume)
			to_chat(user, span_warning("There's nothing left in [src] worth drawing."))
		else
			nextpuff = world.time + dragtime
			inhale(user)
			user.visible_message(span_notice("[user] takes a drag from [src]."), span_notice("I take a drag from [src]."))
		return TRUE
	return ..()

/obj/item/clothing/mask/cigarette/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("To receive the effects, light them with any source of fire, such as a torch, brazier, flint, or prestidigitation.")
	. += span_info("Using a lit smokable on yourself takes a single drag from it.")
	. += span_info("Using a lit smokable on someone else with their MOUTH targeted lights the smokable in their mouth.")
	. += span_info("Kissing someone with their MOUTH targeted while you both have a smokable in your mouths lights the unlit one from the lit one.")
	if(icon_exists(mob_overlay_icon, "[icon_off]_up"))
		. += span_info("Right-click it to change it's in-mouth sprite.")

/obj/item/clothing/mask/cigarette/build_worn_icon(default_layer = 0, default_icon_file = null, isinhands = FALSE, femaleuniform = NO_FEMALE_UNIFORM, override_state = null, female = FALSE, customi = null, sleeveindex, boobed_overlay = FALSE, icon/clip_mask = null)
	if(!isinhands && !override_state)
		var/state = icon_state
		if(upright && icon_exists(mob_overlay_icon, "[state]_up"))
			state += "_up"
		var/mob/living/carbon/C = loc
		if(istype(C) && C.getorganslot(ORGAN_SLOT_SNOUT) && icon_exists(mob_overlay_icon, "[state]_snout"))
			state += "_snout"
		if(state != icon_state)
			override_state = state
	return ..()

/obj/item/clothing/mask/cigarette/rmb_self(mob/user, keybind = FALSE)
	toggle_upright(user)

/obj/item/clothing/mask/cigarette/proc/toggle_upright(mob/user)
	if(!icon_exists(mob_overlay_icon, "[icon_off]_up"))
		return FALSE
	upright = !upright
	to_chat(user, span_notice(upright ? "I'll hold [src] upright." : "I'll let [src] hang low."))
	if(ismob(loc))
		var/mob/M = loc
		M.update_inv_mouth()
	return TRUE

/obj/item/clothing/mask/cigarette/fire_act(added, maxstacks)
	light()

/obj/item/clothing/mask/cigarette/spark_act()
	fire_act()

/obj/item/clothing/mask/cigarette/get_temperature()
	return lit * heat

/obj/item/clothing/mask/cigarette/dropped(mob/user)
	. = ..()
	update_icon()

/obj/item/clothing/mask/cigarette/equipped(mob/user, slot)
	. = ..()
	update_icon()

/obj/item/clothing/mask/cigarette/attack_right(mob/user)
	if(toggle_upright(user))
		return TRUE
	if(lit)
		user.visible_message(span_notice("[user] pinches out [src] with [user.p_their()] fingers."), \
				span_notice("I pinch out [src] with my fingers."))
		extinguish()
		var/totalsmoketime = initial(src.smoketime)
		var/toremove = totalsmoketime/2
		smoketime -= toremove // takes half off
		if(smoketime <= 0)
			var/turf/location = get_turf(src)
			if(iscarbon(loc))
				var/mob/living/carbon/M = loc
				M.dropItemToGround(src, silent = TRUE)
				M.mouth = new type_butt(M)
				M.dropItemToGround(M.mouth, silent = FALSE)
				to_chat(user, span_notice("[src] didn\'t have enough packed within it to withstand being put out!"))
			else
				new type_butt(location)
				user.visible_message(span_notice("[user] pinches [src], the last of it's contents shriveling to naught!"))
			qdel(src)

		return 1
	return ..()

// Rollies.

/obj/item/clothing/mask/cigarette/rollie
	name = "zig"
	desc = "Dried westleach carefully wrapped in fine paper for a soothing flavor."
	icon_state = "spliffoff"
	icon_on = "spliffon"
	icon_off = "spliffoff"
	type_butt = /obj/item/cigbutt/roach
	throw_speed = 0.5
	item_state = "spliffoff"
	smoketime = 180 // six minutes
	chem_volume = 50
	list_reagents = null
	muteinmouth = FALSE
	salvage_result = null

/obj/item/clothing/mask/cigarette/rollie/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("RMB\'ing the zig will put it out, although it will reduce the total smoketime by half.")

/obj/item/clothing/mask/cigarette/rollie/Initialize(mapload)
	. = ..()
	pixel_x = rand(-5, 5)
	pixel_y = rand(-5, 5)

/obj/item/clothing/mask/cigarette/rollie/nicotine
	list_reagents = list(/datum/reagent/drug/westleach = 30)

/obj/item/clothing/mask/cigarette/rollie/nicotine/cheroot
	name = "cheroot"
	desc = "Rich smokeleaf self-rolled into an open-clipped cigarillo. Envigorating for the enthusiast, \
	nauseating for the laymen."
	smoketime = 300
	list_reagents = list(/datum/reagent/drug/westleach = 45)



/obj/item/clothing/mask/cigarette/rollie/cannabis
	name = "swampleaf zig"
	desc = "A paper wrapped cartridge of sweet smelling smokeleaf."
	list_reagents = list(/datum/reagent/drug/swampweed = 30)

/obj/item/clothing/mask/cigarette/rollie/cannabis/cheroot
	name = "swampleaf cheroot"
	desc = "Heady sweatleaf rolled in a broad westleach leaf, combining the desirable and troublesome \
	aspects of both."
	smoketime = 300
	list_reagents = list(
		/datum/reagent/drug/swampweed = 30,
		/datum/reagent/drug/westleach = 15,
		)

/obj/item/clothing/mask/cigarette/rollie/mindbreaker
	list_reagents = list(/datum/reagent/toxin/mindbreaker = 35, /datum/reagent/toxin/lipolicide = 15)

/obj/item/cigbutt/roach
	name = "roach"
	desc = ""
	icon_state = "roach"
	muteinmouth = FALSE

/obj/item/cigbutt/roach/pre_attack(atom/target, mob/living/user)
	. = ..()
	if(.)
		return
	if(!istype(target, /obj/item/carvedwood/ashtray) && !istype(target, /obj/item/forgeable/gold/ashtray) && !istype(target, /obj/item/forgeable/silver/ashtray) && !istype(target, /obj/item/forgeable/bronze/ashtray)) //text sausage... *drool
		return
	user.visible_message(span_notice("[user] stuffs the roach into the zigtray."), span_notice("I stuff the roach into the zigtray."))
	qdel(src)
	return TRUE

/obj/item/cigbutt/roach/Initialize(mapload)
	. = ..()
	pixel_x = rand(-5, 5)
	pixel_y = rand(-5, 5)

/obj/item/clothing/mask/cigarette/rollie/mentha // not a subtype of nicotine for crafting reasons
	name = "mentha zig"
	desc = "Dried westleach carefully wrapped in fine paper. It has a particularly smooth taste with a cooling effect."
	list_reagents = list(/datum/reagent/drug/westleach = 30, /datum/reagent/drug/mentha = 15)

/obj/item/clothing/mask/cigarette/rollie/mentha/cheroot
	name = "mentha cheroot"
	desc = "Rich mentha self-rolled into an open-clipped zig. Envigorating for the enthusiast, \
	nauseating for the laymen."
	smoketime = 300
	list_reagents = list(/datum/reagent/drug/westleach = 45, /datum/reagent/drug/mentha = 15)

/obj/item/clothing/mask/cigarette/rollie/blackberry
	name = "blackberry zig"
	desc = "Dried westleach carefully wrapped in fine paper. It has a particularly smooth taste with a sweet and refreshing effect."
	list_reagents = list(/datum/reagent/drug/westleach = 30, /datum/reagent/drug/blackberry = 15)

/obj/item/clothing/mask/cigarette/rollie/blackberry/cheroot
	name = "blackberry cheroot"
	desc = "A rewrapped westleach zig with some alchemically extracted blackberry essence."
	smoketime = 300
	list_reagents = list(/datum/reagent/drug/westleach = 45, /datum/reagent/drug/blackberry = 15)

/obj/item/clothing/mask/cigarette/rollie/apple
	name = "apple zig"
	desc = "Dried westleach carefully wrapped in fine paper. It has a particularly smooth taste with a cooling effect."
	list_reagents = list(/datum/reagent/drug/westleach = 30, /datum/reagent/drug/apple = 15)

/obj/item/clothing/mask/cigarette/rollie/apple/cheroot
	name = "apple cheroot"
	desc = "A rewrapped westleach zig with some alchemically extracted apple essence."
	smoketime = 300
	list_reagents = list(/datum/reagent/drug/westleach = 45, /datum/reagent/drug/apple = 15)

/obj/item/clothing/mask/cigarette/rollie/menthaapple
	name = "mentha-apple zig"
	desc = "Dried westleach carefully wrapped in fine paper. It has a particularly smooth taste with a cooling effect."
	list_reagents = list(/datum/reagent/drug/westleach = 30, /datum/reagent/drug/apple = 7, /datum/reagent/drug/mentha = 8)

/obj/item/clothing/mask/cigarette/rollie/menthaapple/cheroot
	name = "mentha-apple cheroot"
	desc = "A rewrapped westleach zig with some alchemically extracted mentha and apple essence."
	smoketime = 300
	list_reagents = list(/datum/reagent/drug/westleach = 45, /datum/reagent/drug/apple = 7, /datum/reagent/drug/mentha = 8)

/obj/item/clothing/mask/cigarette/rollie/chocolate
	name = "chocolate zig"
	desc = "Dried westleach carefully wrapped in fine paper. It has a particularly bittersweet taste of cocoa."
	list_reagents = list(/datum/reagent/drug/westleach = 30, /datum/reagent/drug/chocolate = 12, /obj/item/reagent_containers/food/snacks/chocolate = 3)

/obj/item/clothing/mask/cigarette/rollie/chocolate/cheroot
	name = "chocolate cheroot"
	desc = "A rewrapped westleach zig with some alchemically extracted chocolate essence."
	smoketime = 300
	list_reagents = list(/datum/reagent/drug/westleach = 45, /datum/reagent/drug/chocolate = 12, /obj/item/reagent_containers/food/snacks/chocolate = 3)

/obj/item/clothing/mask/cigarette/rollie/strawberry
	name = "strawberry zig"
	desc = "Dried westleach carefully wrapped in fine paper. It has a particularly smooth taste with a sweet and refreshing effect."
	list_reagents = list(/datum/reagent/drug/westleach = 30, /datum/reagent/drug/strawberry = 15)

/obj/item/clothing/mask/cigarette/rollie/strawberry/cheroot
	name = "strawberry cheroot"
	desc = "A rewrapped westleach zig with some alchemically extracted strawberry essence."
	smoketime = 300
	list_reagents = list(/datum/reagent/drug/westleach = 45, /datum/reagent/drug/strawberry = 15)

/obj/item/clothing/mask/cigarette/rollie/carrot
	name = "carrot zig"
	desc = "Dried westleach carefully wrapped in fine paper. It has a particularly smooth taste with a sweet and refreshing effect."
	list_reagents = list(/datum/reagent/drug/westleach = 30, /datum/reagent/drug/carrot = 15)

/obj/item/clothing/mask/cigarette/rollie/carrot/cheroot
	name = "carrot cheroot"
	desc = "A rewrapped westleach zig with some alchemically extracted carrot essence."
	smoketime = 300
	list_reagents = list(/datum/reagent/drug/westleach = 45, /datum/reagent/drug/carrot = 15)

/obj/item/clothing/mask/cigarette/rollie/lime
	name = "lime zig"
	desc = "Dried westleach carefully wrapped in fine paper. It has a particularly smooth taste with a sweet and refreshing effect."
	list_reagents = list(/datum/reagent/drug/westleach = 30, /datum/reagent/drug/lime = 15)

/obj/item/clothing/mask/cigarette/rollie/lime/cheroot
	name = "lime cheroot"
	desc = "A rewrapped westleach zig with some alchemically extracted lime essence."
	smoketime = 300
	list_reagents = list(/datum/reagent/drug/westleach = 45, /datum/reagent/drug/lime = 15)

/obj/item/clothing/mask/cigarette/rollie/salvia
	name = "salvia zig"
	desc = "Dried westleach carefully wrapped in fine paper. It has a particularly smooth taste with a spicy, earthy and bitter effect."
	list_reagents = list(/datum/reagent/drug/westleach = 30, /datum/reagent/drug/salvia = 15)

/obj/item/clothing/mask/cigarette/rollie/salvia/cheroot
	name = "salvia cheroot"
	desc = "A rewrapped westleach zig with some alchemically extracted salvia essence."
	smoketime = 300
	list_reagents = list(/datum/reagent/drug/westleach = 45, /datum/reagent/drug/salvia = 15)

/obj/item/clothing/mask/cigarette/rollie/salviavaleriana
	name = "salvia-valeriana zig"
	desc = "Dried westleach carefully wrapped in fine paper. It has a particularly smooth taste with a spicy, earthy and bitter effect, combined with a calming and sleep-inducing one."

/obj/item/clothing/mask/cigarette/rollie/salviavaleriana/cheroot
	name = "salvia-valeriana cheroot"
	desc = "A rewrapped westleach zig with some alchemically extracted salvia and valeriana essence."
	smoketime = 300
	list_reagents = list(/datum/reagent/drug/westleach = 45, /datum/reagent/drug/salvia = 5, /datum/reagent/drug/valeriana = 10)

/obj/item/clothing/mask/cigarette/rollie/calendula
	name = "calendula zig"
	desc = "Dried westleach carefully wrapped in fine paper. It has a bitter taste and light healing properties."
	list_reagents = list(/datum/reagent/drug/westleach = 30, /datum/reagent/drug/calendula = 15)

/obj/item/clothing/mask/cigarette/rollie/calendula/cheroot
	name = "calendula cheroot"
	desc = "A rewrapped westleach zig with some alchemically extracted calendula essence."
	smoketime = 300
	list_reagents = list(/datum/reagent/drug/westleach = 45, /datum/reagent/drug/calendula = 15)

/obj/item/clothing/mask/cigarette/rollie/jacksberries
	name = "jacksberries zig"
	desc = "Dried westleach and jacksberries carefully wrapped in fine paper. It has a particularly smooth taste with a slight sourness and sweetness effect."
	list_reagents = list(/datum/reagent/drug/westleach = 30, /datum/reagent/drug/jacksberries = 15)

/obj/item/clothing/mask/cigarette/rollie/jacksberries/cheroot
	name = "jacksberries cheroot"
	desc = "A rewrapped jacksberries zig with some alchemically extracted jacksberries essence."
	smoketime = 300
	list_reagents = list(/datum/reagent/drug/westleach = 45, /datum/reagent/drug/jacksberries = 15)

/obj/item/clothing/mask/cigarette/rollie/jacksberriespoison
	name = "jacksberries zig"
	desc = "Dried westleach and jacksberries carefully wrapped in fine paper. It has a particularly smooth taste with a slight bitterness, sourness and sweetness effect."
	list_reagents = list(/datum/reagent/drug/westleach = 30, /datum/reagent/drug/jacksberries = 12, /datum/reagent/berrypoison = 3)

/obj/item/clothing/mask/cigarette/rollie/jacksberriespoison/cheroot
	name = "jacksberries cheroot"
	desc = "A rewrapped jacksberries zig with some alchemically extracted jacksberries essence."
	smoketime = 300
	list_reagents = list(/datum/reagent/drug/westleach = 45, /datum/reagent/drug/jacksberries = 12, /datum/reagent/berrypoison = 3)

// Abyss cheroots are produced with salt water and fish. They aren't dupes, as much as they may seem it... apparently.
/obj/item/clothing/mask/cigarette/rollie/abyss
	name = "jacksberries zig"
	desc = "Dried westleach and jackberries carefully wrapped in fine paper. It has a particularly smooth taste with a burns and scratches effect."
	list_reagents = list(/datum/reagent/drug/westleach = 30, /datum/reagent/drug/abyss = 15)

/obj/item/clothing/mask/cigarette/rollie/abyss/cheroot
	name = "jacksberries cheroot"
	desc = "A rewrapped jacksberries zig with some alchemically extracted jacksberries and salty essence."
	smoketime = 300
	list_reagents = list(/datum/reagent/drug/westleach = 45, /datum/reagent/drug/abyss = 15)

/obj/item/clothing/mask/cigarette/rollie/blunt
	name = "blunt"
	desc = "A fat roll of dried westleach packed thick in heavy paper. Burns slower than a zig."
	icon_state = "bluntoff"
	icon_on = "blunton"
	icon_off = "bluntoff"
	item_state = "bluntoff"
	smoketime = 240
	list_reagents = list(/datum/reagent/drug/westleach = 40)

////////////
// CIGARS //
////////////

/obj/item/clothing/mask/cigarette/rollie/zigar
	name = "zigar"
	desc = "Dried westleach and hypericum carefully wrapped in fine paper. It has a particularly smooth taste with a burns and scratches effect."
	smoketime = 300
	icon_state = "stogieoff"
	icon_on = "stogieon"
	icon_off = "stogieoff"
	item_state = "stogieoff"
	list_reagents = list(/datum/reagent/drug/westleach = 30, /datum/reagent/drug/petun = 15)

/obj/item/clothing/mask/cigarette/rollie/zigar/cheroot
	name = "zigar cheroot"
	desc = "A rewrapped zigar with some alchemically extracted hypericum and very more westleach essence."
	smoketime = 420
	list_reagents = list(/datum/reagent/drug/westleach = 45, /datum/reagent/drug/petun = 15)

/obj/item/clothing/mask/cigarette/cigar
	name = "premium cigar"
	desc = ""
	icon_state = "cigaroff"
	icon_on = "cigaron"
	icon_off = "cigaroff" //make sure to add positional sprites in icons/obj/cigarettes.dmi if you add more.
	type_butt = /obj/item/cigbutt/cigarbutt
	throw_speed = 0.5
	item_state = "cigaroff"
	smoketime = 300 // 11 minutes
	chem_volume = 40
	list_reagents = list(/datum/reagent/drug/westleach = 25)

/obj/item/clothing/mask/cigarette/cigar/cohiba
	name = "\improper Cohiba Robusto cigar"
	desc = ""
	icon_state = "cigar2off"
	icon_on = "cigar2on"
	icon_off = "cigar2off"
	smoketime = 600 // 20 minutes
	chem_volume = 80
	list_reagents =list(/datum/reagent/drug/westleach = 40)

/obj/item/clothing/mask/cigarette/cigar/havana
	name = "premium Havanian cigar"
	desc = ""
	icon_state = "cigar2off"
	icon_on = "cigar2on"
	icon_off = "cigar2off"
	smoketime = 900 // 30 minutes
	chem_volume = 50
	list_reagents =list(/datum/reagent/drug/westleach = 15)

/obj/item/cigbutt
	name = "cigarette butt"
	desc = ""
	icon = 'icons/roguetown/items/lighting.dmi'
	icon_state = "cigbutt"
	w_class = WEIGHT_CLASS_TINY
	throwforce = 0
	grind_results = list(/datum/reagent/carbon = 2)
	slot_flags = ITEM_SLOT_MOUTH
	spitoutmouth = TRUE


/obj/item/cigbutt/cigarbutt
	name = "cigar butt"
	desc = ""
	icon_state = "cigarbutt"

/////////////////
//SMOKING PIPES//
/////////////////
/obj/item/clothing/mask/cigarette/pipe
	name = "pipe"
	desc = ""
	icon_state = "pipeoff"
	item_state = "pipeoff"
	icon_on = "pipeon"	//Note - these are in masks.dmi
	icon_off = "pipeoff"
	smoketime = 180
	chem_volume = 100
	list_reagents = null
	var/packeditem = 0
	slot_flags = ITEM_SLOT_MOUTH
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/mouth_items.dmi'
	icon = 'icons/roguetown/items/lighting.dmi'
	muteinmouth = FALSE
	salvage_result = null

/obj/item/clothing/mask/cigarette/pipe/westman
	name = "westman pipe"
	desc = ""
	icon_state = "longpipeoff"
	item_state = "longpipeoff"
	icon_on = "longpipeon"	//Note - these are in masks.dmi
	icon_off = "longpipeoff"

/obj/item/clothing/mask/cigarette/pipe/crafted/Initialize(mapload)
	. = ..()
	src.packeditem = 0
	src.smoketime = 0
	if(prob(50))
		var/atom/current_loc = loc
		var/obj/item/clothing/mask/cigarette/pipe/westman/W = new /obj/item/clothing/mask/cigarette/pipe/westman(current_loc)
		W.packeditem = 0
		W.smoketime = 0
		qdel(src)
		return INITIALIZE_HINT_QDEL

/obj/item/clothing/mask/cigarette/pipe/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Pack with a dried plant or ozium before lighting it.")
	. += span_info("Using the pipe in hand puts it out, or empties it onto the ground if it is unlit.")

/obj/item/clothing/mask/cigarette/pipe/Destroy()
	STOP_PROCESSING(SSobj, src)
	. = ..()

/obj/item/clothing/mask/cigarette/pipe/process()
	if(smoketime <= 0 || !packeditem)
		packeditem = 0
		smoketime = 0
		STOP_PROCESSING(SSobj, src)
		return
	smoketime = max(smoketime -1, 0)
	if(smoketime <= 0)
		if(ismob(loc))
			var/mob/living/M = loc
			to_chat(M, span_notice("The [name] goes out."))
			lit = 0
			update_icon_state()
			M.update_inv_mouth()
			packeditem = 0
			name = "empty [initial(name)]"
			record_featured_stat(FEATURED_STATS_SMOKERS, M)
		STOP_PROCESSING(SSobj, src)
		return
	if(soaked())
		extinguish()
		return
	open_flame()
	if(reagents && reagents.total_volume)	//	check if it has any reagents at all
		handle_reagents()


/obj/item/clothing/mask/cigarette/pipe/attackby(obj/item/O, mob/user, params)
	if(istype(O, /obj/item/reagent_containers/food/snacks/grown))
		var/obj/item/reagent_containers/food/snacks/grown/G = O
		if(!packeditem)
			if(G.dry == 1)
				to_chat(user, span_notice("I stuff [O] into [src]."))
				smoketime = initial(smoketime)
				packeditem = 1
//				name = "[O.name]-packed [initial(name)]"
				if(G.pipe_reagents?.len)
					reagents.add_reagent_list(G.pipe_reagents)
//					O.reagents.trans_to(src, O.reagents.total_volume, transfered_by = user)
				qdel(O)
			else
				to_chat(user, span_warning("It has to be dried first!"))
		else
			to_chat(user, span_warning("It is already packed!"))
	else if(istype(O, /obj/item/reagent_containers/powder/ozium))
		var/obj/item/reagent_containers/powder/ozium/G = O
		if(!packeditem)
			to_chat(user, span_notice("I stuff [O] into [src]."))
			smoketime = initial(smoketime)
			packeditem = 1
			if(G.list_reagents?.len)
				reagents.add_reagent_list(G.list_reagents)
				reagents.add_reagent(/datum/reagent/ozium, 5) // arbitrary extra amount so it still processes w/ current smoketime
			qdel(O)
		else
			to_chat(user, span_warning("It is already packed!"))
	else
		var/lighting_text = O.ignition_effect(src,user)
		if(lighting_text)
			if(smoketime > 0)
				light(lighting_text)
			else
				to_chat(user, span_warning("There is nothing to smoke!"))
		else
			return ..()

/obj/item/clothing/mask/cigarette/pipe/attack_self(mob/user)
	var/turf/location = get_turf(user)
	if(lit)
		name = copytext(name,5,length(name)+1)
		user.visible_message(span_notice("[user] puts out [src]."), span_notice("I put out [src]."))
		lit = 0
		set_light_on(FALSE)
		update_icon_state()
		STOP_PROCESSING(SSobj, src)
		return
	if(!lit && smoketime > 0)
		smoketime = 0
		to_chat(user, span_notice("I empty [src] onto [location]."))
		new /obj/item/natural/ash(location)
		packeditem = 0
		reagents.clear_reagents()
//		name = "empty [initial(name)]"
	return

// pipes should NOT inherit the being-destroyed part of zigarette behavior so we do this instead.
// its a little dumb but should work, just copied the attack_self. DO NOT CALL PARENT!!!!
/obj/item/clothing/mask/cigarette/pipe/attack_right(mob/user)
	if(toggle_upright(user))
		return
	var/turf/location = get_turf(user)
	if(lit)
		name = copytext(name,5,length(name)+1)
		user.visible_message(span_notice("[user] puts out [src]."), span_notice("I put out [src]."))
		lit = 0
		set_light_on(FALSE)
		update_icon_state()
		STOP_PROCESSING(SSobj, src)
		return
	if(!lit && smoketime > 0)
		smoketime = 0
		to_chat(user, span_notice("I empty [src] onto [location]."))
		new /obj/item/natural/ash(location)
		packeditem = 0
		reagents.clear_reagents()
//		name = "empty [initial(name)]"
	return

/obj/item/clothing/mask/cigarette/pipe/cobpipe
	name = "corn cob pipe"
	desc = ""
	icon_state = "cobpipeoff"
	item_state = "cobpipeoff"
	icon_on = "cobpipeon"	//Note - these are in masks.dmi
	icon_off = "cobpipeoff"
	smoketime = 0


/////////
//ZIPPO//
/////////
/obj/item/lighter
	name = "\improper Zippo lighter"
	desc = ""
	icon = 'icons/obj/cigarettes.dmi'
	icon_state = "zippo"
	item_state = "zippo"
	w_class = WEIGHT_CLASS_TINY
	flags_1 = CONDUCT_1
	slot_flags = ITEM_SLOT_BELT
	var/lit = 0
	var/fancy = TRUE
	var/overlay_state
	var/overlay_list = list(
		"plain",
		"dame",
		"thirteen",
		"snake"
		)
	heat = 1500
	resistance_flags = FIRE_PROOF
	light_color = LIGHT_COLOR_FIRE
	grind_results = list(/datum/reagent/iron = 1, /datum/reagent/fuel = 5, /datum/reagent/fuel/oil = 5)

/obj/item/lighter/Initialize(mapload)
	. = ..()
	if(!overlay_state)
		overlay_state = pick(overlay_list)
	update_icon()

/obj/item/lighter/suicide_act(mob/living/carbon/user)
	if (lit)
		user.visible_message(span_suicide("[user] begins holding \the [src]'s flame up to [user.p_their()] face! It looks like [user.p_theyre()] trying to commit suicide!"))
		playsound(src, 'sound/blank.ogg', 50, TRUE)
		return FIRELOSS
	else
		user.visible_message(span_suicide("[user] begins whacking [user.p_them()]self with \the [src]! It looks like [user.p_theyre()] trying to commit suicide!"))
		return BRUTELOSS

/obj/item/lighter/update_icon()
	cut_overlays()
	var/mutable_appearance/lighter_overlay = mutable_appearance(icon,"lighter_overlay_[overlay_state][lit ? "-on" : ""]")
	icon_state = "[initial(icon_state)][lit ? "-on" : ""]"
	add_overlay(lighter_overlay)

/obj/item/lighter/ignition_effect(atom/A, mob/user)
	if(get_temperature())
		. = span_rose("With a single flick of [user.p_their()] wrist, [user] smoothly lights [A] with [src]. Damn [user.p_theyre()] cool.")

/obj/item/lighter/proc/set_lit(new_lit)
	if(lit == new_lit)
		return
	lit = new_lit
	if(lit)
		force = 5
		damtype = "fire"
		hitsound = list('sound/blank.ogg')
		attack_verb = list("burnt", "singed")
		START_PROCESSING(SSobj, src)
	else
		hitsound = list("swing_hit")
		force = 0
		attack_verb = null //human_defense.dm takes care of it
		STOP_PROCESSING(SSobj, src)
	set_light_on(lit)
	update_icon()

/obj/item/lighter/extinguish()
	set_lit(FALSE)

/obj/item/lighter/attack_self(mob/living/user)
	if(user.is_holding(src))
		if(!lit)
			set_lit(TRUE)
			if(fancy)
				user.visible_message(span_notice("Without even breaking stride, [user] flips open and lights [src] in one smooth movement."), span_notice("Without even breaking stride, you flip open and light [src] in one smooth movement."))
			else
				var/prot = FALSE
				var/mob/living/carbon/human/H = user

				if(istype(H) && H.gloves)
					var/obj/item/clothing/gloves/G = H.gloves
					if(G.max_heat_protection_temperature)
						prot = (G.max_heat_protection_temperature > 360)
				else
					prot = TRUE

				if(prot || prob(75))
					user.visible_message(span_notice("After a few attempts, [user] manages to light [src]."), span_notice("After a few attempts, you manage to light [src]."))
				else
					var/hitzone = user.held_index_to_dir(user.active_hand_index) == "r" ? BODY_ZONE_PRECISE_R_HAND : BODY_ZONE_PRECISE_L_HAND
					user.apply_damage(5, BURN, hitzone)
					user.visible_message(span_warning("After a few attempts, [user] manages to light [src] - however, [user.p_they()] burn [user.p_their()] finger in the process."), span_warning("I burn myself while lighting the lighter!"))

		else
			set_lit(FALSE)
			if(fancy)
				user.visible_message(span_notice("I hear a quiet click, as [user] shuts off [src] without even looking at what [user.p_theyre()] doing. Wow."), span_notice("I quietly shut off [src] without even looking at what you're doing. Wow."))
			else
				user.visible_message(span_notice("[user] quietly shuts off [src]."), span_notice("I quietly shut off [src]."))
	else
		. = ..()

/obj/item/lighter/attack(mob/living/carbon/M, mob/living/carbon/user)
	var/fancy_text
	if(fancy)
		fancy_text = span_rose("[user] whips the [name] out and holds it for [M]. [user.p_their(TRUE)] arm is as steady as the unflickering flame [user.p_they()] light[user.p_s()] [M.p_their()] smokable with.")
	if(light_cig(M, user, fancy_text))
		return TRUE
	return ..()

/obj/item/lighter/process()
	open_flame()

/obj/item/lighter/get_temperature()
	return lit * heat


/obj/item/lighter/greyscale
	name = "cheap lighter"
	desc = ""
	icon_state = "lighter"
	fancy = FALSE
	overlay_list = list(
		"transp",
		"tall",
		"matte",
		"zoppo" //u cant stoppo th zoppo
		)
	var/lighter_color
	var/list/color_list = list( //Same 16 color selection as electronic assemblies
		COLOR_ASSEMBLY_BLACK,
		COLOR_FLOORTILE_GRAY,
		COLOR_ASSEMBLY_BGRAY,
		COLOR_ASSEMBLY_WHITE,
		COLOR_ASSEMBLY_RED,
		COLOR_ASSEMBLY_ORANGE,
		COLOR_ASSEMBLY_BEIGE,
		COLOR_ASSEMBLY_BROWN,
		COLOR_ASSEMBLY_GOLD,
		COLOR_ASSEMBLY_YELLOW,
		COLOR_ASSEMBLY_GURKHA,
		COLOR_ASSEMBLY_LGREEN,
		COLOR_ASSEMBLY_GREEN,
		COLOR_ASSEMBLY_LBLUE,
		COLOR_ASSEMBLY_BLUE,
		COLOR_ASSEMBLY_PURPLE
		)

/obj/item/lighter/greyscale/Initialize(mapload)
	. = ..()
	if(!lighter_color)
		lighter_color = pick(color_list)
	update_icon()

/obj/item/lighter/greyscale/update_icon()
	cut_overlays()
	var/mutable_appearance/lighter_overlay = mutable_appearance(icon,"lighter_overlay_[overlay_state][lit ? "-on" : ""]")
	icon_state = "[initial(icon_state)][lit ? "-on" : ""]"
	lighter_overlay.color = lighter_color
	add_overlay(lighter_overlay)

/obj/item/lighter/greyscale/ignition_effect(atom/A, mob/user)
	if(get_temperature())
		. = span_notice("After some fiddling, [user] manages to light [A] with [src].")
