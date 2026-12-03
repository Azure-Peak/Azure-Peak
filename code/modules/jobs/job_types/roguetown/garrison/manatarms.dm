/datum/job/roguetown/manorguard
	title = "Man at Arms"
	flag = MANATARMS
	department_flag = GARRISON
	faction = "Station"
	total_positions = 5
	spawn_positions = 5 //Not getting filled either way

	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_DESPISED)
	allowed_ages = list(AGE_ADULT, AGE_MIDDLEAGED)
	job_traits = list(TRAIT_GUARDSMAN, TRAIT_STEELHEARTED)
	tutorial = "Having proven yourself loyal and capable, you are entrusted to defend the town and enforce its laws. \
				Trained regularly in combat and siege warfare, you deal with threats - both within and without. \
				Obey your Sergeant-at-Arms, the Marshal, and the Crown. Show the nobles and knights your respect, so that you may earn it in turn. Not as a commoner, but as a soldier.."
	display_order = JDO_GUARD
	whitelist_req = TRUE

	outfit = /datum/outfit/job/roguetown/manorguard
	advclass_cat_rolls = list(CTAG_MENATARMS = 20)

	give_bank_account = TRUE
	min_pq = 3
	max_pq = null
	round_contrib_points = 2

	cmode_music = 'sound/music/combat_ManAtArms.ogg'
	job_subclasses = list(
		/datum/advclass/manorguard/footsman,
		/datum/advclass/manorguard/skirmisher,
		/datum/advclass/manorguard/cavalry,
		/datum/advclass/manorguard/bailiff,
		/datum/advclass/manorguard/standard_bearer
	)

/datum/outfit/job/roguetown/manorguard
	job_bitflag = BITFLAG_GARRISON

/datum/outfit/job/roguetown/manorguard
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	saiga_shoes = /obj/item/clothing/shoes/roguetown/horseshoes
	belt = /obj/item/storage/belt/rogue/leather
	backr = /obj/item/storage/backpack/rogue/satchel
	id = /obj/item/scomstone/bad/garrison

/datum/class_choice/manatarms_armor
	name = "Armor"
	options = list(
		"Light Brigandine Set" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/brigandine/light/retinue,
			"shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson,
			"wrists" = /obj/item/clothing/wrists/roguetown/bracers/brigandine,
			"pants" = /obj/item/clothing/under/roguetown/brigandinelegs,
		),
		"Maille Set" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/plate/scale,
			"shirt" = /obj/item/clothing/suit/roguetown/armor/chainmail/iron,
			"wrists" = /obj/item/clothing/wrists/roguetown/bracers,
			"pants" = /obj/item/clothing/under/roguetown/chainlegs,
		),
	)

/datum/class_choice/manatarms_helm
	name = "Helm"
	slot = "head"
	options = list(
		"Simple Helmet" = /obj/item/clothing/head/roguetown/helmet,
		"Kettle Helmet" = /obj/item/clothing/head/roguetown/helmet/kettle,
		"Bascinet Helmet" = /obj/item/clothing/head/roguetown/helmet/bascinet,
		"Sallet Helmet" = /obj/item/clothing/head/roguetown/helmet/sallet,
		"Winged Helmet" = /obj/item/clothing/head/roguetown/helmet/winged,
		"Skull Cap" = /obj/item/clothing/head/roguetown/helmet/skullcap,
		"None",
	)

/datum/class_choice/manatarms_helm/skirmisher
	requires = list("Armor" = "Brigandine Armor")

/datum/class_choice/garrison_cloak/manatarms
	owner_label = "man-at-arms"
	options = list(
		"Jupon" = /obj/item/clothing/cloak/tabard/stabard/surcoat/guard,
		"Surcoat" = /obj/item/clothing/cloak/tabard/stabard/guard,
		"Hood" = /obj/item/clothing/cloak/tabard/stabard/guardhood,
	)

