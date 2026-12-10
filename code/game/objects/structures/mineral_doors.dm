//NOT using the existing /obj/machinery/door type, since that has some complications on its own, mainly based on its
//machineryness

#define LOCK_BELT 1
#define LOCK_HAND 2
#define LOCK_PICKED 0
#define JAM_TIER_BROKENKEY 1
#define JAM_TIER_PUDDY 2

/obj/structure/mineral_door
	name = "metal door"
	desc = "It opens and closes."
	density = TRUE
	anchored = TRUE
	opacity = TRUE
	layer = CLOSED_DOOR_LAYER

	icon = 'icons/roguetown/misc/doors.dmi'
	icon_state = "metal"
	max_integrity = 1000
	integrity_failure = 0.5
	CanAtmosPass = ATMOS_PASS_DENSITY

	var/ridethrough = FALSE

	var/door_opened = FALSE //if it's open or not.
	var/isSwitchingStates = FALSE //don't try to change stats if we're already opening

	var/close_delay = -1 //-1 if does not auto close.
	var/openSound = 'sound/blank.ogg'
	var/closeSound = 'sound/blank.ogg'

	var/sheetAmount = 7 //how much we drop when deconstructed

	var/windowed = FALSE
	var/base_state = null

	var/locked = FALSE
	var/lockdifficulty = 1 // THIS SHOULD BE A # BETWEEN 1-2. VALUES ABOVE 2 WILL BE NIGH UNPICKABLE EVEN W/ LEGENDARY SKILL.
	var/last_bump = null
	var/brokenstate = 0
	var/keylock = FALSE
	var/lockhash = 0
	var/lockid = null
	var/lockbroken = 0
	var/locksound = 'sound/foley/doors/woodlock.ogg'
	var/unlocksound = 'sound/foley/doors/woodlock.ogg'
	var/rattlesound = 'sound/foley/doors/lockrattle.ogg'
	var/masterkey = TRUE //if masterkey can open this regardless
	var/kickthresh = 15
	var/swing_closed = TRUE
	var/lock_strength = 100
	var/repairable = FALSE
	var/repair_state = 0
	var/obj/item/repair_cost_first = null
	var/obj/item/repair_cost_second = null
	var/repair_skill = null
	damage_deflection = 10
	var/mob/last_bumper = null
	var/smashable = FALSE
	/// Whether to grant a resident_key
	var/grant_resident_key = FALSE
	var/resident_key_amount = 1
	var/require_noble_trait = FALSE
	var/require_wretch_trait = FALSE
	/// The type of a key the resident will get
	var/resident_key_type
	/// The required role of the resident
	var/resident_role
	/// The requied advclass of the resident
	var/list/resident_advclass
	//a door name a skilled artisan can make
	var/doorname = null
	var/jammed = FALSE

/obj/structure/mineral_door/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Right-clicking the door with a key, whether alone or on a keyring, will attempt to lock it.")
	. += span_info("Left-clicking the door with a key, whether alone or on a keyring, will attempt to unlock it.")
	. += span_info("Kicking an unlocked door will open or close it.")
	. += span_info("Kicking a locked door has a small chance to force it open, which slightly scales with your character's Strength.")
	. += span_info("Alternatively, doors can be bypassed by destroying them. Axes and bombs of blastpowder are the most effective choices; be mindful that such destruction can be heard from afar, however.")
	. += span_info("Lockpicks offer a quieter alternative to bypassing doors, but can still be heard by anyone within viewing range, regardless of whatever level they're on.")

/obj/structure/mineral_door/onkick(mob/user)
	if(isSwitchingStates)
		return
	if(brokenstate)
		return
	if(door_opened)
		playsound(src, 'sound/combat/hits/onwood/woodimpact (1).ogg', 100)
		user.visible_message(span_warning("[user] kicks [src] shut!"), \
			span_notice("I kick [src] shut!"))
		force_closed()
	else
		if(locked)
			if(isliving(user))
				var/mob/living/L = user
				if(L.STASTR >= initial(kickthresh))
					kickthresh--
				if((prob(L.STASTR * 0.5) || kickthresh == 0) && (L.STASTR >= initial(kickthresh)))
					playsound(src, 'sound/combat/hits/onwood/woodimpact (1).ogg', 100)
					user.visible_message(span_warning("[user] kicks open [src]!"), \
						span_notice("I kick open [src]!"))
					locked = 0
					force_open()
				else
					playsound(src, 'sound/combat/hits/onwood/woodimpact (1).ogg', 100)
					user.visible_message(span_warning("[user] kicks [src]!"), \
						span_notice("I kick [src]!"))
			//try to kick open, destroy lock
		else
			playsound(src, 'sound/combat/hits/onwood/woodimpact (1).ogg', 100)
			user.visible_message(span_warning("[user] kicks open [src]!"), \
				span_notice("I kick open [src]!"))
			force_open()

/obj/structure/mineral_door/proc/force_open()
	isSwitchingStates = TRUE
	if(!windowed)
		set_opacity(FALSE)
	density = FALSE
	door_opened = TRUE
	layer = OPEN_DOOR_LAYER
	air_update_turf(1)
	update_icon()
	isSwitchingStates = FALSE
	alert_ai_visibility_change(src)

	if(close_delay != -1)
		addtimer(CALLBACK(src, PROC_REF(Close)), close_delay)

/obj/structure/mineral_door/proc/force_closed()
	isSwitchingStates = TRUE
	if(!windowed)
		set_opacity(TRUE)
	density = TRUE
	door_opened = FALSE
	layer = CLOSED_DOOR_LAYER
	air_update_turf(1)
	update_icon()
	isSwitchingStates = FALSE

/obj/structure/mineral_door/Initialize(mapload)
	. = ..()
	if(!base_state)
		base_state = icon_state
	air_update_turf(TRUE)
	if(grant_resident_key && !lockid)
		lockid = "random_lock_id_[rand(1,9999999)]" // I know, not foolproof
	if(lockhash)
		GLOB.lockhashes += lockhash
	else if(keylock)
		if(lockid)
			if(GLOB.lockids[lockid])
				lockhash = GLOB.lockids[lockid]
			else
				lockhash = rand(1000,9999)
				while(lockhash in GLOB.lockhashes)
					lockhash = rand(1000,9999)
				GLOB.lockhashes += lockhash
				GLOB.lockids[lockid] = lockhash
		else
			lockhash = rand(1000,9999)
			while(lockhash in GLOB.lockhashes)
				lockhash = rand(1000,9999)
			GLOB.lockhashes += lockhash

