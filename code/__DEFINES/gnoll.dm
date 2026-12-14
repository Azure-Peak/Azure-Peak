#define GNOLL_SCALING_RANDOM	0 // Mode 0: Default behavior, pick a random mode.
#define GNOLL_SCALING_DYNAMIC 1 // Mode 1: Guaranteed increase until 3 slots, diminishing chances until 10 slots
#define GNOLL_SCALING_FLAT	2 // Mode 2: 15% chance, capped at 2 slots
#define GNOLL_SCALING_SINGLE	3 // Mode 3: Single gnoll. We do nothing in code because this is the default.
#define GNOLL_SCALING_NONE	4 // Mode 4: No gnolls at all. Pantheon thematically excludes them.

#define GNOLL_OVERLAYER_INTEGRITY_GENERIC 250
#define GNOLL_UNDERLAYER_INTEGRITY_GENERIC 300
#define GNOLL_OVERLAYER_INTEGRITY_CHAMPION 350
#define GNOLL_UNDERLAYER_INTEGRITY_CHAMPION 400
#define GNOLL_OVERLAYER_INTEGRITY_SHAMAN 150
#define GNOLL_UNDERLAYER_INTEGRITY_SHAMAN 200
#define GNOLL_OVERLAYER_INTEGRITY_IMPURE 400

#define GNOLL_CLAW_FORCE_GENERIC 22
#define GNOLL_CLAW_WDEFENSE_GENERIC 8
#define GNOLL_CLAW_FORCE_CHAMPION 30
#define GNOLL_CLAW_WDEFENSE_CHAMPION 9

#define GNOLL_HOWL_SOUND_RANGE 20

#define GNOLL_TRACKLESS_DURATION 1 MINUTES
#define GNOLL_TRACKLESS_COOLDOWN 5 MINUTES
