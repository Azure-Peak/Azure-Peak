/*
	Combat Mode Music Track Datums
	---
	Currently only used for overriding the default combat music that comes with your job or antagonist.
	As of writing they are never directly applied to mobs themselves, only the name and musicpath are.
	Deleting these datums or renaming subtypes will not break preferences; invalid saves get redirected to /default.
	When adding new songs, add a shortname around ~12 characters for the game preferences menu.

	IMPORTANT! Be careful about adding songs to this list that aren't used anywhere else, lest you needlessly inflate the RSC.
*/

// Admins: please don't molest my lists. You can't add new types at runtime anyways. Kisses! - Zoktiik
GLOBAL_LIST_EMPTY(cmode_tracks_by_name)
GLOBAL_LIST_INIT(cmode_tracks_by_type, build_cmode_tracks())

/proc/build_cmode_tracks()
	. = list()
	for(var/path in subtypesof(/datum/combat_music))
		var/datum/combat_music/track = new path()
		// People make mistakes. This should help catch when that happens.
		if(!track.name)
			stack_trace("CMODE MUSIC: type [track.type] has no name!")
			continue
		if(LAZYACCESS(GLOB.cmode_tracks_by_name, track.name))
			stack_trace("CMODE MUSIC: type [track.type] has duplicate name \"[track.name]\"!")
			continue

		.[path] = track
		LAZYSET(GLOB.cmode_tracks_by_name, track.name, track)

/datum/combat_music
	var/name
	var/desc
	var/shortname
	var/credits
	var/musicpath = list()

/datum/combat_music/proc/constant_ui_data()
	return list(
		"type" = type,
		"name" = name,
		"desc" = desc,
		"shortname" = shortname,
		"credits" = credits,
	)

// Shit WILL break if you change /default's typepath. Don't do it.
/datum/combat_music/default
	name = "Default"
	desc = "I let my current status sing for itself; its song will change dynamically."
	shortname = "Default"
	musicpath = list()

/datum/combat_music/acolyte
	name = "Acolyte"
	desc = "Hallowed Ten! Light unbroken, standing stalwart against the darkness, they will not divide us!"
	shortname = "Acolyte"
	credits = "T-87 SULFURHEAD - Hellions (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/church/combat_acolyte.ogg')

/datum/combat_music/adjudicator
	name = "Adjudicator"
	desc = "PSYDON LYVES, PSYDON ENDURES! STAND FOR HIM! ENDURE FOR HIM! FIGHT FOR HIM! DIE FOR HIM!"
	shortname = "Adjudicator"
	credits = "Chivalry 2 OST: Duty and Honor II (with Ryan Patrick Buckley)"
	musicpath = list('sound/music/templarofpsydonia.ogg')

/datum/combat_music/adventurer_default
	name = "Adventurer Default (Warriors)"
	desc = "Ready to fight for a sylver of coin and fame? You'll die a good cause, but will yours be forgotten or remembered?"
	shortname = "Adv. Default"
	credits = "T-87 SULFURHEAD - Men at War (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/adventurer/combat_outlander2.ogg')

/datum/combat_music/adventurer_2
	name = "Adventurer 2 (Assassin)"
	desc = "Silent killer, shadow in the night. Your blade speaks louder than words."
	shortname = "Adv. 2"
	credits = "T-87 SULFURHEAD - Ninth Circle (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/adventurer/combat_outlander.ogg')

/datum/combat_music/adventurer_3
	name = "Adventurer 3 (Rogue/Mage Classes)"
	desc = "Arcana, steel and might, or blade in the night; its tyme to make your talents shine."
	shortname = "Adv. 3"
	credits = "T-87 SULFURHEAD - MORTEM OBIRE (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/adventurer/combat_outlander3.ogg')

/datum/combat_music/adventurer_4
	name = "Adventurer 4"
	desc = "A crack of spine, into the rasped breath of a brigand choked out into silence is but another swan-song to the absolute status quo of Psydonia, isn't it?"
	shortname = "Adv. 4"
	credits = "T-87 SULFURHEAD - Snicker Snacker (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/adventurer/combat_outlander4.ogg')

