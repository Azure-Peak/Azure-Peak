//Dwarf-exclusive mercenary class with unique armor setups.
/datum/advclass/mercenary/isenban
	name = "Isenban War-Smith"
	tutorial = "When the Mountainhomes march to war, it is the Isenban that lead the vanguard. \
	You are the pride of your clan, armed and armored with the finest craftsmanship of its finest \
	smiths and sent far afield to gain experience in battle, and to accrue riches for your kin. \
	Despite this prestige, you have a ways still to go; you are only a smith, a junior member of \
	your clan's company, equipped with relatively light equipment and expected to help maintain the \
	arms and armor of your superiors. Fight with a stalwart spirit, serve with honor, and perhaps \
	one day you too will be entrusted with the most exceptional of your company's equipment."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_GRUDGE)
	outfit = /datum/outfit/job/roguetown/mercenary/isenban
	class_select_category = CLASS_CAT_RACIAL
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_BULWARK)
	subclass_choices = list(
		/datum/class_choice/isenban_smith_weapon,
	)
	cmode_music = 'sound/music/combat_dwarf.ogg'
	extra_context = "This subclass is race-limited to: Dwarves."
	traits_applied = list(TRAIT_MEDIUMARMOR, TRAIT_TRAINED_SMITH, TRAIT_SMITHING_EXPERT) //Another one off exception for a combat role
	subclass_stats = list(
		STATKEY_INT = 3,
		STATKEY_WIL = 3,
		STATKEY_PER = 3,//Anvil"Strikes deftly" is based on PER
		STATKEY_STR = 1,
		STATKEY_SPD = -2
	)
	subclass_skills = list(
		/datum/skill/misc/reading = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/armorsmithing = SKILL_LEVEL_EXPERT,	//Shouldn't be better than the smith (though the stats are already)
		/datum/skill/craft/weaponsmithing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/blacksmithing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/smelting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/mercenary/isenban/pre_equip(mob/living/carbon/human/H)
	..()
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/dwarven
	cloak = /obj/item/clothing/cloak/forrestercloak/snow
	belt = /obj/item/storage/belt/rogue/leather
	beltr = /obj/item/flashlight/flare/torch/lantern
	backl = /obj/item/storage/backpack/rogue/backpack
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/black
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	gloves = /obj/item/clothing/gloves/roguetown/plate/dwarven
	pants = /obj/item/clothing/under/roguetown/trou/leather
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/dwarven/smith
	head = /obj/item/clothing/head/roguetown/helmet/heavy/dwarven/smith
	backpack_contents = list(
		/obj/item/roguekey/mercenary,
		/obj/item/storage/belt/rogue/pouch/coins/poor,
		/obj/item/rogueweapon/hammer/iron,
		/obj/item/rogueweapon/tongs,
		)
	H.merctype = 8

/datum/class_choice/isenban_smith_weapon
	name = "Weapon"
	desc = "HONOR AND MASTERY."
	options = list(
		"Spiked Maul" = list(
			"r_hand" = /obj/item/rogueweapon/mace/maul/spiked,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Grand Mace" = list(
			"r_hand" = /obj/item/rogueweapon/mace/goden/steel,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)

/datum/advclass/mercenary/isenban_soldier
	name = "Isenban Dreng"
	tutorial = "Dwarven steel is the envy of the world. You are a member of your clan's Isenban \
	company, a formation of professional warriors entrusted with the finest craftsmanship your clan \
	has to offer. Of your company you are among the finest equipped, having spent many years \
	in service as a smith to earn this honor. Until your kin have need of you, you travel through \
	foreign lands in service to men and elves and things further afield, accruing your fortune and \
	reputation as a mercenary beyond equal. Serve your employers with stalwart pride, do nothing \
	to dishonor your kin, and trust in the perfection of your arms to see you through any ordeal."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_GRUDGE)
	outfit = /datum/outfit/job/roguetown/mercenary/isenban_soldier
	class_select_category = CLASS_CAT_RACIAL
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_BULWARK)
	subclass_choices = list(
		/datum/class_choice/isenban_soldier_weapon,
	)
	cmode_music = 'sound/music/combat_dwarf.ogg'
	extra_context = "This subclass is race-limited to: Dwarves."
	traits_applied = list(TRAIT_HEAVYARMOR)
	subclass_stats = list(
		STATKEY_CON = 5,
		STATKEY_WIL = 4,
		STATKEY_STR = 2,
		STATKEY_SPD = -2
	)
	subclass_skills = list(
		/datum/skill/misc/reading = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/armorsmithing = SKILL_LEVEL_APPRENTICE,	//Only here so they'd be able to repair their own armor integrity
		/datum/skill/craft/weaponsmithing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/mercenary/isenban_soldier/pre_equip(mob/living/carbon/human/H)
	..()
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/dwarven
	cloak = /obj/item/clothing/cloak/forrestercloak/snow
	belt = /obj/item/storage/belt/rogue/leather
	beltl = /obj/item/flashlight/flare/torch
	backl = /obj/item/storage/backpack/rogue/satchel
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/black
	gloves = /obj/item/clothing/gloves/roguetown/plate/dwarven
	pants = /obj/item/clothing/under/roguetown/trou/leather
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/dwarven
	head = /obj/item/clothing/head/roguetown/helmet/heavy/dwarven
	backpack_contents = list(
		/obj/item/roguekey/mercenary,
		/obj/item/storage/belt/rogue/pouch/coins/poor,
		/obj/item/rogueweapon/hammer/iron,
		)
	H.merctype = 8

/datum/class_choice/isenban_soldier_weapon
	name = "Weapon"
	desc = "THE FINEST STEEL."
	options = list(
		"Dwarven Warpick + Dwarven Shield" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"backr" = /obj/item/rogueweapon/shield/tower/metal/dwarf,
			"r_hand" = /obj/item/rogueweapon/pick/militia/steel/warpick,
		),
		"Battle Axe + Dwarven Shield" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"backr" = /obj/item/rogueweapon/shield/tower/metal/dwarf,
			"r_hand" = /obj/item/rogueweapon/stoneaxe/battle,
		),
		"Flanged Mace + Dwarven Shield" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"backr" = /obj/item/rogueweapon/shield/tower/metal/dwarf,
			"r_hand" = /obj/item/rogueweapon/mace/cudgel/flanged,
		),
		"Dwarven Maul" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/maul/steel,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Grand Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/mace/goden/steel,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Great Axe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greataxe/steel,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)
