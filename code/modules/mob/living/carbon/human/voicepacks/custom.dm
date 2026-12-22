/// Stop drawing a random line after this many tries in a row without a new sound
#define VOICE_LINE_REPEAT_LIMIT 40

/// Packs you can take lines from, by display name.
/// No creature or antag packs here, players shouldn't be able to pass for them.
/// Role packs (Jester, Zeth) aren't here either, you only hear those through the default pack.
GLOBAL_LIST_INIT(voice_line_sources, list(
	VOICE_PACK_MASC = /datum/voicepack/male,
	VOICE_PACK_MASC_ELF = /datum/voicepack/male/elf,
	VOICE_PACK_MASC_DWARF = /datum/voicepack/male/dwarf,
	VOICE_PACK_MASC_GOBLIN = /datum/voicepack/male/goblin,
	VOICE_PACK_MASC_MOTH = /datum/voicepack/male/moth,
	VOICE_PACK_MASC_FOP = /datum/voicepack/male/foppish,
	VOICE_PACK_MASC_STERN = /datum/voicepack/male/stern,
	VOICE_PACK_MASC_KNIGHT = /datum/voicepack/male/knight,
	VOICE_PACK_MASC_WARRIOR = /datum/voicepack/male/warrior,
	VOICE_PACK_MASC_WIZARD = /datum/voicepack/male/wizard,
	VOICE_PACK_MASC_EVIL = /datum/voicepack/male/evil,
	VOICE_PACK_FEM = /datum/voicepack/female,
	VOICE_PACK_FEM_ELF = /datum/voicepack/female/elf,
	VOICE_PACK_FEM_DWARF = /datum/voicepack/female/dwarf,
	VOICE_PACK_FEM_GOBLIN = /datum/voicepack/female/goblin,
	VOICE_PACK_FEM_MOTH = /datum/voicepack/female/moth,
	VOICE_PACK_FEM_WARRIOR = /datum/voicepack/female/warrior,
	VOICE_PACK_FEM_DAINTY = /datum/voicepack/female/dainty,
	VOICE_PACK_FEM_HAUGHTY = /datum/voicepack/female/haughty,
))

/// Packs from GLOB.voice_line_sources locked to certain species: the ones that have the pack by default,
/// or have it in extra_voice_line_sources
GLOBAL_LIST_INIT(racial_voice_line_sources, list(
	VOICE_PACK_MASC_ELF,
	VOICE_PACK_MASC_DWARF,
	VOICE_PACK_MASC_GOBLIN,
	VOICE_PACK_MASC_MOTH,
	VOICE_PACK_FEM_ELF,
	VOICE_PACK_FEM_DWARF,
	VOICE_PACK_FEM_GOBLIN,
	VOICE_PACK_FEM_MOTH,
))

/// What the voicepack select menu shows: category -> (emote key -> display name).
/// If an emote isn't here, players can't change it and it always plays from the default pack.
GLOBAL_LIST_INIT(voice_line_categories, list(
	"Laughter & Joy" = list(
		"laugh" = "Laugh",
		"chuckle" = "Chuckle",
		"giggle" = "Giggle",
		"cackle" = "Cackle",
		"pleased" = "Pleased",
	),
	"Pain" = list(
		"pain" = "Pain",
		"paincrit" = "Critical Pain",
		"painmoan" = "Pained Moan",
		"painscream" = "Pained Scream",
		"agony" = "Agony",
		"superagony" = "Ungodly Agony",
		"firescream" = "Burning Scream",
		"embed" = "Embedded Object",
		"groin" = "Groin Hit",
		"groan" = "Groan",
		"whimper" = "Whimper",
	),
	"Death & Suffocation" = list(
		"deathgurgle" = "Death Gurgle",
		"breathgasp" = "Gasp for Air",
		"choke" = "Choke",
		"drown" = "Drown",
		"gag" = "Gag",
	),
	"Combat & Effort" = list(
		"attack" = "Attack",
		"rage" = "Rage",
		"warcry" = "Warcry",
		"scream" = "Scream",
		"haltyell" = "Halt Yell",
		"strain" = "Strain",
		"fatigue" = "Fatigue",
		"jump" = "Jump",
		"leap" = "Leap",
	),
	"Expressions" = list(
		"hmm" = "Hmm",
		"hmph" = "Hmph",
		"huh" = "Huh",
		"hum" = "Hum",
		"shh" = "Shh",
		"psst" = "Psst",
		"grumble" = "Grumble",
		"sigh" = "Sigh",
		"cry" = "Cry",
		"gasp" = "Gasp",
		"moan" = "Moan",
		"sexmoanlight" = "Light Pleasure Moan",
		"sexmoanhvy" = "Heavy Pleasure Moan",
	),
	"Bodily Sounds" = list(
		"clearthroat" = "Clear Throat",
		"cough" = "Cough",
		"sneeze" = "Sneeze",
		"sniff" = "Sniff",
		"snore" = "Snore",
		"yawn" = "Yawn",
		"gulp" = "Gulp",
		"burp" = "Burp",
		"blink" = "Blink",
	),
	"Whistles & Gestures" = list(
		"whistle" = "Whistle",
		"attnwhistle" = "Attention Whistle",
		"iwhistle" = "Impressed Whistle",
		"wwhistle" = "Appreciative Whistle",
		"clap" = "Clap",
		"clap1" = "Single Clap",
		"slowclap" = "Slow Clap",
		"snap" = "Finger Snap",
		"snap2" = "Double Finger Snap",
		"snap3" = "Triple Finger Snap",
		"crack" = "Crack Knuckles",
		"facepalm" = "Facepalm",
		"salute" = "Salute",
		"stomp" = "Stomp",
	),
	"Animal Sounds" = list(
		"meow" = "Meow",
		"mreow" = "Mreow",
		"mrrp" = "Mrrp",
		"purr" = "Purr",
		"prbt" = "Prbt",
		"trill" = "Trill",
		"hiss" = "Lizard Hiss",
		"phiss" = "Hiss",
		"bellow" = "Bellow",
		"squeal" = "Squeal",
		"thump" = "Tail Thump",
		"bark" = "Bark",
		"growl" = "Growl",
		"howl" = "Howl",
		"roar" = "Roar",
		"whine" = "Whine",
		"fwhine" = "Venard Whine",
		"yip" = "Yip",
		"psnort" = "Long Snort",
		"oink" = "Oink",
		"moo" = "Moo",
		"bleat" = "Bleat",
		"squeak" = "Squeak",
		"caw" = "Caw",
		"peep" = "Peep",
		"hoot" = "Hoot",
		"chitter" = "Chitter",
		"flutter" = "Flutter",
	),
	"Construct Sounds" = list(
		"creak" = "Creak",
		"tick" = "Tick",
		"spark" = "Spark",
	),
))

