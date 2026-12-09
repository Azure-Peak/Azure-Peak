/datum/advclass/sfighter
	name = "Battlemaster"
	tutorial = "You are a seasoned weapon specialist, clad in maille, with years of experience in warfare and battle under your belt."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/adventurer/sfighter
	cmode_music = 'sound/music/cmode/adventurer/combat_outlander2.ogg'
	traits_applied = list(TRAIT_STEELHEARTED, TRAIT_MEDIUMARMOR)
	class_select_category = CLASS_CAT_WARRIOR
	category_tags = list(CTAG_ADVENTURER, CTAG_COURTAGENT, CTAG_LICKER_WRETCH)
	townie_contract_gate_exempt = TRUE
	townie_contract_gate_hide_in_list = TRUE
	subclass_choices = list(
		/datum/class_choice/battlemaster_weapon,
		/datum/class_choice/battlemaster_armor,
	)
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_WIL = 1,
		STATKEY_CON = 2,
	)
	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/axes = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/shields = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/adventurer/sfighter/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You are a seasoned weapon specialist, clad in maille, with years of experience in warfare and battle under your belt."))
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/warrior]
	H.set_blindness(0)
	belt = /obj/item/storage/belt/rogue/leather
	backl = /obj/item/storage/backpack/rogue/satchel
	beltl = /obj/item/storage/belt/rogue/pouch/coins/poor
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots
	cloak = /obj/item/clothing/cloak/raincloak/furcloak/brown
	backpack_contents = list(
		/obj/item/flashlight/flare/torch = 1,
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1
		)

/datum/class_choice/battlemaster_weapon
	name = "Weapon"
	options = list(
		"Steel Shortsword & Iron Shield" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT, /datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN),
			"backr" = /obj/item/rogueweapon/shield/iron,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"r_hand" = /obj/item/rogueweapon/sword/short,
		),
		"Arming Sword & Wooden Shield" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT, /datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"backr" = /obj/item/rogueweapon/shield/wood,
			"r_hand" = /obj/item/rogueweapon/sword,
		),
		"Longsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT, /datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN),
			"backr" = /obj/item/rogueweapon/sword/long,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Stecher" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT, /datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN),
			"backr" = /obj/item/rogueweapon/sword/long/ap,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Steel Broadsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT, /datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN),
			"backr" = /obj/item/rogueweapon/sword/long/broadsword/steel,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Battle Axe & Wooden Shield" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT, /datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN),
			"backr" = /obj/item/rogueweapon/shield/wood,
			"beltr" = /obj/item/rogueweapon/stoneaxe/battle,
		),
		"Steel Mace & Iron Shield" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT, /datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/rogueweapon/mace/steel, //All the other weapons are steel too.
			"backr" = /obj/item/rogueweapon/shield/iron,
		),
		"Flail & Iron Shield" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT, /datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/rogueweapon/flail/sflail,
			"backr" = /obj/item/rogueweapon/shield/iron,
		),
		"Billhook" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/spear/billhook,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Greatflail" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/flail/peasantwarflail/iron,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)

