/datum/advclass/noble
	name = "Aristocrat"
	tutorial = "You are a traveling noble visiting the lands of Azure Peak's dutchy. With wealth, come the poor, ready to pilfer you of your hard-earned (inherited) coin, so tread lightly unless you want to meet a grizzly end."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED)
	outfit = /datum/outfit/job/roguetown/adventurer/noble
	traits_applied = list(TRAIT_NOBLE, TRAIT_NUTCRACKER)
	noble_rank = NOBLE_RANK_GENTRY
	class_select_category = CLASS_CAT_NOBLE
	category_tags = list(CTAG_ADVENTURER, CTAG_COURTAGENT, CTAG_LICKER_WRETCH)

	subclass_stats = list(
		STATKEY_PER = 1,
		STATKEY_INT = 2,
		STATKEY_STR = 1,
		STATKEY_SPD = 1,
	)
	subclass_skills = list(
		/datum/skill/misc/riding = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/swords = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/music = SKILL_LEVEL_NOVICE,
	)
	subclass_virtues = list(
		/datum/virtue/utility/riding
	) //Less spawn siega clutter, also makes sense you'd have a named mount.
	townie_contract_gate_exempt = TRUE
	townie_contract_gate_hide_in_list = TRUE

	extra_context = "This subclass has different regional loadouts with some locked behind species (drow), your skills + traits + stats further differ based on proficiency picked."
	subclass_choices = list(
		/datum/class_choice/noble_style,
		/datum/class_choice/noble_proficiency,
		/datum/class_choice/noble_crown,
	)

/datum/outfit/job/roguetown/adventurer/noble/pre_equip(mob/living/carbon/human/H)
	..()
	H.set_blindness(0)
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/evil] //Aurafarming
	H.dna.species.soundpack_f = GLOB.voice_packs[/datum/voicepack/female/haughty]
	saiga_shoes = /obj/item/clothing/shoes/roguetown/horseshoes/gold
	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		)

