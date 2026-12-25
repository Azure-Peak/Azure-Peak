/obj/item/reagent_containers/food/snacks/rogue/egg
	icon = 'modular/Neu_Food/icons/cooked/cooked_egg.dmi'
	name = "egg"
	desc = "A raw egg."
	icon_state = "egg"
	dropshrink = 0.8
	list_reagents = list(/datum/reagent/consumable/eggyolk = 5)
	cooked_type = null
	fried_type = /obj/item/reagent_containers/food/snacks/rogue/friedegg/fried
	filling_color = "#F0E68C"
	grind_results = list()
	rotprocess = SHELFLIFE_SHORT

	var/fertile = FALSE
	var/amount_grown = 0
	var/hatch_type = /mob/living/simple_animal/hostile/retaliate/rogue/chick
	var/datum/livestock_brand/brand

/obj/item/reagent_containers/food/snacks/rogue/egg/process()
	..()
	if(QDELETED(src))
		return
	if(eat_effect == /datum/status_effect/debuff/rotfood)
		qdel(src)
		return
	if(!fertile || !isturf(loc))
		return
	amount_grown += rand(1, 2)
	if(amount_grown < 100)
		return
	var/no_room = brand && (brand.is_full() || GLOB.branded_livestock_herds >= LIVESTOCK_MAX_BRANDED_HERDS)
	var/mob/living/simple_animal/hatchling = new hatch_type(loc)
	var/datum/component/domestic_animal/domestic = hatchling.GetComponent(/datum/component/domestic_animal)
	domestic?.set_brand(brand)
	if(no_room && domestic)
		domestic.join_nearby_herd()
		if(!QDELETED(hatchling))
			qdel(hatchling)
			fertile = FALSE
			return
	visible_message(span_notice("[src] hatches with a quiet cracking sound."))
	qdel(src)

/obj/item/reagent_containers/food/snacks/rogue/egg/become_rotten()
	. = ..()
	if(.)
		fertile = FALSE


/obj/item/reagent_containers/food/snacks/rogue/egg/Crossed(mob/living/carbon/human/H)
	..()
	if(istype(H))
		var/turf/T = get_turf(src)
		var/obj/O = new /obj/effect/decal/cleanable/food/egg_smudge(T)
		O.pixel_x = rand(-8,8)
		O.pixel_y = rand(-8,8)
		if(world.time >= H.mob_timers[MT_CRUSHED_UNDERFOOT] + 30 SECONDS)
			H.mob_timers[MT_CRUSHED_UNDERFOOT] = world.time
			H.visible_message(span_warning("[H] crushes [src] underfoot."), span_warning("You crush [src] underfoot."))
		qdel(src)

