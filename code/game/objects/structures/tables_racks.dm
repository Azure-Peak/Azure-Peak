/* Tables and Racks
 * Contains:
 *		Tables
 *		Glass Tables
 *		Wooden Tables
 *		Reinforced Tables
 *		Racks
 *		Rack Parts
 */

/*
 * Tables
 */

/obj/structure/table
	name = "table"
	desc = "A constructed table for putting things on."
	icon_state = "table"
	density = TRUE
	anchored = TRUE
	layer = TABLE_LAYER
	climbable = TRUE
	pass_flags = LETPASSTHROW //You can throw objects over this, despite it's density.")
	drag_slowdown = 5 //can move it up to 10 if this is too low
	var/frame
	var/framestack
	var/buildstack
	var/busy = FALSE
	var/buildstackamount = 1
	var/framestackamount = 2
	var/deconstruction_ready = 1
	max_integrity = 100
	integrity_failure = 0.33
	smooth = SMOOTH_TRUE
	canSmoothWith = list(/obj/structure/table)
	destroy_sound = 'sound/combat/hits/onwood/destroyfurniture.ogg'
	attacked_sound = list('sound/combat/hits/onwood/woodimpact (1).ogg','sound/combat/hits/onwood/woodimpact (2).ogg')
	blade_dulling = DULLING_BASHCHOP
	debris = list(/obj/item/grown/log/tree/small = 1)
	hidingspot = TRUE
	var/mob/living/hiddenguy = null // So we can find them with fixed eye search
	var/stakeable = TRUE

/proc/has_table_surface(location)
	return !!get_table_surface(location)

/proc/get_table_surface(location)
	if(!location)
		return null
	return (locate(/obj/structure/table) in location) || (locate(/obj/structure/flora/roguetree/stump) in location)

/obj/structure/table/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Some structures can be used as hiding places. Toggle the 'SNEAK' button on your HUD, then click the structure to hide in it. You can stop hiding by clicking the structure again, or by moving out of it.")
	if(stakeable)
		. += span_info("This table can be unanchored to be dragged around. Left click it with a stake on combat mode to toggle anchoring.")
/obj/structure/table/examine(mob/user)
	. = ..()
//	. += deconstruction_hints(user)

/obj/structure/table/proc/deconstruction_hints(mob/user)
	return span_notice("The top is <b>screwed</b> on, but the main <b>bolts</b> are also visible.")

/obj/structure/table/update_icon()
	if(smooth)
		queue_smooth(src)
		queue_smooth_neighbors(src)

/obj/structure/table/narsie_act()
	var/atom/A = loc
	qdel(src)
	new /obj/structure/table/wood(A)

/obj/structure/table/attack_hand(mob/living/user)
	if(user.m_intent == MOVE_INTENT_SNEAK)
		var/turf/T = get_turf(src)
		for(var/obj/structure/bars/B in T)
			to_chat(user, span_warning("I can't fit down there with the bars in the way!"))
			return
		for(var/obj/structure/mineral_door/wood/deadbolt/shutter/b in T)
			if(!b.door_opened)
				to_chat(user, span_warning("I can't fit down there with the shutter in the way!"))
				return
		hideinside(user)
		return
	if(Adjacent(user) && user.pulling)
		if(isliving(user.pulling))
			var/mob/living/pushed_mob = user.pulling
			if(pushed_mob.buckled)
				to_chat(user, span_warning("[pushed_mob] is on [pushed_mob.buckled]!"))
				return
			if(user.used_intent.type == INTENT_GRAB)
				if(user.grab_state < GRAB_AGGRESSIVE)
					to_chat(user, span_warning("I need a better grip to do that!"))
					return
				if(user.grab_state >= GRAB_NECK)
					tableheadsmash(user, pushed_mob)
				else
					tablepush(user, pushed_mob)
			if(user.used_intent.type == INTENT_HELP)
				pushed_mob.visible_message(span_notice("[user] begins to place [pushed_mob] onto [src]..."), \
									span_danger("[user] begins to place [pushed_mob] onto [src]..."))
				if(do_after(user, 35, target = pushed_mob))
					tableplace(user, pushed_mob)
				else
					return
			user.stop_pulling()
		else if(user.pulling.pass_flags & PASSTABLE)
			user.Move_Pulled(src)
			if (user.pulling.loc == loc)
				user.visible_message(span_notice("[user] places [user.pulling] onto [src]."),
					span_notice("I place [user.pulling] onto [src]."))
				user.stop_pulling()
	return ..()

