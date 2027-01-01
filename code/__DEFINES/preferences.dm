// Set in config.txt (MINIMUM_FLAVOR_TEXT and MINIMUM_OOC_NOTES), 0 turns the requirement off.
#define MINIMUM_FLAVOR_TEXT CONFIG_GET(number/minimum_flavor_text)
#define MINIMUM_OOC_NOTES CONFIG_GET(number/minimum_ooc_notes)

//Preference toggles
#define SOUND_ADMINHELP			(1<<0)
#define SOUND_MIDI				(1<<1)
#define SOUND_AMBIENCE			(1<<2)
#define SOUND_LOBBY				(1<<3)
#define SOUND_INSTRUMENTS		(1<<7)
#define SOUND_PRAYERS			(1<<9)
#define ANNOUNCE_LOGIN			(1<<10)
#define COMBOHUD_LIGHTING		(1<<14)

#define DEADMIN_ALWAYS			(1<<15)
#define DEADMIN_ANTAGONIST		(1<<16)
#define DEADMIN_POSITION_HEAD	(1<<17)

#define TOGGLE_FULLSCREEN		(1<<20)
#define SCHIZO_VOICE			(1<<21)
#define DONATOR_BADGE_HIDDEN	(1<<22)

#define TOGGLES_DEFAULT (SOUND_ADMINHELP|SOUND_MIDI|SOUND_AMBIENCE|SOUND_LOBBY|SOUND_INSTRUMENTS|SOUND_PRAYERS|TOGGLE_FULLSCREEN)

//Combat toggles
#define FLOATING_TEXT			(1<<0)
#define XP_TEXT					(1<<1)
#define HITZONE_TEXT			(1<<2)
#define CMODE_STRIPPING			(1<<3)
#define CMODE_ERP_BLOCK			(1<<4)
#define TOGGLES_TEXT_DEFAULT (FLOATING_TEXT|XP_TEXT|HITZONE_TEXT)

//Ghost toggles
#define TOGGLE_ANTIGHOST		(1<<0)

//Chat toggles
#define CHAT_GHOSTEARS		(1<<2)
#define CHAT_PRAYER			(1<<4)
#define CHAT_GHOSTWHISPER	(1<<7)
#define CHAT_ADMINLOOC		(1<<11)
#define CHAT_ADMINSPAWN		(1<<12)
#define CHAT_DSAY			(1<<13)
#define CHAT_MOODMESSAGES	(1<<14)
#define CHAT_ADMIN_SLOOC	(1<<15)
#define CHAT_OOC_MUTED			(1<<16)

#define TOGGLES_DEFAULT_CHAT (CHAT_DSAY|CHAT_PRAYER|CHAT_MOODMESSAGES)
#define TOGGLES_DEFAULT_CHAT_ADMIN (CHAT_ADMINSPAWN|CHAT_ADMINLOOC)

#define SEC_DEPT_NONE "None"
#define SEC_DEPT_RANDOM "Random"
#define SEC_DEPT_ENGINEERING "Engineering"
#define SEC_DEPT_MEDICAL "Medical"
#define SEC_DEPT_SCIENCE "Science"
#define SEC_DEPT_SUPPLY "Supply"

// Playtime tracking system, see jobs_exp.dm
#define EXP_TYPE_LIVING			"Living"
#define EXP_TYPE_CREW			"Crew"
#define EXP_TYPE_COMMAND		"Command"
#define EXP_TYPE_ENGINEERING	"Engineering"
#define EXP_TYPE_MEDICAL		"Medical"
#define EXP_TYPE_SCIENCE		"Science"
#define EXP_TYPE_SUPPLY			"Supply"
#define EXP_TYPE_SECURITY		"Security"
#define EXP_TYPE_SILICON		"Silicon"
#define EXP_TYPE_SERVICE		"Service"
#define EXP_TYPE_ANTAG			"Antag"
#define EXP_TYPE_SPECIAL		"Special"
#define EXP_TYPE_GHOST			"Ghost"
#define EXP_TYPE_ADMIN			"Admin"

//Flags in the players table in the db
#define DB_FLAG_EXEMPT 1

#define DEFAULT_CYBORG_NAME "Default Cyborg Name"

//Vice limit
#define MAX_VICES 7

//Job preferences levels
#define JP_LOW 1
#define JP_MEDIUM 2
#define JP_HIGH 3

#define MAX_ROLL_TOKENS 2
/// Roll tokens (each token gives 20%). These are counted in ratios instead of flat bonuses.
#define ROLL_TOKEN_WEIGHTS list(3, 7, 27)
#define ROLL_OUTCOME_WON (1<<0)
#define ROLL_OUTCOME_LOST (1<<1)

//Age ranges
#define AGE_ADULT			"Adult"
#define AGE_MIDDLEAGED		"Middle-Aged"
#define AGE_OLD				"Old"

