/datum/outfit/npc
	name = "NPC"
	var/list/loadouts
	var/list/steel_swaps
	var/list/custom_fit_types
	var/list/bound_types
	var/custom_fit_kit = FALSE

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
		if(bound || custom_fit_kit || (gear.type in custom_fit_types))
			gear.AddComponent(/datum/component/custom_fit, H, bound)
			continue
		var/source_type = steel_swaps?[gear.type]
		if(source_type)
			gear.AddComponent(/datum/component/scavenged, H, source_type)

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
