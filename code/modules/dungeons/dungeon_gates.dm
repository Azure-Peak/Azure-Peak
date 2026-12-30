/obj/effect/oneway/dungeon_fog
	name = "fog wall"
	desc = "Those who pass will not leave while its master lives."
	icon = 'icons/effects/dungeon_landmarks.dmi'
	icon_state = "fog"
	var/raised = FALSE
	var/datum/dungeon/dungeon

/obj/effect/oneway/dungeon_fog/Initialize(mapload)
	. = ..()
	icon = 'icons/effects/effects.dmi'
	icon_state = "smoke"
	SSdungeons.fog_walls += src

/obj/effect/oneway/dungeon_fog/Destroy()
	SSdungeons.fog_walls -= src
	if(dungeon)
		dungeon.fog_walls -= src
		dungeon = null
	return ..()

/obj/effect/oneway/dungeon_fog/CanPass(atom/movable/mover, turf/target)
	if(!raised)
		return TRUE
	return ..()

/obj/effect/oneway/dungeon_fog/Crossed(atom/movable/AM, oldloc)
	. = ..()
	if(!raised || !isliving(AM))
		return
	var/mob/living/crosser = AM
	if(crosser.client)
		dungeon?.activate_boss_fight(crosser)

/obj/effect/oneway/dungeon_fog/proc/set_raised(new_raised)
	raised = new_raised
	invisibility = raised ? 0 : INVISIBILITY_MAXIMUM
	set_opacity(raised)

/obj/effect/dungeon_fight_trigger
	name = "boss fight trigger"
	icon = 'icons/effects/landmarks_static.dmi'
	icon_state = "x2"
	invisibility = INVISIBILITY_MAXIMUM
	anchored = TRUE

/obj/effect/dungeon_fight_trigger/Crossed(atom/movable/AM, oldloc)
	. = ..()
	if(!isliving(AM))
		return
	var/mob/living/crosser = AM
	if(!crosser.client || crosser.stat == DEAD)
		return
	var/datum/dungeon/dungeon = SSdungeons.get_dungeon_at(src)
	dungeon?.activate_boss_fight(crosser)

/obj/structure/lever/dungeon
	resistance_flags = INDESTRUCTIBLE
	var/datum/dungeon/dungeon
	/// Whether it will start the boss fight in a dungeon.
	var/starts_boss_fight = FALSE
	/// Whether it is needed to start a boss fight in a dungeon. All levers picked for the run must be activated for it.
	var/locks_boss_fight = FALSE
	/// Which part of the dungeon this lock lever is in, such as "west" or "east". Any text works, set it on the map.
	/// Levers with the same wing are not picked together unless there are too few wings to go around. Leave it empty to ignore this.
	var/wing
	var/lever_icon = "leverfloor"
	var/outline_color

/obj/structure/lever/dungeon/Initialize(mapload)
	. = ..()
	if(outline_color)
		add_filter(DUNGEON_LEVER_OUTLINE, 1, list("type" = "outline", "color" = outline_color, "size" = 1))
	if(starts_boss_fight)
		SSdungeons.boss_levers += src
	if(locks_boss_fight)
		SSdungeons.lock_levers += src

/obj/structure/lever/dungeon/Destroy()
	SSdungeons.boss_levers -= src
	SSdungeons.lock_levers -= src
	if(dungeon)
		dungeon.boss_levers -= src
		dungeon.lock_levers -= src
		dungeon = null
	return ..()

/obj/structure/lever/dungeon/examine(mob/user)
	. = ..()
	if(starts_boss_fight && dungeon?.is_boss_locked())
		. += span_warning("It won't move. [dungeon.get_lock_hint(src)]")

/obj/structure/lever/dungeon/toggle(mob/user)
	if(locks_boss_fight && toggled)
		to_chat(user, span_warning("[src] seems stuck."))
		return
	if(starts_boss_fight && dungeon)
		switch(dungeon.offer_challenge(user, src))
			if(DUNGEON_TRIGGER_BLOCKED)
				return
			if(DUNGEON_TRIGGER_CHALLENGED)
				flip()
				return
	return ..()