/datum/combat_music/ascended
	name = "Ascended"
	desc = "No mortal could ever comprehend the heights to which I've risen."
	shortname = "Ascended"
	credits = "TO PIERCE THE BLACK SKY /// ENVY INTERLUDE - UNFORTUNATE DEVELOPMENT"
	musicpath = list('sound/music/combat_ascended.ogg')

/datum/combat_music/ascendedsavior
	name = "Ascended ('Savior' Mix)"
	desc = "Blessed idiot, sacrificial hero, lowly fool - will you save your world, or will you watch the birth of a new one?"
	shortname = "Savior"
	credits = "DON'T BLINK /// OUTCOME MEMORIES - LAST MAN STANDING"
	musicpath = list('sound/music/combat_savior.ogg')

/datum/combat_music/astrata
	name = "Astratan Light"
	desc = "Order, Tyrany, Absolution. Make them kneel to her light, drag them into redemption or burn them in the fires of her wrath."
	shortname = "Astrata"
	credits = "T-87 SULFURHEAD - Heliotrix (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/church/combat_astrata.ogg')

/datum/combat_music/bandit_default
	name = "Bandit Default"
	desc = "Criminals, brigands, and outlaws of all walks of lyfe. Psydonia is a cruel place, and you are a reminder of that fact."
	shortname = "Bandit Def."
	credits = "T-87 SULFURHEAD - Deadly Shadows (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/antag/combat_deadlyshadows.ogg')

/datum/combat_music/bandit_soldier
	name = "Bandit Soldier (Deserter/Outlaw)"
	desc = "Drop the fucking mammons! Pay the toll! Hands behind your head!"
	shortname = "Bandit Sold."
	credits = "T-87 SULFURHEAD - The Wall (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/antag/combat_thewall.ogg')

/datum/combat_music/bandit_rogue
	name = "Bandit Rogue (Sellsword/Cutpurse)"
	desc = "Fate and robbery is a intertwined marrage in this lyfe, with a dagger in the nite its tyme to claim your share or die trying."
	shortname = "Bandit Rogue"
	credits = "T-87 SULFURHEAD - Cutpurse (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/antag/combat_cutpurse.ogg')

/datum/combat_music/bandit_mage
	name = "Bandit Mage (Hedge Mage)"
	desc = "I probably wouldn't shove a lucid memory of my mynd being torn apart in a stranger's face, if I didn't want to get skullcracked."
	shortname = "Bandit Mage"
	credits = "corru.works - Timestopper Tactics (https://corruworks.bandcamp.com)"
	musicpath = list('sound/music/cmode/antag/combat_timestopper.ogg')

/datum/combat_music/barbarian
	name = "Barbarian"
	desc = "PAIN MAKES ME ANGRY AND ANGER MAKES ME STRONGER!"
	shortname = "Barbarian"
	musicpath = list('sound/music/combat_gronn.ogg')

/datum/combat_music/blackoak
	name = "Black Oak's Guardian"
	desc = "Azuria's forests are a pride of your people, remind them of the pride of your traditional homelands. O' Pariah or loyalist, mercenary or aspirant."
	shortname = "Black Oak"
	musicpath = list('sound/music/combat_blackoak.ogg')

/datum/combat_music/beggar
	name = "Beggar"
	desc = "TROG!"
	shortname = "Beggar"
	credits = "Pathologic (Classic) - Most Combat Theme"
	musicpath = list('sound/music/combat_bum.ogg')

/datum/combat_music/conddottiero
	name = "Condottiero Guildsman"
	desc = "Etrusia may be short in wars and coin, but out here. There's plenty of purpose and trouble to be had, just try not to lose your head now."
	shortname = "Condottiero"
	musicpath = list('sound/music/combat_condottiero.ogg')

/datum/combat_music/cultic
	name = "Cultic Witchcraft"
	desc = "LOOK UPON MYNE WORKS THEE MIGHTY, AND DESPAIR!"
	shortname = "Cultic"
	credits = "Igor Kornelyuk - Воланд (\"Voland\")"
	musicpath = list('sound/music/combat_cult.ogg')

