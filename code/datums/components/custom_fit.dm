/datum/component/custom_fit
	dupe_mode = COMPONENT_DUPE_UNIQUE_PASSARGS
	var/datum/weakref/owner_ref
	var/bound = FALSE

/datum/component/custom_fit/Initialize(mob/living/owner, bound = FALSE)
	if(!isitem(parent) || !istype(owner))
		return COMPONENT_INCOMPATIBLE
	owner_ref = WEAKREF(owner)
	src.bound = bound || is_weapon()
	var/obj/item/gear = parent
	gear.name = "[ITEM_QUALITY_PREFIX_CUSTOM_FIT] [gear.name]"
	var/fit_line = "Custom-fit for its (now deceased) wearer."
	gear.desc = gear.desc ? "[gear.desc] [fit_line]" : fit_line
	gear.sellprice = 0
	gear.static_price = TRUE
	gear.smeltresult = /obj/item/natural/ash
	if(gear.salvage_result)
		gear.salvage_result = /obj/item/natural/ash
	gear.fiber_salvage = FALSE
	gear.craft_blocked = TRUE

/datum/component/custom_fit/RegisterWithParent()
	if(istype(parent, /obj/item/clothing))
		RegisterSignal(parent, COMSIG_ITEM_MOB_CAN_EQUIP, PROC_REF(on_mob_can_equip))
	var/mob/living/owner = owner_ref?.resolve()
	if(bound && owner)
		RegisterSignals(owner, list(COMSIG_LIVING_DEATH, COMSIG_PARENT_QDELETING), PROC_REF(on_owner_lost))

/datum/component/custom_fit/UnregisterFromParent()
	UnregisterSignal(parent, COMSIG_ITEM_MOB_CAN_EQUIP)
	var/mob/living/owner = owner_ref?.resolve()
	if(owner)
		UnregisterSignal(owner, list(COMSIG_LIVING_DEATH, COMSIG_PARENT_QDELETING))

/datum/component/custom_fit/proc/on_mob_can_equip(datum/source, mob/living/wearer, slot, disable_warning)
	SIGNAL_HANDLER
	if(slot == SLOT_IN_BACKPACK || wearer == owner_ref?.resolve())
		return NONE
	if(!disable_warning)
		to_chat(wearer, span_warning("[parent] doesn't fit me."))
	return COMPONENT_ITEM_BLOCK_EQUIP

/datum/component/custom_fit/proc/is_weapon()
	if(istype(parent, /obj/item/rogueweapon/scabbard))
		return FALSE
	return istype(parent, /obj/item/rogueweapon) || istype(parent, /obj/item/gun)

/datum/component/custom_fit/proc/on_owner_lost(mob/living/source)
	SIGNAL_HANDLER
	var/obj/item/gear = parent
	if(QDELETED(gear))
		return
	gear.visible_message(span_warning("[gear] crumbles away."))
	qdel(gear)
