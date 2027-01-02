#define FAMILIAR_PLANE_FAE "fae"
#define FAMILIAR_PLANE_ELEMENTAL "elemental"
#define FAMILIAR_PLANE_INFERNAL "infernal"
#define FAMILIAR_PLANE_VOID "void"

GLOBAL_LIST_INIT(familiar_types, list(
				"Sprite" = /mob/living/carbon/human/species/familiar/fae,
				"Hellhound" = /mob/living/carbon/human/species/familiar/infernal,
				"Warden" = /mob/living/carbon/human/species/familiar/elemental,
				"Void Drakeling" = /mob/living/carbon/human/species/familiar/void,
				"Pondstone Toad" = /mob/living/carbon/human/species/familiar/elemental/pondstone_toad,
				"Mist Lynx" = /mob/living/carbon/human/species/familiar/fae/mist_lynx,
				"Rune Rat" = /mob/living/carbon/human/species/familiar/fae/rune_rat,
				"Vaporroot Wisp" = /mob/living/carbon/human/species/familiar/fae/vaporroot_wisp,
				"Ashcoiler" = /mob/living/carbon/human/species/familiar/infernal/ashcoiler,
				"Glimmer Hare" = /mob/living/carbon/human/species/familiar/fae/glimmer_hare,
				"Hollow Antlerling" = /mob/living/carbon/human/species/familiar/fae/hollow_antlerling,
				"Gravemoss Serpent" = /mob/living/carbon/human/species/familiar/elemental/gravemoss_serpent,
				"Starfield Zad" = /mob/living/carbon/human/species/familiar/fae/starfield_crow,
				"Emberdrake" = /mob/living/carbon/human/species/familiar/infernal/emberdrake,
				"Ripplefox" = /mob/living/carbon/human/species/familiar/fae/ripplefox,
				"Whisper Stoat" = /mob/living/carbon/human/species/familiar/fae/whisper_stoat,
				"Thornback Turtle" = /mob/living/carbon/human/species/familiar/elemental/thornback_turtle,
				"Brass Thrum" = /mob/living/carbon/human/species/familiar/elemental/brass_thrum,
				"Gemspire Beetle" = /mob/living/carbon/human/species/familiar/elemental/gemspire_beetle,
				"Infernal Armour" = /mob/living/carbon/human/species/familiar/infernal/armour,
				"Infernal Blade" = /mob/living/carbon/human/species/familiar/infernal/sword,
))

GLOBAL_LIST_INIT(familiar_display_names, list(
				/mob/living/carbon/human/species/familiar/fae = "Sprite",
				/mob/living/carbon/human/species/familiar/infernal = "Hellhound",
				/mob/living/carbon/human/species/familiar/elemental = "Warden",
				/mob/living/carbon/human/species/familiar/void = "Void Drakeling",
				/mob/living/carbon/human/species/familiar/elemental/pondstone_toad = "Pondstone Toad",
				/mob/living/carbon/human/species/familiar/fae/mist_lynx = "Mist Lynx",
				/mob/living/carbon/human/species/familiar/fae/rune_rat = "Rune Rat",
				/mob/living/carbon/human/species/familiar/fae/vaporroot_wisp = "Vaporroot Wisp",
				/mob/living/carbon/human/species/familiar/infernal/ashcoiler = "Ashcoiler",
				/mob/living/carbon/human/species/familiar/fae/glimmer_hare = "Glimmer Hare",
				/mob/living/carbon/human/species/familiar/fae/hollow_antlerling = "Hollow Antlerling",
				/mob/living/carbon/human/species/familiar/elemental/gravemoss_serpent = "Gravemoss Serpent",
				/mob/living/carbon/human/species/familiar/fae/starfield_crow = "Starfield Zad",
				/mob/living/carbon/human/species/familiar/infernal/emberdrake = "Emberdrake",
				/mob/living/carbon/human/species/familiar/fae/ripplefox = "Ripplefox",
				/mob/living/carbon/human/species/familiar/fae/whisper_stoat = "Whisper Stoat",
				/mob/living/carbon/human/species/familiar/elemental/thornback_turtle = "Thornback Turtle",
				/mob/living/carbon/human/species/familiar/elemental/brass_thrum = "Brass Thrum",
				/mob/living/carbon/human/species/familiar/elemental/gemspire_beetle = "Gemspire Beetle",
				/mob/living/carbon/human/species/familiar/infernal/armour	= "Infernal Armour",
				/mob/living/carbon/human/species/familiar/infernal/sword	= "Infernal Blade"
))

