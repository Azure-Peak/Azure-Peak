/datum/component/scavenged
	dupe_mode = COMPONENT_DUPE_UNIQUE_PASSARGS
	var/mob/living/wearer
	var/obj/item/source_type

/datum/component/scavenged/Initialize(mob/living/_wearer, _source_type)
	if(!isitem(parent) || !istype(_wearer) || !ispath(_source_type, /obj/item))
		return COMPONENT_INCOMPATIBLE
	wearer = _wearer
	source_type = _source_type

/datum/component/scavenged/RegisterWithParent()
	RegisterSignal(parent, COMSIG_MOVABLE_MOVED, PROC_REF(on_moved))
	RegisterSignals(wearer, list(COMSIG_LIVING_DEATH, COMSIG_PARENT_QDELETING), PROC_REF(on_wearer_lost))

/datum/component/scavenged/UnregisterFromParent()
	UnregisterSignal(parent, COMSIG_MOVABLE_MOVED)
	if(wearer)
		UnregisterSignal(wearer, list(COMSIG_LIVING_DEATH, COMSIG_PARENT_QDELETING))

/datum/component/scavenged/Destroy(force, silent)
	. = ..()
	wearer = null

/datum/component/scavenged/proc/on_moved(datum/source)
	SIGNAL_HANDLER
	if(get(parent, /mob/living) != wearer)
		degrade()

/datum/component/scavenged/proc/on_wearer_lost(datum/source)
	SIGNAL_HANDLER
	degrade()

/datum/component/scavenged/proc/degrade()
	var/obj/item/gear = parent
	var/source_integrity = initial(source_type.max_integrity)
	if(source_integrity && source_integrity < gear.max_integrity)
		gear.modify_max_integrity(source_integrity, can_break = FALSE)
	gear.smeltresult = initial(source_type.smeltresult)
	gear.smelt_bar_num = initial(source_type.smelt_bar_num)
	var/source_price = initial(source_type.sellprice) || GLOB.derived_sellprices?[source_type] || lookup_derived_subtype_price(source_type)
	if(source_price)
		gear.sellprice = max(1, round(source_price))
		gear.randomize_price()
	var/looted_prefix = "[ITEM_QUALITY_PREFIX_LOOTED] "
	if(findtext(gear.name, looted_prefix) == 1)
		gear.name = "[ITEM_QUALITY_PREFIX_SHODDY] [copytext(gear.name, length(looted_prefix) + 1)]"
	else
		gear.name = "[ITEM_QUALITY_PREFIX_SHODDY] [gear.name]"
	var/shoddy_line = "The steel used to make this item is shoddy. It'll smelt down into iron instead and doesn't look that durable."
	gear.desc = gear.desc ? "[gear.desc] [shoddy_line]" : shoddy_line
	qdel(src)