/obj/structure/mineral_door/proc/try_award_resident_key(mob/user)
	if(!grant_resident_key)
		return FALSE
	if(!lockid)
		return FALSE
	if(!ishuman(user))
		return FALSE
	if(require_noble_trait && !HAS_TRAIT(user, TRAIT_NOBLE))
		to_chat(user, span_boldnotice("Only those of noble blood can inherit this house."))
		return FALSE
	if(require_wretch_trait && !HAS_TRAIT(user, TRAIT_ZURCH))
		to_chat(user, span_boldnotice("Only a lowlyfe can inherit this house."))
		return FALSE
	var/mob/living/carbon/human/human = user
	if(human.received_resident_key)
		return FALSE
	if(resident_role)
		var/datum/job/job = SSjob.name_occupations[human.job]
		if(job.type != resident_role)
			if(!HAS_TRAIT(human, TRAIT_RESIDENT))
				to_chat(user, span_boldnotice("Only town residents can claim this house."))
				return FALSE
	if(resident_advclass)
		var/datum/advclass/advclass = human.get_advclass_datum()
		if(!advclass)
			return FALSE
		if(!(advclass.type in resident_advclass))
			return FALSE
	var/alert = alert(user, "Is this my home?", "Home", "Yes", "No")
	if(alert != "Yes")
		return
	if(!grant_resident_key)
		return
	var/spare_key = alert(user, "Have I got a spare key?", "Home", "Yes", "No")
	if(!grant_resident_key)
		return
	if(spare_key == "Yes")
		resident_key_amount = 2
	else
		resident_key_amount = 1
	for(var/i in 1 to resident_key_amount)
		var/obj/item/roguekey/key
		if(resident_key_type)
			key = new resident_key_type(get_turf(human))
		else
			key = new /obj/item/roguekey(get_turf(human))
		key.lockid = lockid
		key.lockhash = lockhash
		human.put_in_hands(key)
	human.received_resident_key = TRUE
	grant_resident_key = FALSE
	if(resident_key_amount > 1)
		to_chat(human, span_notice("They're just where I left them..."))
	else
		to_chat(human, span_notice("It's just where I left it..."))

	var/is_adventurer = (SSjob.name_occupations[human.job]?.type == /datum/job/roguetown/adventurer)
	if(user.mind && ((user.mind.has_antag_datum(/datum/antagonist)||is_adventurer)))
		name = "[user.real_name] the Adventurer's house"
	else
		name = "[user.real_name] the [human.advjob ? human.advjob : human.job]'s house"

	return TRUE

/obj/structure/mineral_door/Move()
	var/turf/T = loc
	. = ..()
	move_update_air(T)

/obj/structure/mineral_door/Bumped(atom/movable/AM)
	..()
	if(door_opened)
		return
	if(world.time < last_bump+20)
		return
	last_bump = world.time
	if(ismob(AM))
		var/mob/user = AM
		if(HAS_TRAIT(user, TRAIT_BASHDOORS))
			if(locked)
				user.visible_message(span_warning("[user] bashes into [src]!"))
				take_damage(200, "brute", "blunt", 1)
			else
				playsound(src, 'sound/combat/hits/onwood/woodimpact (1).ogg', 100)
				force_open()
				user.visible_message(span_warning("[user] smashes through [src]!"))
			return
		if(locked)
			if(istype(user.get_active_held_item(), /obj/item/roguekey) || istype(user.get_active_held_item(), /obj/item/storage/keyring))
				src.attackby(user.get_active_held_item(), user, TRUE)
				return
			to_chat(user, span_notice("It's locked."))
			door_rattle()
			return
		if(TryToSwitchState(user))
			if(swing_closed)
				if(user.m_intent == MOVE_INTENT_SNEAK)
					addtimer(CALLBACK(src, PROC_REF(Close), TRUE), 25)
				else
					addtimer(CALLBACK(src, PROC_REF(Close), FALSE), 25)


/obj/structure/mineral_door/attack_hand(mob/user)
	. = ..()
	if(.)
		return
	if(brokenstate)
		return
	if(isSwitchingStates)
		return
	if(try_award_resident_key(user))
		return
	if(locked)
		if(isliving(user))
			var/mob/living/L = user
			if(L.m_intent == MOVE_INTENT_SNEAK)
				to_chat(user, span_warning("This door is locked."))
				return
		if(world.time >= last_bump+20)
			last_bump = world.time
			playsound(src, 'sound/foley/doors/knocking.ogg', 100)
			user.visible_message(span_warning("[user] knocks on [src]."), \
				span_notice("I knock on [src]."))
		return
	return TryToSwitchState(user)

/obj/structure/mineral_door/CanPass(atom/movable/mover, turf/target)
	if(istype(mover, /obj/effect/beam))
		return !opacity
	return !density

/obj/structure/mineral_door/CanAStarPass(ID, to_dir, datum/caller)
	. = ..()
	if(.) // we can already go through it
		return TRUE
	if(!anchored)
		return FALSE
	if(HAS_TRAIT(caller, TRAIT_BASHDOORS))
		return TRUE // bash into it!
	// it's openable
	return (ishuman(caller) || HAS_TRAIT(caller, TRAIT_HALTERED)) && !locked // only humantype mobs can open doors, as funny as it'd be for a volf to walk in on you ERPing

/obj/structure/mineral_door/proc/TryToSwitchState(mob/living/user)
	if(!isliving(user) || isSwitchingStates || !anchored)
		return FALSE
	if(ishuman(user))
		var/mob/living/carbon/human/human_user = user
		// must have a client or be trying to pass through the door
		if(!human_user.client && !human_user.ai_controller)
			return FALSE
		if(human_user.handcuffed)
			return FALSE
	else if(!user.client && !HAS_TRAIT(user, TRAIT_HALTERED)) // simplemobs aren't allowed to pathfind through doors, currently
		return FALSE
	SwitchState(user.m_intent == MOVE_INTENT_SNEAK) // silent when sneaking
	return TRUE

/obj/structure/mineral_door/proc/SwitchState(silent = FALSE)
	if(door_opened)
		Close(silent)
	else
		Open(silent)

/obj/structure/mineral_door/proc/Open(silent = FALSE)
	isSwitchingStates = TRUE
	if(!silent)
		playsound(src, openSound, 100)
	if(!windowed)
		set_opacity(FALSE)
	flick("[base_state]opening",src)
	sleep(2)
	density = FALSE
	door_opened = TRUE
	layer = OPEN_DOOR_LAYER
	air_update_turf(1)
	update_icon()
	isSwitchingStates = FALSE
	alert_ai_visibility_change(src)

	if(close_delay != -1)
		addtimer(CALLBACK(src, PROC_REF(Close)), close_delay)

