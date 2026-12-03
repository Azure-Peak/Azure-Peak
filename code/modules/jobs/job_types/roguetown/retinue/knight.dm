/datum/job/roguetown/knight
	title = "Knight" //Back to proper knights.
	flag = KNIGHT
	department_flag = RETINUE
	faction = "Station"
	total_positions = 4
	spawn_positions = 4
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED)
	allowed_sexes = list(MALE, FEMALE)
	allowed_ages = list(AGE_ADULT, AGE_MIDDLEAGED, AGE_OLD)
	tutorial = "Having proven yourself both loyal and capable, you have been knighted to serve the realm as the royal family's sentry. \
				You listen to your Liege and the Marshal, defending your Lord and realm - the last beacon of chivalry in these dark times."
	display_order = JDO_KNIGHT
	whitelist_req = TRUE
	outfit = /datum/outfit/job/roguetown/knight
	advclass_cat_rolls = list(CTAG_ROYALGUARD = 20)
	job_traits = list(TRAIT_NOBLE, TRAIT_STEELHEARTED, TRAIT_GUARDSMAN, TRAIT_EXPERT_HUNTER)
	give_bank_account = TRUE
	noble_rank = NOBLE_RANK_GENTRY
	min_pq = 8
	max_pq = null
	round_contrib_points = 2

	cmode_music = 'sound/music/combat_knight.ogg'

	job_subclasses = list(
		/datum/advclass/knight/heavy,
		/datum/advclass/knight/footknight,
		/datum/advclass/knight/mountedknight,
		/datum/advclass/knight/irregularknight,
		/datum/advclass/knight/knightchampion
		)

/datum/outfit/job/roguetown/knight
	job_bitflag = BITFLAG_GARRISON

/datum/job/roguetown/knight/after_spawn(mob/living/L, mob/M, latejoin = TRUE)
	..()
	if(ishuman(L))
		var/mob/living/carbon/human/H = L
		var/prev_real_name = H.real_name
		var/prev_name = H.name
		var/honorary = "Ser"
		if(H.titles_pref == TITLES_F)
			honorary = "Dame"
		// check if they already have it to avoid stacking titles
		if(findtextEx(H.real_name, "[honorary] ") == 0)
			H.real_name = "[honorary] [prev_real_name]"
			H.name = "[honorary] [prev_name]"

		for(var/X in peopleknowme)
			for(var/datum/mind/MF in get_minds(X))
				if(MF.known_people)
					MF.known_people -= prev_real_name
					H.mind.person_knows_me(MF)

/datum/outfit/job/roguetown/knight
	neck = /obj/item/clothing/neck/roguetown/bevor
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/steel
	backr = /obj/item/storage/backpack/rogue/satchel
	id = /obj/item/scomstone/bad/garrison
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/rogue/healthpot = 1,
		/obj/item/storage/keyring/knight = 1,
	)

/datum/class_choice/garrison_cloak/knight
	owner_label = "knight's"
	name_word = 2
	options = list(
		"Jupon" = /obj/item/clothing/cloak/tabard/stabard/surcoat/guard,
		"Surcoat" = /obj/item/clothing/cloak/tabard/stabard/guard,
		"Hood" = /obj/item/clothing/cloak/tabard/stabard/guardhood,
		"Tabard" = /obj/item/clothing/cloak/tabard/retinue,
		"Cape" = /obj/item/clothing/cloak/cape/guard,
	)

/datum/class_choice/knight_armor
	name = "Armor"
	slot = "armor"
	options = list(
		"Brigandine" = /obj/item/clothing/suit/roguetown/armor/brigandine/retinue,
		"Coat of Plates" = /obj/item/clothing/suit/roguetown/armor/brigandine/heavy,
		"Steel Cuirass" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass,
		"Fluted Cuirass" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted,
	)

