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

/obj/effect/landmark/dungeon_guard/boss_fight
	name = "boss fight guard"
	var/extra_boss = FALSE

/obj/effect/landmark/dungeon_guard/boss_fight/ranged
	name = "boss fight ranged guard"
	icon_state = "rguard"
	ranged = TRUE

/obj/effect/landmark/dungeon_guard/boss_fight/extra_boss
	name = "boss fight extra boss"
	icon_state = "boss"
	extra_boss = TRUE
