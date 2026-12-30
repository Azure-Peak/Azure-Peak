// Danger levels. Each danger level is defined as an ambush that can happen. Every time this fire, this number iterates.
#define DANGER_LEVEL_SAFE "Safe"
#define DANGER_LEVEL_LOW "Low"
#define DANGER_LEVEL_MODERATE "Moderate"
#define DANGER_LEVEL_DANGEROUS "Dangerous"
#define DANGER_LEVEL_BLEAK "Bleak"

#define THREAT_REGION_AZURE_BASIN "Azure Basin"
#define THREAT_REGION_AZURE_GROVE "Azure Grove"
#define THREAT_REGION_AZUREAN_COAST "Azurean Coast"
#define THREAT_REGION_MOUNT_DECAP "Mount Decapitation"
#define THREAT_REGION_TERRORBOG "Terrorbog"
#define THREAT_REGION_UNDERDARK "Underdark"

#define LOWPOP_THRESHOLD 60 // When do we give highpop tick?

/// Threat Point tiers for ambush mobs. Base unit: 10 = one wolf.
#define THREAT_TRASH 8		// Fox, raccoon, bigrat, mire crawler, all goblins, ungeared ambush skeleton — trivial critters
#define THREAT_LOW 10		// Wolf, bobcat, badger, honeyspider, supereasy skeleton
#define THREAT_MODERATE 14	// Mossback, mole, easy/pirate skeleton, bog skeleton + archer, hobgoblin, militia deserter, deepone + spit
#define THREAT_HIGH 20		// Highwayman + archer/crossbowman, orc footsoldier/archer, medium/archer/mediumspread skeleton, deepone arm, depth hound, mutated spider, hell hound
#define THREAT_TOUGH 25		// Searaider + archer, mount reaver, hardspread skeleton, drow raider
#define THREAT_DANGEROUS 30	// Bog deserter, orc berserker/marauder, hard skeleton, troll, bog troll, drider, direbear
#define THREAT_DANGEROUS_PLUS 35	// Doppelganger, direvolf
#define THREAT_DEADLY 40		// Searaider huscarl, road knight, sharpshooter, orc warlord, bog skeleton master, mimic — champion-tier
#define THREAT_ELITE 50		// Minotaur, mirespider lurker/paralytic, dwarf skeleton, deadite troll/saiga, mad-touched — boss-tier mobs
#define THREAT_ELITE_PLUS 60	// For mad-touched madman so we can account for their strength w/o nerfing them
#define THREAT_APEX 70		// Half-drakkyn, ancient dreamfiend
#define THREAT_LEGENDARY 100 // Drakkyn broodmother, Duke of the Deep
#define THREAT_CASTER_PREMIUM 15
#define THREAT_SPELLBLADE_PREMIUM 10

/// Conversion: one "band" in the Noticeboard IC description equals this many threat points.
#define THREAT_POINTS_PER_BAND 50
