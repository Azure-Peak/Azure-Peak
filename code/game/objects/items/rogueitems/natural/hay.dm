/obj/item/natural/hay
	name = "hay"
	desc = "Cut grass, dried for use as animal fodder."
	icon_state = "fibers"
	possible_item_intents = list(/datum/intent/use)
	gender = PLURAL
	force = 0
	throwforce = 0
	obj_flags = null
	color = HAY_COLOR
	bundling_time = 1 SECONDS
	firefuel = 5 MINUTES
	resistance_flags = FLAMMABLE
	max_integrity = 20
	w_class = WEIGHT_CLASS_TINY
	bundletype = /obj/item/natural/bundle/hay

/obj/item/natural/hay/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Grazing animals eat hay. It can be bundled for easier carrying or built into a bale.")

/obj/item/natural/bundle/hay
	name = "hay bundle"
	desc = "Hay bound together for carrying."
	icon_state = "fibersroll1"
	color = HAY_COLOR
	maxamount = HAY_BUNDLE_MAX
	stacktype = /obj/item/natural/hay
	stackname = "portions of hay"
	icon1step = HAY_BUNDLE_MAX / 2
	icon2step = HAY_BUNDLE_MAX
	firefuel = 5 MINUTES
	resistance_flags = FLAMMABLE
	max_integrity = 20
	w_class = WEIGHT_CLASS_TINY

/obj/item/natural/bundle/hay/full
	icon_state = "fibersroll2"
	amount = HAY_BUNDLE_MAX

/proc/is_hay_item(obj/item/I)
	return istype(I, /obj/item/natural/hay) || istype(I, /obj/item/natural/bundle/hay)
