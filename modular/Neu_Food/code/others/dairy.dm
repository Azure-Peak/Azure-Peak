/* * * * * * * * * * * * * * *	*
 *								*
 *		Butter & Cheese			*
 *									*
 *								*
 * * * * * * * * * * * * * * *	*/

/*	........	Salting milk (for butter & cheesemaking)	................ */
/datum/reagent/consumable/milk/salted
	name = "salted milk"
	taste_description = "salty milk"

/obj/item/reagent_containers/attackby(obj/item/I, mob/living/user, params) // add cook time to containers
	..()
	update_cooktime(user)

/*	............	Salting milk, churning butter & straining fresh cheese	................ */
/obj/item/reagent_containers/glass/bucket/attackby(obj/item/I, mob/living/user, params)
	update_cooktime(user)
	if(istype(I, /obj/item/reagent_containers/powder/salt))
		if(!reagents.has_reagent(/datum/reagent/consumable/milk, MILK_SALTING_MINIMUM))
			to_chat(user, span_warning("Not enough milk."))
			return
		to_chat(user, span_warning("Adding salt to the milk."))
		playsound(src, pick('sound/foley/waterwash (1).ogg','sound/foley/waterwash (2).ogg'), 100, FALSE)
		if(do_after(user,short_cooktime, target = src))
			add_sleep_experience(user, /datum/skill/craft/cooking, user.STAINT)
			var/salted = min(reagents.get_reagent_amount(/datum/reagent/consumable/milk), MILK_SALTED_PER_SALT)
			reagents.remove_reagent(/datum/reagent/consumable/milk, salted)
			reagents.add_reagent(/datum/reagent/consumable/milk/salted, salted)
			qdel(I)
		return
	if(istype(I, /obj/item/kitchen/spoon))
		if(!reagents.has_reagent(/datum/reagent/consumable/milk/salted, MILK_PER_BUTTER))
			to_chat(user, span_warning("Not enough salted milk."))
			return
		user.visible_message(span_info("[user] churns butter..."))
		while(reagents.has_reagent(/datum/reagent/consumable/milk/salted, MILK_PER_BUTTER))
			playsound(get_turf(user), 'modular/Neu_Food/sound/churn.ogg', 100, TRUE, -1)
			if(!do_after(user, long_cooktime, target = src))
				break
			if(!reagents.has_reagent(/datum/reagent/consumable/milk/salted, MILK_PER_BUTTER))
				break
			add_sleep_experience(user, /datum/skill/craft/cooking, user.STAINT)
			reagents.remove_reagent(/datum/reagent/consumable/milk/salted, MILK_PER_BUTTER)
			new /obj/item/reagent_containers/food/snacks/butter(drop_location())
		return
	if((istype(I, /obj/item/natural/cloth) || istype(I, /obj/item/natural/bundle/cloth)) && reagents.has_reagent(/datum/reagent/consumable/milk/salted, MILK_PER_FRESH_CHEESE))
		user.visible_message(span_info("[user] strains fresh cheese..."))
		while(reagents.has_reagent(/datum/reagent/consumable/milk/salted, MILK_PER_FRESH_CHEESE))
			playsound(src, pick('sound/foley/waterwash (1).ogg','sound/foley/waterwash (2).ogg'), 100, FALSE)
			if(!do_after(user, long_cooktime, target = src))
				break
			if(!reagents.has_reagent(/datum/reagent/consumable/milk/salted, MILK_PER_FRESH_CHEESE))
				break
			add_sleep_experience(user, /datum/skill/craft/cooking, user.STAINT)
			reagents.remove_reagent(/datum/reagent/consumable/milk/salted, MILK_PER_FRESH_CHEESE)
			new /obj/item/reagent_containers/food/snacks/rogue/cheese(drop_location())
		return
	..()

// -------------- BUTTER -----------------
/obj/item/reagent_containers/food/snacks/butter
	dish_type = DISH_DAIRY
	icon = 'modular/Neu_Food/icons/others/dairy.dmi'
	name = "stick of butter"
	desc = "Delicious fattiness, fit for elevating meals-a-plenty."
	icon_state = "butter6"
	list_reagents = list(/datum/reagent/consumable/nutriment = BUTTER_NUTRITION)
	faretype = FARE_IMPOVERISHED
	slice_path = /obj/item/reagent_containers/food/snacks/butterslice
	slices_num = 6
	slice_batch = FALSE
	bitesize = 6
	slice_sound = TRUE

