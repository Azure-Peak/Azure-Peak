//** ARCHETYPES **//

/datum/npc_archetype/azurian_poacher
	abstract_type = /datum/npc_archetype/azurian_poacher
	job = "Azurian Poacher"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	origin = /datum/virtue/origin/azuria
	threat_point = THREAT_HIGH
	body = /datum/npc_body/northern_commoner/soldier/highwayman
	patron = NPC_MARTIAL_PATRONS
	carries_pouch = TRUE
	statpack = /datum/npc_statpack/light/t2
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/azurian_poacher/trapper
	name = "Azurian Poacher Trapper"
	ai_controller = /datum/ai_controller/human_npc/bomber
	loadouts = list(
		/datum/npc_loadout/armor/light/azurian_poacher,
		/datum/npc_loadout/weapon/azurian_poacher_trapper,
	)

/datum/npc_archetype/azurian_poacher/bowman
	name = "Azurian Poacher Bowman"
	statpack = /datum/npc_statpack/marksman/t2
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/light/azurian_poacher,
		/datum/npc_loadout/weapon/azurian_poacher_bow,
	)

/datum/npc_archetype/infamous/wretch/poacher/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("perception" = 2, "speed" = 1, "willpower" = 1, "constitution" = 1)

//** ARMOR **//

/datum/npc_loadout/armor/light/azurian_poacher
	custom_fit_slots = list("head", "cloak")
	head = /obj/item/clothing/head/roguetown/helmet/leather
	head_aesthetic = /obj/item/clothing/head/roguetown/roguehood/darkgreen
	neck = /obj/item/clothing/neck/roguetown/leather
	mask = list(
		/obj/item/clothing/mask/rogue/wildguard = 1,
		NPC_NOTHING = 2,
	)
	cloak = /obj/item/clothing/cloak/raincloak/furcloak/darkgreen
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	belt = /obj/item/storage/belt/rogue/leather
	id = NPC_PATRON_AMULET

//** WEAPONS **//

/datum/npc_loadout/weapon/azurian_poacher_trapper
	beltl = /obj/item/net
	weapons = list(
		list(/obj/item/rogueweapon/stoneaxe/woodcut),
		list(/obj/item/rogueweapon/mace/cudgel),
	)

/datum/npc_loadout/weapon/azurian_poacher_bow
	r_hand = /obj/item/rogueweapon/huntingknife
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow
	beltr = /obj/item/quiver/arrows
