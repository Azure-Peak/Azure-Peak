GLOBAL_LIST_EMPTY(redstone_objs)


/obj/structure
	var/redstone_structure = FALSE //If you want the structure to interact with player built redstone
	var/redstone_id
	var/list/redstone_attached = list()

/obj/structure/LateInitialize()
	. = ..()
	if(redstone_id)
		for(var/obj/structure/S in GLOB.redstone_objs)
			if(S.redstone_id == redstone_id)
				redstone_attached |= S
				S.redstone_attached |= src

/obj/structure/multitool_act(mob/living/user, obj/item/I)
	var/obj/item/rogueweapon/contraption/linker/multitool = I
	var/guildmasteroverride = FALSE
	var/trigger_structure = FALSE //if the source is something like a lever or pressure plate or some other item
	var/trigger_buffer = FALSE //if the buffer is something like a lever or pressure plate or some other item
	var/reaction_structure = FALSE //if the source is something like a gate or a trapdoor
	var/reaction_buffer = FALSE //if the buffer is something like a gate or a trapdoor
	. = ..()
	if(!redstone_structure)
		return
	if(!istype(I, /obj/item/rogueweapon/contraption/linker))
		return
	if(istype(I, /obj/item/rogueweapon/contraption/linker/master) || istype(I, /obj/item/rogueweapon/contraption/linker/mace/master) || istype(I, /obj/item/rogueweapon/contraption/linker/mace/big/master))
		guildmasteroverride = TRUE //this is for the guildmaster's wrench
	if(!multitool.current_charge)
		return
	//check if the target is a trigger or a reaction
	if ((istype(src, /obj/structure/pressure_plate)) || (istype(src, /obj/structure/lever)))
		trigger_structure = TRUE
		reaction_structure = FALSE
	else
		reaction_structure = TRUE
		trigger_structure = FALSE
	//can't link a launcher while its locked
	if (istype(src, /obj/structure/englauncher))
		var obj/structure/englauncher/launchercheck = src
		if(launchercheck.locked)
			to_chat(user, span_warning("It's locked!"))
			playsound(loc, 'sound/misc/machineno.ogg', 100, FALSE, -1)
			return
	//check if the buffer is a trigger or reaction
	if ((istype(multitool.buffer, /obj/structure/pressure_plate)) || (istype(multitool.buffer, /obj/structure/lever)))
		trigger_buffer = TRUE
		reaction_buffer = FALSE
	else
		if (isnull(multitool.buffer)) //we need to check if the buffer is empty
			reaction_buffer = FALSE
			trigger_buffer = FALSE
		else
			reaction_buffer = TRUE
			trigger_buffer = FALSE

	// no linking two levers together
	if ((trigger_structure && trigger_buffer) && !(src == multitool.buffer))
		to_chat(user, "You can't link two triggers together")
		return

	//no linking two gates together
	if ((reaction_buffer && reaction_structure) && !(src == multitool.buffer))
		to_chat(user, "You can't link two signal receivers directly together")
		return

	//check the skill level, someone needs a bit of engineering skill at least
	if(user.get_skill_level(/datum/skill/craft/engineering) < 3)
		to_chat(user, span_warning("I have no idea how to use [multitool]!"))
		return
	user.visible_message("[user] starts tinkering with [src].", "You start tinkering with [src].")
	if(!do_after(user, 3 SECONDS, src))
		return

	if (reaction_structure && !guildmasteroverride && src.redstone_attached.len >= 1 ) //checks if our target is a gate or trap door with prior connections
		to_chat(user, "Already linked to another network") //prevents multiple linkings unless its the guildmaster's wrench
		return

	if(isstructure(multitool.buffer))
		var/obj/structure/buffer_structure = multitool.buffer
		if(src == buffer_structure)
			if (guildmasteroverride)
				for(var/obj/structure/O in redstone_attached) //the guild master wrench can clear all patterns
					O.redstone_attached -= src
					redstone_attached -= O
				GLOB.redstone_objs -= src
				to_chat(user, "I wipe out all connections to [src]")
			else
				to_chat(user, "[src] cannot be calibrated to itself")
			return
		if (reaction_structure && !guildmasteroverride && src.redstone_attached.len >= 1) //checks if a structure is a gate or trap door with prior connections
			to_chat(user, "Already linked to another network") //prevent multiple linkings unless it's the guildmaster wrench
			return
		if (reaction_buffer && !guildmasteroverride && buffer_structure.redstone_attached.len >= 1) //checks if the buffer is a gate or trapdoor with prior connections
			to_chat(user, "Already linked to another network") //prevent multiple linkings unless it's the guildmaster wrench
			//we do this check incase someone linked something with another wrench
			return
		buffer_structure.redstone_attached |= src
		redstone_attached |= buffer_structure
		GLOB.redstone_objs |= src
		GLOB.redstone_objs |= buffer_structure
		to_chat(user, "You calibrate [src] to the output of [buffer_structure].")
		if (reaction_buffer && !guildmasteroverride) //is the buffer a gate or a trap door that should only have one connection?
			multitool.remove_buffer(multitool.buffer) //clean up any structure from the buffer if its not a lever or plate, unless this is the guildmaster wrench
	else
		to_chat(user, "You store the internal schematics of [src] on [multitool].")
		multitool.set_buffer(src)
	multitool.charge_deduction(src, user, 1)

