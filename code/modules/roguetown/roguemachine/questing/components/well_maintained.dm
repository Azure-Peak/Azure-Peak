/datum/component/well_maintained
	dupe_mode = COMPONENT_DUPE_UNIQUE_PASSARGS
	var/mob/living/wearer
	var/base_max_integrity
	var/base_name

/datum/component/well_maintained/Initialize(mob/living/_wearer)
	var/obj/item/clothing/armor = parent
	if(!istype(armor) || !istype(_wearer))
		return COMPONENT_INCOMPATIBLE
	if(!armor.max_integrity || armor.obj_broken || (armor.resistance_flags & INDESTRUCTIBLE))
		return COMPONENT_INCOMPATIBLE_SILENT
	wearer = _wearer
	base_max_integrity = armor.max_integrity
	base_name = armor.name
	armor.modify_max_integrity(round(base_max_integrity * NOTORIOUS_BOUNTY_MAINTAINED_INTEGRITY_MULT), can_break = FALSE)
	armor.obj_integrity = armor.max_integrity
	var/shown_name = (armor.looted && !armor.no_looted_prefix) ? replacetext(armor.name, "[ITEM_QUALITY_PREFIX_LOOTED] ", "") : armor.name
	armor.name = "[NOTORIOUS_BOUNTY_MAINTAINED_PREFIX] [shown_name]"

/datum/component/well_maintained/RegisterWithParent()
	RegisterSignal(parent, COMSIG_MOVABLE_MOVED, PROC_REF(on_moved))
	RegisterSignal(wearer, list(COMSIG_LIVING_DEATH, COMSIG_PARENT_QDELETING), PROC_REF(lapse))

/datum/component/well_maintained/UnregisterFromParent()
	UnregisterSignal(parent, COMSIG_MOVABLE_MOVED)
	if(wearer)
		UnregisterSignal(wearer, list(COMSIG_LIVING_DEATH, COMSIG_PARENT_QDELETING))

/datum/component/well_maintained/Destroy(force, silent)
	var/obj/item/clothing/armor = parent
	if(armor && base_max_integrity)
		armor.modify_max_integrity(base_max_integrity, can_break = FALSE)
		armor.name = base_name
	. = ..()
	wearer = null

/datum/component/well_maintained/proc/on_moved(datum/source)
	SIGNAL_HANDLER
	if(get(parent, /mob/living) != wearer)
		qdel(src)

/datum/component/well_maintained/proc/lapse(datum/source)
	SIGNAL_HANDLER
	qdel(src)
