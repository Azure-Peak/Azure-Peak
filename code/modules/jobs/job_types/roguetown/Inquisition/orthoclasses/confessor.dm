/datum/advclass/confessor
	name = "Confessor"
	tutorial = "Psydonite hunters, unmatched in the fields of subterfuge and investigation. There is no suspect too powerful to investigate, no room too guarded to infiltrate, and no weakness too hidden to exploit."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/confessor
	category_tags = list(CTAG_ORTHODOXIST)
	subclass_languages = list(/datum/language/otavan)
	cmode_music = 'sound/music/cmode/antag/combat_deadlyshadows.ogg'
	subclass_choices = list(
		/datum/class_choice/confessor_underlayer,
		/datum/class_choice/confessor_weapon,
		/datum/class_choice/confessor_bow,
		/datum/class_choice/confessor_light_munitions,
		/datum/class_choice/psydonic_munitions,
	)
	traits_applied = list(
		TRAIT_DODGEEXPERT,
		TRAIT_BLACKBAGGER,
		TRAIT_PERFECT_TRACKER,
		TRAIT_PSYDONITE
	)
	subclass_stats = list(
		STATKEY_SPD = 3,
		STATKEY_WIL = 3,
		STATKEY_PER = 2,
		STATKEY_STR = -1
	)
	subclass_stashed_items = list(
		"Wax Putty I" = /obj/item/waxputty,
		"Wax Putty II" = /obj/item/waxputty,
		"Wax Putty III" = /obj/item/waxputty,
	)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN, //Should rely on the seizing garrote to properly subdue foes.
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/medicine = SKILL_LEVEL_JOURNEYMAN, //Ensures that captured individuals are less likely to die, if subdued with harsher force.
		/datum/skill/misc/sneaking = SKILL_LEVEL_MASTER,
		/datum/skill/misc/lockpicking = SKILL_LEVEL_MASTER,
		/datum/skill/misc/tracking = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/crossbows = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/traps = SKILL_LEVEL_JOURNEYMAN
	)
	subclass_stashed_items = list(
		"The Book" = /obj/item/book/rogue/bibble/psy
	)

/datum/outfit/job/roguetown/confessor
	job_bitflag = BITFLAG_HOLY_WARRIOR

/datum/outfit/job/roguetown/confessor/pre_equip(mob/living/carbon/human/H, visualsOnly)
	..()
	head = /obj/item/clothing/head/roguetown/roguehood/psydon/confessor
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/confessor
	cloak = /obj/item/storage/backpack/rogue/satchel/beltpack
	wrists = /obj/item/clothing/neck/roguetown/psicross/silver
	gloves = /obj/item/clothing/gloves/roguetown/otavan/psygloves
	neck = /obj/item/clothing/neck/roguetown/gorget
	backr = /obj/item/storage/backpack/rogue/satchel/otavan
	belt = /obj/item/storage/belt/rogue/leather/tossbelt/blade/black/silver/psy/preblessed
	beltr = /obj/item/storage/belt/rogue/pouch/coins/mid
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan
	shoes = /obj/item/clothing/shoes/roguetown/boots/psydonboots
	mask = /obj/item/clothing/mask/rogue/facemask/steel/confessor
	id = /obj/item/clothing/ring/signet/psy
	backpack_contents = list(
		/obj/item/roguekey/inquisitionmanor = 1,
		/obj/item/rope/inqarticles/inquirycord = 1,
		/obj/item/lockpickring/mundane = 1,
		/obj/item/clothing/head/inqarticles/blackbag = 1,
		/obj/item/inqarticles/garrote = 1,
		/obj/item/grapplinghook = 1,
		/obj/item/paper/inqslip/arrival/ortho = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/silver/psy = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1
		)

	add_verb(H, /mob/living/carbon/human/proc/faith_test)
	add_verb(H, /mob/living/carbon/human/proc/torture_victim)

	change_origin(H, /datum/virtue/origin/otava, "Holy order")

/datum/class_choice/confessor_underlayer
	name = "Underlayer"
	desc = "TAKE UP PSYDON'S VESTMENTS."
	slot = "shirt"
	options = list(
		"Inquisitorial Leather Tunic" = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/inq,
		"Cuir-Bouilli Vest" = /obj/item/clothing/suit/roguetown/armor/leather/studded/cuirbouilli,
	)

/datum/class_choice/confessor_weapon
	name = "Weapon"
	desc = "TAKE UP PSYDON'S ARMS."
	options = list(
		"Psydonic Rapier" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/rapier/silver/psy,
			"l_hand" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Psydonic Shortsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/short/silver/psy,
			"l_hand" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Psydonic Tomahawk" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/stoneaxe/handaxe/silver/psy,
		),
		"Psydonic Handmace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/cudgel/psy,
		),
		"Psydonic Flanged Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/cudgel/flanged/silver/psy,
		),
		"Psydonic Whip" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/whip/silver/psy,
		),
	)

/datum/class_choice/confessor_bow
	name = "Bow"
	desc = "TAKE UP PSYDON'S ARCAGE."
	options = list(
		"Slurbow" = list(
			"desc" = "Lesser Damage, Rapid & Accurate",
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/slurbow,
		),
		"Crossbow" = list(
			"desc" = "Access To Special Bolts",
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow,
		),
	)

/datum/class_choice/confessor_light_munitions
	name = "Light Munitions"
	desc = "TAKE UP PSYDON'S MISSILES."
	requires = list("Bow" = "Slurbow")
	options = list(
		"Light Bolts" = list("desc" = "Steel-Tipped", "beltl" = /obj/item/quiver/bolt/light),
		"Light Sunderbolts" = list("desc" = "Silver-Tipped, Halved Damage", "beltl" = /obj/item/quiver/bolt/lightholy),
	)