/obj/structure/vv_edit_var(var_name, var_value)
	switch (var_name)
		if ("redstone_id")
			update_redstone_id(var_value)
			datum_flags |= DF_VAR_EDITED
			return TRUE

	return ..()

/obj/structure/proc/update_redstone_id(new_id)
	if(new_id)
		GLOB.redstone_objs |= src
		redstone_attached = list()
		redstone_id = new_id
		for(var/obj/structure/S in GLOB.redstone_objs)
			if(S.redstone_id == redstone_id)
				redstone_attached |= S
				S.redstone_attached |= src



/obj/structure/proc/redstone_triggered(mob/user)
	return

/obj/structure/proc/set_gate_open(open)
	return

/obj/structure/lever
	name = "lever"
	desc = "I want to pull it."
	icon = 'icons/roguetown/misc/structure.dmi'
	icon_state = "leverfloor0"
	density = FALSE
	anchored = TRUE
	max_integrity = 3000
	var/toggled = FALSE
	/// Whether it will start the boss fight in a dungeon.
	var/starts_boss_fight = FALSE
	/// Whether it is needed to start a boss fight in a dungeon. All levers picked for the run must be activated for it.
	var/locks_boss_fight = FALSE
	/// Which part of the dungeon this lock lever is in, such as "west" or "east". Any text works, set it on the map.
	/// Levers with the same wing are not picked together unless there are too few wings to go around. Leave it empty to ignore this.
	var/wing
	var/datum/dungeon/dungeon
	redstone_structure = TRUE

/obj/structure/lever/Initialize(mapload)
	. = ..()
	if(starts_boss_fight)
		SSdungeons.boss_levers += src
	if(locks_boss_fight)
		SSdungeons.lock_levers += src

/obj/structure/lever/Destroy()
	if(starts_boss_fight)
		SSdungeons.boss_levers -= src
		dungeon?.boss_levers -= src
		dungeon = null
	if(locks_boss_fight)
		SSdungeons.lock_levers -= src
		dungeon?.lock_levers -= src
		dungeon?.picked_levers -= src
		dungeon = null
	return ..()

/obj/structure/lever/proc/toggle(mob/user)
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
	flip()
	actuate(user)

/obj/structure/lever/proc/flip()
	toggled = !toggled
	icon_state = "leverfloor[toggled]"
	playsound(src, 'sound/foley/lever.ogg', 100, extrarange = 3)

/obj/structure/lever/proc/actuate(mob/user)
	for(var/obj/structure/O in redstone_attached)
		INVOKE_ASYNC(O, TYPE_PROC_REF(/obj/structure, redstone_triggered))
	if(!starts_boss_fight || !dungeon)
		return
	dungeon.set_boss_gates_open(toggled)
	if(toggled)
		dungeon.activate_boss_fight(user)

/obj/structure/lever/proc/reset_toggle()
	if(!toggled)
		return
	toggled = FALSE
	icon_state = initial(icon_state)
	for(var/obj/structure/attached as anything in redstone_attached)
		INVOKE_ASYNC(attached, TYPE_PROC_REF(/obj/structure, redstone_triggered))

/obj/structure/lever/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Left-click the lever to actuate whatever might be connected to it. The time needed to complete this action scales with your character's Strength.")
	. += span_info("A skilled Engineer could use a wrench to link this to a device.")
	. += span_info("The Master of the Guild of Craft can unlink devices from each other by using their special wrench.")

/obj/structure/lever/attack_hand(mob/user)
	if(isliving(user))
		var/mob/living/L = user
		L.changeNext_move(CLICK_CD_MELEE)
		var/used_time = 100 - (L.STASTR * 10)
		user.visible_message(span_warning("[user] pulls the lever."))
		log_game("[key_name(user)] pulled the lever with redstone id \"[redstone_id]\"")
		if(do_after(user, used_time, target = user))
			toggle(user)


/obj/structure/lever/attackby(obj/item/I, mob/user, params)
	var/obj/item = user.get_active_held_item()
	if(user.used_intent.type == /datum/intent/chisel )
		if (user.get_skill_level(/datum/skill/craft/engineering) <= 3)
			to_chat(user, span_warning("I need more skill to carve a name into this lever."))
			return
		playsound(user, 'sound/misc/wood_saw.ogg', 100, TRUE)
		user.visible_message("<span class='info'>[user] carves a name into the lever.</span>")
		if(do_after(user, 10))
			var/levername
			levername = sanitize(input(user, "What name would you like to carve into the lever?"))
			if (levername)
				name = levername + "(lever)"
				desc = "A lever with a name carved into it."
			else
				name = "lever"
				desc = "A lever with a carving scratched out."
			playsound(user, 'sound/misc/wood_saw.ogg', 100, TRUE)
		return
	else if(istype(item, /obj/item/rogueweapon/chisel/assembly))
		to_chat(user, span_warning("You must use both hands to rename doors."))

/obj/structure/lever/onkick(mob/user)
	if(isliving(user))
		var/mob/living/L = user
		L.changeNext_move(CLICK_CD_MELEE)
		user.visible_message("<span class='warning'>[user] kicks the lever!</span>")
		playsound(src, 'sound/combat/hits/onwood/woodimpact (1).ogg', 100)
		if(prob(L.STASTR * 4))
			toggle(user)