/datum/class_choice/noble_style
	name = "Style"
	options = list(
		"Classic - Nowhere Significant" = list( //Sovl, arguably the /worst/ gear-wise but it STAYS because its the OG loadout.
			"masc" = list(
				"cloak" = /obj/item/clothing/cloak/half/red,
				"shirt" = /obj/item/clothing/suit/roguetown/shirt/tunic/red,
				"pants" = /obj/item/clothing/under/roguetown/tights/black,
				"shoes" = /obj/item/clothing/shoes/roguetown/boots/nobleboot,
				"head" = /obj/item/clothing/head/roguetown/fancyhat,
			),
			"femme" = list(
				"shirt" = /obj/item/clothing/suit/roguetown/shirt/dress/gen/purple,
				"cloak" = /obj/item/clothing/cloak/raincloak/purple,
				"shoes" = /obj/item/clothing/shoes/roguetown/boots,
				"head" = /obj/item/clothing/head/roguetown/hatblu,
			),
			"backl" = /obj/item/storage/backpack/rogue/satchel,
			"belt" = /obj/item/storage/belt/rogue/leather/black,
			"beltr" = /obj/item/flashlight/flare/torch/lantern,
			"id" = /obj/item/clothing/ring/silver,
			"cmode_music" = 'sound/music/combat_noble.ogg',
		),
		"Azuria" = list( //Azurian Nobility in Style. Unlike Courtiers, you're more in your fanciest of attire.
			"masc" = list(
				"cloak" = /obj/item/clothing/cloak/half/azuria,
				"shirt" = /obj/item/clothing/suit/roguetown/shirt/dress/royal/prince,
				"armor" = /obj/item/clothing/suit/roguetown/armor/leather/vest/sailor/nightman,
				"pants" = /obj/item/clothing/under/roguetown/trou/beltpants,
				"shoes" = /obj/item/clothing/shoes/roguetown/boots/nobleboot,
			),
			"femme" = list(
				"armor" = /obj/item/clothing/suit/roguetown/shirt/dress/royal/princess,
				"cloak" = /obj/item/clothing/cloak/lordcloak/ladycloak,
				"shoes" = /obj/item/clothing/shoes/roguetown/boots,
				"shirt" = /obj/item/clothing/suit/roguetown/shirt/undershirt/formal,
			),
			"head" = /obj/item/clothing/head/roguetown/chaperon/noble,
			"gloves" = /obj/item/clothing/gloves/roguetown/leather/black,
			"neck" = /obj/item/clothing/neck/roguetown/ornateamulet/noble,
			"backl" = /obj/item/storage/backpack/rogue/satchel/black,
			"belt" = /obj/item/storage/belt/rogue/leather/plaquesilver, //On-part with courtier noblilty
			"beltr" = /obj/item/flashlight/flare/torch/lantern,
			"id" = /obj/item/clothing/ring/gold,
			"cmode_music" = 'sound/music/combat_noble.ogg',
			//No unique language cause true Azurian-Origin Azurians know the tongue. Keeps the idea of foreign marrages, same courts
		),
		"Grenzelhoft" = list( //Half-cloak and grenzelshirt, with fancy cloak - Gender Neutral.
			"armor" = /obj/item/clothing/suit/roguetown/shirt/tunic/noblecoat/astrocrat,
			"cloak" = /obj/item/clothing/cloak/half/red,
			"shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/grenzelhoft/loadout/astrocrat,
			"shoes" = /obj/item/clothing/shoes/roguetown/grenzelhoft,
			"pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants/grenzelpants,
			"head" = /obj/item/clothing/head/roguetown/grenzelhofthat/triumph,
			"gloves" = /obj/item/clothing/gloves/roguetown/angle/grenzelgloves,
			"belt" = /obj/item/storage/belt/rogue/leather/plaquegold/noble,
			"beltr" = /obj/item/flashlight/flare/torch/lantern,
			"id" = /obj/item/clothing/ring/blacksteel, //Most Grenzelhoftian ass ring you can get
			"neck" = /obj/item/clothing/neck/roguetown/psicross/undivided, //The Ten Undivided!
			"cmode_music" = 'sound/music/combat_grenzelhoft.ogg',
			"languages" = list(/datum/language/grenzelhoftian), //Duh
			"backl" = /obj/item/storage/backpack/rogue/satchel/black,
		),
		"Otava" = list( //Rosa-Attire, Meant to be quite Silver-Lined mixed w/ Psydonic culture, Uniquely stands out.
			"masc" = list(
				"armor" = /obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat/four,
				"head" = /obj/item/clothing/head/roguetown/chaperon/noble/aristocratotava,
				"shirt" = /obj/item/clothing/suit/roguetown/shirt/dress/royal/prince,
			),
			"femme" = list(
				"head" = /obj/item/clothing/head/roguetown/rosa/three,
				"shirt" = /obj/item/clothing/suit/roguetown/shirt/tunic/rosa/three,
			),
			"gloves" = /obj/item/clothing/gloves/roguetown/otavan/psygloves,
			"shoes" = /obj/item/clothing/shoes/roguetown/boots/otavan,
			"pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan,
			"belt" = /obj/item/storage/belt/rogue/leather/plaquesilver,
			"beltr" = /obj/item/flashlight/flare/torch/lantern,
			"id" = /obj/item/clothing/ring/signet,
			"wrists" = /obj/item/clothing/neck/roguetown/psicross, //Purity afloat!
			"cmode_music" = 'sound/music/combat_inqcommander.ogg', //ENDVRE
			"languages" = list(/datum/language/otavan), //Duh
			"backl" = /obj/item/storage/backpack/rogue/satchel/otavan,
		),
		"Aavnr" = list( //Gender Neutral Fit Mostly
			"cloak" = /obj/item/clothing/cloak/raincloak/furcloak,
			"head" = /obj/item/clothing/head/roguetown/papakha,
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather/heavy/aristocrataavnr,
			"shirt" = /obj/item/clothing/suit/roguetown/shirt/undershirt/formal,
			"shoes" = /obj/item/clothing/shoes/roguetown/boots/nobleboot/steppesman,
			"pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan/generic,
			"gloves" = /obj/item/clothing/gloves/roguetown/angle,
			"belt" = /obj/item/storage/belt/rogue/leather/steel,
			"beltr" = /obj/item/flashlight/flare/torch/lantern,
			"id" = /obj/item/clothing/ring/silver,
			"cmode_music" = 'sound/music/frei_lancer.ogg',
			"languages" = list(/datum/language/aavnic), //Duh
			"backl" = /obj/item/storage/backpack/rogue/satchel/black,
		),
		"Ranesheni" = list( //Gender Neutral Fit Mostly (To avoid excessive mechanical differences)
			"masc" = list(
				"armor" = /obj/item/clothing/cloak/tabard/stabard/dungeon,
			),
			"femme" = list(
				"armor" = /obj/item/clothing/suit/roguetown/shirt/tunic/thinwinterdress/raneshen,
			),
			"shoes" = /obj/item/clothing/shoes/roguetown/boots/nobleboot,
			"shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson/raneshen, //Shittier version with regular gambeson protection levels
			"pants" = /obj/item/clothing/under/roguetown/trou/leather/pontifex/raneshen,
			"gloves" = /obj/item/clothing/gloves/roguetown/angle,
			"head" = /obj/item/clothing/head/roguetown/roguehood/shalal/hijab,
			"belt" = /obj/item/storage/belt/rogue/leather/shalal,
			"cloak" = /obj/item/clothing/cloak/half/rider/red,
			"beltr" = /obj/item/flashlight/flare/torch/lantern,
			//No ring cause its the best fit for armor - unintended but w/e
			"cmode_music" = 'sound/music/combat_desertrider.ogg',
			"languages" = list(/datum/language/raneshi), //Duh
			"backl" = /obj/item/storage/backpack/rogue/satchel/black,
		),
		"Gronn" = list( //Noble dress or rugged cloak and hat, nordic-esc nobility
			"masc" = list(
				"shirt" = /obj/item/clothing/suit/roguetown/shirt/tunic,
				"gloves" = /obj/item/clothing/gloves/roguetown/angle/gronn,
				"cloak" = /obj/item/clothing/cloak/darkcloak/minotaur,
				"belt" = /obj/item/storage/belt/rogue/leather/battleskirt/barbarian,
			),
			"femme" = list(
				"armor" = /obj/item/clothing/suit/roguetown/shirt/dress/velvetdress,
				"gloves" = /obj/item/clothing/gloves/roguetown/angle,
				"cloak" = /obj/item/clothing/cloak/raincloak/furcloak,
				"belt" = /obj/item/storage/belt/rogue/leather/cloth/upgraded/lady,
			),
			"head" = /obj/item/clothing/head/roguetown/helmet/leather/volfhelm,
			"shoes" = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced/atgervi,
			"pants" = /obj/item/clothing/under/roguetown/trou/leather/gronn,
			"beltr" = /obj/item/flashlight/flare/torch/lantern,
			"cmode_music" = 'sound/music/combat_vagarian.ogg',
			"languages" = list(/datum/language/gronnic), //Duh
			"backl" = /obj/item/storage/backpack/rogue/satchel,
		),
		"Etrusca" = list( //Somewhat placeholdery
			"masc" = list(
				"shirt" = /obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat/two,
				"gloves" = /obj/item/clothing/gloves/roguetown/rosa/seven,
				"shoes" = /obj/item/clothing/shoes/roguetown/rosa/ten,
			),
			"femme" = list(
				"shoes" = /obj/item/clothing/shoes/roguetown/rosa/five,
				"shirt" = /obj/item/clothing/suit/roguetown/shirt/tunic/rosa/five,
				"gloves" = /obj/item/clothing/gloves/roguetown/rosa/five,
			),
			"cloak" = /obj/item/clothing/cloak/half/rider/orange,
			"pants" = /obj/item/clothing/under/roguetown/trou/shadowpants,
			"mask" = /obj/item/alch/rosa, //SOVL
			"head" = /obj/item/clothing/head/roguetown/duelisthat/aristocrat,
			"belt" = /obj/item/storage/belt/rogue/leather/plaquesilver,
			"beltr" = /obj/item/flashlight/flare/torch/lantern,
			"id" = /obj/item/clothing/ring/gold,
			"cmode_music" = 'sound/music/frei_lancer.ogg',
			"languages" = list(/datum/language/etruscan), //Duh
			"backl" = /obj/item/storage/backpack/rogue/satchel/black,
		),
		"Naledi" = list( //100% Gender neutral fit, just like the warscholars and refugees
			"armor" = /obj/item/clothing/cloak/tabard/stabard/dungeon,
			"shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hierophant/civilian,
			"pants" = /obj/item/clothing/under/roguetown/skirt/black,
			"shoes" = /obj/item/clothing/shoes/roguetown/sandals,
			"head" = /obj/item/clothing/head/roguetown/roguehood/shalal/hijab/black,
			"belt" = /obj/item/storage/belt/rogue/leather/plaquegold/noble,
			"beltr" = /obj/item/flashlight/flare/torch/lantern,
			"wrists" = /obj/item/clothing/neck/roguetown/psicross/naledi,
			"neck" = /obj/item/clothing/neck/roguetown/psicross/g, //Not warded or anything, just raw psydonic status vs ring
			"cmode_music" = 'sound/music/warscholar.ogg',
			"id" = /obj/item/clothing/neck/roguetown/psicross/naledi, //you get the psybracelet too, sire.
			"languages" = list(/datum/language/celestial), //Yes
			"backl" = /obj/item/storage/backpack/rogue/satchel/black,
			"mask" = /obj/item/clothing/mask/rogue/lordmask/tarnished, //Be an Actual Naledian for the real deal.
		),
		"Kazengun" = list( //Semi-Placeholdery until we have proper noble clothing for Kazengun
			"masc" = list(
				"head" = /obj/item/clothing/head/roguetown/smokingcap,
				"armor" = /obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat,
				"gloves" = /obj/item/clothing/gloves/roguetown/rosa/seven,
			),
			"femme" = list(
				"head" = /obj/item/clothing/head/roguetown/rosa/six,
				"armor" = /obj/item/clothing/suit/roguetown/shirt/tunic/rosa/six,
				"gloves" = /obj/item/clothing/gloves/roguetown/rosa/six,
			),
			"shirt" = /obj/item/clothing/suit/roguetown/shirt/undershirt/eastshirt1,
			"pants" = /obj/item/clothing/under/roguetown/trou/leather/eastern,
			"shoes" = /obj/item/clothing/shoes/roguetown/rosa/seven,
			"belt" = /obj/item/storage/belt/rogue/leather/plaquesilver,
			"beltr" = /obj/item/flashlight/flare/torch/lantern,
			"id" = /obj/item/clothing/ring/gold,
			"cmode_music" = 'sound/music/combat_Kazengun_Runaway_Chariot.ogg',
			"languages" = list(/datum/language/kazengunese), //Duh
			"backl" = /obj/item/storage/backpack/rogue/satchel/black,
		),
		"Underdark" = list( //Matron vs halfcloak fits
			"masc" = list(
				"cloak" = /obj/item/clothing/cloak/half,
				"shoes" = /obj/item/clothing/shoes/roguetown/boots/nobleboot,
			),
			"femme" = list(
				"cloak" = /obj/item/clothing/cloak/matron, //SOVL NUKE
				"shoes" = /obj/item/clothing/shoes/roguetown/boots,
			),
			"shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson/shadowrobe, //Worse varient found in dungeons
			"pants" = /obj/item/clothing/under/roguetown/trou/shadowpants, //Unarmored varient
			"mask" = /obj/item/clothing/mask/rogue/shepherd/shadowmask/delf,
			"gloves" = /obj/item/clothing/gloves/roguetown/fingerless/shadowgloves, //Unarmored varient
			"backl" = /obj/item/storage/backpack/rogue/satchel/black,
			"belt" = /obj/item/storage/belt/rogue/leather/plaquegold/noble,
			"beltr" = /obj/item/flashlight/flare/torch/lantern,
			"id" = /obj/item/clothing/ring/gold,
			"cmode_music" = 'sound/music/combat_delf.ogg',
		),
	)
	//No Graggarite amulet because you'd get instantly ganked lol.
	var/static/list/aavnr_necks = list(
		/datum/patron/divine/ravox = /obj/item/clothing/neck/roguetown/psicross/ravox/bronze, //FOR GLORY AND HONOR!!
		/datum/patron/inhumen/graggar = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/gronn/generic, //its a tooth amulet, close enough.
		/datum/patron/old_god = /obj/item/clothing/neck/roguetown/psicross/reform, //GOD IS DEAD, YET I FOLLOW HIS WORD!!
	)
	//If you are in the gronnic pantheon, you get a lucky charm.
	var/static/list/gronn_necks = list(
		/datum/patron/inhumen/zizo = /obj/item/clothing/neck/roguetown/psicross/inhumen/gronn,
		/datum/patron/inhumen/graggar = /obj/item/clothing/neck/roguetown/psicross/inhumen/graggar/gronn,
		/datum/patron/inhumen/matthios = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/gronn,
		/datum/patron/inhumen/baotha = /obj/item/clothing/neck/roguetown/psicross/inhumen/baothagronn,
		/datum/patron/divine/abyssor = /obj/item/clothing/neck/roguetown/psicross/abyssor/gronn,
		/datum/patron/divine/dendor = /obj/item/clothing/neck/roguetown/psicross/dendor/gronn,
	)

