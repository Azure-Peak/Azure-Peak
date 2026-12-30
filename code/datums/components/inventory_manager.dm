/datum/component/ai_inventory_manager
	/// list(ai_item_category_flag = list(obj/item = slot_bitflag))
	var/alist/inventory_map

	/// list(slot_bitflag = obj/item), only slots containing a storage container
	var/alist/container_refs

	/// Cached flat list of all slot bitflags to iterate, built once
	var/static/alist/all_slot_flags

	/// What was in each hand before we drew a consumable, keyed by hand slot flag
	var/obj/item/cached_inactive_hand
	var/obj/item/cached_active_hand
	var/cached_active_index
	var/obj/item/unclaimed_offhand

/datum/component/ai_inventory_manager/Initialize(mapload)
	if(!iscarbon(parent))
		return COMPONENT_INCOMPATIBLE

	_build_slot_flag_list()
	inventory_map = alist()
	for(var/ai_item_type as anything in GLOB.ai_item_flags)
		inventory_map[ai_item_type] = list()

	container_refs = alist()

	RegisterSignal(parent, COMSIG_MOB_EQUIPPED_ITEM,	PROC_REF(on_equip))
	RegisterSignal(parent, COMSIG_MOB_UNEQUIPPED_ITEM, PROC_REF(on_unequip))
	RegisterSignal(parent, COMSIG_MOB_DROPITEM,		PROC_REF(on_drop))

	full_reappraise()

/datum/component/ai_inventory_manager/Destroy()
	for(var/slot in container_refs)
		UnregisterSignal(container_refs[slot], COMSIG_PARENT_QDELETING)
	for(var/cat in inventory_map)
		for(var/obj/item/it as anything in inventory_map[cat])
			UnregisterSignal(it, COMSIG_PARENT_QDELETING)
	container_refs = null
	inventory_map = null
	unclaimed_offhand = null
	return ..()

/datum/component/ai_inventory_manager/proc/_build_slot_flag_list()
	if(all_slot_flags)
		return
	all_slot_flags = alist()
	for(var/slot_id in AI_INVENTORY_WATCHED_SLOTS)
		all_slot_flags += slot_id

/datum/component/ai_inventory_manager/proc/full_reappraise()
	var/mob/living/carbon/human/H = parent

	for(var/slot in container_refs)
		UnregisterSignal(container_refs[slot], COMSIG_PARENT_QDELETING)
	container_refs = alist()
	for(var/cat in inventory_map)
		for(var/obj/item/it as anything in inventory_map[cat])
			UnregisterSignal(it, COMSIG_PARENT_QDELETING)
		inventory_map[cat] = list()

	for(var/slot_flag in all_slot_flags)
		var/obj/item/candidate = H.get_item_by_slot(slot_flag)
		if(!candidate)
			continue
		_try_register_container(slot_flag, candidate)
		if(!candidate.GetComponent(/datum/component/storage) && !candidate.ai_get_custom_inventory())
			_classify_item(candidate, slot_flag)

	for(var/slot_flag in container_refs)
		var/obj/item/container = container_refs[slot_flag]
		var/datum/component/storage/STR = container.GetComponent(/datum/component/storage)
		if(STR)
			_appraise_storage(STR, slot_flag)
		var/list/custom = container.ai_get_custom_inventory()
		if(custom)
			for(var/obj/item/it in custom)
				_classify_item(it, slot_flag)

/// Scan inside a single storage component and classify contents
/datum/component/ai_inventory_manager/proc/_appraise_storage(datum/component/storage/STR, slot_flag)
	for(var/obj/item/it in STR.contents())
		_classify_item(it, slot_flag)