#define ALL_AGES_LIST list(AGE_ADULT, AGE_MIDDLEAGED, AGE_OLD)

//Voice ranges
#define MIN_VOICE_PITCH		0.8
#define MAX_VOICE_PITCH		1.35

// Pronouns (LETHALSTONE)
#define HE_HIM			"he/him"
#define SHE_HER			"she/her"
#define THEY_THEM		"they/them"
#define IT_ITS			"it/its"

GLOBAL_LIST_INIT(pronouns_list, list(HE_HIM, SHE_HER, THEY_THEM, IT_ITS))

#define TITLES_M	"Lord / Ser / Brother / Father"
#define TITLES_F	"Lady / Dame / Sister / Mother"

GLOBAL_LIST_INIT(titles_list, list(TITLES_M, TITLES_F)) // INSTRUCTIONS FOR DOWNSTREAM: Edit this or sanitize_character will eat them

#define CLOTHES_M "Masculine"
#define CLOTHES_F "Feminine"

GLOBAL_LIST_INIT(clothespref_list, list(CLOTHES_M, CLOTHES_F)) // INSTRUCTIONS FOR DOWNSTREAM: Edit this or sanitize_character will eat them

// Per-character toggles. Find them in /datum/preferences/var/char_toggles
#define CHAR_TOGGLE_DODGE	(1<<0)
#define CHAR_TOGGLE_FREEUSE	(1<<1)
#define CHAR_TOGGLE_DNR		(1<<2)

/// Toggle section entries. Add these, and a row in `GLOB.char_toggles` and then a bit in `preferences_*` wherever applicable
GLOBAL_LIST_INIT(char_toggles, list(
	list("flag" = CHAR_TOGGLE_DODGE, "name" = "Defense Style", "off" = "Parry", "on" = "Dodge", "desc" = "Determines whether your character starts with Parry or Dodge as their preferred defense stance."),
	list("flag" = CHAR_TOGGLE_DNR, "name" = "Unrevivable", "off" = "No", "on" = "Yes", "desc" = "Prevents your character from being revived after death."),
	list("flag" = CHAR_TOGGLE_FREEUSE, "name" = "Free Use", "off" = "Off", "on" = "On", "desc" = "Determines whether Free Use is enabled by default in the ERP panel. Free Use enables your partner to bypass positioning and exposure checks.")
))

// Voice types (LETHALSTONE)

#define VOICE_TYPE_MASC	"Masculine"
#define VOICE_TYPE_FEM	"Feminine"
#define VOICE_TYPE_ANDR	"Androgynous"

GLOBAL_LIST_INIT(voice_types_list, list(VOICE_TYPE_MASC, VOICE_TYPE_FEM, VOICE_TYPE_ANDR))

#define VOICE_PACK_DEFAULT	"Default"
#define VOICE_PACK_CUSTOM "Custom Voicepack"
#define VOICE_PACK_MASC	"Masculine"
#define VOICE_PACK_MASC_ELF "Elvish (Masc)"
#define VOICE_PACK_MASC_FOP	"Foppish (Masc)"
#define VOICE_PACK_MASC_STERN "Stern (Masc)"
#define VOICE_PACK_MASC_KNIGHT "Knightly (Masc)"
#define VOICE_PACK_MASC_WARRIOR "Warrior (Masc)"
#define VOICE_PACK_MASC_WIZARD "Wizard (Masc)"
#define VOICE_PACK_MASC_EVIL "Evil (Masc)"
#define VOICE_PACK_MASC_DWARF "Dwarvish (Masc)"
#define VOICE_PACK_MASC_GOBLIN "Goblin (Masc)"
#define VOICE_PACK_MASC_MOTH "Moth (Masc)"
#define VOICE_PACK_FEM	"Feminine"
#define VOICE_PACK_FEM_DAINTY "Dainty (Fem)"
#define VOICE_PACK_FEM_HAUGHTY "Haughty (Fem)"
#define VOICE_PACK_FEM_WARRIOR "Warrior (Fem)"
#define VOICE_PACK_FEM_ELF	"Elvish (Fem)"
#define VOICE_PACK_FEM_DWARF "Dwarvish (Fem)"
#define VOICE_PACK_FEM_GOBLIN "Goblin (Fem)"
#define VOICE_PACK_FEM_MOTH "Moth (Fem)"