/obj/structure/lever/wall
	icon_state = "leverwall0"

/obj/structure/lever/wall/attack_hand(mob/user)
	. = ..()
	icon_state = "leverwall[toggled]"

/obj/structure/lever/wall/onkick(mob/user)
	. = ..()
	icon_state = "leverwall[toggled]"

/obj/structure/lever/bookcase
	name = "bookcase"
	desc = "Refuge for few, an irrelevance to most."
	icon_state = "booklever0"
	var/levertype = "inquisition"

/obj/structure/lever/bookcase/bathhouse
	levertype = "bathhouse"

/obj/structure/lever/bookcase/examine(mob/user)
	. = ..()
	var/mob/living/L = user
	if(!isliving(user))
		return
	if(levertype == "inquisition")
		if(HAS_TRAIT(L, TRAIT_INQUISITION))
			. += span_notice("You recognize the subtle signs of a concealed mechanism, hidden in plain sight.")
	if(levertype == "bathhouse")
		if(HAS_TRAIT(L, TRAIT_BATHHOUSE) || HAS_TRAIT(L, TRAIT_AGENT_BATHHOUSE))
			. += span_notice("You recognize the subtle signs of a concealed mechanism, hidden in plain sight.")
	else if(L.STAPER >= 15)
		. += span_notice("There may be more to this shelf than meets the eye.")
		L.emote("huh")

/obj/structure/lever/bookcase/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Some structures can be used as hiding places. Toggle the 'SNEAK' button on your HUD, then click the structure to hide in it. You can stop hiding by clicking the structure again, or by moving out of it.")

/obj/structure/lever/bookcase/attack_hand(mob/user)
	if(isliving(user))
		var/mob/living/L = user
		if(levertype == "inquisition")
			if(HAS_TRAIT(L, TRAIT_INQUISITION) || L.STAPER >= 15)
				L.changeNext_move(CLICK_CD_MELEE)
				var/used_time = 0 // Lighter and more subtle mechanism.
				user.visible_message(span_warning("[user] pulls the book out of place."))
				log_game("[key_name(user)] pulled the lever with redstone id \"[redstone_id]\"")
				if(do_after(user, used_time, target = user))
					for(var/obj/structure/O in redstone_attached)
						spawn(0) O.redstone_triggered()
					toggled = !toggled
					icon_state = "booklever[toggled]"
					playsound(src, 'sound/foley/lever.ogg', 100, extrarange = 3)

		if(levertype == "bathhouse")
			if(HAS_TRAIT(L, TRAIT_BATHHOUSE) || HAS_TRAIT(L, TRAIT_AGENT_BATHHOUSE) || L.STAPER >= 15)
				L.changeNext_move(CLICK_CD_MELEE)
				var/used_time = 0 // Lighter and more subtle mechanism.
				user.visible_message(span_warning("[user] pulls the book out of place."))
				log_game("[key_name(user)] pulled the lever with redstone id \"[redstone_id]\"")
				if(do_after(user, used_time, target = user))
					for(var/obj/structure/O in redstone_attached)
						spawn(0) O.redstone_triggered()
					toggled = !toggled
					icon_state = "booklever[toggled]"
					playsound(src, 'sound/foley/lever.ogg', 100, extrarange = 3)

/obj/structure/lever/bookcase/onkick(mob/user)
	return

/obj/structure/lever/hidden
	icon = null

/obj/structure/lever/hidden/proc/feel_button(mob/living/user)
	if(isliving(user))
		var/mob/living/L = user
		L.changeNext_move(CLICK_CD_MELEE)
		user.visible_message(span_warning("[user] presses a hidden button."))
		user.log_message("pulled the lever with redstone id \"[redstone_id]\"", LOG_GAME)
		for(var/obj/structure/O in redstone_attached)
			spawn(0) O.redstone_triggered(user)
		toggled = !toggled
		playsound(src, 'sound/foley/lever.ogg', 100, extrarange = 3)

/obj/structure/lever/hidden/onkick(mob/user) // nice try
	return FALSE

/obj/structure/pressure_plate //vanderlin port
	name = "pressure plate"
	desc = "Be careful. Stepping on this could either mean a bomb exploding or a door closing on you."
	icon = 'icons/roguetown/misc/traps.dmi'
	icon_state = "pressureplate"
	max_integrity = 45 // so it gets destroyed when used to explode a bomb
	density = FALSE
	anchored = TRUE
	redstone_structure = TRUE

/obj/structure/pressure_plate/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("A skilled Engineer could use a wrench to link this to a device.")
	. += span_info("The Master of the Guild of Craft can unlink devices from each other by using their special wrench.")

/obj/structure/pressure_plate/Crossed(atom/movable/AM)
	. = ..()
	if(!anchored)
		return
	if(isliving(AM))
		var/mob/living/L = AM
		to_chat(L, "<span class='info'>I feel something click beneath me.</span>")
		AM.log_message("has activated a pressure plate", LOG_GAME)
		playsound(src, 'sound/misc/pressurepad_down.ogg', 35, extrarange = 2)
		triggerplate()

