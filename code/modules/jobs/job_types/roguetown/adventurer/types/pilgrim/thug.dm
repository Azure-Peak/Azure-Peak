/datum/advclass/thug
	townie_contract_gate_exempt = TRUE

/datum/advclass/thug/goon
	name = "Goon"
	tutorial = "You are a goon, a low-lyfe thug in a painful world - not good enough for war, not smart enough for peace. What you lack in station you make up for in daring."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_DESPISED)
	outfit = /datum/outfit/job/roguetown/adventurer/thug/goon
	subclass_choices = list(
		/datum/class_choice/goon_means,
	)
	category_tags = list(CTAG_TOWNER)
	traits_applied = list(TRAIT_SEEPRICES_SHITTY)
	cmode_music = 'sound/music/combat_bum.ogg'
	maximum_possible_slots = 2 // i dont want an army of towner thugs
	category_tags = list(CTAG_PILGRIM, CTAG_TOWNER)
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_WIL = 1,
		STATKEY_CON = 2,
		STATKEY_SPD = -1,
		STATKEY_INT = -2,
		STATKEY_PER = -2
	)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/labor/mining = SKILL_LEVEL_NOVICE,
		/datum/skill/labor/lumberjacking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/farming = SKILL_LEVEL_NOVICE,
		/datum/skill/labor/fishing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/adventurer/thug/goon/pre_equip(mob/living/carbon/human/H)
	..()
	belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/random
	pants = /obj/item/clothing/under/roguetown/tights/random
	shoes = /obj/item/clothing/shoes/roguetown/shortboots
	backr = /obj/item/storage/backpack/rogue/satchel
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	gloves = /obj/item/clothing/gloves/roguetown/fingerless
	neck = /obj/item/storage/belt/rogue/pouch/coins/poor
	armor = /obj/item/clothing/suit/roguetown/armor/leather
	backpack_contents = list(
				/obj/item/flashlight/flare/torch/metal = 1,
				/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
				/obj/item/rogueweapon/scabbard/sheath = 1,
				/obj/item/rogueweapon/huntingknife = 1,
				)
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_LOWER_CLASS, H)

/datum/class_choice/goon_means
	name = "Means"
	options = list(
		"Frypan" = list(
			"skills" = list(/datum/skill/craft/cooking = SKILL_LEVEL_EXPERT), // expert cook; expert pan-handler
			"r_hand" = /obj/item/cooking/pan,
		),
		"Knuckles" = list("r_hand" = /obj/item/clothing/gloves/roguetown/knuckles/bronze),
		"Navaja" = list("r_hand" = /obj/item/rogueweapon/huntingknife/idagger/navaja), //Switchblade aura farm
		"Bare Hands" = list("traits" = list(TRAIT_CIVILIZEDBARBARIAN)),
		"My Trusty Cudgel" = list("r_hand" = /obj/item/rogueweapon/mace/cudgel), //The classic.
		"Whatever I Can Find" = list( // random weapon from the dungeon table; could be a wooden club, could be a halberd
			"skills" = list(
				/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
				/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
				/datum/skill/combat/whipsflails = SKILL_LEVEL_APPRENTICE,
			),
			"r_hand" = /obj/effect/spawner/lootdrop/roguetown/dungeon/weapons,
		),
	)

/datum/advclass/thug/wiseguy
	name = "Wise Guy"
	tutorial = "You're smarter than the rest, by a stone's throw - and you know better than to get up close and personal. Unlike most others, you can read."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED)
	outfit = /datum/outfit/job/roguetown/adventurer/thug/wiseguy
	subclass_choices = list(
		/datum/class_choice/wiseguy_means,
	)
	category_tags = list(CTAG_TOWNER)
	traits_applied = list(TRAIT_SEEPRICES_SHITTY, TRAIT_CICERONE, TRAIT_NUTCRACKER, TRAIT_ALCHEMY_EXPERT)
	cmode_music = 'sound/music/combat_bum.ogg'
	maximum_possible_slots = 2 // i dont want an army of towner thugs
	category_tags = list(CTAG_PILGRIM, CTAG_TOWNER)
	subclass_stats = list(
		STATKEY_WIL = -2,
		STATKEY_CON = -2,
		STATKEY_STR = -1,
		STATKEY_SPD = 2,
		STATKEY_INT = 2,
	)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/alchemy = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/weaponsmithing = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/armorsmithing = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/labor/lumberjacking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/farming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/fishing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
	)

