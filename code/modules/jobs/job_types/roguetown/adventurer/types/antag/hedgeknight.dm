/datum/advclass/hedgeknight //heavy knight class - just like black knight adventurer class. starts with heavy armor training and plate, but less weapon skills than brigand, sellsword and knave
	name = "Hedge Knight"
	tutorial = "A noble fallen from grace, your tarnished armor sits upon your shoulders as a heavy reminder of the life you've lost. Take back what is rightfully yours."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED)
	outfit = /datum/outfit/job/roguetown/bandit/hedgeknight
	category_tags = list(CTAG_BANDIT)
	maximum_possible_slots = 1 //Boss, you killed a squire. AMAZING this right here is why you are the best Boss!
	cmode_music = 'sound/music/cmode/antag/combat_thewall.ogg' // big chungus gets the wall too
	subclass_choices = list(
		/datum/class_choice/hedgeknight_weapon,
	)
	traits_applied = list(TRAIT_HEAVYARMOR, TRAIT_NOBLE) //Heavy armour gives medium already
	subclass_stats = list(
		STATKEY_CON = 3, //dark souls 3 dual greatshield moment
		STATKEY_STR = 2,
		STATKEY_WIL = 3,
		STATKEY_LCK = 2,
		STATKEY_INT = 2,
	)
	subclass_skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/riding = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,
		/datum/skill/labor/butchering = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/bandit/hedgeknight/pre_equip(mob/living/carbon/human/H)
	..()
	head = /obj/item/clothing/head/roguetown/helmet/heavy/knight
	gloves = /obj/item/clothing/gloves/roguetown/chain
	pants = /obj/item/clothing/under/roguetown/chainlegs
	cloak = /obj/item/clothing/cloak/tabard/black
	neck = /obj/item/clothing/neck/roguetown/gorget
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail
	armor = /obj/item/clothing/suit/roguetown/armor/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/steel/tasset
	backr = /obj/item/storage/backpack/rogue/satchel/black
	id = /obj/item/mattcoin
	backpack_contents = list(
					/obj/item/rogueweapon/huntingknife/idagger = 1,
					/obj/item/flashlight/flare/torch = 1,
					/obj/item/rogueweapon/scabbard/sheath = 1,
					/obj/item/goldleech = 1,
					)

	H.adjust_blindness(-3)
	H.set_blindness(0)

/datum/class_choice/hedgeknight_weapon
	name = "Weapon"
	options = list( //Knight Captain equivalent pmuch
		"Flamberge" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_MASTER),
			"r_hand" = /obj/item/rogueweapon/greatsword/grenz/flamberge,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Grand Mace" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_MASTER),
			"r_hand" = /obj/item/rogueweapon/mace/goden/steel,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Poleaxe" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_MASTER),
			"r_hand" = /obj/item/rogueweapon/greataxe/steel/knight,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Eagle's Beak" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_MASTER), //This will NOT have any far reaching consequences
			"r_hand" = /obj/item/rogueweapon/eaglebeak,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
	)
