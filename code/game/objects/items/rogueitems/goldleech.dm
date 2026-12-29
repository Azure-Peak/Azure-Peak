// Goldleech is an item meant to deal with the problem caused by the MEISTER system and the fact that adventurers / people who out of town are often broke. The idea is that by intercepting and coercing them into accepting a gold leech, you drain a limited amount of mammons and can thus "rob" them. The idea is that you now can access their protected bank balance, while it mechanically prevent daisy chain robbing or bad faith robbing to hopefully not turn wretches into the Obstacle You Must Remove To Get Back to PVE Loop.

#define GOLDLEECH_USE_TIME (5 SECONDS)
#define GOLDLEECH_COLOUR "#ffc933"
#define GOLDLEECH_FILTER "goldleech_glow"

/obj/item/goldleech
	name = "\improper GOLDLEECH"
	desc = "A vicious little creature, meant to suck out the blood of someone so that those in the know can use it to circumvent a MEISTER and drain the mammons that rightfully belong to them. Alas, a GOLDLEECH's blood is impure and the MEISTER will stop one from withdrawing more gold once it detects it, so it can only be used sparingly and for a limited amount of mammons."
	icon = 'icons/roguetown/items/goldleech.dmi'
	icon_state = "goldleech"
	item_state = "goldleech"
	dropshrink = 0.8
	throw_speed = 3
	throw_range = 7
	grid_height = 32
	grid_width = 32
	force = 0
	throwforce = 0
	possible_item_intents = list(/datum/intent/use)
	slot_flags = ITEM_SLOT_HIP
	experimental_inhand = TRUE
	w_class = WEIGHT_CLASS_SMALL
	sellprice = 0
	var/stored = 0
	var/datum/weakref/victim_ref
	var/drawing = FALSE

/obj/item/goldleech/Initialize(mapload)
	. = ..()
	set_light(1.5, 1, 1, l_color = GOLDLEECH_COLOUR)
	pulse()

/obj/item/goldleech/proc/pulse()
	add_filter(GOLDLEECH_FILTER, 1, list("type" = "drop_shadow", "x" = 0, "y" = 0, "size" = 1, "offset" = 1, "color" = GOLDLEECH_COLOUR))
	animate(get_filter(GOLDLEECH_FILTER), size = is_loaded() ? 5 : 3, time = 0.8 SECONDS, easing = SINE_EASING, loop = -1)
	animate(size = 1, time = 0.8 SECONDS, easing = SINE_EASING)

/obj/item/goldleech/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Use it on a living person for [DisplayTimeText(GOLDLEECH_USE_TIME)] to take [GOLDLEECH_DRAW_BALANCE * 100]% of their MEISTER account balance, between [GOLDLEECH_DRAW_MIN] and [GOLDLEECH_DRAW_MAX] mammon. It will fail if either of you moves.")
	. += span_info("You can also use it on the recently dead (within the last minute), or if they're unrevivable.")
	. += span_info("If they cannot pay it, it will become debt which will be deducted from later deposits.")
	. += span_info("The same person can only be robbed every [DisplayTimeText(GOLDLEECH_DRAW_COOLDOWN)].")
	. += span_info("Once it is full, use it on a battered navigator to redeem the money, it can then be reused again.")

/obj/item/goldleech/examine(mob/user)
	. = ..()
	if(is_loaded())
		. += span_warning("It is swollen with [stored] mammon worth of blood.")

/obj/item/goldleech/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.5,"sx" = -4,"sy" = -6,"nx" = 9,"ny" = -6,"wx" = -6,"wy" = -4,"ex" = 4,"ey" = -6,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.5,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/goldleech/update_icon()
	. = ..()
	icon_state = is_loaded() ? "goldleech_full" : "goldleech"
	name = is_loaded() ? "swollen GOLDLEECH" : initial(name)

/obj/item/goldleech/proc/is_loaded()
	return stored > 0

/obj/item/goldleech/proc/unload()
	stored = 0
	victim_ref = null
	update_icon()
	pulse()

/obj/item/goldleech/pre_attack(atom/A, mob/living/user, params)
	. = ..()
	if(.)
		return
	if(isliving(A))
		draw_from(A, user)
		return TRUE
	if(istype(A, /obj/item/roguemachine/navigator/smuggler))
		redeem(A, user)
		return TRUE

