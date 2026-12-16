/datum/component/custom_fit
	dupe_mode = COMPONENT_DUPE_UNIQUE_PASSARGS
	var/datum/weakref/owner_ref

/datum/component/custom_fit/Initialize(mob/living/owner)
	if(!isitem(parent) || !istype(owner))
		return COMPONENT_INCOMPATIBLE
	owner_ref = WEAKREF(owner)
	var/obj/item/gear = parent
	gear.name = "[ITEM_QUALITY_PREFIX_CUSTOM_FIT] [gear.name]"
	var/fit_line = "Custom-fit for its (now deceased) wearer."
	gear.desc = gear.desc ? "[gear.desc] [fit_line]" : fit_line
	gear.sellprice = CUSTOM_FIT_SELLPRICE
	gear.smeltresult = /obj/item/natural/ash
	if(gear.salvage_result)
		gear.salvage_result = /obj/item/natural/ash

/datum/component/custom_fit/RegisterWithParent()
	if(istype(parent, /obj/item/clothing))
		RegisterSignal(parent, COMSIG_ITEM_MOB_CAN_EQUIP, PROC_REF(on_mob_can_equip))

/datum/component/custom_fit/UnregisterFromParent()
	UnregisterSignal(parent, COMSIG_ITEM_MOB_CAN_EQUIP)

/datum/component/custom_fit/proc/on_mob_can_equip(datum/source, mob/living/wearer, slot, disable_warning)
	SIGNAL_HANDLER
	if(slot == SLOT_IN_BACKPACK || wearer == owner_ref?.resolve())
		return NONE
	if(!disable_warning)
		to_chat(wearer, span_warning("[parent] doesn't fit me."))
	return COMPONENT_ITEM_BLOCK_EQUIP
