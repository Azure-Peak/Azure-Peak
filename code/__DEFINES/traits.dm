#define SIGNAL_ADDTRAIT(trait_ref) ("addtrait " + trait_ref)
#define SIGNAL_REMOVETRAIT(trait_ref) ("removetrait " + trait_ref)

/// Items supplied by the church cannot be donated to its altar.
#define TRAIT_CHURCH_IMPORTED "church_imported"

// ROGUETRAITS (description when rmb skills button)
#define TRAIT_WEBWALK "Webwalker"
#define TRAIT_WEBSPINNER "Webspinner"
#define TRAIT_NOSTINK "Dead Nose"
#define TRAIT_JESTERPHOBIA "Jesterphobic"
#define TRAIT_LEAPER "Leaper"
#define TRAIT_NUTCRACKER "Nutcracker"
#define TRAIT_SEEPRICES "Skilled Appraiser"
#define TRAIT_SEEPRICES_SHITTY "Appraiser"
#define TRAIT_NOBLE "Noble Blooded"
#define TRAIT_NOBLE_UNLANDED "Unlanded Noble"
#define TRAIT_DEFILED_NOBLE "Drained Noble Blood"
#define TRAIT_EMPATH "Empath"
#define TRAIT_EXPLOSIVE_SUPPLY "Explosive Supply"
#define TRAIT_DRUG_SUPPLY "Drug Supply"
#define TRAIT_BOMBER_EXPERT "Explosives Specialist"
#define TRAIT_SKILLBLESSED "Skill Blessed"
#define TRAIT_NASTY_EATER "Inhumen Digestion" //can eat rotten/raw/burned food, organs, and drink murky water. Does NOT protect against actual poisons.
#define TRAIT_WILD_EATER "Beastly Digestion" //can eat raw and rotten food and drink murky water
#define TRAIT_NISTEAN "Nistean" //mood debuff whewn eating meat
#define TRAIT_VEGAN "Végétal" // ditto, but for meat, seafood, dairy, etc
#define TRAIT_SANGUIVORE "Sanguivore"
#define TRAIT_INSPIRING_MUSICIAN "Inspiring Musician" // unlocks bardic inspiration stuff
#define TRAIT_SPELLCOCKBLOCK "Bewitched" //prevents spellcasting
#define TRAIT_ANTIMAGIC	"Anti-Magic"
#define TRAIT_PACIFISM	"Pacifism"
#define TRAIT_NOSLEEP "Sleepless"
#define TRAIT_FASTSLEEP "Fast Sleeper"
#define TRAIT_GOODSLEEP "Restful"
#define TRAIT_GOODLOVER "Fabled Lover"
#define TRAIT_UNSATISFIED "Unsatisfactory Act"
#define TRAIT_SEEDKNOW "Seed Knower"
#define TRAIT_SQUIRE_REPAIR "Squire Knowledge"
#define TRAIT_TRAINED_SMITH "Trained Smith"
#define TRAIT_EXPERT_FISHER "Expert Fisher"
#define TRAIT_FROZEN_STAMINA "Frozen Stamina"
#define TRAIT_DEATHBARGAIN "Death Bargain" // Used by UNDERMAIDEN'S BARGAIN
#define TRAIT_RITUALIST "Ritualist"	// Allows use of ritual chalk
#define TRAIT_LESSER_RITUALIST "Lesser Ritualist" // Allows limited use of ritual chalk
#define TRAIT_MARRIAGE_CAPABLE "Marriage Capable"
#define TRAIT_OUTDOORSMAN "Outdoorsman"
#define TRAIT_WATERSLEEP "Aquaphile" // outdoorsman but for water tiles. does NOT come with water breathing
#define TRAIT_SEA_DRINKER "Denizen of the Deep"
#define TRAIT_STUDENT		"Student"
#define TRAIT_INTELLECTUAL "Intellectual"
#define TRAIT_GOODCRAFTER "Dextrous"
#define TRAIT_GRAVEROBBER "Experienced Grave Robber"
#define TRAIT_MIRROR_MAGIC "Mirror Magic"
#define TRAIT_WITCH "They fear me, but I am useful to them."
#define TRAIT_PERMAMUTE "Permanent Mute"
#define TRAIT_EXCOMMUNICATED "Excommunicated"
#define TRAIT_JACKOFALLTRADES "Jack of All Trades"	//Reduces skill up cost
#define TRAIT_SIMPLESPEECH "Simple Speech" // Can only say the 1000 most common English-language words; other words get modified
#define TRAIT_ROYALSERVANT "Household Insight" // Let's you see the royals liked/hated food/drink
#define TRAIT_MOUNTABLE "Mount" //riding
#define TRAIT_GOODWRITER "Great Writer"
#define TRAIT_LEYLINE_HASTE "Leyline's Clarity"
#define TRAIT_SWIFTCAST "Spell Acceleration"
#define TRAIT_FOG_WARDED "Fog Warded"
#define TRAIT_ARMOR_BREAK "Loose Straps"
#define TRAIT_GOOD_MASSEUR "Good Masseur" // Makes massages give buffs. Massages without this buff give no mechanical benefit.

//Redundant traits? Probably can shoot these later, future coder.
#define TRAIT_XENOPHOBIC "Xenophobic"
#define TRAIT_TOLERANT "Tolerant"
#define TRAIT_HERETIC_SEER "Heretic Seer" //Works, but shows all ascendants + Faith salutes and on-examine, steps on the blessing of Matthios. Unused currently.
#define TRAIT_COUNTERCOUNTERSPELL "Counter Counterspell" //Only used for silence, do we need this?
#define TRAIT_HERESIARCH "Forbidden Knowledge" //unused save for (1) interaction w/ abyssal crystals being worse.

//IDK if we use these, at all genuinely
#define TRAIT_IWASREVIVED "iwasrevived" //prevents PQ gain from reviving the same person twice
#define TRAIT_IWASUNZOMBIFIED "iwasunzombified" //prevents PQ gain from curing a zombie twice
#define TRAIT_IWASHAUNTED "iwashaunted" //prevents spawning a haunt from a decapitated body twice
#define TRAIT_IWASROTCURED "iwasrotcured" // used to stop rotcuring zombies from interacting with TRAIT_DEATHSIGHT

//used for a far-travel zone I am uncertain we even have anymore/ever to begin with
#define TRAIT_CAVEDWELLER "Cave Dweller"

//Armor + Defensive Related
#define TRAIT_MEDIUMARMOR "Maille Training"
#define TRAIT_HEAVYARMOR "Plate Training"
#define TRAIT_DODGEEXPERT "Expert Dodger"
#define TRAIT_COMBAT_JMAN "Specialised Training"
#define TRAIT_COMBAT_NONEWSKILLS "Rigid Training"

//Combat Buff Conditionals
#define TRAIT_JOURNEYS_END "Journey's End"
#define TRAIT_RAGE "Rage"

//Health Related
#define TRAIT_CRITICAL_WEAKNESS "Critical Weakness"
#define TRAIT_SHATTER_KILL "Shatterable Form" //Lesser ver of critical weakness that only instantly kills on chest fractures/paralysis. ALSO prevents rolling voicepacks, used for skeletons.
#define TRAIT_DNR "Bane of Existence"
#define TRAIT_LASTLEGS "Last Legs" // can only be revived once

#define TRAIT_NOHEAL "Laden Soul" // Only affects magic healing, such as miracle or supernatural heals.
#define TRAIT_NOREGEN "Laden Body" // Only affects natural healing, such as resting, campfires, potions, etc.
#define TRAIT_HALFHEAL "Laden Lux" // -50% Magic Heal.
#define TRAIT_TAINTEDLUX "Tainted Lux" // lux can't be extracted surgically

#define TRAIT_EASYDISMEMBER	"Easy Dismemberment"
#define TRAIT_HARDDISMEMBER	"Hard Dismemberment"
#define TRAIT_EASYDECAPITATION "Easy Decapitation" //Standing decaps + easier delimbs even for players
#define TRAIT_NOPAIN	"Painless" //Notably does not function w/ silver weakness while sundered, we have an exclusion if we have TRAIT_LYCANRESILENCE
#define TRAIT_NOPAINSTUN	"Enduring" //Notably does not function w/ silver weakness while sundered, we have an exclusion if we have TRAIT_LYCANRESILENCE
#define TRAIT_NOBREATH	"Breathless"
#define TRAIT_DEATHLESS "Deathless"
#define TRAIT_TOXIMMUNE	"Poison Immune"

#define TRAIT_MISSING_NOSE "Missing Nose" //halved stamina regeneration
#define TRAIT_DISFIGURED "Disfigured"
#define TRAIT_CYCLOPS_LEFT "Cyclops (Left)" //poked left eye
#define TRAIT_CYCLOPS_RIGHT "Cyclops (Right)" //poked right eye

#define TRAIT_BLOOD_RESISTANCE "Thick Blooded" //50% less bleeding
#define TRAIT_CRITICAL_RESISTANCE "Critical Resistance" //shrug off a certain number of crits.

#define TRAIT_IRONMAN "Construct" // basically rotman but not really, used for diff flavor of some things

//Near the above, this makes you silver weak + while-sundered ignore paincrit traits, define another w/ TRAIT_LYCANRESILENCE if you need another silver weak, stun immune exemption that still burns from silver.
#define TRAIT_SILVER_WEAK "Silver Weakness"

//Second Chance related
#define TRAIT_ROTMAN "Rotman" //No heartbeat + can invoke Zizo ascension/not regular ascensions - Also lets you eat brains

//Vice traits
#define TRAIT_NO_AMBUSH "No Ambush" // You can't be ambushed, currently only used for forlorne vice.

//Gear Restriction Related Traits
#define TRAIT_ARMOUR_LIKED "Fitting Armour"
#define TRAIT_ARMOUR_DISLIKED "Misfitting Armour"
#define TRAIT_FENCERDEXTERITY "Fencer's Dexterity"
#define TRAIT_FREEBLADE "Free Blade"
#define TRAIT_FREEBLADEDEXTERITY "Fastidious Finesse"
#define TRAIT_NALEDI "Naledi Complex"
#define TRAIT_LONGSWORDSMAN "Master Longswordman"
#define TRAIT_SABRIST "Renowned Sabrist"
#define TRAIT_STANDARD_BEARER "Standard Bearer" //Can use the keep's standard to provide buffs and rally the retinue.
#define TRAIT_NOSHIELDS	"Shield Agnostic"

#define TRAIT_HONORBOUND "Honorbound Tattoos"
#define TRAIT_SHIRTLESS "Shirtless"
#define TRAIT_NUDIST "Nudist" //you can't wear most clothes
#define TRAIT_INHUMEN_ANATOMY "Inhumen Anatomy" //can't wear hats and shoes

//Factional traits
#define TRAIT_PURITAN "Otavan Emissary"
#define TRAIT_PURITAN_ADVENTURER "Interrogator" //technically not, but interrogation related so it goes here.
#define TRAIT_HEARTFELT "Heartfelt"
#define TRAIT_INQUISITION "Otavan Adherent"
#define TRAIT_CLERGY "Clergy of the Azurian Church"
#define TRAIT_BATHHOUSE "Bathhouse Employee" // Just used for the vault, so far. Can potentially see expansion.

//Edge case Factionals
#define TRAIT_UNCONVERTIBLE "Unconvertible" //patron-change related, unconvertable.
#define TRAIT_RECENT_CONVERT "Recent Convert"

//Fae Related Traits
#define TRAIT_ANCIENT_HAG "Ancient Hag" // Trait for ancient hags and ancient hags ONLY
#define TRAIT_FEYBOUND "Feybound" // Can use heart trees for travel
#define TRAIT_FEYTOUCHED "Feytouched" // Shown to the hag, but no mechanical effects

#define TRAIT_ROOT_WALKER "Root Walker"
#define TRAIT_WYRD_LABOURER "Wyrd Labourer" // Hag boon
#define TRAIT_CURSE_SCAR "Curse Scar"
#define TRAIT_BOGWALKER "Bogwalker"
#define TRAIT_NONAMESTEAL "Onomastic Freeze"
#define TRAIT_POSSESSED "Vessel"

//Deadites - Handles self healing + Examines + Combat/Mobility Shutdowns
#define TRAIT_DEADITE "Deadite"

//Skill Related Traits
#define TRAIT_GOODTRAINER "Good Trainer" //Combat skill leveling is equal to ours (current skill = what we train them as)
#define TRAIT_BADTRAINER "Bad Trainer" //Extra tier below combat skill leveling (current skill -2 is what we train them as)

