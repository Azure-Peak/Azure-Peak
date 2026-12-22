#define CTAG_KJ_KNIGHT "CTAG_KJ_KNIGHT"
#define CTAG_KG_SQUIRE "CTAG_KG_SQUIRE"

/datum/migrant_role/kj_knight
	name = "Knight"
	advclass_cat_rolls = list(CTAG_KJ_KNIGHT = 20)

/datum/migrant_role/kj_knight/after_spawn(mob/living/L, mob/M, latejoin = TRUE)
	..()
	if(ishuman(L))
		var/mob/living/carbon/human/H = L
		if(istype(H.cloak, /obj/item/clothing/cloak/tabard/stabard))
			var/obj/item/clothing/S = H.cloak
			var/index = findtext(H.real_name, " ")
			if(index)
				index = copytext(H.real_name, 1,index)
			if(!index)
				index = H.real_name
			S.name = "knight tabard ([index])"
		var/prev_real_name = H.real_name
		var/prev_name = H.name
		var/honorary = "Ser"
		if(H.titles_pref == TITLES_F)
			honorary = "Dame"
		H.real_name = "[honorary] [prev_real_name]"
		H.name = "[honorary] [prev_name]"

/datum/advclass/kj_knight
	name = "Knight"
	tutorial = "You are a knight from a distant land, a scion of a noble house visiting Azuria for one reason or another."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED)
	outfit = /datum/outfit/job/roguetown/adventurer/knighte_expert
	traits_applied = list(TRAIT_NOBLE, TRAIT_HEAVYARMOR, TRAIT_STEELHEARTED)
	category_tags = list(CTAG_KJ_KNIGHT)
	townie_contract_gate_exempt = TRUE
	townie_contract_gate_hide_in_list = TRUE
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_INT = 1,
		STATKEY_CON = 1,
		STATKEY_WIL = 1,
		STATKEY_PER = 2,
	)
	subclass_skills = list(
		/datum/skill/misc/riding= SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/polearms= SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/maces= SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords= SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives= SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/shields= SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/whipsflails= SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling= SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming= SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed= SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics= SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing= SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading= SKILL_LEVEL_JOURNEYMAN,
	)
	subclass_choices = list(
		/datum/class_choice/kj_knight_helm,
		/datum/class_choice/kj_knight_armor,
		/datum/class_choice/kj_knight_weapon,
	)
	horse = /mob/living/simple_animal/hostile/retaliate/rogue/saiga/saigabuck/tame/saddled

/datum/outfit/job/roguetown/adventurer/knighte_expert/pre_equip(mob/living/carbon/human/H)
	..()
	gloves = /obj/item/clothing/gloves/roguetown/chain
	pants = /obj/item/clothing/under/roguetown/chainlegs
	cloak = /obj/item/clothing/cloak/tabard/stabard
	neck = /obj/item/clothing/neck/roguetown/bevor
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/steel/tasset
	backl = /obj/item/storage/backpack/rogue/satchel
	beltl = /obj/item/flashlight/flare/torch/lantern
	backpack_contents = list(
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		)
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/knight]
	H.set_blindness(0)

/datum/class_choice/kj_knight_helm
	name = "Helm"
	slot = "head"
	options = list(
		"Pigface Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface,
		"Steel Savoyard" = /obj/item/clothing/head/roguetown/helmet/heavy/guard,
		"Barred Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/sheriff,
		"Bucket Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket,
		"Knight Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight,
		"Visored Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet/visored,
		"Snouted Visored Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet/visored/snouted,
		"Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet,
		"Snouted Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/snouted,
		"Hounskull Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull,
		"Klappvisier Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/etruscan,
		"Slitted Kettle" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/skettle,
		"Volfskulle Bascinet" = /obj/item/clothing/head/roguetown/helmet/heavy/volfplate,
		"None",
	)

/datum/class_choice/kj_knight_armor
	name = "Armor"
	slot = "armor"
	options = list(
		"Brigandine" = /obj/item/clothing/suit/roguetown/armor/brigandine,
		"Coat of Plates" = /obj/item/clothing/suit/roguetown/armor/brigandine/heavy,
		"Steel Cuirass" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass,
		"Fluted Cuirass" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted,
		"Scalemail" = /obj/item/clothing/suit/roguetown/armor/plate/scale,
	)

/datum/class_choice/kj_knight_weapon
	name = "Weapon"
	options = list(
		"Longsword + Shield" = list(
			"skills" = list(
				/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/shields = SKILL_LEVEL_MASTER,
			),
			"beltr" = /obj/item/rogueweapon/sword/long,
			"r_hand" = /obj/item/rogueweapon/scabbard/sword,
			"backr" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Mace + Shield" = list(
			"skills" = list(
				/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/shields = SKILL_LEVEL_MASTER,
			),
			"beltr" = /obj/item/rogueweapon/mace,
			"backr" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Flail + Shield" = list(
			"skills" = list(
				/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/shields = SKILL_LEVEL_MASTER,
			),
			"beltr" = /obj/item/rogueweapon/flail,
			"backr" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Billhook" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/spear/billhook,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Lance + Kite Shield" = list(
			"skills" = list(
				/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/shields = SKILL_LEVEL_MASTER,
			),
			"r_hand" = /obj/item/rogueweapon/spear/lance,
			"backr" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Battle Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/stoneaxe/battle,
		),
		"Greataxe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greataxe,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)

/datum/migrant_role/kj_squire
	name = "Squire"
	advclass_cat_rolls = list(CTAG_KG_SQUIRE = 20)

/datum/advclass/kj_squire
	name = "Squire"
	outfit = /datum/outfit/job/roguetown/adventurer/squire
	traits_applied = list(TRAIT_SQUIRE_REPAIR, TRAIT_MEDIUMARMOR)
	category_tags = list(CTAG_KG_SQUIRE)
	townie_contract_gate_exempt = TRUE
	townie_contract_gate_hide_in_list = TRUE
	horse = /mob/living/simple_animal/hostile/retaliate/rogue/saiga/saigabuck/tame/saddled
	subclass_stats = list(
		STATKEY_STR = 1,
		STATKEY_PER = 1,
		STATKEY_CON = 1,
		STATKEY_INT = 1,
		STATKEY_WIL = 1,
	)
	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/shields = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/riding = SKILL_LEVEL_APPRENTICE,
	)
	subclass_choices = list(
		/datum/class_choice/squire_armor,
		/datum/class_choice/squire_weapon,
		/datum/class_choice/squire_helm,
	)
#undef CTAG_KJ_KNIGHT
#undef CTAG_KG_SQUIRE
