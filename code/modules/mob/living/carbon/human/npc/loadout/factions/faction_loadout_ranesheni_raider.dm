//** ARCHETYPES **//

/datum/npc_archetype/ranesheni_raider
	abstract_type = /datum/npc_archetype/ranesheni_raider
	job = "Ranesheni Raider"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_DANGEROUS
	name_culture = /datum/name_culture/raneshen
	patron = NPC_RANESHENI_PATRONS
	body = /datum/npc_body/northern_commoner/soldier/ranesheni_raider
	armor_training = ARMOR_CLASS_HEAVY
	traits = list(TRAIT_STEELHEARTED)
	melee = SKILL_LEVEL_EXPERT
	brawl = SKILL_LEVEL_EXPERT
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/ranesheni_raider/raider
	name = "Ranesheni Akritas"
	statpack = /datum/npc_statpack/line/t2
	loadouts = list(
		/datum/npc_loadout/armor/light/gambeson/ranesheni_raider,
		/datum/npc_loadout/kit/deserter_flavor/ranesheni_raider,
		/datum/npc_loadout/weapon/ranesheni_raider_melee,
	)

/datum/npc_archetype/ranesheni_raider/raider/apprentice
	name = "Ranesheni Psilos"
	threat_point = THREAT_HIGH
	tactics = NPC_TACTICS_BASIC
	statpack = /datum/npc_statpack/line/t1
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE

/datum/npc_archetype/ranesheni_raider/raider/journeyman
	name = "Ranesheni Jundi"
	threat_point = THREAT_TOUGH
	tactics = NPC_TACTICS_BASIC
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/ranesheni_raider/archer
	name = "Ranesheni Toxotes"
	job = "Ranesheni Toxotes"
	statpack = /datum/npc_statpack/marksman/t2
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_EXPERT)
	loadouts = list(
		/datum/npc_loadout/armor/light/gambeson/ranesheni_raider,
		/datum/npc_loadout/kit/deserter_flavor/ranesheni_raider,
		/datum/npc_loadout/weapon/ranesheni_raider_bow,
	)
	ai_controller = /datum/ai_controller/human_npc/archer

/datum/npc_archetype/ranesheni_raider/archer/journeyman
	name = "Ranesheni Nabbal"
	job = "Ranesheni Nabbal"
	threat_point = THREAT_TOUGH
	tactics = NPC_TACTICS_BASIC
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN)

/datum/npc_archetype/ranesheni_raider/veteran
	name = "Ranesheni Faris"
	job = "Ranesheni Faris"
	threat_point = THREAT_DANGEROUS_PLUS
	statpack = /datum/npc_statpack/line/t3
	loadouts = list(
		/datum/npc_loadout/armor/heavy/ranesheni_raider,
		/datum/npc_loadout/kit/deserter_flavor/ranesheni_raider,
		/datum/npc_loadout/weapon/ranesheni_raider_melee_hard,
	)

//** BODY **//

/datum/npc_body/northern_commoner/soldier/ranesheni_raider
	voice = /datum/npc_voice/bandit/ranesheni
	languages = list(/datum/language/raneshi)
	species_pool = NPC_RANESHENI_SPECIES

//** FLAVOR **//

/datum/npc_loadout/kit/deserter_flavor/ranesheni_raider
	belt = /obj/item/storage/belt/rogue/leather/shalal
	cloak = /obj/item/clothing/cloak/cape/red

//** WEAPONS **//

/datum/npc_loadout/weapon/ranesheni_raider_melee
	weapons = list(
		list(/obj/item/rogueweapon/sword/iron, /obj/item/rogueweapon/shield/iron),
		list(/obj/item/rogueweapon/spear, /obj/item/rogueweapon/shield/iron),
	)

/datum/npc_loadout/weapon/ranesheni_raider_bow
	r_hand = /obj/item/rogueweapon/sword/sabre/iron
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve
	backl = /obj/item/quiver/npc

/datum/npc_loadout/weapon/ranesheni_raider_melee_hard
	weapons = list(
		list(/obj/item/rogueweapon/sword/sabre/iron, /obj/item/rogueweapon/shield/iron),
		list(/obj/item/rogueweapon/spear, /obj/item/rogueweapon/shield/iron),
		list(/obj/item/rogueweapon/halberd/bardiche),
		list(/obj/item/rogueweapon/flail, /obj/item/rogueweapon/shield/iron),
	)