/obj/structure/mineral_door/proc/Close(silent = FALSE, autobump = FALSE)
	if(isSwitchingStates || !door_opened)
		return
	var/turf/T = get_turf(src)
	for(var/mob/living/L in T)
		return
	isSwitchingStates = TRUE
	if(!silent)
		playsound(src, closeSound, 100)
	flick("[base_state]closing",src)
	sleep(2)
	density = TRUE
	if(!windowed)
		set_opacity(TRUE)
	door_opened = FALSE
	layer = initial(layer)
	air_update_turf(1)
	update_icon()
	isSwitchingStates = FALSE
	if(autobump && src.Adjacent(last_bumper))
		if(istype(last_bumper.get_active_held_item(), /obj/item/roguekey) || istype(last_bumper.get_active_held_item(), /obj/item/storage/keyring))
			src.attack_right(last_bumper)
	last_bumper = null

/obj/structure/mineral_door/update_icon()
	icon_state = "[base_state][door_opened ? "open":""]"

/obj/structure/mineral_door/examine(mob/user)
	. = ..()
	if(repairable)
		var/obj/cast_repair_cost_first = repair_cost_first
		var/obj/cast_repair_cost_second = repair_cost_second
		if((repair_state == 0) && (obj_integrity < max_integrity))
			. += span_notice("A [initial(cast_repair_cost_first.name)] can be used to repair it.")
			if(brokenstate)
				. += span_notice("An additional [initial(cast_repair_cost_second.name)] is needed to finish repairs.")
		if(repair_state == 1)
			. += span_notice("An additional [initial(cast_repair_cost_second.name)] is needed to finish repairs.")



/obj/structure/mineral_door/proc/door_rattle()
	playsound(src, rattlesound, 100)
	var/oldx = pixel_x
	animate(src, pixel_x = oldx+1, time = 0.5)
	animate(pixel_x = oldx-1, time = 0.5)
	animate(pixel_x = oldx, time = 0.5)

/obj/structure/mineral_door/attackby(obj/item/I, mob/user, autobump = FALSE)
	user.changeNext_move(CLICK_CD_FAST)

	if(jammed)
		process_jam(user, I)
		return

	if(istype(I, /obj/item/waxputty))
		attempt_jam(user, I)
		return

	if(istype(I, /obj/item/roguekey) || istype(I, /obj/item/storage/keyring))
		if(!locked)
			TryToSwitchState(user) //try to open/close
			return
		if(autobump == TRUE) //Attackby passes UI coordinate onclick stuff, so forcing check to TRUE
			trykeylock(I, user, autobump)
			return
		else
			trykeylock(I, user)
			return
	if(istype(I, /obj/item/lockpick))
		trypicklock(I, user)
	if(istype(I, /obj/item/melee/touch_attack/lesserknock))
		trypicklock(I, user)
	if(istype(I,/obj/item/lockpickring))
		var/obj/item/lockpickring/pickring = I
		if(pickring.picks.len)
			pickring.removefromring(user)
			to_chat(user, span_warning("You clumsily drop a lockpick off the ring as you try to pick the lock with it."))
		return
	else
		if(repairable && (user.get_skill_level(repair_skill) > 0) && ((istype(I, repair_cost_first)) || (istype(I, repair_cost_second)))) // At least 1 skill level needed
			repairdoor(I,user)
		else if(user.used_intent.type == /datum/intent/chisel )
			if (user.get_skill_level(repair_skill) <= 3)
				to_chat(user, span_warning("I need more skill to carve a name into this door."))
				return
			playsound(user, 'sound/misc/wood_saw.ogg', 100, TRUE)
			user.visible_message("<span class='info'>[user] Carves a name into the door.</span>")
			if(do_after(user, 10))
				doorname = sanitize(input(user, "What name would you like to carve into the door?"))
				if (doorname)
					name = doorname + "(door)"
					desc = "a door with a name carved into it"
				else
					name = "door"
					desc = "a door with a carving scratched out"
				playsound(user, 'sound/misc/wood_saw.ogg', 100, TRUE)
			return
		else if(istype(I, /obj/item/rogueweapon/chisel/assembly))
			to_chat(user, span_warning("You must use both hands to rename doors."))
		else
			return ..()

/obj/structure/mineral_door/proc/attempt_jam(mob/living/user, obj/item/I)
	if(lockhash && jammed < JAM_TIER_PUDDY)
		if(do_after(user, 2.5 SECONDS, TRUE))
			visible_message(span_alert("[user] stuffs \the [I] into the keyhole, jamming it!"))
			playsound(src, 'sound/effects/wax_jam.ogg', 100, TRUE)
			jam(JAM_TIER_PUDDY)
			qdel(I)
			return

/obj/structure/mineral_door/proc/process_jam(mob/living/user, obj/item/I)
	if(jammed)
		var/cyclecount = (jammed == JAM_TIER_BROKENKEY) ? 10 : 100
		if(user.used_intent.item_d_type == "stab")
			visible_message(span_warning("[user] pries and prods with [I]'s pointy tip, trying to clear the jam..."))
			playsound(src,'sound/effects/jam_clear_start.ogg', 100, TRUE)
			for(var/i in 1 to cyclecount)
				if(do_after(user, 0.9 SECONDS))
					if(jammed)
						if(prob(i))
							to_chat(user, span_info("Jam cleared."))
							unjam()
							break
				if(i == cyclecount)
					to_chat(user, span_info("Jam cleared."))
					unjam()
		if(istype(I, /obj/item/roguekey))
			var/obj/item/roguekey/K = I
			if(K.lockhash == lockhash)
				visible_message(span_warning("[user] stuffs the correct key into the jammed keyhole, trying to push through the jam..."))
				playsound(src,'sound/effects/jam_clear_start.ogg', 100, TRUE)
				if(jammed == JAM_TIER_BROKENKEY)
					if(do_after(user, 3 SECONDS))
						to_chat(user, span_info("Jam cleared."))
						unjam()
				else
					for(var/i in 1 to cyclecount)
						if(do_after(user, 0.9 SECONDS))
							if(jammed)
								if(prob(i))
									to_chat(user, span_info("Jam cleared."))
									unjam()
									break
						if(i == cyclecount)
							to_chat(user, span_info("Jam cleared."))
							unjam()

/obj/structure/mineral_door/attacked_by(obj/item/I, mob/living/user)
	var/turf/T = get_turf(src)
	..()
	if(obj_broken || obj_destroyed)
		if(!T)
			return
		var/obj/effect/track/structure/new_track = SStracks.get_track(/obj/effect/track/structure, T)
		if(new_track)
			new_track.handle_creation(user)
		if(user?.ckey)
			message_admins("[user.real_name] [obj_destroyed ? "destroyed" : "broke"] [src.name] at X:[src.x] Y:[src.y] Z:[src.z] in area: [get_area(src)] [ADMIN_JMP(src)]")
			log_admin("[user.real_name] [obj_destroyed ? "destroyed" : "broke"] [src.name] at X:[src.x] Y:[src.y] Z:[src.z] in area: [get_area(src)]")