//AREA BASED STATBOONS/MALUSES
#define TRAIT_GUARDSMAN "Vigilant Guardsman"
#define TRAIT_SACRED_GROUNDS "Sacred Grounds"
#define TRAIT_GUARDSMAN_DISGRACED "Disgraced Guardsman"
#define TRAIT_WOODSMAN "Talented Woodsman" //warden/poacher
#define TRAIT_TAVERN_FIGHTER "Tavern Fighter"
#define TRAIT_ANTHRAXI "Apex Predator" //underdark boon
#define TRAIT_DUNGEONMASTER "Ruthless Jailor"

//Levy Callouts
#define TRAIT_LEVY "Azurean Militia"

//Hearthstone port (Tracking)
#define TRAIT_PERFECT_TRACKER "Huntmaster" //Will always find any tracks and analyzes them perfectly.
#define TRAIT_DEATHSIGHT "Veiled Whispers" // Is notified when a player character dies, but not told exactly where or how.
//Hearthstone/Azure end.
#define TRAIT_TRACKLESS "Trackless"
#define TRAIT_NO_ROT "No Rot"

// ROGUEspecialTRAITS (description when rmb skills button)
#define TRAIT_CIVILIZEDBARBARIAN "Expert Pugilist"
#define TRAIT_ANNOYINGVOICE "Annoying Voice"
#define TRAIT_WATERBREATHING "Water Breathing"

// TENNITE PATRON GOD TRAITS
//ONE PANTHEON AGAINST THE DARKNESS

//Undivided
#define TRAIT_UNDIVIDED "The Ten Undivided"
//Astrata
#define TRAIT_APRICITY	"Apricity" //Decreased stamina regen time during "day" and less so during night
//Astrata (Sun Elf)
#define TRAIT_ASTRATAN_AFFINITY "Astratan Affinity" //Telling who's an Astratan on examine
//Noc
#define TRAIT_NIGHT_OWL "Night Owl" //mood buff at night + inverted sleepcycle during day
//Pestra
#define TRAIT_ROT_EATER "Blessing of Pestra" //can eat rotten food
//Dendor
#define TRAIT_KNEESTINGER_IMMUNITY "Blessing of Dendor"
#define TRAIT_LEECHIMMUNE "Unleechable" //leeches wont attach in bog squares + dendor boon.
#define TRAIT_LEECHRESIST "Leech Awareness" //leeches have a chance to be avoided (do we even use this for dendor, atm its just complete immunity)
//Necra
#define TRAIT_SOUL_EXAMINE "Blessing of Necra" //can check bodies to see if they have departed + can get luxthreads via rumaging/burials + underworld cooldown clearing w/ the carrageman
//Abyssor
#define TRAIT_ABYSSOR_SWIM "Blessing of Abyssor" //less base fatigue drain when swimming
#define TRAIT_DEEP_DREAMER "Deep Dreamer" //Abyssor's blessing lets the sleeper drift deeper into the unknowable depths of dream, granting 1-2 extra dream points each night.
#define TRAIT_DREAM_FRAGMENTS "Dream Fragments" // T3+ painter path only: access to the 'dream fragments' mechanic which gives them flavorful dreams that can bestow buffs to others
//Xylix
#define TRAIT_XYLIX "Blessing of Xylix" // secret thieves cant language
#define TRAIT_XYLIX_DEVOTEE "Xylixian Fateweaver" // fate-weaving and luck-based bonuses
#define TRAIT_BLACKLEG	"Blackleg" //Rig coin, dice, cards in your favor - UNUSED FOR NOW
//Malum
#define TRAIT_FORGEBLESSED "Blessing of Malum" //Reduces the fatigue cost of smithing a bit.
#define TRAIT_MALUMCHOSEN "Chosen of Malum" //Massively increase chance to craft items.
#define TRAIT_MALUM_CRAFTER "Crafter of Malum" // A small bonus to pseudorandomness increases when crafting items.
#define TRAIT_BETTER_SLEEP	"Better Sleep" //Recover more energy (blue bar) when sleeping
//Ravox
#define TRAIT_SHARPER_BLADES "Sharper Blades" //Weapons lose less blade integrity
#define TRAIT_BATTLEMASTER "Battlemaster" //You can use weapon specials no matter what
#define TRAIT_JUSTICARSIGHT "Blessing of Ravox" //Allows seeing bounties and crimes when examining outlaws.
//Eora
#define TRAIT_EXTEROCEPTION	"Exteroception" //See others' hunger and thirst; pairs well with empath.
#define TRAIT_EORAN_CALM "Eoran Calm"
#define TRAIT_EORAN_SERENE "Eoran Serenity"

//ASCENDANT GOD TRAITS
//TO PIERCE THE HEAVENS

//ZIZO
#define TRAIT_ZIZOSIGHT "Blessing of Zizo" // I can see just a bit more clearly in darkness + Does Necra's soulcheck thing.
#define TRAIT_WARLOCK "Warlock" // Cancels out weapon w/ casting penalities, exclusive to rituos
//Baotha
#define TRAIT_CRACKHEAD "Blessing of Baotha" //will never overdose
#define TRAIT_BAOTHAN_CALM "Baothan Calm" //no freakout! :3
//Fraggar
#define TRAIT_ORGAN_EATER "Blessing of Graggar" //can eat organs
//Matthios
#define TRAIT_MATTHIOS_EYES	"Eyes of Matthios" //Examine to see the most expensive item someone has (Replaces shitty-appraisal)

//OTHER/DEAD GOD/"GOD" TRAITS
// . . .

//Psydon
#define TRAIT_PSYDONIAN_GRIT "Psydonic Willpower" // Willpower-scaling boost to pain resistance. From X to XV, every point of WIL increases the chance of ignoring a paincrit check.
#define TRAIT_PSYDONITE "Psydonic Devotion" // Passively heals wounds at a slow rate, but doesn't restore lost blood. Negates the effects of all non-Psydonian miracles, save for Anastasis and Cure Rot.
//The Archdevil, Vheslyn, The Leviathan, The Earth Mover
#define TRAIT_UNFORGIVABLE "Unforgivable" //Handles Vheslynite gibbing, miracle backfires, confession/conversion killing, etc.

//Bishop robes/picking Eora things/louder prayers to admins/don't burn to doing Astrata's light
#define TRAIT_CHOSEN "Astrata's Chosen"

//Define this on the class via tempo-capable var or suffer our curse of woe
//Genuinely, don't add-trait this, ask Dev general on discord how to impliment this or check tempo-related PRs.
#define TRAIT_TEMPO	"Tempo Capable"

//Virtue related, also you need to add all of the guarded menu if you add this to make it function proper.
#define TRAIT_DECEIVING_MEEKNESS "Deceiving Meekness" //obfusicates hit chance + faith salute + str/con examines + appraise readout + hit location popup

//Inquis/Assassin only
#define TRAIT_BLACKBAGGER "Skilled Apprehender" // Allows the effective usage of garrotes and blackbags.

// LESS PLAYER FACING TRAITS
//use for NPC-exclusive stuff or stuff that's not visible in the trait panel/too-short-term
//Or so rare its probably not ever going to be seen

#define TRAIT_NO_VOICEPACK_OVERRIDE "DisablePrefVoicepacks" //Used for roles that should only be using their voicepacks added. MAKE sure you have a Fem+Masq one.
#define TRAIT_NOZIZORECRUIT "Non Recruitable NPC" //Non-user facing trait that prevents recruiting NPCs w/ gravemark, prevents exploits + edge cases
#define TRAIT_NOVAMPMITOSIS "No Bloodpool Vampires" //Non-user facing trait that prevents summoning lesser servants -> use for thinbloods + migrant vampires or w/e so they can't double in numbers.
#define TRAIT_EMPOWERED_UNARMED "Empowered Unarmed" // Temporary trait — next unarmed attack bypasses defense
#define TRAIT_DODGE_NO_MOVE "Dodge No Move" // Dodge rolls still happen but the mob doesn't physically move
#define TRAIT_VENDETTA "Vendetta" // Trait for xylixan opponent and caster, allows for clashing in the azure_combat file similar to Dulist Rings
#define TRAIT_NPC_EXAMINE "NPC Examination" //Mindless NPC examination check, goes through armor.
#define TRAIT_AI_DISABLED "AI Disabled"

//Temp Traits - Usually Short-Term Buffs
#define TRAIT_ADRENALINE_RUSH "Adrenaline Rush"
#define TRAIT_NODEF "Recklessness" //Inability to parry at all
#define TRAIT_VAMPIRE_SPAWN_PROTECTION "Vampire Spawn Protection"

// POWERFUL TRAITS WE SHOULD NOT GIVE OUT EASILY
#define TRAIT_INFINITE_STAMINA "Boundless Stamina" //for ai/antag bosses/simplemobs. Disables the stamina system completely.
#define TRAIT_HALLOWED "Hallowed" //No need of psicross req for miracles.
#define TRAIT_SHOCKIMMUNE "Shock Immunity"
#define TRAIT_INFINITE_ENERGY "Boundless Energy" //infinite fatigue (blue bar) but not infinite stamina
#define TRAIT_BREADY "Battleready" //Above, but to a lesser degree. No cmode drain.
#define TRAIT_HIGHER_CMODE_DRAIN "Short of Breath"
#define TRAIT_LONGSTRIDER "Longstrider" //No slowdown on mud tiles
#define TRAIT_RALLIED "Rallied" //Immunity to panic / heart attack

#define TRAIT_NOFALLDAMAGE1 "Fall Damage Reduction"
#define TRAIT_NOFALLDAMAGE2 "Fall Damage Immunity"
#define TRAIT_AMORPHOUS_LANDING "Amorphous Landing"

#define TRAIT_STRONGBITE "Strong Bite" //Higher critrate + damage
#define TRAIT_STRONGKICK "Strong Kick" //Knockdown to the floor guarrenteed if it hits + knockback a tile
#define TRAIT_ARMOR_NOSPDCAP "Armour Unburdened" //Armor slowdowns do not apply.
#define TRAIT_ANTISCRYING "Non-Detection"

#define TRAIT_HARDSOLE		"Hard Sole" //No glass shard hardstun w/out footwear
#define TRAIT_TOUGH_COOKIE "Tough Cookie" //Total Maneater Immunity
#define TRAIT_ZJUMP "High Jumping" //Jump between Z levels, oh god oh fuck.
#define TRAIT_GRABIMMUNE "Unstoppable"
#define TRAIT_BASHDOORS "Door Basher" //Destroy doors by walking into them
#define TRAIT_WOODWALKER "Woodwalker" //Boak/Virtue

//Role Unique flavor traits
#define TRAIT_MANORKEEPER "Manorkeeper" // Flavortext-related for the Absolver.
#define TRAIT_MANIAC_AWOKEN "Awoken" //Trey Liam. No, He doesn't exist.

#define TRAIT_AZURENATIVE "Azure Native" //ambushes only trigger when sprinting, exclusive to black oaks.

//Magic Related
#define TRAIT_ARCYNE "Arcyne Training" //enables full-mage interactions
#define TRAIT_LEYLINE_ATTUNEMENT "Leyline Attunement" //enables echanting
#define TRAIT_LEYLINE_EXPERTISE "Leyline Expertise" // gives more leyline charges

//Antagonist role unique
#define TRAIT_DREAMWALKER "Dreamwalker"
#define TRAIT_NOPVE "Natural Accord" //Hag only. PVE exemption.
#define TRAIT_VAMPBITE "Vampire Bite" //Handles hazy effect on vamp biting
#define TRAIT_VAMP_DREAMS "vamp_dreams" //Technically non-player trait panel, but lets vamps do their nighttime "dreaming" w/ coffins
#define TRAIT_LYCANRESILENCE "Werewolf Resilence" //handles self healing + silversunder pain immunity

#define TRAIT_KNOWNCRIMINAL "Known Criminal" //BANDIT! Examine

// Sight Related
#define TRAIT_DARKVISION "Darksight"
#define TRAIT_NITEVISION "Nitevision"
#define TRAIT_NOCSHADES "Nocshaded"

// PATRON GOD CURSES

