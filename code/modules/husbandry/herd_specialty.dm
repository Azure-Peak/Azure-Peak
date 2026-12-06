GLOBAL_LIST_INIT(herd_specialties, list(
	"Shepherd" = list(TRAIT_SHEPHERD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/goat = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/goatmale = 1,
	)),
	"Swineherd" = list(TRAIT_SWINEHERD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/swine = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/swine/hog = 1,
	)),
	"Cowherd (Azurian Pied)" = list(TRAIT_COWHERD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/cow = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/bull = 1,
	), list(
		/obj/item/reagent_containers/glass/bucket,
		/obj/item/kitchen/spoon,
		/obj/item/natural/cloth,
	)),
	"Cowherd (Aavnic Red)" = list(TRAIT_COWHERD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/cow/red = 2,
		/mob/living/simple_animal/hostile/retaliate/rogue/bull/red = 1,
	), list(
		/obj/item/reagent_containers/glass/bucket,
		/obj/item/kitchen/spoon,
		/obj/item/natural/cloth,
	)),
	"Poulter" = list(TRAIT_POULTER, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/chicken = 7,
		/mob/living/simple_animal/hostile/retaliate/rogue/chicken/rooster = 1,
	)),
	"Warrener" = list(TRAIT_WARRENER, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame = 7,
		/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame/male = 1,
	)),
	"Furrier" = list(TRAIT_FURRIER, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/fox/tame = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/fox/tame/male = 1,
	)),
	"Studmaster" = list(TRAIT_STUDMASTER, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/saiga/tame = 2,
		/mob/living/simple_animal/hostile/retaliate/rogue/saiga/saigabuck/tame = 1,
	)),
	"Spiderward" = list(TRAIT_SPIDERWARD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/male = 1,
	)),
))

/proc/spawn_herd(mob/living/carbon/human/herder, list/herds, turf/home)
	for(var/animal_type in herds)
		var/mob/living/simple_animal/hostile/retaliate/rogue/animal = new animal_type(home)
		animal.tame = TRUE
		animal.pet_passive = TRUE
		animal.friends |= herder
		var/datum/component/domestic_animal/domestic = animal.GetComponent(/datum/component/domestic_animal)
		domestic?.set_herd_size(herds[animal_type])
		domestic?.set_brand(herder.get_livestock_brand())

/proc/grant_herd_specialty(mob/living/carbon/human/herder, equip_tools = TRUE)
	var/choice = tgui_input_list(herder, "Choose your herd", "Herd", GLOB.herd_specialties)
	if(!choice)
		choice = GLOB.herd_specialties[1]
	var/list/specialty = GLOB.herd_specialties[choice]
	ADD_TRAIT(herder, TRAIT_HERDSMAN, JOB_TRAIT)
	ADD_TRAIT(herder, specialty[1], JOB_TRAIT)
	var/turf/home = get_turf(herder)
	if(!home)
		return
	spawn_herd(herder, specialty[2], home)
	if(length(specialty) < 3)
		return
	for(var/tool_type in specialty[3])
		var/obj/item/tool = new tool_type(home)
		if(!equip_tools)
			continue
		if(herder.equip_to_slot_if_possible(tool, SLOT_IN_BACKPACK, FALSE, TRUE, TRUE))
			continue
		herder.put_in_hands(tool)