/obj/structure/mineral_door/proc/repairdoor(obj/item/I, mob/user)
	if(brokenstate)
		switch(repair_state)
			if(0)
				if(istype(I, repair_cost_first))
					user.visible_message(span_notice("[user] starts repairing [src]."), \
					span_notice("I start repairing [src]."))
					playsound(user, 'sound/misc/wood_saw.ogg', 100, TRUE)
					if(do_after(user, (300 / user.get_skill_level(repair_skill)), target = src)) // 1 skill = 30 secs, 2 skill = 15 secs etc.
						qdel(I)
						playsound(user, 'sound/misc/wood_saw.ogg', 100, TRUE)
						repair_state = 1
						var/obj/cast_repair_cost_second = repair_cost_second
						to_chat(user, span_notice("An additional [initial(cast_repair_cost_second.name)] is needed to finish the job."))
			if(1)
				if(istype(I, repair_cost_second))
					user.visible_message(span_notice("[user] starts repairing [src]."), \
					span_notice("I start repairing [src]."))
					playsound(user, 'sound/misc/wood_saw.ogg', 100, TRUE)
					if(do_after(user, (300 / user.get_skill_level(repair_skill)), target = src)) // 1 skill = 30 secs, 2 skill = 15 secs etc.
						qdel(I)
						playsound(user, 'sound/misc/wood_saw.ogg', 100, TRUE)
						icon_state = "[base_state]"
						density = TRUE
						set_opacity(TRUE)
						brokenstate = FALSE
						obj_broken = FALSE
						obj_integrity = max_integrity
						repair_state = 0
						user.visible_message(span_notice("[user] repaired [src]."), \
						span_notice("I repaired [src]."))
	else
		if(obj_integrity < max_integrity && istype(I, repair_cost_first))
			to_chat(user, span_warning("[obj_integrity]"))
			user.visible_message(span_notice("[user] starts repairing [src]."), \
			span_notice("I start repairing [src]."))
			playsound(user, 'sound/misc/wood_saw.ogg', 100, TRUE)
			if(do_after(user, (300 / user.get_skill_level(repair_skill)), target = src)) // 1 skill = 30 secs, 2 skill = 15 secs etc.
				qdel(I)
				playsound(user, 'sound/misc/wood_saw.ogg', 100, TRUE)
				obj_integrity = obj_integrity + (max_integrity/2)
				if(obj_integrity > max_integrity)
					obj_integrity = max_integrity
				user.visible_message(span_notice("[user] repaired [src]."), \
				span_notice("I repaired [src]."))

/obj/structure/mineral_door/proc/jam(tier)
	if(tier > jammed)
		jammed = tier

/obj/structure/mineral_door/proc/unjam()
	playsound(src, 'sound/effects/jam_cleared.ogg', 100, TRUE)
	jammed = FALSE

/obj/structure/mineral_door/proc/trykeylock(obj/item/I, mob/user, autobump = FALSE, circumstance)
	if(door_opened || isSwitchingStates)
		return
	if(!keylock)
		return
	if(lockbroken)
		to_chat(user, span_warning("The lock to this door is broken."))
	user.changeNext_move(CLICK_CD_INTENTCAP)

	if(jammed)
		to_chat(user, span_notice("The keyhole has something stuck inside it. The exact key or something sharp could scrape it out."))
		door_rattle()
		return

	if(istype(I,/obj/item/storage/keyring))
		var/obj/item/storage/keyring/R = I
		if(!R.contents.len)
			return
		var/list/keysy = shuffle(R.contents.Copy())
		for(var/obj/item/roguekey/K in keysy)
			if(user.cmode)
				if(!do_after(user, 10, TRUE, src))
					break
			if(K.lockhash == lockhash)
				lock_toggle(user, circumstance)
				if(!K.on_use())
					jam(JAM_TIER_BROKENKEY)
				if(autobump && !locked)
					src.Open()
					addtimer(CALLBACK(src, PROC_REF(Close), FALSE, TRUE), 25)
					src.last_bumper = user
				return
			else
				if(user.cmode)
					door_rattle()
		to_chat(user, span_warning("None of the keys on my keyring go to this door."))
		door_rattle()
		return
	else
		var/obj/item/roguekey/K = I
		if(K.lockhash == lockhash || istype(K, /obj/item/roguekey/lord) || istype(K, /obj/item/roguekey/skeleton)) //master key cares not for lockhashes
			lock_toggle(user, LOCK_HAND, !(istype(K, /obj/item/roguekey/waxkey)))
			if(!K.on_use())
				jam(JAM_TIER_BROKENKEY)
			if(autobump)
				src.Open()
				addtimer(CALLBACK(src, PROC_REF(Close), FALSE, TRUE), 25)
				src.last_bumper = user
			return
		else
			to_chat(user, span_warning("This is not the correct key that goes to this door."))
			door_rattle()
		return