/// Register a container slot and watch it for deletion
/datum/component/ai_inventory_manager/proc/_try_register_container(slot_flag, obj/item/candidate)
	if(!candidate.GetComponent(/datum/component/storage) && !candidate.ai_get_custom_inventory())
		return
	container_refs[slot_flag] = candidate
	RegisterSignal(candidate, COMSIG_PARENT_QDELETING, PROC_REF(on_container_delete), override = TRUE)
	if(candidate.GetComponent(/datum/component/storage))
		RegisterSignal(candidate, COMSIG_STORAGE_ADDED, PROC_REF(on_storage_added), override = TRUE)
		addtimer(CALLBACK(src, PROC_REF(_late_appraise), slot_flag, candidate), 1)

/datum/component/ai_inventory_manager/proc/_late_appraise(slot_flag, obj/item/container)
	if(QDELETED(container) || container_refs[slot_flag] != container)
		return
	var/datum/component/storage/STR = container.GetComponent(/datum/component/storage)
	if(STR)
		_appraise_storage(STR, slot_flag)

/datum/component/ai_inventory_manager/proc/on_storage_added(datum/source, obj/item/inserted)
	SIGNAL_HANDLER
	for(var/slot_flag in container_refs)
		if(container_refs[slot_flag] == source)
			_classify_item(inserted, slot_flag)
			return

/// Classify a single item into all matching categories
/datum/component/ai_inventory_manager/proc/_classify_item(obj/item/it, slot_flag)
	RegisterSignal(it, COMSIG_PARENT_QDELETING, PROC_REF(on_item_delete), override = TRUE)

	for(var/ai_flag in GLOB.ai_item_flags)
		if(ai_flag & it.flags_ai_inventory)
			inventory_map[ai_flag][it] = slot_flag

/datum/component/ai_inventory_manager/proc/on_equip(datum/source, obj/item/equipment, slot)
	SIGNAL_HANDLER
	if(!(slot in all_slot_flags))
		return
	// Partial rescan: just this slot
	_purge_slot(slot)
	_try_register_container(slot, equipment)
	var/has_container = FALSE
	if(equipment.GetComponent(/datum/component/storage))
		var/datum/component/storage/STR = equipment.GetComponent(/datum/component/storage)
		_appraise_storage(STR, slot)
		has_container = TRUE
	var/list/custom = equipment.ai_get_custom_inventory()
	if(custom)
		for(var/obj/item/it in custom)
			_classify_item(it, slot)
		has_container = TRUE
	if(!has_container)
		_classify_item(equipment, slot)

/datum/component/ai_inventory_manager/proc/on_unequip(datum/source, obj/item/equipment)
	SIGNAL_HANDLER
	// The unequip signal's third arg is `force`, not a slot, so work off the item itself.
	for(var/slot_flag in container_refs)
		if(container_refs[slot_flag] != equipment)
			continue
		UnregisterSignal(equipment, list(COMSIG_PARENT_QDELETING, COMSIG_STORAGE_ADDED))
		_purge_slot(slot_flag)
		container_refs -= slot_flag
		break
	_remove_item(equipment)

/datum/component/ai_inventory_manager/proc/on_drop(datum/source, obj/item/dropped)
	SIGNAL_HANDLER
	_remove_item(dropped)

/datum/component/ai_inventory_manager/proc/on_item_delete(datum/source, force)
	SIGNAL_HANDLER
	UnregisterSignal(source, COMSIG_PARENT_QDELETING)
	_remove_item(source)

/datum/component/ai_inventory_manager/proc/on_container_delete(datum/source, force)
	SIGNAL_HANDLER
	for(var/slot_flag in container_refs)
		if(container_refs[slot_flag] == source)
			_purge_slot(slot_flag)
			container_refs -= slot_flag
			return

/// Remove all inventory_map entries for a given slot bitflag
/datum/component/ai_inventory_manager/proc/_purge_slot(slot_flag)
	for(var/cat in inventory_map)
		for(var/obj/item/it as anything in inventory_map[cat])
			if(inventory_map[cat][it] == slot_flag)
				UnregisterSignal(it, COMSIG_PARENT_QDELETING)
				inventory_map[cat] -= it