/datum/class_choice/battlemaster_armor
	name = "Armor"
	options = list(
		"Chainmaille Set" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/chainmail/iron,
			"shirt" = /obj/item/clothing/suit/roguetown/shirt/tunic/random, //giving them something to wear under their armors
			"pants" = /obj/item/clothing/under/roguetown/chainlegs/iron,
			"neck" = /obj/item/clothing/neck/roguetown/chaincoif/iron,
			"gloves" = /obj/item/clothing/gloves/roguetown/chain/iron,
		),
		"Iron Breastplate" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron,
			"neck" = /obj/item/clothing/neck/roguetown/coif/heavypadding,
			"shirt" = /obj/item/clothing/suit/roguetown/shirt/tunic/random,
			"pants" = /obj/item/clothing/under/roguetown/splintlegs,
			"gloves" = /obj/item/clothing/gloves/roguetown/angle,
		),
		"Gambeson & Helmet" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/gambeson,
			"neck" = /obj/item/clothing/neck/roguetown/coif/padded, //neck cover
			"shirt" = /obj/item/clothing/suit/roguetown/shirt/tunic/random,
			"wrists" = /obj/item/clothing/wrists/roguetown/bracers/splint, //adding it since this set feels far too weak compared to the other two, gets one helmet and arm cover at least
			"pants" = /obj/item/clothing/under/roguetown/trou/leather,
			"head" = /obj/item/clothing/head/roguetown/helmet/kettle,
			"gloves" = /obj/item/clothing/gloves/roguetown/angle,
		),
		"Light Raneshi Armor" = list(
			"shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/raneshen,
			"pants" = /obj/item/clothing/under/roguetown/trou/leather/pontifex/raneshen,
			"head" = /obj/item/clothing/head/roguetown/roguehood/shalal/hijab,
			"gloves" = /obj/item/clothing/gloves/roguetown/angle,
		),
	)

/datum/advclass/sfighter/duelist
	name = "Duelist"
	tutorial = "You are an esteemed swordsman who foregoes armor in exchange for a more nimble fighting style."
	outfit = /datum/outfit/job/roguetown/adventurer/duelist
	cmode_music = 'sound/music/cmode/adventurer/combat_outlander2.ogg'
	traits_applied = list(TRAIT_STEELHEARTED, TRAIT_DODGEEXPERT)
	subclass_virtues = list(
		/datum/virtue/combat/guarded
	)
	subclass_choices = list(
		/datum/class_choice/duelist_weapon,
		/datum/class_choice/duelist_armor,
	)
	subclass_stats = list(
		STATKEY_INT = 2,
		STATKEY_STR = 1,
		STATKEY_WIL = 1,
		STATKEY_SPD = 1,
	)
	subclass_skills = list(
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/shields = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/adventurer/duelist/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You are an esteemed swordsman who foregoes armor in exchange for a more nimble fighting style."))
	H.set_blindness(0)
	head = /obj/item/clothing/head/roguetown/duelhat
	neck = /obj/item/clothing/neck/roguetown/gorget
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots
	backl = /obj/item/storage/backpack/rogue/satchel
	belt = /obj/item/storage/belt/rogue/leather
	backpack_contents = list(
		/obj/item/flashlight/flare/torch = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1
		)

/datum/class_choice/duelist_weapon
	name = "Weapon"
	options = list(
		"Rapier & Parrying Dagger" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT, /datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN), //So it actually parries with said dagger.
			"l_hand" = /obj/item/rogueweapon/sword/rapier,
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying,
			"backr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Sabre & Buckler" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"l_hand" = /obj/item/rogueweapon/sword/sabre,
			"r_hand" = /obj/item/rogueweapon/shield/buckler,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Messer & Buckler" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"l_hand" = /obj/item/rogueweapon/sword/short/messer/duelist,
			"r_hand" = /obj/item/rogueweapon/shield/buckler,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Dagger & Parrying Dagger" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT),
			"l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel,
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath,
		),
		"Dual Wield Shortswords" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"traits" = list(TRAIT_DUALWIELDER),
			"l_hand" = /obj/item/rogueweapon/sword/short,
			"r_hand" = /obj/item/rogueweapon/sword/short,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"beltl" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Seax" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT, /datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN),
			"l_hand" = /obj/item/rogueweapon/huntingknife/combat,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath,
		),
	)

/datum/class_choice/duelist_armor
	name = "Armor"
	options = list(
		"Classical Set" = list(
			"mask" = /obj/item/clothing/mask/rogue/duelmask,
			"cloak" = /obj/item/clothing/cloak/half,
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather,
			"shirt" = /obj/item/clothing/suit/roguetown/shirt/undershirt/black,
			"gloves" = /obj/item/clothing/gloves/roguetown/fingerless_leather,
		),
		"Cuirass Set" = list(
			"cloak" = /obj/item/clothing/suit/roguetown/armor/longcoat,
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather/cuirass,
			"shirt" = /obj/item/clothing/suit/roguetown/shirt/tunic/white,
			"gloves" = /obj/item/clothing/gloves/roguetown/leather,
		),
	)