/obj/structure/lever/dungeon/flip()
	..()
	icon_state = "[lever_icon][toggled]"

/obj/structure/lever/dungeon/actuate(mob/user)
	..()
	if(!dungeon)
		return
	if(locks_boss_fight && toggled)
		dungeon.spring_lever_ambush(src, user)
	if(!starts_boss_fight)
		return
	dungeon.set_boss_gates_open(toggled)
	if(toggled)
		dungeon.activate_boss_fight(user)

/obj/structure/lever/dungeon/proc/reset_toggle()
	if(!toggled)
		return
	toggled = FALSE
	icon_state = initial(icon_state)
	for(var/obj/structure/attached as anything in redstone_attached)
		INVOKE_ASYNC(attached, TYPE_PROC_REF(/obj/structure, redstone_triggered))

/// Starts the boss fight.
/obj/structure/lever/dungeon/boss
	name = "great lever"
	desc = "It opens the way to the master of this place."
	starts_boss_fight = TRUE
	outline_color = DUNGEON_BOSS_LEVER_OUTLINE_COLOR

/obj/structure/lever/dungeon/boss/wall
	icon_state = "leverwall0"
	lever_icon = "leverwall"

/// A lever room is a room with a lever that gates the boss fight, and usually comes with extra guards and loot. This is that lever.
/obj/structure/lever/dungeon/lock
	name = "lesser lever"
	desc = "It likely frees a greater blocker elsewhere."
	locks_boss_fight = TRUE
	outline_color = DUNGEON_LOCK_LEVER_OUTLINE_COLOR

/obj/structure/lever/dungeon/lock/wall
	icon_state = "leverwall0"
	lever_icon = "leverwall"

/datum/dungeon/proc/is_boss_locked()
	if(state != DUNGEON_STATE_OCCUPIED || boss_fight_active)
		return FALSE
	for(var/obj/structure/lever/dungeon/lever as anything in lock_levers)
		if(!lever.toggled)
			return TRUE
	return FALSE

/datum/dungeon/proc/get_lock_hint(obj/structure/trigger)
	var/static/list/floor_names = list("FIRST FLOOR", "SECOND FLOOR", "THIRD FLOOR")
	var/bottom_z = layout_corner ? layout_corner.z : trigger.z
	var/list/directions_by_floor = list()
	for(var/obj/structure/lever/dungeon/lever as anything in lock_levers)
		if(lever.toggled)
			continue
		var/floor_name = lever.z < bottom_z ? "BASEMENT" : floor_names[min(lever.z - bottom_z + 1, length(floor_names))]
		var/x_offset = lever.x - trigger.x
		var/y_offset = lever.y - trigger.y
		var/direction
		if(abs(x_offset) >= abs(y_offset))
			direction = x_offset < 0 ? "WEST" : "EAST"
		else
			direction = y_offset < 0 ? "SOUTH" : "NORTH"
		if(!directions_by_floor[floor_name])
			directions_by_floor[floor_name] = list()
		directions_by_floor[floor_name] |= direction
	var/list/sounds = list()
	for(var/floor_name in directions_by_floor)
		sounds += "to the [english_list(directions_by_floor[floor_name])], from the [floor_name]"
	return "You hear creaking [english_list(sounds)]."

/obj/structure/winch/boss
	starts_boss_fight = TRUE

/obj/structure/bars/passage/boss
	boss_gate = TRUE
	max_integrity = DUNGEON_BOSS_BARS_INTEGRITY

/obj/structure/bars/passage/steel/boss
	boss_gate = TRUE
	max_integrity = DUNGEON_BOSS_BARS_INTEGRITY

/obj/structure/bars/passage/shutter/boss
	boss_gate = TRUE
	max_integrity = DUNGEON_BOSS_BARS_INTEGRITY

/obj/structure/gate/boss
	boss_gate = TRUE

/obj/structure/gate/bars/boss
	boss_gate = TRUE