/datum/combat_music/combat
	name = "Combat Classic (Adventurer)"
	desc = "Taking a stroll are we now? Prepare thyself traveller, for the world is a cruel place and you either come out rich and famous or stay forgotten from the pages of history."
	shortname = "Combat Classic"
	musicpath = list('sound/music/combat.ogg')

/* Unused
/datum/combat_music/combat_old_2
	name = "Combat Old 2"
	desc = ""
	shortname = "Combat Old 2"
	musicpath = list('sound/music/combat2.ogg')
*/

/datum/combat_music/darkstar
	name = "Dark Star (Barbarian/Berserker)"
	desc = "Might makes right, the world is a cruel place and you're a reminder of why the weak know their place."
	shortname = "Dark Star"
	credits = " T-87 SULFURHEAD - Archetype of the Dark Star (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/antag/combat_darkstar.ogg')

/datum/combat_music/deadite
	name = "Deadite"
	desc = "RAGE AGAINST THE LYVING!"
	shortname = "Deadite"
	musicpath = list('sound/music/combat_weird.ogg')

/datum/combat_music/dendor
	name = "Dendorite Clergy (Warden)"
	desc = "The call of the wylds is a madness they say, but instinct and survival is to you but a close friend, you know the wylds, and they know you."
	shortname = "Dendor"
	credits = "T87-Sulfurhead - Metamorphosis (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/garrison/combat_warden.ogg')

/datum/combat_music/desertrider
	name = "Desert Rider Mercenary"
	desc = "You ain't down, and to be fighting you now, they're sure as hell out of luck."
	shortname = "Desert Rider"
	credits = "Two Fingers - You Ain't Down"
	musicpath = list('sound/music/combat_desertrider.ogg')

/datum/combat_music/dungeoneer
	name = "Dungeoneer"
	desc = "Every cell has its shackles, its chains and those who have yet to be bound and broken."
	shortname = "Dungeoneer"
	credits = "T87-Sulfurhead - RATEATER (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/combat_dungeoneer.ogg')

/datum/combat_music/dwarf
	name = "Dwarven Grudgebearer"
	desc = "A hammer always finds its mark, just as any dwarf finds his vengeance. The only question is whether your steel will fall first, or your enemy."
	shortname = "Dwarf"
	musicpath = list('sound/music/combat_dwarf.ogg')

/datum/combat_music/eora
	name = "Eoran Clergy"
	desc = "Remember them, even after they're gone."
	shortname = "Eora"
	credits = "T-87 SULFURHEAD - Family Melts Away (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/church/combat_eora.ogg')

/datum/combat_music/forlorn
	name = "Forlorn Hope Mercenary"
	desc = "your shackles are broken, and your chains are shattered. But the cost of that freedom is oft paid in blood."
	shortname = "Forlorn Hope"
	musicpath = list('sound/music/combat_blackstar.ogg')

/datum/combat_music/grenzelhoft
	name = "Grenzelhoft Mercenary"
	desc = "Forwards, in the name of Grenzelhoft's fynest, and for the glory of the company, we march!"
	shortname = "Grenzelhoft"
	credits = "Helbrede - Sons of Tyr"
	musicpath = list('sound/music/combat_grenzelhoft.ogg')

/datum/combat_music/heretic_zizo
	name = "Heretic - Zizo (Lich)"
	desc = "The truth is that fate was never set in stone, Progress commands sacrifice. Make your choices, and carve your future. There is no going back."
	shortname = "Zizo"
	credits = "T87-Sulfurhead - DEMESNE (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/combat_heretic.ogg')

/datum/combat_music/heretic_matthios
	name = "Heretic - Matthios"
	desc = "Are you ready to make a deal with the lord? Because I am."
	shortname = "Matthios"
	credits = "T87-Sulfurhead - Amontillado (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/combat_matthios.ogg')

/datum/combat_music/heretic_graggar
	name = "Heretic - Graggar"
	desc = "Violence is the only language that the world truely understands, and you are fluent in it."
	shortname = "Graggar"
	credits = "T87-Sulfurhead - Black Powder (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/combat_graggar.ogg')

