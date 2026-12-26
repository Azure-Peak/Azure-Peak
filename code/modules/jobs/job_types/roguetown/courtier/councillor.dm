/datum/job/roguetown/councillor
	title = "Councillor"
	flag = COUNCILLOR
	department_flag = COURTIERS
	faction = "Station"
	total_positions = 3
	spawn_positions = 3
	allowed_ages = ALL_AGES_LIST
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED)		//Nobility, so no constructs.
	allowed_sexes = list(MALE, FEMALE)
	display_order = JDO_COUNCILLOR
	is_quest_giver = TRUE
	quest_claim_barred = TRUE

	tutorial = "You may have inherited this position, bought your way into it, or were appointed to it by merit--perish the thought! Whatever the case though, you work as an assistant and agent of the crown in matters of state. Whether this be aiding the steward, the sheriff, or the crown itself, or simply enjoying the free food of the keep, your duties vary day by day. You may be the lowest rung of the ladder, but that rung still towers over everyone else in town."

	whitelist_req = FALSE
	outfit = /datum/outfit/job/roguetown/councillor
	advclass_cat_rolls = list(CTAG_COUNCILLOR = 2)

	give_bank_account = TRUE
	noble_rank = NOBLE_RANK_PEER
	min_pq = 1 //Probably a bad idea to have a complete newbie advising the monarch
	max_pq = null
	round_contrib_points = 2
	cmode_music = 'sound/music/combat_noble.ogg'
	job_traits = list(TRAIT_NOBLE)
	vice_restrictions = list(/datum/charflaw/mute, /datum/charflaw/unintelligible, /datum/charflaw/wanted) //Needs to use the throat - sometimes
	job_subclasses = list(
		/datum/advclass/councillor/herald,
		/datum/advclass/councillor/huntmaster,
		/datum/advclass/councillor/cofferer,
		/datum/advclass/councillor/castellan
	)

/datum/job/roguetown/councillor/after_spawn(mob/living/H, mob/M, latejoin)
	. = ..()
	if(length(GLOB.ministry_bureaus))
		H.mind?.AddSpell(new /obj/effect/proc_holder/spell/self/petition_ministry, H)

/datum/advclass/councillor/herald
	name = "Herald"
	tutorial = "While lacking in some faculties, such as wealth and courtly advice, you have the uncanny ability to spread the word of the court, and rally people to your liege's cause. The crown saw it fit to employ you as a messenger, but may still lend an ear if you speak your mind. You may be the lowest rung of the ladder, but that rung still towers over everyone else in town."
	outfit = /datum/outfit/job/roguetown/councillor/herald
	category_tags = list(CTAG_COUNCILLOR)
	subclass_stats = list(
		STATKEY_SPD = 2,
		STATKEY_INT = 1,
		STATKEY_PER = 1,
		STATKEY_WIL = 1,
		STATKEY_STR = -1
	)

	// better movement skills
	subclass_skills = list(
		/datum/skill/misc/riding = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
	)
	subclass_virtues = list(
		/datum/virtue/utility/riding
	)

/datum/advclass/councillor/cofferer
	name = "Cofferer"
	tutorial = "Whether born into wealth, or earned through working up from the bottom, you have quite the reserve of mammon at your disposal. Use your silver-tongue to acquire more, or buy more favour with the court. You may be the lowest rung of the ladder, but that rung still towers over everyone else in town."
	outfit = /datum/outfit/job/roguetown/councillor/cofferer
	category_tags = list(CTAG_COUNCILLOR)
	virtue_limits = list(/datum/virtue/utility/skilled, /datum/virtue/utility/apprentice, /datum/virtue/utility/homesteader, /datum/virtue/utility/granary) // You are the only one with direct Steward access, and therefore should not be able to easily self cheese
	subclass_stats = list(
		STATKEY_WIL = 2,
		STATKEY_INT = 2,
		STATKEY_PER = 2,
		STATKEY_STR = -1
	)
	subclass_skills = list(
		/datum/skill/misc/reading = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
	)