/datum/class_choice/knight_helm
	name = "Helm"
	slot = "head"
	options = list(
		"Pigface Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface,
		"Guard Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/guard,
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

/datum/class_choice/knight_helm/mounted
	options = list(
		"Pigface Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface,
		"Guard Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/guard,
		"Barred Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/sheriff,
		"Bucket Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket,
		"Sugarloaf Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket/crusader,
		"Knight's Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight,
		"Knight's Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/old,
		"Knight's Greatplumed Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/greatplume,
		"Froggemund Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/frogmouth,
		"Froggemund Helmet With Greatplume" = /obj/item/clothing/head/roguetown/helmet/heavy/frogmouth/greatplume,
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

/datum/class_choice/knight_helm/champion
	requires = list("Armor" = list("Brigandine", "Coat of Plates", "Fluted Cuirass"))
	options = list(
		"Pigface Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface,
		"Guard Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/guard,
		"Barred Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/sheriff,
		"Bucket Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket,
		"Sugarloaf Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket/crusader,
		"Knight's Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight,
		"Knight's Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/old,
		"Knight's Greatplumed Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/greatplume,
		"Froggemund Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/frogmouth,
		"Froggemund Helmet With Greatplume" = /obj/item/clothing/head/roguetown/helmet/heavy/frogmouth/greatplume,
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

/datum/advclass/knight/heavy
	name = "Heavy Knight"
	tutorial = "You've trained thoroughly and hit far harder than most - adept with massive swords, axes, maces, and polearms. People may fear the mounted knights, but they should truly fear those who come off their mount..."
	outfit = /datum/outfit/job/roguetown/knight/heavy

	category_tags = list(CTAG_ROYALGUARD)
	subclass_choices = list(
		/datum/class_choice/knight_heavy_weapon,
		/datum/class_choice/knight_helm,
		/datum/class_choice/knight_armor,
		/datum/class_choice/garrison_cloak/knight,
	)
	traits_applied = list(TRAIT_HEAVYARMOR, TRAIT_GOODTRAINER)
	subclass_stats = list(
		STATKEY_STR = 3,//Heavy hitters. Less con/end, high strength.
		STATKEY_INT = 3,
		STATKEY_CON = 1,
		STATKEY_WIL = 1
	)
	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT, //Polearms are pretty much explicitly a two-handed weapon, so I gave them a polearm option.
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/riding = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE, //This is not saving them considering plate but funny either way.
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/knight/heavy/pre_equip(mob/living/carbon/human/H)
	..()
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/knight]
	add_verb(H, /mob/proc/haltyell)

	H.set_blindness(0)
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail
	pants = /obj/item/clothing/under/roguetown/chainlegs

	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/rope/chain = 1,
		/obj/item/rogueweapon/scabbard/sheath/noble = 1
	)
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_UPPER_CLASS, H)
		H.mind.AddSpell(new /datum/action/cooldown/spell/takeprotege)

/datum/class_choice/knight_heavy_weapon
	name = "Weapon"
	options = list(
		"Claymore" = list(
			"r_hand" = /obj/item/rogueweapon/greatsword/zwei,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Great Mace" = list(
			"r_hand" = /obj/item/rogueweapon/mace/goden/steel,
		),
		"Battle Axe" = list(
			"r_hand" = /obj/item/rogueweapon/stoneaxe/battle,
		),
		"Poleaxe" = list(
			"r_hand" = /obj/item/rogueweapon/greataxe/steel/knight,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Estoc" = list(
			"r_hand" = /obj/item/rogueweapon/estoc,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Halberd" = list(
			"r_hand" = /obj/item/rogueweapon/halberd,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Stecher" = list(
			"r_hand" = /obj/item/rogueweapon/sword/long/ap,
			"backl" = /obj/item/rogueweapon/scabbard/sword/noble,
		),
		"Lucerne" = list(
			"r_hand" = /obj/item/rogueweapon/eaglebeak/lucerne,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Partizan" = list(
			"r_hand" = /obj/item/rogueweapon/spear/partizan,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)

/datum/advclass/knight/footknight
	name = "Foot Knight"
	tutorial = "You are accustomed to traditional foot-soldier training in one-handed weapons such as flails, swords, and maces. Your fortitude and mastery with the versatile combination of a shield and weapon makes you a fearsome opponent to take down!"
	outfit = /datum/outfit/job/roguetown/knight/footknight

	category_tags = list(CTAG_ROYALGUARD)
	subclass_choices = list(
		/datum/class_choice/knight_foot_weapon,
		/datum/class_choice/knight_helm,
		/datum/class_choice/knight_armor,
		/datum/class_choice/garrison_cloak/knight,
	)
	traits_applied = list(TRAIT_HEAVYARMOR, TRAIT_GOODTRAINER)
	subclass_stats = list(
		STATKEY_STR = 1,//Tanky, less strength, but high con/end.
		STATKEY_INT = 1,
		STATKEY_CON = 4,//If mercenaries can have this...
		STATKEY_WIL = 3,
		STATKEY_PER = 1
	)
	subclass_skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/riding = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/knight/footknight/pre_equip(mob/living/carbon/human/H)
	..()
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/knight]
	add_verb(H, /mob/proc/haltyell)

	H.set_blindness(0)
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail
	pants = /obj/item/clothing/under/roguetown/chainlegs
	backl = /obj/item/rogueweapon/shield/tower/metal

	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/rope/chain = 1,
		/obj/item/rogueweapon/scabbard/sheath/noble = 1
	)
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_UPPER_CLASS, H)
		H.mind.AddSpell(new /datum/action/cooldown/spell/takeprotege)

