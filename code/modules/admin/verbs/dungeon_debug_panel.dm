GLOBAL_DATUM_INIT(dungeon_debug_panel, /datum/dungeon_debug_panel, new)

/client/proc/cmd_admin_dungeon_debug_panel()
	set category = "Debug"
	set name = "Dungeon Debug Panel"
	set desc = "Inspect dungeons and swap their occupants for testing."

	if(!check_rights(R_ADMIN|R_DEBUG))
		return
	GLOB.dungeon_debug_panel.ui_interact(usr)
	SSblackbox.record_feedback("tally", "admin_verb", 1, "Dungeon Debug Panel")

/datum/dungeon_debug_panel

/datum/dungeon_debug_panel/ui_state(mob/user)
	if(user.client && check_rights_for(user.client, R_ADMIN|R_DEBUG))
		return GLOB.always_state
	return GLOB.never_state

/datum/dungeon_debug_panel/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "DungeonDebugPanel", "Dungeon Debug Panel")
		ui.open()

/datum/dungeon_debug_panel/ui_data(mob/user)
	var/list/dungeons = list()
	var/list/room_type_names = list()
	for(var/type_path in GLOB.dungeon_room_types)
		var/datum/dungeon_room_type/listed_type = GLOB.dungeon_room_types[type_path]
		room_type_names += listed_type.name
	for(var/datum/dungeon/dungeon as anything in SSdungeons.dungeons)
		var/mob/living/boss = dungeon.boss_ref?.resolve()
		var/datum/dungeon_room_type/forced_type = dungeon.forced_room_type ? GLOB.dungeon_room_types[dungeon.forced_room_type] : null
		var/list/factions = list()
		for(var/i in 1 to length(dungeon.occupying_factions))
			factions += list(list(
				"value" = i,
				"displayText" = dungeon.get_occupation_name(dungeon.occupying_factions[i]),
			))
		var/list/rooms = list()
		for(var/obj/effect/landmark/dungeon_stash/spot as anything in dungeon.picked_lever_rooms + dungeon.picked_stash_rooms)
			var/datum/dungeon_room_type/room_type = dungeon.get_room_type(spot)
			rooms += list(list(
				"ref" = REF(spot),
				"lever" = (spot in dungeon.picked_lever_rooms),
				"type" = room_type.name,
				"location" = "[spot.x], [spot.y], [spot.z]",
			))
		dungeons += list(list(
			"ref" = REF(dungeon),
			"name" = dungeon.name,
			"state" = dungeon.state,
			"placed" = !!dungeon.boss_spawn,
			"instanced" = !!length(dungeon.layouts),
			"active" = dungeon.active,
			"reoccupy_in" = dungeon.reoccupy_timer ? round(timeleft(dungeon.reoccupy_timer) / (1 SECONDS)) : null,
			"reoccupy_pending" = dungeon.reoccupy_pending,
			"occupant" = dungeon.get_holder_name(),
			"garrison" = dungeon.garrison,
			"forced_garrison" = dungeon.forced_garrison,
			"factions" = factions,
			"rooms" = rooms,
			"forced_room_type" = forced_type?.name,
			"boss" = boss?.name,
			"boss_alive" = !!length(dungeon.living_bosses),
		))
	return list("dungeons" = dungeons, "room_types" = room_type_names)

/datum/dungeon_debug_panel/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	if(..())
		return TRUE
	var/datum/dungeon/dungeon = locate(params["ref"])
	if(!istype(dungeon) || !dungeon.boss_spawn)
		return TRUE
	switch(action)
		if("jump")
			var/atom/target = dungeon.boss_ref?.resolve() || dungeon.boss_spawn
			usr.forceMove(get_turf(target))
			admin_log_fiscal("jumped to dungeon [dungeon.name]", "Dungeon Debug Jump")
		if("jump_room")
			var/obj/effect/landmark/dungeon_stash/spot = locate(params["room"])
			if(!istype(spot) || !(spot in dungeon.stash_spots))
				return TRUE
			usr.forceMove(get_turf(spot))
			admin_log_fiscal("jumped to a room of dungeon [dungeon.name]", "Dungeon Debug Jump")
		if("occupy")
			var/index = params["index"]
			if(!isnum(index) || index < 1 || index > length(dungeon.occupying_factions))
				return TRUE
			var/entry = dungeon.occupying_factions[index]
			var/label = dungeon.get_occupation_name(entry)
			dungeon.evict()
			if(!dungeon.occupy(entry))
				to_chat(usr, span_warning("[dungeon.name] could not be occupied by [label] and is now empty."))
				return TRUE
			admin_log_fiscal("occupied dungeon [dungeon.name] with [label]", "Dungeon Debug Occupy")
		if("garrison")
			var/static/list/levels = list(DUNGEON_GARRISON_LIGHT, DUNGEON_GARRISON_NORMAL, DUNGEON_GARRISON_HEAVY)
			var/level = params["level"]
			if(!(level in levels))
				return TRUE
			dungeon.forced_garrison = level
			admin_log_fiscal("set the next threat level of dungeon [dungeon.name] to [level]", "Dungeon Debug Threat")
		if("room_type")
			var/forced_type
			for(var/type_path in GLOB.dungeon_room_types)
				var/datum/dungeon_room_type/room_type = GLOB.dungeon_room_types[type_path]
				if(room_type.name == params["name"])
					forced_type = type_path
			if(!forced_type)
				return TRUE
			dungeon.forced_room_type = forced_type
			admin_log_fiscal("forced the room type [params["name"]] for the next occupation of dungeon [dungeon.name]", "Dungeon Debug Room")
		if("slay")
			if(!length(dungeon.living_bosses))
				return TRUE
			for(var/datum/weakref/living_ref as anything in dungeon.living_bosses.Copy())
				var/mob/living/boss = living_ref.resolve()
				boss?.death()
			admin_log_fiscal("killed the boss of dungeon [dungeon.name]", "Dungeon Debug Slay")
		if("kill_all")
			var/list/targets = list()
			for(var/datum/weakref/spawned_ref as anything in dungeon.spawned_refs)
				targets += spawned_ref.resolve()
			for(var/datum/dungeon_mapped_mob/record as anything in dungeon.mapped_mobs)
				targets += record.mob_ref?.resolve()
			var/killed = 0
			for(var/mob/living/target in targets)
				if(target.stat != DEAD)
					target.death()
					killed++
			admin_log_fiscal("killed [killed] mobs in dungeon [dungeon.name]", "Dungeon Debug Kill All")
		if("reoccupy")
			if(dungeon.reoccupy_pending)
				return TRUE
			deltimer(dungeon.reoccupy_timer)
			dungeon.end_hold()
			dungeon.on_reoccupy_due()
			admin_log_fiscal("ended the reoccupy timer of dungeon [dungeon.name]", "Dungeon Debug Reoccupy")
		if("report")
			dungeon.file_report()
			admin_log_fiscal("filed a scout report for dungeon [dungeon.name]", "Dungeon Debug Report")
	return TRUE