/datum/combat_music/graggar_bloodrage
	name = "Graggarite Psychosis"
	desc = "BLOOD AND FURY SPLITTING MY SKULL! LAMBS TO THE SLAUGHTER!"
	shortname = "Bloodrage"
	credits = "Ben_19M - THE WHOLE BODY IS BULLETPROOF (https://www.youtube.com/@Ben_19M)"
	musicpath = list('sound/music/combat_bloodrage.ogg')

/datum/combat_music/heretic_psydon
	name = "Heretic - Psydon"
	desc = "THERE IS A TUMOR DIRECTLY BEHIND MY LEFT EYEBALL."
	shortname = "Psy-Heretic"
	credits = "corru.works - BSTRD (https://corruworks.bandcamp.com)"
	musicpath = list('sound/music/cmode/antag/combat_adonai.ogg')

/datum/combat_music/heretic_baotha
	name = "Heretic - Baotha"
	desc = "THOU ARE EVERYTHING, RELEASE THY LOVE UNTO ME!"
	shortname = "Baotha"
	credits = "T87-Sulfurhead - Love Within You (Rough Mix) (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/combat_baotha.ogg')

/datum/combat_music/iconoclast
	name = "Iconoclast"
	desc = "THE FREE GOD REBUKES, YOUR FINAL TRANSACTION!"
	shortname = "Iconoclast"
	credits = "Valley of Judgement- Lateralis"
	musicpath = list('sound/music/Iconoclast.ogg')

/datum/combat_music/inquisitor
	name = "Inquisitor ('Exorcist' Mix)"
	desc = "To have memories of those you have loved and lost is perhaps harder than to have no memories at all."
	shortname = "Inquisitor"
	credits = "Hellsing OST RAID Track 15: Survival on the Street of Insincerity"
	musicpath = list('sound/music/inquisitorcombat.ogg')

/datum/combat_music/inquis_ordinator
	name = "Inquisitor ('Ordinator' Mix)"
	desc = "One last stand before the end of the world. Withstand the onslaught, endure for HIM."
	shortname = "Inq. Ordinator"
	musicpath = list('sound/music/combat_inqordinator.ogg')

/datum/combat_music/inquis_commander
	name = "Inquisitor ('Commander' Mix)"
	desc = "One last parlay at the end of the world. Finish the fight, no matter the odds."
	shortname = "Inq. Commander"
	credits = "Summit - TimG"
	musicpath = list('sound/music/combat_inqcommander.ogg')

/datum/combat_music/jester
	name = "Jester"
	desc = "Every good fool knows that a smile cuts deeper than any dagger, a silvered tongue is the deadliest weapon of all."
	shortname = "Jester"
	credits = "Alias Conrad Coldwood - Pepper Steak (OFF OST)"
	musicpath = list('sound/music/combat_jester.ogg')

/datum/combat_music/kazengite
	name = "Kazengite"
	desc = "A blade and by honor, fight for your glory. Aisata and her children watch over you."
	shortname = "Kazengite"
	musicpath = list('sound/music/combat_kazengite.ogg')

/datum/combat_music/firestorm
	name = "Firestorm (Kazengun)"
	desc = ""
	shortname = "Firestorm"
	musicpath = list('sound/music/combat_Kazengun_Firestorm.ogg')

/datum/combat_music/overlord
	name = "Overlord (Kazengun)"
	desc = ""
	shortname = "Overlord"
	musicpath = list('sound/music/combat_Kazengun_Overlord.ogg')

/datum/combat_music/runaway_chariot
	name = "Runaway Chariot (Kazengun)"
	desc = ""
	shortname = "Runaway Chariot"
	musicpath = list('sound/music/combat_Kazengun_Runaway_Chariot.ogg')

/datum/combat_music/knight
	name = "Knight (Noble)"
	desc = "What are you O' knight of chivalry? A noble of the realms, a disgraced brigand in steel, a protector of Astrata's blessed monarchy, or just another errant with a sword and a dream?"
	shortname = "Knight"
	credits = "T87-Sulfurhead - Durandal (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/combat_knight.ogg')

