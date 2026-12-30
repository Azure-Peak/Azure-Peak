
/obj/item/natural
	icon = 'icons/roguetown/items/natural.dmi'
	lefthand_file = 'icons/mob/inhands/misc/food_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/misc/food_righthand.dmi'
	desc = ""
	w_class = WEIGHT_CLASS_TINY
	var/bundletype = null
	var/bundling_time = 4 SECONDS		// Base bundling time - make lower for small objects. Higher for large.
	var/quality = SMELTERY_LEVEL_NORMAL // To not ruin blacksmith recipes
	grid_width = 32
	grid_height = 32
	var/sharpening_factor = 0
	var/restores_max_sharpness = FALSE
	var/spark_chance = 0

/obj/item/natural/attackby(obj/item/W, mob/living/user)
	if(istype(W, /obj/item/natural) && (craft_blocked || W.craft_blocked))
		return
	if(istype(W, /obj/item/natural/bundle))
		if(item_flags & IN_STORAGE)
			to_chat(user, span_warning("It's hard to find [W] in my bag."))
			return
		var/obj/item/natural/bundle/B = W
		if(istype(src, B.stacktype))
			if(!seals_match(B))
				to_chat(user, span_warning("Marked goods will not bundle with unmarked ones."))
				return
			if(B.amount < B.maxamount)
				B.amount++
				B.update_bundle()
				user.visible_message(span_info("[user] adds [src] to [W]."))
				qdel(src)
			else
				to_chat(user, "There's not enough space in [W].")
			return
	else if(istype(W, /obj/item/natural/))
		var/obj/item/natural/B = W
		if(B.bundletype == src.bundletype && src.bundletype != null)
			if(!seals_match(B))
				to_chat(user, span_warning("Marked goods will not bundle with unmarked ones."))
				return
			var/obj/item/natural/bundle/N = new bundletype(src.loc)
			N.copy_seals(src)
			to_chat(user, span_info("You [N.bundle_verb] the [N.stackname] into a [N.bundle_noun]."))
			qdel(B)
			qdel(src)
			user.put_in_hands(N)
			return
	return ..()

// All "natural" items may have a "bundletype". Let's make bundling stuff a universal proc!
/obj/item/natural/attack_right(mob/user)
	. = ..()
	if(!src.bundletype || craft_blocked)
		return
	if(user.get_active_held_item())
		return
	to_chat(user, span_info("I begin to collect [src]."))
	if(move_after(user, bundling_time, target = src))
		// we're basically always just going to bundle the same kind of item. easier check.
		var/bundletype = src.type
		// list that contains all items we're going to try to bundle.
		var/list/bundle_jutsu = list()
		// search for items of the stacktype in the src turf.
		for(var/obj/item/natural/N in get_turf(src))
			if(istype(N, bundletype) && !N.craft_blocked && seals_match(N))
				bundle_jutsu += N
		// bundlecount is now = bundle_jutsu.len for easy counting purposes.
		var/bundlecount = bundle_jutsu.len
		while(bundlecount > 0)
			if(bundlecount == 1)
				var/obj/item/natural/N = bundle_jutsu[1]
				bundle_jutsu.Remove(N)
				bundlecount--
			else if(bundlecount >= 2)
				var/obj/item/natural/bundle/B = new src.bundletype(get_turf(user))
				B.copy_seals(src)
				var/add_amount_clamped = clamp(bundlecount, 2, B.maxamount)
				B.amount = add_amount_clamped
				B.update_bundle()
				bundlecount -= add_amount_clamped
				user.put_in_hands(B)
		playsound(user, drop_sound, 70, FALSE, -4)
		for(var/obj/O in bundle_jutsu)
			qdel(O)

/obj/item/natural/bundle
	name = "bundle"
	desc = "You shouldn't be seeing this."
	possible_item_intents = list(/datum/intent/use)
	force = 0
	throwforce = 0
	firefuel = 5 MINUTES
	resistance_flags = FLAMMABLE
	var/firemod = 5 MINUTES
	var/amount = 2
	var/maxamount = 10
	var/icon1 = "fibersroll1"
	var/icon1step = 3
	var/icon2 = "fibersroll2"
	var/icon2step = 6
	var/icon3 = null
	var/stacktype = /obj/item/natural/fibers/
	var/stackname = "fibers"
	var/bundle_verb = "tie"
	var/bundle_noun = "bundle"
	var/base_width = 32
	var/base_height = 32

/obj/item/natural/bundle/Initialize(mapload)
	. = ..()
	update_bundle()

/obj/item/natural/bundle/proc/spawn_single(atom/where)
	var/obj/item/single = new stacktype(where)
	single.copy_seals(src)
	return single

/obj/item/natural/bundle/burn()
	. = ..(amount)

