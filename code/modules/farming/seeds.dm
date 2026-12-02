/obj/item/seeds
	name = "seeds"
	desc = "The distilled essence of agriculture. Skilled hands can plant these into soil and nurture them into bristling crops, or roast them for a delicious little snack."
	icon = 'icons/obj/hydroponics/seeds.dmi'
	icon_state = "seed"
	w_class = WEIGHT_CLASS_TINY
	resistance_flags = FLAMMABLE
	possible_item_intents = list(/datum/intent/use)
	juice_results = list(/datum/reagent/consumable/oil/seed = 1)
	var/plant_def_type
	var/seed_identity = "some seed"

	var/cooked_smell = /datum/pollutant/food/roasted_seeds
	var/cooked_type = /obj/item/reagent_containers/food/snacks/roastseeds

/obj/item/seeds/Initialize(mapload)
	. = ..()
	if(plant_def_type)
		var/datum/plant_def/def = GLOB.plant_defs[plant_def_type]
		color = def.seed_color

/obj/item/seeds/examine(mob/user)
	. = ..()
	var/show_real_identity = FALSE
	if(isliving(user))
		var/mob/living/living = user
		// Seed knowers, know the seeds (druids and such)
		if(HAS_TRAIT(living, TRAIT_SEEDKNOW))
			show_real_identity = TRUE
		// Journeyman farmers know them too
		else if(living.get_skill_level(/datum/skill/labor/farming) >= 2)
			show_real_identity = TRUE
	else
		show_real_identity = TRUE
	if(show_real_identity)
		. += span_info("I can tell these are [seed_identity]")

/obj/item/seeds/attack_turf(turf/T, mob/living/user)
	var/obj/structure/soil/soil = get_soil_on_turf(T)
	if(soil)
		try_plant_seed(user, soil)
		return
	else if(istype(T, /turf/open/floor/rogue/dirt))
		to_chat(user, span_notice("I begin making a mound for the seeds..."))
		if(do_after(user, get_farming_do_time(user, 5 SECONDS), target = src))
			apply_farming_fatigue(user, 30)
			soil = get_soil_on_turf(T)
			if(!soil)
				soil = new /obj/structure/soil(T)
		return
	. = ..()

/obj/item/seeds/proc/try_plant_seed(mob/living/user, obj/structure/soil/soil)
	if(soil.plant || soil.herb_planted)
		to_chat(user, span_warning("There is already something planted in \the [soil]!"))
		return
	if(!plant_def_type)
		return
	to_chat(user, span_notice("I plant \the [src] in \the [soil]."))
	soil.insert_plant(GLOB.plant_defs[plant_def_type])
	qdel(src)

/obj/item/seeds/heating_act(atom/A)
	var/obj/item/result
	if(cooked_type)
		result = new cooked_type(A)
		if(cooked_smell)
			result.AddComponent(/datum/component/temporary_pollution_emission, cooked_smell, 20, 5 MINUTES)
	else
		result = new /obj/item/reagent_containers/food/snacks/badrecipe(A)
	initialize_cooked_seed(result, 1)
	return result

/obj/item/seeds/proc/initialize_cooked_seed(obj/item/seeds/S, cooking_efficiency = 1)
	if(reagents)
		reagents.trans_to(S, reagents.total_volume)

/obj/item/seeds/wheat
	seed_identity = "wheat seeds"
	plant_def_type = /datum/plant_def/wheat

/obj/item/seeds/wheat/oat
	seed_identity = "oat seeds"
	plant_def_type = /datum/plant_def/oat

/obj/item/seeds/rice
	seed_identity = "rice seeds"
	plant_def_type = /datum/plant_def/rice

/obj/item/seeds/maize
	seed_identity = "maize kernels"
	plant_def_type = /datum/plant_def/maize
	juice_results = list(/datum/reagent/consumable/oil/seed = 5)
	icon = 'modular/Neu_Food/icons/raw/raw_corn.dmi'
	icon_state = "corn_seed"

/obj/item/seeds/apple
	seed_identity = "apple seeds"
	plant_def_type = /datum/plant_def/tree/apple

/obj/item/seeds/pear
	seed_identity = "pear seeds"
	plant_def_type = /datum/plant_def/tree/pear

/obj/item/seeds/lemon
	seed_identity = "lemon seeds"
	plant_def_type = /datum/plant_def/tree/lemon

/obj/item/seeds/lime
	seed_identity = "lime seeds"
	plant_def_type = /datum/plant_def/tree/lime

/obj/item/seeds/tangerine
	seed_identity = "tangerine seeds"
	plant_def_type = /datum/plant_def/tree/tangerine

/obj/item/seeds/plum
	seed_identity = "plum seeds"
	plant_def_type = /datum/plant_def/tree/plum

/obj/item/seeds/strawberry
	seed_identity = "strawberry seeds"
	plant_def_type = /datum/plant_def/bush/strawberry

/obj/item/seeds/blackberry
	seed_identity = "blackberry seeds"
	plant_def_type = /datum/plant_def/bush/blackberry

/obj/item/seeds/raspberry
	seed_identity = "raspberry seeds"
	plant_def_type = /datum/plant_def/bush/raspberry

/obj/item/seeds/tomato
	seed_identity = "tomato seeds"
	plant_def_type = /datum/plant_def/bush/tomato

/obj/item/seeds/nut
	seed_identity = "rocknut seeds"
	plant_def_type = /datum/plant_def/nut

/obj/item/seeds/sugarcane
	seed_identity = "sugarcane seeds"
	plant_def_type = /datum/plant_def/sugarcane

