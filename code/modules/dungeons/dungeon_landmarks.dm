/obj/effect/landmark/dungeon_boss
	name = "dungeon boss"

/obj/effect/landmark/dungeon_guard
	name = "dungeon guard"
	var/ranged = FALSE

/obj/effect/landmark/dungeon_guard/proc/get_spawn_turfs()
	var/turf/origin = get_turf(src)
	. = list(origin)
	for(var/turf/open/neighbor in shuffle(orange(1, origin)))
		if(get_area(neighbor) == get_area(origin) && !neighbor.is_blocked_turf())
			. += neighbor

/obj/effect/landmark/dungeon_guard/ranged
	name = "dungeon ranged guard"
	ranged = TRUE
