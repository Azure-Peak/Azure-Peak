// Rooms
// How far a lever room or a stash room is counted from its landmark, within line of sight
#define DUNGEON_ROOM_RANGE 7
// The spread of loot i.e. 0.4 = +/- 40% from the loot budget
#define DUNGEON_ROOM_LOOT_SPREAD 0.4
// Extra chests placed in each room
#define DUNGEON_ROOM_CHESTS_MIN 1
#define DUNGEON_ROOM_CHESTS_MAX 2
// Most guards a single room can get
#define DUNGEON_ROOM_MAX_GUARDS 4

// Besieged Castle
// Boss room guards, in order: solo, 2 to 3 players, 4 to 5 players, 6 players
#define BESIEGED_CASTLE_BOSS_GUARDS list(0, 2, 4, 6)
// The same, when a ghost plays the boss
#define BESIEGED_CASTLE_GHOST_BOSS_GUARDS list(0, 1, 3, 4)
// Levers needed to unlock the boss
#define BESIEGED_CASTLE_LEVER_ROOMS 2
// Average loot value of a lever room
#define BESIEGED_CASTLE_LEVER_ROOM_LOOT 75
// Threat points of guards in a lever room
#define BESIEGED_CASTLE_LEVER_ROOM_GUARDS 50
// Stash rooms picked each run
#define BESIEGED_CASTLE_STASH_ROOMS 3
// Average loot value of a stash room
#define BESIEGED_CASTLE_STASH_ROOM_LOOT 100
// Threat points of guards in a stash room
#define BESIEGED_CASTLE_STASH_ROOM_GUARDS 60
// Loot value shared by all mapped loot spawners. 0 means no limit, not no loot
#define BESIEGED_CASTLE_LOOSE_LOOT 250
// Value of the boss chest
#define BESIEGED_CASTLE_CLEAR_VALUE_MIN 600
#define BESIEGED_CASTLE_CLEAR_VALUE_MAX 800
// Artifacts in the boss chest
#define BESIEGED_CASTLE_ARTIFACT_ROLLS 2
// Percent chance of global gear in the boss chest
#define BESIEGED_CASTLE_GLOBAL_GEAR_CHANCE 100
// Threat bands cleared in the region on a win
#define BESIEGED_CASTLE_THREAT_BANDS 8

// Tomb of the Forgotten Exarch
#define KINGS_TOMB_BOSS_GUARDS list(0, 2, 4, 6)
#define KINGS_TOMB_STASH_ROOMS 4
#define KINGS_TOMB_STASH_ROOM_LOOT 100
#define KINGS_TOMB_STASH_ROOM_GUARDS 60
#define KINGS_TOMB_LOOSE_LOOT 300
#define KINGS_TOMB_CLEAR_VALUE_MIN 600
#define KINGS_TOMB_CLEAR_VALUE_MAX 800

// Ancient Dwarven Workshop
#define DWARVEN_WORKSHOP_BOSS_GUARDS list(0, 1, 2, 4)
#define DWARVEN_WORKSHOP_STASH_ROOMS 4
#define DWARVEN_WORKSHOP_STASH_ROOM_LOOT 100
#define DWARVEN_WORKSHOP_STASH_ROOM_GUARDS 60
#define DWARVEN_WORKSHOP_LOOSE_LOOT 300
#define DWARVEN_WORKSHOP_CLEAR_VALUE_MIN 600
#define DWARVEN_WORKSHOP_CLEAR_VALUE_MAX 800

// Orc Stronghold
#define ORC_STRONGHOLD_BOSS_GUARDS list(7, 8, 10, 12)
#define ORC_STRONGHOLD_GHOST_BOSS_GUARDS list(5, 6, 8, 10)
#define ORC_STRONGHOLD_EXTRA_BOSSES list(0, 0, 1, 2)
#define ORC_STRONGHOLD_LEVER_ROOMS 2
#define ORC_STRONGHOLD_LEVER_ROOM_LOOT 100
#define ORC_STRONGHOLD_LEVER_ROOM_GUARDS 50
#define ORC_STRONGHOLD_STASH_ROOMS 3
#define ORC_STRONGHOLD_STASH_ROOM_LOOT 150
#define ORC_STRONGHOLD_STASH_ROOM_GUARDS 60
#define ORC_STRONGHOLD_LOOSE_LOOT 550
#define ORC_STRONGHOLD_CLEAR_VALUE 750

// Tarichean Manor
#define TARICHEA_MANOR_BOSS_GUARDS list(6, 7, 9, 12)
#define TARICHEA_MANOR_GHOST_BOSS_GUARDS list(4, 5, 7, 9)
#define TARICHEA_MANOR_LEVER_ROOMS 2
#define TARICHEA_MANOR_LEVER_ROOM_LOOT 75
#define TARICHEA_MANOR_LEVER_ROOM_GUARDS 50
#define TARICHEA_MANOR_STASH_ROOMS 3
#define TARICHEA_MANOR_STASH_ROOM_LOOT 100
#define TARICHEA_MANOR_STASH_ROOM_GUARDS 60
#define TARICHEA_MANOR_LOOSE_LOOT 360
#define TARICHEA_MANOR_CLEAR_VALUE 440

// Necran Labyrinth
#define NECRAN_LABYRINTH_BOSS_GUARDS list(4, 5, 6, 8)
#define NECRAN_LABYRINTH_GHOST_BOSS_GUARDS list(3, 4, 5, 6)
#define NECRAN_LABYRINTH_EXTRA_BOSSES list(0, 1, 2, 2)
#define NECRAN_LABYRINTH_LEVER_ROOMS 2
#define NECRAN_LABYRINTH_LEVER_ROOM_LOOT 150
#define NECRAN_LABYRINTH_LEVER_ROOM_GUARDS 50
#define NECRAN_LABYRINTH_STASH_ROOMS 4
#define NECRAN_LABYRINTH_STASH_ROOM_LOOT 150
#define NECRAN_LABYRINTH_STASH_ROOM_GUARDS 60
#define NECRAN_LABYRINTH_LOOSE_LOOT 720
#define NECRAN_LABYRINTH_CLEAR_VALUE 1800
#define NECRAN_LABYRINTH_ARTIFACT_ROLLS 2
#define NECRAN_LABYRINTH_GLOBAL_GEAR_CHANCE 100

// Bog Man Fort
#define BOG_MAN_FORT_BOSS_GUARDS list(1, 2, 3, 4)
#define BOG_MAN_FORT_GHOST_BOSS_GUARDS list(0, 1, 2, 3)
#define BOG_MAN_FORT_EXTRA_BOSSES list(0, 0, 1, 2)
#define BOG_MAN_FORT_LEVER_ROOMS 1
#define BOG_MAN_FORT_LEVER_ROOM_LOOT 75
#define BOG_MAN_FORT_LEVER_ROOM_GUARDS 30
#define BOG_MAN_FORT_STASH_ROOMS 1
#define BOG_MAN_FORT_STASH_ROOM_LOOT 100
#define BOG_MAN_FORT_STASH_ROOM_GUARDS 30
#define BOG_MAN_FORT_LOOSE_LOOT 715
#define BOG_MAN_FORT_CLEAR_VALUE 810
