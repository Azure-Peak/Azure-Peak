/datum/component/dungeon_gear
	var/datum/dungeon/dungeon
	var/despawn_timer

/datum/component/dungeon_gear/Initialize(datum/dungeon/dungeon)
	if(!isitem(parent))
		return COMPONENT_INCOMPATIBLE
	src.dungeon = dungeon
	RegisterSignal(parent, COMSIG_MOVABLE_MOVED, PROC_REF(on_moved))

/datum/component/dungeon_gear/Destroy()
	deltimer(despawn_timer)
	dungeon = null
	return ..()

/datum/component/dungeon_gear/proc/on_moved(atom/movable/source)
	SIGNAL_HANDLER
	if(!isturf(source.loc))
		deltimer(despawn_timer)
		despawn_timer = null
		return
	if(!is_type_in_list(get_area(source), dungeon.area_types))
		qdel(src)
		return
	if(!despawn_timer)
		despawn_timer = addtimer(CALLBACK(src, PROC_REF(despawn)), DUNGEON_GEAR_DESPAWN_DELAY + rand(0, DUNGEON_GEAR_DESPAWN_STAGGER), TIMER_STOPPABLE)

/datum/component/dungeon_gear/proc/despawn()
	despawn_timer = null
	var/obj/item/gear = parent
	if(isturf(gear.loc))
		qdel(gear)
