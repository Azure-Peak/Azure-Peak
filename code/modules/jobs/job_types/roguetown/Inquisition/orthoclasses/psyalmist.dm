/datum/advclass/psyaltrist
	name = "Psyaltrist"
	tutorial = "You spent some time with cathedral choirs and psyaltrists. Now you spend your days applying the musical arts to the practical on behalf of His most Holy of Inquisitions."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/psyaltrist
	category_tags = list(CTAG_ORTHODOXIST)
	subclass_languages = list(/datum/language/otavan)
	cmode_music = 'sound/music/combat_psyalmist.ogg'
	subclass_choices = list(
		/datum/class_choice/instrument/psyaltrist,
		/datum/class_choice/psyaltrist_weapon,
		/datum/class_choice/psyaltrist_calling,
	)
	traits_applied = list(
		TRAIT_DODGEEXPERT,
		TRAIT_EMPATH
	)
	subclass_stats = list(
		STATKEY_STR = 1,
		STATKEY_WIL = 1,
		STATKEY_SPD = 3,
	)
	subclass_skills = list(
		/datum/skill/misc/music = SKILL_LEVEL_MASTER,
		/datum/skill/magic/holy = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/sewing = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/cooking = SKILL_LEVEL_APPRENTICE
	)
	subclass_stashed_items = list(
		"The Book" = /obj/item/book/rogue/bibble/psy
	)

/datum/outfit/job/roguetown/psyaltrist
	job_bitflag = BITFLAG_HOLY_WARRIOR

/datum/outfit/job/roguetown/psyaltrist/pre_equip(mob/living/carbon/human/H)
	..()
	head = /obj/item/clothing/head/roguetown/helmet/leather/chapeau
	neck = /obj/item/clothing/neck/roguetown/leather
	armor = /obj/item/clothing/suit/roguetown/armor/leather/studded/psyaltrist
	backl = /obj/item/storage/backpack/rogue/satchel/otavan
	cloak = /obj/item/clothing/cloak/psyaltrist
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/inq
	gloves = /obj/item/clothing/gloves/roguetown/otavan/psygloves
	wrists = /obj/item/clothing/neck/roguetown/psicross/silver
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan
	shoes = /obj/item/clothing/shoes/roguetown/boots/psydonboots
	belt = /obj/item/storage/belt/rogue/leather/tossbelt/blade/black/silver/psy/preblessed
	beltr = /obj/item/storage/belt/rogue/pouch/coins/mid
	id = /obj/item/clothing/ring/signet/psy
	backpack_contents = list(
		/obj/item/roguekey/inquisitionmanor = 1,
		/obj/item/paper/inqslip/arrival/ortho = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/silver/psy,
		/obj/item/rogueweapon/scabbard/sheath
		)

	change_origin(H, /datum/virtue/origin/otava, "Holy order")

/datum/class_choice/psyaltrist_calling
	name = "Calling"
	options = list(
		"Devotion" = list("stats" = list(STATKEY_SPD = -1), "desc" = "T2 miracles and T1 Bard."),
		"Inspiration" = list("stats" = list(STATKEY_SPD = -2), "desc" = "T2 Bard and T1 miracles with slower Devotion regen."),
	)

/datum/class_choice/psyaltrist_calling/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	. = ..()
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	var/datum/inspiration/I = new /datum/inspiration(H)
	if(option == "Inspiration")
		C.grant_miracles(H, cleric_tier = CLERIC_T1, passive_gain = CLERIC_REGEN_WEAK, devotion_limit = CLERIC_REQ_1)
		I.grant_inspiration(H, bard_tier = BARD_T2)
		H.mind?.AddSpell(new /datum/action/cooldown/spell/projectile/vicious_mockery)
		return
	C.grant_miracles(H, cleric_tier = CLERIC_T2, passive_gain = CLERIC_REGEN_MINOR, devotion_limit = CLERIC_REQ_2)
	I.grant_inspiration(H, bard_tier = BARD_T1)

/datum/class_choice/psyaltrist_weapon
	name = "Weapon"
	desc = "TAKE UP PSYDON'S ARMS."
	options = list(
		"Psydonic Shortsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/short/silver/psy,
			"l_hand" = /obj/item/rogueweapon/scabbard/sword,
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
