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

/obj/structure/closet/crate/chest/dungeon_lockbox
	name = "trapped lockbox"
	icon_state = "chest1s"
	base_icon_state = "chest1s"
	locked = TRUE
	anchored = TRUE
	anchorable = FALSE
	max_integrity = DUNGEON_LOCKBOX_INTEGRITY
	lock_strength = DUNGEON_LOCKBOX_LOCK_STRENGTH
	var/loot_share = DUNGEON_LOCKBOX_LOOT_SHARE

/obj/structure/closet/crate/chest/dungeon_lockbox/gold
	icon_state = "chest1"
	base_icon_state = "chest1"
	lock_strength = DUNGEON_GOLD_LOCKBOX_LOCK_STRENGTH
	loot_share = DUNGEON_GOLD_LOCKBOX_LOOT_SHARE

/obj/structure/closet/crate/chest/dungeon_lockbox/chest
	name = "trapped chest"
	icon_state = "chest2s"
	base_icon_state = "chest2s"
	lock_strength = DUNGEON_TRAPPED_CHEST_LOCK_STRENGTH
	loot_share = DUNGEON_TRAPPED_CHEST_LOOT_SHARE

/obj/structure/closet/crate/chest/dungeon_lockbox/chest/gold
	icon_state = "chest2"
	base_icon_state = "chest2"
	lock_strength = DUNGEON_GOLD_TRAPPED_CHEST_LOCK_STRENGTH
	loot_share = DUNGEON_GOLD_TRAPPED_CHEST_LOOT_SHARE

/obj/structure/closet/crate/chest/dungeon_lockbox/obj_break(damage_flag)
	var/trap_sprung = locked && !obj_broken
	if(trap_sprung)
		for(var/obj/item/loot in contents)
			if(prob(DUNGEON_LOCKBOX_SMASH_LOSS))
				qdel(loot)
	. = ..()
	if(trap_sprung)
		var/turf/blast_turf = get_turf(src)
		explosion(src, light_impact_range = DUNGEON_LOCKBOX_BLAST_RANGE, flame_range = DUNGEON_LOCKBOX_FLAME_RANGE, adminlog = FALSE, smoke = TRUE, soundin = pick('sound/misc/explode/bottlebomb (1).ogg','sound/misc/explode/bottlebomb (2).ogg'))
		for(var/i in 1 to DUNGEON_LOCKBOX_SHARDS)
			var/obj/projectile/bullet/bombshard/shard = new(blast_turf)
			shard.fire(i * 360 / DUNGEON_LOCKBOX_SHARDS + rand(-10, 10))
