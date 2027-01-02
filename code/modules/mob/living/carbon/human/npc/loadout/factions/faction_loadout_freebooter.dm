//** ARCHETYPES **//

/datum/npc_archetype/freebooter
	abstract_type = /datum/npc_archetype/freebooter
	job = "Freebooter"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_HIGH
	body = /datum/npc_body/northern_commoner/soldier/freebooter
	patron = NPC_MARTIAL_PATRONS
	carries_pouch = TRUE
	statpack = /datum/npc_statpack/light/t2
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/freebooter/deckhand
	name = "Freebooter Deckhand"
	threat_point = THREAT_MODERATE
	tactics = NPC_TACTICS_BASIC
	statpack = /datum/npc_statpack/light/t1
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/light/freebooter_deckhand,
		/datum/npc_loadout/weapon/freebooter_deckhand,
	)

/datum/npc_archetype/freebooter/cutthroat
	name = "Freebooter Cutthroat"
	combat_drug = /obj/item/reagent_containers/powder/moondust
	loadouts = list(
		/datum/npc_loadout/armor/light/freebooter,
		/datum/npc_loadout/weapon/freebooter_cutthroat,
	)

/datum/npc_archetype/freebooter/bruiser
	name = "Freebooter Bruiser"
	threat_point = THREAT_TOUGH
	statpack = /datum/npc_statpack/line/t2
	combat_drug = /obj/item/reagent_containers/powder/ozium
	loadouts = list(
		/datum/npc_loadout/armor/light/freebooter/bruiser,
		/datum/npc_loadout/weapon/freebooter_bruiser,
	)

/datum/npc_archetype/freebooter/crossbowman
	name = "Freebooter Crossbowman"
	statpack = /datum/npc_statpack/marksman/t2
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/light/freebooter/crossbowman,
		/datum/npc_loadout/weapon/freebooter_crossbow,
	)

/datum/npc_archetype/freebooter/mate
	name = "Freebooter Mate"
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/line/t3
	custom_fit_kit = TRUE
	melee = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER)
	loadouts = list(
		/datum/npc_loadout/armor/light/freebooter_mate,
		/datum/npc_loadout/weapon/freebooter_sabre,
	)

/datum/npc_archetype/infamous/freebooter_captain
	name = "Freebooter Captain"
	job = "Freebooter Captain"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	body = /datum/npc_body/northern_commoner/outlaw/duelist
	patron = NPC_MARTIAL_PATRONS
	stat_modifiers = list("constitution" = 3, "strength" = 2, "perception" = 2, "willpower" = 1)
	armor_training = ARMOR_CLASS_LIGHT
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
	)
	combat_drug = /obj/item/reagent_containers/powder/starsugar
	combat_drug_bound = TRUE
	loadouts = list(
		/datum/npc_loadout/armor/light/freebooter_captain,
		/datum/npc_loadout/weapon/freebooter_sabre,
		/datum/npc_loadout/kit/infamous_satchel,
	)

//** BODY **//

/datum/npc_body/northern_commoner/soldier/freebooter
	voice = /datum/npc_voice/bandit

/datum/npc_body/northern_commoner/soldier/freebooter/get_head_sellprice()
	return HEAD_BOUNTY_HIGHWAYMAN

//** ARMOR **//

/datum/npc_loadout/armor/light/freebooter_deckhand
	head = list(
		/obj/item/clothing/head/roguetown/helmet/bandana = 1,
		/obj/item/clothing/head/roguetown/knitcap = 1,
	)
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	armor_aesthetic = /obj/item/clothing/suit/roguetown/shirt/undershirt/sailor
	pants = /obj/item/clothing/under/roguetown/tights/sailor
	shoes = /obj/item/clothing/shoes/roguetown/simpleshoes
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/freebooter
	head = /obj/item/clothing/head/roguetown/helmet/leather
	head_aesthetic = /obj/item/clothing/head/roguetown/helmet/bandana
	neck = /obj/item/clothing/neck/roguetown/leather
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson
	armor_aesthetic = /obj/item/clothing/suit/roguetown/shirt/undershirt/sailor/red
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	pants = /obj/item/clothing/under/roguetown/tights/sailor
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/freebooter/bruiser
	head_aesthetic = /obj/item/clothing/head/roguetown/knitcap
	armor_aesthetic = /obj/item/clothing/suit/roguetown/armor/leather/vest/sailor
	pants = /obj/item/clothing/under/roguetown/trou/leather

/datum/npc_loadout/armor/light/freebooter/crossbowman
	armor_aesthetic = /obj/item/clothing/suit/roguetown/armor/leather/vest/sailor

/datum/npc_loadout/armor/light/freebooter_mate
	head = /obj/item/clothing/head/roguetown/helmet/leather
	head_aesthetic = /obj/item/clothing/head/roguetown/helmet/tricorn
	neck = /obj/item/clothing/neck/roguetown/leather
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/freebooter_captain
	head = /obj/item/clothing/head/roguetown/helmet/skullcap/steel
	head_aesthetic = /obj/item/clothing/head/roguetown/helmet/tricorn/skull
	neck = /obj/item/clothing/neck/roguetown/coif/heavypadding
	cloak = /obj/item/clothing/cloak/cape/red
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/black

//** WEAPONS **//

/datum/npc_loadout/weapon/freebooter_deckhand
	r_hand = /obj/item/rogueweapon/huntingknife

/datum/npc_loadout/weapon/freebooter_cutthroat
	r_hand = /obj/item/rogueweapon/sword/cutlass

/datum/npc_loadout/weapon/freebooter_bruiser
	r_hand = /obj/item/rogueweapon/mace/cudgel

/datum/npc_loadout/weapon/freebooter_crossbow
	scavenged_from = list(
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/iron,
	)
	beltl = /obj/item/rogueweapon/huntingknife
	r_hand = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow
	beltr = /obj/item/quiver/bolt/standard

/datum/npc_loadout/weapon/freebooter_sabre
	r_hand = /obj/item/rogueweapon/sword/sabre
