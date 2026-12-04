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
	)),
	"Cowherd (Aavnic Red)" = list(TRAIT_COWHERD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/cow/red = 2,
		/mob/living/simple_animal/hostile/retaliate/rogue/bull/red = 1,
	)),
	"Poulter" = list(TRAIT_POULTER, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/chicken = 7,
		/mob/living/simple_animal/hostile/retaliate/rogue/chicken/rooster = 1,
	)),
	"Spiderward" = list(TRAIT_SPIDERWARD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/male = 1,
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
	var/list/herds = specialty[2]
	for(var/animal_type in herds)
		var/mob/living/simple_animal/hostile/retaliate/rogue/animal = new animal_type(home)
		animal.tame = TRUE
		animal.pet_passive = TRUE
		animal.friends |= herder
		var/datum/component/domestic_animal/domestic = animal.GetComponent(/datum/component/domestic_animal)
		domestic?.set_herd_size(herds[animal_type])