/datum/advclass/sfighter/barbarian
	name = "Barbarian"
	tutorial = "You are a brutal warrior, who has foregone armor in favor of pure strength. Crush your enemies, see them driven before you, and hear the lamentations of their women! Oh, and you can specialize in unarmed combat and wrestling."
	outfit = /datum/outfit/job/roguetown/adventurer/barbarian
	cmode_music = 'sound/music/cmode/antag/combat_darkstar.ogg'
	traits_applied = list(TRAIT_STEELHEARTED, TRAIT_IGNOREDAMAGESLOWDOWN, TRAIT_BLOOD_RESISTANCE, TRAIT_NOPAINSTUN, TRAIT_RAGE)
	extra_context = "This subclass gains access to the RAGE ability."
	subclass_choices = list(
		/datum/class_choice/barbarian_weapon,
		/datum/class_choice/barbarian_armor,
	)
	subclass_stats = list(
		STATKEY_STR = 3,
		STATKEY_CON = 2,
		STATKEY_WIL = 1,
		STATKEY_INT = -2,
	)
	subclass_skills = list(
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/axes = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
	)
	extra_context = "This subclass has three disciplines to choose from: one provides Expert skills in fistfighting and the 'Expert Pugilist' trait, the other provides unique equipment and a one-point exchange of Speed for Perception,\
						and the final one grants you a greatsword and a special form of armor while taking away three points of intelligence."

/datum/outfit/job/roguetown/adventurer/barbarian/pre_equip(mob/living/carbon/human/H, visualsOnly)
	..()
	to_chat(H, span_warning("You are a brutal warrior, who has foregone armor in favor of pure strength. Crush your enemies, see them driven before you, and hear the lamentations of their women! Oh, and you can specialize in unarmed combat and wrestling."))
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/warrior]
	H.set_blindness(0)
	if(H.mind)
		H.mind.AddSpell(new /datum/action/cooldown/spell/rage)
	belt = /obj/item/storage/belt/rogue/leather/battleskirt/barbarian
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/bronzeskirt
	shoes = /obj/item/clothing/shoes/roguetown/boots/furlinedboots
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	gloves = /obj/item/clothing/gloves/roguetown/bandages
	if(should_wear_masc_clothes(H))
		H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/warrior]
	backl = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/flashlight/flare/torch = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/rogueweapon/huntingknife/bronze = 1,
		)

/datum/class_choice/barbarian_weapon
	name = "Weapon"
	options = list(
		"Bronze Katar" = list(
			"skills" = list(/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/katar/bronze,
		),
		"Bronze Arming Sword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"r_hand" = /obj/item/rogueweapon/sword/bronze,
		),
		"Bronze Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/stoneaxe/woodcut/bronze,
		),
		"Bronze Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/mace/bronze,
		),
		"Bronze Spear" = list( // Boar huntah
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN, /datum/skill/misc/hunting = SKILL_LEVEL_NOVICE, /datum/skill/labor/butchering = SKILL_LEVEL_NOVICE),
			"traits" = list(TRAIT_EXPERT_HUNTER),
			"r_hand" = /obj/item/rogueweapon/spear/bronze,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Bronze Flail" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/flail/bronze,
		),
		"Whiphunter" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/whip/bronze,
			"stats" = list(
				STATKEY_SPD = -1, //Little more protection, little less speed.
				STATKEY_PER = 1, //Allows for more critical usage of the Whip's strengths.
			),
		),
		"Unarmed" = list(
			"skills" = list(/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT),
			"traits" = list(TRAIT_CIVILIZEDBARBARIAN),
			"armor" = /obj/item/clothing/suit/roguetown/armor/manual/resting/chest/barbarian, //a leather armor.
			"shirt" = /obj/item/clothing/suit/roguetown/armor/manual/resting/body/barbarian, //a gambeson. The skin armor options start better protected, but cannot upgrade. A basic gamby + leather armor will match them, and heavy gamby + light brig will eclipse them significantly.
			"gloves" = /obj/item/clothing/gloves/roguetown/bandages/weighted,
		),
		"Greatsword - Bodybuilder" = list( //Better starting protection than the bronze sword option, but cannot upgrade to brigandine.
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"shirt" = /obj/item/clothing/suit/roguetown/armor/manual/pushups/barbarian, //a fullbody leather armor.
			"r_hand" = /obj/item/rogueweapon/greatsword/iron,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)