/datum/class_choice/knight_foot_weapon
	name = "Weapon"
	options = list(
		"Longsword" = list(
			"beltl" = /obj/item/rogueweapon/scabbard/sword/noble,
			"l_hand" = /obj/item/rogueweapon/sword/long,
		),
		"Flail" = list(
			"beltr" = /obj/item/rogueweapon/flail/sflail,
		),
		"Warhammer" = list(
			"beltr" = /obj/item/rogueweapon/mace/warhammer/steel, //This is one-handed and pairs well with shields, there are many better weapons w/ specials/reach now.
		),
		"Sabre" = list(
			"beltl" = /obj/item/rogueweapon/scabbard/sword/noble,
			"l_hand" = /obj/item/rogueweapon/sword/sabre,
		),
	)

/datum/advclass/knight/mountedknight
	name = "Mounted Knight"
	tutorial = "You are the picture-perfect knight from a high tale, knowledgeable in riding steeds into battle. You specialize in weapons most useful on a saiga including spears, swords, maces, and a variety of ranged weaponry."
	outfit = /datum/outfit/job/roguetown/knight/mountedknight
	subclass_stashed_items = list("Ducal Caparison" = /obj/item/caparison/azure)
	extra_context = "This subclass receives Azurean Caparison in its stash."

	category_tags = list(CTAG_ROYALGUARD)
	subclass_choices = list(
		/datum/class_choice/knight_mounted_weapon,
		/datum/class_choice/knight_helm/mounted,
		/datum/class_choice/knight_armor,
		/datum/class_choice/garrison_cloak/knight,
	)

	traits_applied = list(TRAIT_HEAVYARMOR, TRAIT_GOODTRAINER)
	//Decent all-around stats. Nothing spectacular. Ranged/melee hybrid class on horseback.
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_INT = 2,
		STATKEY_CON = 1,
		STATKEY_WIL = 2,
		STATKEY_PER = 2
	)
	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/riding = SKILL_LEVEL_JOURNEYMAN, //Gets expert due to saddleborn.
		/datum/skill/combat/crossbows = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/bows = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/hunting = SKILL_LEVEL_APPRENTICE,
	)
	subclass_virtues = list(
		/datum/virtue/utility/riding
	)

/datum/outfit/job/roguetown/knight/mountedknight/pre_equip(mob/living/carbon/human/H)
	..()
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/knight]
	add_verb(H, /mob/proc/haltyell)

	H.set_blindness(0)
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail
	pants = /obj/item/clothing/under/roguetown/chainlegs

	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/rope/chain = 1,
		/obj/item/rogueweapon/scabbard/sheath/noble = 1
	)
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_UPPER_CLASS, H)
		H.mind.AddSpell(new /datum/action/cooldown/spell/takeprotege)

