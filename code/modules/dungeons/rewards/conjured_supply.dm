/datum/component/conjured_supply
	dupe_mode = COMPONENT_DUPE_UNIQUE
	var/item_type
	var/max_items
	var/regrow_delay
	var/datum/callback/on_grown
	var/list/unused = list()

/datum/component/conjured_supply/Initialize(item_type, max_items, regrow_delay, datum/callback/on_grown)
	if(!isitem(parent))
		return COMPONENT_INCOMPATIBLE
	src.item_type = item_type
	src.max_items = max_items
	src.regrow_delay = regrow_delay
	src.on_grown = on_grown
	for(var/i in 1 to max_items)
		grow()

/datum/component/conjured_supply/Destroy()
	on_grown = null
	unused.Cut()
	return ..()

/datum/component/conjured_supply/proc/grow()
	if(length(unused) >= max_items)
		return
	var/obj/item/grown = new item_type(parent)
	grown.AddComponent(/datum/component/conjured_item, null, TRUE)
	var/atom/movable/tracked = grown
	if(istype(grown, /obj/item/ammo_casing))
		var/obj/item/ammo_casing/casing = grown
		tracked = casing.BB
	track(tracked)
	on_grown?.Invoke(grown)
	start_regrowth()

/datum/component/conjured_supply/proc/track(atom/movable/tracked)
	unused += tracked
	RegisterSignal(tracked, COMSIG_PARENT_QDELETING, PROC_REF(on_used))

/datum/component/conjured_supply/proc/start_regrowth()
	if(QDELETED(parent) || length(unused) >= max_items)
		return
	addtimer(CALLBACK(src, PROC_REF(grow)), regrow_delay, TIMER_UNIQUE)

/datum/component/conjured_supply/proc/on_used(datum/source)
	SIGNAL_HANDLER
	if(!(source in unused))
		return
	unused -= source
	UnregisterSignal(source, COMSIG_PARENT_QDELETING)
	start_regrowth()
