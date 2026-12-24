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

### Mapping pieces

| Piece | Type | In the map editor |
| --- | --- | --- |
| Boss landmark | `/obj/effect/landmark/dungeon_boss` | BOSS |
| Guard landmark | `/obj/effect/landmark/dungeon_guard` | GUARD |
| Ranged guard landmark | `/obj/effect/landmark/dungeon_guard/ranged` | RGUARD |
| Thematic guard | Any mob placed straight on the map inside the dungeon area. When the dungeon is reoccupied, it will respawn as a fresh mob of its type. Var edits are lost. | The mob |
| Lever | `/obj/structure/lever/boss` or `/obj/structure/lever/wall/boss`, with a `/obj/structure/gate` sharing its `redstone_id` | Lever |
| Fog wall | `/obj/effect/oneway/dungeon_fog` with `dir` pointing into the boss room | FOG over a red chevron pointing along `dir` |
