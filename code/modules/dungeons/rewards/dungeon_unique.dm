/datum/component/dungeon_unique
	dupe_mode = COMPONENT_DUPE_UNIQUE
	var/unsellable_reason
	var/name_color

/datum/component/dungeon_unique/Initialize(unsellable_reason, glow_color = DUNGEON_UNIQUE_GLOW_GOLD, extra_desc)
	if(!isobj(parent))
		return COMPONENT_INCOMPATIBLE
	src.unsellable_reason = unsellable_reason
	name_color = glow_color
	var/obj/relic = parent
	if(extra_desc)
		relic.desc = "[relic.desc]</br>[extra_desc]"
	if(isitem(relic))
		var/obj/item/item = relic
		item.is_important = TRUE
		item.unenchantable = TRUE
	ADD_TRAIT(relic, TRAIT_RELIC, TRAIT_GENERIC)
	var/dim = "[glow_color][DUNGEON_UNIQUE_GLOW_DIM_ALPHA]"
	var/bright = "[glow_color][DUNGEON_UNIQUE_GLOW_BRIGHT_ALPHA]"
	relic.add_filter(DUNGEON_UNIQUE_FILTER, 2, list("type" = "outline", "color" = dim, "size" = 1))
	var/filter = relic.get_filter(DUNGEON_UNIQUE_FILTER)
	animate(filter, color = bright, time = DUNGEON_UNIQUE_GLOW_PULSE, easing = SINE_EASING, loop = -1)
	animate(color = dim, time = DUNGEON_UNIQUE_GLOW_PULSE, easing = SINE_EASING)
	RegisterSignal(relic, COMSIG_PARENT_EXAMINE, PROC_REF(on_examine))
	RegisterSignal(relic, COMSIG_ATOM_GET_EXAMINE_NAME, PROC_REF(on_examine_name))

/datum/component/dungeon_unique/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	examine_list += span_info("It [unsellable_reason]; no captain will buy it.")

/datum/component/dungeon_unique/proc/on_examine_name(datum/source, mob/user, list/override)
	SIGNAL_HANDLER
	var/obj/relic = parent
	override[EXAMINE_POSITION_NAME] = "<font color='[name_color]'>[relic.name]</font>"
	return COMPONENT_EXNAME_CHANGED