/obj/structure/table/proc/hideinside(mob/living/user)

	if(user.has_status_effect(/datum/status_effect/debuff/thiefalert))
		to_chat(user, span_warning("I am too rattled to do this! Carkshite! I need to RUN!"))
		return
	if(user.is_in_combat())
		return

	var/sneak_level = user.get_skill_level(/datum/skill/misc/sneaking) || 0
	var/sneaktime = max(10, 45 - (sneak_level * 5))	// 1.5 seconds at Legendary.
	if(user.loc == src)
		unhide(user)
		return
	if(occupied)
		to_chat(user, span_warning("Someone is already hiding under [src]!"))
		return
	if(!do_after(user, sneaktime, target = src))
		return
	if(!QDELETED(src) && !isturf(loc))//prevents folding tables from nullspacing people
		return
	user.forceMove(src)
	occupied = TRUE
	hiddenguy = user
	to_chat(user, span_warning("I hide under [src]!"))

/obj/structure/table/proc/unhide(mob/living/user)
	var/turf/T = get_turf(src)
	if(!T) return
	user.forceMove(T)
	occupied = FALSE
	hiddenguy = null
	to_chat(user, span_warning("I come out from under [src]!"))

/obj/structure/table/relaymove(mob/user)
	if(user.loc == src)
		unhide(user)

/obj/structure/table/attack_tk()
	return FALSE

/obj/structure/table/CanPass(atom/movable/mover, turf/target)
	if(istype(mover) && (mover.pass_flags & PASSTABLE))
		return 1
	if(mover.throwing)
		return 1
	if(has_table_surface(get_turf(mover)))
		return 1
	else
		return !density

/obj/structure/table/CanAStarPass(ID, dir, caller)
	. = ..()
	if(ismovableatom(caller))
		var/atom/movable/mover = caller
		. ||= (mover.pass_flags & PASSTABLE)

/obj/structure/table/proc/tableplace(mob/living/user, mob/living/pushed_mob)
	pushed_mob.forceMove(loc)
	pushed_mob.set_resting(TRUE, TRUE)
	pushed_mob.visible_message(span_notice("[user] places [pushed_mob] onto [src]."), \
								span_notice("[user] places [pushed_mob] onto [src]."))
	log_combat(user, pushed_mob, "places", null, "onto [src]")

/obj/structure/table/proc/tablepush(mob/living/user, mob/living/pushed_mob)
	if(HAS_TRAIT(user, TRAIT_PACIFISM))
		to_chat(user, span_danger("Throwing [pushed_mob] onto the table might hurt them!"))
		return
	if(HAS_TRAIT(user, TRAIT_DEADITE)) //Deadites are too stupid to do this.
		to_chat(user, span_warning("...what?"))
		return
	var/added_passtable = FALSE
	if(!(pushed_mob.pass_flags & PASSTABLE))
		added_passtable = TRUE
		pushed_mob.pass_flags |= PASSTABLE
	pushed_mob.Move(src.loc)
	if(added_passtable)
		pushed_mob.pass_flags &= ~PASSTABLE
	if(pushed_mob.loc != loc) //Something prevented the tabling
		return
	pushed_mob.Knockdown(30)
	pushed_mob.apply_damage(10, BRUTE)
	pushed_mob.apply_damage(40, STAMINA)
	if(user.mind?.martial_art.smashes_tables && user.mind?.martial_art.can_use(user))
		deconstruct(FALSE)
	playsound(pushed_mob, "sound/effects/tableslam.ogg", 90, TRUE)
	pushed_mob.visible_message(span_danger("[user] slams [pushed_mob] onto \the [src]!"), \
								span_danger("[user] slams you onto \the [src]!"))
	log_combat(user, pushed_mob, "tabled", null, "onto [src]")

