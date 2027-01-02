//** ARCHETYPES **//

/datum/npc_archetype/rogue_aavnic
	abstract_type = /datum/npc_archetype/rogue_aavnic
	job = "Rogue Aavnic Raider"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_HIGH
	name_culture = /datum/name_culture/aavnr
	body = /datum/npc_body/northern_commoner/soldier/rogue_aavnic
	patron = NPC_MARTIAL_PATRONS
	carries_pouch = TRUE
	statpack = /datum/npc_statpack/light/t2
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/rogue_aavnic/sabreman
	name = "Rogue Aavnic Sabreman"
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_aavnic,
		/datum/npc_loadout/weapon/rogue_aavnic_sabre,
	)

/datum/npc_archetype/rogue_aavnic/outrider
	name = "Rogue Aavnic Outrider"
	threat_point = THREAT_MODERATE
	tactics = NPC_TACTICS_BASIC
	statpack = /datum/npc_statpack/light/t1
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_aavnic_outrider,
		/datum/npc_loadout/weapon/rogue_aavnic_outrider,
	)

/datum/npc_archetype/rogue_aavnic/shieldman
	name = "Rogue Aavnic Axeman"
	threat_point = THREAT_TOUGH
	statpack = /datum/npc_statpack/line/t2
	armor_training = ARMOR_CLASS_MEDIUM
	loadouts = list(
		/datum/npc_loadout/armor/medium/rogue_aavnic,
		/datum/npc_loadout/weapon/rogue_aavnic_axe,
	)

/datum/npc_archetype/rogue_aavnic/archer
	name = "Rogue Aavnic Archer"
	statpack = /datum/npc_statpack/marksman/t2
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_aavnic,
		/datum/npc_loadout/weapon/rogue_aavnic_bow,
	)

/datum/npc_archetype/rogue_aavnic/elite
	name = "Rogue Aavnic Veteran"
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/line/t3
	armor_training = ARMOR_CLASS_MEDIUM
	custom_fit_kit = TRUE
	melee = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER)
	loadouts = list(
		/datum/npc_loadout/armor/medium/rogue_aavnic/veteran,
		/datum/npc_loadout/weapon/rogue_aavnic_veteran,
	)

/datum/npc_archetype/infamous/steppesman/druzhina/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("perception" = 2, "willpower" = 1, "speed" = 1)

//** BODY **//

/datum/npc_body/northern_commoner/soldier/rogue_aavnic
	voice = /datum/npc_voice/bandit/aavnic
	languages = list(/datum/language/aavnic)

//** ARMOR **//

/datum/npc_loadout/armor/light/rogue_aavnic_outrider
	custom_fit_slots = list("armor")
	head = /obj/item/clothing/head/roguetown/helmet/leather
	head_aesthetic = /obj/item/clothing/head/roguetown/papakha
	neck = /obj/item/clothing/neck/roguetown/leather
	cloak = /obj/item/clothing/cloak/cape/red
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/chargah
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather/black
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/light/rogue_aavnic
	custom_fit_slots = list("shoes")
	head = /obj/item/clothing/head/roguetown/papakha
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	cloak = /obj/item/clothing/cloak/volfmantle
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/steppe
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	gloves = /obj/item/clothing/gloves/roguetown/leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/nobleboot/steppesman
	belt = /obj/item/storage/belt/rogue/leather/black
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/medium/rogue_aavnic
	custom_fit_slots = list("head", "armor", "shoes")
	head = /obj/item/clothing/head/roguetown/helmet/sallet/shishak
	cloak = /obj/item/clothing/cloak/cape/red
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	armor = /obj/item/clothing/suit/roguetown/armor/plate/scale/steppe
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	gloves = /obj/item/clothing/gloves/roguetown/leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/nobleboot/steppesman
	belt = /obj/item/storage/belt/rogue/leather/black
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/medium/rogue_aavnic/veteran
	mask = /obj/item/clothing/mask/rogue/facemask/steel/steppesman
	cloak = /obj/item/clothing/cloak/volfmantle
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/chargah
	gloves = /obj/item/clothing/gloves/roguetown/chain/iron
	pants = /obj/item/clothing/under/roguetown/chainlegs/iron

//** WEAPONS **//

/datum/npc_loadout/weapon/rogue_aavnic_outrider
	r_hand = /obj/item/rogueweapon/whip/nagaika
	bound_weapons = list(/obj/item/rogueweapon/whip/nagaika)

/datum/npc_loadout/weapon/rogue_aavnic_sabre
	beltl = /obj/item/rogueweapon/huntingknife
	r_hand = /obj/item/rogueweapon/sword/sabre/steppesman
	bound_weapons = list(/obj/item/rogueweapon/sword/sabre/steppesman)

/datum/npc_loadout/weapon/rogue_aavnic_axe
	r_hand = /obj/item/rogueweapon/stoneaxe/battle/steppesman
	l_hand = /obj/item/rogueweapon/shield/iron/steppesman
	bound_weapons = list(
		/obj/item/rogueweapon/stoneaxe/battle/steppesman,
		/obj/item/rogueweapon/shield/iron/steppesman,
	)

/datum/npc_loadout/weapon/rogue_aavnic_bow
	r_hand = /obj/item/rogueweapon/huntingknife
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/steppesman
	beltr = /obj/item/quiver/arrows
	bound_weapons = list(/obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/steppesman)

/datum/npc_loadout/weapon/rogue_aavnic_veteran
	r_hand = /obj/item/rogueweapon/sword/sabre/steppesman
	l_hand = /obj/item/rogueweapon/shield/iron/steppesman
