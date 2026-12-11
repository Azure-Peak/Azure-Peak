/datum/advclass/wretch/berserker
	name = "Berserker"
	tutorial = "You are a warrior feared for your brutality, dedicated to using your might for your own gain. Might equals right, and you are the reminder of such a saying."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/wretch/berserker
	cmode_music = 'sound/music/cmode/antag/combat_darkstar.ogg'
	class_select_category = CLASS_CAT_WARRIOR
	category_tags = list(CTAG_WRETCH)
	traits_applied = list(TRAIT_STRONGBITE, TRAIT_IGNOREDAMAGESLOWDOWN, TRAIT_NOPAINSTUN, TRAIT_BLOOD_RESISTANCE, TRAIT_RAGE)
	extra_context = "This subclass gains access to the RAGE ability."
	// total of 5 because int gets nuked by 2 similar to barbarian, still better then adv barb for +1
	subclass_stats = list(
		STATKEY_STR = 3,
		STATKEY_CON = 2,
		STATKEY_WIL = 1,
		STATKEY_SPD = 1,
		STATKEY_INT = -2,
	)
	subclass_skills = list(
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/tanning = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,
		/datum/skill/labor/butchering = SKILL_LEVEL_NOVICE,
	)
	subclass_stashed_items = list(
		"Sewing Kit" =	/obj/item/repair_kit,
		"Stashed Funds" = /obj/item/roguecoin/silver/pile/wretchpile,
	)
	subclass_choices = list(
		/datum/class_choice/berserker_defense,
		/datum/class_choice/berserker_violence,
		/datum/class_choice/berserker_punch,
		/datum/class_choice/berserker_weapon,
		/datum/class_choice/berserker_sidearm,
		/datum/class_choice/berserker_helmet,
	)

/datum/outfit/job/roguetown/wretch/berserker/pre_equip(mob/living/carbon/human/H)
	cloak = /obj/item/clothing/cloak/raincloak/furcloak/brown
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	backr = /obj/item/storage/backpack/rogue/satchel
	belt = /obj/item/storage/belt/rogue/leather/rope/upgraded/dark // more wild look + aura
	neck = /obj/item/clothing/neck/roguetown/coif/heavypadding //Used to be a reinforced leather coif, but crit resist kinda leaves your head open to shit
	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/combat = 1, //Steel variant of the hunting knife. Pseudoantagonist-tier, plus an avenue to hack limbs with.
		/obj/item/flashlight/flare/torch/lantern/prelit = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/rope/chain = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot = 1,	//Small health vial
		)
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/warrior]
	if(H.mind)
		H.set_blindness(0)
		H.mind.AddSpell(new /datum/action/cooldown/spell/rage)
		wanted_bounty = new /datum/wanted_bounty/wretch(H)

/datum/class_choice/berserker_defense
	name = "Defense"
	options = list(
		"Light Armor" = list("armor" = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat),
		"Bare Skin" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/manual/resting/chest/berzerker, //light steel maille
			"shirt" = /obj/item/clothing/suit/roguetown/armor/manual/resting/body/berzerker, //fullbody leather armor
		),
	)

// Unarmed focuses on master punching and wrestling moves, Martial gives you two expert weapon skills to be flexible
/datum/class_choice/berserker_violence
	name = "Means of Violence"
	options = list(
		"Unarmed Master" = list( //still incredibly strong btw, apply punch to skull
			"skills" = list(/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT),
			"traits" = list(TRAIT_CIVILIZEDBARBARIAN),
			"gloves" = /obj/item/clothing/gloves/roguetown/bandages/weighted, // apperantly normal barb gets em so for consistency sake
		),
		"Martial Expert", // designed to compete with unarmed by giving you alternatives to approaching fights- only expert
	)

/datum/class_choice/berserker_punch
	name = "Punch"
	requires = list("Means of Violence" = "Unarmed Master")
	options = list(
		"Katar" = list("beltr" = /obj/item/rogueweapon/katar),
		"Knuckledusters" = list("gloves" = /obj/item/clothing/gloves/roguetown/knuckles),
		"Punch Dagger" = list("beltr" = /obj/item/rogueweapon/katar/punchdagger),
	)

/datum/class_choice/berserker_weapon
	name = "Weapon"
	requires = list("Means of Violence" = "Martial Expert")
	options = list(
		"Greatsword" = list( //Actually not a meme anymore
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greatsword/paalloy,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Battle Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"beltr" = /obj/item/rogueweapon/stoneaxe/battle,
		),
		"Grand Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/goden/steel,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Longsword" = list( //Swapped out the falx for this, it's a primary weapon afterall
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"r_hand" = /obj/item/rogueweapon/sword/falx,
		),
	)

/datum/class_choice/berserker_sidearm
	name = "Sidearm"
	requires = list("Means of Violence" = "Martial Expert")
	options = list(
		"Iron Arming Sword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"beltl" = /obj/item/rogueweapon/sword/iron,
		),
		"Iron Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"beltl" = /obj/item/rogueweapon/stoneaxe/woodcut,
		),
		"Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"beltl" = /obj/item/rogueweapon/mace,
		),
	)

/datum/class_choice/berserker_helmet
	name = "Helmet"
	options = list(
		"Berserker's Volfskulle Bascinet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/volfplate/berserker), //Pseudoantagonistic-exclusive. Light AC with an on-wear trait for HELMBITING.
		"Steel Kettle + Wildguard" = list(
			"head" = /obj/item/clothing/head/roguetown/helmet/kettle,
			"mask" = /obj/item/clothing/mask/rogue/wildguard,
		),
	)
