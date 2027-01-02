//** ARCHETYPES **//

/datum/npc_archetype/rogue_dwarf
	abstract_type = /datum/npc_archetype/rogue_dwarf
	job = "Rogue Dwarf"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_TOUGH
	body = /datum/npc_body/mountain_dwarf
	statpack = /datum/npc_statpack/line/t2
	stat_modifiers = list("constitution" = 1, "speed" = -1)
	armor_training = ARMOR_CLASS_MEDIUM
	custom_fit_kit = TRUE
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/rogue_dwarf/warrior
	name = "Rogue Dwarf Warrior"
	loadouts = list(
		/datum/npc_loadout/armor/medium/rogue_dwarf,
		/datum/npc_loadout/weapon/rogue_dwarf,
	)

/datum/npc_archetype/rogue_dwarf/shieldbearer
	name = "Rogue Dwarf Shieldbearer"
	loadouts = list(
		/datum/npc_loadout/armor/medium/rogue_dwarf,
		/datum/npc_loadout/weapon/rogue_dwarf/shield,
	)

/datum/npc_archetype/rogue_dwarf/crossbowman
	name = "Rogue Dwarf Crossbowman"
	threat_point = THREAT_HIGH
	statpack = /datum/npc_statpack/marksman/t2
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/medium/rogue_dwarf,
		/datum/npc_loadout/weapon/rogue_dwarf_crossbow,
	)

/datum/npc_archetype/rogue_dwarf/miner
	name = "Rogue Dwarf Miner"
	threat_point = THREAT_MODERATE
	tactics = NPC_TACTICS_BASIC
	statpack = /datum/npc_statpack/line/t1
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_dwarf_miner,
		/datum/npc_loadout/weapon/rogue_dwarf_miner,
	)

/datum/npc_archetype/rogue_dwarf/miner/bomber
	name = "Rogue Dwarf Bomber"
	threat_point = THREAT_TOUGH
	ai_controller = /datum/ai_controller/human_npc/bomber
	loadouts = list(
		/datum/npc_loadout/armor/medium/rogue_dwarf_bomber,
		/datum/npc_loadout/kit/rogue_dwarf_bombs,
	)

/datum/npc_archetype/infamous/dwarf/isenban_dreng/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("constitution" = 3, "willpower" = 2, "strength" = 1, "speed" = -2)

/datum/npc_archetype/infamous/dwarf/hornwulf/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("strength" = 1, "constitution" = 3, "willpower" = 1, "intelligence" = -3, "speed" = -1, "perception" = -1)

//** ARMOR **//

/datum/npc_loadout/armor/medium/rogue_dwarf
	head = list(
		/obj/item/clothing/head/roguetown/helmet/kettle/minershelm,
		/obj/item/clothing/head/roguetown/helmet/horned,
	)
	cloak = /obj/item/clothing/cloak/half/orange
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/chain/iron
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/chainlegs/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/armor/light/rogue_dwarf_miner
	cloak = /obj/item/clothing/cloak/apron/blacksmith
	head = /obj/item/clothing/head/roguetown/helmet/kettle/minershelm
	neck = /obj/item/clothing/neck/roguetown/leather
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/armor/medium/rogue_dwarf_bomber
	head = /obj/item/clothing/head/roguetown/helmet/heavy/dwarven/smith
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/dwarven/smith
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/black
	gloves = /obj/item/clothing/gloves/roguetown/leather
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather/black

//** WEAPONS **//

/datum/npc_loadout/weapon/rogue_dwarf
	beltl = /obj/item/rogueweapon/huntingknife
	weapons = list(
		list(/obj/item/rogueweapon/greataxe),
		list(/obj/item/rogueweapon/mace/goden),
		list(/obj/item/rogueweapon/stoneaxe/woodcut/pick, /obj/item/rogueweapon/shield/wood),
	)

/datum/npc_loadout/weapon/rogue_dwarf/shield
	weapons = list(
		list(/obj/item/rogueweapon/stoneaxe/woodcut/pick, /obj/item/rogueweapon/shield/wood),
		list(/obj/item/rogueweapon/mace, /obj/item/rogueweapon/shield/wood),
	)

/datum/npc_loadout/weapon/rogue_dwarf_crossbow
	scavenged_from = list(
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/iron,
	)
	beltl = /obj/item/rogueweapon/huntingknife
	r_hand = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow
	beltr = /obj/item/quiver/bolt/standard

/datum/npc_loadout/weapon/rogue_dwarf_miner
	weapons = list(
		list(/obj/item/rogueweapon/pick),
		list(/obj/item/rogueweapon/shovel),
		list(/obj/item/rogueweapon/stoneaxe/woodcut/pick),
	)

/datum/npc_loadout/kit/rogue_dwarf_bombs
	r_hand = /obj/item/rogueweapon/pick
	neck = /obj/item/storage/belt/rogue/pouch/bombs
	beltl = /obj/item/storage/belt/rogue/pouch/bombs
