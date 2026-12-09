/datum/advclass/mercenary/hangyaku
	name = "Hangyaku-Kouken"
	tutorial = "Rebel. Outlaw. Failure. Once, you served the upper echelons of Kazengun society as more than just a 'knight'- you were a champion, a beacon of virtue, a legend in the making. Now you wander distant Psydonia, seeking a fresh start... or fresh coin, at least."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED) //do they have constructs in kazengun?
	outfit = /datum/outfit/job/roguetown/mercenary/hangyaku
	subclass_languages = list(/datum/language/kazengunese)
	class_select_category = CLASS_CAT_KAZENGUN
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_VANGUARD)
	subclass_choices = list(
		/datum/class_choice/hangyaku_weapon,
		/datum/class_choice/hangyaku_armor,
		/datum/class_choice/hangyaku_mask,
	)
	traits_applied = list(TRAIT_NOBLE) //i hate nobles but it's thematic
	noble_rank = NOBLE_RANK_GENTRY
	cmode_music = 'sound/music/combat_Kazengun_Firestorm.ogg'
	maximum_possible_slots = 3
	subclass_stats = list(	// 11 - 2 weight, aka, 9 weighted. same as grenzel.
		STATKEY_STR = 2,
		STATKEY_INT = 1,
		STATKEY_CON = 2,
		STATKEY_WIL = 2,
		STATKEY_PER = 2,
		STATKEY_SPD = -1
	)
	subclass_skills = list( //impressively limited in terms of what they can do. this is a wall that doesn't do much else.
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN, //doesn't do much, but they're meant to be noblemen.
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
	)
	extra_context = "This subclass is race-limited from: Constructs."

/datum/outfit/job/roguetown/mercenary/hangyaku/pre_equip(mob/living/carbon/human/H)
	..()
	H.adjust_blindness(-3)
	to_chat(H, span_warning("Rebel. Outlaw. Failure. Once, you served the upper echelons of Kazengun society as more than just a 'knight'- you were a champion, a beacon of virtue, a legend in the making. Now you wander distant Psydonia, seeking a fresh start... or fresh coin, at least."))
	head = /obj/item/clothing/head/roguetown/helmet/heavy/kabuto
	belt = /obj/item/storage/belt/rogue/leather/cloth/upgraded
	neck = /obj/item/clothing/neck/roguetown/gorget/steel/kazengun
	cloak = /obj/item/clothing/cloak/kazengun
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced/kazengun
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	gloves = /obj/item/clothing/gloves/roguetown/plate/kote
	backl = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/roguekey/mercenary,
		/obj/item/flashlight/flare/torch/lantern,
		/obj/item/storage/belt/rogue/pouch/coins/poor,
		/obj/item/rogueweapon/scabbard/sheath/kazengun,
		/obj/item/rogueweapon/huntingknife/idagger/steel/kazengun
		)
	H.merctype = 9

/datum/class_choice/hangyaku_weapon
	name = "Weapon"
	desc = "WHEN STEEL MUST SPEAK..."
	options = list(
		"Sword & Bow" = list(
			"skills" = list(
				/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/bows = SKILL_LEVEL_EXPERT,
			),
			"r_hand" = /obj/item/rogueweapon/sword/long/kriegmesser/ssangsudo,
			"l_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow,
			"beltr" = /obj/item/rogueweapon/scabbard/sword/kazengun/noparry,
			"beltl" = /obj/item/quiver/arrows,
		),
		"Kodachi" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/short/kazengun,
			"beltl" = /obj/item/rogueweapon/scabbard/sword/kazengun/kodachi,
		),
		"Kanabo" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/goden/steel/kanabo,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Naginata" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/spear/naginata,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Nodachi" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greatsword/nodachi,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap/nodachi,
		),
	)

/datum/class_choice/hangyaku_armor
	name = "Armor"
	desc = "...THE TONGUE MUST STAY QUIET."
	options = list(
		"Heavy Armor" = list(
			"traits" = list(TRAIT_HEAVYARMOR),
			"armor" = /obj/item/clothing/suit/roguetown/armor/brigandine/samsibsa,
			"shirt" = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk,
			"pants" = /obj/item/clothing/under/roguetown/chainlegs,
		),
		"Medium Armor" = list(
			"traits" = list(TRAIT_MEDIUMARMOR),
			"armor" = /obj/item/clothing/suit/roguetown/armor/brigandine/haraate,
			"shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy,
			"pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants/kazengun,
			"stats" = list(STATKEY_SPD = 1), //+1 speed for taking the worse armor, which is identical to mounted knight, but with worse armor
		),
	)

/datum/class_choice/hangyaku_mask
	name = "Mask"
	desc = "GREET THE SUN?"
	slot = "mask"
	options = list(
		"Ogre Mask" = /obj/item/clothing/mask/rogue/facemask/steel/kazengun/full,
		"Soldier's Half-Mask" = /obj/item/clothing/mask/rogue/facemask/steel/kazengun,
	)