#define TRAIT_CURSE "Curse" //source
#define TRAIT_CURSE_ASTRATA "Curse of Astrata" //Cannot sleep and burn up in sunlight
#define TRAIT_CURSE_NOC "Curse of Noc" //Cannot use magic and burn up in moonlight
#define TRAIT_CURSE_DENDOR "Curse of Dendor"//It will do something once I decide what that will be
#define TRAIT_CURSE_ABYSSOR "Curse of Abyssor" //fears the water and cannot open sleep menu
#define TRAIT_CURSE_RAVOX "Curse of Ravox" // effect same as -2 (-40% parry -40% dodge -40% accuracy) to all weapon skills
#define TRAIT_CURSE_NECRA "Curse of Necra" //critical weakness and CON nuke
#define TRAIT_CURSE_XYLIX "Curse of Xylix" //no fortune
#define TRAIT_CURSE_PESTRA "Curse of Pestra" //less stamina, cannot run and missing nose
#define TRAIT_CURSE_MALUM "Curse of Malum" //cannot craft or use smith hammer or level skills in sleep menu
#define TRAIT_CURSE_EORA "Curse of Eora" //world is ugly

//For non-antags to exempt them from curses, currently only the bishop has this (Why?)
#define TRAIT_CURSE_RESIST "Curse Resistance"

// ASCENDANT CULTIST TRAITS (cursed-gear related) -> Matthiosians recognise each other.
#define TRAIT_FREEMAN "Blessing of Matthios" //Matthiosian cultists can recognise each other + can use exclusive gear
#define TRAIT_CABAL "Of the Cabal" //Zizo cultists can use exclusive gear
#define TRAIT_HORDE "Anointed" //Graggarites can use exclusive gear
#define TRAIT_DEPRAVED "Fallen" //Baothans can use exclusive gear
#define TRAIT_DUSTRUNNER "Dust Runner" //Dust runners recognize each other, and are known to bathhouse workers and matthiosites

// ASSASSIN ANTAG TRAITS
#define TRAIT_CLAIMED_BY_DARKSTAR "Claimed by the Dark Star" // applied to targeted users that get dagger'd
#define TRAIT_ASSASSIN	"Assassin" // needed by assassin to use dagger


//ASCENDANT GOD CURSES

#define TRAIT_CURSE_ZIZO "Curse of Zizo" //int nuke and no magic
#define TRAIT_CURSE_GRAGGAR "Curse of Graggar" //str nuke, inhumen anatomy and disfigurment
#define TRAIT_CURSE_MATTHIOS "Curse of Matthios" //lck nuke and clumsy
#define TRAIT_CURSE_BAOTHA "Curse of Baotha" //nudist

//Travel Zone Traits
#define TRAIT_BANDITCAMP "banditcamp" //Access to the bandit camp on the wretchcoast Z level
#define TRAIT_VAMPMANSION "vampiremansion" //Access to the vampire manor on the wretchcoast Z level
#define TRAIT_LICHLAIR "lichlair" //Access to the lich's lair on the CentCom Z level.
#define TRAIT_ZURCH	"Hidden Domiciles" //allows entry to ascendant church
#define TRAIT_CAREFULTRIP "Careful Interloper" // allows entry to wretch z-level only when unobserved

//Conversion Antag Related
#define TRAIT_SILVER_BLESSED "Silverblessed"
#define TRAIT_UNLYCKERABLE "Lycker Immunity"
#define TRAIT_NOWW "Werevolf Immunity"
#define TRAIT_ZOMBIE_IMMUNE "Deadite Immunity" //immune to deadite infection
#define TRAIT_QUICKSILVERRESISTANT "Quicksilver Resistance" //inability to deconvert

//Dusting/Respawn related
#define TRAIT_DUSTABLE "Dustable"
#define TRAIT_SKELETAL_GIB_ON_DEATH "Skeletal Unraveling" //non-player facing in traits, intended for skeletons in odd places
#define TRAIT_DUST_LEAVE_HEAD "Dust Leave Head"
#define TRAIT_DUST_DELETE_GEAR "Dust Delete Gear"
#define TRAIT_SECONDLIFE "Second Life"

//Abyssorcult --
#define TRAIT_INK_AFFINITY "Paint Affinity"
#define TRAIT_BLEED_PAINT "Paint Blood"

// Generic
#define TRAIT_NOMOOD "Moodless"
#define TRAIT_DETACHED "Detached"
#define TRAIT_BAD_MOOD "Bad Mood"
#define TRAIT_BEAUTIFUL "Beautiful"
#define TRAIT_BEAUTIFUL_UNCANNY "Eerie Beauty"
#define TRAIT_SIMPLE_WOUNDS "simple_wounds"
#define TRAIT_DOMESTIC_ANIMAL "domestic_animal"
#define TRAIT_HALTERED "haltered"
#define TRAIT_LIMPDICK "Limp Dick"
#define TRAIT_STEELHEARTED "Steelhearted" //no bad mood from dismembering or seeing this
#define TRAIT_NIHILIST "Nihilist" //no bad mood from dismembering only
#define TRAIT_PSYCHOSIS "Psychosis" //replaces all ambience with creepy shit
#define TRAIT_SCREENSHAKE "Tremors" //screen will always be shaking, you cannot stop it
#define TRAIT_NORUN "Decayed Flesh"
#define TRAIT_LEPROSY "Leprosy"
#define TRAIT_NUDE_SLEEPER "Nude Sleeper"
#define TRAIT_OUTLAW "Outlaw" //Disables Miesters + Most Solar Ascensions
#define TRAIT_TECHNOPHOBE "Technophobe"
#define TRAIT_BIGGUY "Big Guy"
#define TRAIT_RESIDENT "Resident"
#define TRAIT_WELLKNOWN "Well Known"
#define TRAIT_UNSEEMLY "Ugly"
#define TRAIT_DUALWIELDER "Dual Wielder"
#define TRAIT_AMBIDEXTROUS "Ambidextrous"
#define TRAIT_SENTINELOFWITS "Sentinel of Wits"
#define TRAIT_KEENEARS "Keen Ears"
#define TRAIT_CICERONE "Cicerone"
#define TRAIT_FACELESS_KNOWN "Faceless but Known" //recognizable despite having no face (skeletonized head - for skeleton) — does NOT bypass TRAIT_DISFIGURED
#define TRAIT_NOHUNGER	"Foodless"
#define TRAIT_LIGHT_STEP	"Light Step"
#define TRAIT_STRENGTH_UNCAPPED "Strength Unbound"	//ignores the STR softcap.
#define TRAIT_NECRAS_VOW "Necra's Vow"
#define TRAIT_PESTRAS_BLESSING "Pestra's blessing"
#define TRAIT_COMBAT_AWARE	"Combat Aware"
#define TRAIT_EQUESTRIAN "Equestrian"
#define TRAIT_REGROW_LIMBS "Regrow Limbs"
#define TRAIT_MUSES_GRACE	"Muses Grace"
#define TRAIT_SUNLIGHT_SENSITIVE "Sunlight Sensitivity"
#define TRAIT_CAUSTIC "Unsafe"
// ARMOR / CLOTHING GIVEN TRAITS (GIVEN BY WEARING CLOTHES/ARMOR PIECES)
#define TRAIT_MONK_ROBE	"Holy Vestatures"
#define TRAIT_BITERHELM "Helmetbiter" // just use this to get helmets which are bitey.
#define TRAIT_HARDSHELL "Hardshell" //Gudgebarer armor parrycap
#define TRAIT_GARRISON_ITEM "Garrison Item"
#define TRAIT_WEATHER_PROTECTED "Weather Protected"
#define TRAIT_WHITE_STAG "Stag Protection"
#define TRAIT_EDIT_DESCRIPTORS "Edit Descriptors"
#define TRAIT_NIGHT_OWL_LESSER "Nocturnal" // inverted sleepcycle but no moodbuff
#define TRAIT_IRON_WEAK "Iron Weakness" // iron items are uncomfy, and deal increased force to you
#define TRAIT_LESSER_FAE "Lesser Fae" // for fae familiars. harsher ironweakness

//Ecom Related traits
#define TRAIT_DEBTOR "Default Debtor"
#define TRAIT_DEBTOR_CROWN "Default Debtor (Crown)"
#define TRAIT_DEBTOR_CHURCH "Default Debtor (Church)"
#define TRAIT_DEBTOR_MERCHANT "Default Debtor (Merchant)"
#define TRAIT_DEBTOR_BATHHOUSE "Default Debtor (Bathhouse)"
#define TRAIT_AGENT_MERCHANT "Agent of the Trading Company"
#define TRAIT_AGENT_BATHHOUSE "Agent of the Bathhouse"
#define TRAIT_AGENT_CHURCH "Ecclesiastical Benefactor"
#define TRAIT_ARREARS "Poll Levy Arrears"
#define TRAIT_PATRONAGE_GRANT "patronage_grant"

//Decree related traits
#define TRAIT_ALDERMAN "Alderman of the Assembly"
#define TRAIT_ALDERMAN_CENSURED "Assembly Censure"

// Economic Roles Traits
// Most of these should NOT be given to any true combat roles (I.E. anything with Dexpert or Miracle / Good Magic) with very few exceptions
// Pilgrims and non-combat roles can have these as a treat
// Most crafting skills are now gated to Apprentice, unless there's a corresponding trait that unlocks them. These are gained for free by economic roles, and towner jobs
// Carpentry and Masonry are niche skills used for building and repairing structures, therefore they're not gated.
#define TRAIT_MEDICINE_EXPERT "Expert Physicker" // Medicine
#define TRAIT_ALCHEMY_EXPERT "Expert Alchemist" // Alchemy. This is completely gated by default.
#define TRAIT_SMITHING_EXPERT "Expert Forgehand" // X-Smithing, Smelting, Engineering, Mining, Pottery.
#define TRAIT_SEWING_EXPERT "Expert Clothier" // Sewing, Skincrafting, Leathercraft and Butchering.
#define TRAIT_SURVIVAL_EXPERT "Expert Survivalist" // Butchering, Cooking, Fishing & Skincraft, Sewing = Jman.

// Specialist traits for soilson / farmers / herders
#define TRAIT_HERDSMAN "Herdsman"
#define TRAIT_SHEPHERD "Shepherd"
#define TRAIT_SWINEHERD "Swineherd"
#define TRAIT_COWHERD "Cowherd"
#define TRAIT_POULTER "Poulter"
#define TRAIT_SPIDERWARD "Spiderward"
#define TRAIT_WARRENER "Warrener"
#define TRAIT_FURRIER "Furrier"
#define TRAIT_STUDMASTER "Studmaster"

#define TRAIT_HOMESTEAD_EXPERT "Expert Homesteader" // Farming, Mining, Cooking, Fishing, Butchering, Lumberjacking (All Labor), Pottery. Skincraft + Sewing = Jman.
#define TRAIT_SELF_SUSTENANCE "Self-Sustenance" // Unlocks all gated crafting skills to Jman and grants Squire Repair. Wretches & Antags only.
#define TRAIT_SELF_RELIANCE "Self-Reliance" // Unlocks all gated crafting skills to Jman, only.
#define TRAIT_MASTERFUL_HUNTER "Masterful Hunter" // Hunting is a specialty skill, this trait should only be granted to select classes.
#define TRAIT_EXPERT_HUNTER "Expert Hunter" // Ditto, but this one lets you go up to expert instead of legendary
#define TRAIT_MONSTER_HUNTER "Monster Hunter" // SHOULD BE EXCLUSIVE TO TOWNER HUNTER, Noble Hunters is already a noble and other classes have combat advantage.
#define TRAIT_RUN_FOR_IT "Running For It"
#define TRAIT_ENCHANTING_EXPERT "Expert Enchanter" //Engineering, Smelting, Blacksmithing, used for enchanting virtue


//item and enchantment traits should go under here as new ones get added
#define TRAIT_ENGINEERING_GOGGLES "Engineering Goggles"

//role related traits
#define TRAIT_MASTER_CARPENTER "Master Carpenter"
#define TRAIT_MASTER_MASON "Master Masonry"
#define TRAIT_ROYAL_SUBSIDY "Royal Subsidy"

// If you want description to show up you gotta have the trait name defined BEFORE this lol