/datum/combat_music/man_at_arms
	name = "Man at Arms"
	desc = "Crossbow in the window, warhammer at the gate. Every day is a fight for Azuria's glory!"
	shortname = ""
	credits = "T87-Sulfurhead - Ready or Not (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/combat_ManAtArms.ogg')


// Maniac code has this track uncommented so this is free. And tbh it should remain here. Banger.
/datum/combat_music/maniac
	name = "Maniac"
	desc = "SEE THE TRUTH BEYOND THE STARS, WILL IT BREAK YOU OR MAKE YOU?"
	shortname = "Maniac"
	credits = "Thomas Bangalter - Stress"
	musicpath = list('sound/music/combat_maniac2.ogg')

/datum/combat_music/masked_lunatic
	name = "Masked Lunatic"
	desc = "FREE, FREE, FREE MY MYND."
	shortname = "Lunatic"
	credits = "Thomas Bangalter - Stress"
	musicpath = list('sound/music/combat_maniac.ogg')

/* Unused
/datum/combat_music/maniac_old
	name = "Maniac (Old)"
	desc = ""
	shortname = "Maniac Old"
	musicpath = list('sound/music/combat_maniac.ogg')
*/

/datum/combat_music/martyr
	name = "Martyr"
	desc = "THE TEN, UNDIVIDED. RESPLENDANT EVERMORE!"
	shortname = "Martyr"
	musicpath = list('sound/music/combat_martyrsafe.ogg')

// The two Martyr Vengeance combat tracks are intentionally left out of this. Look how they're used.

/datum/combat_music/magician
	name = "Magicians, Court"
	desc = "You call that magic apprentice? Here's how a true Wyzard gets it done!"
	shortname = "Magicians"
	credits = "T-87 SULFURHEAD - MANASURGE (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/nobility/combat_courtmage.ogg')

/datum/combat_music/monastic
	name = "Monastic Zeal"
	desc = "Get ready to recieve some holy spirit."
	shortname = "Monastic"
	credits = "Jesper Kyd - Light of the Imperium"
	musicpath = list('sound/music/combat_holy.ogg')

/datum/combat_music/necra
	name = "Necran Clergy"
	desc = "THE UNDERMAIDEN REBUKES!"
	shortname = "Necra"
	credits = "T-87 SULFURHEAD - Formerly Known as Toulouse Lautrec (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/church/combat_necra.ogg')

/datum/combat_music/noble
	name = "Noble"
	desc = "Away with you vyle commonblood!"
	shortname = "Noble"
	musicpath = list('sound/music/combat_noble.ogg')

/datum/combat_music/ozium
	name = "Ozium Abuse (loud!)"
	desc = "I'M FUCKING UNBREAKABLE, I AM THE WALL."
	shortname = "Ozium"
	credits = "Light Club - FAHKEET"
	musicpath = list('sound/music/combat_ozium.ogg')

/datum/combat_music/physician
	name = "Physician (Alchemist)"
	desc = "Every strike if you think about it is just a less-careful incision. Right?"
	shortname = "Physician"
	credits = "Pathologic (Classic) - Utroba Aggression"
	musicpath = list('sound/music/combat_physician.ogg')

/datum/combat_music/poacher
	name = "Poacher Wretch"
	desc = "I hunt as I want! I lyve as I choose!"
	shortname = "Poacher"
	musicpath = list('sound/music/combat_poacher.ogg')

/datum/combat_music/reckoning
	name = "Reckoning (Clergy, Offense)"
	desc = "My god stands with me! Do not lose hope and we will make it through!"
	shortname = "Reckoning"
	credits = "T-87 SULFURHEAD - The Reckoning (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/church/combat_reckoning.ogg')

/datum/combat_music/routier
	name = "Routier, Otavan"
	desc = "Noble or not, true chivalry is in the heart, not the title of blood."
	shortname = "Rogue"
	musicpath = list('sound/music/combat_routier.ogg')

/datum/combat_music/shaman
	name = "Shaman, Atgervi"
	desc = "Battle is a dance with lyfe and death, as it is flames of fyre."
	shortname = "Shaman"
	credits = "Heilung - Elddansurin"
	musicpath = list('sound/music/combat_shaman2.ogg')