/obj/structure/mineral_door/proc/trypicklock(obj/item/I, mob/user)
	if(door_opened || isSwitchingStates)
		to_chat(user, "<span class='warning'>This cannot be picked while it is open.</span>")
		return
	if(!keylock)
		return
	if(lockbroken)
		to_chat(user, "<span class='warning'>The lock to this door is broken.</span>")
		user.changeNext_move(CLICK_CD_INTENTCAP)
	else
		var/lockprogress = 0
		var/locktreshold = lock_strength

		var/obj/item/lockpick/P = I
		var/mob/living/L = user

		var/pickskill = user.get_skill_level(/datum/skill/misc/lockpicking)
		var/perbonus = L.STAPER/5
		var/picktime = 70
		var/pickchance = 35
		var/moveup = 10

		var/silentpick = HAS_TRAIT(user, TRAIT_SILENT_LOCKPICK)
		var/gildedeyes = HAS_TRAIT(user, TRAIT_GILDED_SIGHT)

		picktime -= (pickskill * 10)
		picktime = clamp(picktime, 10, 70)

		moveup += (pickskill * 3)
		moveup = clamp(moveup, 10, 30)

		pickchance += pickskill * 10
		pickchance += perbonus
		pickchance *= P.picklvl
		pickchance = clamp(pickchance, 1, 95)

		if (lockdifficulty > 1) //each time the difficulty goes up, the harder the lock
			picktime = picktime+(10*lockdifficulty)//add a flat 10 per level
			pickchance = pickchance/(lockdifficulty*0.75)//reduce the chance by .75 per level

		if(lockdifficulty > 2 && P.picklvl < 1) //disallowing lesser knock and poor locks from being used
			to_chat(user, "<span class='warning'>my lockpick is too poor to handle this lock</span>")
			playsound(loc, 'sound/items/pickbad.ogg', 40, TRUE)
			I.take_damage(1, BRUTE, "blunt")
			to_chat(user, "<span class='warning'>Clack.</span>")
			return

		if(gildedeyes)
			picktime = clamp(picktime, 10, 15)

		if(ishuman(user))
			var/mob/living/carbon/human/H = user
			message_admins("[H.real_name]([key_name(user)]) is attempting to lockpick [src.name] at X:[src.x] Y:[src.y] Z:[src.z] in area: [get_area(src)] [ADMIN_JMP(src)]")
			log_admin("[H.real_name]([key_name(user)]) is attempting to lockpick [src.name] at X:[src.x] Y:[src.y] Z:[src.z] in area: [get_area(src)]")

		while(!QDELETED(I) &&(lockprogress < locktreshold))
			if(!do_after(user, picktime, target = src))
				break
			if(prob(pickchance))
				lockprogress += moveup
				if(silentpick)
					playsound(src.loc, pick('sound/items/pickgood1.ogg','sound/items/pickgood2.ogg'), 2, TRUE)
				else
					playsound(src.loc, pick('sound/items/pickgood1.ogg','sound/items/pickgood2.ogg'), 5, TRUE)
				to_chat(user, "<span class='warning'>Click...</span>")
				if(L.mind)
					add_sleep_experience(L, /datum/skill/misc/lockpicking, L.STAINT/2)
				if(lockprogress >= locktreshold)
					to_chat(user, "<span class='deadsay'>The locking mechanism gives.</span>")
					if(ishuman(user))
						var/mob/living/carbon/human/H = user
						message_admins("[H.real_name]([key_name(user)]) successfully lockpicked [src.name] & [locked ? "unlocked" : "locked"] it at X:[src.x] Y:[src.y] Z:[src.z] in area: [get_area(src)] [ADMIN_JMP(src)]")
						log_admin("[H.real_name]([key_name(user)]) successfully lockpicked [src.name] at X:[src.x] Y:[src.y] Z:[src.z] in area: [get_area(src)]")
						record_featured_stat(FEATURED_STATS_CRIMINALS, user)
						record_round_statistic(STATS_LOCKS_PICKED)
						var/obj/effect/track/structure/new_track = SStracks.get_track(/obj/effect/track/structure, get_turf(src))
						new_track.handle_creation(user)
					lock_toggle(user, LOCK_PICKED)
					break
				else
					continue
			else
				if(silentpick)
					playsound(loc, 'sound/items/pickbad.ogg', 2, TRUE)
				else
					playsound(loc, 'sound/items/pickbad.ogg', 40, TRUE)
				I.take_damage(1, BRUTE, "blunt")
				to_chat(user, "<span class='warning'>Clack.</span>")
				add_sleep_experience(L, /datum/skill/misc/lockpicking, L.STAINT/4)
				continue
		return

/obj/structure/mineral_door/attack_right(mob/user)
	user.changeNext_move(CLICK_CD_FAST)

	// Special handling for deadbolt and shutter doors - preserve their custom behavior
	if(istype(src, /obj/structure/mineral_door/wood/deadbolt) || istype(src, /obj/structure/mineral_door/wood/deadbolt/shutter))
		return ..()

	// Check if user has a key in hand or belt slots
	var/obj/item/key_item = find_key_for_door(user)

	// Incredibly annoying that this seems to be necessary to account for rclicking the door with a keyring / empty hand with a key ring in inactive hand.
	var/direct_interaction = FALSE // We are doing it directly -- via key or keyring, accounting for empty-hand rclicks with item in inactive hand.
	if(key_item)
		var/active_hand = user.get_active_held_item()
		var/inactive_hand = user.get_inactive_held_item()
		if(istype(active_hand, /obj/item/roguekey) || istype(active_hand, /obj/item/storage/keyring))
			direct_interaction = TRUE
		if(!direct_interaction)
			if(istype(inactive_hand, /obj/item/roguekey) || istype(inactive_hand, /obj/item/storage/keyring))
				direct_interaction = TRUE
		if(direct_interaction)
			user.changeNext_move(CLICK_CD_RANGE)
	if(key_item)
		trykeylock(key_item, user, autobump = FALSE, circumstance = (direct_interaction ? LOCK_HAND : LOCK_BELT))
		return

	// If no key found, fall back to parent behavior
	return ..()

// Helper proc to find a matching key or keyring in hand or belt slots
/obj/structure/mineral_door/proc/find_key_for_door(mob/user)
	if(!user || !keylock)
		return null

	// Check hand first
	var/obj/item/W = user.get_active_held_item()
	if(W && (istype(W, /obj/item/roguekey) || istype(W, /obj/item/storage/keyring)))
		if(istype(W, /obj/item/roguekey))
			var/obj/item/roguekey/K = W
			if(K.lockhash == lockhash || istype(K, /obj/item/roguekey/lord) || istype(K, /obj/item/roguekey/skeleton))
				return W
		if(istype(W, /obj/item/storage/keyring))
			if(keyring_has_matching_key(W))
				return W

	// Check belt slots if human
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		var/list/belt_slots = list(
			H.get_item_by_slot(SLOT_BELT),
			H.get_item_by_slot(SLOT_BELT_L),
			H.get_item_by_slot(SLOT_BELT_R)
		)

		for(var/obj/item/I in belt_slots)
			if(!I) continue

			// Check if the belt item itself is a key or keyring
			if(istype(I, /obj/item/roguekey))
				var/obj/item/roguekey/K = I
				if(K.lockhash == lockhash || istype(K, /obj/item/roguekey/lord) || istype(K, /obj/item/roguekey/skeleton))
					return I
			if(istype(I, /obj/item/storage/keyring))
				if(keyring_has_matching_key(I))
					return I

			// Check inside the belt item if it has contents (storage belts, etc.)
			if(I.contents && I.contents.len)
				for(var/obj/item/contained_item in I.contents)
					if(istype(contained_item, /obj/item/roguekey))
						var/obj/item/roguekey/K = contained_item
						if(K.lockhash == lockhash || istype(K, /obj/item/roguekey/lord) || istype(K, /obj/item/roguekey/skeleton))
							return I // Return the belt item that contains the key
					if(istype(contained_item, /obj/item/storage/keyring))
						if(keyring_has_matching_key(contained_item))
							return I // Return the belt item that contains the keyring

	return null

// Helper proc to check if a keyring contains a matching key
/obj/structure/mineral_door/proc/keyring_has_matching_key(obj/item/storage/keyring/keyring)
	if(!keyring || !istype(keyring, /obj/item/storage/keyring))
		return FALSE

	for(var/obj/item/I in keyring.contents)
		if(istype(I, /obj/item/roguekey))
			var/obj/item/roguekey/K = I
			if(K.lockhash == lockhash)
				return TRUE
		if(istype(I, /obj/item/storage/keyring))
			if(keyring_has_matching_key(I))
				return TRUE

	return FALSE

