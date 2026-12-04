GLOBAL_LIST_INIT(herd_specialties, list(
	"Shepherd" = list(TRAIT_SHEPHERD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/goat,
		/mob/living/simple_animal/hostile/retaliate/rogue/goatmale,
	)),
	"Swineherd" = list(TRAIT_SWINEHERD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/swine,
		/mob/living/simple_animal/hostile/retaliate/rogue/swine/hog,
	)),
	"Cowherd (Azurian Pied)" = list(TRAIT_COWHERD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/cow,
	)),
	"Cowherd (Aavnic Red)" = list(TRAIT_COWHERD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/cow/red,
	)),
	"Poulter" = list(TRAIT_POULTER, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/chicken,
		/mob/living/simple_animal/hostile/retaliate/rogue/chicken,
		/mob/living/simple_animal/hostile/retaliate/rogue/chicken/rooster,
	)),
	"Spiderward" = list(TRAIT_SPIDERWARD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame,
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/male,
	)),
))

/proc/grant_herd_specialty(mob/living/carbon/human/herder)
	var/choice = tgui_input_list(herder, "Choose your herd", "Herd", GLOB.herd_specialties)
	if(!choice)
		choice = GLOB.herd_specialties[1]
	var/list/specialty = GLOB.herd_specialties[choice]
	ADD_TRAIT(herder, TRAIT_HERDSMAN, JOB_TRAIT)
	ADD_TRAIT(herder, specialty[1], JOB_TRAIT)
	var/turf/home = get_turf(herder)
	if(!home)
		return
	for(var/animal_type in specialty[2])
		var/mob/living/simple_animal/hostile/retaliate/rogue/animal = new animal_type(home)
		animal.tame = TRUE
		animal.pet_passive = TRUE
		animal.friends |= herder
