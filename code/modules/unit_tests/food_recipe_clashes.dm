/datum/unit_test/food_recipe_clashes
	var/list/instances = list()

/datum/unit_test/food_recipe_clashes/Run()
	for(var/base_type in SScooking.recipe_index)
		var/list/recipes = SScooking.recipe_index[base_type]
		if(length(recipes) < 2)
			continue
		var/obj/item/base = get_instance(base_type)
		if(!base)
			continue
		for(var/datum/food_recipe/recipe as anything in recipes)
			if(!length(recipe.ingredients))
				continue
			var/won = FALSE
			var/datum/food_recipe/blocker
			for(var/candidate_type in candidate_types(recipe.ingredients[1]))
				var/obj/item/ingredient = get_instance(candidate_type)
				if(!ingredient)
					continue
				var/datum/food_recipe/chosen = SScooking.get_recipe(base, ingredient)
				if(chosen == recipe)
					won = TRUE
					break
				if(chosen)
					blocker = chosen
			if(!won && blocker)
				TEST_FAIL("[recipe.type] can never be started from [base_type]: its first ingredient always starts [blocker.type] instead")

/datum/unit_test/food_recipe_clashes/proc/candidate_types(entry)
	var/list/candidates = list()
	for(var/path in (islist(entry) ? entry : list(entry)))
		if(ispath(path, /obj/item))
			candidates += path
	return candidates

/datum/unit_test/food_recipe_clashes/proc/get_instance(path)
	if(!ispath(path, /obj/item))
		return null
	if(!instances[path])
		instances[path] = allocate(path)
	return instances[path]