/obj/structure/mineral_door/trykeylock(obj/item/I, mob/user, autobump = FALSE, circumstance)
	// Handle belt items that contain keys
	if(I.contents && I.contents.len && !istype(I, /obj/item/storage/keyring))
		var/obj/item/found_key = null
		for(var/obj/item/contained_item in I.contents)
			if(istype(contained_item, /obj/item/roguekey))
				var/obj/item/roguekey/K = contained_item
				if(K.lockhash == lockhash || istype(K, /obj/item/roguekey/lord) || istype(K, /obj/item/roguekey/skeleton))
					found_key = contained_item
					break
			if(istype(contained_item, /obj/item/storage/keyring))
				if(keyring_has_matching_key(contained_item))
					found_key = contained_item
					break

		if(found_key)
			// Use the found key instead of the belt
			trykeylock(found_key, user, autobump, circumstance)
			return
		else
			to_chat(user, span_warning("No matching key found in [I]."))
			door_rattle()
			return
	return ..()

/obj/structure/mineral_door/wood/donjon/stone/attack_right(mob/user)
	// Check for keys first (inherited from parent)
	var/obj/item/key_item = find_key_for_door(user)
	if(key_item)
		trykeylock(key_item, user)
		return

	// If no key, fall back to parent behavior
	if(user.get_active_held_item())
		return ..()

/obj/structure/mineral_door/wood/donjon/stone/MiddleClick(mob/user, params)
	if(user.get_active_held_item())
		return ..()
	if(door_opened || isSwitchingStates)
		return
	if(brokenstate)
		to_chat(user, span_warning("There isn't much left of this door."))
		return
	if(get_dir(src,user) == viewportdir)
		view_toggle(user)
	else
		to_chat(user, span_warning("The viewport doesn't toggle from this side."))
		return

/obj/structure/mineral_door/wood/donjon/MiddleClick(mob/user, params)
	if(user.get_active_held_item())
		return ..()

	if(door_opened || isSwitchingStates)
		return
	if(brokenstate)
		to_chat(user, span_warning("There isn't much left of this door."))
		return
	if(get_dir(src,user) == viewportdir)
		view_toggle(user)
	else
		to_chat(user, span_warning("The viewport doesn't toggle from this side."))
		return


/obj/structure/mineral_door/proc/lock_toggle(mob/user, circumstance, refresh_imprint = TRUE)
	if(isSwitchingStates || door_opened)
		return
	if(locked)
		user?.visible_message(span_warning("[user] unlocks [src]."), \
			span_notice("I unlock [src]."))
		if(HAS_TRAIT(user, TRAIT_SILENT_LOCKPICK))
			playsound(src, unlocksound, 25)
		else
			playsound(src, unlocksound, 100)
		locked = 0
	else
		user?.visible_message(span_warning("[user] locks [src]."), \
			span_notice("I lock [src]."))
		playsound(src, locksound, 100)
		locked = 1
	if(ishuman(user) && user.client && circumstance && refresh_imprint)
		var/mob/living/carbon/human/H = user
		H.last_used_keyhash = lockhash
		switch(circumstance)
			if(LOCK_BELT)
				var/newtime = world.time + 13 SECONDS
				if(newtime > H.key_imprint_valid_until)
					H.key_imprint_valid_until = world.time + 13 SECONDS
			if(LOCK_HAND)
				var/newtime = world.time + 5 SECONDS
				if(newtime > H.key_imprint_valid_until)
					H.key_imprint_valid_until = world.time + 5 SECONDS

/obj/structure/mineral_door/setAnchored(anchorvalue) //called in default_unfasten_wrench() chain
	. = ..()
	set_opacity(anchored ? !door_opened : FALSE)
	air_update_turf(TRUE)

/obj/structure/mineral_door/wrench_act(mob/living/user, obj/item/I)
	..()
	default_unfasten_wrench(user, I, 40)
	return TRUE


/obj/structure/mineral_door/obj_break(damage_flag, mapload)
	if(!brokenstate)
		icon_state = "[base_state]br"
		density = FALSE
		set_opacity(FALSE)
		brokenstate = TRUE
	..()

/obj/structure/mineral_door/OnCrafted(dirin, user)
	. = ..()
	keylock = FALSE
	GLOB.lockhashes.Remove(lockhash)
	lockhash = 0

/////////////////////// TOOL OVERRIDES ///////////////////////


/obj/structure/mineral_door/proc/pickaxe_door(mob/living/user, obj/item/I) //override if the door isn't supposed to be a minable mineral.
	return/*
	if(!istype(user))
		return
	if(I.tool_behaviour != TOOL_MINING)
		return
	. = TRUE
	to_chat(user, span_notice("I start digging [src]..."))
	if(I.use_tool(src, user, 40, volume=50))
		to_chat(user, span_notice("I finish digging."))
		deconstruct(TRUE)*/

/obj/structure/mineral_door/welder_act(mob/living/user, obj/item/I) //override if the door is supposed to be flammable.
	..()
	. = TRUE
	if(anchored)
		to_chat(user, span_warning("[src] is still firmly secured to the ground!"))
		return

	user.visible_message(span_notice("[user] starts to weld apart [src]!"), span_notice("I start welding apart [src]."))
	if(!I.use_tool(src, user, 60, 5, 50))
		to_chat(user, span_warning("I failed to weld apart [src]!"))
		return

	user.visible_message(span_notice("[user] welded [src] into pieces!"), span_notice("I welded apart [src]!"))
	deconstruct(TRUE)

/obj/structure/mineral_door/proc/crowbar_door(mob/living/user, obj/item/I) //if the door is flammable, call this in crowbar_act() so we can still decon it
	. = TRUE
	if(anchored)
		to_chat(user, span_warning("[src] is still firmly secured to the ground!"))
		return

	user.visible_message(span_notice("[user] starts to pry apart [src]!"), span_notice("I start prying apart [src]."))
	if(!I.use_tool(src, user, 60, volume = 50))
		to_chat(user, span_warning("I failed to pry apart [src]!"))
		return

	user.visible_message(span_notice("[user] pried [src] into pieces!"), span_notice("I pried apart [src]!"))
	deconstruct(TRUE)

//ROGUEDOOR

/obj/structure/mineral_door/wood
	name = "door"
	icon_state = "woodhandle"
	openSound = 'sound/foley/doors/creak.ogg'
	closeSound = 'sound/foley/doors/shut.ogg'
	resistance_flags = FLAMMABLE
	max_integrity = 1000
	damage_deflection = 12
	layer = ABOVE_MOB_LAYER
	keylock = TRUE
	icon = 'icons/roguetown/misc/doors.dmi'
	blade_dulling = DULLING_BASHCHOP
	break_sound = 'sound/combat/hits/onwood/destroywalldoor.ogg'
	attacked_sound = list('sound/combat/hits/onwood/woodimpact (1).ogg','sound/combat/hits/onwood/woodimpact (2).ogg')
	var/over_state = "woodover"
	repairable = TRUE
	repair_cost_first = /obj/item/grown/log/tree/small
	repair_cost_second = /obj/item/grown/log/tree/small
	repair_skill = /datum/skill/craft/carpentry
	smashable = TRUE