GLOBAL_LIST_INIT(roguetraits, list(
	TRAIT_LEVY = span_greentext("I am one among the Levy! We are the Crown's spare spears, sent ahead of the Armsmen to face dangers beyond the walls and hold the line until better soldiers arrive. When fighting alongside fellow levymen, I can issue coordinated callouts (Shift + Ctrl + RMB)!"),
	TRAIT_STEELHEARTED = span_info("I have hardened nerves, and do not waver from the sight of violence in battle."),
	TRAIT_NIHILIST = span_info("I have hardened nerves, and do not waver from the sight of gore and viscera."),
	TRAIT_OUTLAW = span_info("This land's meisters and castificos reject my touch."),
	TRAIT_ALDERMAN = span_info("Alderman of the Assembly, voice of the respectable citizenry of Azuria. Upon my charter I may spend the Crown's Purse and commission the realm's defense within the bounds the Commons have set me."),
	TRAIT_ALDERMAN_CENSURED = span_warning("The Assembly has censured my name. No seat, no warrant shall be mine until the week ends."),
	TRAIT_TECHNOPHOBE = span_info("I've principles against using some forms of artificed machinery, or perhaps I'm incapable of using them."),
	TRAIT_LEPROSY = span_necrosis("I'm a disgusting leper..."),
	TRAIT_UNDIVIDED = span_undivided("I am content in my service to the Divines, being able to commune with them during my meditations."),
	TRAIT_RALLIED = span_info("I have been encouraged to keep myself together, I will not falter in face of the terrors of Psydonia."),
	TRAIT_TAVERN_FIGHTER = span_info("I am vigilant in my duties. The Tavern is my home, none shall dare oppose me or skip out on payment."),
	TRAIT_GUARDSMAN = span_info("I am vigilant in my duties. In the town of Azure Peak, my abilities are sharper due to my routine and familiarity."),
	TRAIT_SACRED_GROUNDS = span_info("The Ten strengthen me within their church's consecrated halls."),
	TRAIT_GUARDSMAN_DISGRACED = span_warning("I have betrayed my oath. My vigilance falters in the town. I must beg forgiveness to restore my honor, or see my betrayal through to the end."),
	TRAIT_WOODSMAN = span_info("I am vigilant in my duties. In the grove and coast of Azure Peak, my abilities are sharper due to my routine and familiarity."),
	TRAIT_ANTHRAXI = span_info("I am the deadliest being in the underdark. No beast or foe can ever hope to match me in the caves."),
	TRAIT_DEATHBARGAIN = span_info("A horrible deal has been prepared in your name. May you never see it fulfilled..."),
	TRAIT_RITUALIST = span_info("I am skilled in the holy arts. Using a ritual chalk, I can more deftly channel my God's powers via runes."),
	TRAIT_LESSER_RITUALIST = span_info("I am knowledgeable in the holy arts. Using a ritual chalk, I can channel one of my God's rites via runes."),
	TRAIT_MARRIAGE_CAPABLE = span_info("By the favor of Eora or the authority of Astrata, I can perform the Eoran rite of marriage."),
	TRAIT_INSPIRING_MUSICIAN = span_info("The flow of battle dances to my song!"),
	TRAIT_INQUISITION = span_info("I serve the Holy Otavan Inquisition. From a passing glance, I can recognize all other adherents within the local sect."),
	TRAIT_CLERGY = span_info("I serve the Church of the Ten in Azuria. From a passing glance, I can recognize all other clergy of this Church."),
	TRAIT_BATHHOUSE = span_info("I am a member of the bathhouse staff. I am aware of many proprietary secrets."),
	TRAIT_CHOSEN = "Astrata choose you to represent her glory.",
	TRAIT_WEBWALK = "I can move freely between webs.",
	TRAIT_WEBSPINNER = "I can weave bundles of silk I find into sticky webs.",
	TRAIT_NOSTINK = span_dead("My nose is numb to the smell of decay."),
	TRAIT_ZJUMP = "Time to reach a new high.",
	TRAIT_WARLOCK = span_dead("My arcane conduits are re-adjusted, I no longer suffer fatigue drawback from casting with a weapon."),
	TRAIT_JESTERPHOBIA = span_warning("I have a severe irrational fear of Jesters"),
	TRAIT_XENOPHOBIC = span_warning("Lesser races pollute our land"),
	TRAIT_TOLERANT = span_info("I dream of an ideal future, one with peace between all races"),
	TRAIT_NIGHT_OWL = span_info("I enjoy spending my time in the night"),
	TRAIT_NIGHT_OWL_LESSER = span_info("I sleep during the dae, rather than at nite."),
	TRAIT_BEAUTIFUL = span_info("People love looking at my face"),
	TRAIT_BEAUTIFUL_UNCANNY = span_info("<i>Some</i> would say my visage is an artwork created by the gods themselves; the others call me an unsettling abomination."),
	TRAIT_BAD_MOOD = span_warning("Everything just seems to piss me off"),
	TRAIT_LEAPER = "I can leap like a frog, landing where I want.",
	TRAIT_NUTCRACKER = "I love kicking idiots on the nuts!",
	TRAIT_SEEPRICES = "I can tell the prices of things down to the zenny.",
	TRAIT_SEEPRICES_SHITTY = "I can tell the prices of things... <i>Kind of</i>.",
	TRAIT_STRONGBITE = span_info("Stronger bites, critical bite attacks."),
	TRAIT_VAMPBITE = span_info("Victims of your bite will feel immense pleasure."),
	TRAIT_STRONGKICK = span_info("My kicks knock people down and back a step, consistently. There's no need for obstacles."),
	TRAIT_COMBAT_JMAN = span_info("My training was too specialised, leaving me with little time or ability to learn combat skills beyond Journeyman."),
	TRAIT_NOSHIELDS = span_info("My specialised training has left me without the ability to handle a shield at all. I cannot, or will not, learn to use one."),
	TRAIT_COMBAT_NONEWSKILLS = span_info("I have no need or desire to learn combat skills beyond those that I already know. I will not gain EXP in any skills that I have no levels in."),
	TRAIT_IGNORESLOWDOWN = span_info("Nothing stops this carriage!"),
	TRAIT_IGNOREDAMAGESLOWDOWN = span_info("Hits slow me down no longer."),
	TRAIT_NOBLE = span_blue("I'm of noble blood."),
	TRAIT_NOBLE_UNLANDED = span_blue("I'm far from my holdings, or otherwise less protected than most nobles. I hold myself to a higher standard."),
	TRAIT_PACIFISM = span_info("I cannot harm another living being."),
	TRAIT_DEFILED_NOBLE = span_blue("I'm of noble blood but... Something feels off!"),
	TRAIT_EMPATH = span_info("I can notice when people are in pain."),
	TRAIT_GOOD_MASSEUR = span_info("My massage skills are honed by years of practice. My massages will make my clients feel and perform better."),
	TRAIT_EXPLOSIVE_SUPPLY = span_info("I have very good friends! I get explosives on my HERMES every day."),
	TRAIT_DRUG_SUPPLY = span_info("The Guild keeps me supplied. I get a fresh drug delivery from HERMES each day."),
	TRAIT_BOMBER_EXPERT = span_info("I have trained my whole lyfe in the explosive arts, both in safety and otherwise. I can more readily prepare bombs through jury-rigged crafting, and I can prepare and handle tripwire traps with greater dexterity. My bombs can also sometimes critically strike certain enemies, causing fatal damage."),
	TRAIT_BREADY = span_info("Defensive stance does not passively fatigue me. I regain energy slowly over time."),
	TRAIT_HIGHER_CMODE_DRAIN = span_warning("Defensive stance passively fatigues me. I lose energy quicker over time."),
	TRAIT_ARMOUR_LIKED = span_greentext("I'm wearing something more suited to my style."),
	TRAIT_ARMOUR_DISLIKED = span_warning("I'm wearing something that burdens me."),
	TRAIT_FENCERDEXTERITY = span_info("I've trained my entire lyfe around the art of unarmoured fencing, affording myself unmatched speed when wearing very light armour. I'm very choosy otherwise."),
	TRAIT_FREEBLADEDEXTERITY = span_info("Though I've plenty of experience in armor, I am a picky bastard. A true duelist trusts his sword to block his blows, and a good thief is light on their feet. Never any heavier than a cuirass, never a second layer of steel. Lighter on the extremities - my sword can cover those."),
	TRAIT_FREEBLADE = span_info("I am unparalleled in my craft, a lifelong killer of Kingsmen and thief of renown. Matthios above has blessed me with unmatched skill to take as I need, and liberate as I must. Faith, Time, and Zeal have made me master of the blade, short or long, though I've a distaste for greatswords, and a love for the Longsword."),
	TRAIT_HONORBOUND = span_info("The Tattoos of this Clan bind me to a lyfestyle of bare-skinned battle and swordsmanship. I refuse to wear armor that do not compliment my traditional garb and tattoos."),
	TRAIT_NALEDI = span_info("I hail from the lands of Naledi. My blood and knowledge storied in yils of texts and techniques. My birthright is my pride."),
	TRAIT_SKILLBLESSED = span_greentext("I've reunited with an old friend of mine. All is well."),
	TRAIT_LONGSWORDSMAN = span_info("\"I will crush anyone who opposes me. I am of royal blood. I dispense justice, advance the cause of good and destroy evil. To those who learn my crossings I will grant great fame and renown in the art of armed fighting.\" - I fight like a Master when I wield a traditional longsword and I know how to perform master strikes with them."),
	TRAIT_SABRIST = span_info("I've learned all there is to know about the Southern curve. When using a szöréndnížine sabre, I fight like a Master. My swings are innately more accurate when targetting hands and arms."),
	TRAIT_MEDIUMARMOR = span_info("I can move freely in medium armor."),
	TRAIT_HEAVYARMOR = span_info("I can move freely in heavy armor."),
	TRAIT_ARMOR_NOSPDCAP = span_info("I am the armour - and the armour is free. I move lyke water, and it moves with me."),
	TRAIT_DODGEEXPERT = span_info("I am much better at dodging incoming strikes, when dressed in either light armor or nothing at all. Heavier armor, such as maille or plate, is too burdensome for me to quickly maneuver in."),
	TRAIT_DECEIVING_MEEKNESS = span_info("People look at me and think I am a weakling. They are mistaken. I've learned how to hide my vices and true beliefs from others."),
	TRAIT_CRITICAL_RESISTANCE = span_info("My constitution is iron-clad. My lifeblood flows slowly, I can resist the first few critical wounds that would fell others, but repeated punishment will overwhelm my defenses."),
	TRAIT_TOUGH_COOKIE = span_info("Maneaters struggle to bite through my natural armor."),
	TRAIT_BLOOD_RESISTANCE = span_info("My body is taut, and my blood runs slower. I bleed far less than others."),
	TRAIT_JOURNEYS_END = span_info ("As the lyfe ebbs from my veins, my resolve hardens to push through. Do not go quietly into that good nite."),
	TRAIT_RAGE = span_info ("PAIN AND INJURY FUELS MY BATTLERAGE!"),
	TRAIT_CRITICAL_WEAKNESS = span_danger("I am weak to wounds that others could survive."),
	TRAIT_SHATTER_KILL = span_danger("My form is vulnerable to chest fractures and paralysis, I will be crippled if my ribs shatter or die if I am paralysed."),
	TRAIT_DNR = span_danger("My lux's vigor is weak. There is no hope for me. This lyfe is all I have."),
	TRAIT_TAINTEDLUX = span_danger("My lux is accursed; it is not safe to transplant."),
	TRAIT_LASTLEGS = span_danger("My lux is worn. I am not truly unrevivable, not yet; but the next shall be my last."),
	TRAIT_CLAIMED_BY_DARKSTAR = span_danger("My soul has been trapped inside an assassin's dagger. I will not be able to return to lyfe until the dagger is destroyed..."),
	TRAIT_MANIAC_AWOKEN = span_danger("I am <b>WAKING UP</b> and the sheeple know this. They will resist."),
	TRAIT_INFINITE_STAMINA = "I have boundless stamina, I will never tire.",
	TRAIT_NUDIST = "I <b>refuse</b> to wear clothes. They are a hindrance to my freedom.",
	TRAIT_CYCLOPS_LEFT = span_warning("My left eye has been poked out..."),
	TRAIT_CYCLOPS_RIGHT = span_warning("My right eye has been poked out..."),
	TRAIT_LEECHIMMUNE = "Leeches are reluctant to bite me.",
	TRAIT_LEECHRESIST = "I can safely remove leeches without injury, and I always feel when one latches onto me. I have a chance of avoiding them, based on my speed and fortune.",
	TRAIT_BITERHELM = "Whether through design or symbiosis, I can now bite into others while wearing a visored helmet.",
	TRAIT_INHUMEN_ANATOMY = "My anatomy is inhumen, preventing me from wearing hats and shoes.",
	TRAIT_NASTY_EATER = span_dead("I can stomach rotten, raw, or burned food, organs, and murky water - but true poisons still afflict me."),
	TRAIT_WILD_EATER = span_info("I can eat raw food and drink from dirty water."),
	TRAIT_NISTEAN = "I refuse to eat the flesh of any land-dwelling beaste.",
	TRAIT_VEGAN = "I refuse to eat the flesh or byproducts of any living being.",
	TRAIT_SANGUIVORE = "I can drink blood without retching, though it does little to sate me.",
	TRAIT_NOFALLDAMAGE1 = span_warning("I can easily handle minor falls."),
	TRAIT_NOFALLDAMAGE2 = span_warning("I can handle a fall from any height."),
	TRAIT_AMORPHOUS_LANDING = span_warning("I flatten into a puddle of ooze when I land from a fall."),
	TRAIT_GRABIMMUNE = span_warning("My great strength, or slippery agility, prevents others from getting ahold of me!"),
	TRAIT_DISFIGURED = span_warning("No one can recognize me..."),
	TRAIT_MISSING_NOSE = span_warning("I struggle to breathe."),
	TRAIT_SPELLCOCKBLOCK = span_warning("I cannot cast any spells."),
	TRAIT_ANTIMAGIC = "I am immune to most forms of magic.",
	TRAIT_ANTISCRYING = "I am immune to most forms of magical divination.",
	TRAIT_SHOCKIMMUNE = "I am immune to electrical shocks.",
	TRAIT_NOSLEEP = span_warning("I can't sleep."),
	TRAIT_GOODSLEEP = span_info("I feel relaxed, yet my mind is stimulated. My dreams will be fruitful tonite."),
	TRAIT_ROT_EATER = span_necrosis("I can eat rotten food."),
	TRAIT_ORGAN_EATER = span_bloody("I can eat organs and raw flesh."),
	TRAIT_KNEESTINGER_IMMUNITY = "I am immune to the shock of kneestingers and vines.",
	TRAIT_SOUL_EXAMINE = span_deadsay("I know when someone's soul has departed."),
	TRAIT_CRACKHEAD = span_love("I can use drugs as much as I want!"),
	TRAIT_FREEMAN = span_bloody("I can recognize other free men, and they can recognize me too."),
	TRAIT_KNOWNCRIMINAL = span_bloody("I am a branded criminal. Nothing can change this."),
	TRAIT_NORUN = span_warning("My body has atrophied in my state of decay; my leg joints just don't have the strength or durability for running anymore"),
	TRAIT_GOODLOVER = span_love("It's a lucky thing to share my bed."),
	TRAIT_LIMPDICK = span_crit("My soldier refuses to rise to attention! Curses!"),
	TRAIT_SEEDKNOW = span_info("I know which seeds grow which crops."),
	TRAIT_PERFECT_TRACKER = span_info("I am a master at pursuing those I hunt. I can discern every last detail within a spotted track, and any attempts to hide said-tracks will fail to deceive me."),//Hearthstone port.
	TRAIT_ZIZOSIGHT = span_info("Zizo blesses my eyes to be unburdened by the night. I can also somewhat judge if a corpse can be reanimated or not."), //Hearthstone change.
	TRAIT_CIVILIZEDBARBARIAN = span_info("My rigorous training in the martial arts has turned me into a living weapon. No limb is out of reach for my fists and feet, and my unarmed strikes are now stronger (+4 Unarmed Damage). My parrying with bracers, knuckles, or bandages is significantly more effective."),
	TRAIT_ANNOYINGVOICE = span_sans("I am cursed with an odd voice."),
	TRAIT_SQUIRE_REPAIR = span_info("Trained at my Master's side, I can restore any kind of gears with time and polish them until they gleam like new."),
	TRAIT_WATERBREATHING = span_info("I do not drown in bodies of water."),
	TRAIT_NUDE_SLEEPER = span_warning("I can't fall asleep unless I'm nude and in bed."),
	TRAIT_ABYSSOR_SWIM = span_info("I get far less tired when swimming than my peers. I also find mirth in rain and in the midst of storms."),
	TRAIT_DEEP_DREAMER = span_info("My dreams run deeper than those of my peers, and I often find myself drifting into strange and unknowable places while I sleep. (Grants between 1-2 extra points of Dream per rest)."),
	TRAIT_DREAM_FRAGMENTS = span_purple("My connection to the Divine Dream grants me true visions when I sleep, and I can remember fragments of them when I wake."),
	TRAIT_LONGSTRIDER = span_info("Each of my steps finds its footing no matter how treacherous the terrain is."),
	TRAIT_TRAINED_SMITH = span_info("I've spent long training, and with some more, I will be able to smith legendary items."),
	TRAIT_EXPERT_FISHER = span_info("I am experienced at fishing, and fish come to my hands more easily than most. I can tell which fishes swim in a body of water at a glance, and I know ahead of time when something hostile takes the hook."),
	TRAIT_DEATHSIGHT = span_info("I can feel when someone nearby draws the Undermaiden's attention."),
	TRAIT_FORGEBLESSED = span_info("Countless long nights spent forging metal have honed my endurance, allowing me to work an anvil far longer than most without tiring."),
	TRAIT_MALUMCHOSEN = span_info("He guides my hands in my crafts, allowing for feats I'd normally not be able to achieve."),
	TRAIT_MALUM_CRAFTER = span_info("My dedication to Malum guides my craft, I find it easier to assemble items."),
	TRAIT_XYLIX = span_info("I know how to speak in code that only fellow tricksters can understand."),
	TRAIT_XYLIX_DEVOTEE = span_info("Xylix smiles upon me. When there's a juncture in fate, I will be pulled toward the better outcome."),
	TRAIT_APRICITY = span_info("Astrata's light blesses and rejuvenates me, allowing me to regain my stamina quicker."),
	TRAIT_SHARPER_BLADES = span_info("My blades go dull slower, ensuring they stay sharp longer."),
	TRAIT_BATTLEMASTER = span_info("I can use special attacks of any weapon without needing to be trained in it."),
	TRAIT_CABAL = span_info("In secret, I have studied the ways of Her ascension."),
	TRAIT_HORDE = span_info("BY BLOOD AND BONE, I AM OF GRAGGAR'S ANOINTED!"),
	TRAIT_PSYDONITE = span_info("I can gradually recover from most non-fatal injuries, so long as I am not bled dry. Divine spite towards my faith leaves me unable to receive most miracles."),
	TRAIT_PSYDONIAN_GRIT = span_info("While I still stand, there is yet hope for mankind. The stronger my willpower is, the better I can struggle through crippling wounds. In respite, I will always find peace, no matter how long it takes."),
	TRAIT_BLACKBAGGER = span_info("I've been trained to properly abduct individuals through the use of seizing garrotes and blackbags."),
	TRAIT_LYCANRESILENCE = span_info("Dendor's fury flows through my veins, my wounds regenerate over time..."),
	TRAIT_FORTITUDE = span_info("The typical drain I feel from day to day life is lessened, my athleticism greater."),
	TRAIT_MOMENTUM_RIDER = span_info("Momentum lessens the stamina drain I feel from exertion."),
	TRAIT_DEPRAVED = span_info("The languid scent of Her debauchery is known to me."),
	TRAIT_SILVER_BLESSED = span_info("I have been baptized in fire. Blessed silverdust flows through my blood, protecting me from both vampyrism and lycanthropy."),
	TRAIT_UNLYCKERABLE = span_info("My kind cannot bear the Sun curse for it already has another."),
	TRAIT_NOWW = span_info("Dendor's madness shall find no hold in me."),
	TRAIT_GOODTRAINER = span_info("I am a good teacher, and when it comes to weaponry I can train others to be just as skilled as I am."),
	TRAIT_BADTRAINER = span_info("I've spent yils studying the art of a single weapon, but unfortunately I've no patience to train anyone else. Everyone learning from me will only learn up to two skill levels below mine."),
	TRAIT_SEA_DRINKER = span_info("As a denizen of the deep, I can drink salty ocean water safely."),
	TRAIT_BIGGUY = span_info("My immense frame and size allows me to smash through wooden doors, and throw people more easily."),
	TRAIT_OUTDOORSMAN = span_info("My experience in the wilds allows me to fall asleep on surfaces like tree branches as if they were beds."),
	TRAIT_WATERSLEEP = span_info("I am most comfortable sleeping beneath the waves. Assuming, of course, I can breathe there."),
	TRAIT_STUDENT =	span_info("I am overwhelmed by all this knowledge!"),
	TRAIT_LEGENDARY_ALCHEMIST = span_info("An expert in the art of finding herbs in the wild."),
	TRAIT_INTELLECTUAL = span_info("I have a keen eye and can assess a person's prowess in wit and blade."),
	TRAIT_GOODCRAFTER = span_info("My hands are deft; I can craft things quicker than most."),
	TRAIT_COUNTERCOUNTERSPELL = span_info("I automatically know when to counter Counterspells, and can do so without even thinking about it."),
	TRAIT_UNSEEMLY = span_info("My face is ugly and makes everyone who looks at me miserable."),
	TRAIT_HERETIC_SEER = span_info("I can tell other Ascendant followers without sharing their faith."),
	TRAIT_DUALWIELDER = span_info("While wielding two one-hand weapons with at least Journeyman skill on each, I alternate attacks between them. After 4 strikes, I'll attack with both at once. My parry and dodge are reduced by 5% while holding two weapons (or no weapons)."),
	TRAIT_AMBIDEXTROUS = span_info("I can use either hand at full strength."),
	TRAIT_SENTINELOFWITS = span_info("My Intelligence aids in my defense. Every 2 points above 10 INT become an additional 10% chance to dodge or parry. Does not count positive buffs from potions or substances."),
	TRAIT_KEENEARS = span_info("I've a good pair of ears, and can tell who is speaking, even when they're out of sight. I can also hear whispers from further away."),
	TRAIT_SCREENSHAKE = span_suicide("I don't feel very steady anymore..."),
	TRAIT_GRAVEROBBER = span_info("My experience with 'post-mortem artifact recovery' has allowed me to resist Necra's curse placed upon those who disturb resting places."),
	TRAIT_PURITAN = span_info("I am an emissary of the Holy Otavan Inquisition, and the one who shepherds the local sect. With a silver psycross, I can force restrained heathens to kneel before a crucifix and proclaim their true allegiance."),
	TRAIT_PURITAN_ADVENTURER = span_info("With a silver psycross, I can force the restrained to kneel before a crucifix and proclaim their true allegiance."),
	TRAIT_HEARTFELT = span_info("I serve the interests of the Count of Heartfelt."),
	TRAIT_MIRROR_MAGIC = span_info("Mirror, mirror on the wall, who's the fairest of them all?"),
	TRAIT_JUSTICARSIGHT = span_info("I am able to remember someone's crimes by looking at them, and how much their bounty is."),
	TRAIT_CICERONE = span_info("I am well-versed in the differences of brews and spirits, and can tell them apart at a glance."),
	TRAIT_BETTER_SLEEP = span_info("I recover more energy when sleeping."),
	TRAIT_ROTMAN = span_necrosis("I am partially undead. My heart does not beat."),
	TRAIT_DEADITE = span_necrosis("I am a feral deadite, anyone can tell at a glance, regardless of my equipment. I am stiff and unthinking, my trait-defining techniques and smarts in lyfe will not always follow me into this undeath, I cannot benefit from woodwalker or falling immunity. <b>My wounds and injuries will passively regenerate away as long as I am not set ablaze.</b>"),
	TRAIT_IRONMAN = span_info("I am an artificial being with a physiology unlike that of organics and react very little to physical trauma. Minerals, gems and ingots restore my structure, but electrocution is especially fatal to me. When critically damaged, I can be stabilized through sticks or rocks, but I will rapidly decay otherwise if not repaired in time. I can process certain materials on the go, and with empty hands, Combat Mode active, and a STRONG stance, I can mine mineral walls and topple trees by bumping into them."),
	TRAIT_EASYDISMEMBER = span_info("My limbs are frail and fragile. They can be dismembered with greater ease, including my neck."),
	TRAIT_HARDDISMEMBER = span_info("My body is strong and endurant. My limbs are not easily dismembered."),
	TRAIT_NOPAIN = span_info("I feel no pain. I can endure more burns before collapsing."),
	TRAIT_NOPAINSTUN = span_info("Pain does not impair me. I can endure more burns before collapsing."),
	TRAIT_NOBREATH = span_info("I do not breathe."),
	TRAIT_DEATHLESS = span_info("Even without my lyfesblood, I will not be taken by Necra so easily."),
	TRAIT_TOXIMMUNE = span_info("Poisons do nothing to me."),
	TRAIT_ZOMBIE_IMMUNE = span_info("Deadite bites cannot infect me."),
	TRAIT_NOHUNGER = span_info("I do not hunger, or thirst."),
	TRAIT_DARKVISION = span_info("I can see better in the dark."),
	TRAIT_NITEVISION = span_info("I can see perfectly in the dark."),
	TRAIT_UNFORGIVABLE = span_smallred("THE NEEDLE IN MY EYE OPENS MY MYND TO THE TRUTH! HELL IS REAL, REALITY SUFFERS, THE GARDEN BURNS AND I AM HOLDING THE TORCH, ALL WHOM ATTEMPT TO DIVERGE ME FROM THIS PATH TO BE UNMADE SHALL JOIN ME."),
	TRAIT_NOCSHADES = span_info("The lens I look through allows me to see in the dark clear as dae, at the cost of greater vision."),
	TRAIT_RESIDENT = span_info("I've been granted a Meister account, and the ownership of a house in Azure Peak."),
	TRAIT_WELLKNOWN = span_info("My face and name are known; the people of Azure Peak, for better or worse, know who I am."),
	TRAIT_DEBTOR = span_danger("I have defaulted on a loan. My name is writ red in the ledger until the debt is cleared."),
	TRAIT_DEBTOR_CROWN = span_danger("My defaulted debt is owed to the Crown. The Steward keeps the tally."),
	TRAIT_DEBTOR_CHURCH = span_danger("My defaulted debt is owed to the Church. The faithful keep the tally."),
	TRAIT_DEBTOR_MERCHANT = span_danger("My defaulted debt is owed to the Merchant. The trading company keeps the tally."),
	TRAIT_DEBTOR_BATHHOUSE = span_danger("My defaulted debt is owed to the Bathhouse. The bathmasters keep the tally."),
	TRAIT_AGENT_MERCHANT = span_info("I am a chartered agent of the Azurian Trading Company. I keep its tally and ledger."),
	TRAIT_AGENT_BATHHOUSE = span_info("I am an agent of the Bathhouse. I keep its tally and ledger."),
	TRAIT_AGENT_CHURCH = span_info("I am a Benefactor of the Church of Azuria. The faithful know my name."),
	TRAIT_ARREARS = span_smallred("I am behind on my poll levy. The Stewardry keeps the tally; the garrison may mark my destitution."),
	TRAIT_LIGHT_STEP = span_info("My steps are light and swift. I make less noise while sneaking and wearing armor, and can sneak much quicker."),
	TRAIT_HARDSOLE = span_info("My steps are tempered by countless trials. Stepping on glass or sharp objects won't impair me."),
	TRAIT_NOMOOD = span_info("I feel no sorrow, no joy, and no stress."),
	TRAIT_DETACHED = span_info("Nothing could move me. Any emotion I show is a facade."),
	TRAIT_AZURENATIVE = span_info("I've grown up and lived all my lyfe in these lands. I can only trigger ambushes if I sprint through them."),
	TRAIT_BOGWALKER = span_info("The bog's blessing graces me. Kneestingers and leeches will not harm me, and I cannot trigger ambushes within the bog unless sprinting."),
	TRAIT_NO_AMBUSH = span_info("I cannot be ambushed."),
	TRAIT_NOPVE = span_info("I am a true force of nature. No critter or creechur would dare harm me, and I can exert enough influence to deflect the ire of simple-minded mortals as well."),
	TRAIT_POSSESSED = span_warning("This vessel is not empty; my possession of it is temporary. Should it perish, I will return to my original body."),
	TRAIT_HARDSHELL = span_info("The bulk of this armor prevents me from parrying effectively, but I can still move out of the way."),
	TRAIT_MATTHIOS_EYES = span_notice("I have a sense for what the most valuable item someone has is. I can also tell if someone is hoarding mammons, and with blessed gilded spectacles, I can even see how much they have in their bank."),
	TRAIT_WOODWALKER = span_notice("I can climb trees quicker, and gain climbing experience twice as quickly. I can step on thorns and branches safely in the woods. I can stand on leaves in trees safely."),
	TRAIT_ARCYNE = span_notice("I am trained in the Arcyne arts, allowing me to wield magyck."),
	TRAIT_LEYLINE_ATTUNEMENT = span_notice("I am attuned to the leylines, allowing me to imbue enchantments into objects."),
	TRAIT_LEYLINE_EXPERTISE = span_notice("I am particularly experienced with summoning, allowing me to draw upon the leylines more frequently."),
	TRAIT_INFINITE_ENERGY = span_notice ("I don't need rest; I won't ever feel fatigue."),
	TRAIT_PERMAMUTE = span_notice("I am a mute. I cannot speak."),
	TRAIT_STRENGTH_UNCAPPED = span_warning("MY STRENGTH IS UNBOUND!"),
	TRAIT_MONK_ROBE = span_notice("I feel closer to the gods in my meager robes.. I feel vigorous, empowered by their light!"),
	TRAIT_EORAN_CALM = span_notice("Eora has touched me, granting me some calm. She protects me from the peaks of my stress."),
	TRAIT_BAOTHAN_CALM = span_notice("Baotha embraces and comforts me in my darkest and most stressful moments."),
	TRAIT_EORAN_SERENE = span_greentext("Eora has blessed me with all-encompassing serenity. I feel no more stress."),
	TRAIT_NECRAS_VOW = span_warning("I've pledged myself to Necra. If I fall, I am Hers."),
	TRAIT_PESTRAS_BLESSING = span_infection("The sacred black rot of Pestra burns within me. Should intelligent foes try to harm me, they will feel her greatest plague."),
	TRAIT_HERESIARCH = span_warning("I've been touched by the truth of Psydonia. Lyfe as we understand cannot persist under the Ten or the pretense of Psydon. Something must change."),
	TRAIT_HALLOWED = span_notice("I'm closer to the gods than most. I can utilize my miracles, regardless of if I bear an amulet or not."),
	TRAIT_ZURCH = span_warning("I know of sacred sites of worship where the dredges of Azuria reside. I can claim safe-houses around the land."),
	TRAIT_CAVEDWELLER = span_info("The mountains are my home. I prefer to live beneath the surface away from the sun's gaze and know the caves of this land like the back of my hand."),
	TRAIT_CAREFULTRIP = span_warning("I am extremely careful and paranoid about leaving tracks behind when I try to travel to secret locations. I must always be alone, or with other people who share my knowledge, no exceptions."),
	TRAIT_CURSE_ASTRATA = span_warning("I am forsaken by the Sun. I will find no rest under Her unwavering gaze."),
	TRAIT_CURSE_NOC = span_warning("I am forsaken by the Moon. I will find no salvation in His grace."),
	TRAIT_CURSE_DENDOR = span_warning("I am forsaken by the Treefather. Reason and common sense abandon me."),
	TRAIT_CURSE_ABYSSOR = span_warning("I am forsaken by the Dreamer. His domain will surely become my grave."),
	TRAIT_CURSE_RAVOX = span_warning("I am forsaken by the Justicar. My opponents will show me no clemency."),
	TRAIT_CURSE_NECRA = span_warning("I am forsaken by the Undermaiden. Even the lightest strike could send me into Her embrace."),
	TRAIT_CURSE_XYLIX = span_warning("I am forsaken by the Trickster. Misfortune follows me on every step."),
	TRAIT_CURSE_PESTRA = span_warning("I am forsaken by the Plaguemother. Sickness overwhelms my body rendering even simplest of tasks into a challenge."),
	TRAIT_CURSE_MALUM = span_warning("I am forsaken by the Maker. My hands tremble and fog overwhelms my mind."),
	TRAIT_CURSE_EORA = span_warning("I am forsaken by the Lover. There is no beauty to be found for me in this world."),
	TRAIT_EXCOMMUNICATED = span_warning("I have been excommunicated. The Church offers me no protection, and any soul I cross is free to shun, abuse, or beat me half to death for very little reason."),
	TRAIT_RECENT_CONVERT = span_info("I have recently converted to a new patron; I shall not forsake them so soon."),
	TRAIT_UNCONVERTIBLE = span_info("My nature is inextricably tied to my patron. Any attempts at conversion will fail."),
	TRAIT_CURSE_ZIZO = span_warning("I am forsaken by the Architect. Her grasp reaches for my heart."),
	TRAIT_CURSE_GRAGGAR = span_warning("I am forsaken by the Warlord. Bloodlust is only thing I know for real."),
	TRAIT_CURSE_MATTHIOS = span_warning("I am forsaken by the Dragon. Greed will be my only salvation."),
	TRAIT_CURSE_BAOTHA = span_warning("I am forsaken by the Heartbreaker. I am drowning in her promises."),
	TRAIT_JACKOFALLTRADES = span_notice("Skills cost half as much for me to raise."),
	TRAIT_BLOODLOSS_IMMUNE = span_notice("While I may bleed, I will feel nothing from it."),
	TRAIT_ASTRATAN_AFFINITY = span_bone("My bond with Astrata is strong. I can tell who worships her from up close."),
	TRAIT_ADRENALINE_RUSH = span_notice("I'm invigorated in the midst of battle! I don't feel my wounds!"),
	TRAIT_MEDICINE_EXPERT = span_greentext("I've deep, intricate knowledge of the medicinal arts. This skill can progress to Master and Legendary levels."),
	TRAIT_ALCHEMY_EXPERT = span_greentext("I've deep, intricate knowledge of the alchemical arts. This skill can progress to Legendary levels."),
	TRAIT_SMITHING_EXPERT = span_greentext("I'm experienced with the arts of smithing and engineering. Smithing, Smelting, Engineering, Mining, Masonry and Pottery can progress to Legendary levels."),
	TRAIT_SEWING_EXPERT = span_greentext("I'm experienced with the arts of sewing and leathercraft. Sewing, Skincrafting and Butchering can progress to Legendary levels."),
	TRAIT_SURVIVAL_EXPERT = span_greentext("I'm experienced with the arts of survival in the wild. Cooking, Fishing, Butchering and Skincrafting can progress to Legendary levels. Sewing can progress to Journeyman levels."),
	TRAIT_HERDSMAN = span_greentext("I am good with livestocks. Animals I tend will work faster and animals I hand-feed will stay fattened for longer when unfed."),
	TRAIT_SHEPHERD = span_greentext("I am a shepherd. Goats I tend to will grow faster and I can shear them quicker and for more wool."),
	TRAIT_SWINEHERD = span_greentext("I am a swineherd. Swine I tend will grow faster and I can knock more acorns from trees for them to eat."),
	TRAIT_COWHERD = span_greentext("I am a cowherd. Cattle I tend grow faster and I can milk them quicker and for more milk."),
	TRAIT_SPIDERWARD = span_greentext("I am a spiderward. Beespiders I tend work faster and make more honey and silk."),
	TRAIT_STUDMASTER = span_greentext("I am a studmaster. Saigas and fogbeasts I tend grow faster and I am better at taming them."),
	TRAIT_FURRIER = span_greentext("I am a furrier. Venards I tend grow faster and I can sometimes harvest an extra fur from them."),
	TRAIT_WARRENER = span_greentext("I am a warrener. Cabbits I tend grow faster and I can harvest more of their valuable fur and meat occasionally."),
	TRAIT_POULTER = span_greentext("I am a poulter. Chickens I tend grow faster, lay more eggs, and more of their eggs hatch."),
	TRAIT_HOMESTEAD_EXPERT = span_greentext("I'm experienced with the arts of homesteading. Farming, Mining, Cooking, Fishing, Butchering, Lumberjacking, Masonry and Pottery can progress to Legendary levels. Sewing and Skincrafting can progress to Journeyman levels."),
	TRAIT_MASTERFUL_HUNTER = span_greentext("To hunt well, is to know the land. I have an advantage in becoming a masterful hunter here, for I know about the various watering holes, the feeding grounds, which thickets are bent by animal flanks."),
	TRAIT_EXPERT_HUNTER = span_greentext("To hunt well, is to know the land. I have an advantage in becoming an expert hunter here, for I know about the various watering holes, the feeding grounds, which thickets are bent by animal flanks."),
	TRAIT_MONSTER_HUNTER = span_greentext("Yils of hunting the creatures of the Azurian wilds have taught much about where to aim on them. My aim against them is more precise, and I will cripple them sooner with my strikes."),
	TRAIT_ENCHANTING_EXPERT = span_greentext("I'm experienced with the arts of enchanting, with my skills in the arcyne craft Blacksmithing, Engineering, and Smelting can progress to Legendary levels."),
	TRAIT_SELF_SUSTENANCE = span_greentext("Yils of experience running from the law and living off the land have made me a jack of all trades. All crafting and labor skills can progress to Journeyman levels. I am also quite savvy at repairing damaged equipment."),
	TRAIT_SELF_RELIANCE = span_greentext("I've spent enough time standing on my own that I've learned to either adapt or die young. All crafting and labor skills can progress to Journeyman levels."),
	TRAIT_SILVER_WEAK = span_warning("Silver is the greatest threat to my lyfe. Blows from silver weapons will set me alight, inhibit my ability to regenerate, and - if blessed - can outright destroy my vessel."),
	TRAIT_COMBAT_AWARE = span_notice("My honed senses and intuition allow me to spot notable things in the midst of battle with ease."),
	TRAIT_TEMPO	= span_greentext("I can keep up with multiple opponents at once."),
	TRAIT_DREAMWALKER = span_warning("I walk the dream and reality at the same time. My mind frays, but my vision shall be reality."),
	TRAIT_ENGINEERING_GOGGLES = span_warning("I can see structural details others can't."),
	TRAIT_ASSASSIN = span_cult("Holy my Hecatomb. Holy my Hunger. Wholly I offer my flesh. The Sinistar has chosen me to be one of his huntsmen."),
	TRAIT_MASTER_CARPENTER = span_warning("I've been trained to make the most of wood"),
	TRAIT_MASTER_MASON = span_warning("I've been trained to make the most of stone"),
	TRAIT_EQUESTRIAN = span_warning("I am a capable rider. My mount is an extension of me."),
	TRAIT_SIMPLESPEECH = span_info("I can not say hard words."),
	TRAIT_ROYALSERVANT = span_greentext("I've been serving the royal family for long enough to know their exotic tastes."),
	TRAIT_MOUNTABLE = span_notice("I've been trained to carry other people's burdens."),
	TRAIT_GOODWRITER = span_notice("I'm proficient at writing. Any skillbooks made by me will allow the reader to learn the subject more quickly."),
	TRAIT_DUSTABLE = span_warning("If I die that is for the end for me, I will turn to dust."),
	TRAIT_SECONDLIFE = span_warning("I may be granted another chance upon death, but who knows where I'll end up..."),
	TRAIT_QUICKSILVERRESISTANT = span_warning("Quick silver won't work to cure me..."),
	TRAIT_SHIRTLESS = span_warning("For one reason or another, I can't bear the idea of covering myself from the middle upwards."),
	TRAIT_NODEF = span_warning("I expose myself in battle completely."),
	TRAIT_LEYLINE_HASTE = span_warning("I can fully see and use the threads which bind the world together! Spell casting time and cooldowns are 25% faster now."),
	TRAIT_SWIFTCAST = span_warning("I am magically accelerating my words of power and evocations! I can instantly cast a spell."),
	TRAIT_GARRISON_ITEM = span_notice("I'm wearing an item that marks me as part of, or in command of, the garrison. I am able to interact with certain garrison-only equipment."),
	TRAIT_WEATHER_PROTECTED = span_notice("I am holding or wearing an item that will keep me dry when there's rainy weather."),
	TRAIT_VAMPIRE_SPAWN_PROTECTION = span_notice("The sun's wrath cannot touch me... for now."),
	TRAIT_ROYAL_SUBSIDY = span_notice("I am recognized under a Crown subsidy. I hold privileged access to the Stockpile without cost, and any goods returned to it are considered service rendered to the realm. My taxes are waived where applicable."),
	TRAIT_STANDARD_BEARER = span_info("The banner is my lifeline. Just as I am to it. The retinue know to rally around me, so long as I keep it safe."),
	TRAIT_FOG_WARDED = span_info("I am protected from Necra's deadly fog. The revenants won't find me... for now."),
	TRAIT_ANCIENT_HAG = span_info("I know of secrets in alchemy and magyck no one else is aware of, for none are more ancient, more engrossed with the finer details of this land."),
	TRAIT_WYRD_LABOURER = span_info("Strange power causes my swings to cut through trees and rocks with ease."),
	TRAIT_CURSE_SCAR = span_info("That foul wench cursed me! I'll have my revenge... Those strange fog wards in the bog, what if?..."),
	TRAIT_ARMOR_BREAK = span_warning("My armor's straps are delicate, and may break easily. It's liable to be flung off if it takes too much damage."),
	TRAIT_FEYBOUND = span_info("I've been influenced or created by fey, after offering lux to a heartroot, I can use it to travel. I can gain the bog's blessing if I use pure lux instead."),
	TRAIT_ROOT_WALKER = span_info("After offering lux, I can now travel along heartroot trees."),
	TRAIT_FEYTOUCHED = span_info("I've been influenced or created by fey, I can recognize others of my kind and the ancients will know who I am."),
	TRAIT_IRON_WEAK = span_info("Iron is my bane. Weapons forged of it will harm me more, and just holding it is rather uncomfortable."),
	TRAIT_LESSER_FAE = span_info("I am a particularly weak faerie. Iron's effects on me are cruel and harsh; an iron shackle would be the end of my freedom."),
	TRAIT_WHITE_STAG = span_info("The power of the white stag lives on inside of me!"),
	TRAIT_EDIT_DESCRIPTORS = span_info("I can change my appearance at a magic mirror in a thorough manner."),
	TRAIT_DUSTRUNNER = span_info("I run dust for the Thieves' Guild. Those in the trade know how to spot one of their own."),
	TRAIT_INK_AFFINITY = span_info("I can thread sacred abyssorite paint splotches safely, and benefit from them."),
	TRAIT_BLEED_PAINT = span_info("I bleed sacred abyssorite paint when I'm injured, as long as I can bleed."),
	TRAIT_REGROW_LIMBS = span_info("I can regrow my limbs, either by falling asleep or concetrating while awake. Doing so will make me hungry."),
	TRAIT_MUSES_GRACE = span_info("I feel a sudden and powerful urge to break out into song."),
	TRAIT_NOHEAL = span_artery("I cannot be healed by supernatural means. Healing magic has no effect."),
	TRAIT_NOREGEN = span_artery("I cannot be healed by natural means. Rest and potions have no effect."),
	TRAIT_HALFHEAL = span_artery("I have some spiritual oddity to my Lux. Healing magic effectiveness is halved."),
	TRAIT_SUNLIGHT_SENSITIVE = span_danger("Put on those shades and wave to yesterday, 'cause the sunlight hurts my eyes!"),
	TRAIT_CAUSTIC = span_info("Touching me is... less than advisable."),
))

