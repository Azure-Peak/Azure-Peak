//** ARCHETYPES **//

/datum/npc_archetype/orc
	abstract_type = /datum/npc_archetype/orc
	stat_modifiers = list("intelligence" = -2, "strength" = 1)
	tactics = NPC_TACTICS_BASIC
	job = "Savage Orc"
	category = FACTION_ORCS
	faction_tag = "orcs"
	body = /datum/npc_body/orc
	patron = /datum/patron/inhumen/graggar
	athletics = SKILL_LEVEL_EXPERT
	survival = SKILL_LEVEL_APPRENTICE

/datum/npc_archetype/orc/savage
	name = "Savage Orc"
	statpack = /datum/npc_statpack/heavy/t1
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	crafting = SKILL_LEVEL_NOVICE //light labor skills for armor repairs and such, equipment is so-so, with good stats
	loadouts = list(
		/datum/npc_loadout/armor/light/hide,
		/datum/npc_loadout/kit/orc_flavor,
		/datum/npc_loadout/weapon/orc_axe_shield,
	)

/datum/npc_archetype/orc/savage/archer
	name = "Savage Orc Archer"
	threat_point = THREAT_HIGH
	statpack = /datum/npc_statpack/marksman/t1
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/light/hide,
		/datum/npc_loadout/kit/orc_flavor/archer,
		/datum/npc_loadout/weapon/orc_bow,
	)
	ai_controller = /datum/ai_controller/human_npc/archer

// Underarmored orc with incomplete protection, bone axe / spear, and slow speed
/datum/npc_archetype/orc/footsoldier
	name = "Orc Footsoldier"
	threat_point = THREAT_HIGH
	statpack = /datum/npc_statpack/heavy/t1
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/light/hide/mixed,
		/datum/npc_loadout/kit/orc_fur_flavor/footsoldier,
		/datum/npc_loadout/weapon/orc_footsoldier,
	)

// Slightly armored orc with slight facial protection, incomplete chainmail and spear / sword
/datum/npc_archetype/orc/marauder
	name = "Orc Marauder"
	threat_point = THREAT_DANGEROUS
	statpack = /datum/npc_statpack/heavy/t2
	armor_training = ARMOR_CLASS_MEDIUM
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	skills = list(/datum/skill/labor/mining = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/medium/chainmail,
		/datum/npc_loadout/kit/orc_fur_flavor/marauder,
		/datum/npc_loadout/weapon/orc_marauder,
	)

// Lightly armored orc in light armor with no pain stun, and duel-wielder oriented weapons
/datum/npc_archetype/orc/berserker
	name = "Orc Berserker"
	threat_point = THREAT_DANGEROUS
	statpack = /datum/npc_statpack/line/t2
	traits = list(TRAIT_NOPAINSTUN, TRAIT_CRITICAL_RESISTANCE)
	brawl = SKILL_LEVEL_JOURNEYMAN
	skills = list(
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/mining = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/hide/gambeson,
		/datum/npc_loadout/kit/orc_fur_flavor/berserker,
		/datum/npc_loadout/weapon/orc_berserker,
	)

// Heavily armored orc with complete iron protection, heavy armor, and a two hander. Is able to do special attacks.
/datum/npc_archetype/orc/warlord
	tactics = NPC_TACTICS_TRAINED
	name = "Orc Warlord"
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/racial_base
	stat_modifiers = list("strength" = 2, "willpower" = 2, "constitution" = 1)
	player_statpack = /datum/statpack/physical/trained
	armor_training = ARMOR_CLASS_HEAVY
	melee = SKILL_LEVEL_EXPERT
	brawl = SKILL_LEVEL_EXPERT
	loadouts = list(
		/datum/npc_loadout/armor/heavy/banded_iron,
		/datum/npc_loadout/kit/orc_fur_flavor/warlord,
		/datum/npc_loadout/weapon/orc_warlord,
	)

/datum/npc_archetype/orc/warlord/juggernaut
	name = "Orc Juggernaut"
	job = "Orc Juggernaut"
	threat_point = THREAT_ELITE
	body = /datum/npc_body/orc/juggernaut
	statpack = /datum/npc_statpack/heavy/t4
	stat_modifiers = list("intelligence" = -2, "strength" = 1)
	player_statpack = null
	traits = list(TRAIT_BADTRAINER)
	melee = SKILL_LEVEL_EXPERT
	skills = list(/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/iron_chain/full_plate/iron_coif,
		/datum/npc_loadout/kit/orc_fur_flavor/warlord,
		/datum/npc_loadout/weapon/orc_warlord,
	)