// Melee goon
/datum/advclass/manorguard/footsman
	name = "Footman"
	tutorial = "You are a professional soldier of the realm, specializing in melee warfare. Stalwart and hardy, your body can both withstand and dish out powerful strikes.."
	outfit = /datum/outfit/job/roguetown/manorguard/footsman

	category_tags = list(CTAG_MENATARMS)
	traits_applied = list(TRAIT_MEDIUMARMOR)
	subclass_stats = list(
		STATKEY_STR = 2,// seems kinda lame but remember guardsman bonus!!
		STATKEY_INT = 1,
		STATKEY_CON = 3, //Like other footman classes their main thing is constitution more so than anything else
		STATKEY_WIL = 1
	)
	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/slings = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/tracking = SKILL_LEVEL_NOVICE,
	)
	subclass_choices = list(
		/datum/class_choice/manatarms_footman_weapon,
		/datum/class_choice/manatarms_armor,
		/datum/class_choice/manatarms_helm,
		/datum/class_choice/garrison_cloak/manatarms,
	)

/datum/outfit/job/roguetown/manorguard/footsman/pre_equip(mob/living/carbon/human/H)
	..()
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	neck = /obj/item/clothing/neck/roguetown/gorget
	gloves = /obj/item/clothing/gloves/roguetown/plate/iron
	beltl = /obj/item/rogueweapon/mace/cudgel

	H.set_blindness(0)
	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/rope/chain = 1,
		/obj/item/storage/keyring/manatarms = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/reagent_containers/glass/bottle/rogue/healthpot = 1,
		)
	add_verb(H, /mob/proc/haltyell)
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_LOWER_MIDDLE_CLASS, H)

/datum/class_choice/manatarms_footman_weapon
	name = "Weapon"
	options = list(
		"Warhammer & Shield" = list(
			"beltr" = /obj/item/rogueweapon/mace/warhammer,
			"backl" = /obj/item/rogueweapon/shield/iron,
		),
		"Axe & Shield" = list(
			"beltr" = /obj/item/rogueweapon/stoneaxe/woodcut/steel,
			"backl" = /obj/item/rogueweapon/shield/iron,
		),
		"Sword & Shield" = list(
			"l_hand" = /obj/item/rogueweapon/sword,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"backl" = /obj/item/rogueweapon/shield/iron,
		),
		"Halberd & Sword" = list(
			"l_hand" = /obj/item/rogueweapon/sword,
			"r_hand" = /obj/item/rogueweapon/halberd,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Greataxe & Sword" = list(
			"l_hand" = /obj/item/rogueweapon/sword,
			"r_hand" = /obj/item/rogueweapon/greataxe,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
	)

// Ranged weapons and daggers on the side - lighter armor, but fleet!
/datum/advclass/manorguard/skirmisher
	name = "Skirmisher"
	tutorial = "You are a professional soldier of the realm, specializing in ranged implements. You sport a keen eye, looking for your enemies weaknesses."
	outfit = /datum/outfit/job/roguetown/manorguard/skirmisher

	category_tags = list(CTAG_MENATARMS)
	//Garrison ranged/speed class. Time to go wild
	subclass_stats = list(
		STATKEY_STR = 1, //Xbow
		STATKEY_SPD = 2,// seems kinda lame but remember guardsman bonus!!
		STATKEY_PER = 2,
		STATKEY_WIL = 1
	)
	subclass_skills = list(
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,		// Still can have a cudgel.
		/datum/skill/combat/crossbows = SKILL_LEVEL_MASTER,		//Only effects draw and reload time.
		/datum/skill/combat/bows = SKILL_LEVEL_MASTER,			//Only effects draw times.
		/datum/skill/combat/slings = SKILL_LEVEL_MASTER,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT, // A little better; run fast, weak boy.
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/tracking = SKILL_LEVEL_APPRENTICE,
	)
	extra_context = "Chooses between Light Armor (Dodge Expert) & Medium Armor."
	subclass_choices = list(
		/datum/class_choice/manatarms_skirmisher_weapon,
		/datum/class_choice/manatarms_skirmisher_armor,
		/datum/class_choice/manatarms_skirmisher_sidearm,
		/datum/class_choice/manatarms_helm/skirmisher,
		/datum/class_choice/garrison_cloak/manatarms,
	)

/datum/outfit/job/roguetown/manorguard/skirmisher/pre_equip(mob/living/carbon/human/H)
	..()
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather

	H.set_blindness(0)
	backpack_contents = list(
		/obj/item/rope/chain = 1,
		/obj/item/storage/keyring/manatarms = 1,
		/obj/item/reagent_containers/glass/bottle/rogue/healthpot = 1,
		)
	add_verb(H, /mob/proc/haltyell)

	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_LOWER_MIDDLE_CLASS, H)