// trait accessor defines
#define ADD_TRAIT(target, trait, source) \
	do { \
		var/list/_L; \
		if (!target.status_traits) { \
			target.status_traits = list(); \
			_L = target.status_traits; \
			_L[trait] = list(source); \
			SEND_SIGNAL(target, SIGNAL_ADDTRAIT(trait), trait); \
			SEND_GLOBAL_SIGNAL(COMSIG_ATOM_ADD_TRAIT, target, trait); \
		} else { \
			_L = target.status_traits; \
			if (_L[trait]) { \
				_L[trait] |= list(source); \
			} else { \
				_L[trait] = list(source); \
				SEND_SIGNAL(target, SIGNAL_ADDTRAIT(trait), trait); \
				SEND_GLOBAL_SIGNAL(COMSIG_ATOM_ADD_TRAIT, target, trait); \
			}; \
		} \
	} while (0)
#define REMOVE_TRAIT(target, trait, sources) \
	do { \
		var/list/_L = target.status_traits; \
		var/list/_S; \
		if (sources && !islist(sources)) { \
			_S = list(sources); \
		} else { \
			_S = sources; \
		}; \
		if (_L && _L[trait]) { \
			for (var/_T in _L[trait]) { \
				if ((!_S && (_T != ROUNDSTART_TRAIT)) || (_T in _S)) { \
					_L[trait] -= _T; \
				}; \
			};\
			if (!length(_L[trait])) { \
				_L -= trait; \
				SEND_SIGNAL(target, SIGNAL_REMOVETRAIT(trait), trait); \
				SEND_GLOBAL_SIGNAL(COMSIG_ATOM_REMOVE_TRAIT, target, trait); \
			}; \
			if (!length(_L)) { \
				target.status_traits = null; \
			}; \
		} \
	} while (0)
