/// Shared helper procs for the recipe book and OOC wiki systems.

/proc/get_recipe_category(path)
	if(!ispath(path))
		return null
	if(ispath(path, /datum/hag_boon))
		var/datum/hag_boon/B = path
		if(initial(B.hag_curse))
			return "Curses"
		var/pts = initial(B.points)
		if(pts >= 50) return "Greater Boons"
		return "Minor Boons"
	var/datum/temp_recipe
	var/category

	if(ispath(path, /datum/crafting_recipe/roguetown/cooking))
		category = initial(path:category) || FOOD_CAT_DRYING
	else if(ispath(path, /datum/crafting_recipe))
		temp_recipe = new path()
		var/datum/crafting_recipe/r = temp_recipe
		category = r.category
	else if(ispath(path, /datum/anvil_recipe))
		temp_recipe = new path()
		var/datum/anvil_recipe/r = temp_recipe
		category = r.category
	else if(ispath(path, /datum/book_entry))
		temp_recipe = new path()
		var/datum/book_entry/r = temp_recipe
		category = r.category
	else if(ispath(path, /datum/alch_grind_recipe))
		temp_recipe = new path()
		var/datum/alch_grind_recipe/r = temp_recipe
		category = r.category
	else if(ispath(path, /datum/alch_cauldron_recipe))
		temp_recipe = new path()
		var/datum/alch_cauldron_recipe/r = temp_recipe
		category = r.category
	else if(ispath(path, /datum/transmutation_recipe))
		var/datum/transmutation_recipe/r = path
		category = r::category
	else if(ispath(path, /datum/brewing_recipe))
		temp_recipe = new path()
		var/datum/brewing_recipe/r = temp_recipe
		category = r.category
	else if(ispath(path, /datum/food_recipe))
		category = initial(path:book_category)
	else if(ispath(path, /datum/container_craft))
		var/datum/container_craft/r = GLOB.container_craft_to_singleton[path]
		category = r?.category
	else if(ispath(path, /datum/runeritual))
		temp_recipe = new path()
		var/datum/runeritual/r = temp_recipe
		category = r.category
	else if(ispath(path, /obj/effect/proc_holder/spell))
		var/tier = initial(path:spell_tier)
		category = "Tier [tier]"
		return category
	else if(ispath(path, /datum/action/cooldown/spell))
		var/datum/action/cooldown/spell/S = path
		category = "Tier [initial(S.spell_tier)]"
		return category

	if(temp_recipe)
		qdel(temp_recipe)
	return category

/proc/recipe_path_priority(path)
	if(ispath(path, /datum/book_entry))
		return initial(path:book_priority)
	return 0

/proc/cmp_wiki_recipe_entries(list/a, list/b)
	if(a["priority"] != b["priority"])
		return b["priority"] - a["priority"]
	return sorttext(b["name"], a["name"])

/proc/should_hide_recipe(path)
	if(ispath(path, /datum/hag_boon))
		return !initial(path:hag_is_valid)
	if(ispath(path, /datum/crafting_recipe/roguetown/cooking) && ispath(initial(path:result), /obj/item/clothing))
		return TRUE
	if(ispath(path, /datum/crafting_recipe))
		var/datum/crafting_recipe/recipe = path
		if(initial(recipe.hides_from_books))
			return TRUE
	if(ispath(path, /datum/anvil_recipe))
		var/datum/anvil_recipe/recipe = path
		if(initial(recipe.hides_from_books))
			return TRUE
	if(ispath(path, /datum/runeritual))
		var/datum/runeritual/ritual = path
		if(initial(ritual.blacklisted))
			return TRUE
	if(ispath(path, /datum/food_recipe))
		var/datum/food_recipe/recipe = path
		if(initial(recipe.hidden))
			return TRUE
	if(ispath(path, /datum/container_craft))
		var/datum/container_craft/recipe = path
		if(initial(recipe.hides_from_books))
			return TRUE
		var/datum/container_craft/singleton = GLOB.container_craft_to_singleton[path]
		if(singleton && !singleton.is_book_canonical())
			return TRUE
	return FALSE

/proc/gather_recipe_categories(list/types)
	var/list/categories = list("All")
	for(var/atom/path as anything in types)
		if(is_abstract(path))
			for(var/atom/sub_path as anything in subtypesof(path))
				if(is_abstract(sub_path))
					continue
				var/category = get_recipe_category(sub_path)
				if(category && !(category in categories))
					categories += category
		else
			var/category = get_recipe_category(path)
			if(category && !(category in categories))
				categories += category
	categories = sortTim(categories, GLOBAL_PROC_REF(cmp_text_asc))
	if("All" in categories)
		categories -= "All"
		categories.Insert(1, "All")
	return categories