/obj/item/reagent_containers/food/snacks/butter/attackby(obj/item/I, mob/living/user, params)
	update_cooktime(user)
	if(istype(I, /obj/item/reagent_containers/food/snacks/rogue/egg))
		to_chat(user, span_notice("Cracking an egg over the butter."))
		if(do_after(user, short_cooktime, target = src))
			playsound(get_turf(user), 'modular/Neu_Food/sound/eggbreak.ogg', 100, TRUE, -1)
			new /obj/item/reagent_containers/food/snacks/rogue/foodbase/squires_delight(drop_location())
			qdel(I)
			qdel(src)
			return
	return ..()

/obj/item/reagent_containers/food/snacks/butter/update_icon()
	if(slices_num)
		icon_state = "butter[slices_num]"
	else
		icon_state = "butter_slice"

/obj/item/reagent_containers/food/snacks/butter/On_Consume(mob/living/eater)
	..()
	if(slices_num)
		if(bitecount == 1)
			slices_num = 5
		if(bitecount == 2)
			slices_num = 4
		if(bitecount == 3)
			slices_num = 3
		if(bitecount == 4)
			slices_num = 2
		if(bitecount == 5)
			changefood(slice_path, eater)

/obj/item/reagent_containers/food/snacks/butterslice
	dish_type = DISH_DAIRY
	icon = 'modular/Neu_Food/icons/others/dairy.dmi'
	icon_state = "butter_slice"
	name = "butter"
	desc = "A portion of milky paradise. Kneading it into dough is necessary to prepare many of Psydonia's pastries, though the more humble-hearted prefer to simply doll up a slice of toast with it."
	faretype = FARE_IMPOVERISHED
	list_reagents = list(/datum/reagent/consumable/nutriment = 2)

/obj/item/reagent_containers/food/snacks/butterslice/attackby(obj/item/I, mob/living/user, params)
	var/found_table = has_table_surface(loc)
	update_cooktime(user)
	if(istype(I, /obj/item/reagent_containers/food/snacks/sugar))
		if(isturf(loc)&& (found_table))
			to_chat(user, span_notice("Mixing in sugar to make frosting..."))
			if(do_after(user, long_cooktime, target = src))
				playsound(get_turf(user), 'sound/foley/dropsound/food_drop.ogg', 30, TRUE, -1)
				new /obj/item/reagent_containers/food/snacks/rogue/frosting(drop_location())
				qdel(I)
				qdel(src)
			return
		else
			to_chat(user, span_warning("You need to put [src] on a table to work on it."))
	return ..()


/*	............	Making cheese wheel	................ */
/obj/item/natural/proc/start_cheese_wheel(obj/item/I, mob/living/user)
	if(!isturf(loc) || !has_table_surface(loc))
		to_chat(user, span_warning("You need to put [src] on a table to work on it."))
		return
	user.visible_message(span_info("[user] starts packing the cloth with fresh cheese..."))
	playsound(get_turf(user), 'sound/foley/dropsound/food_drop.ogg', 30, TRUE, -1)
	if(!do_after(user,3 SECONDS, target = src))
		return
	if(QDELETED(I) || !isturf(loc))
		return
	add_sleep_experience(user, /datum/skill/craft/cooking, user.STAINT)
	var/obj/item/reagent_containers/food/snacks/rogue/foodbase/cheesewheel/wheel = new(loc)
	qdel(I)
	INVOKE_ASYNC(wheel, TYPE_PROC_REF(/obj/item/reagent_containers/food/snacks/rogue/foodbase/cheesewheel, pack_nearby), user)
	spend_cheesecloth()

/obj/item/natural/proc/spend_cheesecloth()
	qdel(src)

/obj/item/natural/bundle/cloth/spend_cheesecloth()
	use(1)

/obj/item/natural/cloth/attackby(obj/item/I, mob/living/user, params)
	if(istype(I, /obj/item/reagent_containers/food/snacks/rogue/cheese))
		start_cheese_wheel(I, user)
		return
	..()

/obj/item/natural/bundle/cloth/attackby(obj/item/W, mob/living/user)
	if(istype(W, /obj/item/reagent_containers/food/snacks/rogue/cheese) && stacktype == /obj/item/natural/cloth)
		start_cheese_wheel(W, user)
		return
	return ..()

/obj/item/reagent_containers/food/snacks/rogue/foodbase/cheesewheel
	cuisine = CUISINE_OTAVAIS|CUISINE_NORTHERN|CUISINE_ETRUSCAN
	dish_type = DISH_DAIRY
	name = "unfinished cheese wheel"
	desc = "Clotted and salted milk, eager to be cocooned in cloth so that it may realize its fullest potential. You'll need three more servings of fresh cheese to finish it."
	icon = 'modular/Neu_Food/icons/others/dairy.dmi'
	icon_state = "cheesewheel_1"
	w_class = WEIGHT_CLASS_BULKY
	process_step = 1
	var/mature_proc = PROC_REF(maturing_done)

