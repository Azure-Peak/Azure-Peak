GLOBAL_LIST_INIT(livestock_tasks, init_subtypes_w_path_keys(/datum/livestock_task, list()))

/datum/livestock_task
	var/name
	var/label_color = "#ffffff"
	var/is_active = FALSE
	var/females_only = FALSE
	var/active_text
	var/active_text_herd
	var/doing_text
	var/finish_text = "done in"
	var/start_emote
	var/start_emote_herd
	var/done_emote
	var/done_emote_herd
	var/obj/item/menu_item

/datum/livestock_task/proc/is_eligible(datum/component/domestic_animal/animal)
	return TRUE

/datum/livestock_task/proc/count_for(datum/component/domestic_animal/animal)
	return animal.count

/datum/livestock_task/proc/can_start(datum/component/domestic_animal/animal)
	return TRUE

/datum/livestock_task/proc/complete(datum/component/domestic_animal/animal)
	return TRUE

/datum/livestock_task/proc/blocked_text(datum/component/domestic_animal/animal)
	return null

/datum/livestock_task/proc/menu_image(datum/component/domestic_animal/animal)
	return image(icon = initial(menu_item.icon), icon_state = initial(menu_item.icon_state))

/datum/livestock_task/proc/active_examine(datum/component/domestic_animal/animal)
	var/text = animal.count > 1 ? active_text_herd : active_text
	var/blocked = animal.current_task != src ? blocked_text(animal) : null
	if(blocked)
		return "[animal.theyre()] [text], but [blocked]."
	return "[animal.theyre()] [text]."

/datum/livestock_task/proc/doing_examine(datum/component/domestic_animal/animal)
	if(!doing_text)
		return null
	if(!animal.task_ends_at)
		var/cost = animal.task_food(src) * count_for(animal)
		var/have = min(animal.food_unit, cost)
		var/remaining = cost - have
		if(remaining <= 0)
			return null
		return "[animal.they_verb("need")] [remaining] more handful[remaining == 1 ? "" : "s"] of feed to [LOWER_TEXT(name)] ([have]/[cost])."
	var/time_left = animal.task_ends_at - world.time
	if(time_left <= 0)
		return "[animal.theyre()] [doing_text]."
	return "[animal.theyre()] [doing_text], [finish_text] [DisplayTimeText(time_left, 1)]."

/datum/livestock_task/grow
	name = "Grow"
	label_color = "#a8e06c"
	doing_text = "growing up"
	done_emote = "has grown up"
	done_emote_herd = "have grown up"

