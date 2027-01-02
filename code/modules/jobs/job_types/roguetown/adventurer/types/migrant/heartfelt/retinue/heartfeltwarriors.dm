
/datum/advclass/heartfelt/retinue/houseguard
	name = "Heartfelt House Guard"
	tutorial = "You are a House Guard for the Count of Heartfelt, a valiant defender of the prosperous borderlands. \
	Certain circumstances have compelled your Lord to visit the capital. Whether to request more aid for the borderlands against Aavnic raids, reconstruction, canal funding, or perhaps intrigue or a plot to finally seize the throne of Azuria, you have arrived here as part of their entourage."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_DESPISED RACES_HEARTFELT)
	outfit = /datum/outfit/job/roguetown/heartfelt/retinue/houseguard
	maximum_possible_slots = 4
	pickprob = 100
	category_tags = list(CTAG_HFT_RETINUE)
	class_select_category = CLASS_CAT_HFT_GUARD
	subclass_choices = list(
		/datum/class_choice/heartfelt_houseguard_weapon,
		/datum/class_choice/heartfelt_helm,
	)
	traits_applied = list(TRAIT_MEDIUMARMOR, TRAIT_STEELHEARTED, TRAIT_HEARTFELT) // MAA footman W/O Guardsman Trait
	subclass_stats = list( //
		STATKEY_STR = 2,
		STATKEY_WIL = 2,
		STATKEY_SPD = 1,
	)

	subclass_skills = list(
	/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
	/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
	/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
	/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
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
	/datum/skill/misc/riding = SKILL_LEVEL_NOVICE,
	/datum/skill/misc/tracking = SKILL_LEVEL_JOURNEYMAN,
	)

/datum/outfit/job/roguetown/heartfelt/retinue/houseguard/pre_equip(mob/living/carbon/human/H)
	..()

	cloak = /obj/item/clothing/cloak/raincloak/furcloak/black // Fur cloak, instead using the brigandine for 'identification'
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	gloves = /obj/item/clothing/gloves/roguetown/angle
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	beltl = /obj/item/rogueweapon/scabbard/sword
	l_hand = /obj/item/rogueweapon/sword
	belt = /obj/item/storage/belt/rogue/leather/black
	backr = /obj/item/storage/backpack/rogue/satchel/black
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	neck = /obj/item/clothing/neck/roguetown/gorget/

	H.adjust_blindness(-3)
	H.set_blindness(0)
	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/rope/chain = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/storage/belt/rogue/pouch/coins/mid = 1,
	)
	add_verb(H, /mob/proc/haltyell)

/datum/class_choice/heartfelt_houseguard_weapon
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
		"Halberd" = list(
			"r_hand" = /obj/item/rogueweapon/halberd,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Greataxe" = list(
			"r_hand" = /obj/item/rogueweapon/greataxe,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)

/datum/class_choice/heartfelt_helm
	name = "Helm"
	slot = "head"
	options = list(
		"Klappvisier Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/etruscan,
		"Volfskulle Bascinet" = /obj/item/clothing/head/roguetown/helmet/heavy/volfplate,
		"Visored Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet/visored,
		"Snouted Visored Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet/visored/snouted,
		"Slitted Kettle" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/skettle,
		"Helmet" = /obj/item/clothing/head/roguetown/helmet,
		"Kettle Helmet" = /obj/item/clothing/head/roguetown/helmet/kettle,
		"Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet,
		"Winged Cap" = /obj/item/clothing/head/roguetown/helmet/winged,
	)

// Ranged weapons
/datum/advclass/heartfelt/retinue/housearb
	name = "Heartfelt Missilite"
	tutorial = "You are a Missilite for the Count of Heartfelt, a ranged combatant of the prosperous borderlands. \
	Certain circumstances have compelled your Lord to visit the capital. Whether to request more aid for the borderlands against Aavnic raids, reconstruction, canal funding, or perhaps intrigue or a plot to finally seize the throne of Azuria, you have arrived here as part of their entourage."
	allowed_sexes = list(MALE, FEMALE)
	outfit = /datum/outfit/job/roguetown/heartfelt/retinue/housearb
	category_tags = list(CTAG_HFT_RETINUE)
	class_select_category = CLASS_CAT_HFT_GUARD
	subclass_choices = list(
		/datum/class_choice/heartfelt_missilite_weapon,
		/datum/class_choice/heartfelt_helm,
	)
	traits_applied = list(TRAIT_MEDIUMARMOR, TRAIT_STEELHEARTED, TRAIT_HEARTFELT) // Medium Armor Forced - Heavier 'Defensive' Class
	subclass_stats = list(
		STATKEY_SPD = 2,
		STATKEY_PER = 2,
		STATKEY_LCK = 2
	)

	subclass_skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/crossbows = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/bows = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/slings = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/riding = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/tracking = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/heartfelt/retinue/housearb/pre_equip(mob/living/carbon/human/H)
	..()

	cloak = /obj/item/clothing/cloak/raincloak/furcloak/black // Fur cloak, instead of tabard due to using the brigandine for 'identification'
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	gloves = /obj/item/clothing/gloves/roguetown/angle
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	beltl = /obj/item/rogueweapon/scabbard/sword
	l_hand = /obj/item/rogueweapon/sword
	belt = /obj/item/storage/belt/rogue/leather/black
	backr = /obj/item/storage/backpack/rogue/satchel/black
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/lord/light
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	neck = /obj/item/clothing/neck/roguetown/gorget/

	H.adjust_blindness(-3)
	H.set_blindness(0)

	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/rope/chain = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/storage/belt/rogue/pouch/coins/mid = 1,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpotnew = 1,
	)
	add_verb(H, /mob/proc/haltyell)

