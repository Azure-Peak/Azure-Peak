/datum/map_template/dungeon_layout
	name = "Dungeon Layout"
	id = "dungeon_layout"

/datum/dungeon_layout_level
	var/bottom_z
	var/floors
	var/next_x = 2
	var/row_top
	var/row_height = 0

/datum/dungeon_layout_level/New(bottom_z, floors)
	..()
	src.bottom_z = bottom_z
	src.floors = floors
	row_top = world.maxy - 1

/datum/dungeon_layout_level/proc/place(datum/map_template/dungeon_layout/layout)
	if(layout.floors > floors)
		return null
	var/x = next_x
	var/top = row_top
	var/tallest = row_height
	if(x + layout.width > world.maxx && x > 2)
		x = 2
		top -= tallest + DUNGEON_LAYOUT_MARGIN
		tallest = 0
	var/y = top - layout.height + 1
	if(y < 2 || x + layout.width > world.maxx)
		return null
	if(!is_empty(x, y, layout.width, layout.height))
		return null
	next_x = x + layout.width + DUNGEON_LAYOUT_MARGIN
	row_top = top
	row_height = max(tallest, layout.height)
	return locate(x, y, bottom_z)

/datum/dungeon_layout_level/proc/is_empty(x, y, width, height)
	var/turf/low_corner = locate(max(x - DUNGEON_LAYOUT_MARGIN, 1), max(y - DUNGEON_LAYOUT_MARGIN, 1), bottom_z)
	var/turf/high_corner = locate(min(x + width - 1 + DUNGEON_LAYOUT_MARGIN, world.maxx), min(y + height - 1 + DUNGEON_LAYOUT_MARGIN, world.maxy), bottom_z + floors - 1)
	for(var/turf/tile as anything in block(low_corner, high_corner))
		if(tile.type != world.turf)
			return FALSE
	return TRUE

/obj/structure/fluff/traveltile/dungeon/unknown_portal
	name = "Portal to an Unknown Dungeon"
	aportalid = null
	aportalgoesto = null
	var/dungeon_type
	var/rough_location
	var/datum/dungeon/dungeon

/obj/structure/fluff/traveltile/dungeon/unknown_portal/orc_arena
	dungeon_type = /datum/dungeon/orc_arena

/obj/structure/fluff/traveltile/dungeon/unknown_portal/besieged_castle
	dungeon_type = /datum/dungeon/besieged_castle

/obj/structure/fluff/traveltile/dungeon/unknown_portal/New(loc, ...)
	SSdungeons.unknown_portals += src
	return ..()

/obj/structure/fluff/traveltile/dungeon/unknown_portal/Destroy()
	SSdungeons.unknown_portals -= src
	if(dungeon)
		dungeon.portal = null
		dungeon = null
	return ..()

/obj/structure/fluff/traveltile/dungeon/unknown_portal/proc/get_front_turf()
	var/turf/home = get_turf(src)
	if(!home.density)
		return home
	for(var/offset in list(1, 0, 2, -1))
		var/turf/front = locate(home.x + offset, home.y - 1, home.z)
		if(front && !front.density)
			return front
	return home

/obj/structure/fluff/traveltile/dungeon/unknown_portal/proc/get_rough_location(threat_region)
	if(!threat_region)
		return null
	var/low_x = x
	var/high_x = x
	var/low_y = y
	var/high_y = y
	for(var/area/region_area as anything in GLOB.areas)
		if(region_area.threat_region != threat_region)
			continue
		for(var/turf/tile in region_area)
			if(tile.z != z)
				continue
			low_x = min(low_x, tile.x)
			high_x = max(high_x, tile.x)
			low_y = min(low_y, tile.y)
			high_y = max(high_y, tile.y)
	var/third_x = (high_x - low_x) / 3
	var/third_y = (high_y - low_y) / 3
	var/direction = NONE
	if(x > high_x - third_x)
		direction |= EAST
	else if(x < low_x + third_x)
		direction |= WEST
	if(y > high_y - third_y)
		direction |= NORTH
	else if(y < low_y + third_y)
		direction |= SOUTH
	return direction ? capitalize(dir2text(direction)) : "Center"

/obj/structure/fluff/traveltile/dungeon/unknown_portal/get_mechanics_examine(mob/user)
	. = ..()
	if(dungeon)
		. += span_info("The leader of the fellowship must spend [DisplayTimeText(DUNGEON_OPEN_TIME)] opening the portal. Nobody can enter while in combat.")
		. += span_info("You have [DisplayTimeText(DUNGEON_RUN_TIME + DUNGEON_RUN_WARNING)] total to clear a ruin before you are booted out, regardless of success.")
		. += span_info("A ruin is considered cleared once its owner is killed.")
		. += span_info("Upon clearing a ruin, you have [DisplayTimeText(DUNGEON_LOOT_TIME)] to take any spoils to the [DUNGEON_RETURN_RANGE * 2 + 1]x[DUNGEON_RETURN_RANGE * 2 + 1] area at the entrance. You, and anything except stationary structures near there, will be taken out.")
		. += span_info("Only the fellowship leader can activate the return portal, after [DisplayTimeText(DUNGEON_RETURN_TIME)].")
		. += span_info("Clearing a ruin will lower the threat in the region it is in.")
		. += span_info("A ruin will regenerate and can be raided by another party [DisplayTimeText(dungeon.reoccupy_delay)] after it is cleared.")
		. += span_info("After clearing a ruin, or being wiped out, the fellowship within will be tossed outside into a random Forlorne spot with the spoils on their body.")