/datum/class_choice/manatarms_skirmisher_weapon
	name = "Weapon"
	options = list(
		"Crossbow" = list(
			"beltr" = /obj/item/quiver/bolt/standard,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow,
		),
		"Bow" = list(
			"beltr" = /obj/item/quiver/arrows,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/watchman,
		),
		"Sling" = list(
			"beltr" = /obj/item/quiver/sling/iron,
			"l_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/sling,
		),
	)

/datum/class_choice/manatarms_skirmisher_armor
	name = "Armor"
	options = list(
		"Leather Armor" = list( //OG more or less RT guardsman archer
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT),
			"traits" = list(TRAIT_DODGEEXPERT),
			"head" = /obj/item/clothing/head/roguetown/roguehood/studded/retinue,
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather/heavy,
			"wrists" = /obj/item/clothing/wrists/roguetown/bracers,
			"pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants,
			"beltl" = /obj/item/rogueweapon/scabbard/sheath,
		),
		"Brigandine Armor" = list( //New MAA skirmisher
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"traits" = list(TRAIT_MEDIUMARMOR),
			"armor" = /obj/item/clothing/suit/roguetown/armor/brigandine/light/retinue,
			"wrists" = /obj/item/clothing/wrists/roguetown/bracers/brigandine,
			"pants" = /obj/item/clothing/under/roguetown/brigandinelegs,
			"beltl" = /obj/item/rogueweapon/scabbard,
			"r_hand" = /obj/item/rogueweapon/sword/short,
		),
	)

/datum/class_choice/manatarms_skirmisher_sidearm
	name = "Sidearm"
	slot = "r_hand"
	requires = list("Armor" = "Leather Armor")
	options = list(
		"Dagger" = /obj/item/rogueweapon/huntingknife/idagger/steel/special,
		"Messer" = /obj/item/rogueweapon/huntingknife/combat/messser,
	)


/datum/advclass/manorguard/cavalry
	name = "Cavalryman"
	tutorial = "You are a professional soldier of the realm, specializing in the steady beat of hoof falls. Lighter and more expendable then the knights, you charge with lance in hand."
	outfit = /datum/outfit/job/roguetown/manorguard/cavalry
	subclass_stashed_items = list("Ducal Caparison" = /obj/item/caparison/azure)
	extra_context = "This subclass receives Azurean Caparison in its stash."

	category_tags = list(CTAG_MENATARMS)
	traits_applied = list(TRAIT_MEDIUMARMOR)
	maximum_possible_slots = 2 //We don't want a horde of these as well there ARE only 2 stables at barracks
	//Garrison mounted class; charge and charge often.
	subclass_stats = list(
		STATKEY_CON = 2,// seems kinda lame but remember guardsman bonus!!
		STATKEY_WIL = 2,// Your name is speed, and speed is running.
		STATKEY_STR = 1,
		STATKEY_INT = 1, // No strength to account for the nominally better weapons. We'll see.
		STATKEY_PER = 2 //Trackers
	)
	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,		// Still have a cudgel.
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,	//Not case anymore so let's put them on par with Bailiff.
		/datum/skill/combat/crossbows = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/riding = SKILL_LEVEL_JOURNEYMAN,		// Like the other horselords.
		/datum/skill/misc/tracking = SKILL_LEVEL_JOURNEYMAN,	//Best tracker. Might as well give it something to stick-out utility wise.
	)
	subclass_virtues = list(
		/datum/virtue/utility/riding
	)
	subclass_choices = list(
		/datum/class_choice/manatarms_cavalry_weapon,
		/datum/class_choice/manatarms_helm,
		/datum/class_choice/garrison_cloak/manatarms,
	)