/obj/structure/table/proc/tableheadsmash(mob/living/user, mob/living/pushed_mob)
	pushed_mob.Knockdown(30)
	pushed_mob.apply_damage(40, BRUTE, BODY_ZONE_HEAD)
	pushed_mob.apply_damage(60, STAMINA)
	take_damage(50)
	if(user.mind?.martial_art.smashes_tables && user.mind?.martial_art.can_use(user))
		deconstruct(FALSE)
	playsound(pushed_mob, "sound/effects/tableheadsmash.ogg", 90, TRUE)
	pushed_mob.visible_message(span_danger("[user] smashes [pushed_mob]'s head against \the [src]!"),
								span_danger("[user] smashes your head against \the [src]"))
	log_combat(user, pushed_mob, "head slammed", null, "against [src]")

/obj/structure/table/attackby(obj/item/I, mob/user, params)
	if(!(flags_1 & NODECONSTRUCT_1))
		if(I.tool_behaviour == TOOL_SCREWDRIVER && deconstruction_ready)
			to_chat(user, span_notice("I start disassembling [src]..."))
			if(I.use_tool(src, user, 20, volume=50))
				deconstruct(TRUE)
			return

		if(I.tool_behaviour == TOOL_WRENCH && deconstruction_ready)
			to_chat(user, span_notice("I start deconstructing [src]..."))
			if(I.use_tool(src, user, 40, volume=50))
				playsound(src.loc, 'sound/blank.ogg', 50, TRUE)
				deconstruct(TRUE, 1)
			return

	if(istype(I, /obj/item/storage/bag/tray))
		var/obj/item/storage/bag/tray/T = I
		if(T.contents.len > 0) // If the tray isn't empty
			SEND_SIGNAL(I, COMSIG_TRY_STORAGE_QUICK_EMPTY, drop_location())
			user.visible_message(span_notice("[user] empties [I] on [src]."))
			return
		// If the tray IS empty, continue on (tray will be placed on the table like other items)

	if(!user.cmode)
		if(!(I.item_flags & ABSTRACT))
			if(user.transferItemToLoc(I, drop_location(), silent = FALSE))
				var/list/click_params = params2list(params)
				//Center the icon where the user clicked.
				if(!click_params || !click_params["icon-x"] || !click_params["icon-y"])
					return
				//Clamp it so that the icon never moves more than 16 pixels in either direction (thus leaving the table turf)
				I.pixel_x = initial(I.pixel_x) += CLAMP(text2num(click_params["icon-x"]) - 16, -(world.icon_size/2), world.icon_size/2)
				I.pixel_y = initial(I.pixel_y) += CLAMP(text2num(click_params["icon-y"]) - 16, -(world.icon_size/2), world.icon_size/2)
				return 1

	if(stakeable)
		if(istype(I, /obj/item/grown/log/tree/stake))
			if(hiddenguy)
				to_chat(user, span_warning("Someone is hiding under there!"))
				return
			if(anchored)
				anchored = FALSE
				to_chat(user, span_warning("[src] can now be moved."))
			else
				anchored = TRUE
				to_chat(user, span_warning("You anchor [src]."))
			playsound(src,pick('sound/foley/woodclimb.ogg'), 100, TRUE)
			return
	..()

	return ..()