/datum/class_choice/heartfelt_missilite_weapon
	name = "Weapon"
	options = list(
		"Crossbow" = list(
			"stats" = list(STATKEY_STR = 1),
			"beltr" = /obj/item/quiver/bolt/standard,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow,
		),
		"Bow" = list(
			"stats" = list(STATKEY_PER = 1),
			"beltr" = /obj/item/quiver/arrows,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow,
		),
		"Sling" = list(
			"stats" = list(STATKEY_SPD = 1),
			"beltr" = /obj/item/quiver/sling/iron,
			"r_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/sling, // Both are belt slots and it's not worth setting where the cugel goes for everyone else, sad.
		),
	)

// No Cavalry Option.

//	SQUIRE - Pseudo Cavalry/MAA/Skirmisher. Jack of All Trades. Master of None. Can't get trained due to Knight not getting good training.

/datum/advclass/heartfelt/retinue/squire
	name = "Heartfelt Squire"
	tutorial = "You are a Squire for the Knights of Heartfelt, a trainee of the valiant defenders of the prosperous borderlands. \
	Certain circumstances have compelled your Lord to visit the capital. Whether to request more aid for the borderlands against Aavnic raids, reconstruction, canal funding, or perhaps intrigue or a plot to finally seize the throne of Azuria, you have arrived here as part of their entourage."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED RACES_HEARTFELT)
	outfit = /datum/outfit/job/roguetown/heartfelt/retinue/squire
	maximum_possible_slots = 2
	pickprob = 100
	category_tags = list(CTAG_HFT_RETINUE)
	class_select_category = CLASS_CAT_HFT_GUARD
	subclass_choices = list(
		/datum/class_choice/heartfelt_squire_weapon,
		/datum/class_choice/heartfelt_helm,
	)
	traits_applied = list(TRAIT_MEDIUMARMOR, TRAIT_SQUIRE_REPAIR, TRAIT_STEELHEARTED, TRAIT_HEARTFELT)
	subclass_stats = list(
		STATKEY_INT = 2,
		STATKEY_PER = 1,
		STATKEY_CON = 2,
		STATKEY_SPD = 2,
	)
	cmode_music = 'sound/music/combat_squire.ogg'

	subclass_skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/polearms = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/maces = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/shields = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/knives = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/crossbows = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/bows = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/riding = SKILL_LEVEL_JOURNEYMAN,
	)

/datum/outfit/job/roguetown/heartfelt/retinue/squire/pre_equip(mob/living/carbon/human/H)
	..()

	armor = /obj/item/clothing/suit/roguetown/armor/brigandine
	gloves = /obj/item/clothing/gloves/roguetown/angle
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	pants = /obj/item/clothing/under/roguetown/chainlegs/iron
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	belt = /obj/item/storage/belt/rogue/leather
	beltl = /obj/item/flashlight/flare/torch/lantern
	cloak = /obj/item/clothing/cloak/tabard
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	backr = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger = 1,
		/obj/item/storage/belt/rogue/pouch/coins/mid = 1,
		/obj/item/rogueweapon/hammer/iron = 1,
		/obj/item/polishing_cream = 1,
		/obj/item/armor_brush = 1,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpotnew = 1,
	)

	H.set_blindness(0)

/datum/class_choice/heartfelt_squire_weapon
	name = "Weapon"
	options = list(
		"Sword & Shield" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"l_hand" = /obj/item/rogueweapon/sword,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"backl" = /obj/item/rogueweapon/shield/iron,
		),
		"Mace & Shield" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/rogueweapon/mace/steel,
			"backl" = /obj/item/rogueweapon/shield/iron,
		),
		"Spear" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/spear,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Crossbow" = list(
			"skills" = list(/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/quiver/bolt/standard,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow,
		),
		"Bow" = list(
			"skills" = list(/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/quiver/arrows,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow,
		),
	)