/obj/structure/pressure_plate/proc/triggerplate()
	playsound(src, 'sound/misc/pressurepad_up.ogg', 35, extrarange = 2)
	for(var/obj/structure/O in redstone_attached)
		spawn(0) O.redstone_triggered()

/obj/structure/pressure_plate/attackby(obj/item/I, mob/user, params)
	. = ..()
	var/obj/item = user.get_active_held_item()
	if(istype(item,/obj/item/natural/cloth))
		if(alpha<36)
			to_chat(user, span_warning("I wipe away the dirt concealing the [name]"))
			if(do_after(user, 10))
				alpha = 255
			return
	if(istype(item,/obj/item/natural/dirtclod))
		if(alpha>= 36)
			to_chat(user, span_warning("I begin to conceal the [name]"))
			if(do_after(user, 10))
				alpha = 35
				qdel(item)
			return
		else
			to_chat(user, span_warning("[name] is already concealed"))
			return
	if(user.used_intent.type == /datum/intent/chisel )
		if (user.get_skill_level(/datum/skill/craft/engineering) <= 3)
			to_chat(user, span_warning("I need more skill to carve a name into this plate."))
			return
		playsound(user, 'sound/misc/wood_saw.ogg', 100, TRUE)
		user.visible_message("<span class='info'>[user] Carves a name into the plate.</span>")
		if(do_after(user, 10))
			var/platename
			platename = sanitize(input(user, "What name would you like to carve into the plate?"))
			if (platename)
				name = platename + "(plate)"
				desc = "a plate with a name carved into it"
			else
				name = "plate"
				desc = "a plate with a carving scratched out"
			playsound(user, 'sound/misc/wood_saw.ogg', 100, TRUE)
		return
	else if(istype(item, /obj/item/rogueweapon/chisel/assembly))
		to_chat(user, span_warning("You must use both hands to rename plates."))

/*
/obj/structure/pressure_plate/attack_hand(mob/user) //commented out for now, they're stuposed to be anchored structures for dungeons. End of vanderlin traps port. Maybe an artificer subtype craft in the future.
	. = ..()
	if(user.used_intent.type == INTENT_HARM)
		playsound(loc, 'sound/combat/hits/punch/punch (1).ogg', 100, FALSE, -1)
		triggerplate()
		anchored = !anchored
*/

/obj/structure/pressure_plate/once
	name = "rusty pressure plate"
	desc = "Be careful. Stepping on this could either mean a bomb exploding or a door closing on you. Luckily, it seems to have only one last wheeze before it's stuck."
	var/triggered = FALSE

/obj/structure/pressure_plate/once/Crossed(atom/movable/AM)
	if(triggered)
		return
	if(!anchored)
		return
	if(!isliving(AM))
		return
	triggered = TRUE
	var/mob/living/L = AM
	to_chat(L, "<span class='info'>I feel something permanently click beneath me.</span>")
	AM.log_message("has activated a permanent pressure plate", LOG_GAME)
	playsound(src, 'sound/misc/pressurepad_down.ogg', 35, extrarange = 2)
	triggerplate()

/obj/structure/pressure_plate/once/triggerplate()
	for(var/obj/structure/O in redstone_attached)
		spawn(0)
			O.redstone_triggered()

/obj/structure/englauncher
	name = "Engineer's Launcher"
	desc = "A engineering contraption made to launch various objects in the direction it's pointed."
	icon = 'icons/roguetown/misc/engineering_structure.dmi'
	icon_state = "activator"
	max_integrity = 750 // raised to make it more durable in large wars and events, where they are primarily used
	//w_class = WEIGHT_CLASS_HUGE // mechanical stuff is usually pretty heavy.
	density = TRUE
	anchored = TRUE
	redstone_structure = TRUE
	var/obj/item/containment
	var/obj/item/quiver/ammo // used if the contained item is a bow or crossbow
	var/datum/intent/used_intent = null //fooling it to think we're a person
	var/mind = null //fooling it to think we're a person
	var/firedirection = NORTH //fire direction, we'll start north
	var/firedirectiontwo = NORTHEAST //bullet variation for spread mode
	var/firedirectionthree = NORTHWEST //bullet variation for spread mode
	var/spreadmode = FALSE //spread out your shots, waste your ammo
	var/locked = FALSE
	var/keylock = FALSE
	var/lockhash = 0
	var/lockid = null
	var/lockbroken = 0
	var/locksound = 'sound/foley/doors/woodlock.ogg'
	var/unlocksound = 'sound/foley/doors/woodlock.ogg'
	var/rattlesound = 'sound/foley/doors/lockrattle.ogg'
	var/masterkey = TRUE //if masterkey can open this regardless
	debris = list(/obj/item/roguegear = 1, /obj/item/natural/wood/plank = 1, /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow = 1)

/obj/structure/englauncher/Initialize(mapload)
	. = ..()
	update_icon()

/obj/structure/englauncher/ComponentInitialize()
	. = ..()
	//AddComponent(/datum/component/simple_rotation, ROTATION_REQUIRE_WRENCH|ROTATION_IGNORE_ANCHORED) //from vanderline, we don't have these flags here
	AddComponent(/datum/component/simple_rotation,ROTATION_ALTCLICK | ROTATION_CLOCKWISE, CALLBACK(src, PROC_REF(can_user_rotate)),CALLBACK(src, PROC_REF(can_be_rotated)),null)

