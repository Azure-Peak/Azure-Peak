/obj/item/flint
	name = "flint"
	desc = "A jagged piece of flint, witness to the dances of fire and stone."
	icon_state = "flint"
	gripped_intents = null
	//dropshrink = 0.75
	force = 0
	throwforce = 0
	slot_flags = ITEM_SLOT_HIP
	obj_flags = null
	w_class = WEIGHT_CLASS_SMALL
	icon = 'icons/roguetown/items/lighting.dmi'
	var/flintcd = 0
	anvilrepair = /datum/skill/craft/blacksmithing
	resistance_flags = FIRE_PROOF
	grid_height = 32
	grid_width = 32

/obj/item/flint/get_mechanics_examine(mob/user)
	. = ..()
	. += IGNITER_HINT

/obj/item/flint/attack_self(mob/living/user)
	if(world.time < flintcd + 10)
		return
	flintcd = world.time
	playsound(user, 'sound/items/flint.ogg', 100, FALSE)
	flick("flintstrike", src)
	if(prob(80))
		user.flash_fullscreen("whiteflash")
		var/datum/effect_system/spark_spread/S = new()
		var/turf/front = get_step(user,user.dir)
		S.set_up(1, 1, front)
		S.start()
		to_chat(user, span_notice("\The [src] produces an igniting spark!"))
	else
		to_chat(user, span_info("\The [src] sparks unsuccessfully."))

/obj/item/flint/afterattack(atom/movable/A, mob/user, proximity)
	. = ..()
	if(!proximity)
		return
	var/obj/O = A
	if(!user.cmode && (isturf(A) || (isobj(A) && (O.resistance_flags & FLAMMABLE))))
		return
	if(world.time < flintcd + 10)
		return
	flintcd = world.time
	playsound(user, 'sound/items/flint.ogg', 100, FALSE)
	flick("flintstrike", src)
	if(prob(90))
		A.spark_act()
		user.log_arson(A, src)
		user.flash_fullscreen("whiteflash")
		to_chat(user, span_notice("\The [src] produces an igniting spark!"))
	else
		to_chat(user, span_info("\The [src] sparks unsuccessfully."))
