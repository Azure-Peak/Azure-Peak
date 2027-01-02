/datum/advclass/mercenary/forlorn
	name = "Forlorn Hope Mercenary"
	tutorial = "The Order of the Forlorn Hope, a order formed off the back of a Ranesheni slave revolt. Drawing from all walks of life, this mercenary company now takes ranks from both purchased and liberated slaves. Coin is power, and power is the path to freedom."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/mercenary/forlorn
	class_select_category = CLASS_CAT_RANESHENI
	min_pq = 2
	cmode_music = 'sound/music/combat_blackstar.ogg'
	subclass_languages = list(/datum/language/raneshi)
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_BULWARK)
	subclass_choices = list(
		/datum/class_choice/forlorn_weapon,
	)
	traits_applied = list(TRAIT_NOPAINSTUN, TRAIT_CRITICAL_RESISTANCE) // We're going back to the original gimmick of Forlorn Hope, having Critical Resistance
	// Since we demoted them to light armor, I think it is fair they have access to expert weapons as that is also the unarmed barbarian gimmick
	// And unarmed now have weapons in AP's new meta. So nothing wrong with it.
	subclass_stats = list(
		STATKEY_WIL = 3,
		STATKEY_STR = 2,
		STATKEY_CON = 2
	)
	subclass_skills = list(
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/bows = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/crossbows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,	// This was arguably the OG shield + 1hand weapon merc. If this is too much, we can cut it back again.
		// I don't want anyone to suffer FOMO because they picked another weapon choice. Therefore shield is no longer gated behind weapon choice
	)
	extra_context = "This subclass gains Expert skill in their weapon of choice."

/datum/outfit/job/roguetown/mercenary/forlorn/pre_equip(mob/living/carbon/human/H)
	..()
	shoes = /obj/item/clothing/shoes/roguetown/boots
	neck = /obj/item/clothing/neck/roguetown/gorget/forlorncollar
	head = /obj/item/clothing/head/roguetown/helmet/heavy/volfplate/light
	pants = /obj/item/clothing/under/roguetown/brigandinelegs		// They're brigandinejaks. ergo have them start w/the whole thing
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/brigandine		// They're brigandinejaks. ergo have them start w/the whole thing
	belt = /obj/item/storage/belt/rogue/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/lord/light
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light
	backr = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife,
		/obj/item/roguekey/mercenary,
		/obj/item/rogueweapon/scabbard/sheath,
		/obj/item/storage/belt/rogue/pouch/coins/poor
		)
	H.merctype = 5

/datum/class_choice/forlorn_weapon
	name = "Weapon"
	desc = "ARMS TO SLAY THE OPPRESSORS"
	options = list(
		"Warhammer" = list( // The OG
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"beltl" = /obj/item/rogueweapon/mace/warhammer/steel,
			"backl" = /obj/item/rogueweapon/shield/heater,
		),
		"Militia Steel Warpick" = list( // Militia / Peasant weapons to slay the oppressors
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"beltl" = /obj/item/rogueweapon/pick/militia/steel, // This is super good so you only get ONE
			"backl" = /obj/item/rogueweapon/shield/heater,
		),
		"Maciejowski (Pair)" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"beltl" = /obj/item/rogueweapon/sword/falchion/militia, // I think this is really mid one handed so they get two
			"beltr" = /obj/item/rogueweapon/sword/falchion/militia,
			"backl" = /obj/item/rogueweapon/shield/heater,
		),
		"Militia Spear" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/spear/militia,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Militia War Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greataxe/militia,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Militia Thresher" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/flail/peasantwarflail,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Militia Goedendag (Pair)" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/woodstaff/militia,
			"backl" = /obj/item/rogueweapon/woodstaff/militia,
		),
	) // Any that scales off labor skill isn't included