/datum/outfit/job/roguetown/adventurer/thug/wiseguy/pre_equip(mob/living/carbon/human/H)
	..()
	belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/random
	pants = /obj/item/clothing/under/roguetown/tights/random
	shoes = /obj/item/clothing/shoes/roguetown/shortboots
	backr = /obj/item/storage/backpack/rogue/satchel
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	gloves = /obj/item/clothing/gloves/roguetown/fingerless
	neck = /obj/item/storage/belt/rogue/pouch/coins/poor
	armor = /obj/item/clothing/suit/roguetown/armor/leather
	backpack_contents = list(
		/obj/item/flashlight/flare/torch/metal = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/rogueweapon/huntingknife = 1,
		)
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_LOWER_CLASS, H)

/datum/class_choice/wiseguy_means
	name = "Means"
	options = list(
		"Sling" = list(
			"skills" = list(/datum/skill/combat/slings = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/sling,
			"l_hand" = /obj/item/quiver/sling/iron,
		),
		"Magic Bricks" = list(
			"skills" = list(/datum/skill/magic/arcane = SKILL_LEVEL_EXPERT), // i fear not the man that has practiced a thousand moves one time, but the man that has practiced one move a thousand times
			"spells" = list(/datum/action/cooldown/spell/magicians_brick),
		),
		"Lockpicking Equipment" = list(
			"skills" = list(/datum/skill/misc/lockpicking = SKILL_LEVEL_EXPERT),
			"traits" = list(TRAIT_LIGHT_STEP),
			"r_hand" = /obj/item/lockpickring/mundane,
		),
	)

/datum/advclass/thug/bigman
	name = "Big Fella"
	tutorial = "More akin to a cabbage-fed monster than a normal person, your size and strength are your greatest weapons; though they hardly supplement what's missing of your brains."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED)
	outfit = /datum/outfit/job/roguetown/adventurer/thug/bigman
	subclass_choices = list(
		/datum/class_choice/bigman_means,
		/datum/class_choice/bigman_nickname,
	)
	category_tags = list(CTAG_TOWNER)
	traits_applied = list(TRAIT_SEEPRICES_SHITTY, TRAIT_STEELHEARTED, TRAIT_HARDDISMEMBER)
	cmode_music = 'sound/music/combat_bum.ogg'
	maximum_possible_slots = 1 // i dont want an army of towner thugs
	category_tags = list(CTAG_PILGRIM, CTAG_TOWNER)
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_WIL = 2,
		STATKEY_CON = 5,
		STATKEY_SPD = -4,
		STATKEY_INT = -6,
		STATKEY_PER = -3,
		STATKEY_LCK = -1,
	)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_MASTER,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/mining = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/labor/lumberjacking = SKILL_LEVEL_JOURNEYMAN,
	)
	subclass_virtues = list(
		/datum/virtue/size/giant //it'd be wrong to have a big lad be small woudn' it?
	)

/datum/outfit/job/roguetown/adventurer/thug/bigman/pre_equip(mob/living/carbon/human/H)
	..()
	belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/shortboots
	backr = /obj/item/storage/backpack/rogue/satchel
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	neck = /obj/item/storage/belt/rogue/pouch/coins/poor
	armor = /obj/item/clothing/suit/roguetown/armor/manual/resting/chest/thug //a leather armor.
	shirt = /obj/item/clothing/suit/roguetown/armor/manual/resting/body/thug //a gambeson.
	backpack_contents = list(
				/obj/item/rogueweapon/huntingknife = 1,
				/obj/item/recipe_book/leatherworking = 1,
				/obj/item/rogueweapon/scabbard/sheath = 1
				)
	if(should_wear_femme_clothes(H))
		l_hand = /obj/item/clothing/suit/roguetown/shirt/desertbra //Let's not set our ladies naked roundstart.	...unless we have to. Should be able to toss into skin-armor cosmetic overlay easy enough inround.

/datum/class_choice/bigman_means
	name = "Means"
	options = list( // you are big dumb guy, none of your options give you expert-level weapons skill
		"Hands-On" = list(
			"traits" = list(TRAIT_BASHDOORS, TRAIT_CIVILIZEDBARBARIAN), // deal 200 damage to a door you sprint-charge into
			"gloves" = /obj/item/clothing/gloves/roguetown/bandages, //not weighted
		),
		"Big Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/greataxe, // not steel
			"gloves" = /obj/item/clothing/gloves/roguetown/fingerless,
		),
	)

/datum/class_choice/bigman_nickname
	name = "Nickname"
	desc = "YOU BIG FELLA"
	options = list(
		"Skinny", // Why
		"Fat",
		"Big", // Yes, There is two cases where if someone calls themselves "Boss", we need to explode them.
		"Small",
		"Huge",
		"Little",
		"Thick",
		"Thin",
		"Long",
		"Short",
		"Wide",
		"Slug",
		"Molasses",
		"Stony",
		"Quick",
	)

/datum/class_choice/bigman_nickname/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	H.real_name = "[option] [H.real_name]"
	H.name = "[option] [H.name]"