GLOBAL_LIST_INIT(familiar_lore_blurbs, list(
	/mob/living/carbon/human/species/familiar/fae = "Sprites are a particularly small manner of fae-creature known often to surround groves frequented by their kind. Often taken as a sign of good luck, although they are occasionally mistaken for Will-o'-the-wisps.",
	/mob/living/carbon/human/species/familiar/infernal = "Hellhounds are lesser infernals, creatures of daemonic fire. Though all daemons are creatures of hatred, these are weak enough to be safely bound by mortals... probably.",
	/mob/living/carbon/human/species/familiar/elemental = "Wardens are lesser elementals, creatures of unyielding rock. Their forms are malleable as clay when they need to be, but durable as a boulder in times of duress.",
	/mob/living/carbon/human/species/familiar/void = "Void Drakelings are creatures of arcyne hubris, created by tearing a fragment of draconic power from the void. They are voracious, dangerous, and terribly intelligent.",
	/mob/living/carbon/human/species/familiar/elemental/pondstone_toad = "Pondstone Toads are ancient, patient creatures, said to carry the wisdom of the marshes. They are calm, resilient, and often serve as silent observers.",
	/mob/living/carbon/human/species/familiar/fae/mist_lynx = "Mist Lynxes are elusive and mysterious, moving unseen through fog and shadow. They are clever, perceptive, and fiercely loyal to those they trust.",
	/mob/living/carbon/human/species/familiar/fae/rune_rat = "Rune Rats are quick-witted and curious, always seeking knowledge. They are drawn to secrets and the written word, leaving trails of glowing runes wherever they go.",
	/mob/living/carbon/human/species/familiar/fae/vaporroot_wisp = "Vaporroot Wisps are gentle spirits of mist and healing. They drift quietly, bringing calm and comfort to those around them.",
	/mob/living/carbon/human/species/familiar/infernal/ashcoiler = "Ashcoilers are serpents born in infernal flame. Beings of malice and cunning, they will happily be the rope for anyone foolish enough to summon one to hang themselves with.",
	/mob/living/carbon/human/species/familiar/fae/glimmer_hare = "Glimmer Hares are quick and elusive, their bodies shimmering with light. They are symbols of luck and agility, always a step ahead of danger.",
	/mob/living/carbon/human/species/familiar/fae/hollow_antlerling = "Hollow Antlerlings are gentle forest spirits, symbols of luck and renewal. They are playful, curious, and bring fortune to their companions.",
	/mob/living/carbon/human/species/familiar/elemental/gravemoss_serpent = "Gravemoss Serpents are ancient guardians of the earth, their scales flecked with lichen and grave-dust. They are wise, patient, and deeply connected to the cycle of life and death.",
	/mob/living/carbon/human/species/familiar/fae/starfield_crow = "Starfield Crows are mysterious and intelligent, their feathers shimmering with constellations. They are omens of fate and keepers of secrets.",
	/mob/living/carbon/human/species/familiar/infernal/emberdrake = "Emberdrakes are draconic infernals, beings of malice in truth unrelated to drakkyn and their kin.",
	/mob/living/carbon/human/species/familiar/fae/ripplefox = "Ripplefoxes are tricksters and guides, flickering at the edge of sight. They are masters of illusion and always seem to know more than they let on.",
	/mob/living/carbon/human/species/familiar/fae/whisper_stoat = "Whisper Stoats are subtle and insightful, listening to thoughts and secrets. They are trusted confidants and clever companions.",
	/mob/living/carbon/human/species/familiar/elemental/thornback_turtle = "Thornback Turtles are sturdy guardians, embodying endurance and protection. They are slow to anger but steadfast in defense of their friends.",
	/mob/living/carbon/human/species/familiar/elemental/brass_thrum = "A elemental spider-like creature of brass and whirring gears, its movements precise and accompanied by a faint, rhythmic hum.",
	/mob/living/carbon/human/species/familiar/elemental/gemspire_beetle = "A four-legged, spider-like automaton adorned with crystalline spires, blending arcane energy with intricate clockwork.",
	/mob/living/carbon/human/species/familiar/infernal/armour = "A suit of armour held together by infernal energies, serving those who are brave enough to tame it.",
	/mob/living/carbon/human/species/familiar/infernal/sword = "A cursed sword from deepest pits of underworld, its loyalty is as fickle as lifespan of its masters.",
	))

