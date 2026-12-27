/datum/container_craft/grill
	abstract_type = /datum/container_craft/grill
	required_container = /obj/machinery/light/rogue/folding_grill
	crafting_time = 30 SECONDS
	category = FOOD_CAT_PAN
	cook_method = COOK_FRY
	hides_from_books = TRUE
	synthesize_recipes = TRUE

	cooking_sound = /datum/looping_sound/frying

/datum/container_craft/grill/proc/litGrill(atom/crafter)
	var/obj/machinery/light/rogue/folding_grill/grill = crafter
	if(!istype(grill) || !grill.on)
		return null
	return grill

/datum/container_craft/grill/get_real_time(atom/host, mob/user, estimated_multiplier)
	var/real_cooking_time = crafting_time * estimated_multiplier
	return round(real_cooking_time / get_skill_speed_divisor(user?.get_skill_level(used_skill)))

/datum/container_craft/grill/after_craft(atom/created_output, obj/item/crafter, mob/initiator, list/removing_items)
	. = ..()
	if(cooked_smell)
		created_output.AddComponent(/datum/component/temporary_pollution_emission, cooked_smell, 20, 5 MINUTES)

	for(var/obj/item/reagent_containers/food/snacks/item in removing_items)
		item.initialize_cooked_food(created_output, 1)

	for(var/obj/item/seeds/seed in removing_items)
		seed.initialize_cooked_seed(created_output, 1)

/datum/container_craft/grill/try_craft(obj/item/crafter, list/pathed_items, mob/initiator, datum/callback/on_craft_start, datum/callback/on_craft_failed)
	if(!litGrill(crafter))
		return FALSE
	. = ..()

/datum/container_craft/grill/check_failure(obj/item/crafter, mob/user)
	if(!litGrill(crafter))
		return TRUE
	return FALSE

/datum/container_craft/grill/handoff
	abstract_type = /datum/container_craft/grill/handoff
	synthesize_recipes = FALSE
	handoff_craft = TRUE