/proc/recipe_icon_html(path, mob/user)
	if(!ispath(path, /atom))
		return ""
	var/atom/sample = new path()
	. = icon2html(sample, user)
	qdel(sample)

/proc/generate_recipe_detail_html(path, mob/user)
	if(istext(path) && SScooking?.auto_single_lookup[path])
		var/datum/food_recipe/single_cook/auto = SScooking.auto_single_lookup[path]
		return auto.build_entry_data()
	if(!ispath(path))
		return "<div class='recipe-content'><p>Invalid recipe selected.</p></div>"

	if(ispath(path, /datum/food_recipe))
		var/datum/food_recipe/r = new path()
		var/list/entry_data = r.build_entry_data()
		qdel(r)
		return entry_data

	var/html = "<div class='recipe-content'>"
	var/recipe_name = "Unknown Recipe"
	var/recipe_html = ""

	var/datum/temp_recipe
	if(ispath(path, /datum/hag_boon))
		var/datum/hag_boon/B = path
		html += "<h2>[initial(B.name)]</h2>"
		html += "<p class='description'>[initial(B.desc)]</p>"
		html += "<hr>"
		html += "<div class='boon-stats'>"
		html += "<b>Cost:</b> [initial(B.points)] Points<br>"
		html += "<b>Transmutable:</b> [initial(B.transmutable) ? "Yes" : "No"]<br>"
		if(initial(B.hag_curse))
			html += "<span class='boldwarning'>This is a Curse.</span>"
		html += "</div>"
		html += "</div>"
		return html
	if(ispath(path, /datum/crafting_recipe))
		temp_recipe = new path()
		var/datum/crafting_recipe/r = temp_recipe
		recipe_name = initial(r.name)
		recipe_html = r.generate_html(user)
	else if(ispath(path, /datum/anvil_recipe))
		temp_recipe = new path()
		var/datum/anvil_recipe/r = temp_recipe
		recipe_name = initial(r.name)
		recipe_html = r.generate_html(user)
	else if(ispath(path, /datum/book_entry))
		temp_recipe = new path()
		var/datum/book_entry/r = temp_recipe
		recipe_name = initial(r.name)
		recipe_html = r.generate_html(user)
	else if(ispath(path, /datum/alch_grind_recipe))
		temp_recipe = new path()
		var/datum/alch_grind_recipe/r = temp_recipe
		recipe_name = initial(r.name)
		recipe_html = r.generate_html(user)
	else if(ispath(path, /datum/alch_cauldron_recipe))
		temp_recipe = new path()
		var/datum/alch_cauldron_recipe/r = temp_recipe
		recipe_name = initial(r.name)
		recipe_html = r.generate_html(user)
	else if(ispath(path, /datum/transmutation_recipe))
		temp_recipe = new path()
		var/datum/transmutation_recipe/r = temp_recipe
		recipe_name = initial(r.name)
		recipe_html = r.generate_html(user)
	else if(ispath(path, /datum/brewing_recipe))
		temp_recipe = new path()
		var/datum/brewing_recipe/r = temp_recipe
		recipe_name = initial(r.name)
		recipe_html = r.generate_html(user)
	else if(ispath(path, /datum/food_recipe))
		temp_recipe = new path()
		var/datum/food_recipe/r = temp_recipe
		recipe_name = initial(r.name)
		recipe_html = r.generate_html(user)
	else if(ispath(path, /datum/container_craft))
		var/datum/container_craft/r = GLOB.container_craft_to_singleton[path]
		if(r)
			recipe_name = r.name
			recipe_html = r.generate_html(user)
	else if(ispath(path, /datum/ritual_chalk_encyclopedia_entry))
		temp_recipe = new path()
		var/datum/ritual_chalk_encyclopedia_entry/chalk_entry = temp_recipe
		recipe_name = initial(chalk_entry.name)
		recipe_html = chalk_entry.generate_html()
	else if(ispath(path, /datum/runeritual))
		temp_recipe = new path()
		var/datum/runeritual/r = temp_recipe
		recipe_name = initial(r.name)
		recipe_html = r.generate_html(user)
	else if(ispath(path, /datum/action/cooldown/spell))
		recipe_name = initial(path:name)
		recipe_html = generate_cooldown_spell_wiki_html(path)
	else if(ispath(path, /obj/effect/proc_holder/spell))
		var/obj/effect/proc_holder/spell/temp_spell = new path()
		recipe_name = temp_spell.name
		recipe_html = temp_spell.generate_wiki_html(user)
		qdel(temp_spell)

	var/miracle_html = generate_miracle_granted_html(path)
	if(miracle_html)
		recipe_html += miracle_html
	var/full_desc_html = generate_miracle_full_description_html(path)
	if(full_desc_html)
		recipe_html += full_desc_html

	var/ritual_granted_html = generate_ritual_granted_html(path)
	if(ritual_granted_html)
		recipe_html += ritual_granted_html
	var/ritual_full_desc_html = generate_ritual_full_description_html(path)
	if(ritual_full_desc_html)
		recipe_html += ritual_full_desc_html

	if(temp_recipe)
		qdel(temp_recipe)

	if(recipe_html && recipe_html != "")
		html += recipe_html
	else
		html += "<h2 class='recipe-title'>[recipe_name]</h2>"
		html += "<p>No detailed information available.</p>"

	html += "</div>"
	return html