/obj/structure/englauncher/proc/changeNext_move()
	return

/obj/structure/englauncher/proc/can_user_rotate(mob/user)
	var/mob/living/L = user
	if(istype(L))
		if(!user.canUseTopic(src, BE_CLOSE))
			return FALSE
		else
			return TRUE
	else if(isobserver(user) && CONFIG_GET(flag/ghost_interaction))
		return TRUE
	return FALSE

/obj/structure/englauncher/proc/can_be_rotated(mob/user)
	return TRUE

/obj/structure/englauncher/update_icon()
	. = ..()
	cut_overlays()
	if(!containment)
		add_overlay("activator-e")

/obj/structure/englauncher/attack_hand(mob/user)
	. = ..()
	if(locked)
		to_chat(user, span_warning("It's locked!"))
		playsound(loc, 'sound/misc/machineno.ogg', 100, FALSE, -1)
		return
	var/obj/item = user.get_active_held_item()
	if(user.used_intent.type == /datum/intent/chisel )
		if (user.get_skill_level(/datum/skill/craft/engineering) <= 3)
			to_chat(user, span_warning("I need more skill to carve a name into this launcher."))
			return
		playsound(user, 'sound/misc/wood_saw.ogg', 100, TRUE)
		user.visible_message("<span class='info'>[user] Carves a name into the launcher.</span>")
		if(do_after(user, 10))
			var/launchername
			launchername = sanitize(input(user, "What name would you like to carve into the launcher?"))
			if (launchername)
				name = launchername + "(launcher)"
				desc = "a launcher with a name carved into it"
			else
				name = "engineer's launcher"
				desc = "a launcher with a carving scratched out"
			playsound(user, 'sound/misc/wood_saw.ogg', 100, TRUE)
		return
	else if(istype(item, /obj/item/rogueweapon/chisel/assembly))
		to_chat(user, span_warning("You must use both hands to rename the launcher."))
	playsound(loc, 'sound/misc/keyboard_enter.ogg', 100, FALSE, -1)
	sleep(7)
	if(containment)
		playsound(src, 'sound/misc/hiss.ogg', 100, FALSE, -1)
		containment.forceMove(get_turf(src))
		containment = null
	if(ammo)
		playsound(src, 'sound/misc/hiss.ogg', 100, FALSE, -1)
		ammo.forceMove(get_turf(src))
		ammo = null
	update_icon()
	return TRUE

/obj/structure/englauncher/attack_right(mob/user)
	var/obj/item = user.get_active_held_item()
	if(istype(item, /obj/item/roguekey) || istype(item, /obj/item/storage/keyring))
		if(locked)
			to_chat(user, span_warning("It won't turn this way. Try turning to the left."))
			launcher_rattle()
			return
		trykeylock(item, user)
		return
	if(locked)
		to_chat(user, span_warning("It's locked!"))
		playsound(loc, 'sound/misc/machineno.ogg', 100, FALSE, -1)
		return
	if (user.rmb_intent)
		if (user.is_holding_item_of_type(/obj/item/rogueweapon/contraption/linker))
			sleep(1)
			switch(firedirection)
				if(WEST)
					say("Mode: NORTH")
					playsound(loc, 'sound/misc/machinetalk.ogg', 100, FALSE, -1)
					firedirection = NORTH
					firedirectiontwo = NORTHEAST
					firedirectionthree = NORTHWEST
				if(NORTH)
					say("Mode: EAST")
					playsound(loc, 'sound/misc/machinetalk.ogg', 100, FALSE, -1)
					firedirection = EAST
					firedirectiontwo = NORTHEAST
					firedirectionthree = SOUTHEAST
				if(EAST)
					say("Mode: SOUTH")
					playsound(loc, 'sound/misc/machineno.ogg', 100, FALSE, -1)
					firedirection = SOUTH
					firedirectiontwo = SOUTHEAST
					firedirectionthree = SOUTHWEST
				if(SOUTH)
					say("Mode: WEST")
					playsound(loc, 'sound/misc/machineno.ogg', 100, FALSE, -1)
					firedirection = WEST
					firedirectiontwo = NORTHWEST
					firedirectionthree = SOUTHWEST
		else if (user.is_holding_item_of_type(/obj/item/rogueweapon/hammer))
			sleep(1)
			switch(spreadmode)
				if(TRUE)
					say("Shot: SINGLE")
					playsound(loc, 'sound/misc/machineno.ogg', 100, FALSE, -1)
					spreadmode = FALSE
				if(FALSE)
					say("Shot: SPREAD")
					playsound(loc, 'sound/misc/machineno.ogg', 100, FALSE, -1)
					spreadmode = TRUE
		else
			say("WRENCH OR HAMMER REQUIRED")
		return