/obj/structure/table/ongive(mob/user, params)
	var/obj/item/I = user.get_active_held_item()
	if(I)
		if(!(I.item_flags & ABSTRACT))
			if(user.transferItemToLoc(I, drop_location(), silent = FALSE))
				var/list/click_params = params2list(params)
				//Center the icon where the user clicked.
				if(!click_params || !click_params["icon-x"] || !click_params["icon-y"])
					return
				//Clamp it so that the icon never moves more than 16 pixels in either direction (thus leaving the table turf)
				I.pixel_x = initial(I.pixel_x) += CLAMP(text2num(click_params["icon-x"]) - 16, -(world.icon_size/2), world.icon_size/2)
				I.pixel_y = initial(I.pixel_y) += CLAMP(text2num(click_params["icon-y"]) - 16, -(world.icon_size/2), world.icon_size/2)
				return 1

/obj/structure/table/deconstruct(disassembled = TRUE, wrench_disassembly = 0)
	if(disassembled)
		if(!(flags_1 & NODECONSTRUCT_1))
			var/turf/T = get_turf(src)
			if(buildstack)
				new buildstack(T, buildstackamount)
			if(!wrench_disassembly)
				new frame(T)
			else
				new framestack(T, framestackamount)
	qdel(src)

/*
 * Wooden tables
 */

/obj/structure/table/wood
	name = "wooden table"
	jump_landing_sound = 'sound/foley/jumpland/woodland.wav'
	icon = 'icons/roguetown/misc/tables.dmi'
	icon_state = "tablewood"
	resistance_flags = FLAMMABLE
	max_integrity = 70
	smooth = 0
	climb_offset = 10
	buildstack = /obj/item/natural/wood/plank

/obj/structure/table/wood/crafted/Initialize(mapload)
	. = ..()
	icon_state = "tablewood1"

/obj/structure/table/wood/narsie_act(total_override = TRUE)
	if(!total_override)
		..()

/obj/structure/table/wood/poor
	icon_state = "tablewood1"

/obj/structure/table/wood/poor/alt
	icon_state = "tablewood2"

/obj/structure/table/wood/poor/alt_alt
	icon_state = "tablewood3"

/obj/structure/table/wood/large_table
	icon_state = "largetable"
	stakeable = FALSE

/obj/structure/table/wood/large_table/south_west
	dir = 10

/obj/structure/table/wood/large_table/south_east
	dir = 6

/obj/structure/table/wood/large_table/north_west
	dir = 9

/obj/structure/table/wood/large_table/north_east
	dir = 5

/obj/structure/table/wood/large_table/middle_east
	dir = 4

/obj/structure/table/wood/large_table/middle_west
	dir = 8

/obj/structure/table/wood/large_table/middle
	dir = 4

/obj/structure/table/wood/large_table/north
	dir = 1

/obj/structure/table/wood/long_table
	icon_state = "longtable"
	stakeable = FALSE

/obj/structure/table/wood/long_table/right
	dir = 1

/obj/structure/table/wood/long_table/north_east
	dir = 4

/obj/structure/table/wood/long_table/east
	dir = 8

/obj/structure/table/wood/long_table/mid
	icon_state = "longtable_mid"

/obj/structure/table/wood/long_table/mid/alt
	icon_state = "longtable_mid"
	dir = 1

/obj/structure/table/wood/map
	icon_state = "map1"
	stakeable = FALSE

/obj/structure/table/wood/map/two
	icon_state = "map2"

/obj/structure/table/wood/map/three
	icon_state = "map3"

/obj/structure/table/wood/map/four
	icon_state = "map4"

/obj/structure/table/wood/map/five
	icon_state = "map5"

/obj/structure/table/wood/map/six
	icon_state = "map6"

/obj/structure/table/church
	name = "stone table"
	desc = "A surface made of stone, for putting things on."
	icon = 'icons/roguetown/misc/tables.dmi'
	icon_state = "churchtable"
	max_integrity = 300
	smooth = 0
	climb_offset = 10
	debris = list(/obj/item/natural/stone = 1)
	stakeable = FALSE

/obj/structure/table/church/OnCrafted(dirin, user)
	if(dirin == NORTH || dirin == SOUTH)
		icon_state = "churchtable_mid"
	. = ..()

