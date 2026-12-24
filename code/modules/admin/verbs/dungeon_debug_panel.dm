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

/datum/dungeon_debug_panel/ui_static_data(mob/user)
	var/list/factions = list()
	for(var/id in GLOB.quest_factions)
		var/datum/quest_faction/faction = GLOB.quest_factions[id]
		if(length(faction.mob_types))
			factions += id
	return list("factions" = sortList(factions))

/datum/dungeon_debug_panel/ui_data(mob/user)
	var/list/dungeons = list()
	for(var/datum/dungeon/dungeon as anything in SSdungeons.dungeons)
		var/mob/living/boss = dungeon.boss_ref?.resolve()
		dungeons += list(list(
			"ref" = REF(dungeon),
			"name" = dungeon.name,
			"state" = dungeon.state,
			"placed" = !!dungeon.boss_spawn,
			"active" = dungeon.active,
			"reoccupy_in" = dungeon.reoccupy_timer ? round(timeleft(dungeon.reoccupy_timer) / (1 SECONDS)) : null,
			"reoccupy_pending" = dungeon.reoccupy_pending,
			"occupant" = dungeon.occupant?.name_plural,
			"boss" = boss?.name,
			"boss_alive" = !!(boss && boss.stat != DEAD),
		))
	return list("dungeons" = dungeons)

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
		if("occupy")
			var/datum/quest_faction/faction = get_quest_faction(params["faction"])
			if(!length(faction?.mob_types))
				return TRUE
			dungeon.evict()
			if(!dungeon.occupy(faction))
				to_chat(usr, span_warning("[dungeon.name] could not be occupied by [faction.id] and is now empty."))
				return TRUE
			admin_log_fiscal("occupied dungeon [dungeon.name] with [faction.id]", "Dungeon Debug Occupy")
		if("slay")
			var/mob/living/boss = dungeon.boss_ref?.resolve()
			if(!boss || boss.stat == DEAD)
				return TRUE
			boss.death()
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
			dungeon.on_reoccupy_due()
			admin_log_fiscal("ended the reoccupy timer of dungeon [dungeon.name]", "Dungeon Debug Reoccupy")
	return TRUE