/datum/outfit/job/roguetown/manorguard/cavalry/pre_equip(mob/living/carbon/human/H)
	..()
	neck = /obj/item/clothing/neck/roguetown/gorget
	armor = /obj/item/clothing/suit/roguetown/armor/plate/scale
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/iron
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	gloves = /obj/item/clothing/gloves/roguetown/chain
	pants = /obj/item/clothing/under/roguetown/chainlegs
	beltl = /obj/item/rogueweapon/mace/cudgel

	H.set_blindness(0)
	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/rope/chain = 1,
		/obj/item/storage/keyring/manatarms = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/reagent_containers/glass/bottle/rogue/healthpot = 1
		)
	add_verb(H, /mob/proc/haltyell)

	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_LOWER_MIDDLE_CLASS, H)

/datum/class_choice/manatarms_cavalry_weapon
	name = "Weapon"
	options = list(
		"Sabre & Crossbow" = list(
			"l_hand" = /obj/item/rogueweapon/sword/sabre,
			"r_hand" = /obj/item/rogueweapon/scabbard/sword,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow,
			"beltr" = /obj/item/quiver/bolt/standard,
		),
		"Flail & Shield" = list(
			"beltr" = /obj/item/rogueweapon/flail/sflail,
			"backl" = /obj/item/rogueweapon/shield/tower,
		),
		"Lucerne & Whip" = list(
			"r_hand" = /obj/item/rogueweapon/eaglebeak/lucerne,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
			"beltr" = /obj/item/rogueweapon/whip,
		),
	)

// Unarmed goon - Dungeoneer replacement
/datum/advclass/manorguard/bailiff
	name = "Bailiff"
	tutorial = "Once, you held the tasking of an executioner; yet the dungeons have grown quiet, and the nooses limply sway in the breeze. Now, you serve a lesser office in the Lord's name - as a master of the fist-and-flail."
	outfit = /datum/outfit/job/roguetown/manorguard/bailiff
	maximum_possible_slots = 1 //Had one dungeoneer before, this is how many we get to keep still.
	subclass_choices = list(
		/datum/class_choice/garrison_cloak/manatarms,
	)

	category_tags = list(CTAG_MENATARMS)
	traits_applied = list(TRAIT_CIVILIZEDBARBARIAN, TRAIT_BLOOD_RESISTANCE, TRAIT_NOPAINSTUN)//This is surely going to be funny
	subclass_stats = list(
		STATKEY_STR = 3,
		STATKEY_CON = 2,
		STATKEY_WIL = 2,
		STATKEY_INT = -1//Old dungeoneer statspread more or less
	)
	subclass_skills = list(
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,//Primary way they are meant to dispose of ppl
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT, //hilarious
		/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/slings = SKILL_LEVEL_JOURNEYMAN,//Funny
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_JOURNEYMAN,//Enough for majority of surgeries without grinding.
		/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/sewing = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/traps = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,//Since they are MAA now I guess
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/tracking = SKILL_LEVEL_APPRENTICE
	)

/datum/outfit/job/roguetown/manorguard/bailiff/pre_equip(mob/living/carbon/human/H)
	..()

	head = /obj/item/clothing/head/roguetown/helmet/sallet/visored/iron
	neck = /obj/item/clothing/neck/roguetown/bevor/iron
	mask = /obj/item/clothing/mask/rogue/ragmask/black
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light/retinue
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	wrists = /obj/item/clothing/wrists/roguetown/bracers/cloth/monk
	gloves = /obj/item/clothing/gloves/roguetown/bandages/weighted
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	beltl = /obj/item/rogueweapon/flail
	beltr = /obj/item/rogueweapon/whip/antique
	backl = /obj/item/rogueweapon/shield/iron

	H.adjust_blindness(-3)
	if(H.mind)
		H.set_blindness(0)
	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/rope/chain = 1,
		/obj/item/storage/keyring/manatarms = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/reagent_containers/glass/bottle/rogue/healthpot = 1
		)
	add_verb(H, /mob/proc/haltyell)

	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_LOWER_MIDDLE_CLASS, H)

