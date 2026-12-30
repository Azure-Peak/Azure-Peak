/obj/item/reagent_containers/glass/bottle/waterskin
	name = "waterskin"
	desc = "A leather waterskin."
	icon_state = "waterskin"
	amount_per_transfer_from_this = 10
	possible_transfer_amounts = list(5, 10)
	volume = 75 // 3 cups
	dropshrink = 1
	closed = TRUE
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_NECK|ITEM_SLOT_BACK|ITEM_SLOT_CLOAK
	obj_flags = CAN_BE_HIT
	w_class =	WEIGHT_CLASS_NORMAL
	drinksounds = list('sound/items/drink_bottle (1).ogg','sound/items/drink_bottle (2).ogg')
	fillsounds = list('sound/items/fillcup.ogg')
	poursounds = list('sound/items/fillbottle.ogg')
	sewrepair = TRUE
	desc_uncorked = span_redinfo("\nThe cap on the mouth is off.")

/obj/item/reagent_containers/glass/bottle/waterskin/Initialize(mapload)
	. = ..()
	icon_state = initial(icon_state)
	update_icon()

/obj/item/reagent_containers/glass/bottle/waterskin/update_overlays()
	. = ..()
	if(closed)
		. += "[icon_state]_cork"
	else
		. += "[icon_state]_uncork"

/obj/item/reagent_containers/glass/bottle/waterskin/milk // Filled subtype used by the cheesemaker
	list_reagents = list(/datum/reagent/consumable/milk = 64)

/obj/item/reagent_containers/glass/bottle/waterskin/water
	list_reagents = list(/datum/reagent/water = 37.5)

/obj/item/reagent_containers/glass/bottle/waterskin/purifier
	name = "purifying waterskin"
	desc = "Bronze tubes spiral about from the mouth of this waterskin in complex, dizzying patterns."
	icon_state = "waterpurifier"
	volume = 150 //doubling the amount due to the cost
	var/filtered_reagents = list(/datum/reagent/water/gross,
								/datum/reagent/water/bathwater,
								/datum/reagent/water/salty) // List of liquids it turns into drinkable water

/obj/item/reagent_containers/glass/bottle/waterskin/purifier/onfill(obj/target, mob/user, silent = FALSE)
	. = ..()
	cleanwater(user, silent)

/obj/item/reagent_containers/glass/bottle/waterskin/purifier/proc/cleanwater(mob/living/carbon/human/user, silent = FALSE)
	// If there is dirty water inside the device, clean it!
	if (hasdirtywater())
		for (var/datum/reagent/R in reagents.reagent_list)
			if(R.type in filtered_reagents)
				var/amt2clean = reagents.get_reagent_amount(R.type)
				reagents.remove_all_type(R, amt2clean)
				reagents.add_reagent(/datum/reagent/water, amt2clean)
		if (!silent)
			playsound(user, 'sound/items/waterfilter.ogg', 40, TRUE)
			to_chat(user, span_hear("I hear whizzing clockwork and gurgling water within [src]."))
			if (prob(25))
				new /obj/effect/temp_visual/small_smoke(user.loc)
				user.visible_message(span_notice("A cloud of steam momentarily envelops [user]!"), span_notice("The device sputters and spews a cloud of steam." + span_warning(" How annoying!")))


/obj/item/reagent_containers/glass/bottle/waterskin/purifier/proc/hasdirtywater()
	for (var/datum/reagent/R in reagents.reagent_list)
		if(R.type in filtered_reagents)
			return TRUE
	return FALSE

/obj/item/reagent_containers/glass/bottle/waterskin/throw_impact(atom/hit_atom, datum/thrownthing/throwingdatum, do_splash = TRUE)
	return

/obj/item/reagent_containers/glass/bottle/waterskin/wood
	name = "wooden bottle"
	desc = "A bottle carved out of wood."
	icon_state = "bottle_wood"
	icon = 'icons/roguetown/items/cooking.dmi'
	reagent_flags = OPENCONTAINER
	volume = 60 // just a little more than a regular bottle, worse than a waterskin
	sewrepair = FALSE
	slot_flags = ITEM_SLOT_HIP
	dropshrink = FALSE

/obj/item/reagent_containers/glass/bottle/waterskin/bound
	possible_item_intents = list(INTENT_POUR, INTENT_GENERIC)
	is_infinite = TRUE
	var/owner_only = FALSE
	var/datum/weakref/owner_ref
	var/datum/weakref/attuner_ref
	var/attune_timer

/obj/item/reagent_containers/glass/bottle/waterskin/bound/Destroy()
	deltimer(attune_timer)
	return ..()

/obj/item/reagent_containers/glass/bottle/waterskin/bound/do_open(mob/user, no_msg = FALSE, no_snd = FALSE)
	. = ..()
	reagent_flags = initial(reagent_flags)
	reagents.flags = reagent_flags
	spillable = FALSE
	GLOB.weather_act_upon_list -= src

/obj/item/reagent_containers/glass/bottle/waterskin/bound/warn_opened(mob/user, datum/component/storage/concrete/storage)
	return

/obj/item/reagent_containers/glass/bottle/waterskin/bound/pre_attack(atom/A, mob/living/user, params)
	if(user.used_intent?.type == INTENT_POUR && ismob(A))
		if(!owner_only || A == owner_ref?.resolve())
			return ..()
		to_chat(user, span_warning("[src] is not attuned to [A == user ? "me" : A]."))
		return TRUE
	if(user.used_intent?.type == INTENT_GENERIC && !A.reagents && !istype(A, /obj/item/natural/cloth))
		return ..()
	to_chat(user, span_warning("[src] can only be drunk from."))
	return TRUE

/obj/item/reagent_containers/glass/bottle/waterskin/bound/attackby(obj/item/I, mob/user, params)
	if(I.reagents || istype(I, /obj/item/natural/cloth))
		to_chat(user, span_warning("[src] can only be drunk from."))
		return TRUE
	return ..()

/obj/item/reagent_containers/glass/bottle/waterskin/bound/equipped(mob/user, slot, initial = FALSE)
	. = ..()
	if(!owner_only || user == owner_ref?.resolve() || user == attuner_ref?.resolve())
		return
	deltimer(attune_timer)
	attuner_ref = WEAKREF(user)
	attune_timer = addtimer(CALLBACK(src, PROC_REF(finish_attuning)), BOUND_WATERSKIN_ATTUNE_TIME, TIMER_STOPPABLE)
	to_chat(user, span_notice("I begin attuning to [src]."))

/obj/item/reagent_containers/glass/bottle/waterskin/bound/proc/finish_attuning()
	attune_timer = null
	var/mob/attuner = attuner_ref?.resolve()
	attuner_ref = null
	if(!attuner || get(src, /mob) != attuner)
		return
	owner_ref = WEAKREF(attuner)
	to_chat(attuner, span_notice("[src] is now attuned to me."))

