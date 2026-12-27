//** ARCHETYPES **//

/datum/npc_archetype/desert_raider
	abstract_type = /datum/npc_archetype/desert_raider
	job = "Desert Raider"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_HIGH
	body = /datum/npc_body/northern_commoner/soldier/bog_deserter
	armor_training = ARMOR_CLASS_HEAVY
	traits = list(TRAIT_STEELHEARTED)
	melee = SKILL_LEVEL_EXPERT
	brawl = SKILL_LEVEL_EXPERT
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/desert_raider/raider
	name = "Desert Raider"
	statpack = /datum/npc_statpack/line/t2
	loadouts = list(
		/datum/npc_loadout/armor/light/gambeson/desert_raider,
		/datum/npc_loadout/kit/deserter_flavor/desert_raider,
		/datum/npc_loadout/weapon/desert_raider_melee,
	)

/datum/npc_archetype/desert_raider/veteran
	name = "Desert Raider Veteran"
	job = "Desert Raider Veteran"
	threat_point = THREAT_TOUGH
	statpack = /datum/npc_statpack/line/t3
	loadouts = list(
		/datum/npc_loadout/armor/heavy/desert_raider,
		/datum/npc_loadout/kit/deserter_flavor/desert_raider,
		/datum/npc_loadout/weapon/desert_raider_melee_hard,
	)

//** FLAVOR **//

/datum/npc_loadout/kit/deserter_flavor/desert_raider
	cloak = /obj/item/clothing/cloak/cape

//** WEAPONS **//

/datum/npc_loadout/weapon/desert_raider_melee
	weapons = list(
		list(/obj/item/rogueweapon/sword/iron, /obj/item/rogueweapon/shield/iron),
		list(/obj/item/rogueweapon/spear, /obj/item/rogueweapon/shield/iron),
	)

/datum/npc_loadout/weapon/desert_raider_melee_hard
	weapons = list(
		list(/obj/item/rogueweapon/sword/sabre/iron, /obj/item/rogueweapon/shield/iron),
		list(/obj/item/rogueweapon/spear, /obj/item/rogueweapon/shield/iron),
		list(/obj/item/rogueweapon/halberd/bardiche),
		list(/obj/item/rogueweapon/flail, /obj/item/rogueweapon/shield/iron),
	)