/datum/livestock_task/grow/can_start(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	return !!pawn.adult_growth

/datum/livestock_task/grow/complete(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	var/herd_size = animal.count
	var/datum/livestock_brand/brand = animal.brand
	var/local_count = animal.local_count
	var/mob/living/simple_animal/adult = pawn.grow_up()
	if(!adult)
		return FALSE
	var/datum/component/domestic_animal/grown = adult.GetComponent(/datum/component/domestic_animal)
	if(!grown)
		return TRUE
	grown.set_brand(brand)
	for(var/i in 2 to herd_size)
		var/mob/living/simple_animal/sibling = new adult.type(adult.loc)
		sibling.gender = adult.gender
		sibling.tame = adult.tame
		sibling.inherit_friends(adult)
		var/datum/component/domestic_animal/sibling_animal = sibling.GetComponent(/datum/component/domestic_animal)
		if(sibling_animal)
			sibling_animal.tried_joining = TRUE
			sibling_animal.set_brand(brand)
			grown.absorb(sibling_animal)
	grown.local_count = min(local_count, grown.count)
	adult.overhead_emote(done_emote, done_emote_herd)
	return TRUE

/datum/livestock_task/reproduce
	name = "Breed"
	label_color = "#9fe6b8"
	females_only = TRUE
	active_text = "set to breed"
	active_text_herd = "set to breed"
	doing_text = "pregnant"
	finish_text = "due in"
	start_emote = "looks pregnant"
	start_emote_herd = "look pregnant"

/datum/livestock_task/reproduce/is_eligible(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	return pawn.gender == FEMALE && length(pawn.childtype) && pawn.animal_species && !pawn.adult_growth

/datum/livestock_task/reproduce/can_start(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	return !animal.population_full() && has_bedding(animal) && pawn.can_breed()

/datum/livestock_task/reproduce/proc/has_bedding(datum/component/domestic_animal/animal)
	var/turf/ground = get_turf(animal.parent)
	if(!ground)
		return FALSE
	var/area/place = get_area(ground)
	return place.outdoors || istype(ground, /turf/open/floor/rogue/hay) || istype(ground, /turf/open/floor/rogue/dirt)

/datum/livestock_task/reproduce/complete(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	var/list/born = list()
	var/list/plurals = list()
	for(var/i in 1 to animal.breed_counts * animal.profile.young_per_birth)
		var/mob/living/simple_animal/child = pawn.give_birth()
		if(!child)
			continue
		born[child.name]++
		plurals[child.name] = child.plural_name || "[child.name]s"
		var/datum/component/domestic_animal/child_animal = child.GetComponent(/datum/component/domestic_animal)
		if(!child_animal)
			continue
		child_animal.set_brand(animal.brand)
		child_animal.local_count = child_animal.count
	if(length(born))
		var/list/young = list()
		for(var/young_name in born)
			young += born[young_name] > 1 ? "[born[young_name]] [plurals[young_name]]" : "\a [young_name]"
		var/birth_text = "[animal.count > 1 ? "give" : "gives"] birth to [english_list(young)]"
		pawn.visible_message(span_notice("\The [pawn] [birth_text]."), runechat_message = birth_text)
	return TRUE

/datum/livestock_task/reproduce/blocked_text(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	var/herd_gender = animal.count > 1 ? PLURAL : null
	if(!animal.brand)
		return "[pawn.p_they(FALSE, herd_gender)] [pawn.p_are(herd_gender)] unbranded"
	if(animal.brand.is_full())
		return "[animal.brand.name]'s brand is used on too many herds"
	if(animal.population_full())
		return "there are too many branded herds"
	if(!has_bedding(animal))
		return "[pawn.p_they(FALSE, herd_gender)] [pawn.p_are(herd_gender)] not standing on hay or dirt"
	return pawn.breeding_blocker()

/datum/livestock_task/reproduce/menu_image(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	var/mob/living/simple_animal/young = pawn.childtype[1]
	return image(icon = initial(young.icon), icon_state = initial(young.icon_state))

/datum/livestock_task/reproduce/lay_eggs
	name = "Lay"
	label_color = "#fff2b0"
	is_active = TRUE
	active_text = "set to lay eggs"
	active_text_herd = "set to lay eggs"
	doing_text = "laying eggs"
	finish_text = "done in"
	menu_item = /obj/item/reagent_containers/food/snacks/rogue/egg

/datum/livestock_task/reproduce/lay_eggs/is_eligible(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/hostile/retaliate/rogue/chicken/hen = animal.parent
	return istype(hen) && hen.gender == FEMALE && hen.egg_type

/datum/livestock_task/reproduce/lay_eggs/can_start(datum/component/domestic_animal/animal)
	return is_eligible(animal)

/datum/livestock_task/reproduce/lay_eggs/complete(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/hostile/retaliate/rogue/chicken/hen = animal.parent
	var/obj/structure/fluff/nest/nest = isturf(hen.loc) ? (locate(/obj/structure/fluff/nest) in hen.loc) : null
	if(!nest)
		animal.repeat_emote("looks for a nest", "look for a nest")
		return FALSE
	if(nest.is_full())
		animal.repeat_emote("looks for a nest with fewer eggs", "look for a nest with fewer eggs")
		return FALSE
	var/eggs = animal.profile.eggs_per_lay
	var/fertile_chance = CHICKEN_FERTILE_EGG_CHANCE
	if(animal.tended_by_specialist)
		eggs += CHICKEN_SPECIALIST_BONUS_EGGS
		fertile_chance += CHICKEN_SPECIALIST_FERTILE_BONUS
	hen.lay_eggs(eggs * animal.task_counts, !animal.population_full() && hen.has_rooster_nearby(), fertile_chance)
	return TRUE

/datum/livestock_task/reproduce/lay_eggs/blocked_text(datum/component/domestic_animal/animal)
	return null

/datum/livestock_task/reproduce/lay_eggs/doing_examine(datum/component/domestic_animal/animal)
	if(animal.task_ends_at && world.time >= animal.task_ends_at)
		return "[animal.theyre()] looking for a nest."
	return ..()

/datum/livestock_task/reproduce/lay_eggs/menu_image(datum/component/domestic_animal/animal)
	return image(icon = initial(menu_item.icon), icon_state = initial(menu_item.icon_state))

/datum/livestock_task/produce
	is_active = TRUE
	var/full_emote
	var/full_emote_herd

/datum/livestock_task/produce/is_eligible(datum/component/domestic_animal/animal)
	var/output = animal.task_output(src)
	if(ispath(output, /datum/reagent))
		return !!animal.udder
	return ispath(output, /obj/item)

/datum/livestock_task/produce/can_start(datum/component/domestic_animal/animal)
	if(!is_eligible(animal))
		return FALSE
	if(!ispath(animal.task_output(src), /datum/reagent))
		return TRUE
	return animal.udder.reagents.total_volume < animal.udder.reagents.maximum_volume

/datum/livestock_task/produce/complete(datum/component/domestic_animal/animal)
	var/output = animal.task_output(src)
	var/amount = animal.task_amount(src) * animal.task_counts
	if(animal.tended_by_specialist)
		amount += animal.profile.specialist_produce_bonus * animal.task_counts
	if(ispath(output, /datum/reagent))
		if(animal.udder)
			animal.udder.reagents.add_reagent(output, amount)
			if(animal.udder.reagents.total_volume >= animal.udder.reagents.maximum_volume)
				var/mob/living/simple_animal/pawn = animal.parent
				pawn.overhead_emote(full_emote, full_emote_herd)
		return TRUE
	return animal.drop_produce(output, amount)

/datum/livestock_task/produce/milk
	name = "Milk"
	females_only = TRUE
	active_text = "set to make milk"
	active_text_herd = "set to make milk"
	doing_text = "making milk"
	full_emote = "shifts restlessly"
	full_emote_herd = "shift restlessly"
	menu_item = /obj/item/reagent_containers/glass/bucket

/datum/livestock_task/produce/honey
	name = "Honey"
	label_color = "#ffc233"
	active_text = "set to make honey"
	active_text_herd = "set to make honey"
	doing_text = "making honey"
	done_emote = "secretes some honey"
	done_emote_herd = "secrete some honey"
	menu_item = /obj/item/reagent_containers/food/snacks/rogue/honey/spider

/datum/livestock_task/produce/silk
	name = "Silk"
	label_color = "#e8e8f0"
	active_text = "set to spin silk"
	active_text_herd = "set to spin silk"
	doing_text = "spinning silk"
	done_emote = "spins some silk"
	done_emote_herd = "spin some silk"
	menu_item = /obj/item/natural/silk

/datum/livestock_task/produce/shear
	name = "Shear"
	label_color = "#d9c7a0"
	active_text = "set to grow wool"
	active_text_herd = "set to grow wool"
	doing_text = "growing wool"
	done_emote = "grows a thicker fleece"
	done_emote_herd = "grow thicker fleeces"
	menu_item = /obj/item/rogueweapon/huntingknife/scissors

/datum/livestock_task/produce/shear/can_start(datum/component/domestic_animal/animal)
	return is_eligible(animal) && animal.fleece < animal.max_fleece()

/datum/livestock_task/produce/shear/complete(datum/component/domestic_animal/animal)
	animal.fleece = min(animal.fleece + animal.profile.produce_amount * animal.task_counts, animal.max_fleece())
	return TRUE

/datum/livestock_task/fatten
	name = "Fatten"
	label_color = "#ff8c42"
	is_active = TRUE
	active_text = "being fattened"
	active_text_herd = "being fattened"
	doing_text = "fattening"
	done_emote = "has fattened up"
	done_emote_herd = "have fattened up"
	menu_item = /obj/item/reagent_containers/food/snacks/rogue/meat/steak

/datum/livestock_task/fatten/is_eligible(datum/component/domestic_animal/animal)
	var/mob/living/simple_animal/pawn = animal.parent
	return !pawn.adult_growth

/datum/livestock_task/fatten/active_examine(datum/component/domestic_animal/animal)
	if(animal.fattened_count >= animal.count)
		return null
	return ..()

/datum/livestock_task/fatten/can_start(datum/component/domestic_animal/animal)
	return animal.fattened_count < animal.count

/datum/livestock_task/fatten/count_for(datum/component/domestic_animal/animal)
	return animal.count - animal.fattened_count

/datum/livestock_task/fatten/complete(datum/component/domestic_animal/animal)
	animal.fattened_count = min(animal.count, animal.fattened_count + animal.task_counts)
	return TRUE

/datum/livestock_task/idle
	name = "Idle"
	label_color = "#b0b0b0"
	doing_text = "idle"

/datum/livestock_task/idle/doing_examine(datum/component/domestic_animal/animal)
	if(animal.task_ends_at)
		return "[animal.theyre()] [doing_text]."
	return null