/obj/structure/englauncher/attackby(obj/item/I, mob/living/user, params)
	user.changeNext_move(CLICK_CD_FAST)
	if(istype(I, /obj/item/roguekey) || istype(I, /obj/item/storage/keyring))
		if(!locked)
			to_chat(user, span_warning("It won't turn this way. Try turning to the left."))
			playsound(src, rattlesound, 100)
			return
		else
			trykeylock(I, user)
			return
	if(locked)
		to_chat(user, span_warning("It's locked!"))
		playsound(loc, 'sound/misc/machineno.ogg', 100, FALSE, -1)
		return

	// Reagent containers, bombs, flint, and impact grenades load directly
	if(!containment && (istype(I, /obj/item/reagent_containers) || istype(I, /obj/item/explosive/fused/bottle) || istype(I, /obj/item/explosive/impact) || istype(I, /obj/item/flint)))
		if(!user.transferItemToLoc(I, src))
			return ..()
		containment = I
		playsound(src, 'sound/misc/chestclose.ogg', 25)
		update_icon()
		return TRUE

	// Bags/storage: accept if they contain bombs or grenades
	if(!containment && istype(I, /obj/item/storage))
		var/obj/item/storage/bag = I
		var/has_throwable = FALSE
		for(var/obj/item/thing in bag.contents)
			if(istype(thing, /obj/item/explosive/fused/bottle) || istype(thing, /obj/item/explosive/impact))
				has_throwable = TRUE
				break
		if(has_throwable)
			if(!user.transferItemToLoc(I, src))
				return ..()
			containment = I
			playsound(src, 'sound/misc/chestclose.ogg', 25)
			update_icon()
			return TRUE
		to_chat(user, span_warning("The launcher can't fire anything out of that bag."))
		return TRUE

	// Quivers: allow all ammo types including javelins; block only slings
	if(!ammo && istype(I, /obj/item/quiver))
		/*removing sling ammo restriction, seeing if this gives more versatility
		if(istype(I, /obj/item/quiver/sling))
			to_chat(user, span_warning("The launcher can't fire sling bullets."))
			return TRUE
		*/
		if(!user.transferItemToLoc(I, src))
			return
		playsound(src, 'sound/misc/chestclose.ogg', 25)
		containment = I
		ammo = I
		update_icon()
		return TRUE

	return ..()

/obj/structure/englauncher/redstone_triggered(mob/user)
	if(!containment)
		return

	// Bag of throwables — pull and throw the first viable item
	if(istype(containment, /obj/item/storage))
		var/obj/item/storage/bag = containment
		var/obj/item/throwable
		for(var/obj/item/thing in bag.contents)
			if(istype(thing, /obj/item/explosive/fused/bottle) || istype(thing, /obj/item/explosive/impact))
				throwable = thing
				break
		if(throwable)
			// Use COMSIG_TRY_STORAGE_TAKE to properly remove from the bag's
			// storage component so its slot tracking stays consistent.
			// forceMove alone bypasses the component and leaves ghost slots.
			SEND_SIGNAL(bag, COMSIG_TRY_STORAGE_TAKE, throwable, get_turf(src), TRUE)
			launch_throwable(throwable)
		if(!bag.contents.len)
			// Bag is empty — eject it back onto the turf.
			// forceMove is correct here: the bag is held directly in containment,
			// not inside another storage component, so no slot tracking to update.
			bag.forceMove(get_turf(src))
			containment = null
			ammo = null
			update_icon()
		return

	// Single bomb — light and throw
	if(istype(containment, /obj/item/explosive/fused/bottle))
		var/obj/item/explosive/fused/bottle/B = containment
		containment = null
		update_icon()
		B.forceMove(get_turf(src))
		B.light()
		launch_throwable(B)
		return

	// Impact grenade — throw directly (impact on landing)
	if(istype(containment, /obj/item/explosive/impact))
		var/obj/item/explosive/impact/G = containment
		containment = null
		update_icon()
		G.forceMove(get_turf(src))
		launch_throwable(G)
		return

	if(istype(containment, /obj/item/reagent_containers))
		container_aerosolize(containment, firedirection)
		return

	if(istype(containment, /obj/item/flint))
		var/turf/front = get_step(src, firedirection)
		var/datum/effect_system/spark_spread/S = new()
		S.set_up(1, 1, front)
		S.start()
		return

	// Quiver of arrows/bolts/javelins
	if(istype(containment, /obj/item/quiver))
		var/bodyzone = pick(BODY_ZONE_L_LEG, BODY_ZONE_R_LEG, BODY_ZONE_CHEST, BODY_ZONE_HEAD, BODY_ZONE_L_ARM, BODY_ZONE_R_ARM)
		quiver_fire(firedirection, bodyzone)
		if(spreadmode)
			bodyzone = pick(BODY_ZONE_L_LEG, BODY_ZONE_R_LEG, BODY_ZONE_CHEST, BODY_ZONE_HEAD, BODY_ZONE_L_ARM, BODY_ZONE_R_ARM)
			quiver_fire(firedirectiontwo, bodyzone)
			bodyzone = pick(BODY_ZONE_L_LEG, BODY_ZONE_R_LEG, BODY_ZONE_CHEST, BODY_ZONE_HEAD, BODY_ZONE_L_ARM, BODY_ZONE_R_ARM)
			quiver_fire(firedirectionthree, bodyzone)
		return

