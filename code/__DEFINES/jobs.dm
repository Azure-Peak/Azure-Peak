#define JOB_AVAILABLE 0
#define JOB_UNAVAILABLE_GENERIC 1
#define JOB_UNAVAILABLE_BANNED 2
#define JOB_UNAVAILABLE_PLAYTIME 3
#define JOB_UNAVAILABLE_ACCOUNTAGE 4
#define JOB_UNAVAILABLE_PATRON 5
#define JOB_UNAVAILABLE_RACE 6
#define JOB_UNAVAILABLE_SEX 7
#define JOB_UNAVAILABLE_AGE 8
#define JOB_UNAVAILABLE_WTEAM 9
#define JOB_UNAVAILABLE_LASTCLASS 10
#define JOB_UNAVAILABLE_JOB_COOLDOWN 11
#define JOB_UNAVAILABLE_SLOTFULL 12
#define JOB_UNAVAILABLE_VIRTUESVICE 13
#define JOB_UNAVAILABLE_PQ 14

#define DEFAULT_RELIGION "Christianity"
#define DEFAULT_DEITY "Zizus Psyst"

#define JOB_DISPLAY_ORDER_DEFAULT 0

#define HOMESTEADER_TITLE_COOLDOWN (15 MINUTES)

#define NOBLEMEN			(1<<0)

#define LORD		(1<<0)
#define LADY		(1<<1)
#define PRINCE		(1<<3)

#define COURTIERS			(1<<1)

#define HAND		(1<<0)
#define STEWARD		(1<<1)
#define COUNCILLOR	(1<<2)
#define CLERK		(1<<4)
#define JESTER		(1<<5)
#define WIZARD		(1<<6)
#define ARCHIVIST	(1<<7)
#define SENESCHAL	(1<<8)
#define SUITOR		(1<<9)

#define RETINUE				(1<<2)

#define MARSHAL		(1<<0)
#define KNIGHT		(1<<2)
#define SQUIRE		(1<<3)

#define GARRISON			(1<<3)

#define SERGEANT	(1<<0)
#define MANATARMS	(1<<1)
#define WARDEN		(1<<2)
#define WATCHMAN	(1<<3)

#define CHURCHMEN			(1<<4)

#define BISHOP		(1<<0)
#define MARTYR		(1<<1)
#define TEMPLAR		(1<<2)
#define DRUID		(1<<3)
#define ACOLYTE		(1<<4)
#define SEXTON		(1<<5)
#define PAINTER		(1<<6)

#define BURGHERS			(1<<5)

#define MERCHANT	(1<<0)
#define GUILDMASTER (1<<1)
#define GUILDSMAN		(1<<2)
#define TAILOR		(1<<3)
#define PHYSICIAN	(1<<4)
#define APOTHECARY	(1<<5)
#define INNKEEPER	(1<<6)
#define BATHMASTER	(1<<7)
#define APPRENTICE	(1<<9) //Readd the mage part if you are going to add any other role that uses this tag or use ASSOCIATE to avoid weird spacing.

#define PEASANTS			(1<<6)

#define BATHWORKER	(1<<0)
#define COOK		(1<<1)
#define TAPSTER	(1<<2)
#define SERVANT		(1<<3)
#define SHOPHAND	(1<<4)
#define SOILSON		(1<<5)
#define VILLAGER	(1<<6)

#define SIDEFOLK			(1<<7)

#define LUNATIC		(1<<0)
#define VAGABOND	(1<<1)
#define MIGRANT		(1<<2)
#define PILGRIM		(1<<3)
#define MERCENARY	(1<<4)
#define VETERAN		(1<<5)
#define KEEPER		(1<<6) // Here now that they aren't attached to the church anymore.

#define WANDERERS			(1<<8)

#define ADVENTURER	(1<<0)
#define COURTAGENT	(1<<1)
#define TRADER		(1<<2)
#define LAMPLIGHTER (1<<3)

#define INQUISITION			(1<<9)

#define INQUISITOR	(1<<0)
#define ABSOLVER	(1<<1)
#define ORTHODOXIST	(1<<2)
#define NEOPHYTE	(1<<3)

#define ANTAGONIST			(1<<10)

#define ASSASSIN		(1<<0)
#define BANDIT			(1<<1)
#define WRETCH			(1<<2)
#define DEATHKNIGHT	(1<<3)
#define SKELETON		(1<<4)
#define GOBLIN			(1<<5)
#define VAMPIRE_SERVANT (1<<6)
#define VAMPIRE_GUARD	(1<<7)
#define VAMPIRE_SPAWN	(1<<8)
#define GNOLL			(1<<9)
#define HAG				(1<<10)

#define SLOP				(1<<11)

#define ATC					(1<<12)

#define TESTER		(1<<0)


#define JCOLOR_NOBLE	"#007fff"
#define JCOLOR_COURTIER "#aa83b9"
#define JCOLOR_RETINUE "#597fb9"
#define JCOLOR_GARRISON "#173266"
#define JCOLOR_CHURCH "#b0955d"
#define JCOLOR_BURGHER "#759259"
#define JCOLOR_GUILD "#91a77d"
#define JCOLOR_ATC "#5b9bd5"
#define JCOLOR_PEASANT "#685542"
#define JCOLOR_SIDEFOLK "#aea176"
#define JCOLOR_WANDERER	"#23763a"
#define JCOLOR_INQUISITION "#6c6c6c"
#define JCOLOR_ANTAGONIST  "#b8252c"