/obj/item/reagent_containers/food/snacks/rogue/foodbase/cheesewheel/attackby(obj/item/I, mob/living/user, params)
	var/found_table = has_table_surface(loc)
	update_cooktime(user)
	if(istype(I, /obj/item/reagent_containers/food/snacks/rogue/cheese))
		if(isturf(loc) && found_table)
			if(process_step == 4)
				return
			if(add_cheese(I, user))
				pack_nearby(user)
		else
			to_chat(user, span_warning("You need to put [src] on a table to work on it."))
	else
		return ..()

/obj/item/reagent_containers/food/snacks/rogue/foodbase/cheesewheel/proc/add_cheese(obj/item/I, mob/living/user)
	playsound(get_turf(user), 'sound/foley/dropsound/food_drop.ogg', 30, TRUE, -1)
	if(!do_after(user, short_cooktime, target = src))
		return FALSE
	if(QDELETED(I) || process_step >= 4)
		return FALSE
	add_sleep_experience(user, /datum/skill/craft/cooking, user.STAINT)
	process_step++
	qdel(I)
	switch(process_step)
		if(2)
			icon_state = "cheesewheel_2"
			desc = "You'll need two more servings of fresh cheese to finish it."
		if(3)
			icon_state = "cheesewheel_3"
			desc = "You'll need only one more serving of fresh cheese to finish it."
		if(4)
			name = "maturing cheese wheel"
			icon_state = "cheesewheel_end"
			desc = "Slowly solidifying, best left alone a bit longer."
			addtimer(CALLBACK(src, mature_proc), 5 MINUTES)
	return TRUE

/obj/item/reagent_containers/food/snacks/rogue/foodbase/cheesewheel/proc/pack_nearby(mob/living/user)
	update_cooktime(user)
	while(process_step < 4 && isturf(loc))
		var/obj/item/reagent_containers/food/snacks/rogue/cheese/cheese = locate() in loc
		if(!cheese || !add_cheese(cheese, user))
			break

/obj/item/reagent_containers/food/snacks/rogue/foodbase/cheesewheel/proc/maturing_done()
	playsound(src.loc, 'modular/Neu_Food/sound/rustle2.ogg', 100, TRUE, -1)
	new /obj/item/reagent_containers/food/snacks/rogue/cheddar(drop_location())
	new /obj/item/natural/cloth(drop_location())
	qdel(src)


// -------------- CHEESE -----------------
/obj/item/reagent_containers/food/snacks/rogue/cheese
	cuisine = CUISINE_OTAVAIS|CUISINE_NORTHERN|CUISINE_ETRUSCAN
	dish_type = DISH_DAIRY
	name = "fresh cheese"
	desc = "Clotted and salted milk, eager to be cocooned in cloth so that it may realize its fullest potential."
	icon = 'modular/Neu_Food/icons/others/dairy.dmi'
	icon_state = "freshcheese"
	bitesize = 1
	list_reagents = list(/datum/reagent/consumable/nutriment = FRESHCHEESE_NUTRITION)
	w_class = WEIGHT_CLASS_TINY
	tastes = list("cheese" = 1)
	faretype = FARE_POOR
	eat_effect = null
	rotprocess = SHELFLIFE_DECENT
	become_rot_type = null
	slice_path = null

/obj/item/reagent_containers/food/snacks/rogue/cheese/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Left-click a piece of cloth with the fresh cheese to begin packing it together. For the best results, ensure the piece of cloth is placed atop a table beforehand.")
	. += span_info("A bundle of cloth works as well. Fresh cheese lying on the same table is packed in without further clicks.")
	. += span_info("Repeating this process until four clumps of fresh cheese are used will result in a tied-together package. This package will eventually blossom into a cheese wheel, once enough time has passed.")