/obj/structure/table/church/OnCrafted(dirin, user)
	if(dirin == EAST)
		icon_state = "churchtable_end"
	. = ..()

/obj/structure/table/church/alt
	icon_state = "churchtable_alt"

/obj/structure/table/church/end
	icon_state = "churchtable_end"

/obj/structure/table/church/end/alt
	icon_state = "churchtable_end_alt"

/obj/structure/table/church/end/alt/north
	icon_state = "churchtable_end_alt"
	dir = 1

/obj/structure/table/church/m
	icon = 'icons/roguetown/misc/tables.dmi'
	icon_state = "churchtable_mid"

/obj/structure/table/church/m/alt
	icon_state = "churchtable_mid_alt"

/obj/structure/table/finestone
	name = "fine stone table"
	desc = "A beautifully constructed stone table."
	icon = 'icons/roguetown/misc/tables.dmi'
	icon_state = "stonetable_small"
	max_integrity = 400
	smooth = 1
	canSmoothWith = list(/obj/structure/table/finestone)
	climb_offset = 10
	debris = list(/obj/item/natural/stoneblock = 1)
	var/smooth_icon = 'icons/obj/smooth_structures/stone_table.dmi'
	stakeable = FALSE

/obj/structure/table/finestone/Initialize(mapload)
	. = ..()
	icon = smooth_icon

/obj/structure/table/vtable
	name = "ancient wooden table"
	desc = "A table seemingly made of ancient, decrepit wood. It creaks when anything's put on it."
	icon = 'icons/roguetown/misc/tables.dmi'
	icon_state = "vtable"
	max_integrity = 300
	smooth = 0
	climb_offset = 10
	debris = list(/obj/item/grown/log/tree/small = 1)
	stakeable = FALSE

/obj/structure/table/vtable/v2
	icon = 'icons/roguetown/misc/tables.dmi'
	icon_state = "vtable2"
	debris = list(/obj/item/grown/log/tree/small = 1)

/obj/structure/table/fine
	name = "wooden table"
	desc = ""
	icon = 'icons/roguetown/misc/tables.dmi'
	icon_state = "tablefine"
	resistance_flags = FLAMMABLE
	max_integrity = 40
	smooth = 0
	debris = list(/obj/item/natural/wood/plank = 2)
	climb_offset = 10

/obj/structure/table/finer
	name = "wooden table"
	desc = ""
	icon = 'icons/roguetown/misc/tables.dmi'
	icon_state = "tablefine2"

/obj/structure/table/cooling //cooling table made by artificers
	name = "Cooling Table"
	desc = "Used to keep your food cool and rot free"
	icon = 'icons/roguetown/misc/tables.dmi'
	icon_state = "tablewood_alt"
	resistance_flags = FLAMMABLE
	max_integrity = 40 //making this weak, its fragile
	smooth = 0
	debris = list(/obj/item/natural/wood/plank, /obj/item/roguegear)
	climb_offset = 10
	stakeable = FALSE



/obj/structure/table/wood/poker/narsie_act()
	..(FALSE)

/obj/structure/table/wood/fancy
	name = "fancy table"
	desc = "A table draped with beautiful silks! Try not to stain it."
	icon = 'icons/obj/structures.dmi'
	icon_state = "fancy_table"
	smooth = 1
	canSmoothWith = list(/obj/structure/table/wood/fancy,
		/obj/structure/table/wood/fancy/black,
		/obj/structure/table/wood/fancy/blue,
		/obj/structure/table/wood/fancy/cyan,
		/obj/structure/table/wood/fancy/green,
		/obj/structure/table/wood/fancy/orange,
		/obj/structure/table/wood/fancy/purple,
		/obj/structure/table/wood/fancy/red,
		/obj/structure/table/wood/fancy/royalblack,
		/obj/structure/table/wood/fancy/royalblue,
		/obj/structure/table/wood/fancy/navy)
	var/smooth_icon = 'icons/obj/smooth_structures/fancy_table.dmi' // see Initialize()

