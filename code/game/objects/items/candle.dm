#define CANDLE_LUMINOSITY	3
/obj/item/candle
	name = "candle"
	desc = "A wick repeatedly dipped into melted beespiderwax to form a candle."
	icon = 'icons/obj/candle.dmi'
	icon_state = "candle1"
	item_state = "candle1"
	w_class = WEIGHT_CLASS_TINY
	experimental_inhand = TRUE
	possible_item_intents = list(/datum/intent/use) //If this affects candles lighting anything, remove this entire line to fix it.
	light_color = LIGHT_COLOR_FIRE
	heat = 1000
	var/wax = 1000
	var/lit = FALSE
	var/infinite = FALSE
	var/start_lit = FALSE
	var/melted_item = /obj/item/trash/candle

/obj/item/candle/lit
	start_lit = TRUE
	icon_state = "candle1_lit"

/obj/item/candle/Initialize(mapload)
	. = ..()
	if(start_lit)
		light()

/obj/item/candle/update_icon()
	icon_state = "candle[(wax > 400) ? ((wax > 750) ? 1 : 2) : 3][lit ? "_lit" : ""]"

/obj/item/candle/afterattack(atom/movable/A, mob/user, proximity)
	. = ..()
	if(!proximity)
		return
	var/obj/O = A
	if(lit && !ismob(A) && (user.cmode || !(isturf(A) || (isobj(A) && (O.resistance_flags & FLAMMABLE)))))
		A.fire_act()
		user.log_arson(A, src)

/obj/item/candle/attack(mob/living/M, mob/living/user)
	if(light_cig(M, user))
		return TRUE
	return ..()

/obj/item/candle/Crossed(H as mob|obj)
	if(ishuman(H)) //i guess carp and shit shouldn't set them off
		var/mob/living/carbon/M = H
		if(M.m_intent == MOVE_INTENT_RUN)
			wax = 100
			put_out_candle()

/obj/item/candle/fire_act(added, maxstacks)
	if(!lit)
		light()
		return TRUE
	return ..()

/obj/item/candle/spark_act()
	fire_act()

/obj/item/candle/get_mechanics_examine(mob/user)
	. = ..()
	. += IGNITER_HINT

/obj/item/candle/get_temperature()
	return lit * heat

/obj/item/candle/proc/light(show_message)
	if(!lit)
		lit = TRUE
		if(show_message)
			usr.visible_message(show_message)
		set_light(CANDLE_LUMINOSITY)
		START_PROCESSING(SSobj, src)
		update_icon()

/obj/item/candle/proc/put_out_candle()
	if(!lit)
		return
	lit = FALSE
	update_icon()
	set_light(0)
	return TRUE

/obj/item/candle/extinguish()
	put_out_candle()
	return ..()

/obj/item/candle/process()
	if(!lit)
		return PROCESS_KILL
	if(!infinite)
		wax--
	if(!wax)
		new melted_item(loc)
		qdel(src)
		return PROCESS_KILL
	update_icon()
	open_flame()

/obj/item/candle/attack_self(mob/user)
	if(put_out_candle())
		user.visible_message(span_notice("[user] snuffs [src]."))

/obj/item/candle/yellow
	icon = 'icons/roguetown/items/lighting.dmi'

/obj/item/candle/yellow/lit
	start_lit = TRUE
	icon_state = "candle1_lit"

/obj/item/candle/eora
	icon = 'icons/roguetown/items/lighting.dmi'
	name = "eora's candle"
	desc = "A heart-shaped candle blessed by Eora, with a pink flame and a \
		sweet floral scent."
	icon_state = "candle_eora"
	melted_item = /obj/item/trash/candle/eora
	light_color = "#ff13d8ff"
	infinite = TRUE

/obj/item/candle/eora/update_icon()
	icon_state = "candle_eora[lit ? "_lit" : ""]"

/obj/item/candle/eora/lit
	start_lit = TRUE
	icon_state = "candle_eora_lit"

/obj/item/candle/infinite
	infinite = TRUE
	start_lit = TRUE