/datum/class_choice/noble_style/get_options(mob/living/carbon/human/H)
	. = ..()
	if(!is_species(H, /datum/species/elf/dark) && !is_species(H, /datum/species/dullahan)) //Species Exclusive Options -> Drow Underdark House
		. -= "Underdark" //dullahan are only included for oversights/downstreams where they might be able to roll for this.

/datum/class_choice/noble_style/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	switch(option)
		if("Underdark")
			outfit.change_origin(H, /datum/virtue/origin/racial/underdark) //Yeah obviously
		if("Aavnr")
			outfit.neck = H.patron ? aavnr_necks[H.patron.type] : null //fallback is nothing, heretic
		if("Gronn")
			H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/warrior] //Barbaric nobles
			H.dna.species.soundpack_f = GLOB.voice_packs[/datum/voicepack/female/warrior]
			outfit.neck = H.patron ? gronn_necks[H.patron.type] : null //fallback is nothing, heretic
		if("Naledi")
			outfit.change_origin(H, /datum/virtue/origin/naledi) //so you get the mask pick + it just makes sense.

#define NOBLE_SABRE_DODGE "Decorated Sabre + Dodge Expert + 1 WIL"
#define NOBLE_SABRE_MAILLE "Decorated Sabre + Maille Training + 1 WIL"
#define NOBLE_RAPIER_DODGE "Decorated Rapier + Dodge Expert + 1 WIL"
#define NOBLE_RAPIER_MAILLE "Decorated Rapier + Maille Training + 1 WIL"
#define NOBLE_ARMING_MAILLE "Decorated Arming Sword + Maille Training + 1 WIL"
#define NOBLE_HUNTER "Bow + Hunting Skill/Masterful Hunter Trait + Boar Maps + 1 PER"
#define NOBLE_APPRAISER "Extra Coin + Expert Appraiser + Intellectual"
#define NOBLE_INBRED "Inbred Noble - +5 LCK + Stat 8 baseline + Crit Weakness + No Run + Maille Training"
#define NOBLE_SURVIVALIST "Survival Skills + Expert Hunter + Outdoorsman + Less Starting Coin + 1 PER"
#define NOBLE_SPY "Decorated Dagger + Thieves Jargon + Expert Climbing + Spy Skills & Traits + Deceiving Meakness + 1 PER"

