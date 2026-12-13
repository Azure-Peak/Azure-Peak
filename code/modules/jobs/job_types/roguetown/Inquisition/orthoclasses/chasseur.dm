/datum/advclass/chasseur
	name = "Chasseur"
	tutorial = "Psydonite skirmishers, clad in fluted steel and armed with the crossbow. A unique set of specialists, \
	considering their origins in the bowels of the militari-du-país' karst regiments."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/chasseur
	category_tags = list(CTAG_ORTHODOXIST)
	subclass_languages = list(/datum/language/otavan)
	cmode_music = 'sound/music/templarofpsydonia.ogg'
	subclass_choices = list(
		/datum/class_choice/chasseur_weapon,
		/datum/class_choice/chasseur_bow,
		/datum/class_choice/psydonic_munitions,
	)
	traits_applied = list(
		TRAIT_MEDIUMARMOR,
		TRAIT_PSYDONITE
	)
	subclass_stats = list(
		STATKEY_PER = 3,
		STATKEY_STR = 2,
		STATKEY_INT = 2
	)
	subclass_skills = list(
		/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/riding = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/traps = SKILL_LEVEL_APPRENTICE
	)
	subclass_stashed_items = list(
		"The Book" = /obj/item/book/rogue/bibble/psy
	)

/datum/outfit/job/roguetown/chasseur
	job_bitflag = BITFLAG_HOLY_WARRIOR

/datum/outfit/job/roguetown/chasseur/pre_equip(mob/living/carbon/human/H, visualsOnly)
	..()
	head = /obj/item/clothing/head/roguetown/helmet/heavy/ornate/sallet
	head_decor = list(/obj/item/clothing/head/roguetown/headband/bloodied)
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate
	chest_decor = list(/obj/item/clothing/cloak/tabard/psydontabard)
	shirt = /obj/item/clothing/suit/roguetown/armor/leather/studded/cuirbouilli
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	gloves = /obj/item/clothing/gloves/roguetown/chain/psydon
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full
	pants = /obj/item/clothing/under/roguetown/chainlegs
	cloak = /obj/item/storage/backpack/rogue/satchel/beltpack
	shoes = /obj/item/clothing/shoes/roguetown/boots/psydonboots
	belt = /obj/item/storage/belt/rogue/leather/black
	beltr = /obj/item/rogueweapon/shield/buckler
	backr = /obj/item/storage/backpack/rogue/satchel/otavan
	id = /obj/item/clothing/neck/roguetown/psicross/silver
	backpack_contents = list(
		/obj/item/roguekey/inquisitionmanor = 1,
		/obj/item/paper/inqslip/arrival/ortho = 1,
		/obj/item/storage/belt/rogue/pouch/coins/mid = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/silver/psy = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/clothing/ring/signet/psy = 1
		)

	change_origin(H, /datum/virtue/origin/otava, "Holy order")

/datum/class_choice/chasseur_weapon
	name = "Weapon"
	desc = "TAKE UP PSYDON'S ARMS."
	options = list(
		"Psydonic Arming Sword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/silver/psy,
			"l_hand" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Psydonic Shortsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/short/silver/psy,
			"l_hand" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Psydonic War Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/stoneaxe/battle/silver/psy,
			"belt" = /obj/item/storage/belt/rogue/leather/tossbelt/tomahawk/black/psy,
		),
	)

/datum/class_choice/chasseur_bow
	name = "Bow"
	desc = "TAKE UP PSYDON'S ARCAGE."
	options = list(
		"Crossbow" = list(
			"desc" = "Access To Special Bolts",
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow,
		),
		"Siegebow" = list(
			"desc" = "Greater Damage, Structurebreaker",
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/heavy,
			"beltl" = /obj/item/quiver/bolt/heavy/stake,
		),
	)

/datum/class_choice/psydonic_munitions
	name = "Munitions"
	desc = "TAKE UP PSYDON'S MISSILES."
	requires = list("Bow" = "Crossbow")
	options = list(
		"Bolts" = list("desc" = "Steel-Tipped", "beltl" = /obj/item/quiver/bolt/standard),
		"Sunderbolts" = list("desc" = "Silver-Tipped, Halved Damage", "beltl" = /obj/item/quiver/bolt/holy),
		"Pyrobolts" = list("desc" = "Incendiary-Tipped, Minimal Damage", "beltl" = /obj/item/quiver/bolt/pyro),
	)