#define REMOVE_TRAITS_NOT_IN(target, sources) \
	do { \
		var/list/_L = target.status_traits; \
		var/list/_S = sources; \
		if (_L) { \
			for (var/_T in _L) { \
				_L[_T] &= _S; \
				if (!length(_L[_T])) { \
					_L -= _T; \
					SEND_SIGNAL(target, SIGNAL_REMOVETRAIT(_T), _T); \
					SEND_GLOBAL_SIGNAL(COMSIG_ATOM_REMOVE_TRAIT, target, trait); \
				}; \
			};\
			if (!length(_L)) { \
				target.status_traits = null\
			};\
		}\
	} while (0)

#define HAS_TRAIT(target, trait) (target.status_traits ? (target.status_traits[trait] ? TRUE : FALSE) : FALSE)
#define HAS_TRAIT_FROM(target, trait, source) (target.status_traits ? (target.status_traits[trait] ? (source in target.status_traits[trait]) : FALSE) : FALSE)
#define HAS_TRAIT_FROM_ONLY(target, trait, source) (HAS_TRAIT(target, trait) && (source in target.status_traits[trait]) && (length(target.status_traits[trait]) == 1))
#define HAS_TRAIT_NOT_FROM(target, trait, source) (HAS_TRAIT(target, trait) && (length(target.status_traits[trait] - source) > 0))