/obj/item/candle/skull
	icon = 'icons/roguetown/items/lighting.dmi'
	icon_state = "skullcandle"
	desc = "A rather macabre way to hold a candle. Fit for crypts and old dusty libraries."
	infinite = TRUE

/obj/item/candle/skull/update_icon()
	icon_state = "skullcandle[lit ? "_lit" : ""]"

/obj/item/candle/skull/lit
	start_lit = TRUE
	icon_state = "skullcandle_lit"

/obj/item/candle/candlestick/gold
	name = "three-stick gold candlestick"
	icon = 'icons/roguetown/items/lighting.dmi'
	icon_state = "gcandelabra"
	infinite = TRUE
	sellprice = 40
	possible_item_intents = list(/datum/intent/use, /datum/intent/hit)
	force = 12 //Bludgeons!

/obj/item/candle/candlestick/gold/update_icon()
	icon_state = "gcandelabra[lit ? "_lit" : ""]"

/obj/item/candle/candlestick/gold/lit
	icon_state = "gcandelabra_lit"
	start_lit = TRUE

/obj/item/candle/candlestick/silver
	name = "three-stick silver candlestick"
	icon = 'icons/roguetown/items/lighting.dmi'
	icon_state = "scandelabra"
	infinite = TRUE
	sellprice = 60
	is_silver = TRUE
	is_lesser_silver = TRUE
	possible_item_intents = list(/datum/intent/use, /datum/intent/hit)
	force = 12 //Bludgeons!

/obj/item/candle/candlestick/silver/update_icon()
	icon_state = "scandelabra[lit ? "_lit" : ""]"

/obj/item/candle/candlestick/silver/lit
	icon_state = "scandelabra_lit"
	start_lit = TRUE

/obj/item/candle/candlestick/gold/single
	name = "one-stick gold candlestick"
	icon = 'icons/roguetown/items/lighting.dmi'
	icon_state = "singlegcandelabra"
	infinite = TRUE
	sellprice = 30
	possible_item_intents = list(/datum/intent/use, /datum/intent/hit)
	force = 12 //Bludgeons!

/obj/item/candle/candlestick/gold/single/update_icon()
	icon_state = "singlegcandelabra[lit ? "_lit" : ""]"

/obj/item/candle/candlestick/gold/single/lit
	icon_state = "singlegcandelabra_lit"
	start_lit = TRUE

/obj/item/candle/candlestick/silver/single
	name = "one-stick silver candlestick"
	icon = 'icons/roguetown/items/lighting.dmi'
	icon_state = "singlescandelabra"
	infinite = TRUE
	sellprice = 50
	possible_item_intents = list(/datum/intent/use, /datum/intent/hit)
	force = 12 //Bludgeons!
	is_silver = TRUE
	is_lesser_silver = TRUE

/obj/item/candle/candlestick/silver/single/update_icon()
	icon_state = "singlescandelabra[lit ? "_lit" : ""]"

/obj/item/candle/candlestick/silver/single/lit
	icon_state = "singlescandelabra_lit"
	start_lit = TRUE

/obj/item/candle/gold
	name = "gold candle"
	icon = 'icons/roguetown/items/lighting.dmi'
	icon_state = "gcandle"
	infinite = TRUE
	sellprice = 30

/obj/item/candle/gold/update_icon()
	icon_state = "gcandle[lit ? "_lit" : ""]"

/obj/item/candle/gold/lit
	icon_state = "gcandle_lit"
	start_lit = TRUE

/obj/item/candle/silver
	name = "silver candle"
	icon = 'icons/roguetown/items/lighting.dmi'
	icon_state = "scandle"
	infinite = TRUE
	sellprice = 50
	is_silver = TRUE
	is_lesser_silver = TRUE

/obj/item/candle/silver/update_icon()
	icon_state = "scandle[lit ? "_lit" : ""]"

/obj/item/candle/silver/lit
	icon_state = "scandle_lit"

#undef CANDLE_LUMINOSITY
