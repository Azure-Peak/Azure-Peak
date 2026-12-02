GLOBAL_LIST_INIT(livestock_jobs, init_subtypes_w_path_keys(/datum/livestock_job, list()))

/datum/livestock_job
	var/name
	var/is_active = FALSE
	var/active_text
	var/obj/item/menu_item

/datum/livestock_job/proc/is_eligible(datum/component/domestic_animal/animal)
	return TRUE

/datum/livestock_job/proc/can_start(datum/component/domestic_animal/animal)
	return TRUE

/datum/livestock_job/proc/complete(datum/component/domestic_animal/animal)
	return TRUE

/datum/livestock_job/proc/blocked_text(datum/component/domestic_animal/animal)
	return null

/datum/livestock_job/proc/menu_image(datum/component/domestic_animal/animal)
	return image(icon = initial(menu_item.icon), icon_state = initial(menu_item.icon_state))

/datum/livestock_job/proc/active_examine(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	var/blocked = animal.current_job != src ? blocked_text(animal) : null
	if(blocked)
		return "[pawn.p_theyre(TRUE)] [active_text], but [blocked]."
	return "[pawn.p_theyre(TRUE)] [active_text]."

/datum/livestock_job/grow

/datum/livestock_job/grow/can_start(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	return !!pawn.adult_growth

/datum/livestock_job/grow/complete(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	return pawn.grow_up()

/datum/livestock_job/reproduce
	name = "Breed"
	is_active = TRUE
	active_text = "a breeder"

/datum/livestock_job/reproduce/is_eligible(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	return pawn.gender == FEMALE && length(pawn.childtype) && pawn.animal_species && !pawn.adult_growth

/datum/livestock_job/reproduce/can_start(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	return !animal.population_full() && pawn.can_breed()

/datum/livestock_job/reproduce/complete(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	return !!pawn.give_birth()

/datum/livestock_job/reproduce/blocked_text(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	if(animal.population_full())
		return "there are too many of [pawn.p_their()] kind"
	return pawn.breeding_blocker()

/datum/livestock_job/reproduce/menu_image(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	var/mob/living/simple_animal/young = pawn.childtype[1]
	return image(icon = initial(young.icon), icon_state = initial(young.icon_state))

/datum/livestock_job/reproduce/lay_eggs
	name = "Lay"
	active_text = "a layer"
	menu_item = /obj/item/reagent_containers/food/snacks/rogue/egg

/datum/livestock_job/reproduce/lay_eggs/is_eligible(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/hostile/retaliate/rogue/chicken/hen = animal.parent
	return istype(hen) && hen.gender == FEMALE && hen.egg_type

/datum/livestock_job/reproduce/lay_eggs/can_start(datum/component/domestic_animal/animal)
	return is_eligible(animal)

/datum/livestock_job/reproduce/lay_eggs/complete(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/hostile/retaliate/rogue/chicken/hen = animal.parent
	if(!isturf(hen.loc) || !(locate(/obj/structure/fluff/nest) in hen.loc))
		return FALSE
	hen.lay_eggs(animal.profile.eggs_per_lay, !animal.population_full() && hen.has_rooster_nearby())
	return TRUE

/datum/livestock_job/reproduce/lay_eggs/blocked_text(datum/component/domestic_animal/animal)
	return null

/datum/livestock_job/reproduce/lay_eggs/menu_image(datum/component/domestic_animal/animal)
	return image(icon = initial(menu_item.icon), icon_state = initial(menu_item.icon_state))

/datum/livestock_job/produce
	is_active = TRUE

/datum/livestock_job/produce/is_eligible(datum/component/domestic_animal/animal)
	var/output = animal.profile.produce_output
	if(ispath(output, /datum/reagent))
		return !!animal.udder
	return ispath(output, /obj/item)

/datum/livestock_job/produce/can_start(datum/component/domestic_animal/animal)
	if(!is_eligible(animal))
		return FALSE
	if(!ispath(animal.profile.produce_output, /datum/reagent))
		return TRUE
	return animal.udder.reagents.total_volume < animal.udder.reagents.maximum_volume

/datum/livestock_job/produce/complete(datum/component/domestic_animal/animal)
	var/output = animal.profile.produce_output
	var/amount = animal.profile.produce_amount
	if(ispath(output, /datum/reagent))
		if(animal.udder)
			animal.udder.reagents.add_reagent(output, amount)
		return TRUE
	var/turf/drop_turf = get_turf(animal.parent)
	if(!drop_turf)
		return FALSE
	for(var/i in 1 to amount)
		new output(drop_turf)
	return TRUE

/datum/livestock_job/produce/blocked_text(datum/component/domestic_animal/animal)
	if(!animal.udder || animal.udder.reagents.total_volume < animal.udder.reagents.maximum_volume)
		return null
	var/mob/living/simple_animal/pawn = animal.parent
	return "[pawn.p_their()] udder is full"

/datum/livestock_job/produce/milk
	name = "Milk"
	active_text = "in milk"
	menu_item = /obj/item/reagent_containers/glass/bucket

/datum/livestock_job/fatten
	name = "Fatten"
	is_active = TRUE
	active_text = "being fattened"
	menu_item = /obj/item/reagent_containers/food/snacks/rogue/meat/steak

/datum/livestock_job/fatten/is_eligible(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	return !pawn.adult_growth

/datum/livestock_job/fatten/active_examine(datum/component/domestic_animal/animal)
	if(animal.fattened)
		return null
	return ..()

/datum/livestock_job/fatten/can_start(datum/component/domestic_animal/animal)
	return !animal.fattened

/datum/livestock_job/fatten/complete(datum/component/domestic_animal/animal)
	animal.fattened = TRUE
	return TRUE

/datum/livestock_job/idle