/obj/structure/fluff/traveltile/dungeon/unknown_portal/can_go(atom/movable/AM)
	. = ..()
	if(!. || !dungeon)
		return
	var/block_reason = dungeon.get_entry_block(AM)
	if(block_reason)
		to_chat(AM, span_warning(block_reason))
		return FALSE

/obj/structure/fluff/traveltile/dungeon/unknown_portal/try_living_travel(obj/structure/fluff/traveltile/T, mob/living/L)
	if(!dungeon || length(dungeon.party))
		return ..()
	if(L.doing || L.pulledby || !can_go(L))
		return FALSE
	L.visible_message(span_warning("[L] begins to open [src]!"), span_notice("I begin to open [src]..."))
	if(!do_after(L, DUNGEON_OPEN_TIME, needhand = FALSE, target = src, extra_checks = CALLBACK(dungeon, TYPE_PROC_REF(/datum/dungeon, can_enter), L)))
		var/block_reason = dungeon.get_entry_block(L)
		if(block_reason)
			to_chat(L, span_warning(block_reason))
		return FALSE
	if(L.pulledby)
		to_chat(L, span_warning("I can't go, something's holding onto me."))
		return FALSE
	perform_travel(T, L)
	return TRUE

/obj/structure/fluff/traveltile/dungeon/unknown_portal/perform_travel(obj/structure/fluff/traveltile/T, mob/living/L)
	if(!dungeon)
		return ..()
	var/block_reason = dungeon.get_entry_block(L)
	if(block_reason)
		to_chat(L, span_warning(block_reason))
		return
	var/list/passengers = get_passengers(L)
	for(var/mob/living/carbon/human/passenger as anything in passengers)
		if(passenger.is_in_combat() || !dungeon.is_eligible(passenger) || !is_in_party(passenger, L))
			to_chat(L, span_warning("[passenger] cannot enter the portal!"))
			return
	dungeon.enter_run(L)
	for(var/mob/living/carbon/human/passenger as anything in passengers)
		dungeon.enter_run(passenger)
	return ..()

/obj/structure/fluff/traveltile/dungeon/unknown_portal/proc/is_in_party(mob/living/passenger, mob/living/user)
	if(length(dungeon.party))
		return WEAKREF(passenger) in dungeon.party
	return user.current_fellowship.has_member(passenger)

/obj/structure/fluff/traveltile/dungeon/unknown_portal/proc/get_passengers(mob/living/user)
	. = list()
	var/list/carried = list(user)
	if(length(user.buckled_mobs))
		carried += user.buckled_mobs
	if(user.pulling)
		carried += user.pulling
		if(length(user.pulling.buckled_mobs))
			carried += user.pulling.buckled_mobs
	for(var/atom/movable/carrier as anything in carried)
		if(ishuman(carrier))
			. |= carrier
		for(var/mob/living/carbon/human/hidden in carrier.GetAllContents())
			. |= hidden
	. -= user

/obj/structure/fluff/traveltile/dungeon/pocket_exit
	aportalid = null
	aportalgoesto = null
	var/datum/dungeon/dungeon

/obj/structure/fluff/traveltile/dungeon/pocket_exit/Destroy()
	if(dungeon)
		dungeon.exit_portal = null
		dungeon = null
	return ..()

/obj/structure/fluff/traveltile/dungeon/pocket_exit/get_mechanics_examine(mob/user)
	. = ..()
	if(dungeon)
		. += span_info("Upon clearing a ruin, you have [DisplayTimeText(DUNGEON_LOOT_TIME)] to take any spoils to the [DUNGEON_RETURN_RANGE * 2 + 1]x[DUNGEON_RETURN_RANGE * 2 + 1] area at the entrance. You, and anything except stationary structures near there, will be taken out.")
		. += span_info("Only the fellowship leader can activate the return portal, after [DisplayTimeText(DUNGEON_RETURN_TIME)].")

/obj/structure/fluff/traveltile/dungeon/pocket_exit/try_living_travel(obj/structure/fluff/traveltile/T, mob/living/L)
	if(!dungeon)
		return ..()
	if(L.doing || L.pulledby || !can_go(L))
		return FALSE
	var/block_reason = dungeon.get_return_block(L)
	if(block_reason)
		to_chat(L, span_warning(block_reason))
		return FALSE
	L.visible_message(span_warning("[L] begins to open [src]!"), span_notice("I begin to open [src]..."))
	if(!do_after(L, DUNGEON_RETURN_TIME, needhand = FALSE, target = src) || L.pulledby)
		return FALSE
	dungeon.open_return()
	return TRUE

/obj/structure/fluff/traveltile/dungeon/pocket_exit/small
	name = "portal"
	desc = null
	icon = 'icons/roguetown/misc/structure.dmi'
	icon_state = "shitportal"
	bound_width = 32

/obj/structure/fluff/traveltile/dungeon/pocket_exit/graggar
	name = "portal"
	desc = null
	icon = 'icons/roguetown/misc/structure.dmi'
	icon_state = "graggarportal"
	bound_width = 32
