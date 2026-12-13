/datum/advclass/levy
	name = "Levy"
	tutorial = "When the Bailiff came knocking for you, it was the worst dae of your lyfe. Hastily pressed into the Crown's service with little more than a helmet, a household tool turned weapon and a bottle of beer for comfort, you joined the Levy squad.<br><br>As one of Azurea's so-called \"folk-heroes\", you are first to answer a peasant's reports of danger beyond the walls. Find the problem and solve it yourself or, if dire, send word for backup, and hold the line until the Armsmen or Wardens arrive to earn their keep."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_DESPISED)
	outfit = /datum/outfit/job/roguetown/adventurer/levy
	traits_applied = list(TRAIT_LEVY, TRAIT_HOMESTEAD_EXPERT)
	cmode_music = 'sound/music/cmode/towner/combat_towner2.ogg'
	category_tags = list(CTAG_TOWNER)
	townie_contract_gate_exempt = TRUE
	maximum_possible_slots = 5 // They're still Towners who contribute to the econ, even when not fighting or bog-larping.

	subclass_stats = list(
		STATKEY_CON = 1,
		STATKEY_STR = 1,
		STATKEY_WIL = 1,
		STATKEY_INT = -1,
	)

	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/sewing = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/tanning = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/carpentry = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/masonry = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/blacksmithing = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/armorsmithing = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/weaponsmithing = SKILL_LEVEL_NOVICE,
		/datum/skill/labor/lumberjacking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/mining = SKILL_LEVEL_NOVICE,
		/datum/skill/labor/farming = SKILL_LEVEL_NOVICE,
		/datum/skill/labor/butchering = SKILL_LEVEL_APPRENTICE,
	)
	subclass_choices = list(
		/datum/class_choice/levy_weapon,
		/datum/class_choice/levy_helm,
		/datum/class_choice/levy_cloak,
		/datum/class_choice/levy_armor,
	)

/datum/outfit/job/roguetown/adventurer/levy/pre_equip(mob/living/carbon/human/H)
	..()
	neck = /obj/item/clothing/neck/roguetown/coif
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots
	gloves = /obj/item/clothing/gloves/roguetown/leather
	backl = /obj/item/storage/backpack/rogue/satchel
	belt = /obj/item/storage/belt/rogue/leather
	beltl = /obj/item/flashlight/flare/torch/lantern
	beltr = /obj/item/rogueweapon/pick/bronze
	backpack_contents = list(
		/obj/item/rope = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/rogueweapon/huntingknife/throwingknife/triumph = 1,
		/obj/item/signal_horn = 1,
		/obj/item/paper/vinegar_healpot_recipe = 1,
		/obj/item/bog_cream = 1,
	)
	H.set_blindness(0)
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_DESTITUTE, H)

