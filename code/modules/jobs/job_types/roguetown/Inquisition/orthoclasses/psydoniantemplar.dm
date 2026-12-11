/datum/advclass/psydoniantemplar // A templar, but for the Inquisition
	name = "Adjudicator"
	tutorial = "Psydonite knights, clad in fluted chainmaille and blessed with the capacity to invoke lesser \
	miracles. In lieu of greater miracles and rituals, they compensate through martial discipline and blessed weaponry."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/psydoniantemplar
	category_tags = list(CTAG_ORTHODOXIST)
	subclass_languages = list(/datum/language/otavan)
	cmode_music = 'sound/music/templarofpsydonia.ogg'
	subclass_choices = list(
		/datum/class_choice/psydoniantemplar_helm,
		/datum/class_choice/psydoniantemplar_weapon,
	)
	traits_applied = list(TRAIT_HEAVYARMOR)
	subclass_stats = list(
		STATKEY_WIL = 3,
		STATKEY_CON = 3,
		STATKEY_STR = 2
	)
	subclass_skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/crossbows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/bows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/magic/holy = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
	)
	subclass_stashed_items = list(
		"The Book" = /obj/item/book/rogue/bibble/psy
	)

/datum/outfit/job/roguetown/psydoniantemplar
	job_bitflag = BITFLAG_HOLY_WARRIOR

/datum/outfit/job/roguetown/psydoniantemplar/pre_equip(mob/living/carbon/human/H)
	..()
	armor = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/ornate
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/inq
	wrists = /obj/item/clothing/wrists/roguetown/bracers/chain
	cloak = /obj/item/clothing/cloak/tabard/psydontabard
	gloves = /obj/item/clothing/gloves/roguetown/chain/psydon
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	pants = /obj/item/clothing/under/roguetown/chainlegs
	backr = /obj/item/storage/backpack/rogue/satchel/otavan
	shoes = /obj/item/clothing/shoes/roguetown/boots/psydonboots
	belt = /obj/item/storage/belt/rogue/leather/black
	beltr = /obj/item/storage/belt/rogue/pouch/coins/mid
	id = /obj/item/clothing/neck/roguetown/psicross/silver
	backpack_contents = list(
		/obj/item/roguekey/inquisitionmanor = 1,
		/obj/item/paper/inqslip/arrival/ortho = 1,
		/obj/item/rogueweapon/huntingknife/idagger/stake/inq = 1,
		/obj/item/clothing/ring/signet/psy = 1
		)

	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T2, passive_gain = CLERIC_REGEN_WEAK, devotion_limit = CLERIC_REQ_2) //Capped to T2 miracles. ENDURE. WITH RESPITE.

	change_origin(H, /datum/virtue/origin/otava, "Holy order")

/datum/class_choice/psydoniantemplar_helm
	name = "Helmet"
	desc = "TAKE UP PSYDON'S HELMS."
	slot = "head"
	options = list(
		"Psydonic Barbute" = /obj/item/clothing/head/roguetown/helmet/heavy/ornate/barbute,
		"Psydonic Sallet" = /obj/item/clothing/head/roguetown/helmet/heavy/ornate/sallet,
		"Psydonic Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/ornate/armet,
		"Psydonic Bucket Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/ornate/bucket,
		"Psydonic Armet with Greatplume" = /obj/item/clothing/head/roguetown/helmet/heavy/ornate/knight/greatplume,
		"Psydonic Volfskulle Bascinet" = /obj/item/clothing/head/roguetown/helmet/heavy/ornate/volfhelm,
	)

/datum/class_choice/psydoniantemplar_weapon
	name = "Weapon"
	desc = "TAKE UP PSYDON'S ARMS."
	options = list(
		"Psydonic Longsword + Shield" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/long/silver/psy,
			"backl" = /obj/item/rogueweapon/shield/tower/metal,
			"beltl" = /obj/item/rogueweapon/scabbard/sword/noble,
		),
		"Psydonic Broadsword + Shield" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/long/broadsword/silver/psy,
			"backl" = /obj/item/rogueweapon/shield/tower/metal,
			"beltl" = /obj/item/rogueweapon/scabbard/sword/noble,
		),
		"Psydonic Greatsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greatsword/silver/psy,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Psydonic Executioners Sword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/long/exe/silver/psy,
			"beltl" = /obj/item/rogueweapon/scabbard/sword/noble,
		),
		"Psydonic War Axe + Shield" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/stoneaxe/battle/silver/psy,
			"backl" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Psydonic Whip + Shield" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/whip/silver/psy,
			"backl" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Psydonic Flail + Shield" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/flail/sflail/silver/psy,
			"backl" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Psydonic Flanged Mace + Shield" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/cudgel/flanged/silver/psy,
			"backl" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Psydonic Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/goden/psy,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Psydonic Halberd + Arming Sword" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/halberd/silver/psy,
			"l_hand" = /obj/item/rogueweapon/sword/silver/psy,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
			"beltl" = /obj/item/rogueweapon/scabbard/sword/noble,
		),
		"Psydonic Spear + Flanged Mace" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/spear/silver/psy,
			"l_hand" = /obj/item/rogueweapon/mace/cudgel/flanged/silver/psy,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Psydonic Poleaxe + Shortsword" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greataxe/steel/knight/silver/psy,
			"l_hand" = /obj/item/rogueweapon/sword/short/silver/psy,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
			"beltl" = /obj/item/rogueweapon/scabbard/sword/noble,
		),
	)
