#define DUNGEON_STATE_EMPTY "empty"
#define DUNGEON_STATE_OCCUPIED "occupied"
#define DUNGEON_STATE_CLEARED "cleared"

#define DUNGEON_GUARD_SPOT_BUDGET 24
#define DUNGEON_GUARD_SPOT_MAX_MOBS 3

#define DUNGEON_SPAWN_BATCH 2
#define DUNGEON_SPAWN_INTERVAL (0.5 SECONDS)

#define DUNGEON_PRESENCE_CHECK (30 SECONDS)
#define DUNGEON_REOCCUPY_DELAY (60 MINUTES)

// We want to avoid dungeon clear being insta reported and being too metable.
#define DUNGEON_CLEAR_REPORT_DELAY (15 MINUTES)