/datum/class_choice/barbarian_armor
	name = "Armor"
	options = list(
		"Hides" = list(
			"head" = /obj/item/clothing/head/roguetown/helmet/leather/volfhelm,
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather/hide,
			"femme" = list("armor" = /obj/item/clothing/suit/roguetown/armor/leather/bikini),
		),
		"Muscles" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/manual/resting/chest/barbarian, //a leather armor.
		),
	)

/datum/class_choice/barbarian_armor/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	if(option == "Muscles" && outfit.class_answers["Weapon"] != "Greatsword - Bodybuilder")
		outfit.shirt = /obj/item/clothing/suit/roguetown/armor/manual/resting/body/barbarian //a gambeson. The skin armor options start better protected, but cannot upgrade. A basic gamby + leather armor will match them, and heavy gamby + light brig will eclipse them significantly.

/datum/advclass/sfighter/ironclad
	name = "Ironclad"
	tutorial = "You are a warrior who puts their trust in durable armor. The best offense is a good defense."
	outfit = /datum/outfit/job/roguetown/adventurer/ironclad
	traits_applied = list(TRAIT_STEELHEARTED, TRAIT_HEAVYARMOR)
	subclass_choices = list(
		/datum/class_choice/ironclad_helm,
		/datum/class_choice/ironclad_armor,
		/datum/class_choice/ironclad_weapon,
	)
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_WIL = 2,
		STATKEY_CON = 1,
	)
	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/axes = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/shields = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/adventurer/ironclad/pre_equip(mob/living/carbon/human/H, visualsOnly)
	..()
	if(H.mind)
		to_chat(H, span_warning("You put your trust into your durable armor. The best offense is a good defense."))
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/iron
	belt = /obj/item/storage/belt/rogue/leather/battleskirt/black
	backl = /obj/item/storage/backpack/rogue/satchel
	beltl = /obj/item/flashlight/flare/torch/lantern
	backpack_contents = list(
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/repair_kit/metal/bad = 1,
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		)
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/warrior]
	H.set_blindness(0)

/datum/class_choice/ironclad_helm
	name = "Helmet"
	slot = "head"
	options = list(
		"Iron Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet/iron,
		"Iron Visored Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet/visored/iron,
		"Iron Snouted Visored Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet/visored/iron/snouted,
		"Iron Kettle Helmet" = /obj/item/clothing/head/roguetown/helmet/kettle/iron,
		"Slitted Iron Kettle Helm" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/skettle/iron,
		"Iron Barbute" = /obj/item/clothing/head/roguetown/helmet/heavy/barbute/iron,
		"Visored Iron Barbute" = /obj/item/clothing/head/roguetown/helmet/heavy/barbute/visor/iron,
		"Iron Pigface Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/iron,
		"Iron Hounskull Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull/iron,
		"Iron Roundface Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/roundface/iron,
		"Iron Snouted Roundface Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/roundface/iron/snouted,
		"Iron Klappvisier Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/etruscan/iron,
		"Iron Hounskull with Aventail" = /obj/item/clothing/head/roguetown/helmet/heavy/aventail/iron,
		"Iron Bucket Helm" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket/iron,
		"Iron Bucket Helmet, Sugarloafed" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket/iron/classic,
		"Savoyard" = /obj/item/clothing/head/roguetown/helmet/heavy/guard/iron,
		"Barred Iron Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/sheriff/iron,
		"Iron Knight's Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/old/iron,
		"Iron Greatplumed Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/iron/greatplume,
		"Banded Iron Helmet" = /obj/item/clothing/head/roguetown/helmet/sallet/iron/banded,
		"None",
	)

