/datum/advclass/wretch/vigilante
	name = "Masked Lunatic"
	tutorial = "You were a disenfranchised pauper, sickened by the rampant corruption of the garrison - or perhaps, just a crazed vagrant in a costume? Whether those brutalized 'thieves' were justified in their acts is up to YOU to decide, not them! You specialize in utilizing your various gadgets and thrown projectiles to dote out JUSTICE, however you see it fit."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/wretch/vigilante
	cmode_music = 'sound/music/combatmaniac.ogg'
	class_select_category = CLASS_CAT_ROGUE
	category_tags = list(CTAG_WRETCH)
	traits_applied = list(TRAIT_PERFECT_TRACKER)
	subclass_virtues = list(
		/datum/virtue/combat/guarded
	)
	maximum_possible_slots = 1 // There can only be one.
	extra_context = "This class is best experienced without preparation."
	subclass_skills = list(
		/datum/skill/misc/swimming = SKILL_LEVEL_EXPERT, //To make a clean getaway from the constables
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT, // RUN BOY RUN
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN, // To escape grapplers, fuck you
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/sewing = SKILL_LEVEL_APPRENTICE, //To make your own costumes.
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE, //You WILL be getting neckstabbed A LOT.
		/datum/skill/misc/tracking = SKILL_LEVEL_EXPERT, //SNIFF OUT JUSTICE.
	)
	subclass_stashed_items = list(
		"Sewing Kit" =	/obj/item/repair_kit,
		"Stashed Funds" = /obj/item/roguecoin/silver/pile/wretchpile,
	)
	subclass_choices = list(
		/datum/class_choice/vigilante_archetype,
		/datum/class_choice/vigilante_watchman_weapon,
	)

/datum/outfit/job/roguetown/wretch/vigilante/pre_equip(mob/living/carbon/human/H)
	neck = /obj/item/clothing/neck/roguetown/chaincoif/ //So your skull isn't caved in if you decide to wear a cool hat.
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	backr = /obj/item/storage/backpack/rogue/satchel
	belt = /obj/item/storage/belt/rogue/leather/tossbelt/blade/black/steel
	gloves = /obj/item/clothing/gloves/roguetown/plate
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/iron
	wrists = /obj/item/clothing/wrists/roguetown/bracers/jackchain
	backpack_contents = list(
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/flashlight/flare/torch/lantern/prelit = 1,
		/obj/item/rope/chain = 1,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot = 1,	//Small health vial
		)
	if(H.mind)
		H.set_blindness(0)
		wanted_bounty = new /datum/wanted_bounty/wretch(H)