/datum/class_choice/noble_proficiency
	name = "Proficiency"
	options = list(
		NOBLE_SABRE_DODGE = list( //Rich Battlemaster Lite (Without the Armor or Proper Training)
			"skills" = list(
				/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE, //Not a complete pushover
			),
			"stats" = list(STATKEY_WIL = 1),
			"traits" = list(TRAIT_DODGEEXPERT),
			"beltl" = /obj/item/rogueweapon/scabbard/sword/noble,
			"r_hand" = /obj/item/rogueweapon/sword/sabre/dec,
			"backpack_contents" = list(/obj/item/storage/belt/rogue/pouch/coins/rich = 1),
		),
		NOBLE_SABRE_MAILLE = list( //Rich Battlemaster Lite (Without the Armor or Proper Training)
			"skills" = list(
				/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE, //Not a complete pushover
			),
			"stats" = list(STATKEY_WIL = 1),
			"traits" = list(TRAIT_MEDIUMARMOR),
			"beltl" = /obj/item/rogueweapon/scabbard/sword/noble,
			"r_hand" = /obj/item/rogueweapon/sword/sabre/dec,
			"backpack_contents" = list(/obj/item/storage/belt/rogue/pouch/coins/rich = 1),
		),
		NOBLE_RAPIER_DODGE = list( //Rich Battlemaster Lite (Without the Armor or Proper Training)
			"skills" = list(
				/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE, //Not a complete pushover
			),
			"stats" = list(STATKEY_WIL = 1),
			"traits" = list(TRAIT_DODGEEXPERT),
			"beltl" = /obj/item/rogueweapon/scabbard/sword/noble,
			"r_hand" = /obj/item/rogueweapon/sword/rapier/dec,
			"backpack_contents" = list(/obj/item/storage/belt/rogue/pouch/coins/rich = 1),
		),
		NOBLE_RAPIER_MAILLE = list( //Rich Battlemaster Lite (Without the Armor or Proper Training)
			"skills" = list(
				/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE, //Not a complete pushover
			),
			"stats" = list(STATKEY_WIL = 1),
			"traits" = list(TRAIT_MEDIUMARMOR),
			"beltl" = /obj/item/rogueweapon/scabbard/sword/noble,
			"r_hand" = /obj/item/rogueweapon/sword/rapier/dec,
			"backpack_contents" = list(/obj/item/storage/belt/rogue/pouch/coins/rich = 1),
		),
		NOBLE_ARMING_MAILLE = list( //Rich Battlemaster Lite (Without the Armor or Proper Training)
			"skills" = list(
				/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE, //Not a complete pushover
			),
			"stats" = list(STATKEY_WIL = 1),
			"traits" = list(TRAIT_MEDIUMARMOR),
			"beltl" = /obj/item/rogueweapon/scabbard/sword/noble,
			"r_hand" = /obj/item/rogueweapon/sword/decorated,
			"backpack_contents" = list(/obj/item/storage/belt/rogue/pouch/coins/rich = 1),
		),
		NOBLE_HUNTER = list( //Huntmaster lite, a poacher or perhaps an offical hunter?
			"skills" = list(
				/datum/skill/combat/bows = SKILL_LEVEL_EXPERT,
				/datum/skill/labor/butchering = SKILL_LEVEL_APPRENTICE, //To make it worth it w/trait too
				/datum/skill/misc/hunting = SKILL_LEVEL_EXPERT,
			),
			"stats" = list(STATKEY_PER = 1),
			"traits" = list(TRAIT_MASTERFUL_HUNTER, TRAIT_EXPERT_HUNTER), //Unique starting prompt, you sort of did actually earn that
			"backr" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow,
			"beltl" = /obj/item/quiver/arrows,
			"backpack_contents" = list(/obj/item/hunting_map/boars = 1, /obj/item/storage/belt/rogue/pouch/coins/mid = 1),
		),
		NOBLE_APPRAISER = list( //RP route, sacrifices practical skills for massive utility + wealth
			"skills" = list(/datum/skill/misc/reading = SKILL_LEVEL_MASTER),
			"traits" = list(TRAIT_SEEPRICES, TRAIT_INTELLECTUAL),
			"backpack_contents" = list(/obj/item/storage/belt/rogue/pouch/coins/veryrich = 1, /obj/item/storage/belt/rogue/pouch/coins/rich = 1),
		),
		NOBLE_INBRED = list( //The Shitpost Option
			//Honestly, the fact you can even wear maile is fucking hilarious
			"traits" = list(TRAIT_NORUN, TRAIT_CRITICAL_WEAKNESS, TRAIT_GOODLOVER, TRAIT_MEDIUMARMOR), //HILARIOUS
			"stats" = list( //Effectively neutralise our job stats and set everything to 8 baseline
				STATKEY_WIL = -2,
				STATKEY_CON = -2,
				STATKEY_SPD = -1,
				STATKEY_STR = -3,
				STATKEY_PER = -4,
				STATKEY_INT = -4,
				STATKEY_LCK = 5, //Congratulations, you survived this long! Somehow. Here's our exclusion.
			),
			"backpack_contents" = list(/obj/item/storage/belt/rogue/pouch/coins/veryrich = 1), //Hilarious
		),
		NOBLE_SURVIVALIST = list( //Survival Skill Pack w/ outdoorsman on top
			"skills" = list(
				/datum/skill/labor/butchering = SKILL_LEVEL_APPRENTICE,
				/datum/skill/labor/fishing = SKILL_LEVEL_APPRENTICE,
				/datum/skill/craft/tanning = SKILL_LEVEL_APPRENTICE,
				/datum/skill/craft/cooking = SKILL_LEVEL_APPRENTICE,
				/datum/skill/misc/hunting = SKILL_LEVEL_APPRENTICE,
				/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
				/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
			),
			"stats" = list(STATKEY_PER = 1),
			"traits" = list(TRAIT_OUTDOORSMAN, TRAIT_EXPERT_HUNTER, TRAIT_SURVIVAL_EXPERT),
			"backpack_contents" = list(/obj/item/storage/belt/rogue/pouch/coins/poor = 1),
			//Impoverished noble sort of, you get a much less (I am a very rich guy) prompt and more of a despite it all, you're still here one.
		),
		NOBLE_SPY = list( //A noble spy perhaps? Or a high-ranking smuggler
			"skills" = list(
				/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
			),
			//No lockpicking, go thief for that. You're geared to cause problems, be it for or against the court.
			"stats" = list(STATKEY_PER = 1),
			"traits" = list(TRAIT_KEENEARS, TRAIT_CICERONE),
			//No darkvision, you're not /amazing/ at this vs a proper specialist
			"languages" = list(/datum/language/thievescant),
			"beltl" = /obj/item/rogueweapon/scabbard/sheath/noble,
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/decorated,
			"backpack_contents" = list(/obj/item/storage/belt/rogue/pouch/coins/rich = 1),
		),
	)