/datum/class_choice/ironclad_armor
	name = "Armor"
	options = list(
		"Breastplate, Hauberk, & Kilt" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron,
			"shirt" = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron,
			"gloves" = /obj/item/clothing/gloves/roguetown/chain/iron,
			"neck" = /obj/item/clothing/neck/roguetown/bevor/iron,
			"pants" = /obj/item/clothing/under/roguetown/chainlegs/iron/kilt,
		),
		"Half-Plate, Gambeson, & Chausses" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/plate/iron,
			"shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson,
			"gloves" = /obj/item/clothing/gloves/roguetown/chain/iron,
			"neck" = /obj/item/clothing/neck/roguetown/bevor/iron,
			"pants" = /obj/item/clothing/under/roguetown/chainlegs/iron,
		),
		"Banded Iron, Light Gambeson, & Pants" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/plate/iron/banded,
			"shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson/light,
			"gloves" = /obj/item/clothing/gloves/roguetown/plate/iron/banded,
			"neck" = /obj/item/clothing/neck/roguetown/gorget,
			"pants" = /obj/item/clothing/under/roguetown/tights/black,
		),
	)

/datum/class_choice/ironclad_weapon
	name = "Weapon"
	options = list(
		"Executioner's Sword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"backr" = /obj/item/rogueweapon/sword/long/exe,
		),
		"Bastard Sword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"backr" = /obj/item/rogueweapon/sword/long/iron,
		),
		"Broadsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"backr" = /obj/item/rogueweapon/sword/long/broadsword,
		),
		"Warhammer + Shield" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN, /datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/rogueweapon/mace/warhammer,
			"backr" = /obj/item/rogueweapon/shield/iron,
		),
		"Flail + Shield" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN, /datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/rogueweapon/flail,
			"backr" = /obj/item/rogueweapon/shield/iron,
		),
		"Studded Flail + Shield" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN, /datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/rogueweapon/flail/alt,
			"backr" = /obj/item/rogueweapon/shield/iron,
		),
		"Lucerne" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/eaglebeak/lucerne,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Greataxe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/greataxe,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Greatflail" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/flail/peasantwarflail/iron,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Banded Iron Sword + Shield" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN, /datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/rogueweapon/sword/short/iron/banded,
			"backr" = /obj/item/rogueweapon/shield/iron,
		),
	)

/datum/advclass/sfighter/mhunter
	name = "Exorcist"
	tutorial = "You are a specialist who hunts terrible monsters; nitebeasts, vampyres, deadites and more. Your humenity might be limiting - but with silver weapons and steel maille, you may yet slight the odds in your favor."
	outfit = /datum/outfit/job/roguetown/adventurer/mhunter
	cmode_music = 'sound/music/cmode/adventurer/combat_outlander2.ogg'
	category_tags = list(CTAG_ADVENTURER, CTAG_COURTAGENT)
	traits_applied = list(TRAIT_STEELHEARTED, TRAIT_PURITAN_ADVENTURER, TRAIT_ALCHEMY_EXPERT, TRAIT_EXPERT_HUNTER)
	maximum_possible_slots = 5 //Not a Wretch or Towner, but still conditionally lethal for an Adventurer - especially with steel coverage and round-start access to silver weapons. Adjust the amount of available slots as needed.
	vice_limits = list(/datum/charflaw/silverweakness)
	subclass_choices = list(
		/datum/class_choice/exorcist_weapon,
		/datum/class_choice/exorcist_sidearm,
		/datum/class_choice/exorcist_discipline,
		/datum/class_choice/exorcist_helm,
	)
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_PER = 2,
		STATKEY_WIL = 1,
	) //Follows the Adventurer's seven-point statblock rule. Adds an eighth point to an unoccupied statkey, when a discipline is selected.

	age_mod = /datum/class_age_mod/exorcist

	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/alchemy = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_APPRENTICE,
		)
	extra_context = "This subclass can choose a silver weapon to spawn with, and has three disciplines to pick from: each one provides a different level of armor training, a unique trait, and a minor one-point boon to certain stats. 'Old' characters are more proficient in this subclass."