/datum/class_choice/knight_mounted_weapon
	name = "Weapon"
	options = list(
		"Longsword + Crossbow" = list(
			"beltl" = /obj/item/rogueweapon/scabbard/sword/noble,
			"r_hand" = /obj/item/rogueweapon/sword/long,
			"beltr" = /obj/item/quiver/bolt/standard,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow,
		),
		"Billhook + Recurve Bow" = list(
			"r_hand" = /obj/item/rogueweapon/spear/billhook,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
			"beltr" = /obj/item/quiver/arrows,
			"beltl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve,
		),
		"Grand Mace + Longbow" = list(
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow,
			"beltr" = /obj/item/quiver/arrows,
			"r_hand" = /obj/item/rogueweapon/mace/goden/steel,
			"l_hand" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Sabre + Recurve Bow" = list(
			"l_hand" = /obj/item/rogueweapon/scabbard/sword/noble,
			"r_hand" = /obj/item/rogueweapon/sword/sabre,
			"beltr" = /obj/item/quiver/arrows,
			"beltl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve,
		),
		"Lance + Kite Shield" = list(
			"skills" = list(/datum/skill/combat/shields = SKILL_LEVEL_APPRENTICE), // Let them skip dummy hitting
			"r_hand" = /obj/item/rogueweapon/spear/lance,
			"backl" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Halberd + Crossbow" = list(
			"r_hand" = /obj/item/rogueweapon/halberd,
			"l_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
			"beltr" = /obj/item/quiver/bolt/standard,
		),
	)


/datum/advclass/knight/irregularknight
	name = "Irregular Knight"
	tutorial = "Your skillset is abnormal for a knight. Your swift maneuvers and masterful technique impress both lords and ladies alike, and you have a preference for quicker, more elegant blades. While you are an effective fighting force in medium armor, your evasive skills will only truly shine if you don even lighter protection."
	outfit = /datum/outfit/job/roguetown/knight/irregularknight

	traits_applied = list(TRAIT_MEDIUMARMOR, TRAIT_DODGEEXPERT, TRAIT_GOODTRAINER)
	category_tags = list(CTAG_ROYALGUARD)
	subclass_choices = list(
		/datum/class_choice/knight_irregular_weapon,
		/datum/class_choice/knight_irregular_armor,
		/datum/class_choice/knight_helm,
		/datum/class_choice/garrison_cloak/knight,
	)
	subclass_stats = list(
		STATKEY_STR = 1,
		STATKEY_INT = 1,
		STATKEY_WIL = 2,
		STATKEY_SPD = 2,
		STATKEY_PER = 1,
		STATKEY_LCK = 1
	)
	subclass_skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT, //Swords and knives class.
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT, //Whips can work as a light class weapon.
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/riding = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/crossbows = SKILL_LEVEL_EXPERT, //Bows fit a light/speedy class pretty well, gave them ranged options.
		/datum/skill/combat/bows = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE, //Should have Jman but wears medium/light so no
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/tracking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_APPRENTICE,
	)


/datum/outfit/job/roguetown/knight/irregularknight/pre_equip(mob/living/carbon/human/H)
	..()
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/knight]
	add_verb(H, /mob/proc/haltyell)

	H.set_blindness(0)
	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/rope/chain = 1,
		/obj/item/rogueweapon/scabbard/sheath/noble = 1
	)
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_UPPER_CLASS, H)
		H.mind.AddSpell(new /datum/action/cooldown/spell/takeprotege)

