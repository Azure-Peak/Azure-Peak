/datum/component/spade
	var/obj/item/natural/dirtclod/heldclod
	var/mode = SCOOP_MODE_HOLE

/datum/component/spade/Initialize(clod_overlay = FALSE)
	if(!isitem(parent))
		return COMPONENT_INCOMPATIBLE
	RegisterSignal(parent, COMSIG_ITEM_DROPPED, PROC_REF(on_dropped))
	RegisterSignal(parent, COMSIG_PARENT_EXAMINE, PROC_REF(on_examine))
	RegisterSignal(parent, COMSIG_ATOM_ATTACK_RIGHT, PROC_REF(on_attack_right))
	if(clod_overlay)
		RegisterSignal(parent, COMSIG_ATOM_UPDATE_OVERLAYS, PROC_REF(on_update_overlays))

/datum/component/spade/Destroy(force, silent)
	QDEL_NULL(heldclod)
	return ..()

/datum/component/spade/proc/hold_clod(obj/item/natural/dirtclod/clod)
	if(clod)
		clod.forceMove(parent)
	else
		clod = new(parent)
	heldclod = clod
	update_parent_icon()

/datum/component/spade/proc/drop_clod(atom/destination)
	if(!heldclod)
		return
	heldclod.forceMove(destination)
	heldclod = null
	update_parent_icon()

/datum/component/spade/proc/delete_clod()
	if(!heldclod)
		return
	QDEL_NULL(heldclod)
	update_parent_icon()

/datum/component/spade/proc/update_parent_icon()
	var/atom/scooper = parent
	scooper.update_icon()

/datum/component/spade/proc/on_update_overlays(atom/source, list/new_overlays)
	SIGNAL_HANDLER
	if(heldclod)
		new_overlays += mutable_appearance(heldclod.icon, heldclod.icon_state)

/datum/component/spade/proc/on_dropped(obj/item/source, mob/user)
	SIGNAL_HANDLER
	if(heldclod && isturf(source.loc))
		drop_clod(source.loc)

/datum/component/spade/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	var/str = "\The [parent] is set to dig: "
	switch(mode)
		if(SCOOP_MODE_HOLE)
			str += "a hole."
		if(SCOOP_MODE_SOLIDS)
			str += "solids (clay & stone)."
		if(SCOOP_MODE_BAIT)
			str += "bait."
	examine_list += span_notice(str)

/datum/component/spade/proc/on_attack_right(datum/source, mob/user)
	SIGNAL_HANDLER
	if(mode < SCOOP_MODE_BAIT)
		mode++
	else
		mode = SCOOP_MODE_HOLE
	var/str = "\The [parent] will now "
	switch(mode)
		if(SCOOP_MODE_HOLE)
			str += "dig a hole."
		if(SCOOP_MODE_SOLIDS)
			str += "sift for rocks and clay."
		if(SCOOP_MODE_BAIT)
			str += "sift for bait."
	user.playsound_local(get_turf(user), 'sound/misc/click.ogg', 100, TRUE)
	to_chat(user, span_notice(str))