/datum/outfit/job/roguetown/adventurer/mhunter/pre_equip(mob/living/carbon/human/H, visualsOnly)
	..()
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/knight]
	to_chat(H, span_warning("You are a specialist who hunts terrible monsters; nitebeasts, vampyres, deadites and more. Your humenity might be limiting - but with silver weapons and steel maille, you may yet slight the odds in your favor."))
	add_verb(H, /mob/living/carbon/human/proc/faith_test) //Allows the Exorcist to interrogate others for their faith. Trait's agnostically worded, to allow more flexiable usage by Pantheoneers and Ascendants in this role.
	add_verb(H, /mob/living/carbon/human/proc/torture_victim) //Not as scary as it sounds. Mostly. Okay, just a little bit.
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	pants = /obj/item/clothing/under/roguetown/tights/puritan
	cloak = /obj/item/clothing/cloak/cape/puritan
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	gloves = /obj/item/clothing/gloves/roguetown/angle
	backl = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/flashlight/flare/torch/metal = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		)

	H.set_blindness(0)
	switch(H.patron?.type)
		if(/datum/patron/old_god)
			wrists = /obj/item/clothing/neck/roguetown/psicross/silver
		if(/datum/patron/divine/astrata)
			wrists = /obj/item/clothing/neck/roguetown/psicross/silver/astrata
		if(/datum/patron/divine/necra)
			wrists = /obj/item/clothing/neck/roguetown/psicross/silver/necra
		if(/datum/patron/divine/noc)
			wrists = /obj/item/clothing/neck/roguetown/psicross/silver/noc
		else
			wrists = /obj/item/clothing/neck/roguetown/psicross/silver/undivided

	//Old people get the option to become glass cannons. Expert Knives + Expert in their chosen weapon, but a permenant -I STR, -I PER, -2 SPD and -2 CON debuff.

