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
	)),
	"Cowherd (Aavnic Red)" = list(TRAIT_COWHERD, list(
		/mob/living/simple_animal/hostile/retaliate/rogue/cow/red = 2,
		/mob/living/simple_animal/hostile/retaliate/rogue/bull/red = 1,
	), list(
		/obj/item/reagent_containers/glass/bucket,
		/obj/item/kitchen/spoon,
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

GLOBAL_LIST_INIT(herd_common_tools, list(
	/obj/item/rogueweapon/scythe,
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

/proc/herd_specialty_tools(specialty_name)
	var/list/specialty = GLOB.herd_specialties[specialty_name]
	. = GLOB.herd_common_tools.Copy()
	if(length(specialty) >= 3)
		. += specialty[3]

/proc/herd_specialty_starting_text(specialty_name)
	var/list/specialty = GLOB.herd_specialties[specialty_name]
	var/list/starts_with = list()
	var/list/herds = specialty[2]
	for(var/atom/animal_type as anything in herds)
		starts_with += "[herds[animal_type]] [herd_starting_name(animal_type)]"
	for(var/atom/tool_type as anything in herd_specialty_tools(specialty_name))
		starts_with += herd_starting_name(tool_type)
	return english_list(starts_with)

/proc/herd_starting_name(atom/thing)
	return LOWER_TEXT(replacetext(replacetext(initial(thing.name), "\improper", ""), "\proper", ""))

/proc/spawn_starting_herd(mob/living/carbon/human/herder, choice)
	var/list/specialty = GLOB.herd_specialties[choice]
	var/turf/home = get_turf(herder)
	if(!home)
		return
	spawn_herd(herder, specialty[2], home)
	for(var/tool_type in herd_specialty_tools(choice))
		var/obj/item/tool = new tool_type(home)
		if(herder.equip_to_slot_if_possible(tool, SLOT_IN_BACKPACK, FALSE, TRUE, TRUE))
			continue
		if(herder.equip_to_slot_if_possible(tool, SLOT_BACK_R, FALSE, TRUE, TRUE))
			continue
		herder.put_in_hands(tool)
