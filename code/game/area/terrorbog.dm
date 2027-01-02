/area/rogue/outdoors/bog
	name = "The Terrorbog"
	icon_state = "bog"
	warden_area = TRUE
	ambientsounds = AMB_BOGDAY
	ambientnight = AMB_BOGNIGHT
	spookysounds = SPOOKY_FROG
	spookynight = SPOOKY_GEN
	droning_sound = 'sound/music/area/bog.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	//Minotaurs too strong for the lazy amount of places this area covers
	ambush_factions = list()
	ambush_mobs = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/spider = 8,
		/mob/living/simple_animal/hostile/retaliate/rogue/ooze_blob = 5,
		/datum/npc_warband/bog_guard_deserters = 20,
		/datum/npc_warband/bog_guard_deserters/hard = 10,
		/datum/npc_warband/mirespiders_ambush = 14,
		/datum/npc_warband/mirespiders_crawlers = 5,
		/datum/npc_warband/mirespiders_aragn = 2,
		/datum/npc_warband/mirespiders_unfair = 1,
	)
	first_time_text = "THE TERRORBOG"
	converted_type = /area/rogue/indoors/shelter/bog
	threat_region = THREAT_REGION_TERRORBOG
	deathsight_message = "a wretched, fetid bog"
	detail_text = DETAIL_TEXT_TERRORBOG
	var/list/recent_intruders = list()
	area_sniff_message = "You smell peat."

/area/rogue/outdoors/bog/Entered(atom/movable/AM)
	..()
	if(!GLOB.active_hags.len)
		return

	var/mob/living/L = AM
	if(!istype(L) || !L.client || L.stat == DEAD)
		return

	if(L in GLOB.active_hags)
		return

	GLOB.bogged_players += L.real_name

	if(recent_intruders[L] && recent_intruders[L] > world.time)
		return

	recent_intruders[L] = world.time + 1 MINUTES
	for(var/mob/living/H in GLOB.active_hags)
		if(HAS_TRAIT(L, TRAIT_FEYBOUND) || HAS_TRAIT(L, TRAIT_FEYTOUCHED))
			to_chat(H, span_boldwarning("The roots of your sanctum shiver... we remember this one... [L.real_name] has stepped within [src.name]."))
		else
			to_chat(H, span_boldwarning("The roots of your sanctum shiver... a soul named [L.name] has stepped within [src.name]."))

/area/rogue/outdoors/bog/Exited(atom/movable/AM)
	. = ..()
	if(!GLOB.active_hags.len)
		return

	var/mob/living/L = AM
	if(!istype(L) || !L.client || L.stat == DEAD)
		return

	if(L in GLOB.active_hags)
		return

	GLOB.bogged_players -= L.real_name

/area/rogue/indoors/shelter/bog
	icon_state = "bog"
	droning_sound = 'sound/music/area/bog.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	deathsight_message = "a wretched, fetid bog"
	area_sniff_message = "You smell peat, but muted."

/area/rogue/outdoors/bog/north
	name = "Northern Terrorbog"

/area/rogue/outdoors/bog/south
	name = "Southern Terrorbog"
	loot_budget = LOOT_BUDGET_TERRORBOG_SOUTH

/area/rogue/indoors/shelter/bog/bogmanfort
	name = "Northern Fort"
	icon_state = "bog"
	droning_sound = 'sound/music/area/bog.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	deathsight_message = "a wretched, fetid bog"
	loot_budget = BOG_MAN_FORT_LOOSE_LOOT
	loot_pool_key = "bog_man_fort"
	ceiling_protected = TRUE
	dungeon_area = TRUE
	first_time_text = "NORTHERN FORT"
	threat_region = THREAT_REGION_TERRORBOG
	detail_text = DETAIL_TEXT_NORTHERN_FORT

/area/rogue/outdoors/mountains/bogmanfort
	name = "Northern Fort"
	icon_state = "bog"
	droning_sound = 'sound/music/area/bog.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	converted_type = /area/rogue/indoors/shelter/bog/bogmanfort
	area_sniff_message = "You smell peat."
	deathsight_message = "a wretched, fetid bog"
	loot_budget = BOG_MAN_FORT_LOOSE_LOOT
	loot_pool_key = "bog_man_fort"
	ceiling_protected = TRUE
	dungeon_area = TRUE
	first_time_text = "NORTHERN FORT"
	threat_region = THREAT_REGION_TERRORBOG
	detail_text = DETAIL_TEXT_NORTHERN_FORT

/area/rogue/indoors/shelter/bog/skeletonfort
	name = "Old Fort"
	icon_state = "bog"
	droning_sound = 'sound/music/area/bog.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	deathsight_message = "a wretched, fetid bog"
	loot_budget = SKELETON_FORT_LOOSE_LOOT
	loot_pool_key = "skeleton_fort"
	ceiling_protected = TRUE
	dungeon_area = TRUE
	first_time_text = "OLD FORT"
	threat_region = THREAT_REGION_TERRORBOG
	detail_text = DETAIL_TEXT_OLD_FORT