/obj/structure/table/wood/fancy/Initialize(mapload)
	. = ..()
	// Needs to be set dynamically because table smooth sprites are 32x34,
	// which the editor treats as a two-tile-tall object. The sprites are that
	// size so that the north/south corners look nice - examine the detail on
	// the sprites in the editor to see why.
	icon = smooth_icon

/obj/structure/table/wood/fancy/black
	icon_state = "fancy_table_black"
	smooth_icon = 'icons/obj/smooth_structures/fancy_table_black.dmi'

/obj/structure/table/wood/fancy/blue
	icon_state = "fancy_table_blue"
	smooth_icon = 'icons/obj/smooth_structures/fancy_table_blue.dmi'

/obj/structure/table/wood/fancy/cyan
	icon_state = "fancy_table_cyan"
	smooth_icon = 'icons/obj/smooth_structures/fancy_table_cyan.dmi'

/obj/structure/table/wood/fancy/green
	icon_state = "fancy_table_green"
	smooth_icon = 'icons/obj/smooth_structures/fancy_table_green.dmi'

/obj/structure/table/wood/fancy/orange
	icon_state = "fancy_table_orange"
	smooth_icon = 'icons/obj/smooth_structures/fancy_table_orange.dmi'

/obj/structure/table/wood/fancy/purple
	icon_state = "fancy_table_purple"
	smooth_icon = 'icons/obj/smooth_structures/fancy_table_purple.dmi'

/obj/structure/table/wood/fancy/red
	icon_state = "fancy_table_red"
	smooth_icon = 'icons/obj/smooth_structures/fancy_table_red.dmi'

/obj/structure/table/wood/fancy/royalblack
	icon_state = "fancy_table_royalblack"
	smooth_icon = 'icons/obj/smooth_structures/fancy_table_royalblack.dmi'

/obj/structure/table/wood/fancy/royalblue
	icon_state = "fancy_table_royalblue"
	smooth_icon = 'icons/obj/smooth_structures/fancy_table_royalblue.dmi'

/obj/structure/table/wood/betting
	name = "betting table"
	desc = "A table lined with cloth and edged with timber to prevent things falling off."
	icon = 'icons/obj/structures.dmi'
	icon_state = "betting_table"
	smooth = 1
	canSmoothWith = list(/obj/structure/table/wood/betting)
	var/smooth_icon = 'icons/obj/smooth_structures/betting_table.dmi' // see Initialize()

/obj/structure/table/wood/betting/Initialize(mapload)
	. = ..()
	icon = smooth_icon

/obj/structure/table/wood/folding
	name = "folding table"
	desc = "A folding table, useful for setting up a temporary workspace."
	icon = 'icons/roguetown/misc/gadgets.dmi'
	icon_state = "foldingtableDeployed"
	resistance_flags = FLAMMABLE
	max_integrity = 50
	smooth = 0
	debris = list(/obj/item/natural/wood/plank = 1)
	climbable = TRUE
	climb_offset = 10
	stakeable = FALSE

/obj/structure/table/wood/folding/examine()
	. = ..()
	. += span_blue("Right-Click to fold the table.")

/obj/structure/table/wood/folding/attack_right(mob/user)
	if(..())
		return TRUE
	user.visible_message(span_notice("[user] folds [src]."), span_notice("You fold [src]."))
	new /obj/item/folding_table_stored(drop_location())
	qdel(src)
	return TRUE

/*
 * Racks
 */
/obj/structure/rack
	name = "rack"
	desc = "A rack, for putting things on."
	icon = 'icons/obj/objects.dmi'
	icon_state = "rack"
	layer = TABLE_LAYER
	density = TRUE
	anchored = TRUE
	pass_flags = LETPASSTHROW //You can throw objects over this, despite it's density.
	max_integrity = 40
	destroy_sound = 'sound/combat/hits/onwood/destroyfurniture.ogg'
	attacked_sound = list('sound/combat/hits/onwood/woodimpact (1).ogg','sound/combat/hits/onwood/woodimpact (2).ogg')
	blade_dulling = DULLING_BASHCHOP

