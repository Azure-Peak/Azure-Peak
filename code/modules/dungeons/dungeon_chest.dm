/obj/structure/closet/crate/chest/dungeon
	locked = TRUE
	keylock = FALSE
	anchored = TRUE
	anchorable = FALSE
	resistance_flags = INDESTRUCTIBLE
	var/datum/dungeon/dungeon
#ifdef SPACEMAN_DMM
	icon = 'icons/effects/dungeon_landmarks.dmi'
	icon_state = "chest"
#endif

/obj/structure/closet/crate/chest/dungeon/Initialize(mapload)
	. = ..()
	SSdungeons.dungeon_chests += src

/obj/structure/closet/crate/chest/dungeon/Destroy()
	SSdungeons.dungeon_chests -= src
	if(dungeon)
		dungeon.chests -= src
		dungeon = null
	return ..()

/obj/structure/closet/crate/chest/dungeon/can_open(mob/living/user)
	if(!locked)
		return ..()
	if(user)
		to_chat(user, span_warning("[src] will not open. Perhaps you must defeat the owner of this place?"))
	return FALSE

/obj/structure/closet/crate/chest/dungeon/trykeylock(obj/item/I, mob/user)
	can_open(user)

/obj/structure/closet/crate/chest/dungeon/trypicklock(obj/item/I, mob/user)
	can_open(user)

/obj/structure/closet/crate/chest/dungeon/take_contents()
	return

/obj/structure/closet/crate/chest/dungeon/proc/seal()
	dump_contents()
	close()
	locked = TRUE

/obj/structure/closet/crate/chest/dungeon/proc/unseal()
	locked = FALSE