/obj/structure/mineral_door/wood/Initialize(mapload)
	if(icon_state =="woodhandle")
		if(icon_state != "wcv")
			if(prob(10))
				icon_state = "wcg"
			else if(prob(10))
				icon_state = "wcr"
	if(over_state)
		add_overlay(mutable_appearance(icon, "[over_state]", ABOVE_MOB_LAYER))
	..()

/obj/structure/mineral_door/wood/blue
	icon_state = "wcb"
/obj/structure/mineral_door/wood/red
	icon_state = "wcr"
/obj/structure/mineral_door/wood/violet
	icon_state = "wcv"


/obj/structure/mineral_door/obj_break(damage_flag)
	loud_message("A loud crash of door splinters echoes", hearing_distance = 14)
	. = ..()

/obj/structure/mineral_door/wood/pickaxe_door(mob/living/user, obj/item/I)
	return

/obj/structure/mineral_door/wood/welder_act(mob/living/user, obj/item/I)
	return

/obj/structure/mineral_door/wood/crowbar_act(mob/living/user, obj/item/I)
	return crowbar_door(user, I)

/obj/structure/mineral_door/wood/attackby(obj/item/I, mob/living/user)
	return ..()

/obj/structure/mineral_door/wood/fire_act(added, maxstacks)

	if(!added)
		return FALSE
	if(added < 10)
		return FALSE
	..()

/obj/structure/mineral_door/swing_door
	name = "swing door"
	desc = "A door that swings."
	icon_state = "woodhandle"
	openSound = 'sound/foley/doors/creak.ogg'
	closeSound = 'sound/foley/doors/shut.ogg'
	resistance_flags = FLAMMABLE
	max_integrity = 500
	damage_deflection = 12
	layer = ABOVE_MOB_LAYER
	opacity = FALSE
	windowed = TRUE
	keylock = FALSE
	icon = 'icons/roguetown/misc/doors.dmi'
	icon_state = "swing"
	blade_dulling = DULLING_BASHCHOP
	break_sound = 'sound/combat/hits/onwood/destroywalldoor.ogg'
	attacked_sound = list('sound/combat/hits/onwood/woodimpact (1).ogg','sound/combat/hits/onwood/woodimpact (2).ogg')
	repairable = TRUE
	repair_cost_first = /obj/item/grown/log/tree/small
	repair_cost_second = /obj/item/grown/log/tree/small
	repair_skill = /datum/skill/craft/carpentry
	ridethrough = TRUE
	smashable = TRUE

/obj/structure/mineral_door/wood/window
	opacity = FALSE
	icon_state = "woodwindow"
	windowed = TRUE
	desc = "This is a door with a window integrated into it."
	over_state = "woodwindowopen"
	smashable = TRUE

/obj/structure/mineral_door/wood/fancywood
	icon_state = "fancy_wood"
	over_state = "fancy_woodopen"
	smashable = TRUE

/obj/structure/mineral_door/wood/deadbolt
	desc = "This door comes with a deadbolt."
	icon_state = "wooddir"
	base_state = "wood"
	var/lockdir
	keylock = FALSE
	max_integrity = 1000
	over_state = "woodopen"
	kickthresh = 10
	openSound = 'sound/foley/doors/shittyopen.ogg'
	closeSound = 'sound/foley/doors/shittyclose.ogg'
	smashable = TRUE

/obj/structure/mineral_door/wood/deadbolt/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("You can lock this without a key with <b>right click</b>, but only from one side.")

/obj/structure/mineral_door/wood/deadbolt/OnCrafted(dirin)
	dir = turn(dirin, 180)
	lockdir = dir

/obj/structure/mineral_door/wood/deadbolt/Initialize(mapload)
	. = ..()
	lockdir = dir
	icon_state = base_state

/obj/structure/mineral_door/wood/deadbolt/attack_right(mob/user)
	..()
	if(door_opened || isSwitchingStates)
		return
	if(lockbroken)
		to_chat(user, span_warning("The lock to this door is broken."))
		return
	if(brokenstate)
		to_chat(user, span_warning("There isn't much left of this door."))
		return
	if(get_dir(src,user) == lockdir)
		lock_toggle(user)
	else
		to_chat(user, span_warning("The door doesn't lock from this side."))

/obj/structure/mineral_door/wood/donjon
	desc = "A solid metal door with a slot to peek through."
	icon_state = "donjondir"
	base_state = "donjon"
	keylock = TRUE
	max_integrity = 2000
	over_state = "dunjonopen"
	var/viewportdir
	kickthresh = 15
	locksound = 'sound/foley/doors/lockmetal.ogg'
	unlocksound = 'sound/foley/doors/lockmetal.ogg'
	rattlesound = 'sound/foley/doors/lockrattlemetal.ogg'
	attacked_sound = list("sound/combat/hits/onmetal/metalimpact (1).ogg", "sound/combat/hits/onmetal/metalimpact (2).ogg")
	lock_strength = 200
	lockdifficulty = 1
	repair_cost_second = /obj/item/ingot/iron
	repair_skill = /datum/skill/craft/carpentry

/obj/structure/mineral_door/wood/donjon/OnCrafted(dirin, mob/user)
	. = ..()
	dir = turn(dirin, 180)
	viewportdir = dir

/obj/structure/mineral_door/wood/donjon/stone
	name = "stone door"
	desc = "A thick, heavy door built into a carved stone frame. It looks durable."
	icon_state = "stone"
	base_state = "stone"
	keylock = TRUE
	max_integrity = 1500
	over_state = "stoneopen"
	attacked_sound = list('sound/combat/hits/onwood/woodimpact (1).ogg','sound/combat/hits/onwood/woodimpact (2).ogg')
	repair_cost_first = /obj/item/natural/stone
	repair_cost_second = /obj/item/natural/stone
	repair_skill = /datum/skill/craft/masonry


/obj/structure/mineral_door/wood/donjon/stone/view_toggle(mob/user)
	return

/obj/structure/mineral_door/wood/donjon/Initialize(mapload)
	viewportdir = dir
	icon_state = base_state
	..()

/obj/structure/mineral_door/wood/donjon/proc/view_toggle(mob/user)
	if(door_opened)
		return
	if(opacity)
		to_chat(user, span_info("I slide the viewport open."))
		set_opacity(FALSE)
		playsound(src, 'sound/foley/doors/windowup.ogg', 100, FALSE)
	else
		to_chat(user, span_info("I slide the viewport closed."))
		set_opacity(TRUE)
		playsound(src, 'sound/foley/doors/windowup.ogg', 100, FALSE)

