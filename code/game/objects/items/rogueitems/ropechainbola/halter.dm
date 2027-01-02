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
	var/short_lead = FALSE
	var/mob/holder
	var/list/trail

/obj/item/halter/Destroy()
	release_all()
	set_holder(null)
	return ..()

/obj/item/halter/examine(mob/user)
	. = ..()
	. += span_info(short_lead ? "The lead is shortened." : "The lead is loosened.")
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
	. += span_info("Use it in hand to shorten or loosen the lead. When shortened, animals follow in a straight line and will not wander.")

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
	apply_lead()
	user.visible_message(span_notice("[user] unties the halter from \the [post]."), span_notice("I untie the halter from \the [post]."))

/obj/item/halter/attack_self(mob/user)
	. = ..()
	short_lead = !short_lead
	trail = null
	apply_lead()
	to_chat(user, span_notice(short_lead ? "I shorten the lead." : "I loosen the lead."))

/obj/item/halter/equipped(mob/user, slot, initial = FALSE)
	. = ..()
	set_holder(user)

/obj/item/halter/dropped(mob/user, silent)
	. = ..()
	if(loc == user)
		return
	set_holder(null)
	if(LAZYLEN(led) && !tied_to)
		to_chat(user, span_notice("I let go of the halter."))
		release_all()

/obj/item/halter/proc/set_holder(mob/new_holder)
	if(holder == new_holder)
		return
	if(holder)
		UnregisterSignal(holder, list(COMSIG_MOVABLE_MOVED, COMSIG_QDELETING))
	holder = new_holder
	trail = null
	if(holder)
		RegisterSignal(holder, COMSIG_MOVABLE_MOVED, PROC_REF(on_holder_moved))
		RegisterSignal(holder, COMSIG_QDELETING, PROC_REF(on_holder_lost))

/obj/item/halter/proc/on_holder_lost(datum/source)
	SIGNAL_HANDLER
	set_holder(null)

/obj/item/halter/proc/on_holder_moved(mob/source, atom/old_loc)
	SIGNAL_HANDLER
	if(!short_lead || tied_to || !LAZYLEN(led))
		return
	var/turf/left = get_turf(old_loc)
	if(!left || left == get_turf(source))
		return
	if(!trail)
		trail = list()
	trail.Insert(1, left)
	if(length(trail) > HALTER_MAX_LED)
		trail.len = HALTER_MAX_LED
	INVOKE_ASYNC(src, PROC_REF(walk_trail))

/obj/item/halter/proc/walk_trail()
	for(var/i in 1 to min(LAZYLEN(led), length(trail)))
		var/mob/living/simple_animal/animal = led[i]
		var/datum/component/leash/leash = animal.GetComponent(/datum/component/leash)
		leash?.pull_to(trail[i])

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
	animal.hold_still()
	if(!do_after(user, HALTER_TIE_TIME, target = animal) || QDELETED(animal) || animal.stat == DEAD || animal.GetComponent(/datum/component/leash) || LAZYLEN(led) >= HALTER_MAX_LED)
		return
	LAZYADD(led, animal)
	ADD_TRAIT(animal, TRAIT_HALTERED, REF(src))
	RegisterSignal(animal, list(COMSIG_QDELETING, COMSIG_LIVING_DEATH, COMSIG_MOVABLE_BUCKLE), PROC_REF(on_led_lost))
	animal.AddComponent(/datum/component/leash, src, HALTER_LEAD_DISTANCE, null, null, "fishing_line", 'icons/effects/beam.dmi', FALSE, CALLBACK(src, PROC_REF(on_snap), animal), null, HALTER_ROPE_COLOR, HALTER_SNAP_DISTANCE)
	apply_lead()
	user.visible_message(span_notice("[user] halters \the [animal]."), span_notice("I halter \the [animal]."))

/obj/item/halter/proc/tie(obj/structure/post, mob/living/user)
	if(!do_after(user, HALTER_TIE_TIME, target = post) || !LAZYLEN(led) || QDELETED(post))
		return
	tied_to = post
	apply_lead()
	if(!user.transferItemToLoc(src, get_turf(post)))
		tied_to = null
		apply_lead()
		return
	anchored = TRUE
	RegisterSignal(post, COMSIG_QDELETING, PROC_REF(on_post_lost))
	user.visible_message(span_notice("[user] ties the halter to \the [post]."), span_notice("I tie the halter to \the [post]."))

/obj/item/halter/proc/apply_lead()
	var/place = 0
	for(var/mob/living/simple_animal/animal as anything in led)
		place++
		var/datum/component/leash/leash = animal.GetComponent(/datum/component/leash)
		if(!leash)
			continue
		leash.tight = short_lead && !tied_to
		leash.set_distance(tied_to ? HALTER_TIE_DISTANCE : (short_lead ? place : HALTER_LEAD_DISTANCE))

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
	else
		apply_lead()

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
