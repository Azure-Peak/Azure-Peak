/datum/advclass/wretch/munitioneer
	name = "Munitioneer"
	tutorial = "You are a true devotee of the God of the Forge; a wandering priest of Malum, your altar an anvil and your prayer the hiss of steam from a fresh-wrought blade. You care little for 'politics' or 'schisms'; you are a hammer in a worlde of nails."

	outfit = /datum/outfit/job/roguetown/wretch/munitioneer
	cmode_music = 'sound/music/combat_dwarf.ogg'
	class_select_category = CLASS_CAT_WARRIOR
	category_tags = list(CTAG_WRETCH)
	traits_applied = list(TRAIT_TRAINED_SMITH, TRAIT_SMITHING_EXPERT, TRAIT_HOMESTEAD_EXPERT, TRAIT_RITUALIST)
	maximum_possible_slots = 1 // do we need TWO antag weapon factories?
	subclass_stats = list(
		STATKEY_STR = 1,
		STATKEY_CON = 2,
		STATKEY_INT = 2,
		STATKEY_PER = 1, // heretic that trades armor for crafting skills. 9 statspread, like guildsmaster.
		STATKEY_LCK = 2
	)
	subclass_skills = list(
		/datum/skill/combat/crossbows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/axes = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/crafting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/carpentry = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/labor/lumberjacking = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/masonry = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/ceramics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/sewing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/tanning =	SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/armorsmithing = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/blacksmithing = SKILL_LEVEL_MASTER,
		/datum/skill/craft/weaponsmithing = SKILL_LEVEL_EXPERT,
		/datum/skill/labor/mining = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/smelting = SKILL_LEVEL_EXPERT,
		/datum/skill/magic/holy = SKILL_LEVEL_JOURNEYMAN, //Literal Priest of Malum, but we don't want to step on the toes of heretics.
		/datum/skill/craft/engineering = SKILL_LEVEL_JOURNEYMAN
	)
	subclass_stashed_items = list(
		"Sewing Kit" =	/obj/item/repair_kit,
		"Stashed Funds" = /obj/item/roguecoin/silver/pile/munitioneerpile, //uniquely gets 75 vs 50 starting funds
	)
	subclass_choices = list(
		/datum/class_choice/munitioneer_weapon,
	)
/datum/outfit/job/roguetown/wretch/munitioneer/pre_equip(mob/living/carbon/human/H)
	to_chat(H, span_warning("You are a passable warrior- though weak- but your true strength lies in your ability to bend the resources of Azuria to your will."))
	has_loadout = TRUE
	head = /obj/item/clothing/head/roguetown/roguehood/warden/munitioneer
	mask = /obj/item/clothing/mask/rogue/facemask/steel/paalloy
	neck = /obj/item/clothing/neck/roguetown/gorget
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	cloak = /obj/item/clothing/cloak/templar/malumite
	armor = /obj/item/clothing/suit/roguetown/armor/leather/studded
	shirt = /obj/item/clothing/suit/roguetown/shirt/tunic/white
	backl = /obj/item/storage/backpack/rogue/backpack
	beltl = /obj/item/flashlight/flare/torch/lantern/prelit
	beltr = /obj/item/storage/hip/orestore/bronze
	belt = /obj/item/storage/backpack/rogue/satchel/beltpack
	gloves = /obj/item/clothing/gloves/roguetown/angle/grenzelgloves/blacksmith
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	wrists = /obj/item/clothing/neck/roguetown/psicross/malum
	backpack_contents = list(
		/obj/item/rogueweapon/tongs/bronze = 1,
		/obj/item/ritechalk = 1,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot = 1,
		/obj/item/rogueweapon/huntingknife/combat = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/riddleofsteel = 1,
		/obj/item/rogueweapon/chisel/bronze = 1,
		/obj/item/rogueweapon/handsaw/bronze = 1,
		/obj/item/rogueweapon/hammer/bronze = 2, //so you can split efforts if you get several in on a fort.
		/obj/item/dye_brush = 1
		)
	if(H.mind)
		wanted_bounty = new /datum/wanted_bounty/wretch(H)

/datum/outfit/job/roguetown/wretch/munitioneer/choose_loadout(mob/living/carbon/human/H)
	. = ..()
	if(H.mind)
		H.set_patron(/datum/patron/divine/malum)
		H.AddComponent(/datum/component/ore_sight) // controversial, and powerful, but it means you're spending less Wretch Time just mining.
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T4, passive_gain = CLERIC_REGEN_MINOR, devotion_limit = CLERIC_REQ_4)	//Minor regen, is pre-emptively leveled up to T4 to avoid grind and support.

/datum/class_choice/munitioneer_weapon
	name = "Weapon"
	options = list(
		"Path of the Hammer - Steel Warhammer" = list("skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT), "r_hand" = /obj/item/rogueweapon/mace/warhammer/steel),
		"Path of the Crossbow - Crossbow and Bolts" = list("skills" = list(/datum/skill/combat/crossbows = SKILL_LEVEL_EXPERT), "r_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow, "l_hand" = /obj/item/quiver/bolt/standard),
		"Path of the Pick - Pulaski Axe" = list("skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT), "r_hand" = /obj/item/rogueweapon/stoneaxe/woodcut/pick),
		"Path of Artifice - Steel Wrench and Engineering" = list("skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT, /datum/skill/craft/engineering = SKILL_LEVEL_EXPERT), "r_hand" = /obj/item/rogueweapon/contraption/linker/mace/big/steel/precharged), //they can level engineering already- the wrench is a downgrade from the warhammer, but someone picking this probably wants to be an engineer
	)