/datum/advclass/councillor/huntmaster
	name = "Huntmaster"
	tutorial = "Formerly a commoner, or perhaps you just like spending time in the woods too much. Organizing the hunt for their lordship is difficult, and you may not be as rich as your peers, but you'll make it work."
	outfit = /datum/outfit/job/roguetown/councillor/huntmaster
	traits_applied = list(TRAIT_MONSTER_HUNTER) // They're literally the Huntsmaster, so getting the damage boost makes sense. Keep the rest of the traits off them though.
	category_tags = list(CTAG_COUNCILLOR)
	// Slightly worse than bow hunters
	subclass_stats = list(
		STATKEY_PER = 3,
		STATKEY_INT = 1,
		STATKEY_SPD = 1,
		STATKEY_CON = -1
	)
	subclass_skills = list(
		/datum/skill/misc/reading = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/butchering = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/cooking = SKILL_LEVEL_APPRENTICE,
		// One below spear hunters
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		// Too easy to get hurt hunting
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
		// One below bow hunters
		/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN,
		// One above hunters
		/datum/skill/misc/hunting = SKILL_LEVEL_MASTER,
	)

/datum/advclass/councillor/castellan
	name = "Castellan"
	tutorial = "Whilst not enjoying a position of leadership over the troops, you are in charge of overseeing the keep's defenses. You even know a thing or two about constructing siege weaponry, and defending against such devices."
	outfit = /datum/outfit/job/roguetown/councillor/castellan
	category_tags = list(CTAG_COUNCILLOR)
	// Mini Artificer
	subclass_stats = list(
		STATKEY_STR = 1,
		STATKEY_CON = 1,
		STATKEY_WIL = 1,
		STATKEY_PER = 1
	)
	subclass_skills = list(
		/datum/skill/misc/reading = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/engineering = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/traps = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/councillor
	job_bitflag = BITFLAG_ROYALTY

/datum/outfit/job/roguetown/councillor/herald/pre_equip(mob/living/carbon/human/H)
	..()
	if(should_wear_masc_clothes(H))
		shirt = /obj/item/clothing/suit/roguetown/shirt/fancyjacket
		gloves = /obj/item/clothing/gloves/roguetown/rosa/two
		pants = /obj/item/clothing/under/roguetown/trou/beltpants
		shoes = /obj/item/clothing/shoes/roguetown/rosa/ten
	if(should_wear_femme_clothes(H))
		armor = /obj/item/clothing/suit/roguetown/shirt/tunic/rosa
		gloves = /obj/item/clothing/gloves/roguetown/rosa
		shoes = /obj/item/clothing/shoes/roguetown/rosa
		//no trousers because it breaks on fem-sprite
	head = /obj/item/clothing/head/roguetown/chaperon/noble/court
	saiga_shoes = /obj/item/clothing/shoes/roguetown/horseshoes/steel
	backl = /obj/item/storage/backpack/rogue/satchel
	belt = /obj/item/storage/belt/rogue/leather/plaquesilver
	beltl = /obj/item/rogueweapon/scabbard/sheath/noble
	cloak = /obj/item/clothing/cloak/half/azuria //What peak is it sire? what do you think it is?
	id = /obj/item/clothing/ring/silver
	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/storage/keyring/manorbase = 1,
		/obj/item/storage/belt/rogue/pouch/coins/mid = 1,
	)
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_UPPER_MIDDLE_CLASS, H) // bumped from lower-middle so the lowest councillor rung still feels like nobility
	// give them the shitty see prices trait
	ADD_TRAIT(H, TRAIT_SEEPRICES_SHITTY, JOB_TRAIT)

