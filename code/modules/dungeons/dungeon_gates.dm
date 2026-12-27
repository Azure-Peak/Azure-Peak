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

/obj/effect/dungeon_fight_trigger
	name = "boss fight trigger"
	icon = 'icons/effects/mapping_helpers.dmi'
	icon_state = "field_dir"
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

/obj/structure/lever/boss
	starts_boss_fight = TRUE

/obj/structure/lever/wall/boss
	starts_boss_fight = TRUE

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
