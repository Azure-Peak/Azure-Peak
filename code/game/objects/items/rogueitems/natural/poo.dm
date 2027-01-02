/obj/item/natural/poo
	name = "nightsoil"
	desc = "It smells awful."
	icon_state = "humpoo"
	dropshrink = 0.75
	throwforce = 0
	firefuel = 5 MINUTES
	resistance_flags = FLAMMABLE
	w_class = WEIGHT_CLASS_TINY
	bundling_time = 1 SECONDS
	bundletype = /obj/item/natural/bundle/poo

/obj/item/natural/poo/cow
	name = "cow pie"
	desc = "It smells awful, but I know it's just digested grass... right?"
	icon_state = "cowpoo"
	bundletype = /obj/item/natural/bundle/poo/cow

/obj/item/natural/poo/horse
	name = "droppings"
	desc = "It smells awful, but I know it's just digested grass."
	icon_state = "horsepoo"
	bundletype = /obj/item/natural/bundle/poo/horse

/obj/item/natural/poo/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Nightsoil can be used as fertilizer, in order to improve a crop's health. To do so, left-click the crop or its soil while holding the nightsoil.")
	. += span_info("Nightsoil can be piled together for easier carrying.")
	. += span_info("Nightsoil can be burned as fuel in a fire.")
	. += span_info("Left-click manure on the ground with a hoe or a pitchfork to work it into the soil. Each portion will plant short grass on one open tile beside it or on the tile itself.")

/obj/item/natural/poo/attackby(obj/item/I, mob/living/user, params)
	if(work_in_manure(src, I, user))
		return TRUE
	return ..()

/obj/item/natural/bundle/poo/attackby(obj/item/I, mob/living/user)
	if(work_in_manure(src, I, user))
		return TRUE
	return ..()

/obj/item/natural/bundle/poo
	name = "pile of nightsoil"
	desc = "Nightsoil heaped together for carrying."
	icon = 'icons/roguetown/items/poo_piles.dmi'
	icon_state = "humpoo_pile1"
	dropshrink = 0.75
	firefuel = 5 MINUTES
	maxamount = POO_BUNDLE_MAX
	stacktype = /obj/item/natural/poo
	stackname = "portions of nightsoil"
	bundle_verb = "heap"
	bundle_noun = "pile"
	icon1 = "humpoo_pile1"
	icon1step = 3
	icon2 = "humpoo_pile2"
	icon2step = 6
	icon3 = "humpoo_pile3"

/obj/item/natural/bundle/poo/cow
	name = "pile of cow pies"
	desc = "Cow pies heaped together for carrying."
	icon_state = "cowpoo_pile1"
	stacktype = /obj/item/natural/poo/cow
	stackname = "cow pies"
	icon1 = "cowpoo_pile1"
	icon2 = "cowpoo_pile2"
	icon3 = "cowpoo_pile3"

/obj/item/natural/bundle/poo/horse
	name = "pile of droppings"
	desc = "Droppings heaped together for carrying."
	icon_state = "horsepoo_pile1"
	stacktype = /obj/item/natural/poo/horse
	stackname = "droppings"
	icon1 = "horsepoo_pile1"
	icon2 = "horsepoo_pile2"
	icon3 = "horsepoo_pile3"

/obj/item/natural/bundle/poo/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Left-click a crop or its soil with the pile to fertilize it with one portion.")

/proc/drop_poo(turf/where, obj/item/natural/poo_type, amount = 1)
	var/bundle_type = ispath(poo_type, /obj/item/natural) ? initial(poo_type.bundletype) : null
	if(!bundle_type)
		for(var/i in 1 to amount)
			new poo_type(where)
		return
	for(var/obj/item/natural/loose in where)
		if(loose.type != poo_type || loose.atc_sealed || loose.stockpile_stamped)
			continue
		amount++
		qdel(loose)
	for(var/obj/item/natural/bundle/pile in where)
		if(pile.type != bundle_type || pile.atc_sealed || pile.stockpile_stamped || pile.amount >= pile.maxamount)
			continue
		var/added = min(amount, pile.maxamount - pile.amount)
		pile.amount += added
		pile.update_bundle()
		amount -= added
		if(amount <= 0)
			return
	while(amount > 0)
		if(amount == 1)
			new poo_type(where)
			return
		var/obj/item/natural/bundle/pile = new bundle_type(where)
		pile.amount = min(amount, pile.maxamount)
		pile.update_bundle()
		amount -= pile.amount

/proc/work_in_manure(obj/item/manure, obj/item/tool, mob/living/user)
	var/turf/center = manure.loc
	if(!isturf(center))
		return FALSE
	if(!istype(tool, /obj/item/rogueweapon/hoe) && (!istype(tool, /obj/item/rogueweapon/pitchfork) || user.used_intent?.type == DUMP_INTENT))
		return FALSE
	user.changeNext_move(CLICK_CD_MELEE)
	if(!length(manure_spread_tiles(center)))
		to_chat(user, span_warning("There's no open ground here for grass."))
		return TRUE
	playsound(center, 'sound/items/dig_shovel.ogg', 100, TRUE)
	if(!do_after(user, get_farming_do_time(user, MANURE_SPREAD_TIME), target = manure) || QDELETED(manure) || manure.loc != center)
		return TRUE
	var/obj/item/natural/bundle/pile = manure
	var/portions = istype(pile) ? pile.amount : 1
	var/sown = 0
	for(var/turf/tile as anything in shuffle(manure_spread_tiles(center)))
		if(sown >= portions)
			break
		new /obj/structure/flora/grass_stubble(tile)
		sown++
	if(!sown)
		return TRUE
	apply_farming_fatigue(user, 10)
	user.visible_message(span_notice("[user] plows \the [manure] into the ground."), span_notice("I plow \the [manure] into the ground, creating [sown] tile[sown == 1 ? "" : "s"] of short grass."))
	if(istype(pile))
		pile.use(sown)
	else
		qdel(manure)
	return TRUE

/proc/manure_spread_tiles(turf/center)
	. = list()
	for(var/turf/open/tile in range(MANURE_SPREAD_RANGE, center))
		if(can_sow_grass(tile))
			. += tile

/proc/is_poo_item(obj/item/I)
	return istype(I, /obj/item/natural/poo) || istype(I, /obj/item/natural/bundle/poo)