/// Key value for taking the department's string and getting a color back
#define JCOLOR_BY_DEPARTMENT list(\
	"Noblemen" = JCOLOR_NOBLE,\
	"Courtiers" = JCOLOR_COURTIER,\
	"Retinue" = JCOLOR_RETINUE,\
	"Garrison" = JCOLOR_GARRISON,\
	"Church" = JCOLOR_CHURCH,\
	"Inquisition" = JCOLOR_INQUISITION,\
	"Burghers" = JCOLOR_BURGHER,\
	"Azurian Trading Company" = JCOLOR_ATC,\
	"Guildsmen" = JCOLOR_GUILD,\
	"Peasants" = JCOLOR_PEASANT,\
	"Sidefolk" = JCOLOR_SIDEFOLK,\
	"Wanderers" = JCOLOR_WANDERER,\
)
// PUT THESE ON THE FIRST ROLE IN THE LIST BELOW (IE NOBLE ON LORD) TO GET DESIRED COLOUR OF THE DEPARTMENT SELECT
// job display orders //

// Ducal Family
#define JDO_LORD 1
#define JDO_LADY 1.1
#define JDO_PRINCE 1.2

// Courtiers
#define JDO_HAND 2
#define JDO_STEWARD 2.1
#define JDO_COUNCILLOR 2.2
#define JDO_CLERK 2.3
#define JDO_JESTER 2.4
#define JDO_MAGICIAN 2.5
#define JDO_ARCHIVIST 2.6
#define JDO_SENESCHAL 2.8
#define JDO_SUITOR 2.9

// Retinue - Manor
#define JDO_MARSHAL 3
#define JDO_KNIGHT 3.2
#define JDO_SQUIRE 3.3

// Garrison - Town/Outside
#define JDO_SERGEANT 4
#define JDO_GUARD 4.1
#define JDO_WARDEN 4.2
#define JDO_WATCHMAN 4.3

// Pantheon Church
#define JDO_BISHOP 5
#define JDO_MARTYR 5.1
#define JDO_TEMPLAR 5.2
#define JDO_DRUID 5.3
#define JDO_ACOLYTE 5.4
#define JDO_SEXTON 5.5
#define JDO_PAINTER 5.6

// Azurian Trading Company
#define JDO_MERCHANT 6
#define JDO_SHOPHAND 6.05

// Town Burghers
#define JDO_GUILDMASTER 6.1
#define JDO_GUILDSMAN 6.2
#define JDO_TAILOR 6.3
#define JDO_PHYSICIAN 6.4
#define JDO_APOTHECARY 6.5
#define JDO_INNKEEPER 6.6
#define JDO_BATHMASTER 6.7
#define JDO_APPRENTICE 6.9

// Town Serfs - Peasants
#define JDO_BATHWORKER 7
#define JDO_COOK 7.1
#define JDO_TAPSTER 7.2
#define JDO_SERVANT 7.3
#define JDO_SOILSON 7.5
#define JDO_VILLAGER 7.6

// Sidefolk - MISC jobs that don't fit any of the other categories really
#define JDO_LUNATIC 8
#define JDO_VAGABOND 8.1
#define JDO_MIGRANT 8.2
#define JDO_PILGRIM 8.3
#define JDO_MERCENARY 8.4
#define JDO_VETERAN 8.5
#define JDO_KEEPER 8.6

// Wanderers
#define JDO_ADVENTURER 9
#define JDO_COURTAGENT 9.1
#define JDO_TRADER 9.2
#define JDO_LAMPLIGHTER 9.3

// Inquisition
#define JDO_INQUISITOR 10
#define JDO_ORTHODOXIST 10.1
#define JDO_ABSOLVER 10.2
#define JDO_NEOPHYTE 10.3

// Antagonists
#define JDO_ASSASSIN 11
#define JDO_BANDIT 11.1
#define JDO_WRETCH 11.2
#define JDO_GNOLL 11.3
#define JDO_HAG 11.4

#define BITFLAG_HOLY_WARRIOR (1<<0)
#define BITFLAG_ROYALTY (1<<1)
#define BITFLAG_CONSTRUCTOR (1<<2)
#define BITFLAG_GARRISON (1<<3)
#define BITFLAG_HALF_COMBATANT (1<<4) // For acolytes only, who are counted as half combatant for the purposes of wretch / antagonist scaling

#define ANNOUNCE_ON_FAR_TRAVEL_ROLES list( \
	"Grand Duke", \
	"Marshal", \
	"Merchant", \
	"Bathmaster", \
	"Court Magician", \
	"Steward", \
	"Guildsman", \
	"Guildmaster", \
	"Hand", \
	"Bishop", \
	"Martyr", \
)

// START OF THE ECONOMY SECTION
#define ECONOMIC_RICH rand(120, 140)
#define ECONOMIC_UPPER_CLASS rand(100, 120)
#define ECONOMIC_UPPER_MIDDLE_CLASS rand(80, 100)
#define ECONOMIC_LOWER_MIDDLE_CLASS rand(40, 80)
#define ECONOMIC_WORKING_CLASS rand(40, 60)
#define ECONOMIC_LOWER_CLASS rand(20, 40)
#define ECONOMIC_DESTITUTE rand(0, 6)
#define ECONOMIC_LETSGOGAMBLING pick(ECONOMIC_DESTITUTE, ECONOMIC_DESTITUTE, ECONOMIC_DESTITUTE, ECONOMIC_WORKING_CLASS, ECONOMIC_WORKING_CLASS, ECONOMIC_WORKING_CLASS, ECONOMIC_WORKING_CLASS, ECONOMIC_RICH)
// END OF THE ECONOMY SECTION

#define JOB_SUBPREFS_WINDOW_ID "job_subprefs"