/*
Remember to update _globalvars/traits.dm if you're adding/removing/renaming traits.
*/

//mob traits
#define TRAIT_BLIND			"blind"
#define TRAIT_MUTE				"mute"
#define TRAIT_ZOMBIE_SPEECH	"zombie_speech"
#define TRAIT_GARGLE_SPEECH		"gargle_speech"
#define TRAIT_EMOTEMUTE			"emotemute"
#define TRAIT_DEAF				"deaf"
#define TRAIT_NEARSIGHT			"nearsighted"
#define TRAIT_HUSK				"husk"
#define TRAIT_CLUMSY			"clumsy"
#define TRAIT_CHUNKYFINGERS		"chunkyfingers" //means that you can't use weapons with normal trigger guards.
#define TRAIT_GNARLYDIGITS		"gnarlydigits" //less aggressive version of chunky fingers to allow -some- fun.
#define TRAIT_WEAPONLESS		"weaponless" // even less aggressive version of chunky fingers to allow noncombat "weapon" use (think cutting down trees).
#define TRAIT_NOTIGHTGRABMESSAGE "notightgrabmessage" // Hides grab tightening messages.
#define TRAIT_NOSSDINDICATOR "nossdindicator" // Hides the SSD indicator. Used with scrying.
#define TRAIT_NOSTRUGGLE "nostruggle" // Instant grabs on someone else.
#define TRAIT_GARROTED "garroted" // Garrote-wired. Used for a snowflaked grab with item relevant tracking.
#define TRAIT_INDEXED "indexed" // Used in Indexer-mailing to prevent false-flags.
#define TRAIT_ACCUSED "accused" // Used in Indexer-mailing to prevent false-flags.
#define TRAIT_CBLOOD "cursedblood"	// Used in Indexer-mailing to prevent false-flags.
#define TRAIT_CONFESSED "confessed" // Used in Indexer-mailing to prevent false-flags. God, this is snowflakey.
#define TRAIT_BAGGED "bagged" // Black-bagged. More snowflaking.
#define TRAIT_IGNORESLOWDOWN	"Ignore Slow"
#define TRAIT_IGNOREDAMAGESLOWDOWN "Relentless"
#define TRAIT_RIGIDMOVEMENT		"Ignore Natural Health Slowdown"
#define TRAIT_DEATHCOMA			"Death Coma" //Causes death-like unconsciousness
#define TRAIT_FRESHSPAWN "freshspawn"
#define TRAIT_CONTRACT_HOSTILE "contract_hostile"
#define TRAIT_CONTRACT_SPAWNED "contract_spawned"
#define TRAIT_FORCED_ORBITABLE "forced_orbitable"
#define TRAIT_NPC_STEEL_KIT "npc_steel_kit"
#define TRAIT_RELAYING_ATTACKER "relaying_attacker"
#define TRAIT_CHARGE_AIRBORNE "charge_airborne"
#define TRAIT_FAKEDEATH			"Fake Death" //Makes the owner appear as dead to most forms of medical examination
#define TRAIT_STUNIMMUNE		"stun_immunity"
#define TRAIT_STUNRESISTANCE	"stun_resistance"
#define TRAIT_SLEEPIMMUNE		"sleep_immunity"
#define TRAIT_PUSHIMMUNE		"push_immunity"
#define TRAIT_STABLEHEART		"stable_heart"
#define TRAIT_STABLELIVER		"stable_liver"
#define TRAIT_RESISTHEAT		"resist_heat"
#define TRAIT_RESISTHEATHANDS	"resist_heat_handsonly" //For when you want to be able to touch hot things, but still want fire to be an issue.
#define TRAIT_RESISTCOLD		"resist_cold"
#define TRAIT_PIERCEIMMUNE		"Pierce Immunity"
#define TRAIT_NODISMEMBER		"Dismember Immunity"
#define TRAIT_NOFIRE			"nonflammable" // Full fire immunity - reserve for monsters/NPCs only, do not grant to players
#define TRAIT_NOFIRE_STACK		"nonflammablestack" // Full fire immunity, but we can still gain firestacks
#define TRAIT_FIRE_RESIST		"fire_resistance" // 50% fire damage/heating reduction + 2x stack decay - use this for player-accessible fire resistance
#define TRAIT_NOFIREDECAY		"nofiredecay" // Stops firestacks from decaying on the holder
#define TRAIT_NOMETABOLISM		"no_metabolism"
#define TRAIT_LIMBATTACHMENT	"limb_attach"
#define TRAIT_NOLIMBDISABLE		"no_limb_disable"
#define TRAIT_EASYLIMBDISABLE	"easy_limb_disable"
#define TRAIT_TOXINLOVER		"toxinlover"
#define TRAIT_HOLDBREATH		"hold_breath"
#define TRAIT_HOLY				"holy"
#define TRAIT_NOCRITDAMAGE		"no_crit"
#define TRAIT_NOSLIPWATER		"noslip_water"
#define TRAIT_NOSLIPALL			"noslip_all"
#define TRAIT_NODEATH			"nodeath"
#define TRAIT_NOHARDCRIT		"nohardcrit"
#define TRAIT_NOSOFTCRIT		"nosoftcrit"
#define TRAIT_MINDSHIELD		"mindshield"
#define TRAIT_SIXTHSENSE		"sixth_sense" //I can hear dead people
#define TRAIT_FEARLESS			"fearless"
#define TRAIT_PARALYSIS_L_ARM	"para-l-arm" //These are used for brain-based paralysis, where replacing the limb won't fix it
#define TRAIT_PARALYSIS_R_ARM	"para-r-arm"
#define TRAIT_PARALYSIS_L_LEG	"para-l-leg"
#define TRAIT_PARALYSIS_R_LEG	"para-r-leg"
#define TRAIT_NOMOBSWAP			"no-mob-swap"
#define TRAIT_XRAY_VISION		"xray_vision"
#define TRAIT_THERMAL_VISION	"thermal_vision"
#define TRAIT_STRONG_GRABBER	"strong_grabber"
#define TRAIT_UNINTELLIGIBLE_SPEECH "unintelligible-speech"
#define TRAIT_LANGUAGE_BARRIER	"language-barrier"
#define TRAIT_PASSTABLE			"passtable"
#define TRAIT_DRUQK				"druqk"
#define TRAIT_BURIED_COIN_GIVEN "buried_coin_given" // prevents a human corpse from being used for a corpse multiple times
#define TRAIT_BLOODLOSS_IMMUNE "bloodloss_immune" // can bleed, but will never die from blood loss
#define TRAIT_NO_BITE "no_bite" //prevents biting
#define TRAIT_LEGENDARY_ALCHEMIST		"Expert Herb Finder"
/// Used to track if a player has rejected vampire convert
#define TRAIT_REFUSED_VAMP_CONVERT "refused_vampire_conversion"
/// applied when you're bitten by any vamp. makes you more likely to have a false positive on the INDEXER
#define TRAIT_VAMP_BITTEN "vamp_bitten_ever"
/// applied when you're affected by a miracle of the Four. makes you more likely to have a false positive on the INDEXER
#define TRAIT_ASCENDENT_MIRACLED "ascendent_miracled"
/// makes your footsteps completely silent
#define TRAIT_SILENT_FOOTSTEPS "silent_footsteps"
/// reduces sharply the noise of failed lockpicking attempts
#define TRAIT_SILENT_LOCKPICK "silent_lockpick"
/// makes you pick locks as if you are legendary and see in the darkness, BUT...
#define TRAIT_GILDED_SIGHT "gilded_sight"