/datum/component/ai_inventory_manager/proc/_remove_item(obj/item/it)
	UnregisterSignal(it, COMSIG_PARENT_QDELETING)
	for(var/cat in inventory_map)
		if(it in inventory_map[cat])
			inventory_map[cat] -= it

/datum/component/ai_inventory_manager/proc/get_item(category)
	RETURN_TYPE(/obj/item)
	var/list/cat = inventory_map[category]
	if(!length(cat))
		return null
	return cat[1]

/datum/component/ai_inventory_manager/proc/get_throwable(mob/living/target, dist)
	RETURN_TYPE(/obj/item)
	var/obj/item/choice
	for(var/obj/item/candidate as anything in inventory_map[AI_ITEM_THROWING])
		if(!ai_worth_throwing(candidate, target))
			continue
		if(!isnull(dist) && (dist < ai_min_throw_dist(candidate) || dist > ai_max_throw_dist(candidate)))
			continue
		if(istype(candidate, /obj/item/net))
			return candidate
		choice ||= candidate
	return choice

/datum/component/ai_inventory_manager/proc/get_item_slot(obj/item/it, category)
	return inventory_map[category]?[it]

/datum/component/ai_inventory_manager/proc/find_space_for(obj/item/it)
	for(var/slot_flag in container_refs)
		var/obj/item/container = container_refs[slot_flag]
		var/datum/component/storage/STR = container?.GetComponent(/datum/component/storage)
		if(STR?.can_be_inserted(it, stop_messages = TRUE))
			return slot_flag
	return 0

/datum/component/ai_inventory_manager/proc/has_any_space()
	for(var/slot_flag in container_refs)
		var/obj/item/container = container_refs[slot_flag]
		if(!container)
			continue
		var/datum/component/storage/STR = container.GetComponent(/datum/component/storage)
		if(!STR)
			continue
		var/atom/real_location = STR.real_location() || container
		if(real_location.contents.len < STR.max_items)
			return TRUE
	return FALSE

/datum/component/ai_inventory_manager/proc/draw_item(obj/item/it, category)
	var/mob/living/carbon/human/H = parent

	cached_active_hand = H.get_active_held_item()
	cached_inactive_hand = H.get_inactive_held_item()
	cached_active_index = H.active_hand_index

	if(cached_active_hand?.wielded)
		cached_active_hand.ungrip(H)
	if(cached_inactive_hand?.wielded)
		cached_inactive_hand.ungrip(H)

	if(!_make_hand_free())
		return FALSE

	var/slot_flag = get_item_slot(it, category)
	if(!slot_flag)
		return FALSE
	var/obj/item/container = container_refs[slot_flag]
	if(!container)
		if(it.loc != H || !H.dropItemToGround(it, silent = TRUE))
			return FALSE
		return H.put_in_active_hand(it)
	var/datum/component/storage/STR = container.GetComponent(/datum/component/storage)
	if(STR)
		STR.remove_from_storage(it, H)
	else if(container.ai_withdraw_item(it, H))
		it.forceMove(get_turf(H))
	else
		return FALSE
	return H.put_in_active_hand(it)

/datum/component/ai_inventory_manager/proc/restore_hands()
	if(!cached_active_hand && !cached_inactive_hand)
		return
	var/mob/living/carbon/human/H = parent

	// Snapshot and clear FIRST to prevent reentrant calls from re-running
	var/obj/item/want_active = cached_active_hand
	var/obj/item/want_inactive = cached_inactive_hand
	var/want_index = cached_active_index
	cached_active_hand = null
	cached_inactive_hand = null
	cached_active_index = null

	for(var/obj/item/held in H.held_items)
		if(held == want_active || held == want_inactive)
			continue
		if(!stow_item(held))
			H.dropItemToGround(held)

	if(want_index && H.active_hand_index != want_index)
		H.swap_hand(want_index)

	_reclaim_hand_item(want_active, TRUE)
	_reclaim_hand_item(want_inactive, FALSE)
	if(!QDELETED(want_inactive) && want_inactive.loc == H && !(want_inactive in H.held_items))
		unclaimed_offhand = want_inactive