/datum/class_choice/vigilante_archetype
	name = "Archetype"
	options = list(
		"The Watchman" = list( //Face-to-face CQC. No crit resist. Pure aura. Rorschach.
			"skills" = list(
				/datum/skill/combat/wrestling = SKILL_LEVEL_MASTER, //If a MAA is allowed to have master wrestling, this guy can too. Blow me.
				/datum/skill/misc/athletics = SKILL_LEVEL_MASTER, //I can do this all day.
			),
			"stats" = list(STATKEY_STR = 2, STATKEY_CON = 1, STATKEY_WIL = 3),
			"traits" = list(TRAIT_NOPAINSTUN, TRAIT_BLOOD_RESISTANCE),
			"backl" = /obj/item/storage/backpack/rogue/backpack/bagpack,
			"beltr" = /obj/item/rogueweapon/stoneaxe/hurlbat,
			"head" = /obj/item/clothing/head/roguetown/roguehood/shalal/heavyhood,
			"cloak" = /obj/item/clothing/cloak/thief_cloak,
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat,
		),
		"The Gadgeteer" = list( //Make gadgets, be precise and smart. Think ahead before you start swinging. Nite Owl.
			"skills" = list(
				/datum/skill/misc/lockpicking = SKILL_LEVEL_EXPERT, //Investigations
				/datum/skill/combat/slings = SKILL_LEVEL_EXPERT, // Funny as shit to use.
				/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN, //Last resort CQC. Enough def on a quarterstaff to fight defensively, not enough to be truly offensive.
				/datum/skill/combat/staves = SKILL_LEVEL_EXPERT, //Realized NOBODY was running this class because it was abysmal at combat with jman. Woe.
				/datum/skill/misc/sneaking = SKILL_LEVEL_EXPERT, //I lurk in the shadows...
				/datum/skill/craft/crafting = SKILL_LEVEL_EXPERT, //Crafty
				/datum/skill/misc/climbing = SKILL_LEVEL_MASTER, // Escape routes
				/datum/skill/craft/engineering = SKILL_LEVEL_JOURNEYMAN, //Make your own tinkering tools and smokebombs
				/datum/skill/craft/smelting = SKILL_LEVEL_JOURNEYMAN, //Just so your smelted ingots aren't ruined
			),
			"stats" = list(STATKEY_INT = 3, STATKEY_WIL = 3, STATKEY_PER = 3),
			"traits" = list(TRAIT_BLOOD_RESISTANCE), //Bloodres but no nopainstun, this is very squishy for a light armor class.
			"backl" = /obj/item/rogueweapon/woodstaff/quarterstaff/steel, //nonlethal takedowns
			"beltr" = /obj/item/quiver/sling/iron,
			"l_hand" = /obj/item/grapplinghook,
			"r_hand" = /obj/item/explosive/impact/smoke/bomb,
			"beltl" = /obj/item/explosive/impact/smoke/bomb,
			"cloak" = /obj/item/clothing/cloak/cape/puritan,
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather/studded,
			"mask" = /obj/item/clothing/mask/rogue/duelmask,
			"backpack_contents" = list(
				/obj/item/lockpickring/mundane = 1,
				/obj/item/gun/ballistic/revolver/grenadelauncher/sling = 1,
			),
		),
		"I AM JUSTICE INCARNATE!!!" = list( //THROW SHIT AT PEOPLE. RANDOM BULLSHIT GO!!!! MOON KNIGHT.
			"skills" = list(
				/datum/skill/magic/arcane = SKILL_LEVEL_NOVICE,
				/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
				/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
				/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,
			),
			"stats" = list(STATKEY_SPD = 2, STATKEY_WIL = 1, STATKEY_INT = 4), //Hilarious
			"traits" = list(TRAIT_DODGEEXPERT), // You LITERALLY get no weapon skills. You're throwing shit at enemies.
			"spells" = list(/datum/action/cooldown/spell/magicians_brick), //Trust the plan.
			"beltr" = /obj/item/rogueweapon/stoneaxe/hurlbat,
			"r_hand" = /obj/item/rogueweapon/stoneaxe/hurlbat,
			"l_hand" = /obj/item/rogueweapon/stoneaxe/hurlbat,
			"beltl" = /obj/item/quiver/javelin/steel,
			"backl" = /obj/item/quiver/javelin/steel,
			"cloak" = /obj/item/clothing/cloak/cape,
			"mask" = /obj/item/clothing/mask/rogue/facemask,
		),
	)

/datum/class_choice/vigilante_watchman_weapon
	name = "Weapon"
	requires = list("Archetype" = "The Watchman")
	options = list(
		"THE FISTS OF JUSTICE ARE UNISEX!" = list("skills" = list(/datum/skill/combat/unarmed = SKILL_LEVEL_MASTER), "traits" = list(TRAIT_CIVILIZEDBARBARIAN)), //It's sovl.
		"JUSTICE DISPENSED THROUGH KNUCKLE AND BLADE!" = list("skills" = list(/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT), "l_hand" = /obj/item/rogueweapon/katar, "r_hand" = /obj/item/clothing/gloves/roguetown/knuckles), //No Civbarb.
	)