/obj/structure/englauncher/proc/quiver_fire(launcher_direction, launcher_bodyzone)
	if(!ammo || !ammo.arrows.len)
		return
	var/obj/item/ammo_casing/caseless/rogue/AR = ammo.arrows[1]
	ammo.arrows -= AR

	// Javelins are thrown as physical items rather than fired as casings
	if(istype(AR, /obj/item/ammo_casing/caseless/rogue/javelin))
		AR.forceMove(get_turf(src))
		launch_throwable(AR)
	else
		AR.fire_casing(get_step(src, launcher_direction), src, null, null, null, launcher_bodyzone, 0, src)
		ammo.contents -= AR

	ammo.update_icon()


/obj/structure/englauncher/proc/launch_throwable(obj/item/I)
	// Place the item one step ahead of the launcher so throw_at has a valid
	// direction vector (item loc != target turf).
	var/turf/start = get_step(src, firedirection)
	if(!start)
		return


	// Build target turf by walking firedirection from start
	var/turf/target = start
	for(var/i in 1 to 6)
		var/turf/next = get_step(target, firedirection)
		if(!next)
			break
		target = next

	if(!is_blocked_turf(start))
		I.forceMove(start)
	// Temporarily clear anchored in case something set it
	I.anchored = FALSE
	playsound(start, 'sound/misc/hiss.ogg', 75, TRUE)
	// Pass null thrower — passing a structure breaks the mob/thrower typecheck
	// Use MOVE_FORCE_STRONG to ensure move_resist doesn't block the throw
	I.throw_at(target, 7, 3, null, FALSE, FALSE, null, MOVE_FORCE_STRONG)

/obj/structure/englauncher/proc/container_aerosolize(launcher_liquid, launcher_direction)
	var/turf/T = get_step(src, launcher_direction) //check for turf
	if(T)
		var/obj/item/reagent_containers/con = launcher_liquid //get the container
		if(con)
			if(con.spillable)
				if(con.reagents.total_volume > 0)
					var/datum/reagents/R = con.reagents
					var/datum/effect_system/smoke_spread/chem/smoke = new
					if(spreadmode)
						smoke.set_up(R, 3, T, FALSE)
					else
						smoke.set_up(R, 1, T, FALSE)
					smoke.start()

					//user.visible_message(span_warning("[user] sprays the contents of the [held_item], creating a cloud!"), span_warning("You spray the contents of the [held_item], creating a cloud!"))
					con.reagents.clear_reagents() //empty the container
					playsound(src, 'sound/magic/webspin.ogg', 100)

/obj/structure/englauncher/proc/trykeylock(obj/item/I, mob/user, autobump = FALSE)
	if(!keylock)
		return
	if(lockbroken)
		to_chat(user, span_warning("The lock to this device is broken."))
	if(lockhash == 0)
		to_chat(user, span_warning("There is no lock installed"))
		return
	user.changeNext_move(CLICK_CD_INTENTCAP)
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
				lock_toggle(user)
				return
			else
				if(user.cmode)
					launcher_rattle()
		to_chat(user, span_warning("None of the keys on my keyring go to this device."))
		launcher_rattle()
		return
	else
		var/obj/item/roguekey/K = I
		if(K.lockhash == lockhash || istype(K, /obj/item/roguekey/lord) || istype(K, /obj/item/roguekey/skeleton)) //master key cares not for lockhashes
			lock_toggle(user)
			return
		else
			to_chat(user, span_warning("This is not the correct key that goes to this device."))
			launcher_rattle()
		return

/obj/structure/englauncher/proc/lock_toggle(mob/user)
	if(locked)
		user.visible_message(span_warning("[user] unlocks [src]."), \
			span_notice("I unlock [src]."))
		playsound(src, unlocksound, 100)
		locked = 0
	else
		user.visible_message(span_warning("[user] locks [src]."), \
			span_notice("I lock [src]."))
		playsound(src, locksound, 100)
		locked = 1

/obj/structure/englauncher/proc/launcher_rattle()
	playsound(src, rattlesound, 100)
	var/oldx = pixel_x
	animate(src, pixel_x = oldx+1, time = 0.5)
	animate(pixel_x = oldx-1, time = 0.5)
	animate(pixel_x = oldx, time = 0.5)

//pop things out when destroyed.
/obj/structure/englauncher/Destroy()
	if(containment)
		playsound(src, 'sound/misc/hiss.ogg', 100, FALSE, -1)
		containment.forceMove(get_turf(src))
		containment = null
	if(ammo)
		playsound(src, 'sound/misc/hiss.ogg', 100, FALSE, -1)
		ammo.forceMove(get_turf(src))
		ammo = null
	return ..()

/obj/structure/floordoor
	name = "floorhatch"
	desc = "A handy floor hatch for people who need privacy upstairs."
	icon = 'icons/roguetown/misc/structure.dmi'
	icon_state = "floorhatch1"
	density = FALSE
	anchored = TRUE
	layer = ABOVE_OPEN_TURF_LAYER
	obj_flags = CAN_BE_HIT | BLOCK_Z_OUT_DOWN | BLOCK_Z_IN_UP
	var/togg = FALSE
	var/base_state = "floorhatch"
	max_integrity = 0
	redstone_structure = TRUE