//bodypart traits
#define TRAIT_PARALYSIS	"paralysis" //Used for limb-based paralysis and full body paralysis
#define TRAIT_BRITTLE "brittle" //The limb is more susceptible to fractures
#define TRAIT_FINGERLESS "fingerless" //The limb has no fingies

//item traits
#define TRAIT_NODROP			"nodrop"
#define TRAIT_NODROP_LITE		"nodroplite" // prevents the item from being removed from your hands while unconscious, i.e. by sleeping/crit
#define TRAIT_NOEMBED			"noembed"
#define TRAIT_NO_TELEPORT		"no-teleport" //you just can't
#define TRAIT_CONTRACT_GEAR		"contract_gear" // spawn gears from a contract mob. If it despawns it will be deleted.

//quirk traits
#define TRAIT_AGEUSIA			"ageusia"
#define TRAIT_HEAVY_SLEEPER		"heavy_sleeper"
#define TRAIT_NIGHT_VISION		"night_vision"
#define TRAIT_SPIRITUAL			"spiritual"
#define TRAIT_VORACIOUS			"voracious"
#define TRAIT_SELF_AWARE		"self_aware"
#define TRAIT_FREERUNNING		"freerunning"
#define TRAIT_SKITTISH			"skittish"
#define TRAIT_PROSOPAGNOSIA		"prosopagnosia"
#define TRAIT_DRUNK_HEALING		"drunk_healing"
#define TRAIT_MUSICIAN			"musician"

// common trait sources
#define TRAIT_GENERIC "generic"
#define TRAIT_STATUS_EFFECT	"status_effect"
#define TRAIT_VIRTUE "virtue"
#define TRAIT_QUIRK "quirk"
#define TRAIT_MIRACLE "miracle"
#define TRAIT_RITUAL "ritual"
#define TRAIT_GAZE "gaze"
#define TRAIT_NECRACON "necracon"
#define TRAIT_HAG_BOON ""
#define TRAIT_POSSESSED_ITEM "possessed_item"
#define TRAIT_ADMIN "admin"
#define MERCILESS_ROUND "merciless_round"
#define UNCONSCIOUS_BLIND "unconscious_blind"
#define EYE_DAMAGE "eye_damage"
#define GENETIC_MUTATION "genetic"
#define MAGIC_TRAIT "magic"
#define CHURCH_MIRACLES_TRAIT "church_miracles"
#define TRAUMA_TRAIT "trauma"
#define SPECIES_TRAIT "species"
#define ORGAN_TRAIT "organ"
#define CRIT_TRAIT "crit"
#define ROUNDSTART_TRAIT "roundstart" //cannot be removed without admin intervention
#define JOB_TRAIT "job"
/// Bad trainer given by being taken as a veteran's protégé
#define PROTEGE_TRAIT "protege"
#define ADMIN_TRAIT "admin" // (B)admins only.
#define CULT_TRAIT "cult"
#define CURSED_ITEM_TRAIT "cursed-item" // The item is magically cursed
#define ABSTRACT_ITEM_TRAIT "abstract-item"
#define STATUS_EFFECT_TRAIT "status-effect"
#define CLOTHING_TRAIT "clothing"
#define VEHICLE_TRAIT "vehicle" // inherited from riding vehicles
#define INNATE_TRAIT "innate"
#define POULTICE_TRAIT "poultice"
#define TRAIT_INFUSION "infusion"
#define NPC_LOADOUT_TRAIT "npc_loadout"

// unique trait sources, still defines
#define TRAIT_FORTITUDE "Fortitude"
#define TRAIT_MOMENTUM_RIDER "Momentum Adrenaline"
#define EYES_COVERED "eyes_covered"
#define SCRYING_ORB "scrying-orb"
#define REVERSE_BEAR_TRAP_TRAIT "reverse-bear-trap"
#define HOT_POTATO_TRAIT "hot-potato"
#define HUGBOX_TRAIT "hugbox"
#define GRAGGAR_ASSASSINATED "graggar_assassinated"
#define CASTIFICO_TRAIT "castifico"
#define CONTRACT_SPAWN_TRAIT "contract-spawn"

#define TRAIT_I_AM_INVISIBLE_ON_A_BOAT "invisible_on_tram"

//for ai
#define TRAIT_SUBTREE_REQUIRED_OPERATIONAL_DATUM "element-required"
#define TRAIT_AI_IGNORED "ai_ignored"

/*/mob/living/proc/on_trait_gain(trait, source)
	SEND_SIGNAL(src, COMSIG_TRAIT_GAIN, trait, source)
	switch(trait)
		if(TRAIT_FREEMAN, TRAIT_CABAL, TRAIT_HORDE, TRAIT_DEPRAVED)
			if(ishuman(src))
				var/mob/living/carbon/human/H = src
				H.update_heretic_commune()

/mob/living/proc/on_trait_loss(trait, source)
	SEND_SIGNAL(src, COMSIG_TRAIT_LOSS, trait, source)
	switch(trait)
		if(TRAIT_FREEMAN, TRAIT_CABAL, TRAIT_HORDE, TRAIT_DEPRAVED)
			if(ishuman(src))
				var/mob/living/carbon/human/H = src
				H.update_heretic_commune()*/

///The entity has AI 'access', so is either an AI, has an access wand, or is an admin ghost AI. Used to block off regular Silicons from things.
///This is put on the mob, it is used on the client for Admins but they are the exception as they use `isAdminGhostAI`.
#define TRAIT_AI_ACCESS "ai_access_trait"
#define TRAIT_UI_BLOCKED "uiblocked"
/// Prevents usage of manipulation appendages (picking, holding or using items, manipulating storage).
#define TRAIT_HANDS_BLOCKED "handsblocked"
// TODO: Refactor - Vanderlin moved restraint/floored checks to traits. AP still uses handcuffed var and mobility_flags. Stub defines for AI compatibility.
#define TRAIT_RESTRAINED "restrained"
#define TRAIT_FLOORED "floored"
/// This mob should never close UI even if it doesn't have a client
#define TRAIT_PRESERVE_UI_WITHOUT_CLIENT "preserve_ui_without_client"
//important_recursive_contents traits
/*
 * Used for movables that need to be updated, via COMSIG_ENTER_AREA and COMSIG_EXIT_AREA, when transitioning areas.
 * Use [/atom/movable/proc/become_area_sensitive(trait_source)] to properly enable it. How you remove it isn't as important.
 */
#define TRAIT_AREA_SENSITIVE "area-sensitive"
///every hearing sensitive atom has this trait
#define TRAIT_HEARING_SENSITIVE "hearing_sensitive"

#define TRAIT_CLAN_LEADER "clan_leader"
#define TRAIT_IN_FRENZY "in_frenzy"
#define TRAIT_VIOLATOR "Violator of the Coven"
#define TRAIT_TORPOR "Endless Slumber"
/// Trait given as a result of vampiric activities
#define TRAIT_VAMPIRE "vampire"
#define TRAIT_TABOO "taboo"
#define TRAIT_COVEN_BANE "coven_bane"
#define TRAIT_COVEN_RESISTANT "coven_resistance"
#define TRAIT_MOVEMENT_BLOCKED "movement_blocked"
/// Mobs that have this trait cannot be extinguished
#define TRAIT_NO_EXTINGUISH "no_extinguish"
/// Set on a mob for the length of the shove step of a kick
#define TRAIT_KICKED "kicked"