/obj/structure/rack/examine(mob/user)
	. = ..()
// += span_notice("It's held together by a couple of <b>bolts</b>.")

/obj/structure/rack/CanPass(atom/movable/mover, turf/target)
	if(src.density == 0) //Because broken racks -Agouri |TODO: SPRITE!|
		return 1
	if(istype(mover) && (mover.pass_flags & PASSTABLE))
		return 1
	else
		return 0

/obj/structure/rack/CanAStarPass(ID, dir, caller)
	. = ..()
	if(ismovableatom(caller))
		var/atom/movable/mover = caller
		. ||= (mover.pass_flags & PASSTABLE)

/obj/structure/rack/MouseDrop_T(obj/O, mob/user)
	. = ..()
	if ((!( istype(O, /obj/item) ) || user.get_active_held_item() != O))
		return
	if(!user.dropItemToGround(O))
		return
	if(O.loc != src.loc)
		step(O, get_dir(O, src))

/obj/structure/rack/attackby(obj/item/W, mob/user, params)
	. = ..()
	if (W.tool_behaviour == TOOL_WRENCH && !(flags_1&NODECONSTRUCT_1) && user.used_intent.type != INTENT_HELP)
		W.play_tool_sound(src)
		deconstruct(TRUE)
		return

	if(!user.cmode)
		if(!(W.item_flags & ABSTRACT))
			if(user.transferItemToLoc(W, drop_location(), silent = FALSE))
				var/list/click_params = params2list(params)
				//Center the icon where the user clicked.
				if(!click_params || !click_params["icon-x"] || !click_params["icon-y"])
					return
				//Clamp it so that the icon never moves more than 16 pixels in either direction (thus leaving the table turf)
				W.pixel_x = initial(W.pixel_x) + CLAMP(pixel_x + text2num(click_params["icon-x"]) - 16, pixel_x + -(world.icon_size/2), pixel_x + world.icon_size/2)
				W.pixel_y = initial(W.pixel_y) + CLAMP(pixel_y + text2num(click_params["icon-y"]) - 16, pixel_y + -(world.icon_size/2), pixel_y + world.icon_size/2)
				return 1

/obj/structure/rack/rogue
	icon = 'icons/roguetown/misc/structure.dmi'
	icon_state = "rack"
	climbable = TRUE
	climb_offset = 10
	drag_slowdown = 5
	var/stakeable = TRUE

/obj/structure/rack/rogue/deconstruct(disassembled = TRUE)
	qdel(src)

/obj/structure/rack/rogue/get_mechanics_examine(mob/user)
	. = ..()
	if(stakeable)
		. += span_info("Left click the rack with a stake on combat mode to toggle anchoring.")

/obj/structure/rack/rogue/shelf
	icon = 'icons/roguetown/misc/structure.dmi'
	icon_state = "shelf"
	density = FALSE
	climbable = FALSE
	dir = SOUTH
	// These aren't dense, so they shouldn't have an offset!
	climb_offset = 0
	pixel_y = 32

/obj/structure/rack/rogue/shelf/wall
	icon = 'icons/roguetown/misc/structure.dmi'
	icon_state = "shelf"
	density = FALSE
	climbable = FALSE
	dir = SOUTH
	// These aren't dense, so they shouldn't have an offset!
	climb_offset = 0
	pixel_y = 32

/obj/structure/rack/rogue/shelf/wall/OnCrafted(dirin)
	pixel_x = 0
	pixel_y = 0
	switch(dirin)
		if(NORTH)
			pixel_y = 32
		if(SOUTH)
			pixel_y = -32
		if(EAST)
			pixel_x = 32
		if(WEST)
			pixel_x = -32
	. = ..()

/obj/structure/rack/rogue/shelf/big
	icon = 'icons/roguetown/misc/structure.dmi'
	icon_state = "shelf_big"
	dir = SOUTH
	pixel_y = 16

