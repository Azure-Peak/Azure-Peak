//** ARCHETYPES **//

/datum/npc_archetype/grovewalker
	abstract_type = /datum/npc_archetype/grovewalker
	job = "Grovewalker"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_TOUGH
	body = /datum/npc_body/black_oak
	statpack = /datum/npc_statpack/light/t2
	armor_training = ARMOR_CLASS_LIGHT
	custom_fit_kit = TRUE
	traits = list(TRAIT_OUTDOORSMAN, TRAIT_WOODWALKER)
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_APPRENTICE
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/grovewalker/warrior
	name = "Grovewalker"
	loadouts = list(
		/datum/npc_loadout/armor/light/grovewalker,
		/datum/npc_loadout/weapon/grovewalker,
	)

/datum/npc_archetype/grovewalker/shieldbearer
	name = "Grovewalker Shieldbearer"
	loadouts = list(
		/datum/npc_loadout/armor/light/grovewalker,
		/datum/npc_loadout/weapon/grovewalker/shield,
	)

/datum/npc_archetype/grovewalker/archer
	name = "Grovewalker Archer"
	threat_point = THREAT_HIGH
	statpack = /datum/npc_statpack/marksman/t2
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/light/grovewalker,
		/datum/npc_loadout/weapon/grovewalker_bow,
	)

/datum/npc_archetype/grovewalker/initiate
	name = "Grovewalker Initiate"
	threat_point = THREAT_MODERATE
	tactics = NPC_TACTICS_BASIC
	statpack = /datum/npc_statpack/light/t1
	melee = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/light/grovewalker/initiate,
		/datum/npc_loadout/weapon/grovewalker/initiate,
	)

/datum/npc_archetype/infamous/blackoak/guardian/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("strength" = 2, "willpower" = 2, "constitution" = 1, "intelligence" = -1)

/datum/npc_archetype/infamous/blackoak/adept/rogue
	threat_point = THREAT_ELITE + THREAT_CASTER_PREMIUM + THREAT_SPELLBLADE_PREMIUM
	stat_modifiers = list("speed" = 1, "intelligence" = 1, "constitution" = 1, "willpower" = 1)

/datum/npc_archetype/infamous/blackoak/ranger/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("speed" = 2, "willpower" = 1, "perception" = 1, "constitution" = -1)
	skills = list(
		/datum/skill/combat/bows = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)

//** ARMOR **//

/datum/npc_loadout/armor/light/grovewalker
	head = /obj/item/clothing/head/roguetown/helmet/heavy/elven_helm/autumn/light
	neck = /obj/item/clothing/neck/roguetown/coif
	cloak = /obj/item/clothing/cloak/forrestercloak/autumn
	armor = /obj/item/clothing/suit/roguetown/armor/plate/elven_plate/autumn/light
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/elven_gloves/autumn
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/elven_boots/autumn
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/armor/light/grovewalker/initiate
	head = null
	armor = /obj/item/clothing/suit/roguetown/armor/leather
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/black

//** WEAPONS **//

/datum/npc_loadout/weapon/grovewalker
	beltl = /obj/item/rogueweapon/huntingknife/idagger/elvish/autumn
	weapons = list(
		list(/obj/item/rogueweapon/sword/long/elvish/autumn),
		list(/obj/item/rogueweapon/halberd/bardiche/elvish/autumn),
	)

/datum/npc_loadout/weapon/grovewalker/shield
	weapons = list(
		list(/obj/item/rogueweapon/sword/long/elvish/autumn, /obj/item/rogueweapon/shield/wood),
	)

/datum/npc_loadout/weapon/grovewalker/initiate
	beltl = null
	weapons = list(
		list(/obj/item/rogueweapon/huntingknife/idagger/elvish/autumn, /obj/item/rogueweapon/shield/wood),
		list(/obj/item/rogueweapon/sword/long/elvish/autumn),
	)

/datum/npc_loadout/weapon/grovewalker_bow
	r_hand = /obj/item/rogueweapon/huntingknife/idagger/elvish/autumn
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/autumn
	beltr = /obj/item/quiver/arrows
