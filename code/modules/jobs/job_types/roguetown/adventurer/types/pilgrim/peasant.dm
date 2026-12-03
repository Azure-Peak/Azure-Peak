/datum/advclass/peasant
	name = "Farmer"
	tutorial = "As a Peasant, you are a skilled farmer, able to grow a variety of crops \
	Join the local Soilsmen at their farm, or make your own little orchard."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_DESPISED)

	outfit = /datum/outfit/job/roguetown/adventurer/peasant
	cmode_music = 'sound/music/cmode/towner/combat_towner2.ogg'
	category_tags = list(CTAG_PILGRIM, CTAG_TOWNER)
	subclass_spells = list(
		/obj/effect/proc_holder/spell/targeted/blesscrop/secular,
		/obj/effect/proc_holder/spell/invoked/takeapprentice,
	)
	subclass_stats = list(
		STATKEY_STR = 1,
		STATKEY_INT = -1
	)
	traits_applied = list(TRAIT_HOMESTEAD_EXPERT)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/sewing = SKILL_LEVEL_NOVICE,
		/datum/skill/labor/farming = SKILL_LEVEL_EXPERT,
		/datum/skill/labor/butchering = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
	)
	maximum_possible_slots = 20 // Should not fill, just a hack to make it shows what types of towners are in round

/datum/outfit/job/roguetown/adventurer/peasant/pre_equip(mob/living/carbon/human/H)
	..()
	belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/random
	pants = /obj/item/clothing/under/roguetown/trou
	head = /obj/item/clothing/head/roguetown/cap
	shoes = /obj/item/clothing/shoes/roguetown/simpleshoes
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	backl = /obj/item/storage/backpack/rogue/backpack
	neck = /obj/item/storage/belt/rogue/pouch/coins/poor
	armor = /obj/item/clothing/suit/roguetown/armor/workervest
	mouth = /obj/item/rogueweapon/huntingknife
	beltr = /obj/item/flint
	if(should_wear_femme_clothes(H))
		armor = /obj/item/clothing/suit/roguetown/shirt/dress/gen/random
		shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt
		pants = null
	backpack_contents = list(
						/obj/item/seeds/wheat=1,
						/obj/item/seeds/apple=1,
						/obj/item/natural/ash=1,
						/obj/item/flashlight/flare/torch = 1,
						/obj/item/rogueweapon/scabbard/sheath = 1,
						/obj/item/halter = 1,
						/obj/item/rogueweapon/huntingknife/scissors = 1,
						)
	beltl = /obj/item/rogueweapon/sickle
	backr = /obj/item/rogueweapon/hoe
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_WORKING_CLASS, H)
		var/list/seeds = list(
			"Berry seeds" = /obj/item/storage/roguebag/farmer_berries,
			"Rocknut seeds" = /obj/item/storage/roguebag/farmer_rocknut,
			"Exotic fruit seeds" = /obj/item/storage/roguebag/farmer_fruits,
			"Some extra smokes" = /obj/item/storage/roguebag/farmer_smokes,
			"Seeds from Naledi" = /obj/item/storage/roguebag/farmer_naledi,
		)
		var/list/questions = list(
			"Focus" = list("Crops", "Livestock"),
			"First seed pack" = seeds,
			"Second seed pack" = seeds,
		)
		var/list/requires = list(
			"First seed pack" = list("Focus" = "Crops"),
			"Second seed pack" = list("Focus" = "Crops"),
		)
		var/list/answers = tgui_input_choices(H, "Choose your focus and starting seed packs.", "Farmer", questions, requires)
		if(answers?["Focus"] == "Livestock")
			backr = /obj/item/rogueweapon/scythe
			r_hand = /obj/item/rogueweapon/hoe
			grant_herd_specialty(H)
		else
			l_hand = seeds[answers?["First seed pack"]]
			r_hand = seeds[answers?["Second seed pack"]]
		H.set_blindness(0)