/obj/item/natural/bundle/attackby(obj/item/W, mob/living/user)
	if(item_flags & IN_STORAGE)
		return

	if(istype(W, /obj/item/explosive) && !W.anchored)
		if(!user.cmode || !HAS_TRAIT(user, TRAIT_BOMBER_EXPERT))
			return
		W.attackby(src, user)
		return

	if(istype(W, /obj/item/natural/bundle))
		var/obj/item/natural/bundle/B = W
		if(src.stacktype == B.stacktype)
			if(!seals_match(B))
				to_chat(user, span_warning("Marked goods will not bundle with unmarked ones."))
				return
			if(src.amount + B.amount > maxamount)
				B.amount = (src.amount + B.amount) - maxamount
				src.amount = maxamount
				src.update_bundle()
				B.update_bundle()
				to_chat(user, span_warning("There's not enough space in [src]."))
				if(B.amount == 1)
					var/obj/H = spawn_single(src.loc)
					user.put_in_hands(H)
					qdel(B)
			else
				to_chat(user, span_info("I add the [W.name] to the [src.name]."))
				src.amount += B.amount
				update_bundle()
				qdel(B)
	else if(istype(W, stacktype))
		if((item_flags & IN_STORAGE) || W.craft_blocked)
			return
		if(!seals_match(W))
			to_chat(user, span_warning("Marked goods will not bundle with unmarked ones."))
			return
		if(src.amount < src.maxamount)
			to_chat(user, span_info("I add the [W.name] to the [src.name]."))
			src.amount++
			update_bundle()
			qdel(W)
		else
			to_chat(user, span_warning("There's not enough space in [src]."))
	else
		return ..()

/obj/item/natural/bundle/use(used)
	if(src.amount >= used)
		src.amount -= used
		src.update_bundle()
		switch(src.amount)
			if(1)
				var/atom/old_loc = loc
				var/obj/item/single = spawn_single(old_loc)
				qdel(src)
				if(ismob(old_loc))
					var/mob/holder = old_loc
					holder.put_in_hands(single)
			if(0)
				qdel(src)
		return TRUE
	else
		return FALSE

/obj/item/natural/bundle/attack_right(mob/user)
	if(item_flags & IN_STORAGE)
		return
	var/mob/living/carbon/human/H = user
	switch(amount)
		if(2)
			var/obj/F = spawn_single(src.loc)
			var/obj/I = spawn_single(src.loc)
			H.put_in_hands(F)
			H.put_in_hands(I)
			qdel(src)
			return
		else
			// bandaid. if it's 1 it shouldnt be a bundle. if its 0 or below it DEFINITELY shouldnt be a bundle.
			if(amount <= 1)
				// this SHOULD stop at 1 so we'll still give you the one back.
				var/obj/I = spawn_single(src.loc)
				log_runtime("BUNDLE: [src] somehow had [src.amount] items in it when [user.name] ([user.real_name] - [user.client.ckey]) tried to retrieve [src.stacktype]!")
				H.put_in_hands(I)
				qdel(src)
				return
			amount -= 1
			var/obj/F = spawn_single(src.loc)
			H.put_in_hands(F)
			user.visible_message(span_info("[user] removes [F] from [src]."), span_info("I remove [F] from [src]."))
	update_bundle()

/obj/item/natural/bundle/attack_turf(turf/T, mob/living/user)
	var/list/obj/item/stackables = list()
	for(var/obj/item/I in T.contents)
		if(I.type == stacktype && !I.craft_blocked && seals_match(I))
			stackables += I
	if(stackables.len)
		if(amount >= maxamount)
			to_chat(user, span_info("[src] can't hold any more without falling apart."))
			return
		to_chat(user, span_info("I begin filling [src]..."))
		for(var/obj/I in stackables)
			if(amount >= maxamount)
				break
			if(I.type == stacktype)
				if(!do_after(user, 5, TRUE, src))
					break
				if(!(I in T.contents))
					continue
				qdel(I)
				src.amount++
				update_bundle()


/obj/item/natural/bundle/examine(mob/user)
	. = ..()
	var/list/examine_list = .
	var/after_desc = desc ? 3 : 2
	if(amount == maxamount )
		examine_list.Insert(after_desc, span_smallnotice("There are [amount] [stackname] in this [bundle_noun]. It can not take any more."))
	else
		examine_list.Insert(after_desc, span_smallnotice("There are [amount] [stackname] in this [bundle_noun]. It can hold [maxamount - amount] more."))

/obj/item/natural/bundle/proc/update_bundle()
	if(firefuel != 0)
		firefuel = firemod * amount
	if((amount <= icon1step) && (icon1 != null))
		icon_state = icon1
	else if((icon1step < amount <= icon2step) && (icon2 != null))
		icon_state = icon2
	else
		if(icon3 != null)
			icon_state = icon3
	grid_height = base_height
	grid_width = base_width
	if(FLOOR(maxamount / 2, 1) < amount)
		grid_width += base_width
	if(item_flags & IN_STORAGE)
		var/obj/item/location = loc
		var/datum/component/storage/storage = location.GetComponent(/datum/component/storage)

		storage.update_item(src)
		storage.orient2hud()

/obj/item/natural/snowball
	name = "snowball"
	desc = "A tightly packed ball of snow."
	icon_state = "snowball"
	dropshrink = 0
	force = 0
	throwforce = 0
	throw_speed = 2
	w_class = WEIGHT_CLASS_TINY

/obj/item/natural/snowball/throw_impact(atom/hit_atom, datum/thrownthing/thrownthing)
	if(!..()) //wasn't caught by a mob
		playsound(get_turf(src), 'sound/foley/footsteps/ftsnow4.ogg', 50, TRUE)
		qdel(src)