/*
/obj/structure/floordoor/Initialize(mapload)
	AddComponent(/datum/component/squeak, list('sound/foley/footsteps/FTMET_A1.ogg','sound/foley/footsteps/FTMET_A2.ogg','sound/foley/footsteps/FTMET_A3.ogg','sound/foley/footsteps/FTMET_A4.ogg'), 100)
	return ..()
*/
/obj/structure/floordoor/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("A skilled Engineer could use a wrench to link this to a device.")
	. += span_info("The Master of the Guild of Craft can unlink devices from each other by using their special wrench.")

/obj/structure/floordoor/obj_break(damage_flag)
	set_is_platform(FALSE)
	obj_flags &= ~BLOCK_Z_IN_UP
	..()

/obj/structure/floordoor/redstone_triggered(mob/user)
	if(obj_broken)
		return
	togg = !togg
	if(togg)
		icon_state = "[base_state]0"
		set_is_platform(FALSE)
		obj_flags &= ~BLOCK_Z_IN_UP
		var/turf/T = loc
		if(istype(T))
			for(var/atom/movable/M in loc)
				T.Entered(M)
	else
		icon_state = "[base_state]1"
		set_is_platform(TRUE)
		obj_flags |= BLOCK_Z_IN_UP

/obj/structure/floordoor/open
	icon_state = "floorhatch0"
	base_state = "floorhatch"
	togg = TRUE
	obj_flags = null

/obj/structure/floordoor/gatehatch
	name = ""
	desc = ""
	base_state = "gatehatch"
	icon_state = "gatehatch1"
	var/changing_state = FALSE
	var/delay2open = 0
	var/delay2close = 0
	max_integrity = 0
	nomouseover = TRUE
	mouse_opacity = 0

/obj/structure/floordoor/gatehatch/Initialize(mapload)
	AddComponent(/datum/component/squeak, list('sound/foley/footsteps/FTMET_A1.ogg','sound/foley/footsteps/FTMET_A2.ogg','sound/foley/footsteps/FTMET_A3.ogg','sound/foley/footsteps/FTMET_A4.ogg'), 40)
	return ..()

/obj/structure/floordoor/gatehatch/redstone_triggered(mob/user)
	if(changing_state)
		return
	if(obj_broken)
		return
	changing_state = TRUE
	togg = !togg
	if(togg)
		sleep(delay2open)
		icon_state = "[base_state]0"
		set_is_platform(FALSE)
		obj_flags &= ~BLOCK_Z_IN_UP
		var/turf/T = loc
		if(istype(T))
			for(var/atom/movable/M in loc)
				T.Entered(M)
		sleep(40-delay2open)
		changing_state = FALSE
	else
		sleep(delay2close)
		icon_state = "[base_state]1"
		set_is_platform(TRUE)
		obj_flags |= BLOCK_Z_IN_UP
		sleep(40-delay2close)
		changing_state = FALSE

/obj/structure/floordoor/gatehatch/inner
	delay2open = 10
	delay2close = 30

/obj/structure/floordoor/gatehatch/outer
	delay2open = 30
	delay2close = 10

/obj/structure/floordoor/attackby(obj/item/I, mob/user, params)
	. = ..()
	var/obj/item/held = user.get_active_held_item()
	if(user.used_intent.type == /datum/intent/chisel)
		if (user.get_skill_level(/datum/skill/craft/engineering) <= 3)
			to_chat(user, span_warning("I need more skill to carve a name into this hatch."))
			return
		playsound(user, 'sound/misc/wood_saw.ogg', 100, TRUE)
		user.visible_message("<span class='info'>[user] Carves a name into the plate.</span>")
		if(do_after(user, 10))
			var/hatchname
			hatchname = sanitize(input(user, "What name would you like to carve into the hatch?"))
			if (hatchname)
				name = hatchname + "(hatch)"
				desc = "a hatch with a name carved into it"
			else
				name = ""
				desc = "a hatch with a carving scratched out"
			playsound(user, 'sound/misc/wood_saw.ogg', 100, TRUE)
		return
	else if(istype(held, /obj/item/rogueweapon/chisel/assembly))
		to_chat(user, span_warning("You must use both hands to rename the plate."))

/obj/structure/kybraxor
	name = "Kybraxor the Devourer"
	desc = "The mad duke's hungriest pet."
	density = FALSE
	nomouseover = TRUE
	icon = 'icons/roguetown/misc/96x96.dmi'
	icon_state = "kybraxor1"
	redstone_id = "gatelava"
	var/openn = FALSE
	var/changing_state = FALSE
	layer = ABOVE_OPEN_TURF_LAYER
	max_integrity = 0

/obj/structure/kybraxor/redstone_triggered(mob/user)
	if(changing_state)
		return
	if(obj_broken)
		return
	changing_state = TRUE
	openn = !openn
	if(openn)
		playsound(src, 'sound/misc/kybraxorop.ogg', 100, FALSE)
		flick("kybraxoropening",src)
		sleep(40)
		icon_state = "kybraxor0"
		changing_state = FALSE
	else
		playsound(src, 'sound/misc/kybraxor.ogg', 100, FALSE)
		flick("kybraxorclosing",src)
		sleep(40)
		icon_state = "kybraxor1"
		changing_state = FALSE

/obj/structure/kybraxor/psy
	name = "Kybraxor the Vaultkeeper"
	redstone_id = "swamp_psy_dungeon"