/datum/advclass/mercenary/chonin
	name = "Hangyaku-Chonin"
	tutorial = "Once, you were a farmer, a miner, a seamstress, a commoner. Now the sword is your plow and war your field. You’ve hammered your scythes into spears and recast your knives into swords. Past the door, your daimyo is calling - and destiny awaits."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_CONSTRUCT)//do they have constructs in kazengun?
	outfit = /datum/outfit/job/roguetown/mercenary/chonin
	subclass_languages = list(/datum/language/kazengunese)
	class_select_category = CLASS_CAT_KAZENGUN
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_VANGUARD)
	subclass_choices = list(
		/datum/class_choice/chonin_trade,
	)
	traits_applied = list(TRAIT_MEDIUMARMOR) //peasant levy turned mercenary. the underdog.
	subclass_virtues = list(
		/datum/virtue/combat/guarded
	)
	cmode_music = 'sound/music/combat_kazengite.ogg'
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_CON = 2,
		STATKEY_WIL = 2,
		STATKEY_PER = 1,
	)
	subclass_skills = list(
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/crafting = SKILL_LEVEL_JOURNEYMAN
	)

/datum/outfit/job/roguetown/mercenary/chonin/pre_equip(mob/living/carbon/human/H)
	..()
	H.adjust_blindness(-3)
	to_chat(H, span_warning("Once, you were a farmer, a miner, a seamstress, a commoner. Now the sword is your plow and war your field. You’ve hammered your scythes into spears and recast your knives into swords. Past the door, your daimyo is calling - and destiny awaits."))
	belt = /obj/item/storage/belt/rogue/leather
	neck = /obj/item/clothing/neck/roguetown/gorget/steel/kazengun
	head = /obj/item/clothing/head/roguetown/helmet/kettle/jingasa
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/haraate
	shirt = /obj/item/clothing/suit/roguetown/shirt/tunic/random
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/kazengun
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced/kazengun
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	gloves = /obj/item/clothing/gloves/roguetown/plate/kote
	backl = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/roguekey/mercenary,
		/obj/item/flashlight/flare/torch/lantern,
		/obj/item/storage/belt/rogue/pouch/coins/poor,
		)
	H.merctype = 9

/datum/class_choice/chonin_trade
	name = "Former Trade"
	desc = "WHO ARE YOU?"
	options = list( //JMAN COMBAT SKILLS... AND TOWNER TRADES. GOD I HOPE THIS ISN'T A TERRIBLE IDEA.
		"Town Physician" = list( //alchemy and medicine. that's pretty strong as-is, so...
			"traits" = list(TRAIT_MEDICINE_EXPERT, TRAIT_ALCHEMY_EXPERT),
			"skills" = list(
				/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/craft/alchemy = SKILL_LEVEL_APPRENTICE,
				/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
			),
			"r_hand" = /obj/item/rogueweapon/woodstaff/militia,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Farmer" = list( //farming, cooking, butchery, fishing
			"traits" = list(TRAIT_SURVIVAL_EXPERT),
			"skills" = list(
				/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/labor/farming = SKILL_LEVEL_APPRENTICE,
				/datum/skill/craft/cooking = SKILL_LEVEL_APPRENTICE,
				/datum/skill/labor/butchering = SKILL_LEVEL_APPRENTICE,
				/datum/skill/craft/carpentry = SKILL_LEVEL_APPRENTICE,
				/datum/skill/labor/fishing = SKILL_LEVEL_APPRENTICE,
			),
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
			"r_hand" = /obj/item/rogueweapon/spear/militia,
		),
		"Tailor" = list( // sewing/etc.
			"traits" = list(TRAIT_SEWING_EXPERT),
			"skills" = list(
				/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/craft/sewing = SKILL_LEVEL_APPRENTICE,
				/datum/skill/craft/tanning = SKILL_LEVEL_APPRENTICE,
				/datum/skill/labor/butchering = SKILL_LEVEL_APPRENTICE,
			),
			"r_hand" = /obj/item/rogueweapon/sword/falchion/militia,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Laborer" = list( //physical labor; smelting, pottery, mining. you'll have to get the smithing yourself.
			"traits" = list(TRAIT_SMITHING_EXPERT),
			"skills" = list(
				/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/craft/smelting = SKILL_LEVEL_APPRENTICE,
				/datum/skill/craft/ceramics = SKILL_LEVEL_APPRENTICE,
				/datum/skill/craft/carpentry = SKILL_LEVEL_APPRENTICE,
				/datum/skill/craft/masonry = SKILL_LEVEL_APPRENTICE,
				/datum/skill/labor/mining = SKILL_LEVEL_APPRENTICE,
			),
			"r_hand" = /obj/item/rogueweapon/pick/militia/steel,
		),
		"Merchant" = list( //the sneaky one.
			"traits" = list(TRAIT_SEEPRICES),
			"skills" = list(
				/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
			),
			"beltl" = /obj/item/storage/belt/rogue/pouch/coins/mid,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
		),
		"Levy" = list( //straight-up fighter. gets a naginata AND a tanto.
			"skills" = list(
				/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
			),
			"r_hand" = /obj/item/rogueweapon/spear/naginata,
			"l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
		),
	)