/datum/class_choice/exorcist_weapon
	name = "Weapon"
	desc = "PREPARE YOUR ARMS."
	options = list( //Trim down to five or six choices, later? See what's the most popular, first. Gives people a chance to experiment with all of the new silver weapons.
		"Silver Dagger" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/silver,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath,
		),
		"Silver Shortsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/sword/short/silver,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Silver Arming Sword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/sword/silver,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Silver Rapier" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/sword/rapier/silver,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Silver Longsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/sword/long/silver,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Silver Broadsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/sword/long/broadsword/silver,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Silver Executioner Sword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/sword/long/exe/silver,
		),
		"Silver Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/mace/steel/silver,
		),
		"Silver Warhammer" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/mace/warhammer/steel/silver,
		),
		"Silver Morningstar" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/flail/sflail/silver,
		),
		"Silver Whip" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/whip/silver,
		),
		"Silver War Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/stoneaxe/battle/silver,
		),
		"Silver Tomahawk" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/stoneaxe/handaxe/silver,
		),
		"Silver Poleaxe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/greataxe/steel/knight/silver,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Silver Spear" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/spear/silver,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Silver Halberd" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/halberd/silver,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Silver Quarterstaff" = list(
			"skills" = list(/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/woodstaff/quarterstaff/steel/silver,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Silver Katar" = list(
			"desc" = "+1 Athletics",
			"r_hand" = /obj/item/rogueweapon/katar/silver,
		),
		"Silver Ravager Claws" = list(
			"desc" = "+1 Athletics",
			"r_hand" = /obj/item/rogueweapon/handclaw/gronn/silver,
		),
		"Silver Knuckles" = list(
			"desc" = "+1 Athletics",
			"r_hand" = /obj/item/clothing/gloves/roguetown/knuckles/silver,
		),
		"Stake Launcher + 24 Shotstakes" = list(
			"skills" = list(/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/staker,
			"beltr" = /obj/item/quiver/bolt/stake/standard,
		),
	)

/datum/class_choice/exorcist_weapon/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	if(!(option in list("Silver Katar", "Silver Ravager Claws", "Silver Knuckles")))	//For these 2 unarmed weapon options, get a level of athletics as a consolation prize, since this class gets jman unarmed already, and expert would be OP.
		return
	if(H.age != AGE_OLD)	//BUT ONLY IF THE CHARACTER IS NOT OLD, because old exorcists get expert EVERYTHING anyway, no need for compensation.
		H.adjust_skillrank_up_to(/datum/skill/misc/athletics, SKILL_LEVEL_EXPERT, TRUE)

/datum/class_choice/exorcist_sidearm
	name = "Sidearm"
	desc = "SAY YOUR PRAYERS."
	options = list(
		"Steel Dagger" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN),
			"l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel,
		),
		"Steel Parrying Dagger" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN),
			"l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying,
		),
		"Seax" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN),
			"l_hand" = /obj/item/rogueweapon/huntingknife/combat,
		),
		"Steel Broadsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"l_hand" = /obj/item/rogueweapon/sword/long/broadsword/steel,
		),
		"Kite Shield" = list(
			"skills" = list(/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN),
			"l_hand" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Stake Launcher" = list(
			"skills" = list(/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN),
			"l_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/staker,
		),
		"Blessed Silver Stake" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN),
			"l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/silver/stake/preblessed,
		),
		"Blessed Silver Hunting Knife" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN),
			"l_hand" = /obj/item/rogueweapon/huntingknife/combat/silver/preblessed,
		),
		"Blessed Silver Shovel" = list(
			"l_hand" = /obj/item/rogueweapon/shovel/silver/preblessed, //Unlocks the secret 'Shovel Knight' subclass. No dagger skills if you take this. Doesn't scale off anything, I think. Raw style.
		),
	)

/datum/class_choice/exorcist_sidearm/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	if(option == "Kite Shield" && (ispath(outfit.r_hand, /obj/item/rogueweapon/handclaw) || ispath(outfit.r_hand, /obj/item/rogueweapon/katar)))
		outfit.l_hand = null
		outfit.backr = /obj/item/rogueweapon/shield/tower/metal

/datum/class_choice/exorcist_discipline
	name = "Discipline"
	desc = "FACE YOUR NIGHTMARE."
	options = list(
		"Sanguine - Silverblooded" = list(
			"traits" = list(TRAIT_MEDIUMARMOR, TRAIT_SILVER_BLESSED), //'Witcher' archetype. Well-rounded, and vamp immune, but not exceptional in any particular field.
			"stats" = list(STATKEY_INT = 1),
			"head" = /obj/item/clothing/head/roguetown/puritan/armored,
			"armor" = /obj/item/clothing/suit/roguetown/shirt/undershirt/puritan,
			"shirt" = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk,
			"belt" = /obj/item/storage/belt/rogue/leather/black,
		),
		"Swiftfooted - Dodgemaster" = list(
			"traits" = list(TRAIT_DODGEEXPERT), //'Puritan' archetype. Closer to the Roguetown-era Inquisitor in portrayal. No armor training, but overprepared with silver throwing daggers and excellent evasive maneuvers.
			"stats" = list(STATKEY_SPD = 1),
			"skills" = list(/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN),
			"head" = /obj/item/clothing/head/roguetown/puritan,
			"armor" = /obj/item/clothing/suit/roguetown/shirt/undershirt/puritan,
			"shirt" = /obj/item/clothing/suit/roguetown/armor/chainmail/besilked,
			"belt" = /obj/item/storage/belt/rogue/leather/tossbelt/blade/black/silver,
		),
		"Stalwart - Platearmorable" = list(
			"traits" = list(TRAIT_HEAVYARMOR, TRAIT_ZOMBIE_IMMUNE), //'Templar' archetype. Blessings protect from the Rot, while opening the opportunity for heavy armor usage. Well-protected and resilient, but slower and visibly identifiable as a prioritable threat.
			"stats" = list(STATKEY_CON = 1, STATKEY_SPD = -1),
			"armor" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted,
			"shirt" = /obj/item/clothing/suit/roguetown/shirt/undershirt/puritan,
			"belt" = /obj/item/storage/belt/rogue/leather/black,
		),
	)