/datum/class_choice/levy_weapon
	name = "Weapon"
	options = list(
		"THE FAMILY SWORD (Sword)" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/sword/falchion/militia,
			"backr" = /obj/item/rogueweapon/scabbard/sword,
			"desc" = "Comes with a militia falchion.",
		),
		"A BIG KNIFE (Dagger)" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN),
			"l_hand" = /obj/item/rogueweapon/huntingknife/combat/iron,
			"backr" = /obj/item/rogueweapon/scabbard/sheath,
			"desc" = "Comes with a Combat Knife.",
		),
		"THE LEGENDARY BOG-STICK (Club)" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/mace/woodclub/militia,
			"desc" = "Comes with a militia club.",
		),
		"THE BOGMAN'S BOW (Sling)" = list(
			"skills" = list(/datum/skill/combat/slings = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/quiver/sling/iron,
			"l_hand" = /obj/item/quiver/sling/iron,
			"backr" = /obj/item/gun/ballistic/revolver/grenadelauncher/sling/wood/bog,
		),
		"AN OLDE CATTLE LASH (Whip)" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/whip,
			"desc" = "Comes with a whip.",
		),
		"THE FINEST PITCHFORK (Polearm)" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/spear/militia,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
			"desc" = "Comes with a militia spear.",
		),
		"THE GOOD DAE'S GREETINGS (Polearm)" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/woodstaff/militia,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
			"desc" = "Comes with a militia Goedendag.",
		),
		"MINE THRESHER (Flail)" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/flail/militia,
			"desc" = "Comes with a militia flail.",
		),
		"MINE WAR THRESHER (Flail, 2H)" = list(
			"skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/flail/peasantwarflail,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"A GOOD SHOVEL (Axe)" = list(
			"skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/greataxe/militia,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
			"desc" = "Comes with a militia greataxe.",
		),
		"THE MINER'S PICKAXE (Pickaxe)" = list(
			"skills" = list(/datum/skill/labor/mining = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/pick/militia,
			"desc" = "Comes with a militia pickaxe.",
		),
		"MINE SCYTHE (Scythe)" = list(
			"skills" = list(/datum/skill/labor/farming = SKILL_LEVEL_JOURNEYMAN),
			"r_hand" = /obj/item/rogueweapon/scythe/militia,
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
			"desc" = "Comes with a militia scythe.",
		),
		"THE RELIABLE VOLFKILLER (Staff)" = list(
			"skills" = list(/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN),
			"backr" = /obj/item/rogueweapon/woodstaff/quarterstaff/virtue,
		),
		"THE WHOLE KITCHEN (Mess Kit + Cleaver)" = list(
			"skills" = list(
				/datum/skill/craft/cooking = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
			),
			"r_hand" = /obj/item/storage/gadget/messkit,
			"l_hand" = /obj/item/rogueweapon/huntingknife/chefknife/cleaver,
			"desc" = "Comes with a mess kit and cleaver.",
		),
		"THESE GODS-GIVEN FISTS (Unarmed & Wrestling)" = list(
			"skills" = list(
				/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
			),
			"traits" = list(TRAIT_CIVILIZEDBARBARIAN),
			"gloves" = /obj/item/clothing/gloves/roguetown/bandages/weighted,
			"desc" = "Comes with handwraps.",
		),
	)

/datum/class_choice/levy_helm
	name = "Helm"
	slot = "head"
	options = list(
		"Nasal Helmet" = /obj/item/clothing/head/roguetown/helmet/nasal/iron,
		"Kettle Helmet" = /obj/item/clothing/head/roguetown/helmet/kettle/iron,
		"Leather Helmet" = /obj/item/clothing/head/roguetown/helmet/leather,
		"Sallet Helmet" = /obj/item/clothing/head/roguetown/helmet/sallet/iron,
		"Skull Cap" = /obj/item/clothing/head/roguetown/helmet/skullcap,
		"Chain coif" = /obj/item/clothing/neck/roguetown/chaincoif/iron,
		"None",
	)

/datum/class_choice/levy_cloak
	name = "Cloak"
	slot = "cloak"
	options = list(
		"Levy Tabard" = /obj/item/clothing/cloak/tabard/stabard/bog/levy,
		"Levy hood" = /obj/item/clothing/cloak/tabard/stabard/bog/levy/hood,
	)

/datum/class_choice/levy_armor
	name = "Armor"
	options = list(
		"Leather Armor" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather,
			"pants" = /obj/item/clothing/under/roguetown/tights/clothlegs,
		),
		"Gambeson Armor" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/gambeson,
			"pants" = /obj/item/clothing/under/roguetown/trou/leather,
		),
	)

//A note for the Doc!
/obj/item/paper/vinegar_healpot_recipe
	name = "Healing Juice Recipe"
	desc = "One of the Levy's finest discoveries. The secret formula to make a healing potion that transcends all alchemy!"
	info = {"
		<font face='Times New Roman' color='#000000'>
		- Get a barrel or a distiller.<br><br>
		- Pour in at least 200 drams of water.<br><br>
		- Go for the Fish Vinegar. That's the potion base.<br><br>
		- Add HONEY, calendula, fish mince, salt, and a healthy dose of love and care. The quantity is as 'as much as it feels right'. You'll understand.<br>
		- Wait a little while.<br><br>
		- Once it stops bubbling and smells like home, it's ready.<br><br>
		- Bottle it with a bottlin' kit.<br><br>
		- Voila!~ This brew is guaranteed to put some hair on your chest; and remember: 'Real Bogdwellers don't whine! They drink wine!'
		</font>
	"}
