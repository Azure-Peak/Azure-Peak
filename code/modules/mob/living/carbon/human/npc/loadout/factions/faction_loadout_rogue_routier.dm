//** ARCHETYPES **//

/datum/npc_archetype/rogue_routier
	abstract_type = /datum/npc_archetype/rogue_routier
	job = "Rogue Routier"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_HIGH
	name_culture = /datum/name_culture/otava
	body = /datum/npc_body/northern_commoner/soldier/rogue_routier
	patron = NPC_OTAVAN_PATRONS
	carries_pouch = TRUE
	statpack = /datum/npc_statpack/line/t1
	armor_training = ARMOR_CLASS_MEDIUM
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/rogue_routier/vougier
	name = "Rogue Routier Vougier"
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_routier,
		/datum/npc_loadout/weapon/rogue_routier_vougier,
	)

/datum/npc_archetype/rogue_routier/guisarmier
	name = "Rogue Routier Guisarmier"
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_routier,
		/datum/npc_loadout/weapon/rogue_routier_guisarmier,
	)

/datum/npc_archetype/rogue_routier/sergeant
	name = "Rogue Routier Sergent"
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_routier/sergeant,
		/datum/npc_loadout/weapon/rogue_routier_sergeant,
	)

/datum/npc_archetype/rogue_routier/levy
	name = "Rogue Routier Levy"
	threat_point = THREAT_MODERATE
	tactics = NPC_TACTICS_BASIC
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_routier_levy,
		/datum/npc_loadout/weapon/rogue_routier_levy,
	)

/datum/npc_archetype/rogue_routier/shieldman
	name = "Rogue Routier Pavisier"
	threat_point = THREAT_TOUGH
	statpack = /datum/npc_statpack/line/t2
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_routier_shieldman,
		/datum/npc_loadout/weapon/rogue_routier_shield,
	)

/datum/npc_archetype/rogue_routier/crossbowman
	name = "Rogue Routier Arbalétrier"
	statpack = /datum/npc_statpack/marksman/t2
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_routier_crossbowman,
		/datum/npc_loadout/weapon/rogue_routier_crossbow,
	)

/datum/npc_archetype/rogue_routier/elite
	name = "Rogue Routier Chevalier"
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/line/t3
	armor_training = ARMOR_CLASS_HEAVY
	custom_fit_kit = TRUE
	melee = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/rogue_routier_elite,
		/datum/npc_loadout/weapon/rogue_routier_elite,
	)

/datum/npc_archetype/infamous/routier/longsword/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("constitution" = 2, "willpower" = 1, "strength" = 1, "speed" = -1)

//** BODY **//

/datum/npc_body/northern_commoner/soldier/rogue_routier
	voice = /datum/npc_voice/bandit/otavan
	languages = list(/datum/language/otavan)
	excluded_species = list(RACES_SMALL /datum/species/goblinp)

//** ARMOR **//

/datum/npc_loadout/armor/light/rogue_routier_levy
	head = /obj/item/clothing/head/roguetown/helmet/leather
	head_aesthetic = /obj/item/clothing/head/roguetown/chaperon/greyscale/otavan
	neck = /obj/item/clothing/neck/roguetown/leather
	cloak = /obj/item/clothing/cloak/tabard/stabard/otavan
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan/generic
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/light/rogue_routier
	head = /obj/item/clothing/head/roguetown/helmet/kettle/iron
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	cloak = /obj/item/clothing/cloak/tabard/stabard/surcoat/otavan
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/otavan
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan
	shoes = /obj/item/clothing/shoes/roguetown/boots/otavan
	belt = /obj/item/storage/belt/rogue/leather
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/light/rogue_routier/sergeant
	head_aesthetic = /obj/item/clothing/head/roguetown/decoration/featherplume/otavan

/datum/npc_loadout/armor/light/rogue_routier_crossbowman
	head = /obj/item/clothing/head/roguetown/helmet/leather
	head_aesthetic = /obj/item/clothing/head/roguetown/chaperon/greyscale/otavan/orange
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	cloak = /obj/item/clothing/cloak/cotehardie/otavan
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/otavan
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan/generic
	shoes = /obj/item/clothing/shoes/roguetown/boots/otavan
	belt = /obj/item/storage/belt/rogue/leather
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/light/rogue_routier_shieldman
	scavenged_from = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron,
	)
	head = /obj/item/clothing/head/roguetown/helmet/heavy/knight/skettle/iron
	head_aesthetic = /obj/item/clothing/head/roguetown/decoration/featherplume/otavan
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/otavan
	gloves = /obj/item/clothing/gloves/roguetown/otavan
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan
	shoes = /obj/item/clothing/shoes/roguetown/boots/otavan
	belt = /obj/item/storage/belt/rogue/leather
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/heavy/rogue_routier_elite
	head = /obj/item/clothing/head/roguetown/helmet/otavan
	head_aesthetic = /obj/item/clothing/head/roguetown/decoration/featherplume/otavan
	neck = /obj/item/clothing/neck/roguetown/fencerguard
	cloak = /obj/item/clothing/cloak/half/duelcape/otavan
	armor = /obj/item/clothing/suit/roguetown/armor/plate/otavan
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/otavan
	gloves = /obj/item/clothing/gloves/roguetown/otavan
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan
	shoes = /obj/item/clothing/shoes/roguetown/boots/otavan
	belt = /obj/item/storage/belt/rogue/leather
	id = NPC_PATRON_AMULET

//** WEAPONS **//

/datum/npc_loadout/weapon/rogue_routier_levy
	weapons = list(
		list(/obj/item/rogueweapon/spear/militia),
		list(/obj/item/rogueweapon/flail/militia),
	)

/datum/npc_loadout/weapon/rogue_routier_vougier
	scavenged_from = list(
		/obj/item/rogueweapon/halberd/glaive = /obj/item/rogueweapon/eaglebeak/lucerne,
	)
	beltl = /obj/item/rogueweapon/huntingknife
	r_hand = /obj/item/rogueweapon/halberd/glaive

/datum/npc_loadout/weapon/rogue_routier_guisarmier
	scavenged_from = list(
		/obj/item/rogueweapon/spear/billhook = /obj/item/rogueweapon/spear/improvisedbillhook,
	)
	beltl = /obj/item/rogueweapon/huntingknife
	r_hand = /obj/item/rogueweapon/spear/billhook

/datum/npc_loadout/weapon/rogue_routier_sergeant
	scavenged_from = list(
		/obj/item/rogueweapon/mace/warhammer/steel = /obj/item/rogueweapon/mace/warhammer,
	)
	r_hand = /obj/item/rogueweapon/mace/warhammer/steel
	l_hand = /obj/item/rogueweapon/shield/heater

/datum/npc_loadout/weapon/rogue_routier_shield
	scavenged_from = list(
		/obj/item/rogueweapon/sword/short/falchion = /obj/item/rogueweapon/sword/short/messer/iron,
	)
	r_hand = /obj/item/rogueweapon/sword/short/falchion
	l_hand = /obj/item/rogueweapon/shield/tower

/datum/npc_loadout/weapon/rogue_routier_crossbow
	scavenged_from = list(
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/iron,
	)
	beltl = /obj/item/rogueweapon/huntingknife
	r_hand = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow
	beltr = /obj/item/quiver/bolt/standard

/datum/npc_loadout/weapon/rogue_routier_elite
	weapons = list(
		list(/obj/item/rogueweapon/estoc),
		list(/obj/item/rogueweapon/halberd),
		list(/obj/item/rogueweapon/sword/long),
	)