/obj/structure/mineral_door/wood/donjon/stone/broken
	desc = "A broken stone door from an era bygone. A new one must be constructed in its place."
	icon_state = "stonebr"
	base_state = "stone"
	density = 0
	opacity = 0
	obj_integrity = 150
	brokenstate = 1
	obj_broken = 1
	repairable = FALSE

/obj/structure/mineral_door/wood/donjon/stone/broken/Initialize(mapload)
	..()
	icon_state = "stonebr" // Weird override otherwise

// These are variants of the donjon doors for "high security" locations. They have stronger
// locks. This SHOULD BE A VALUE BETWEEN 1-2, NOT HIGHER THAN 2. Level 3 doors are near
// impossible to lockpick through. These should also NOT be placed everywhere, as even lockdiff 2
// will break picks like no tomorrow.

/obj/structure/mineral_door/wood/donjon/highsecurity
	lockdifficulty = 1.8
	desc = "A solid metal door with a slot to peek through. The lock has been reinforced."

/obj/structure/mineral_door/wood/donjon/stone/highsecurity
	// No special desc for this one BC stone doors dont really have one. For whatever reason.
	lockdifficulty = 1.8


/obj/structure/mineral_door/bars
	name = "iron door"
	icon_state = "bars"
	openSound = 'sound/foley/doors/ironopen.ogg'
	closeSound = 'sound/foley/doors/ironclose.ogg'
	resistance_flags = null
	max_integrity = 2000
	damage_deflection = 15
	layer = ABOVE_MOB_LAYER
	keylock = TRUE
	icon = 'icons/roguetown/misc/doors.dmi'
	blade_dulling = DULLING_BASH
	opacity = FALSE
	windowed = TRUE
	locksound = 'sound/foley/doors/lock.ogg'
	unlocksound = 'sound/foley/doors/unlock.ogg'
	rattlesound = 'sound/foley/doors/lockrattlemetal.ogg'
	attacked_sound = list("sound/combat/hits/onmetal/metalimpact (1).ogg", "sound/combat/hits/onmetal/metalimpact (2).ogg")
	ridethrough = TRUE
	swing_closed = FALSE
	lock_strength = 150
	lockdifficulty = 1.5
	repairable = TRUE
	repair_cost_first = /obj/item/ingot/iron
	repair_cost_second = /obj/item/ingot/iron
	repair_skill = /datum/skill/craft/blacksmithing

/obj/structure/mineral_door/barsold
	name = "iron door"
	icon_state = "barsold"

/obj/structure/mineral_door/bars/Initialize(mapload)
	. = ..()
	add_overlay(mutable_appearance(icon, "barsopen", ABOVE_MOB_LAYER))


/obj/structure/mineral_door/bars/onkick(mob/user)
	user.visible_message(span_warning("[user] kicks [src]!"))
	return


/obj/structure/mineral_door/wood/deadbolt/shutter
	name = "serving hatch"
	desc = "Can be locked from the inside."
	icon_state = "serving"
	base_state = "serving"
	max_integrity = 250
	over_state = "servingopen"
	openSound = 'modular/Neu_Food/sound/blindsopen.ogg'
	closeSound = 'modular/Neu_Food/sound/blindsclose.ogg'
	dir = NORTH
	locked = TRUE

/obj/structure/mineral_door/wood/towner
	locked = TRUE
	keylock = TRUE
	grant_resident_key = TRUE
	resident_key_type = /obj/item/roguekey/townie
	resident_role = /datum/job/roguetown/villager
	lockid = null //Will be randomized

/obj/structure/mineral_door/wood/towner/generic

/obj/structure/mineral_door/wood/towner/generic/two_keys
	resident_key_amount = 2

/obj/structure/mineral_door/wood/towner/generic/two_keys/noble
	require_noble_trait = TRUE

/obj/structure/mineral_door/wood/towner/generic/two_keys/wretch
	resident_role = null
	require_wretch_trait = TRUE

/obj/structure/mineral_door/wood/towner/generic/vagabond
	resident_role = /datum/job/roguetown/vagabond
	icon_state = "wcg"
	resident_key_type = /obj/item/roguekey/sewer

/obj/structure/mineral_door/wood/towner/blacksmith
	resident_advclass = list(/datum/advclass/blacksmith, /datum/advclass/masterblacksmith)
	lockid = "towner_blacksmith"

/obj/structure/mineral_door/wood/towner/cheesemaker
	resident_advclass = list(/datum/advclass/cheesemaker, /datum/advclass/masterchef)
	lockid = "towner_cheesemaker"

/obj/structure/mineral_door/wood/towner/miner
	resident_advclass = list(/datum/advclass/miner, /datum/advclass/minermaster)
	lockid = "towner_miner"

/obj/structure/mineral_door/wood/towner/potter
	resident_advclass = list(/datum/advclass/potter)
	lockid = "towner_potter"

/obj/structure/mineral_door/wood/towner/seamstress
	resident_advclass = list(/datum/advclass/seamstress)
	lockid = "towner_seamstress"

/obj/structure/mineral_door/wood/towner/woodworker
	resident_advclass = list(/datum/advclass/woodworker)
	lockid = "towner_woodworker"

/obj/structure/mineral_door/wood/towner/fisher
	resident_advclass = list(/datum/advclass/fisher, /datum/advclass/fishermaster)
	lockid = "towner_fisher"

/obj/structure/mineral_door/wood/towner/hunter
	resident_advclass = list(/datum/advclass/hunter,/datum/advclass/hunter/spear)
	lockid = "towner_hunter"

/obj/structure/mineral_door/wood/towner/witch
	resident_advclass = list(/datum/advclass/witch)
	lockid = "towner_witch"

/obj/structure/mineral_door/wood/bath
	locked = TRUE
	keylock = TRUE
	grant_resident_key = TRUE
	resident_key_type = /obj/item/roguekey/bath
	resident_role = /datum/job/roguetown/bathworker
	lockid = null //Will be randomized

/obj/structure/mineral_door/wood/bath/bathmaid
	icon_state = "woodwindow"
	resident_advclass = list(/datum/advclass/bathworker)

/obj/structure/mineral_door/wood/bath/courtesan
	resident_advclass = list(/datum/advclass/bathworker/harlot, /datum/advclass/bathworker/courtesan)

/obj/structure/table/wood/decorativefolding
	name = "wooden table"
	icon = 'icons/roguetown/misc/gadgets.dmi'
	icon_state = "foldingtableDeployed"

#undef LOCK_BELT
#undef LOCK_HAND
#undef LOCK_PICKED
#undef JAM_TIER_BROKENKEY
#undef JAM_TIER_PUDDY