GLOBAL_LIST_INIT(voice_packs_list, list(
	VOICE_PACK_DEFAULT = null,
	VOICE_PACK_CUSTOM = /datum/voicepack/custom,
	VOICE_PACK_MASC = /datum/voicepack/male,
	VOICE_PACK_MASC_ELF = /datum/voicepack/male/elf,
	VOICE_PACK_MASC_FOP = /datum/voicepack/male/foppish,
	VOICE_PACK_MASC_STERN = /datum/voicepack/male/stern,
	VOICE_PACK_MASC_KNIGHT = /datum/voicepack/male/knight,
	VOICE_PACK_MASC_WARRIOR = /datum/voicepack/male/warrior,
	VOICE_PACK_MASC_WIZARD = /datum/voicepack/male/wizard,
	VOICE_PACK_MASC_EVIL = /datum/voicepack/male/evil,
	VOICE_PACK_FEM = /datum/voicepack/female,
	VOICE_PACK_FEM = /datum/voicepack/female/elf,
	VOICE_PACK_FEM_WARRIOR = /datum/voicepack/female/warrior,
	VOICE_PACK_FEM_DAINTY = /datum/voicepack/female/dainty,
	VOICE_PACK_FEM_HAUGHTY = /datum/voicepack/female/haughty,
))

GLOBAL_LIST_INIT(voice_packs, build_voice_packs())

/proc/build_voice_packs()
	. = list()

	for(var/path in typesof(/datum/voicepack))
		.[path] = new path()

#define ATTACK_BLIP_PREF_DEFAULT 50
#define ATTACK_BLIP_PREF_RARELY 25
#define ATTACK_BLIP_PREF_ALWAYS 100
#define ATTACK_BLIP_PREF_FREQUENT 75
#define ATTACK_BLIP_PREF_NEVER 0

GLOBAL_LIST_INIT(attack_blip_pref_list, list(
	"Always" = ATTACK_BLIP_PREF_ALWAYS,
	"Frequent" = ATTACK_BLIP_PREF_FREQUENT,
	"Half the time (Default)" = ATTACK_BLIP_PREF_DEFAULT,
	"Rarely" = ATTACK_BLIP_PREF_RARELY,
	"Never" = ATTACK_BLIP_PREF_NEVER
))

// Limits
#define MAX_NOTE_SIZE 8192
#define MAX_SONG_TITLE_LENGTH 60
#define MAX_HISTORY_ENTRIES 20

// We need to diffentiate between data and preview updates to save cycles
#define CHARACTER_ACT_DATA_UPDATE 1
#define CHARACTER_ACT_PREVIEW_UPDATE 2

// The different DM-side tabs
#define PREFERENCE_TAB_CHARACTER_CREATOR 0
#define PREFERENCE_TAB_GAME_SETTINGS 1
#define PREFERENCE_TAB_KEYBINDINGS 2

#define PREFERENCE_SUBTAB_CLASS "\"class\""
#define PREFERENCE_SUBTAB_LOADOUT "\"loadout\""
#define PREFERENCE_SUBTAB_FAMILIAR "\"familiar\""

// Different DM-side popups, these must match the keys of registerPopup's second argument
// These have to be double quoted because of how setSharedState works
// INSTRUCTIONS FOR DOWNSTREAM: Just use your own defines folder, all of your code that needs these should be in your modular folder anyways
#define PREFERENCE_POPUP_CHARFLAW "\"charflaw\""
#define PREFERENCE_POPUP_BONUS_SELECT "\"bonus_select\""
#define PREFERENCE_POPUP_CHARACTER_SELECT "\"cs\""
#define PREFERENCE_POPUP_ORIGIN "\"origin\""
#define PREFERENCE_POPUP_VIRTUE "\"virtue\""
#define PREFERENCE_POPUP_SPECIES "\"species\""
#define PREFERENCE_POPUP_STATPACK "\"statpack\""
#define PREFERENCE_POPUP_TAUR_TYPE "\"taurtype\""
#define PREFERENCE_POPUP_CLASS_PREFERENCES "\"class_preferences\""
#define PREFERENCE_POPUP_COMBAT_MUSIC "\"combat_music\""
#define PREFERENCE_POPUP_MARKING_SELECT "\"marking_select\""
#define PREFERENCE_POPUP_VERBOSE_LOGS "\"verbose_logs\""
#define PREFERENCE_POPUP_PATRON_SELECT "\"patron_select\""
#define PREFERENCE_POPUP_QUIRK "\"quirk\""
#define PREFERENCE_POPUP_VOICEPACK_SELECT "\"voicepack_select\""

// Keep in sync with tgui/packages/tgui/interfaces/PreferencesMenu/popups/Charflaw.tsx#
#define PREFERENCE_CHARFLAW_APPROVED 0
#define PREFERENCE_CHARFLAW_DENIAL_HIDE 1
#define PREFERENCE_CHARFLAW_DENIAL_ALREADY_TAKEN 2
#define PREFERENCE_CHARFLAW_DENIAL_RESTRICTION 3
#define PREFERENCE_CHARFLAW_DENIAL_FULL 4

// Settings for how much randomization to do
#define RANDOMIZE_MINIMAL 0 // Minimal randomization ONLY scrambles enough to support a new pref_species
#define RANDOMIZE_NORMAL 1 // Default randomize button for players, scrambles appearance and identity but not species and custom text
#define RANDOMIZE_NEW_CHARACTER 2 // Additionally clears all custom text and randomizes a new species
