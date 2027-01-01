/datum/outfit/npc
	name = "NPC"
	var/list/loadouts
	var/list/steel_swaps
	var/list/custom_fit_types
	var/list/bound_types
	var/custom_fit_kit = FALSE
	var/head_aesthetic
	var/armor_aesthetic

/datum/outfit/npc/pre_equip(mob/living/carbon/human/H, visualsOnly = FALSE)
	. = ..()
	apply_loadouts(H, visualsOnly)
	if(HAS_TRAIT(H, TRAIT_NPC_STEEL_KIT))
		upgrade_to_steel()

/datum/outfit/npc/post_equip(mob/living/carbon/human/H, visualsOnly = FALSE)
	. = ..()
	if(visualsOnly)
		return
	for(var/obj/item/rogueweapon/weapon in H.held_items)
		weapon.npc_owner_ref = WEAKREF(H)
	if(!custom_fit_kit && !length(steel_swaps) && !length(custom_fit_types) && !length(bound_types))
		return
	for(var/obj/item/gear in H.get_equipped_items(TRUE) + H.held_items)
		var/bound = (gear.type in bound_types)
		var/source_type = steel_swaps?[gear.type]
		if(bound || (gear.type in custom_fit_types) || (custom_fit_kit && kit_custom_fits(source_type || gear.type)))
			gear.AddComponent(/datum/component/custom_fit, H, bound)
			continue
		if(source_type)
			gear.AddComponent(/datum/component/scavenged, H, source_type)

/datum/outfit/npc/proc/kit_custom_fits(obj/item/gear_type)
	if(gear_type in GLOB.npc_custom_fit_exempt)
		return FALSE
	if((initial(gear_type.smeltresult) in GLOB.npc_custom_fit_common_metals) && is_npc_gear_craftable(gear_type))
		return FALSE
	for(var/category in GLOB.npc_custom_fit_categories)
		if(ispath(gear_type, category))
			return TRUE
	return FALSE

/proc/is_npc_gear_craftable(gear_type)
	var/static/list/craftable_types
	if(!craftable_types)
		craftable_types = list()
		for(var/datum/anvil_recipe/recipe as anything in GLOB.anvil_recipes)
			if(recipe.created_item)
				craftable_types[recipe.created_item] = TRUE
		for(var/datum/crafting_recipe/recipe as anything in GLOB.crafting_recipes)
			for(var/result_type in (islist(recipe.result) ? recipe.result : list(recipe.result)))
				if(result_type)
					craftable_types[result_type] = TRUE
	return craftable_types[gear_type]

/datum/outfit/npc/proc/add_aesthetics(mob/living/carbon/human/H)
	add_aesthetic(H, H.head, head_aesthetic)
	add_aesthetic(H, H.wear_armor, armor_aesthetic)

/datum/outfit/npc/proc/add_aesthetic(mob/living/carbon/human/H, obj/item/clothing/host, aesthetic_type)
	if(!host || !ispath(aesthetic_type, /obj/item/clothing))
		return
	var/datum/component/storage/host_storage = host.GetComponent(/datum/component/storage)
	if(!host_storage)
		return
	var/obj/item/clothing/aesthetic = new aesthetic_type(H.loc)
	if(aesthetic.armor?.stab > 0 || aesthetic.armor?.blunt > 0)
		aesthetic.loadoutize()
	if(!host_storage.can_be_inserted(aesthetic, TRUE, H) || !host_storage.handle_item_insertion(aesthetic, TRUE, H))
		qdel(aesthetic)
		return
	if(host.GetComponent(/datum/component/custom_fit))
		aesthetic.AddComponent(/datum/component/custom_fit, H)
	host_storage.update_icon()

/datum/outfit/npc/proc/apply_loadouts(mob/living/carbon/human/H, visualsOnly = FALSE)
	for(var/path in loadouts)
		var/datum/npc_loadout/loadout = get_npc_part(path)
		if(!loadout)
			continue
		loadout.apply(src, H, visualsOnly)

/datum/outfit/npc/proc/upgrade_to_steel()
	LAZYINITLIST(steel_swaps)
	for(var/slot in GLOB.npc_loadout_slots)
		var/source_type = vars[slot]
		var/steel_type = steel_upgrade_for(source_type)
		if(!steel_type)
			continue
		steel_swaps[steel_type] = source_type
		vars[slot] = steel_type

/datum/outfit/npc/proc/steel_upgrade_for(path)
	if(!ispath(path, /obj/item))
		return null
	if(GLOB.npc_steel_upgrades[path])
		return GLOB.npc_steel_upgrades[path]
	var/parent_path = type2parent(path)
	if("[parent_path]/iron" != "[path]")
		return null
	var/obj/item/iron_item = path
	var/obj/item/steel_item = parent_path
	if(initial(iron_item.smeltresult) != /obj/item/ingot/iron || initial(steel_item.smeltresult) != /obj/item/ingot/steel)
		return null
	return parent_path
