/obj/effect/landmark/dungeon_boss
	name = "dungeon boss"
	icon = 'icons/effects/dungeon_landmarks.dmi'
	icon_state = "boss"

/obj/effect/landmark/dungeon_guard
	name = "dungeon guard"
	icon = 'icons/effects/dungeon_landmarks.dmi'
	icon_state = "guard"
	var/ranged = FALSE

/obj/effect/landmark/dungeon_guard/ranged
	name = "dungeon ranged guard"
	icon_state = "rguard"
	ranged = TRUE