/area/rogue/outdoors/mountains/skeletonfort
	name = "Old Fort"
	icon_state = "bog"
	droning_sound = 'sound/music/area/bog.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	converted_type = /area/rogue/indoors/shelter/bog/skeletonfort
	area_sniff_message = "You smell peat."
	deathsight_message = "a wretched, fetid bog"
	loot_budget = SKELETON_FORT_LOOSE_LOOT
	loot_pool_key = "skeleton_fort"
	ceiling_protected = TRUE
	dungeon_area = TRUE
	first_time_text = "OLD FORT"
	threat_region = THREAT_REGION_TERRORBOG
	detail_text = DETAIL_TEXT_OLD_FORT

/area/rogue/indoors/shelter/bog_hag
	name = "Hag hut"
	icon_state = "bog"
	first_time_text = "A HUT BETWIXT THE ROOTS"
	droning_sound = 'sound/music/area/bog.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	deathsight_message = "a nasty wicked place deep betwixt the roots of the bog"
	var/list/recent_intruders = list()
	area_sniff_message = "You smell the fey."

/area/rogue/indoors/shelter/bog_hag/root_maze
	name = "The Deepest Roots"
	icon_state = "bog"
	first_time_text = "THE DEEPROOT"
//PILGRIM

/area/rogue/indoors/shelter/bog/grim
	icon_state = "bog"
	droning_sound = 'sound/music/area/grimbog.ogg'
	droning_sound_dusk = 'sound/music/area/grimdusk.ogg'
	droning_sound_night = 'sound/music/area/grimswamp.ogg'
	deathsight_message = "a shadowed shelter, hidden from the thick mist of rotgut swamp's humidity"

/area/rogue/outdoors/bog/north/grim
	name = "Northwest Rotgut"
	deathsight_message = "a wretched, fetid bog"
	droning_sound = 'sound/music/area/grimbog.ogg'
	droning_sound_dusk = 'sound/music/area/grimdusk.ogg'
	droning_sound_night = 'sound/music/area/grimswamp.ogg'
	deathsight_message = "a flowing tangle of roots and reeds, moderate with humidity"

/area/rogue/outdoors/bog/north/grim/ne
	name = "Northeast Rotgut"
	deathsight_message = "a wretched, fetid bog"
	droning_sound = 'sound/music/area/grimbog.ogg'
	droning_sound_dusk = 'sound/music/area/grimdusk.ogg'
	droning_sound_night = 'sound/music/area/grimswamp.ogg'
	deathsight_message = "a cliff-shadowed tangle of roots and reeds, thick with humidity"

/area/rogue/outdoors/bog/south/grim
	name = "Southwest Rotgut"
	droning_sound = 'sound/music/area/grimbog.ogg'
	droning_sound_dusk = 'sound/music/area/grimdusk.ogg'
	droning_sound_night = 'sound/music/area/grimswamp.ogg'
	loot_budget = LOOT_BUDGET_GRIMBOG_SOUTH
	deathsight_message = "a thick, deep wood of roots and reeds, dense with overbearing humidity"

/area/rogue/outdoors/bog/south/grim/se
	name = "Southeast Rotgut"
	droning_sound = 'sound/music/area/grimbog.ogg'
	droning_sound_dusk = 'sound/music/area/grimdusk.ogg'
	droning_sound_night = 'sound/music/area/grimswamp.ogg'
	loot_budget = LOOT_BUDGET_GRIMBOG_SOUTHEAST
	deathsight_message = "an utter forest of roots and reeds, the air completely saturated with thick humidity"

/area/rogue/indoors/shelter/bog/skeletonfort/grim
	icon_state = "bog"
	droning_sound = 'sound/music/area/grimbog.ogg'
	droning_sound_dusk = 'sound/music/area/grimdusk.ogg'
	droning_sound_night = 'sound/music/area/grimswamp.ogg'
	deathsight_message = "an overgrown fort, hidden from outsider eyes by thick vines and mist"
	loot_budget = LOOT_BUDGET_GRIMSKELLYFORT

//PILGRIM END

/area/rogue/indoors/shelter/bog_hag/Entered(atom/movable/AM)
	..()
	if(!GLOB.active_hags.len)
		return

	var/mob/living/L = AM
	if(!istype(L) || !L.client || L.stat == DEAD)
		return

	if(L in GLOB.active_hags)
		return

	GLOB.bogged_players += L.real_name

	if(recent_intruders[L] && recent_intruders[L] > world.time)
		return

	recent_intruders[L] = world.time + 1 MINUTES
	for(var/mob/living/H in GLOB.active_hags)
		to_chat(H, span_boldwarning("The roots of your sanctum shiver... a soul has stepped within [src.name]."))

/area/rogue/indoors/shelter/bog_hag/Exited(atom/movable/AM)
	. = ..()
	if(!GLOB.active_hags.len)
		return

	var/mob/living/L = AM
	if(!istype(L) || !L.client || L.stat == DEAD)
		return

	if(L in GLOB.active_hags)
		return

	GLOB.bogged_players -= L.real_name