/datum/outfit/job/roguetown/councillor/cofferer/pre_equip(mob/living/carbon/human/H)
	..()
	if(should_wear_masc_clothes(H))
		armor = /obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat
		shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/formal
		pants = /obj/item/clothing/under/roguetown/trou/beltpants
	if(should_wear_femme_clothes(H))
		shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/formal
		armor = /obj/item/clothing/suit/roguetown/shirt/tunic/rosa/four
		shoes = /obj/item/clothing/shoes/roguetown/rosa
		//no trousers because it breaks on fem-sprite
	head = /obj/item/clothing/head/roguetown/chaperon/noble/court
	mask = /obj/item/clothing/mask/rogue/spectacles/fancy/dark
	gloves = /obj/item/clothing/gloves/roguetown/rosa/eight
	shoes = /obj/item/clothing/shoes/roguetown/boots/nobleboot
	saiga_shoes = /obj/item/clothing/shoes/roguetown/horseshoes/gold
	backl = /obj/item/storage/backpack/rogue/satchel/black
	belt = /obj/item/storage/belt/rogue/leather/plaquegold/noble
	beltl = /obj/item/rogueweapon/scabbard/sheath/royal
	neck = /obj/item/clothing/neck/roguetown/ornateamulet/noble
	cloak = /obj/item/clothing/cloak/half/azuria //What peak is it sire? what do you think it is?
	id = /obj/item/clothing/ring/gold
	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/storage/keyring/steward,
		/obj/item/storage/belt/rogue/pouch/coins/rich = 1, //high starting funds
	)
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_RICH, H) // wealth beyond measure
	// give them the good see prices trait
	ADD_TRAIT(H, TRAIT_SEEPRICES, JOB_TRAIT)

/datum/outfit/job/roguetown/councillor/huntmaster/pre_equip(mob/living/carbon/human/H)
	..()
	head = /obj/item/clothing/head/roguetown/roguehood/shalal/heavyhood
	armor = /obj/item/clothing/cloak/tabard/stabard/dungeon
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/lord/light // Look, it would be silly to get mauled by a single wolf
	pants = /obj/item/clothing/under/roguetown/trou/beltpants
	shoes = /obj/item/clothing/shoes/roguetown/boots
	saiga_shoes = /obj/item/clothing/shoes/roguetown/horseshoes/steel
	backl = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/goat
	backr = /obj/item/storage/backpack/rogue/satchel
	belt = /obj/item/storage/belt/rogue/leather
	beltl = /obj/item/rogueweapon/scabbard/sheath/noble
	beltr = /obj/item/quiver/arrows
	cloak = /obj/item/clothing/cloak/half/azuria //What peak is it sire? what do you think it is?
	id = /obj/item/clothing/ring/silver
	backpack_contents = list(
		/obj/item/hunting_map/white_stag = 1,
		/obj/item/hunting_map/boars = 1,
		/obj/item/storage/keyring/manorbase = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel = 1, //pawned off their fancier dagger for hunting gear
		/obj/item/storage/belt/rogue/pouch/coins/mid, // a mediocre pouch of coins
	)
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_UPPER_MIDDLE_CLASS, H) // bumped from lower-middle to match councillor floor
	// give them the shitty see prices trait
	ADD_TRAIT(H, TRAIT_SEEPRICES_SHITTY, JOB_TRAIT)
	ADD_TRAIT(H, TRAIT_MASTERFUL_HUNTER, JOB_TRAIT)
	// Level up butchering
	ADD_TRAIT(H, TRAIT_SURVIVAL_EXPERT, JOB_TRAIT)

/datum/outfit/job/roguetown/councillor/castellan/pre_equip(mob/living/carbon/human/H)
	..()
	armor = /obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat
	head = /obj/item/clothing/head/roguetown/chaperon/noble/court
	gloves = /obj/item/clothing/gloves/roguetown/rosa/two
	shoes = /obj/item/clothing/shoes/roguetown/rosa/eight
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/lord/light // Technically an important figure
	pants = /obj/item/clothing/under/roguetown/trou/beltpants
	saiga_shoes = /obj/item/clothing/shoes/roguetown/horseshoes/steel
	backl = /obj/item/storage/backpack/rogue/satchel/black
	belt = /obj/item/storage/belt/rogue/leather/plaquegold/noble
	beltl = /obj/item/rogueweapon/scabbard/sheath/noble
	cloak = /obj/item/clothing/cloak/half/azuria //What peak is it sire? what do you think it is?
	id = /obj/item/clothing/ring/silver
	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/storage/keyring/manorbase = 1,
		/obj/item/storage/belt/rogue/pouch/coins/mid, // a mediocre pouch of coins
	)
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_UPPER_MIDDLE_CLASS, H) // bumped from lower-middle to match councillor floor
	// give them the good see prices trait
	ADD_TRAIT(H, TRAIT_SEEPRICES, JOB_TRAIT)
	// Level past Jman if they want to
	ADD_TRAIT(H, TRAIT_SMITHING_EXPERT, JOB_TRAIT)
