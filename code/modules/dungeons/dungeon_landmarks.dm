/obj/effect/landmark/dungeon_boss
	name = "dungeon boss"
	icon = 'icons/effects/dungeon_landmarks.dmi'
	icon_state = "boss"

/obj/effect/landmark/dungeon_boss/faction2
	name = "dungeon boss (faction 2)"
	icon_state = "boss2"
	color = "#ff8080"

/// Dungeon stash is a room with extra guards and loot, designed to replace the old loot spawner system and encourage people to "full clear" a dungeon, alongside the lever room.
/// A "room" is defined as an up to 7 range area from the landmark, excluding walls and anything behind them.
/// If there's a boss fight lever, it will be used as a lever room instead of a normal stash room. It will be placed in middle of each side room you want to have loot in. If it is not picked as a lever room, the dungeon lever will be deleted after the fact.
/obj/effect/landmark/dungeon_stash
	name = "dungeon stash room"
	icon = 'icons/effects/dungeon_landmarks.dmi'
	icon_state = "stash"

/obj/effect/landmark/dungeon_guard
	name = "dungeon guard"
	icon = 'icons/effects/dungeon_landmarks.dmi'
	icon_state = "guard"
	var/ranged = FALSE
	var/tier = DUNGEON_SPOT_GUARD
	var/faction2 = FALSE

/obj/effect/landmark/dungeon_guard/ranged
	name = "dungeon ranged guard"
	icon_state = "rguard"
	ranged = TRUE

/obj/effect/landmark/dungeon_guard/mook
	name = "dungeon mook"
	color = "#a0a0a0"
	tier = DUNGEON_SPOT_MOOK

/obj/effect/landmark/dungeon_guard/mook/ranged
	name = "dungeon ranged mook"
	icon_state = "rguard"
	ranged = TRUE

/obj/effect/landmark/dungeon_guard/elite
	name = "dungeon elite"
	color = "#ffd040"
	tier = DUNGEON_SPOT_ELITE

/obj/effect/landmark/dungeon_guard/elite/ranged
	name = "dungeon ranged elite"
	icon_state = "rguard"
	ranged = TRUE

/obj/effect/landmark/dungeon_guard/faction2
	name = "dungeon guard (faction 2)"
	icon_state = "guard2"
	color = "#ff8080"
	faction2 = TRUE

/obj/effect/landmark/dungeon_guard/faction2/ranged
	name = "dungeon ranged guard (faction 2)"
	icon_state = "rguard2"
	ranged = TRUE

/obj/effect/landmark/dungeon_guard/faction2/mook
	name = "dungeon mook (faction 2)"
	color = "#a05050"
	tier = DUNGEON_SPOT_MOOK

/obj/effect/landmark/dungeon_guard/faction2/mook/ranged
	name = "dungeon ranged mook (faction 2)"
	icon_state = "rguard2"
	ranged = TRUE

/obj/effect/landmark/dungeon_guard/faction2/elite
	name = "dungeon elite (faction 2)"
	color = "#ff30c0"
	tier = DUNGEON_SPOT_ELITE

/obj/effect/landmark/dungeon_guard/faction2/elite/ranged
	name = "dungeon ranged elite (faction 2)"
	icon_state = "rguard2"
	ranged = TRUE

/obj/effect/landmark/dungeon_guard/boss_fight
	name = "boss fight guard"
	var/extra_boss = FALSE

/obj/effect/landmark/dungeon_guard/boss_fight/ranged
	name = "boss fight ranged guard"
	icon_state = "rguard"
	ranged = TRUE

/obj/effect/landmark/dungeon_guard/boss_fight/faction2
	name = "boss fight guard (faction 2)"
	icon_state = "guard2"
	color = "#ff8080"
	faction2 = TRUE

/obj/effect/landmark/dungeon_guard/boss_fight/faction2/ranged
	name = "boss fight ranged guard (faction 2)"
	icon_state = "rguard2"
	ranged = TRUE

/obj/effect/landmark/dungeon_guard/boss_fight/extra_boss
	name = "boss fight extra boss"
	icon_state = "boss"
	extra_boss = TRUE
