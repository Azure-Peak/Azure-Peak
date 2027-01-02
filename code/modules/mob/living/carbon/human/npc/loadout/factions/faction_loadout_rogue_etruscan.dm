//** ARCHETYPES **//

/datum/npc_archetype/rogue_etruscan
	abstract_type = /datum/npc_archetype/rogue_etruscan
	job = "Rogue Etruscan"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_HIGH
	name_culture = /datum/name_culture/etruscan_italian
	body = /datum/npc_body/northern_commoner/soldier/rogue_etruscan
	patron = NPC_ETRUSCAN_PATRONS
	carries_pouch = TRUE
	statpack = /datum/npc_statpack/line/t1
	armor_training = ARMOR_CLASS_MEDIUM
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/rogue_etruscan/pikeman
	name = "Rogue Etruscan Picchiere"
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_etruscan,
		/datum/npc_loadout/weapon/rogue_etruscan_pike,
	)

/datum/npc_archetype/rogue_etruscan/levy
	name = "Rogue Etruscan Peón"
	threat_point = THREAT_MODERATE
	tactics = NPC_TACTICS_BASIC
	name_culture = /datum/name_culture/etruscan_spanish
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_etruscan_levy,
		/datum/npc_loadout/weapon/rogue_etruscan_levy,
	)

/datum/npc_archetype/rogue_etruscan/shieldman
	name = "Rogue Etruscan Rodelero"
	threat_point = THREAT_TOUGH
	name_culture = /datum/name_culture/etruscan_spanish
	statpack = /datum/npc_statpack/line/t2
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_etruscan_shieldman,
		/datum/npc_loadout/weapon/rogue_etruscan_shield,
	)

/datum/npc_archetype/rogue_etruscan/duelist
	name = "Rogue Etruscan Bravo"
	threat_point = THREAT_TOUGH
	statpack = /datum/npc_statpack/light/t2
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_etruscan_duelist,
		/datum/npc_loadout/weapon/rogue_etruscan_duelist,
	)

/datum/npc_archetype/rogue_etruscan/crossbowman
	name = "Rogue Etruscan Balestriero"
	statpack = /datum/npc_statpack/marksman/t2
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_etruscan_crossbowman,
		/datum/npc_loadout/weapon/rogue_etruscan_crossbow,
	)

/datum/npc_archetype/rogue_etruscan/elite
	name = "Rogue Etruscan Lancia Spezzata"
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/line/t3
	custom_fit_kit = TRUE
	melee = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER)
	loadouts = list(
		/datum/npc_loadout/armor/medium/rogue_etruscan_elite,
		/datum/npc_loadout/weapon/rogue_etruscan_elite,
	)

/datum/npc_archetype/rogue_etruscan/vaquero
	name = "Rogue Etruscan Vaquero"
	threat_point = THREAT_DEADLY
	name_culture = /datum/name_culture/vaquero
	statpack = /datum/npc_statpack/light/t3
	armor_training = ARMOR_CLASS_LIGHT
	custom_fit_kit = TRUE
	melee = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT)
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_etruscan_vaquero,
		/datum/npc_loadout/weapon/vaquero,
	)

/datum/npc_archetype/infamous/etrusca/balestriero/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("perception" = 2, "willpower" = 1, "speed" = 1)

/datum/npc_archetype/infamous/etrusca/condottiero/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("strength" = 1, "constitution" = 1, "intelligence" = 1, "willpower" = 1)

/datum/npc_archetype/infamous/etrusca/vaquero/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("speed" = 2, "intelligence" = 1, "willpower" = 1)

//** BODY **//

/datum/npc_body/northern_commoner/soldier/rogue_etruscan
	voice = /datum/npc_voice/bandit/etruscan
	languages = list(/datum/language/etruscan)
	excluded_species = list(RACES_SMALL /datum/species/goblinp)

//** ARMOR **//