/datum/class_choice/knight_irregular_weapon
	name = "Weapon"
	options = list(
		"Rapier + Longbow" = list(
			"r_hand" = /obj/item/rogueweapon/sword/rapier,
			"beltl" = /obj/item/rogueweapon/scabbard/sword/noble,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow,
			"beltr" = /obj/item/quiver/arrows,
		),
		"Estoc + Recurve Bow" = list(
			"r_hand" = /obj/item/rogueweapon/estoc,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
			"beltr" = /obj/item/quiver/arrows,
			"beltl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve,
		),
		"Stecher + Recurve Bow" = list(
			"r_hand" = /obj/item/rogueweapon/sword/long/ap,
			"backl" = /obj/item/rogueweapon/scabbard/sword/noble,
			"beltr" = /obj/item/quiver/arrows,
			"beltl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve,
		),
		"Sabre + Buckler" = list(
			"beltl" = /obj/item/rogueweapon/scabbard/sword/noble,
			"r_hand" = /obj/item/rogueweapon/sword/sabre,
			"backl" = /obj/item/rogueweapon/shield/buckler,
		),
		"Whip + Crossbow" = list(
			"beltl" = /obj/item/rogueweapon/whip,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow,
			"beltr" = /obj/item/quiver/bolt/standard,
		),
		"Poleaxe + Sling" = list(
			"skills" = list(
				/datum/skill/combat/slings = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
			),
			"r_hand" = /obj/item/rogueweapon/greataxe/steel/knight,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
			"beltr" = /obj/item/quiver/sling/iron,
			"beltl" = /obj/item/gun/ballistic/revolver/grenadelauncher/sling,
		),
	)

/datum/class_choice/knight_irregular_armor
	name = "Armor"
	options = list(
		"Light Armor" = list(
			"shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy,
			"pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants,
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat,
		),
		"Medium Armor" = list(
			"shirt" = /obj/item/clothing/suit/roguetown/armor/chainmail,
			"pants" = /obj/item/clothing/under/roguetown/chainlegs,
			"armor" = /obj/item/clothing/suit/roguetown/armor/brigandine/light/retinue,
		),
		"Medium Cuirass" = list(
			"shirt" = /obj/item/clothing/suit/roguetown/armor/chainmail,
			"pants" = /obj/item/clothing/under/roguetown/chainlegs,
			"armor" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted,
		),
	)


/datum/advclass/knight/knightchampion
	name = "Knight Banneret"
	tutorial = "Wrought through warfare or nepotism, you are the apex of chivalry and ability; \
	Chosen Champion of the Ducal Family and their closest confidant within the martial caste. \
	You are charged with upholding the peace and stability of the realm from all manners of threats inside or out, and are steadfastly loyal <b>only</b> to the Court. If battle comes to the city, your arms and armor will decide \
	whether Azure Peak continues a benevolent reign or falls to the dark powers beyond these comforting walls..."
	maximum_possible_slots = 1

	category_tags = list(CTAG_ROYALGUARD)
	subclass_choices = list(
		/datum/class_choice/knight_champion_weapon,
		/datum/class_choice/knight_champion_secondary,
		/datum/class_choice/knight_champion_armor,
		/datum/class_choice/knight_helm/champion,
		/datum/class_choice/knight_banneret_helm,
	)
	outfit = /datum/outfit/job/roguetown/knightchampion
	traits_applied = list(TRAIT_HEAVYARMOR)

	subclass_stashed_items = list("Ducal Caparison" = /obj/item/caparison/azure)
	subclass_languages = list(/datum/language/oldazurian)
	extra_context = "This class gains Master skill in their weapon of choice. Receives Azurean Caparison in its stash."

	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_CON = 2,
		STATKEY_WIL = 2,
		STATKEY_INT = 2,
		STATKEY_PER = 2,
		STATKEY_LCK = 2
	)

	subclass_skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/riding = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/crossbows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/bows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_APPRENTICE,
	)

	subclass_virtues = list(
		/datum/virtue/utility/riding
	)

	tempo_capable = FALSE

/datum/outfit/job/roguetown/knightchampion/pre_equip(mob/living/carbon/human/H)
	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/rogueweapon/scabbard/sheath/royal = 1,
		/obj/item/clothing/cloak/banneret = 1,
		)
	cloak = /obj/item/clothing/cloak/tabard/retinue/banneret
	neck = /obj/item/clothing/neck/roguetown/bevor
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor

	job_bitflag = BITFLAG_ROYALTY | BITFLAG_GARRISON

	if(!H.mind)
		return

	H.mind.AddSpell(new /datum/action/cooldown/spell/takeprotege)
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/knight]

	add_verb(H, /mob/proc/haltyell)
	add_verb(H, /mob/living/carbon/human/proc/remember_ruler_title)

	SStreasury.grant_savings(ECONOMIC_RICH, H)

	H.set_blindness(0)

	if(HAS_TRAIT(H, TRAIT_GOODTRAINER))
		REMOVE_TRAIT(H, TRAIT_GOODTRAINER, JOB_TRAIT)