/datum/class_choice/noble_proficiency/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	switch(option)
		if(NOBLE_HUNTER)
			to_chat(H, span_warning("You are a traveling noble visiting foreign lands for a great hunter. With wealth, come the poor, ready to pilfer you of your hard-earned coin, so tread lightly unless you want to meet a grisly end."))
		if(NOBLE_APPRAISER)
			to_chat(H, span_warning("You are a traveling noble visiting foreign lands. With great wealth, come the poor and the greedy, ready to pilfer you of your hard-earned (inherited) coin, so tread lightly, trust few unless you want to meet a grisly end."))
		if(NOBLE_INBRED)
			to_chat(H, span_warning("You are a traveling noble visiting foreign lands. Despite all of the attempts of your family to off you, you've managed to make it this far somehow. Yet tread lightly, unless you want to meet a grisly end separated from your hard-earned (inherited) riches"))
		if(NOBLE_SURVIVALIST)
			to_chat(H, span_warning("You are a traveling noble visiting foreign lands. Despite tymes costing most of your coin, you've kept the clothes on your back and picked up a few skills along the way, yet you still know to tread lightly unless you want to meet a grisly end."))
		if(NOBLE_SPY)
			ADD_TRAIT(H, TRAIT_DECEIVING_MEEKNESS, TRAIT_VIRTUE)
			add_verb(H, list(
				/mob/living/carbon/human/proc/toggle_descriptors,
				/mob/living/carbon/human/proc/emote_ffsalute,
				/mob/living/carbon/human/proc/toggle_guarded,
			))
			to_chat(H, span_warning("You are a traveling noble visiting foreign lands. Perhaps sent as a spy, a liaison, a part of a smuggling network or perhaps simply a hand to some small-time court, tread lightly however as your skills in espionage never covered escape, lest you meet a grisly end."))
		else
			to_chat(H, span_warning("You are a traveling noble visiting foreign lands. With wealth, come the poor, ready to pilfer you of your hard-earned (inherited) coin, so tread lightly unless you want to meet a grisly end."))

