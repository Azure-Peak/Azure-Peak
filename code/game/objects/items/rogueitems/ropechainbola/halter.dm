/obj/item/halter
	name = "halter"
	desc = "A piece of rope meant to be looped over a beast's head to lead it or tie it up. Known as a halter."
	icon = 'icons/roguetown/items/leashes_collars.dmi'
	icon_state = "halter"
	possible_item_intents = list(/datum/intent/use)
	slot_flags = ITEM_SLOT_HIP
	w_class = WEIGHT_CLASS_SMALL
	grid_width = 32
	grid_height = 64
	firefuel = 5 MINUTES
	resistance_flags = FLAMMABLE
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	var/list/led
	var/obj/structure/tied_to

/obj/item/halter/Destroy()
	release_all()
	return ..()

/obj/item/halter/examine(mob/user)
	. = ..()
	if(!LAZYLEN(led))
		return
	var/list/names = list()
	for(var/mob/living/simple_animal/animal as anything in led)
		names += "\the [animal]"
	. += span_info("[capitalize(english_list(names))] [length(led) > 1 ? "are" : "is"] on this halter.")

/obj/item/halter/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Use it on a domestic or tame animal to lead it. It can herd up to [HALTER_MAX_LED] animals or herds at once. They can be as far away as [HALTER_SNAP_DISTANCE] tiles before the halter snaps.")
	. += span_info("It can be clicked onto a fence or tree to tie them there. Pick up a tied halter to untie it.")
	. += span_info("Hold it or hang it on your hip to lead. Dropping or stowing the halter lets the animals go.")

/obj/item/halter/pre_attack(atom/target, mob/living/user, params)
	var/static/list/tie_posts = typecacheof(list(
		/obj/structure/fluff/railing,
		/obj/structure/flora/roguetree,
		/obj/structure/flora/newtree,
	))
	if(..())
		return TRUE
	if(isanimal(target))
		put_on(target, user)
		return TRUE
	if(LAZYLEN(led) && is_type_in_typecache(target, tie_posts))
		tie(target, user)
		return TRUE
	return FALSE

/obj/item/halter/attack_hand(mob/user)
	if(!tied_to)
		return ..()
	var/obj/structure/post = tied_to
	untie()
	. = ..()
	if(loc != user)
		release_all()
		return
	set_led_distance(HALTER_LEAD_DISTANCE)
	user.visible_message(span_notice("[user] unties the halter from \the [post]."), span_notice("I untie the halter from \the [post]."))

/obj/item/halter/dropped(mob/user, silent)
	. = ..()
	if(LAZYLEN(led) && !tied_to && loc != user)
		to_chat(user, span_notice("I let go of the halter."))
		release_all()

/obj/item/halter/proc/put_on(mob/living/simple_animal/animal, mob/living/user)
	if(animal in led)
		user.visible_message(span_notice("[user] takes the halter off \the [animal]."), span_notice("I take the halter off \the [animal]."))
		release(animal)
		return
	if(animal.stat == DEAD || animal.client || (!HAS_TRAIT(animal, TRAIT_DOMESTIC_ANIMAL) && !animal.tame))
		to_chat(user, span_warning("I can't lead \the [animal]."))
		return
	if(animal.GetComponent(/datum/component/leash))
		to_chat(user, span_warning("\The [animal] is already haltered."))
		return
	if(LAZYLEN(led) >= HALTER_MAX_LED)
		to_chat(user, span_warning("This halter is full."))
		return
	if(!do_after(user, HALTER_TIE_TIME, target = animal) || QDELETED(animal) || animal.stat == DEAD || animal.GetComponent(/datum/component/leash) || LAZYLEN(led) >= HALTER_MAX_LED)
		return
	LAZYADD(led, animal)
	ADD_TRAIT(animal, TRAIT_HALTERED, REF(src))
	RegisterSignal(animal, list(COMSIG_QDELETING, COMSIG_LIVING_DEATH, COMSIG_MOVABLE_BUCKLE), PROC_REF(on_led_lost))
	animal.AddComponent(/datum/component/leash, src, HALTER_LEAD_DISTANCE, null, null, "fishing_line", 'icons/effects/beam.dmi', FALSE, CALLBACK(src, PROC_REF(on_snap), animal), null, HALTER_ROPE_COLOR, HALTER_SNAP_DISTANCE)
	user.visible_message(span_notice("[user] halters \the [animal]."), span_notice("I halter \the [animal]."))

/obj/item/halter/proc/tie(obj/structure/post, mob/living/user)
	if(!do_after(user, HALTER_TIE_TIME, target = post) || !LAZYLEN(led) || QDELETED(post))
		return
	set_led_distance(HALTER_TIE_DISTANCE)
	tied_to = post
	if(!user.transferItemToLoc(src, get_turf(post)))
		tied_to = null
		set_led_distance(HALTER_LEAD_DISTANCE)
		return
	anchored = TRUE
	RegisterSignal(post, COMSIG_QDELETING, PROC_REF(on_post_lost))
	user.visible_message(span_notice("[user] ties the halter to \the [post]."), span_notice("I tie the halter to \the [post]."))

/obj/item/halter/proc/set_led_distance(distance)
	for(var/mob/living/simple_animal/animal as anything in led)
		var/datum/component/leash/leash = animal.GetComponent(/datum/component/leash)
		leash?.set_distance(distance)

/obj/item/halter/proc/untie()
	if(!tied_to)
		return
	UnregisterSignal(tied_to, COMSIG_QDELETING)
	tied_to = null
	anchored = FALSE

/obj/item/halter/proc/release(mob/living/simple_animal/animal)
	if(!(animal in led))
		return
	UnregisterSignal(animal, list(COMSIG_QDELETING, COMSIG_LIVING_DEATH, COMSIG_MOVABLE_BUCKLE))
	LAZYREMOVE(led, animal)
	REMOVE_TRAIT(animal, TRAIT_HALTERED, REF(src))
	var/datum/component/leash/leash = animal.GetComponent(/datum/component/leash)
	if(leash?.owner == src)
		qdel(leash)
	if(!LAZYLEN(led))
		untie()

/obj/item/halter/proc/release_all()
	for(var/mob/living/simple_animal/animal as anything in led?.Copy())
		release(animal)
	untie()

/obj/item/halter/proc/on_led_lost(datum/source)
	SIGNAL_HANDLER
	release(source)

/obj/item/halter/proc/on_post_lost(datum/source)
	SIGNAL_HANDLER
	release_all()

/obj/item/halter/proc/on_snap(mob/living/simple_animal/animal)
	if(QDELETED(src) || !(animal in led))
		return
	animal.visible_message(span_warning("\The [animal] pulls free of the halter!"))
	release(animal)