/obj/item/goldleech/proc/can_draw(mob/living/carbon/human/victim, mob/living/user, check_death_window = TRUE)
	if(is_loaded())
		to_chat(user, span_warning("\The [src] is already full."))
		return FALSE
	if(victim == user || !ishuman(victim) || !victim.mind)
		to_chat(user, span_warning("\The [src] has no use for this blood."))
		return FALSE
	if(check_death_window && victim.stat == DEAD && !HAS_TRAIT(victim, TRAIT_DNR) && world.time > victim.timeofdeath + GOLDLEECH_DEATH_WINDOW)
		to_chat(user, span_warning("The [src] has no use for blood from the recently dead."))
		return FALSE
	if(!SStreasury.can_goldleech_draw(victim))
		to_chat(user, span_warning("\The [src] refuses to take the blood of this person!"))
		return FALSE
	return TRUE

/obj/item/goldleech/proc/draw_from(mob/living/carbon/human/victim, mob/living/user)
	if(drawing || user.doing || !can_draw(victim, user))
		return
	drawing = TRUE
	user.visible_message(span_danger("[user] presses [src] onto [victim]!"), span_notice("I press [src] onto [victim]."))
	to_chat(victim, span_userdanger("\The [src] is drinking my blood!"))
	playsound(src, 'sound/misc/drink_blood.ogg', 75, FALSE, 3)
	var/finished = do_after(user, GOLDLEECH_USE_TIME, target = victim)
	drawing = FALSE
	if(QDELETED(src))
		return
	if(!finished)
		to_chat(user, span_warning("\The [src] loses its grip!"))
		return
	if(!can_draw(victim, user, check_death_window = FALSE))
		return
	var/list/drawn = SStreasury.goldleech_draw(victim)
	if(!drawn)
		return
	var/taken = drawn[1]
	var/borrowed = drawn[2]
	stored = taken + borrowed
	victim_ref = WEAKREF(victim)
	playsound(src, 'sound/gore/flesh_eat_03.ogg', 75, FALSE, 3)
	to_chat(user, span_notice("\The [src] swells with [stored] mammon worth of blood."))
	to_chat(victim, span_userdanger("\The [src] took [taken] mammon from my account.[borrowed > 0 ? " I owe an additional [borrowed] mammon in debt." : ""]"))
	update_icon()
	pulse()
	log_combat(user, victim, "used a goldleech on", src, "([taken]m taken, [borrowed]m debt)")
	log_game("GOLDLEECH: [key_name(user)] drew [taken]m and [borrowed]m of debt from [key_name(victim)] at [AREACOORD(user)]")

/obj/item/goldleech/proc/redeem(obj/item/roguemachine/navigator/smuggler/machine, mob/living/user)
	if(!is_loaded())
		to_chat(user, span_warning("\The [src] is empty."))
		return
	if(user.doing)
		return
	user.visible_message(span_notice("[user] presses [src] into [machine]."), span_notice("I press [src] into [machine]."))
	if(!do_after(user, GOLDLEECH_USE_TIME, target = machine) || QDELETED(src) || !is_loaded())
		return
	var/fee = whole_mammon(stored * GOLDLEECH_HANDLING_FEE)
	var/payout = stored - fee
	var/mob/living/victim = victim_ref?.resolve()
	unload()
	playsound(machine, 'sound/misc/hiss.ogg', 100, FALSE, -1)
	playsound(src, 'sound/misc/maneaterspit.ogg', 75, FALSE, 3)
	budget2change(payout, custom_turf = get_turf(user))
	machine.visible_message(span_info("\The [machine] drains [src] and spits out [payout] mammon."))
	machine.say("Thank you for your contribution. Your payment of [payout] mammon has been given, less [fee] mammon of handling fees.")
	log_game("GOLDLEECH: [key_name(user)] redeemed [payout]m ([fee]m fee) drawn from [victim ? key_name(victim) : "a departed victim"] at [AREACOORD(user)]")

#undef GOLDLEECH_USE_TIME
#undef GOLDLEECH_COLOUR
#undef GOLDLEECH_FILTER
