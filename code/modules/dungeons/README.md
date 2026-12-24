# Dungeons

## Dungeon Datum
(To be filled in later)

BOSS: Every dungeon has a BOSS

### Boss Arena / Boss Fight
Each dungeon has a BOSS - upon their death, the dungeon is considered CLEARED. Which has certain effects:
- For fog-walled dungeon, on death it will be cleared up.

A boss fight is hidden behind a gate and a boss room.

There's three types:
- No Gate
- Lever
- Fog Wall

Crossing the fog wall or lever will call a proc called activate_boss_fight() which will do THINGS in the future (Offering to ghost after a delay and delaying the entrance, for examples)

### Occupations
The occupier of the dungeon is rolled by occupying_factions. Which is a weighted list of datum/dungeon_faction type. If there's more than one faction, reoccupation will not repeat the last faction. A dungeon faction has:
- name: The name of the faction
- faction_id: A quest faction from which it pulls mobs for guard landmarks
- boss_types: Boss mobs, weighted. Leave it empty to use the faction's boss pool.

```
/datum/dungeon/crypt
	occupying_factions = list(
		/datum/dungeon_faction/crypt/lich = 40,
		/datum/dungeon_faction/crypt/baroness = 30,
		/datum/dungeon_faction/crypt/deadites = 30,
	)

/datum/dungeon_faction/crypt/lich
	name = "the lich"
	faction_id = QUEST_FACTION_STRAY_DEADITE
	boss_types = list(/mob/living/simple_animal/hostile/boss/lich)

/datum/dungeon_faction/crypt/baroness
	name = "the baroness"
	boss_types = list(/mob/living/simple_animal/hostile/boss/baroness)

/datum/dungeon_faction/crypt/deadites
	name = "stray deadites"
	faction_id = QUEST_FACTION_STRAY_DEADITE
```

Hand-placed mobs will respawn every occupation as the type they were before.

### Mapping pieces

| Piece | Type | In the map editor |
| --- | --- | --- |
| Boss landmark | `/obj/effect/landmark/dungeon_boss` | BOSS |
| Guard landmark | `/obj/effect/landmark/dungeon_guard` | GUARD |
| Ranged guard landmark | `/obj/effect/landmark/dungeon_guard/ranged` | RGUARD |
| Thematic guard | Any mob placed straight on the map inside the dungeon area. When the dungeon is reoccupied, it will respawn as a fresh mob of its type. Var edits are lost. | The mob |
| Lever | `/obj/structure/lever/boss` or `/obj/structure/lever/wall/boss`, with a `/obj/structure/bars/passage` sharing its `redstone_id`. Each new occupation puts a pulled lever back, which shuts the passage again. A `/obj/structure/gate` ignores levers. Only a winch moves it. | Lever |
| Fog wall | `/obj/effect/oneway/dungeon_fog` with `dir` pointing into the boss room | FOG over a red chevron pointing along `dir` |
