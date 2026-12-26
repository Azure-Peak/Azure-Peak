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

### Ghost Boss
Currently only for dungeon gated by a lever. When the lever is pulled, the puller will be asked if they want a greater challenge.

Yes will poll ghosts for the boss and the gate will be shut until it ends.

- The ghost boss cannot leave the dungeon, get pinged where the nearaest player is, and will get TRIUMPH
- If the adventurers leave the dungeon, they are considered to have fled.
- If the adventurers are killed, they'll have their head, limbs and rogans reattached back when it ends
- It ends when the boss dies, the player leaves or no player is left alive inside
- Killing a ghost boss will give a reward roll


### Occupations
The occupier of the dungeon is rolled by occupying_factions. Which is a weighted list of datum/dungeon_faction type. If there's more than one faction, reoccupation will not repeat the last faction. A dungeon faction has:
- name: The name of the faction
- faction_id: A quest faction from which it pulls mobs for guard landmarks
- boss_types: Boss mobs, weighted. Leave it empty to use the faction's boss pool.
- completion_pool: Rewards that is spawned after the boss is cleared. It despawns on reoccupation if not picked up

Each clear will also roll a chance for an extra global loot, shared by every dungeons. If an occupier has no unique loot pool, they'll always roll for one.

Each clear removes 2 bands of threat from the region (`threat_bands_cleared`).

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
| Dungeon chest | `/obj/structure/closet/crate/chest/dungeon`. Invincible dungeon chest that must be opened by the boss's death. It will delete unclaimed valuables and locks it again. | A chest |
