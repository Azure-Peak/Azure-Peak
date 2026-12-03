// WOE: SPELLBLADE DODGE EXPERT POLEARM BUILD UPON YE.
/datum/advclass/wretch/pariah
	name = "Black Oaken Pariah"
	tutorial = "Most of the Oaks have long made peace with the status quo of Azuria. The Azurians have won, they outnumber the elves eight to one, and they will hold the throne, for now, and further conflicts will only lead to the destruction of the Rossans. Not you, however. Carrying the pure determination and skills not seen in the rest of the Oaks, you have seceded and taken your training of the arcyne and martial beyond the others would teach. The lineage of Rosawood is the true ruler of Azuria, and the holy land shall be shepherded by the wise rule of the Rossan elves, the kinsmen of the Taricheans of old. Remember the twins! Death to the tyrant! Death to the kinslayer!"
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_BLACKOAK)
	outfit = /datum/outfit/job/roguetown/wretch/pariah
	cmode_music = 'sound/music/combat_blackoak.ogg'
	maximum_possible_slots = 1
	class_select_category = CLASS_CAT_RACIAL
	category_tags = list(CTAG_WRETCH)
	traits_applied = list(TRAIT_AZURENATIVE, TRAIT_OUTDOORSMAN, TRAIT_ARCYNE, TRAIT_WOODWALKER, TRAIT_EXPERT_HUNTER)
	//lower-than-avg stats for wretch but their traits are insanely good
	subclass_stats = list(
		STATKEY_INT = 1,
		STATKEY_PER = 1,
		STATKEY_SPD = 1, // 7 Weight if we consider the added +1 when selecting armor.
		STATKEY_CON = 1,
		STATKEY_WIL = 1,
	)
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 0, "minor" = 0, "utilities" = 5)
	subclass_languages = list(/datum/language/oldazurian)
	subclass_skills = list(
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT, //Why the fuck did the treeclimber role have worse skills than THE KNIGHTS?
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/carpentry = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/sewing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/tanning = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/farming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/arcane = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_NOVICE,
	)
	subclass_stashed_items = list(
		"Sewing Kit" =	/obj/item/repair_kit,
		"Stashed Funds" = /obj/item/roguecoin/silver/pile/wretchpile,
	)
	extra_context = "This class is restricted to the Elf and Half-Elf species."
	subclass_choices = list(
		/datum/class_choice/pariah_helm,
		/datum/class_choice/pariah_armor,
		/datum/class_choice/pariah_blade_weapon,
		/datum/class_choice/pariah_phalangite_weapon,
		/datum/class_choice/pariah_macebearer_weapon,
	)


/datum/outfit/job/roguetown/wretch/pariah

/datum/outfit/job/roguetown/wretch/pariah/pre_equip(mob/living/carbon/human/H)
	..()
	H.adjust_blindness(-3)
	shoes = /obj/item/clothing/shoes/roguetown/boots/elven_boots
	cloak = /obj/item/clothing/cloak/forrestercloak
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	gloves = /obj/item/clothing/gloves/roguetown/elven_gloves
	belt = /obj/item/storage/belt/rogue/leather/black
	backl = /obj/item/storage/backpack/rogue/satchel/black
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hatanga
	pants = /obj/item/clothing/under/roguetown/trou/leather
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/elvish
	backpack_contents = list(
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/flashlight/flare/torch/lantern/prelit = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot = 1,
		/obj/item/rogueweapon/spellbook = 1,
		/obj/item/chalk = 1,
		)

	to_chat(H, span_warning("You start with Bind Weapon. Remember to Bind your weapon so you can use your abilities and build up Arcyne Momentum."))

	var/spellblade_chant_selected = prompt_spellblade_choice(H, get_spellblade_chant_html(src, H, "blackoak"))
	var/datum/spellblade_chant/chant = GLOB.spellblade_chants[spellblade_chant_selected]
	chant.apply_chant(H)
	given_class_answers = list("Chant" = spellblade_chant_selected)

	if(H.mind)
		wanted_bounty = new /datum/wanted_bounty/wretch(H)

/datum/class_choice/pariah_helm
	name = "Helm"
	slot = "head"
	options = list(
		"Woad Elven Helm" = /obj/item/clothing/head/roguetown/helmet/heavy/elven_helm,
		"Woad Elven Barbute" = /obj/item/clothing/head/roguetown/helmet/heavy/elven_helm/light,
		"Elven Barbute" = /obj/item/clothing/head/roguetown/helmet/elvenbarbute/blackoak,
		"Winged Elven Barbute" = /obj/item/clothing/head/roguetown/helmet/elvenbarbute/winged/blackoak,
	)

/datum/class_choice/pariah_armor
	name = "Armor"
	options = list(
		"Haste" = list(
			"traits" = list(TRAIT_DODGEEXPERT),
			"stats" = list(STATKEY_SPD = 1),
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/elven,
			"desc" = "Light armor",
		),
		"Heritage" = list(
			"traits" = list(TRAIT_MEDIUMARMOR),
			"stats" = list(STATKEY_WIL = 1, STATKEY_CON = 1),
			"armor" = /obj/item/clothing/suit/roguetown/armor/plate/elven_plate,
			"desc" = "Medium armor",
		),
	)

/datum/class_choice/pariah_blade_weapon
	name = "Blade Weapon"
	requires = list("Chant" = "blade")
	options = list(
		"Elvish Longsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/long/elvish,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"backr" = /obj/item/rogueweapon/shield/wood,
		),
		"Elvish Sabre" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/sword/sabre/elf,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"backr" = /obj/item/rogueweapon/shield/wood,
		),
		"Elvish Curveblade" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greatsword/elvish,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Elvish Dirk" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/elvish,
			"backr" = /obj/item/rogueweapon/shield/wood,
		),
	)

/datum/class_choice/pariah_phalangite_weapon
	name = "Phalangite Weapon"
	requires = list("Chant" = "phalangite")
	options = list(
		"Elvish Glaive" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/halberd/glaive/elvish,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)

/datum/class_choice/pariah_macebearer_weapon
	name = "Macebearer Weapon"
	requires = list("Chant" = "macebearer")
	options = list(
		"Steel Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/steel,
			"backr" = /obj/item/rogueweapon/shield/wood,
		),
		"Steel Warhammer" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/warhammer/steel,
			"backr" = /obj/item/rogueweapon/shield/wood,
		),
		"Grand Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/goden/steel,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Battle Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/stoneaxe/battle,
			"backr" = /obj/item/rogueweapon/shield/wood,
		),
		"Steel Greataxe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greataxe/steel,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)