GLOBAL_LIST_INIT(fae_familiars, list(
	"Sprite" = /mob/living/carbon/human/species/familiar/fae,
	"Mist Lynx" = /mob/living/carbon/human/species/familiar/fae/mist_lynx,
	"Rune Rat" = /mob/living/carbon/human/species/familiar/fae/rune_rat,
	"Vaporroot Wisp" = /mob/living/carbon/human/species/familiar/fae/vaporroot_wisp,
	"Glimmer Hare" = /mob/living/carbon/human/species/familiar/fae/glimmer_hare,
	"Hollow Antlerling" = /mob/living/carbon/human/species/familiar/fae/hollow_antlerling,
	"Ripplefox" = /mob/living/carbon/human/species/familiar/fae/ripplefox,
	"Whisper Stoat" = /mob/living/carbon/human/species/familiar/fae/whisper_stoat,
	"Starfield Zad" = /mob/living/carbon/human/species/familiar/fae/starfield_crow,
))

GLOBAL_LIST_INIT(infernal_familiars, list(
	"Hellhound" = /mob/living/carbon/human/species/familiar/infernal,
	"Ashcoiler" = /mob/living/carbon/human/species/familiar/infernal/ashcoiler,
	"Emberdrake" = /mob/living/carbon/human/species/familiar/infernal/emberdrake,
	"Infernal Armour" = /mob/living/carbon/human/species/familiar/infernal/armour,
	"Infernal Blade" = /mob/living/carbon/human/species/familiar/infernal/sword,
))

GLOBAL_LIST_INIT(elemental_familiars, list(
	"Warden" = /mob/living/carbon/human/species/familiar/elemental,
	"Pondstone Toad" = /mob/living/carbon/human/species/familiar/elemental/pondstone_toad,
	"Gravemoss Serpent" = /mob/living/carbon/human/species/familiar/elemental/gravemoss_serpent,
	"Thornback Turtle" = /mob/living/carbon/human/species/familiar/elemental/thornback_turtle,
	"Brass Thrum" = /mob/living/carbon/human/species/familiar/elemental/brass_thrum,
	"Gemspire Beetle" = /mob/living/carbon/human/species/familiar/elemental/gemspire_beetle,
))

GLOBAL_LIST_INIT(void_familiars, list(
	"Drakeling" = /mob/living/carbon/human/species/familiar/void,
))

GLOBAL_LIST_INIT(planar_lists, list(
	FAMILIAR_PLANE_FAE = GLOB.fae_familiars,
	FAMILIAR_PLANE_INFERNAL = GLOB.infernal_familiars,
	FAMILIAR_PLANE_ELEMENTAL = GLOB.elemental_familiars,
	FAMILIAR_PLANE_VOID = GLOB.void_familiars
))

GLOBAL_LIST_INIT(familiar_advertised, list())

#define NONCON_POSSESS_TIMELIMIT 15 // in minutes. doesn't apply if the person allows the possession, for longer arrangements
#define HERESYDESC_INFERNAL_PASSIVE "It radiates a strange malice."
#define HERESYDESC_INFERNAL_PASSIVE_OBVIOUS "It shimmers with infernal flame!"
#define HERESYDESC_INFERNAL_ACTIVE "Its hellish flames wreath its bearer... parting them will break the link!"

#define FAMILIAR_MSG_ONE_BOUND "You can only bind one familiar at once!"
#define FAMILIAR_MSG_NO_CANDIDATE "No valid familiar candidate found!"
#define FAMILIAR_MSG_CONNECT_PROMPT "You make a connection. What are you trying to say?"
#define FAMILIAR_RELEASE_NAME "Release Familiar"
#define FAMILIAR_RELEASE_DESC "Terminate your contract with a familiar, sending them back from whence they came unharmed."
#define FAMILIAR_TUTORIAL_INTRO "You are a familiar: a lesser being drawn from the outer planes."
#define FAMILIAR_TUTORIAL_REFUGE "for those of little power like yourself, the mortal realm is a safer place to"
#define FAMILIAR_TUTORIAL_OUTRO "Serve your summoner, learn from this realm, and return stronger"