/// Voicepack put together from other packs' lines. Has no sounds of its own, just points to those packs.
/datum/voicepack/custom
	/// Emote key -> pack to play it from
	var/list/lines = list()
	/// Used for anything not in lines
	var/datum/voicepack/fallback

/datum/voicepack/custom/New(list/line_sources, datum/voicepack/default_pack)
	for(var/key in line_sources)
		var/source_path = GLOB.voice_line_sources[line_sources[key]]
		lines[key] = GLOB.voice_packs[source_path]
		preview |= key

	// Prefs can get applied to the same mob twice, so don't wrap a custom pack in another custom pack
	if(istype(default_pack, /datum/voicepack/custom))
		var/datum/voicepack/custom/previous_pack = default_pack
		default_pack = previous_pack.fallback

	fallback = default_pack
	if(fallback)
		preview |= fallback.preview

/datum/voicepack/custom/get_sound(soundin, modifiers)
	var/datum/voicepack/source = lines[soundin] || fallback
	return source?.get_sound(soundin, modifiers)

/// Checks that this pack from GLOB.voice_line_sources has a sound for the emote
/proc/is_valid_voice_line(key, source_name)
	if(!istext(key) || !istext(source_name))
		return FALSE

	var/source_path = GLOB.voice_line_sources[source_name]
	if(!source_path)
		return FALSE

	var/is_known_key = FALSE
	for(var/category in GLOB.voice_line_categories)
		if(key in GLOB.voice_line_categories[category])
			is_known_key = TRUE
			break
	if(!is_known_key)
		return FALSE

	var/datum/voicepack/source = GLOB.voice_packs[source_path]
	return !!source.get_sound(key)

/// Collects all lines and their variants for the voicepack select menu.
/// Packs inherit most of their lines from each other, so ones that sound the same become a single variant.
/proc/build_voice_line_catalog()
	. = list()
	for(var/category in GLOB.voice_line_categories)
		var/list/category_lines = GLOB.voice_line_categories[category]
		for(var/key in category_lines)
			UNTYPED_LIST_ADD(., list(
				"key" = key,
				"name" = category_lines[key],
				"category" = category,
				"variants" = get_voice_line_variants(key),
			))

/// Returns a list of variants. Each variant is a list of source names that sound the same.
/proc/get_voice_line_variants(key)
	var/list/variants_by_sounds = list()
	for(var/source_name in GLOB.voice_line_sources)
		var/datum/voicepack/source = GLOB.voice_packs[GLOB.voice_line_sources[source_name]]
		var/sounds_id = get_voice_line_sounds_id(source, key)
		if(!sounds_id)
			continue

		var/list/variant = variants_by_sounds[sounds_id]
		if(variant)
			variant += source_name
			continue
		variants_by_sounds[sounds_id] = list(source_name)

	. = list()
	for(var/sounds_id in variants_by_sounds)
		UNTYPED_LIST_ADD(., variants_by_sounds[sounds_id])

/// ID made from all the sound files a line can play, null if the pack doesn't have the line.
/// Some packs return the full list, others just pick() a file from it, so those we have to call over and over.
/proc/get_voice_line_sounds_id(datum/voicepack/source, key)
	var/list/sounds = list()
	var/repeats = 0
	while(repeats < VOICE_LINE_REPEAT_LIMIT)
		var/result = source.get_sound(key)
		if(!result)
			return null

		if(islist(result))
			for(var/sound_file in result)
				sounds |= "[sound_file]"
			break

		if("[result]" in sounds)
			repeats++
			continue
		sounds += "[result]"
		repeats = 0

	return jointext(sortList(sounds), "|")

#undef VOICE_LINE_REPEAT_LIMIT
