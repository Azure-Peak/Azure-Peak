//** ARCHETYPES **//

/datum/npc_archetype/peasant_rebel
	abstract_type = /datum/npc_archetype/peasant_rebel
	job = "Peasant Rebel"
	origin = /datum/virtue/origin/azuria
	tactics = NPC_TACTICS_BASIC
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_MODERATE
	body = /datum/npc_body/northern_commoner/soldier/militia/deserter
	patron = NPC_MARTIAL_PATRONS
	statpack = /datum/npc_statpack/line/t1
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_APPRENTICE

/datum/npc_archetype/peasant_rebel/militiaman
	name = "Peasant Rebel Militiaman"
	loadouts = list(
		/datum/npc_loadout/armor/light/peasant_rebel_militiaman,
		/datum/npc_loadout/weapon/peasant_rebel_militiaman,
	)

/datum/npc_archetype/peasant_rebel/peasant
	name = "Peasant Rebel"
	threat_point = THREAT_LOW
	statpack = /datum/npc_statpack/line/t0
	melee = SKILL_LEVEL_NOVICE
	brawl = SKILL_LEVEL_NOVICE
	loadouts = list(
		/datum/npc_loadout/armor/light/peasant_rebel,
		/datum/npc_loadout/weapon/peasant_rebel,
	)

/datum/npc_archetype/peasant_rebel/shieldman
	name = "Peasant Rebel Shieldman"
	threat_point = THREAT_HIGH
	statpack = /datum/npc_statpack/line/t2
	melee = SKILL_LEVEL_JOURNEYMAN
	loadouts = list(
		/datum/npc_loadout/armor/light/peasant_rebel_militiaman/shieldman,
		/datum/npc_loadout/weapon/peasant_rebel_shieldman,
	)

/datum/npc_archetype/peasant_rebel/bowman
	name = "Peasant Rebel Bowman"
	statpack = /datum/npc_statpack/marksman/t1
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/light/peasant_rebel_militiaman,
		/datum/npc_loadout/weapon/militia_bow,
	)

/datum/npc_archetype/peasant_rebel/bomber
	name = "Peasant Rebel Bomber"
	threat_point = THREAT_HIGH
	ai_controller = /datum/ai_controller/human_npc/bomber
	loadouts = list(
		/datum/npc_loadout/armor/light/peasant_rebel_militiaman,
		/datum/npc_loadout/kit/peasant_rebel_bombs,
	)

//** ARMOR **//

/datum/npc_loadout/armor/light/peasant_rebel
	head = list(
		/obj/item/clothing/head/roguetown/strawhat = 2,
		/obj/item/clothing/head/roguetown/headband/red = 1,
	)
	mask = list(
		/obj/item/clothing/mask/rogue/ragmask/red = 1,
		NPC_NOTHING = 1,
	)
	cloak = /obj/item/clothing/cloak/sash
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	armor_aesthetic = list(
		/obj/item/clothing/suit/roguetown/shirt/undershirt = 1,
		/obj/item/clothing/suit/roguetown/shirt/undershirt/brown = 1,
	)
	pants = /obj/item/clothing/under/roguetown/trou
	shoes = list(
		/obj/item/clothing/shoes/roguetown/simpleshoes = 1,
		/obj/item/clothing/shoes/roguetown/boots/leather = 1,
	)
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/peasant_rebel_militiaman
	head = /obj/item/clothing/head/roguetown/armingcap
	mask = /obj/item/clothing/mask/rogue/ragmask/red
	cloak = /obj/item/clothing/cloak/sash
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/peasant_rebel_militiaman/shieldman
	head = /obj/item/clothing/head/roguetown/helmet/kettle/iron
	neck = /obj/item/clothing/neck/roguetown/leather
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather

//** WEAPONS **//

/datum/npc_loadout/weapon/peasant_rebel
	weapons = list(
		list(/obj/item/rogueweapon/pitchfork),
		list(/obj/item/rogueweapon/sickle),
		list(/obj/item/rogueweapon/hoe),
	)

/datum/npc_loadout/weapon/peasant_rebel_militiaman
	weapons = list(
		list(/obj/item/rogueweapon/spear/militia),
		list(/obj/item/rogueweapon/sword/falchion/militia),
	)

/datum/npc_loadout/weapon/peasant_rebel_shieldman
	r_hand = /obj/item/rogueweapon/mace/cudgel
	l_hand = /obj/item/rogueweapon/shield/wood

/datum/npc_loadout/kit/peasant_rebel_bombs
	r_hand = /obj/item/rogueweapon/sickle
	neck = /obj/item/storage/belt/rogue/pouch/bombs
	beltl = /obj/item/storage/belt/rogue/pouch/bombs