/datum/class_choice/exorcist_discipline/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	if(outfit.r_hand == /obj/item/rogueweapon/stoneaxe/handaxe/silver && outfit.belt == /obj/item/storage/belt/rogue/leather/black)
		outfit.r_hand = null
		outfit.belt = /obj/item/storage/belt/rogue/leather/tossbelt/tomahawk/black/silver

/datum/class_choice/exorcist_helm
	name = "Helmet"
	desc = "GET PSYCHED."
	slot = "head"
	requires = list("Discipline" = "Stalwart - Platearmorable")
	options = list(
		"Puritan's Armored Hat" = /obj/item/clothing/head/roguetown/puritan/armored,
		"Visored Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet/visored,
		"Snouted Visored Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet/visored/snouted,
		"Volfskulle Bascinet" = /obj/item/clothing/head/roguetown/helmet/heavy/volfplate/light,
		"Fluted Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/fluted,
		"Fluted Armet with Greatplume" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/greatplume/fluted,
		"Sugarloaf Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket/crusader,
		"Great Barbute" = /obj/item/clothing/head/roguetown/helmet/heavy/barbute/great,
		"Snouted Burgonet" = /obj/item/clothing/head/roguetown/helmet/heavy/burgonet,
		"Pigface Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface,
		"Roundface Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/roundface,
		"Snouted Roundface Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/roundface/snouted,
	)

/datum/advclass/sfighter/deprived
	name = "Deprived"
	tutorial = "You are a vagrant. Your skin itches at the thought of wearing proper armor. Not after everything was taken from you. Armed with a piece of wood, it's only through your body that you endure. At least you aren't bothered by the lack of comfort like most others."
	outfit = /datum/outfit/job/roguetown/adventurer/deprived
	cmode_music = 'sound/music/cmode/antag/combat_darkstar.ogg'
	traits_applied = list(TRAIT_STEELHEARTED, TRAIT_CRITICAL_RESISTANCE, TRAIT_NOPAINSTUN, TRAIT_SHIRTLESS, TRAIT_WILD_EATER, TRAIT_OUTDOORSMAN, TRAIT_HOMESTEAD_EXPERT, TRAIT_TECHNOPHOBE, TRAIT_HARDSOLE)
	subclass_stats = list(
		STATKEY_STR = 3,
		STATKEY_CON = 2,
		STATKEY_WIL = 1,
		STATKEY_LCK = 1, // A single point of fortune over barbarian.
		STATKEY_INT = -2,
	)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN
	)
	extra_context = "Challenge class. You don't get natural armor nor possessions save for a club and a wooden shield. You are ascetic in nature, requiring little for comfort."
	subclass_choices = list(
		/datum/class_choice/deprived_weapon,
	)

/datum/outfit/job/roguetown/adventurer/deprived/pre_equip(mob/living/carbon/human/H, visualsOnly)
	..()
	to_chat(H, span_warning("The haze clears from your mind as some clarity floods back. Everything was taken from you. Mortal possessions have shown only betrayal. Your skin itches at the thought of ever trusting armor to protect your chest again."))
	H.set_blindness(0)
	if(H.mind)
		l_hand = /obj/item/rogueweapon/shield/wood/deprived
		pants = /obj/item/clothing/under/roguetown/loincloth/deprived

/datum/class_choice/deprived_weapon
	name = "Weapon"
	options = list(
		"Broken Sword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/sword/broken,
		),
		"Warped Club" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/mace/woodclub/deprived,
		),
	)
