/obj/item/nightsoil_pot
	name = "endless potte of nitesoil"
	desc = "A clay pot taken from a goblin's camp. No matter how much is emptied from it, it always refill itself. Does the goblins actually use this to relieve themselves?"
	icon = 'icons/roguetown/items/cooking.dmi'
	icon_state = "clayporcelainpotraw"
	w_class = WEIGHT_CLASS_NORMAL
	grid_width = 64
	grid_height = 64
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE
	var/portions = NIGHTSOIL_POT_PORTIONS
	var/refill_day = 0

/obj/item/nightsoil_pot/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/nightsoil_pot/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "smells too much")

/obj/item/nightsoil_pot/update_overlays()
	. = ..()
	if(!portions)
		return
	var/mutable_appearance/filling = mutable_appearance('modular/Neu_Food/icons/cookware/pot.dmi', portions > NIGHTSOIL_POT_PORTIONS / 2 ? "pote_full" : "pote_half")
	filling.color = "#7a4a22"
	. += filling

/obj/item/nightsoil_pot/examine(mob/user)
	. = ..()
	refill()
	. += span_info("It holds [portions] of [NIGHTSOIL_POT_PORTIONS] portions.")

/obj/item/nightsoil_pot/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Left-click a patch of soil to fertilize it. It will refill every dae.")

/obj/item/nightsoil_pot/pre_attack(atom/A, mob/living/user, params)
	if(!istype(A, /obj/structure/soil))
		return ..()
	refill()
	if(!portions)
		to_chat(user, span_warning("[src] is empty."))
		return TRUE
	var/obj/structure/soil/soil = A
	if(soil.apply_fertilizer(NIGHTSOIL_POT_FERTILIZE, user))
		portions--
		update_icon()
	return TRUE

/obj/item/nightsoil_pot/proc/refill()
	if(refill_day >= GLOB.dayspassed)
		return
	refill_day = GLOB.dayspassed
	portions = NIGHTSOIL_POT_PORTIONS
	update_icon()