// Carries the ducal standard.
// When carrying it, they're granted a few unique traits;
// +fortune, +perception, mood spell
/datum/advclass/manorguard/standard_bearer
	name = "Standard Bearer"
	tutorial = "You are one of the Man at Arms entrusted with the keep's standard when you sally out into battle. \
	Your fellow soldiers know to rally around you, should you keep it safe."
	outfit = /datum/outfit/job/roguetown/manorguard/standard_bearer
	category_tags = list(CTAG_MENATARMS)
	traits_applied = list(TRAIT_STANDARD_BEARER, TRAIT_MEDIUMARMOR)
	subclass_stats = list(
		STATKEY_STR = 2, // Wielding the banner gives +3 fortune and +2 Perception, as seen in special.dm
		STATKEY_CON = 3,
		STATKEY_WIL = 2 // Flag must never fall.
	)
	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT, // SWING THAT THING.
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN, // On par with Footman, but journeyman.
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT, // Although they still have a cudgel for cop duties.
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/slings = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/tracking = SKILL_LEVEL_NOVICE,
	)
	maximum_possible_slots = 1 // Haha... no... unless...?
	subclass_choices = list(
		/datum/class_choice/manatarms_armor,
		/datum/class_choice/manatarms_helm,
		/datum/class_choice/garrison_cloak/manatarms,
	)

/datum/outfit/job/roguetown/manorguard/standard_bearer/pre_equip(mob/living/carbon/human/H)
	..()
	neck = /obj/item/clothing/neck/roguetown/gorget
	gloves = /obj/item/clothing/gloves/roguetown/chain/iron
	r_hand = /obj/item/rogueweapon/spear/keep_standard
	beltl = /obj/item/rogueweapon/mace/cudgel
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/rope/chain = 1,
		/obj/item/storage/keyring/manatarms = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/reagent_containers/glass/bottle/rogue/healthpot = 1,
	)
	add_verb(H, /mob/proc/haltyell)

	H.set_blindness(0)
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_LOWER_MIDDLE_CLASS, H) // It'd be soulful to give them a level up, but that's sergeant's already.

// These are really hacky, but it works.
// One proc to moodbuff.
/mob/proc/standard_position()
	set name = "PLANT"
	set category = "Standard"
	emote("standard_position", intentional = TRUE)
	stamina_add(rand(15, 35))

/datum/emote/living/standard_position
	key = "standard_position"
	message = "plants the standard!"
	emote_type = EMOTE_VISIBLE
	show_runechat = TRUE

/datum/emote/living/standard_position/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(do_after(user, 6 SECONDS)) // SCORE SOME GOALS!!!
		playsound(user.loc, 'sound/combat/shieldraise.ogg', 100, FALSE, -1)
		if(.)
			for(var/mob/living/carbon/human/L in viewers(7, user))
				if(HAS_TRAIT(L, TRAIT_GUARDSMAN))
					to_chat(L, span_monkeyhive("The standard calls out to me!"))
					L.add_stress(/datum/stressevent/keep_standard_lesser)

//Another to call out.
/mob/proc/standard_rally()
	set name = "RALLY"
	set category = "Standard"
	emote("standard_rally", intentional = TRUE)
	stamina_add(rand(15, 35))

/datum/emote/living/standard_rally
	key = "standard_rally"
	message = "activates the standard's rallying cry!"
	emote_type = EMOTE_VISIBLE
	show_runechat = TRUE

/datum/emote/living/standard_rally/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(do_after(user, 8 SECONDS)) // COME ON!!!
		playsound(user.loc, 'sound/combat/shieldraise.ogg', 100, FALSE, -1)
		if(.)
			// gives them a rallying message, but doesn't reveal a location. gives antags some leeway
			var/input_text = "<big><span style='color: [CLOTHING_WOAD_BLUE]'>THE DUCAL STANDARD CALLS FOR ALL GUARDSMEN TO RALLY AT [uppertext(get_area_name(user))]!</span></big>" // non-specific rallying call
			for(var/obj/item/scomstone/bad/garrison/S in SSroguemachine.scomm_machines)
				S.repeat_message(input_text, src, CLOTHING_WOAD_BLUE)
			for(var/obj/item/scomstone/garrison/S in SSroguemachine.scomm_machines)
				S.repeat_message(input_text, src, CLOTHING_WOAD_BLUE)
			for(var/obj/structure/roguemachine/scomm/S in SSroguemachine.scomm_machines)
				if(S.garrisonline)
					S.repeat_message(input_text, src, CLOTHING_WOAD_BLUE)
			SSroguemachine.crown?.repeat_message(input_text, src, CLOTHING_WOAD_BLUE)