/obj/structure/rack/rogue/shelf/biggest
	icon_state = "shelf_biggest"
	pixel_y = 0
	// This isn't pixel-shifted, and therefore should be dense.
	density = TRUE
	climb_offset = 10

/obj/structure/rack/rogue/shelf/notdense // makes the wall mounted one less weird in a way, got downside of offset when loaded again tho
	density = FALSE
	pixel_y = 24
	stakeable = FALSE

// Necessary to avoid a critical bug with disappearing weapons.
/obj/structure/rack/rogue/attackby(obj/item/W, mob/user, params)
	if(!user.cmode)
		if(!(W.item_flags & ABSTRACT))
			if(user.transferItemToLoc(W, drop_location(), silent = FALSE))
				var/list/click_params = params2list(params)
				if(!click_params || !click_params["icon-x"] || !click_params["icon-y"])
					return
				W.pixel_x = initial(W.pixel_x) + CLAMP(pixel_x + text2num(click_params["icon-x"]) - 16, pixel_x + -(world.icon_size/2), pixel_x + world.icon_size/2)
				W.pixel_y = initial(W.pixel_y) + CLAMP(pixel_y + text2num(click_params["icon-y"]) - 16, pixel_y + -(world.icon_size/2), pixel_y + world.icon_size/2)
				return 1
	else
		. = ..()

	if(stakeable)
		if(istype(W, /obj/item/grown/log/tree/stake))
			if(anchored)
				anchored = FALSE
				to_chat(user, span_warning("[src] can now be moved."))
			else
				anchored = TRUE
				to_chat(user, span_warning("You anchor [src]."))
			playsound(src,pick('sound/foley/woodclimb.ogg'), 100, TRUE)
			return
		..()


/obj/structure/table/optable
	name = "operating table"
	desc = "A table used for performing surgery on. Not the most comfortable."
	icon = 'icons/obj/surgery.dmi'
	icon_state = "optable"
	smooth = SMOOTH_FALSE
	can_buckle = 1
	buckle_lying = -1
	buckle_requires_restraints = 1
	var/mob/living/carbon/human/patient = null

/obj/structure/table/optable/Initialize(mapload)
	. = ..()

/obj/structure/table/optable/tablepush(mob/living/user, mob/living/pushed_mob)
	pushed_mob.forceMove(loc)
	pushed_mob.set_resting(TRUE, TRUE)
	visible_message("<span class='notice'>[user] has laid [pushed_mob] on [src].</span>")
	check_patient()

/obj/structure/table/optable/proc/check_patient()
	var/mob/living/carbon/human/M = locate(/mob/living/carbon/human, loc)
	if(M)
		if(M.resting)
			patient = M
			return TRUE
	else
		patient = null
		return FALSE

/obj/structure/table/wood/smooth
	icon = 'icons/obj/smooth_structures/tablewood_smooth.dmi'
	icon_state = "tablewood_smooth"
	smooth = SMOOTH_TRUE
	canSmoothWith = list(/obj/structure/table/wood/smooth)

/obj/structure/table/wood/cloth
	name = "cloth-draped wooden table"
	desc = "A sturdy wooden table covered with a linen cloth."
	icon_state = "tablewood_brown"

/obj/structure/table/wood/cloth/beige
	icon_state = "tablewood_beige"

/obj/structure/table/wood/cloth/red
	icon_state = "tablewood_red"

/obj/structure/table/wood/cloth/blue
	icon_state = "tablewood_blue"

/obj/structure/table/wood/cloth/green
	icon_state = "tablewood_green"

/obj/structure/table/wood/cloth/purple
	icon_state = "tablewood_purple"

/obj/structure/table/wood/round
	icon_state = "tablewood_round"

/obj/structure/table/wood/fancy/navy
	icon_state = "fancy_table_navy"
	smooth_icon = 'icons/obj/smooth_structures/fancy_table_navy.dmi'