/datum/class_choice/knight_champion_weapon
	name = "Weapon"
	options = list(
		"Edict & Aegis (Sabre & Buckler)" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_MASTER),
			"r_hand" = /obj/item/rogueweapon/sword/sabre/banneret,
			"l_hand" = /obj/item/rogueweapon/shield/buckler/banneret,
			"beltr" = /obj/item/rogueweapon/scabbard/sword/royal,
		),
		"Claymore" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_MASTER),
			"r_hand" = /obj/item/rogueweapon/greatsword/zwei,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Great Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_MASTER),
			"r_hand" = /obj/item/rogueweapon/mace/goden/steel,
		),
		"Battle Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_MASTER),
			"r_hand" = /obj/item/rogueweapon/stoneaxe/battle,
		),
		"Poleaxe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_MASTER),
			"r_hand" = /obj/item/rogueweapon/greataxe/steel/knight,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Estoc" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_MASTER),
			"r_hand" = /obj/item/rogueweapon/estoc,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Stecher" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_MASTER),
			"r_hand" = /obj/item/rogueweapon/sword/long/ap,
			"backl" = /obj/item/rogueweapon/scabbard/sword/noble,
		),
		"Longsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_MASTER),
			"r_hand" = /obj/item/rogueweapon/sword/long,
			"beltr" = /obj/item/rogueweapon/scabbard/sword/royal,
		),
		"Flail" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_MASTER),
			"beltr" = /obj/item/rogueweapon/flail/sflail,
		),
		"Sabre" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_MASTER),
			"beltr" = /obj/item/rogueweapon/scabbard/sword/royal,
			"r_hand" = /obj/item/rogueweapon/sword/sabre,
		),
		"Lance" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_MASTER),
			"r_hand" = /obj/item/rogueweapon/spear/lance,
		),
	)

/datum/class_choice/knight_champion_secondary
	name = "Secondary"
	requires = list("Weapon" = list("Battle Axe", "Great Mace", "Longsword", "Flail", "Sabre", "Lance"))
	options = list(
		"Kite Shield" = list(
			"backl" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Crossbow" = list(
			"skills" = list(/datum/skill/combat/crossbows = SKILL_LEVEL_EXPERT),
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow,
			"beltl" = /obj/item/quiver/bolt/standard,
		),
		"Recurve Bow" = list(
			"skills" = list(/datum/skill/combat/bows = SKILL_LEVEL_EXPERT),
			"beltl" = /obj/item/quiver/arrows,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve,
		),
	)

/datum/class_choice/knight_champion_armor
	name = "Armor"
	options = list(
		"Brigandine" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/brigandine/retinue,
			"pants" = /obj/item/clothing/under/roguetown/chainlegs,
		),
		"Coat of Plates" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/brigandine/heavy,
			"pants" = /obj/item/clothing/under/roguetown/chainlegs,
		),
		"Fluted Cuirass" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted,
			"pants" = /obj/item/clothing/under/roguetown/chainlegs,
		),
		"Champion's Plate" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/brigandine/banneret,
			"pants" = /obj/item/clothing/under/roguetown/chainlegs/banneret,
		),
	)

/datum/class_choice/knight_banneret_helm
	name = "Banneret Helm"
	slot = "head"
	requires = list("Armor" = "Champion's Plate")
	options = list(
		"Banneret's Barbute" = /obj/item/clothing/head/roguetown/helmet/heavy/banneret,
		"Banneret's Snouted Sallet" = /obj/item/clothing/head/roguetown/helmet/heavy/banneret/sallet,
		"Banneret's Snouted Bascinet" = /obj/item/clothing/head/roguetown/helmet/heavy/banneret/bascinet,
		"None",
	)