/obj/item/seeds/pipeweed
	seed_identity = "westleach leaf seeds"
	plant_def_type = /datum/plant_def/pipeweed

/obj/item/seeds/swampweed
	seed_identity = "swampweed seeds"
	plant_def_type = /datum/plant_def/swampweed

/obj/item/seeds/berryrogue
	seed_identity = "berry seeds"
	plant_def_type = /datum/plant_def/bush/berry

/obj/item/seeds/berryrogue/poison
	seed_identity = "berry seeds"
	plant_def_type = /datum/plant_def/bush/berry_poison //Turns into unpoisoned pepper-seeds once cooked. Simple explanation? Poison jackberries are actually whole peppercorns with fruity exteriors.
	juice_results = list(/datum/reagent/berrypoison = 1)
	cooked_type = /obj/item/reagent_containers/food/snacks/grown/pepperseed //The rancid effects? Have you imagined eating a handful of grape-sized peppercorns before? That'd probably do a number on anyone.

/obj/item/seeds/turnip
	seed_identity = "turnip seeds"
	plant_def_type = /datum/plant_def/turnip

/obj/item/seeds/sunflower
	seed_identity = "sunflower seeds"
	plant_def_type = /datum/plant_def/sunflower
	juice_results = list(/datum/reagent/consumable/oil/seed = 5)
	cooked_type = /obj/item/reagent_containers/food/snacks/roastseeds/sunflower

/obj/item/seeds/onion
	seed_identity = "onion seeds"
	plant_def_type = /datum/plant_def/onion

/obj/item/seeds/cabbage
	seed_identity = "cabbage seeds"
	plant_def_type = /datum/plant_def/cabbage

/obj/item/seeds/potato
	seed_identity = "potato seeds"
	plant_def_type = /datum/plant_def/potato

/obj/item/seeds/fyritius
	seed_identity = "fyritius seeds"
	plant_def_type = /datum/plant_def/fyritiusflower

/obj/item/seeds/poppy
	seed_identity = "poppy seeds"
	plant_def_type = /datum/plant_def/poppy

/obj/item/seeds/garlick
	seed_identity = "garlick seeds"
	plant_def_type = /datum/plant_def/garlick

/obj/item/seeds/coffee
	seed_identity = "coffee seeds"
	plant_def_type = /datum/plant_def/coffee

/obj/item/seeds/tea
	seed_identity = "tea seeds"
	plant_def_type = /datum/plant_def/tea

/obj/item/seeds/pumpkin
	seed_identity = "pumpkin seeds"
	plant_def_type = /datum/plant_def/pumpkin
	cooked_type = /obj/item/reagent_containers/food/snacks/roastseeds/pumpkin

/obj/item/seeds/carrot
	seed_identity = "carrot seeds"
	plant_def_type = /datum/plant_def/carrot

/obj/item/seeds/eggplant
	seed_identity = "eggplant seeds"
	plant_def_type = /datum/plant_def/bush/eggplant

/obj/item/seeds/cucumber
	seed_identity = "cucumber seeds"
	plant_def_type = /datum/plant_def/bush/cucumber

/obj/item/seeds/beans
	seed_identity = "bean seeds"
	juice_results = list(/datum/reagent/consumable/oil/seed = 5)
	plant_def_type = /datum/plant_def/bush/beans

/obj/item/seeds/lentils
	seed_identity = "lentil seeds"
	juice_results = list(/datum/reagent/consumable/oil/seed = 5)
	plant_def_type = /datum/plant_def/bush/lentils

/obj/item/seeds/hay
	seed_identity = "hayseeds"
	color = HAY_COLOR
	var/static/list/sowable_turfs = typecacheof(list(
		/turf/open/floor/rogue/grass,
		/turf/open/floor/rogue/grassred,
		/turf/open/floor/rogue/grassyel,
		/turf/open/floor/rogue/grasscold,
		/turf/open/floor/rogue/dirt,
	)) - typecacheof(/turf/open/floor/rogue/dirt/road)

/obj/item/seeds/hay/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Use it in hand to broadcast (scatter) it over open ground around you, planting grass in up to [HAY_SEED_SPROUTS] tiles around you where they will grow into tall grass after a while.")

/obj/item/seeds/hay/attack_turf(turf/T, mob/living/user)
	return FALSE

/obj/item/seeds/hay/attack_self(mob/living/user)
	if(!length(sowable_tiles(user)))
		to_chat(user, span_warning("There's not enough open ground around me to sow."))
		return
	if(!do_after(user, get_farming_do_time(user, HAY_SEED_SOW_TIME), target = user))
		return
	var/sown = 0
	for(var/turf/tile as anything in shuffle(sowable_tiles(user)))
		if(sown >= HAY_SEED_SPROUTS)
			break
		new /obj/structure/flora/grass_stubble(tile)
		sown++
	if(!sown)
		return
	user.visible_message(span_notice("[user] scatters hayseed over the ground."), span_notice("I scatter hayseed over the ground."))
	qdel(src)

/obj/item/seeds/hay/proc/sowable_tiles(mob/living/user)
	. = list()
	for(var/turf/open/tile in range(HAY_SEED_SOW_RANGE, user))
		if(can_sow(tile))
			. += tile

/obj/item/seeds/hay/proc/can_sow(turf/open/tile)
	if(!sowable_turfs[tile.type])
		return FALSE
	var/area/tile_area = get_area(tile)
	if(!tile_area?.outdoors)
		return FALSE
	if(locate(/obj/structure/flora) in tile)
		return FALSE
	if(get_soil_on_turf(tile))
		return FALSE
	for(var/obj/thing in tile)
		if(thing.density)
			return FALSE
	return TRUE
