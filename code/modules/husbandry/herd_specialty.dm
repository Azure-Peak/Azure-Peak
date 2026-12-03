GLOBAL_LIST_INIT(herd_specialties, list(
	"Shepherd" = list(TRAIT_SHEPHERD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/goat/goatlet,
		/mob/living/simple_animal/hostile/retaliate/rogue/goat/goatletboy,
	)),
	"Swineherd" = list(TRAIT_SWINEHERD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/swine/piglet,
		/mob/living/simple_animal/hostile/retaliate/rogue/swine/hog/piglet,
	)),
	"Cowherd (Azurian Pied)" = list(TRAIT_COWHERD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/cow/cowlet,
	)),
	"Cowherd (Aavnic Red)" = list(TRAIT_COWHERD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/cow/cowlet/red,
	)),
	"Poulter" = list(TRAIT_POULTER, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/chick,
		/mob/living/simple_animal/hostile/retaliate/rogue/chick,
		/mob/living/simple_animal/hostile/retaliate/rogue/chick,
	)),
	"Spiderward" = list(TRAIT_SPIDERWARD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/spiderling,
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/spiderling/male,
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
	for(var/young_type in specialty[2])
		var/mob/living/simple_animal/hostile/retaliate/rogue/young = new young_type(home)
		young.tame = TRUE
		young.pet_passive = TRUE
		young.friends |= herder
