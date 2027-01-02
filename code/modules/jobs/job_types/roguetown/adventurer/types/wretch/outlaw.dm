/datum/advclass/wretch/outlaw
	name = "Outlaw"
	tutorial = "You are the person folk fear at night - use your cunning and speed to strike fast and get out with your spoils before anyone notices."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/wretch/outlaw
	cmode_music = 'sound/music/cmode/antag/combat_cutpurse.ogg'
	class_select_category = CLASS_CAT_ROGUE
	category_tags = list(CTAG_WRETCH)
	subclass_languages = list(/datum/language/thievescant)
	traits_applied = list(TRAIT_DODGEEXPERT, TRAIT_MEDIUMARMOR, TRAIT_GRAVEROBBER) //Doubt you have much to say about robbing graves
	extra_context = "Fleet-Footed grants Light Steps and +1 to Sneaking, Marksmanship grants +1 PERCEPTION and +1 to Crossbows, Athleticism grants +1 CONSTITUTION and +1 to Athletics, Night-Burglar grants Night Vision and +1 to Lockpicking, Master-Tracker grants Perfect Tracker + Sleuth and +1 to Tracking, Dualist grants Dual-Wielder and Guarded (Deceiving Meekness)."
	subclass_stats = list(
		STATKEY_SPD = 3,
		STATKEY_WIL = 2,
		STATKEY_PER = 1
	)
	subclass_stashed_items = list(
		"Wax Putty I" = /obj/item/waxputty,
		"Wax Putty II" = /obj/item/waxputty,
		"Wax Putty III" = /obj/item/waxputty,
	)
	subclass_skills = list(
		/datum/skill/misc/tracking = SKILL_LEVEL_MASTER,
		/datum/skill/combat/crossbows = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_LEGENDARY,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_MASTER,
		/datum/skill/misc/lockpicking = SKILL_LEVEL_MASTER,
		/datum/skill/craft/traps = SKILL_LEVEL_MASTER,
	)
	subclass_stashed_items = list(
		"Sewing Kit" =	/obj/item/repair_kit,
		"Stashed Funds" = /obj/item/roguecoin/silver/pile/wretchpile,
	)
	subclass_choices = list(
		/datum/class_choice/outlaw_weapon,
		/datum/class_choice/outlaw_ranged,
		/datum/class_choice/outlaw_talent,
	)

/datum/outfit/job/roguetown/wretch/outlaw/pre_equip(mob/living/carbon/human/H)
	..()
	head = /obj/item/clothing/head/roguetown/helmet/kettle
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	cloak = /obj/item/clothing/cloak/tabard/stabard/dungeon
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	backl = /obj/item/storage/backpack/rogue/satchel/short
	belt = /obj/item/storage/belt/rogue/leather/tossbelt/blade/black/steel
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	neck = /obj/item/clothing/neck/roguetown/coif/heavypadding
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	mask = /obj/item/clothing/mask/rogue/ragmask/black
	backpack_contents = list(
		/obj/item/lockpickring/mundane = 1,
		/obj/item/flashlight/flare/torch/lantern/prelit = 1,
		/obj/item/rope/chain = 1,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot = 1,	//Small health vial
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1
		)
	if(H.mind)
		H.set_blindness(0)
		wanted_bounty = new /datum/wanted_bounty/wretch(H)

/datum/class_choice/outlaw_weapon
	name = "Weapon"
	options = list(
		"Rapier" = list("skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT), "beltl" = /obj/item/rogueweapon/scabbard/sword, "l_hand" = /obj/item/rogueweapon/sword/rapier),
		"Parrying Dagger" = list("beltl" = /obj/item/rogueweapon/scabbard/sheath, "r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying),
		"Whip" = list("skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT), "l_hand" = /obj/item/rogueweapon/whip),
	)

/datum/class_choice/outlaw_ranged
	name = "Bow"
	options = list(
		"Slurbow" = list("backr" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/slurbow, "beltr" = /obj/item/quiver/bolt/light),
		"Crossbow" = list("backr" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow, "beltr" = /obj/item/quiver/bolt/standard),
	)

/datum/class_choice/outlaw_talent
	name = "Talent"
	options = list(
		"Fleet-Footed" = list("skills" = list(/datum/skill/misc/sneaking = SKILL_LEVEL_LEGENDARY), "traits" = list(TRAIT_LIGHT_STEP)),
		"Marksmanship" = list("skills" = list(/datum/skill/combat/crossbows = SKILL_LEVEL_LEGENDARY), "stats" = list(STATKEY_PER = 1)),
		"Athleticism" = list("skills" = list(/datum/skill/misc/athletics = SKILL_LEVEL_MASTER), "stats" = list(STATKEY_CON = 1)),
		"Night-Burglar" = list("skills" = list(/datum/skill/misc/lockpicking = SKILL_LEVEL_LEGENDARY), "traits" = list(TRAIT_DARKVISION)),
		"Master-Tracker" = list("skills" = list(/datum/skill/misc/tracking = SKILL_LEVEL_LEGENDARY), "traits" = list(TRAIT_PERFECT_TRACKER)),
		"Dualist" = list("traits" = list(TRAIT_DUALWIELDER)), //Yes the typo is intentional
	)

/datum/class_choice/outlaw_talent/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	if(option != "Dualist")
		return
	ADD_TRAIT(H, TRAIT_DECEIVING_MEEKNESS, TRAIT_VIRTUE)
	add_verb(H, list(
		/mob/living/carbon/human/proc/toggle_descriptors,
		/mob/living/carbon/human/proc/emote_ffsalute,
		/mob/living/carbon/human/proc/toggle_guarded,
	))

//Keep it as is from now on, this is kind of overbloated as it be but the entire point of this class is catchall no good doer (speed).
//It is mostly reverted to how it originally was with some boons to not be worse than heretic spy (that is limited, this is not).
//Kettle and Hardened Leather should be maintained in spite of the medium armour it's more there as an option.
//A true hybrid of Melee and Ranged (Xbow / Tossblades)