/datum/npc_archetype/orc/warlord/infamous
	tactics = NPC_TACTICS_ELITE
	threat_point = THREAT_APEX
	custom_fit_kit = TRUE
	loadouts = list(
		/datum/npc_loadout/armor/heavy/orc_infamous,
		/datum/npc_loadout/kit/orc_fur_flavor/warlord,
		/datum/npc_loadout/weapon/orc_warlord/infamous,
	)

/datum/npc_archetype/orc/warlord/graggarite
	name = "Graggarite Warlord"
	job = "Graggarite Warlord"
	threat_point = THREAT_ELITE_PLUS
	statpack = /datum/npc_statpack/heavy/t4
	stat_modifiers = list("strength" = 1, "perception" = 1, "intelligence" = 1)
	player_statpack = null
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	loadouts = list(
		/datum/npc_loadout/kit/graggar_knight_flavor,
		/datum/npc_loadout/kit/orc_fur_flavor/warlord/graggarite,
		/datum/npc_loadout/armor/luxplate/graggar,
		/datum/npc_loadout/weapon/graggar,
	)

/datum/npc_archetype/orc/warlord/juggernaut/infamous
	tactics = NPC_TACTICS_ELITE
	threat_point = THREAT_APEX
	custom_fit_kit = TRUE
	loadouts = list(
		/datum/npc_loadout/armor/heavy/orc_infamous,
		/datum/npc_loadout/kit/orc_fur_flavor/warlord,
		/datum/npc_loadout/weapon/orc_warlord/infamous,
	)

/datum/npc_archetype/orc/warlord/juggernaut/graggarite
	name = "Graggarite Juggernaut"
	job = "Graggarite Juggernaut"
	threat_point = THREAT_ELITE_PLUS
	stat_modifiers = list("strength" = 1, "constitution" = 1, "perception" = 1, "intelligence" = 1)
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	loadouts = list(
		/datum/npc_loadout/kit/graggar_knight_flavor,
		/datum/npc_loadout/kit/orc_fur_flavor/warlord/graggarite,
		/datum/npc_loadout/armor/luxplate/graggar_heavy,
		/datum/npc_loadout/weapon/orc_warlord,
	)

//** BODY **//

/datum/npc_body/orc/juggernaut/get_head_sellprice()
	return HEAD_BOUNTY_BIG_GUY

//** ARMOR **//

/datum/npc_loadout/armor/heavy/orc_infamous
	head = /obj/item/clothing/head/roguetown/helmet/heavy/knight
	neck = /obj/item/clothing/neck/roguetown/bevor
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/platelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

//** FLAVOR **//

/datum/npc_loadout/kit/orc_flavor
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/vagrant
	shoes = /obj/item/clothing/shoes/roguetown/gladiator
	mask = /obj/item/clothing/mask/rogue/skullmask
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather

/datum/npc_loadout/kit/orc_flavor/archer
	clear_slots = list("head", "mask", "neck")
	armor = /obj/item/clothing/suit/roguetown/shirt/rags

/datum/npc_loadout/kit/orc_fur_flavor
	abstract_type = /datum/npc_loadout/kit/orc_fur_flavor
	belt = /obj/item/storage/belt/rogue/leather/battleskirt/barbarian //Cosmetic + Holding repair kits for looting mostly.
	cloak = list(
		/obj/item/clothing/cloak/raincloak/furcloak/brown,
		/obj/item/clothing/cloak/raincloak/furcloak/black,
		/obj/item/clothing/cloak/raincloak/furcloak, //White
		/obj/item/clothing/cloak/volfmantle,
	)

/datum/npc_loadout/kit/orc_fur_flavor/footsoldier
	beltl = list(
		/obj/item/repair_kit/bad = 8, //So you can get repair kits easier from looting them
		NPC_NOTHING = 92,
	)
	id = list(
		/obj/item/clothing/neck/roguetown/psicross/inhumen/graggar = 10, //SHATTER MY BINDS
		NPC_NOTHING = 90,
	)
	pants = /obj/item/clothing/under/roguetown/loincloth
	shoes = /obj/item/clothing/shoes/roguetown/gladiator
	mask = /obj/item/clothing/mask/rogue/skullmask
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather

/datum/npc_loadout/kit/orc_fur_flavor/marauder
	beltl = list(
		/obj/item/repair_kit/bad = 10, //So you can get repair kits easier from looting them
		NPC_NOTHING = 90,
	)
	id = list(
		/obj/item/clothing/neck/roguetown/psicross/inhumen/graggar = 10, //SHATTER MY BINDS
		NPC_NOTHING = 90,
	)

/datum/npc_loadout/kit/orc_fur_flavor/berserker
	beltl = list(
		/obj/item/repair_kit/bad = 15, //So you can get repair kits easier from looting them
		NPC_NOTHING = 85,
	)
	id = list(
		/obj/item/clothing/neck/roguetown/psicross/inhumen/graggar = 20, //SHATTER MY BINDS
		NPC_NOTHING = 80,
	)

/datum/npc_loadout/kit/orc_fur_flavor/warlord
	belt = /obj/item/storage/belt/rogue/leather/battleskirt/black //Cosmetic + Holding repair kits for looting mostly.
	backpack_contents = list(
		/obj/item/repair_kit/bad,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot,
		/obj/item/natural/whetstone,
	)
	beltl = /obj/item/reagent_containers/glass/bottle/waterskin/water
	beltr = /obj/item/flashlight/flare/torch/lantern/prelit
	id = list(
		/obj/item/clothing/neck/roguetown/psicross/inhumen/graggar = 60, //SHATTER MY BINDS
		NPC_NOTHING = 40,
	)

// graggar_knight_flavor already packs the vial and whetstone; backpack_contents stack across loadouts.
/datum/npc_loadout/kit/orc_fur_flavor/warlord/graggarite
	backpack_contents = list(/obj/item/repair_kit/bad)

//** WEAPONS **//

/datum/npc_loadout/weapon/orc_axe_shield
	r_hand = /obj/item/rogueweapon/stoneaxe/boneaxe
	l_hand = /obj/item/rogueweapon/shield/wood

/datum/npc_loadout/weapon/orc_bow
	r_hand = /obj/item/rogueweapon/stoneaxe/boneaxe
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow
	backl = /obj/item/quiver/npc

/datum/npc_loadout/weapon/orc_footsoldier
	weapons = list(
		list(/obj/item/rogueweapon/stoneaxe/boneaxe),
		list(/obj/item/rogueweapon/spear/bonespear, /obj/item/rogueweapon/shield/wood), // Help preserve integrity
		list(/obj/item/rogueweapon/mace/cudgel/copper),
	)

/datum/npc_loadout/weapon/orc_marauder
	weapons = list(
		list(/obj/item/rogueweapon/spear),
		list(/obj/item/rogueweapon/sword/short/falchion, /obj/item/rogueweapon/shield/wood), // Help preserve integrity
		list(/obj/item/rogueweapon/mace), // Threat to parry-er
		list(/obj/item/rogueweapon/greataxe),
		list(/obj/item/rogueweapon/pick/militia),
	)

/datum/npc_loadout/weapon/orc_berserker
	traits = list(TRAIT_DUALWIELDER)
	weapons = list(
		list(/obj/item/rogueweapon/huntingknife/idagger, /obj/item/rogueweapon/huntingknife/idagger),
		list(/obj/item/rogueweapon/stoneaxe/handaxe, /obj/item/rogueweapon/stoneaxe/handaxe),
		list(/obj/item/rogueweapon/sword/sabre/bronzekhopesh, /obj/item/rogueweapon/sword/sabre/bronzekhopesh),
	)

/datum/npc_loadout/weapon/orc_warlord
	backr = /obj/item/rogueweapon/stoneaxe/woodcut/steel
	weapons = list(
		list(/obj/item/rogueweapon/halberd/bardiche),
		list(/obj/item/rogueweapon/halberd),
		list(/obj/item/rogueweapon/greataxe),
		list(/obj/item/rogueweapon/eaglebeak/lucerne),
		list(/obj/item/rogueweapon/mace/goden),
		list(/obj/item/rogueweapon/greatsword/iron),
	)

/datum/npc_loadout/weapon/orc_warlord/infamous
	bound_weapons = list(/obj/item/rogueweapon/mace/goden/steel)
	weapons = list(
		list(/obj/item/rogueweapon/halberd/bardiche),
		list(/obj/item/rogueweapon/halberd),
		list(/obj/item/rogueweapon/greataxe/steel),
		list(/obj/item/rogueweapon/eaglebeak),
		list(/obj/item/rogueweapon/mace/goden/steel),
	)