/// Generate wiki HTML for new cooldown spell types using initial() values only (no instantiation needed).
/proc/generate_cooldown_spell_wiki_html(spell_path)
	var/datum/action/cooldown/spell/S = spell_path
	var/s_name = initial(S.name)
	var/s_desc = initial(S.desc)
	var/s_tier = initial(S.spell_tier)
	var/s_cast_range = initial(S.cast_range)
	var/s_cooldown = initial(S.cooldown_time) / 10
	var/s_charge_time = initial(S.charge_time)
	var/s_charge_required = initial(S.charge_required)
	var/s_primary_cost = initial(S.primary_resource_cost)
	var/s_primary_type = initial(S.primary_resource_type)
	var/s_invocation_type = initial(S.invocation_type)
	var/s_self_cast = initial(S.self_cast_possible)
	var/s_click = initial(S.click_to_activate)

	var/s_range
	if(s_self_cast && !s_click)
		s_range = "Self"
	else
		s_range = "[s_cast_range] tiles"

	var/s_invoc_label = "None"
	switch(s_invocation_type)
		if(INVOCATION_SHOUT)
			s_invoc_label = "Shout"
		if(INVOCATION_WHISPER)
			s_invoc_label = "Whisper"
		if(INVOCATION_EMOTE)
			s_invoc_label = "Emote"

	var/s_cost = "[s_primary_cost] stamina"
	if(s_primary_type == SPELL_COST_DEVOTION)
		s_cost = "[s_primary_cost] devotion"
	else if(s_primary_type == SPELL_COST_NONE)
		s_cost = "None"

	var/s_charge = "None"
	if(s_charge_required && s_charge_time)
		s_charge = "[s_charge_time / 10]s"

	var/s_damage = ""
	var/displayed = initial(S.displayed_damage)
	if(!displayed && ispath(spell_path, /datum/action/cooldown/spell/projectile))
		var/datum/action/cooldown/spell/projectile/P = spell_path
		var/proj_type = initial(P.projectile_type)
		if(proj_type)
			displayed = initial(proj_type:damage)
	if(displayed)
		s_damage = "<tr><th>Damage</th><td>[displayed]</td></tr>"

	var/s_mechanics_desc = initial(S.mechanics_desc)
	var/s_mechanics_html = ""
	if(s_mechanics_desc)
		s_mechanics_html = "<details><summary>Full Description</summary><br>[s_mechanics_desc]</details>"

	var/html = {"
		<h2>[s_name]</h2>
		[s_desc ? "<div class='recipe-desc'>[s_desc]</div>" : ""]
		<table>
			<tr><th>Tier</th><td>[s_tier]</td></tr>
			[s_damage]
			<tr><th>Cost</th><td>[s_cost]</td></tr>
			<tr><th>Range</th><td>[s_range]</td></tr>
			<tr><th>Charge Time</th><td>[s_charge]</td></tr>
			<tr><th>Cooldown</th><td>[s_cooldown]s</td></tr>
			<tr><th>Invocation Type</th><td>[s_invoc_label]</td></tr>
		</table>
		[s_mechanics_html]
	"}
	return html


/proc/describe_item_transforms(atom/path)
	if(!ispath(path, /obj/item/reagent_containers/food/snacks))
		return ""
	var/obj/item/reagent_containers/food/snacks/proto = path
	var/list/parts = list()
	var/cooked = initial(proto.cooked_type)
	if(cooked && cooked != path)
		var/atom/c = cooked
		parts += "bakes into [initial(c.name)]"
	var/fried = initial(proto.fried_type)
	if(fried && fried != path && fried != cooked)
		var/atom/f = fried
		parts += "fries into [initial(f.name)]"
	var/sliced = initial(proto.slice_path)
	if(sliced && sliced != path)
		var/atom/s = sliced
		var/count = initial(proto.slices_num) || 1
		parts += "slices into [count] x [initial(s.name)]"
	if(!length(parts))
		return ""
	return "<br>Becomes: [parts.Join("; ")]."