/datum/class_choice/noble_crown
	name = "Crown"
	slot = "head"
	requires = list("Proficiency" = NOBLE_APPRAISER)
	options = list(
		"Consort's Crown" = /obj/item/clothing/head/roguetown/nyle/consortcrown,
		"Circlet" = /obj/item/clothing/head/roguetown/circlet,
		"Jade Circlet" = /obj/item/clothing/head/roguetown/circlet/carvedgem/jade,
		"Amber Circlet" = /obj/item/clothing/head/roguetown/circlet/carvedgem/amber,
		"Shell Circlet" = /obj/item/clothing/head/roguetown/circlet/carvedgem/shell,
		"Rosestone Circlet" = /obj/item/clothing/head/roguetown/circlet/carvedgem/rose,
		"Cerulite Circlet" = /obj/item/clothing/head/roguetown/circlet/carvedgem/turq,
		"Onyxa Circlet" = /obj/item/clothing/head/roguetown/circlet/carvedgem/onyxa,
		"Heartstone Circlet" = /obj/item/clothing/head/roguetown/circlet/carvedgem/coral,
		"Opal Circlet" = /obj/item/clothing/head/roguetown/circlet/carvedgem/opal,
		"Hennin" = /obj/item/clothing/head/roguetown/hennin,
		"None",
	)

