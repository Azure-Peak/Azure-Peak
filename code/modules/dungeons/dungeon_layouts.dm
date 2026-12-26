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

/obj/structure/fluff/traveltile/dungeon/unknown_portal/New(loc, ...)
	SSdungeons.unknown_portals += src
	return ..()

/obj/structure/fluff/traveltile/dungeon/unknown_portal/Destroy()
	SSdungeons.unknown_portals -= src
	return ..()

/obj/structure/fluff/traveltile/dungeon/pocket_exit
	aportalid = null
	aportalgoesto = null

/obj/structure/fluff/traveltile/dungeon/pocket_exit/graggar
	name = "portal"
	desc = null
	icon = 'icons/roguetown/misc/structure.dmi'
	icon_state = "graggarportal"
	bound_width = 32