/obj/item/reagent_containers/food/snacks/rogue/cheddar
	cuisine = CUISINE_OTAVAIS|CUISINE_NORTHERN|CUISINE_ETRUSCAN
	dish_type = DISH_DAIRY
	name = "wheel of cheese"
	desc = "A hunk of burning love, aching to age."
	icon = 'modular/Neu_Food/icons/others/dairy.dmi'
	icon_state = "cheesewheel"
	bitesize = 10
	list_reagents = list(/datum/reagent/consumable/nutriment = FRESHCHEESE_NUTRITION*4)
	w_class = WEIGHT_CLASS_NORMAL
	tastes = list("cheese" = 1)
	faretype = FARE_POOR
	eat_effect = null
	rotprocess = SHELFLIFE_LONG
	slices_num = 6
	slice_batch = TRUE
	slice_path = /obj/item/reagent_containers/food/snacks/rogue/cheddarwedge
	become_rot_type = /obj/item/reagent_containers/food/snacks/rogue/cheddar/aged
	slice_sound = TRUE

/obj/item/reagent_containers/food/snacks/rogue/cheddar/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("If left undisturbed for long enough, cheese wheels will eventually age into a more decadent and delicious result.")

/obj/item/reagent_containers/food/snacks/rogue/cheddar/aged
	name = "wheel of aged cheese"
	desc = "A hunk of smoldering love, aged to perfection."
	icon = 'modular/Neu_Food/icons/others/dairy.dmi'
	icon_state = "blue_cheese"
	slice_path = /obj/item/reagent_containers/food/snacks/rogue/cheddarwedge/aged
	faretype = FARE_FINE
	become_rot_type = null
	rotprocess = null

/obj/item/reagent_containers/food/snacks/rogue/cheddarwedge
	cuisine = CUISINE_OTAVAIS|CUISINE_NORTHERN|CUISINE_ETRUSCAN
	dish_type = DISH_DAIRY
	name = "wedge of cheese"
	desc = "Talk about a chunk of cheddar!"
	icon = 'modular/Neu_Food/icons/others/dairy.dmi'
	icon_state = "cheese_wedge"
	bitesize = 3
	list_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_HALF_MEAL)
	w_class = WEIGHT_CLASS_TINY
	faretype = FARE_POOR
	tastes = list("cheese" = 1)
	eat_effect = null
	rotprocess = SHELFLIFE_LONG
	slices_num = 3
	slice_batch = TRUE
	slice_path = /obj/item/reagent_containers/food/snacks/rogue/cheddarslice
	become_rot_type = /obj/item/reagent_containers/food/snacks/rogue/cheddarwedge/aged

/obj/item/reagent_containers/food/snacks/rogue/cheddarwedge/aged
	name = "wedge of aged cheese"
	desc = "Fit for a king, or a particularly deserving mouse."
	icon = 'modular/Neu_Food/icons/others/dairy.dmi'
	icon_state = "blue_cheese_wedge"
	slice_path = /obj/item/reagent_containers/food/snacks/rogue/cheddarslice/aged
	faretype = FARE_FINE
	become_rot_type = null
	rotprocess = null

/obj/item/reagent_containers/food/snacks/rogue/cheddarslice
	cuisine = CUISINE_OTAVAIS|CUISINE_NORTHERN|CUISINE_ETRUSCAN
	dish_type = DISH_DAIRY
	name = "slice of cheese"
	desc = "A sliver of savoriness."
	icon = 'modular/Neu_Food/icons/others/dairy.dmi'
	icon_state = "cheese_slice"
	bitesize = 1
	list_reagents = list(/datum/reagent/consumable/nutriment = 1)
	w_class = WEIGHT_CLASS_TINY
	tastes = list("cheese" = 1)
	eat_effect = null
	faretype = FARE_POOR
	rotprocess = SHELFLIFE_SHORT
	slices_num = null
	slice_path = null
	become_rot_type = null
	bait_quality = TRAIT_BASIC_QUALITY_BAIT
	isbait = TRUE

/obj/item/reagent_containers/food/snacks/rogue/cheddarslice/aged
	name = "slice of aged cheese"
	desc = "A piece of paradise."
	icon = 'modular/Neu_Food/icons/others/dairy.dmi'
	icon_state = "blue_cheese_slice"
	faretype = FARE_FINE
	become_rot_type = null
	rotprocess = null
	bait_quality = TRAIT_GOOD_QUALITY_BAIT

// -------------- FROSTING -----------------
/obj/item/reagent_containers/food/snacks/rogue/frosting
	dish_type = DISH_DAIRY|DISH_SWEET
	name = "frosting"
	desc = "Butter mixed with sugar and whipped into a delicious frosting."
	icon = 'modular/Neu_Food/icons/others/dairy.dmi'
	icon_state = "frosting"
	bitesize = 1
	list_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_QUARTER_MEAL)
	w_class = WEIGHT_CLASS_TINY
	tastes = list("sugary frosting"=1)
	faretype = FARE_NEUTRAL
	eat_effect = /datum/status_effect/buff/sweet
