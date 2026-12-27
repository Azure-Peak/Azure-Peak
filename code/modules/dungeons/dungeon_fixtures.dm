/datum/dungeon/proc/is_fixture(obj/structure/mapped)
	if(istype(mapped, /obj/structure/mineral_door))
		var/obj/structure/mineral_door/door = mapped
		return !door.brokenstate
	if(istype(mapped, /obj/structure/lever/dungeon))
		var/obj/structure/lever/dungeon/lever = mapped
		return !lever.locks_boss_fight
	return istype(mapped, /obj/structure/bars/passage) || istype(mapped, /obj/structure/gate) || istype(mapped, /obj/structure/lever)

/datum/dungeon/proc/reset_fixtures()
	for(var/datum/dungeon_layout_object/fixture/record as anything in fixtures)
		record.restore(area_types)
		var/obj/structure/current = record.object_ref.resolve()
		if(record.boss_gate)
			boss_gates |= current
		if(record.boss_lever)
			var/obj/structure/lever/dungeon/lever = current
			lever.dungeon = src
			boss_levers |= lever

/datum/dungeon/proc/return_survivors()
	for(var/datum/dungeon_mapped_mob/record as anything in mapped_mobs)
		var/mob/living/survivor = record.mob_ref?.resolve()
		if(!survivor || survivor.loc == record.home || !can_reset_survivor(survivor))
			continue
		survivor.forceMove(record.home)
		var/datum/ai_controller/controller = survivor.ai_controller
		if(!controller)
			continue
		var/list/forgotten = list()
		for(var/atom/threat as anything in controller.blackboard[BB_MOB_AGGRO_TABLE])
			forgotten |= threat
		if(controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET])
			forgotten |= controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
		for(var/atom/threat as anything in forgotten)
			controller.forget_target(threat, null)
		controller.clear_blackboard_key(BB_PURSUIT_TARGET)
		controller.CancelActions()

/datum/dungeon/proc/can_reset_survivor(mob/living/survivor)
	if(survivor.stat == DEAD || survivor.mind || survivor.client || is_tame(survivor))
		return FALSE
	if(!isturf(survivor.loc) || survivor.pulledby || survivor.buckled || survivor.has_buckled_mobs())
		return FALSE
	if(iscarbon(survivor))
		var/mob/living/carbon/prisoner = survivor
		if(prisoner.handcuffed)
			return FALSE
	for(var/mob/living/witness in viewers(world.view, survivor))
		if(witness.client)
			return FALSE
	return TRUE

/datum/dungeon_layout_object/fixture
	var/object_icon_state
	var/object_redstone_id
	var/object_lockid
	var/object_lockhash
	var/object_gid
	var/datum/weakref/winch_ref
	var/boss_gate = FALSE
	var/boss_lever = FALSE

/datum/dungeon_layout_object/fixture/New(obj/structure/mapped)
	..(mapped, FALSE)
	object_icon_state = mapped.icon_state
	object_redstone_id = mapped.redstone_id
	if(istype(mapped, /obj/structure/mineral_door))
		var/obj/structure/mineral_door/door = mapped
		starts_open = door.door_opened
		object_lockid = door.lockid
		object_lockhash = door.lockhash
	else if(istype(mapped, /obj/structure/bars/passage))
		var/obj/structure/bars/passage/passage = mapped
		starts_open = !passage.density
		boss_gate = passage.boss_gate
	else if(istype(mapped, /obj/structure/gate))
		var/obj/structure/gate/gate = mapped
		object_gid = gate.gid
		boss_gate = gate.boss_gate
		if(gate.attached_to)
			winch_ref = WEAKREF(gate.attached_to)
	else if(istype(mapped, /obj/structure/lever/dungeon))
		var/obj/structure/lever/dungeon/lever = mapped
		boss_lever = lever.starts_boss_fight

/datum/dungeon_layout_object/fixture/is_worn(obj/current)
	if(!current || current.loc != home || current.obj_broken)
		return TRUE
	if(!istype(current, /obj/structure/mineral_door))
		return FALSE
	var/obj/structure/mineral_door/door = current
	return door.brokenstate

/datum/dungeon_layout_object/fixture/replace(obj/current, list/area_types)
	var/obj/structure/replacement = ..()
	if(object_redstone_id)
		replacement.update_redstone_id(object_redstone_id)
	if(istype(replacement, /obj/structure/mineral_door))
		var/obj/structure/mineral_door/door = replacement
		door.lockid = object_lockid
		door.lockhash = object_lockhash
	else if(istype(replacement, /obj/structure/gate))
		var/obj/structure/gate/gate = replacement
		gate.gid = object_gid
		var/obj/structure/winch/winch = winch_ref?.resolve()
		if(winch)
			winch.attached_gate = gate
			gate.attached_to = winch
	return replacement

/datum/dungeon_layout_object/fixture/restore(list/area_types)
	var/obj/structure/current = object_ref.resolve()
	if(is_worn(current))
		current = replace(current, area_types)
	current.obj_integrity = current.max_integrity
	if(istype(current, /obj/structure/mineral_door))
		var/obj/structure/mineral_door/door = current
		if(door.door_opened && !starts_open)
			door.force_closed()
		else if(!door.door_opened && starts_open)
			door.force_open()
		door.locked = object_locked
		door.lockbroken = initial(door.lockbroken)
	else if(istype(current, /obj/structure/bars/passage))
		if(starts_open ? current.density : !current.density)
			current.redstone_triggered()
	else if(istype(current, /obj/structure/gate))
		if(starts_open ? current.density : !current.density)
			current.set_gate_open(starts_open)
	else if(istype(current, /obj/structure/lever))
		var/obj/structure/lever/lever = current
		lever.toggled = FALSE
		lever.icon_state = object_icon_state