#undef NOBLE_SABRE_DODGE
#undef NOBLE_SABRE_MAILLE
#undef NOBLE_RAPIER_DODGE
#undef NOBLE_RAPIER_MAILLE
#undef NOBLE_ARMING_MAILLE
#undef NOBLE_HUNTER
#undef NOBLE_APPRAISER
#undef NOBLE_INBRED
#undef NOBLE_SURVIVALIST
#undef NOBLE_SPY

/datum/advclass/noble/knighte
	name = "Knight Errant"
	tutorial = "You are a knight from a distant land, a scion of a noble house visiting Azuria for one reason or another."
	outfit = /datum/outfit/job/roguetown/adventurer/knighte
	traits_applied = list(TRAIT_NOBLE, TRAIT_HEAVYARMOR, TRAIT_STEELHEARTED)
	noble_rank = NOBLE_RANK_GENTRY
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_CON = 1,
		STATKEY_WIL = 1,
		STATKEY_INT = 1,
	)
	subclass_skills = list(
		/datum/skill/misc/riding = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/shields = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/hunting = SKILL_LEVEL_NOVICE,
	)
	subclass_virtues = list(
		/datum/virtue/utility/riding
	)
	subclass_choices = list(
		/datum/class_choice/knighte_helm,
		/datum/class_choice/knighte_armor,
		/datum/class_choice/knighte_weapon,
	)

/datum/outfit/job/roguetown/adventurer/knighte/pre_equip(mob/living/carbon/human/H)
	..()
	if(H.mind)
		to_chat(H, span_warning("You are a knight from a distant land, a scion of a noble house visiting Azuria for one reason or another."))
	gloves = /obj/item/clothing/gloves/roguetown/chain
	pants = /obj/item/clothing/under/roguetown/chainlegs
	cloak = /obj/item/clothing/cloak/tabard/stabard
	neck = /obj/item/clothing/neck/roguetown/bevor
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/steel/tasset
	backl = /obj/item/storage/backpack/rogue/satchel
	beltl = /obj/item/flashlight/flare/torch/lantern
	backpack_contents = list(
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		)
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/knight]
	H.set_blindness(0)

/datum/class_choice/knighte_helm
	name = "Helm"
	slot = "head"
	options = list(
		"Pigface Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface,
		"Steel Savoyard" = /obj/item/clothing/head/roguetown/helmet/heavy/guard,
		"Barred Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/sheriff,
		"Bucket Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket,
		"Sugarloaf Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket/crusader,
		"Knight's Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight,
		"Knight's Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/old,
		"Knight's Greatplumed Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/greatplume,
		"Visored Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet/visored,
		"Snouted Visored Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet/visored/snouted,
		"Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet,
		"Snouted Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/snouted,
		"Hounskull Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull,
		"Klappvisier Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/etruscan,
		"Slitted Kettle" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/skettle,
		"Visored Barbute" = /obj/item/clothing/head/roguetown/helmet/heavy/barbute/visor,
		"Great Barbute" = /obj/item/clothing/head/roguetown/helmet/heavy/barbute/great,
		"Snouted Burgonet" = /obj/item/clothing/head/roguetown/helmet/heavy/burgonet,
		"Volfskulle Bascinet" = /obj/item/clothing/head/roguetown/helmet/heavy/volfplate,
		"Roundface Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/roundface,
		"Snouted Roundface Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/roundface/snouted,
		"None",
	)

/datum/class_choice/knighte_armor
	name = "Armor"
	slot = "armor"
	options = list(
		"Brigandine" = /obj/item/clothing/suit/roguetown/armor/brigandine,
		"Coat of Plates" = /obj/item/clothing/suit/roguetown/armor/brigandine/heavy,
		"Steel Cuirass" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass,
	)

/datum/class_choice/knighte_weapon
	name = "Weapon"
	options = list(
		"Longsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/rogueweapon/sword/long,
			"r_hand" = /obj/item/rogueweapon/scabbard/sword/noble,
		),
		"Arming Sword + Shield" = list(
			"skills" = list(
				/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
			),
			"beltr" = /obj/item/rogueweapon/sword,
			"r_hand" = /obj/item/rogueweapon/scabbard/sword/noble,
			"backr" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Mace + Shield" = list(
			"skills" = list(
				/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
			),
			"beltr" = /obj/item/rogueweapon/mace,
			"backr" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Flail + Shield" = list(
			"skills" = list(
				/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
			),
			"beltr" = /obj/item/rogueweapon/flail,
			"backr" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Lance + Shield" = list(
			"skills" = list(
				/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
			),
			"r_hand" = /obj/item/rogueweapon/spear/lance,
			"backr" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Billhook" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/spear/billhook,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Battle Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/stoneaxe/battle,
		),
		"Greataxe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/greataxe,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Greatflail" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/flail/peasantwarflail/iron,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)