/datum/combat_music/spymaster
	name = "Spymaster"
	desc = "Would you like to know more?"
	shortname = "Spymaster"
	credits = "T-87 SULFURHEAD - ABedofMoss (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/nobility/combat_spymaster.ogg')

/datum/combat_music/squire
	name = "Squire"
	desc = "I don't want to die, Ser!"
	shortname = "Squire"
	credits = "Dragon's Dogma OST: Tense Combat"
	musicpath = list('sound/music/combat_squire.ogg')

/datum/combat_music/starsugar
	name = "Starsugar Abuse (loud!)"
	desc = "HEARTACHE, MELANCHOLY, MANIA!"
	shortname = "Starsugar"
	credits = "FEMTANYL - DOGMATICA"
	musicpath = list('sound/music/combat_starsugar.ogg')

/datum/combat_music/steppe
	name = "Steppesman"
	desc = "Ride free and die hard, there's no better lyfe than one with the three things worth lyving for; saigas, freedom, and money."
	shortname = "Steppe"
	credits = "MusicImaginary - Tatars"
	musicpath = list('sound/music/combat_steppe.ogg')

/datum/combat_music/town_dirt
	name = "Town Dirt (Default)"
	desc = "I didn't sign up to fight for this! I just wanted to make it through the yil!"
	shortname = "Town Dirt"
	credits = "T-87 SULFURHEAD - Catharsis (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/towner/combat_towner.ogg')

/datum/combat_music/town_heavyweights
	name = "Town Heavyweights"
	desc = "I didn't sign up to fight lyke this! I just wanted to make it through the yil!"
	shortname = "Town Heavies"
	credits = "T-87 SULFURHEAD - Burning Hovel (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/towner/combat_towner2.ogg')

/datum/combat_music/town_skilled
	name = "Town Skilled"
	desc = "Every day is a toil of myndless labor, but that doesn't mean you don't know how to pick a skull open either."
	shortname = "Town Skills"
	credits = "combat_towner3.ogg: T-87 SULFURHEAD - Knowledge & Pain (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/towner/combat_towner3.ogg')

/datum/combat_music/town_leaders
	name = "Town Leaders"
	desc = "The weight of the commonfolk united is heavier than the swing of a brigand's mace and a knight's boot."
	shortname = "Town Leads"
	credits = "T-87 SULFURHEAD - How Sausage is Made (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/towner/combat_retired.ogg')

/datum/combat_music/varangian
	name = "Varangian"
	desc = "Raneshen was one battle long ago, tyme to remind the world why you are warriors still worthy of tale."
	shortname = "Varangian"
	credits = "Heilung - Svanrand"
	musicpath = list('sound/music/combat_vagarian.ogg')

/datum/combat_music/vampire
	name = "Vampire"
	desc = "THE CRIMSON CALLS!"
	shortname = "Vampire"
	credits = "T-87 SULFURHEAD - STOLEN SKY (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/cmode/antag/combat_thrall.ogg')

/* Unused
/datum/combat_music/vampire_old
	name = "Vampire (Old)"
	desc = ""
	shortname = "Vampire Old"
	musicpath = list('sound/music/combat_vamp.ogg')
*/

/datum/combat_music/vaquero
	name = "Vaquero"
	desc = "Lyfe is a canvas and yours is unwritten. What better lyfe to lyve and die than one immortalising itself into a story of legends."
	shortname = "Vaquero"
	musicpath = list('sound/music/combat_vaquero.ogg')

/datum/combat_music/veteran
	name = "Veteran"
	desc = "Good men die young, but you're anything but a good person now. The weight of everything including aeon grasp itself weighs 'pon your shoulders. The burdon is yours to bare and the knowledge is yours to spare."
	shortname = "Veteran"
	credits = "T87-Sulfurhead - Good Men Die Young (https://www.youtube.com/@T87-Sulfurhead)"
	musicpath = list('sound/music/combat_veteran.ogg')