/datum/npc_loadout/armor/light/rogue_etruscan_levy
	head = /obj/item/clothing/head/roguetown/helmet/leather
	head_aesthetic = /obj/item/clothing/head/roguetown/strawhat
	neck = /obj/item/clothing/neck/roguetown/leather
	cloak = /obj/item/clothing/cloak/poncho/etruscan
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/light/rogue_etruscan
	head = /obj/item/clothing/head/roguetown/helmet/sallet/iron
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	cloak = /obj/item/clothing/cloak/tabard/stabard/surcoat/short/etruscan
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/light/rogue_etruscan_shieldman
	scavenged_from = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/barbute = /obj/item/clothing/head/roguetown/helmet/heavy/barbute/iron,
		/obj/item/clothing/suit/roguetown/armor/brigandine/light/etruscan = /obj/item/clothing/suit/roguetown/armor/chainmail/light/iron,
	)
	head = /obj/item/clothing/head/roguetown/helmet/heavy/barbute
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light/etruscan
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather/battleskirt/red
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/light/rogue_etruscan_duelist
	head = /obj/item/clothing/head/roguetown/helmet/skullcap
	head_aesthetic = /obj/item/clothing/head/roguetown/chaperon/greyscale/etruscan
	neck = /obj/item/clothing/neck/roguetown/leather
	cloak = /obj/item/clothing/cloak/half/red
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/light/rogue_etruscan_crossbowman
	head = /obj/item/clothing/head/roguetown/helmet/kettle/iron
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	cloak = /obj/item/clothing/cloak/thief_cloak/green
	armor = /obj/item/clothing/suit/roguetown/armor/leather/studded
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/medium/rogue_etruscan_elite
	head = /obj/item/clothing/head/roguetown/helmet/bascinet/etruscan
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	cloak = /obj/item/clothing/cloak/half/duelcape
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/etruscan
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/angle
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	belt = /obj/item/storage/belt/rogue/leather/battleskirt/red
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/light/rogue_etruscan_vaquero
	head = /obj/item/clothing/head/roguetown/helmet/skullcap
	head_aesthetic = /obj/item/clothing/head/roguetown/bardhat
	mouth = /obj/item/alch/rosa
	neck = /obj/item/clothing/neck/roguetown/gorget
	cloak = /obj/item/clothing/cloak/half/rider/red
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/angle
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	belt = /obj/item/storage/belt/rogue/leather
	id = NPC_PATRON_AMULET

//** WEAPONS **//

/datum/npc_loadout/weapon/rogue_etruscan_levy
	weapons = list(
		list(/obj/item/rogueweapon/spear/militia),
		list(/obj/item/rogueweapon/sword/falchion/militia),
	)

/datum/npc_loadout/weapon/rogue_etruscan_pike
	scavenged_from = list(
		/obj/item/rogueweapon/spear/boar = /obj/item/rogueweapon/spear,
	)
	beltl = /obj/item/rogueweapon/huntingknife
	r_hand = /obj/item/rogueweapon/spear/boar

/datum/npc_loadout/weapon/rogue_etruscan_shield
	scavenged_from = list(
		/obj/item/rogueweapon/sword = /obj/item/rogueweapon/sword/iron,
	)
	r_hand = /obj/item/rogueweapon/sword
	l_hand = /obj/item/rogueweapon/shield/buckler

/datum/npc_loadout/weapon/rogue_etruscan_duelist
	scavenged_from = list(
		/obj/item/rogueweapon/sword/rapier = /obj/item/rogueweapon/sword/iron,
		/obj/item/rogueweapon/huntingknife/idagger/steel/parrying = /obj/item/rogueweapon/huntingknife/idagger,
	)
	r_hand = /obj/item/rogueweapon/sword/rapier
	l_hand = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying

/datum/npc_loadout/weapon/rogue_etruscan_crossbow
	scavenged_from = list(
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/iron,
	)
	beltl = /obj/item/rogueweapon/huntingknife
	r_hand = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow
	beltr = /obj/item/quiver/bolt/standard

/datum/npc_loadout/weapon/rogue_etruscan_elite
	weapons = list(
		list(/obj/item/rogueweapon/spear/partizan),
		list(/obj/item/rogueweapon/sword/long/etruscan),
	)