/datum/advclass/noble/squire
	name = "Squire Errant"
	tutorial = "You are a squire who has traveled far in search of a master to train you and a lord to knight you."
	outfit = /datum/outfit/job/roguetown/adventurer/squire
	traits_applied = list(TRAIT_SQUIRE_REPAIR)
	subclass_stats = list(
		STATKEY_INT = 2,
		STATKEY_STR = 1,
		STATKEY_PER = 1,
		STATKEY_SPD = 1,
	)
	subclass_skills = list(	//Push come to shove, they can always rely on knives and swords.
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/bows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/crossbows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/slings = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/riding = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/butchering = SKILL_LEVEL_APPRENTICE,
	)
	extra_context = "Chooses between Light Armor (Dodge Expert) and Medium Armor."
	subclass_choices = list(
		/datum/class_choice/squire_armor,
		/datum/class_choice/squire_weapon,
		/datum/class_choice/squire_helm,
	)

/datum/outfit/job/roguetown/adventurer/squire/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You are a squire who has traveled far in search of a master to train you and a lord to knight you."))
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	cloak = /obj/item/clothing/cloak/tabard/stabard
	neck = /obj/item/clothing/neck/roguetown/coif/padded
	shoes = /obj/item/clothing/shoes/roguetown/boots
	belt = /obj/item/storage/belt/rogue/leather
	backr = /obj/item/storage/backpack/rogue/satchel
	beltl = /obj/item/flashlight/flare/torch/lantern
	backpack_contents = list(		//no money, go find a master!
		/obj/item/rogueweapon/hammer/iron = 1,
		/obj/item/repair_kit/metal = 1,
		/obj/item/repair_kit = 1,
		/obj/item/armor_brush = 1,
		/obj/item/polishing_cream = 1,
		/obj/item/rogueweapon/huntingknife/idagger = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
	)
	H.set_blindness(0)

/datum/class_choice/squire_armor
	name = "Armor"
	options = list(
		"Light Armor" = list(	//For the ones who like Speed
			"shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson,
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather/heavy,
			"pants" = /obj/item/clothing/under/roguetown/trou/leather,
			"gloves" = /obj/item/clothing/gloves/roguetown/angle,
			"traits" = list(TRAIT_DODGEEXPERT),
		),
		"Medium Armor" = list(	//Arguably a 'weaker' armor start, but better mix and matching later on
			"shirt" = /obj/item/clothing/suit/roguetown/shirt/tunic,
			"armor" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron,
			"pants" = /obj/item/clothing/under/roguetown/trou/leather,
			"gloves" = /obj/item/clothing/gloves/roguetown/angle,
			"traits" = list(TRAIT_MEDIUMARMOR),
		),
	)

/datum/class_choice/squire_weapon
	name = "Weapon"
	options = list(
		"Spear" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/spear,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Shortsword & Shield" = list(
			"r_hand" = /obj/item/rogueweapon/sword/short/iron,
			"backl" = /obj/item/rogueweapon/shield/tower,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Arming Sword" = list(
			"r_hand" = /obj/item/rogueweapon/sword/iron,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Mace & Shield" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/mace,
			"backl" = /obj/item/rogueweapon/shield/tower,
		),
		"Axe & Shield" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/stoneaxe/woodcut,
			"backl" = /obj/item/rogueweapon/shield/tower,
		),
		"Flail & Shield" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/flail,
			"backl" = /obj/item/rogueweapon/shield/tower,
		),
		"Messer & Shield" = list(
			"r_hand" = /obj/item/rogueweapon/sword/short/messer,
			"backl" = /obj/item/rogueweapon/shield/tower,
		),
		"Bow & Quiver" = list(
			"skills" = list(/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow,
			"backl" = /obj/item/quiver/arrows,
		),
		"Crossbow & Quiver" = list(
			"skills" = list(/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow,
			"backl" = /obj/item/quiver/bolt/standard,
		),
		"Sling & Iron Balls" = list(
			"skills" = list(/datum/skill/combat/slings = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/sling,
			"beltr" = /obj/item/quiver/sling/iron,
		),
	)

/datum/class_choice/squire_helm
	name = "Helm"
	slot = "head"
	options = list(
		"Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet/iron,
		"Kettle Helmet" = /obj/item/clothing/head/roguetown/helmet/kettle/iron,
		"Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/iron,
		"Chain Coif" = /obj/item/clothing/neck/roguetown/chaincoif/iron,
		"None",
	)