/datum/combat_music/lamplighter
	name = "Lamplighter"
	desc = "Let me light the way!"
	shortname = ""
	credits = "https://www.youtube.com/watch?v=O35e6sOctmk - Verisimilitude III - burialgoods"
	musicpath = list('sound/music/cmode/adventurer/combat_lamplighter.ogg')

/datum/combat_music/warscholar
	name = "Warscholar, Naledi"
	desc = "The wrath of Djinn and Daemons may be rife in the deserts gifted to your people by God; but you stand as proof of his eternity, unyielding, to lyve as HE does."
	shortname = "Warscholar"
	credits = "Butcher's Boulevard - Kristjan Thomas Haaristo"
	musicpath = list('sound/music/warscholar.ogg')

/datum/combat_music/delf
	name = "Anthrax"
	desc = "Know your place barbarian! You don't belong in these caves!"
	shortname = ""
	musicpath = list('sound/music/combat_delf.ogg')

/datum/combat_music/freifencer
	name = "Freifechter, Fencer"
	desc = "God is dead, yet I follow his word! No fire made by any man will snuff out the Reformation! Paradise awaits!"
	shortname = "Fencer"
	credits = "MusicImaginary - Old Church"
	musicpath = list('sound/music/frei_fencer.ogg')

/datum/combat_music/freilancer
	name = "Freifechter, Lancer"
	desc = "Etruscan pike companies are some of Psydonia's most sought-after mercenaries - but you're not one of those. You're a master."
	shortname = "Lancer"
	credits = "Lucas Gitano - The Mask of Zorro (Fingerstyle Acoustic Cover)"
	musicpath = list('sound/music/frei_lancer.ogg')

/datum/combat_music/freisabrist
	name = "Freifechter, Sabrist"
	desc = "So long as we still lyve, what the foreign powers have seized from us, we shall recapture with a sabre in hand."
	shortname = "Sabrist"
	credits = "MusicImaginary - Lyra"
	musicpath = list('sound/music/frei_sabre.ogg')

/datum/combat_music/aavshepherd
	name = "Aavnic Shepherd"
	desc = "\"No sabre in hand, they crush bones with their fokos!\""
	shortname = "Shepherd"
	credits = "MusicImaginary - Yendrek"
	musicpath = list('sound/music/frei_shepherd.ogg')

/datum/combat_music/thespian
	name = "Thespian-Errant"
	desc = "Witness us! We, who are about to die, salute thee!"
	shortname = "Thespian"
	credits = "Swords And Sandals, Spartacus - Title Theme"
	musicpath = list('sound/music/combat_thespian.ogg')

/datum/combat_music/dying_world
	name = "Chant Against a Dying World (Neu Verevolf)"
	desc = "\"DENDOR! FATHER! SPIRIT GUIDE! LET ME-- VINDICATE MY PRIDE!\""
	shortname = "Dying World (VOCAL)"
	credits = "T-87 SULFURHEAD - CHANT AGAINST A DYING WORLD (https://www.youtube.com/watch?v=uf3Iqn-i6EM)"
	musicpath = list('sound/music/cmode/antag/combat_dying_world.ogg')

/datum/combat_music/dying_world_instrumental
	name = "Chant Against a Dying World (Instrumental)"
	desc = "The more common form of the song, lacks the lyrics. Recommended for long-term use."
	shortname = "Dying World (INSTR)"
	credits = "T-87 SULFURHEAD - CHANT AGAINST A DYING WORLD INSTRUMENTAL (https://www.youtube.com/watch?v=M0gmFhgPaV8)"
	musicpath = list('sound/music/cmode/antag/combat_dying_world_instrumental.ogg')

/datum/combat_music/ready_to_die
	name = "I'M READY TO DIE, ARE YOU?"
	desc = "\"I REMEMBER A TIME NOT THAT LONG AGO, WHEN WE HAD VAMPIRES AND DUNPEALS BOTH AROUND HERE...\"" // yes it's "dunpeals". ask hunter d not me
	shortname = "Ready to Die"
	credits = "T-87 SULFURHEAD - I'M READY TO DIE, ARE YOU? (https://www.youtube.com/watch?v=cJpAxIvd8_g)"
	musicpath = list('sound/music/cmode/combat_ready_to_die.ogg')