/datum/component/ai_inventory_manager/proc/reclaim_offhand()
	if(!unclaimed_offhand)
		return FALSE
	var/mob/living/carbon/human/H = parent
	if(QDELETED(unclaimed_offhand) || unclaimed_offhand.loc != H || (unclaimed_offhand in H.held_items))
		unclaimed_offhand = null
		return FALSE
	if(npc_click_locked(H) || H.get_inactive_held_item())
		return FALSE
	var/obj/item/active = H.get_active_held_item()
	if(active?.wielded)
		active.ungrip(H)
	if(!_draw_into_hand(H, unclaimed_offhand, FALSE))
		return FALSE
	unclaimed_offhand = null
	return TRUE

/datum/component/ai_inventory_manager/proc/_reclaim_hand_item(obj/item/it, active)
	var/mob/living/carbon/human/H = parent
	if(QDELETED(it) || (it in H.held_items))
		return
	if(isturf(it.loc) ? !H.Adjacent(it) : get(it, /mob) != H)
		return
	_draw_into_hand(H, it, active)

/datum/component/ai_inventory_manager/proc/_make_hand_free()
	var/mob/living/carbon/human/H = parent
	if(!H.get_active_held_item())
		return TRUE
	H.swap_hand()
	if(!H.get_active_held_item())
		return TRUE
	var/obj/item/blocking = H.get_active_held_item()
	if(stow_item(blocking))
		return TRUE
	H.dropItemToGround(blocking)
	return TRUE

/datum/component/ai_inventory_manager/proc/stow_item(obj/item/it)
	var/mob/living/carbon/human/H = parent
	if(it.loc != H)
		return FALSE
	var/slot_flag = find_space_for(it)
	if(!slot_flag)
		for(var/slot in list(SLOT_BACK_R, SLOT_BACK_L, SLOT_BELT_R, SLOT_BELT_L))
			if(!H.get_item_by_slot(slot) && H.equip_to_slot_if_possible(it, slot, disable_warning = TRUE, bypass_equip_delay_self = TRUE))
				return TRUE
		return FALSE
	var/obj/item/container = container_refs[slot_flag]
	var/datum/component/storage/STR = container.GetComponent(/datum/component/storage)
	STR.handle_item_insertion(it, prevent_warning = TRUE, user = H)
	_classify_item(it, slot_flag)
	return TRUE

/// Returns the actual usable item (may differ from what's in inventory_map)
/datum/component/ai_inventory_manager/proc/draw_usable_item(obj/item/it, category)
	var/mob/living/carbon/human/H = parent

	if(istype(it, /obj/item/natural/bundle))
		var/obj/item/natural/bundle/bundle = it

		if(!bundle.stacktype || bundle.amount <= 0)
			return null

		// by spawning the stacktype item and putting it in hand (we don't use the actual handler because of random npc bs)
		if(!_make_hand_free())
			return null

		var/turf/T = get_turf(H)
		var/obj/item/extracted = bundle.spawn_single(T)

		if(!H.put_in_active_hand(extracted))
			qdel(extracted)
			return null

		if(bundle.amount == 1)
			_remove_item(bundle)
			var/slot_flag = null
			for(var/sf in container_refs)
				var/obj/slot = container_refs[sf]
				var/datum/component/storage/STR = slot?.GetComponent(/datum/component/storage)
				if(STR && (bundle in STR.contents()))
					slot_flag = sf
					break
			if(slot_flag)
				var/obj/item = container_refs[slot_flag]
				var/datum/component/storage/STR = item?.GetComponent(/datum/component/storage)
				STR?.remove_from_storage(bundle, H)
				H.dropItemToGround(bundle)
			qdel(bundle)
		else
			bundle.amount--
			bundle.update_bundle()

		return extracted

	if(!draw_item(it, category))
		return null
	return it
