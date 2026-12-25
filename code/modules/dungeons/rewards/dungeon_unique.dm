/datum/component/dungeon_unique
	dupe_mode = COMPONENT_DUPE_UNIQUE
	var/unsellable_reason

/datum/component/dungeon_unique/Initialize(unsellable_reason)
	if(!isitem(parent))
		return COMPONENT_INCOMPATIBLE
	src.unsellable_reason = unsellable_reason
	var/obj/item/item = parent
	item.is_important = TRUE
	ADD_TRAIT(item, TRAIT_RELIC, TRAIT_GENERIC)
	item.add_filter(DUNGEON_UNIQUE_FILTER, 2, list("type" = "outline", "color" = DUNGEON_UNIQUE_GLOW_DIM, "size" = 1))
	var/filter = item.get_filter(DUNGEON_UNIQUE_FILTER)
	animate(filter, color = DUNGEON_UNIQUE_GLOW_BRIGHT, time = DUNGEON_UNIQUE_GLOW_PULSE, easing = SINE_EASING, loop = -1)
	animate(color = DUNGEON_UNIQUE_GLOW_DIM, time = DUNGEON_UNIQUE_GLOW_PULSE, easing = SINE_EASING)
	RegisterSignal(item, COMSIG_PARENT_EXAMINE, PROC_REF(on_examine))

/datum/component/dungeon_unique/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	examine_list += span_info("It [unsellable_reason]; no captain will buy it.")
