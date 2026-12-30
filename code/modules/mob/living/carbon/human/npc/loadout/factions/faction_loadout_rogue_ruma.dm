//** ARCHETYPES **//

/datum/npc_archetype/rogue_ruma
	abstract_type = /datum/npc_archetype/rogue_ruma
	job = "Rogue Ruma"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_HIGH
	name_culture = /datum/name_culture/ruma
	body = /datum/npc_body/northern_commoner/soldier/rogue_ruma
	patron = NPC_EASTERN_PATRONS
	carries_pouch = TRUE
	statpack = /datum/npc_statpack/light/t2
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/rogue_ruma/fighter
	name = "Rogue Ruma Fighter"
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_ruma,
		/datum/npc_loadout/weapon/rogue_ruma_fighter,
	)

/datum/npc_archetype/rogue_ruma/exile
	name = "Rogue Ruma Exile"
	threat_point = THREAT_MODERATE
	tactics = NPC_TACTICS_BASIC
	statpack = /datum/npc_statpack/light/t1
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_ruma_exile,
		/datum/npc_loadout/weapon/rogue_ruma_exile,
	)

/datum/npc_archetype/rogue_ruma/polearm
	name = "Rogue Ruma Polearm"
	threat_point = THREAT_TOUGH
	statpack = /datum/npc_statpack/line/t2
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_ruma,
		/datum/npc_loadout/weapon/rogue_ruma_polearm,
	)

/datum/npc_archetype/rogue_ruma/thrower
	name = "Rogue Ruma Thrower"
	statpack = /datum/npc_statpack/marksman/t2
	ai_controller = /datum/ai_controller/human_npc/archer
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_ruma,
		/datum/npc_loadout/weapon/rogue_ruma_thrower,
	)

/datum/npc_archetype/rogue_ruma/elite
	name = "Rogue Ruma Henchman"
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/light/t3
	custom_fit_kit = TRUE
	melee = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER, TRAIT_HONORBOUND)
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_ruma_elite,
		/datum/npc_loadout/weapon/rogue_ruma_elite,
	)

/datum/npc_archetype/infamous/ruma/sasu/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("speed" = 3, "perception" = 1, "willpower" = 1, "strength" = -1, "constitution" = -1)

//** BODY **//

/datum/npc_body/northern_commoner/soldier/rogue_ruma
	voice = /datum/npc_voice/bandit/lingyuese
	languages = list(/datum/language/lingyuese)
	excluded_species = list(RACES_SMALL /datum/species/goblinp)

//** ARMOR **//

/datum/npc_loadout/armor/light/rogue_ruma_exile
	head = /obj/item/clothing/head/roguetown/mentorhat
	neck = /obj/item/clothing/neck/roguetown/leather
	shirt = list(
		/obj/item/clothing/suit/roguetown/shirt/undershirt/eastshirt1,
		/obj/item/clothing/suit/roguetown/shirt/undershirt/eastshirt2,
	)
	mask = /obj/item/clothing/mask/rogue/ragmask/red
	armor = /obj/item/clothing/suit/roguetown/armor/basiceast
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants1
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather/black
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/light/rogue_ruma
	custom_fit_slots = list("gloves")
	head = /obj/item/clothing/head/roguetown/mentorhat
	mask = /obj/item/clothing/mask/rogue/ragmask/red
	cloak = /obj/item/clothing/cloak/half/red
	neck = /obj/item/clothing/neck/roguetown/leather
	armor = list(
		/obj/item/clothing/suit/roguetown/armor/basiceast = 2,
		/obj/item/clothing/suit/roguetown/armor/basiceast/mentorsuit = 1,
	)
	shirt = list(
		/obj/item/clothing/suit/roguetown/shirt/undershirt/eastshirt1,
		/obj/item/clothing/suit/roguetown/shirt/undershirt/eastshirt2,
	)
	gloves = list(
		/obj/item/clothing/gloves/roguetown/eastgloves1,
		/obj/item/clothing/gloves/roguetown/eastgloves2,
	)
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = list(
		/obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants1,
		/obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants2,
	)
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather/black
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/light/rogue_ruma_elite
	head = /obj/item/clothing/head/roguetown/mentorhat
	mask = /obj/item/clothing/mask/rogue/facemask/steel/kazengun
	neck = /obj/item/clothing/neck/roguetown/leather
	cloak = /obj/item/clothing/cloak/eastcloak1
	armor = /obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats/ruma
	shirt = /obj/item/clothing/suit/roguetown/armor/manual/meditation/chest/easttats/ruma
	gloves = /obj/item/clothing/gloves/roguetown/eastgloves1
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants2
	shoes = /obj/item/clothing/shoes/roguetown/armor/rumaclan
	belt = /obj/item/storage/belt/rogue/leather/black
	id = NPC_PATRON_AMULET

//** WEAPONS **//

/datum/npc_loadout/weapon/rogue_ruma_exile
	weapons = list(
		list(/obj/item/rogueweapon/sword/sabre/iron/wodao),
		list(/obj/item/rogueweapon/halberd/ji/iron),
	)
	bound_weapons = list(
		/obj/item/rogueweapon/sword/sabre/iron/wodao,
		/obj/item/rogueweapon/halberd/ji/iron,
	)

/datum/npc_loadout/weapon/rogue_ruma_fighter
	weapons = list(
		list(/obj/item/rogueweapon/sword/sabre/wodao),
		list(/obj/item/rogueweapon/sword/falx/dadao),
	)
	bound_weapons = list(
		/obj/item/rogueweapon/sword/sabre/wodao,
		/obj/item/rogueweapon/sword/falx/dadao,
	)

/datum/npc_loadout/weapon/rogue_ruma_polearm
	r_hand = /obj/item/rogueweapon/halberd/ji
	bound_weapons = list(/obj/item/rogueweapon/halberd/ji)

/datum/npc_loadout/weapon/rogue_ruma_thrower
	belt = /obj/item/storage/belt/rogue/leather/tossbelt/blade/black/kazengun
	r_hand = /obj/item/rogueweapon/sword/short/kazengun
	bound_weapons = list(
		/obj/item/storage/belt/rogue/leather/tossbelt/blade/black/kazengun,
		/obj/item/rogueweapon/sword/short/kazengun,
	)

/datum/npc_loadout/weapon/rogue_ruma_elite
	weapons = list(
		list(/obj/item/rogueweapon/sword/sabre/mulyeog/rumahench),
		list(/obj/item/rogueweapon/greatsword/zhanmadao),
	)
	bound_weapons = list(
		/obj/item/rogueweapon/sword/sabre/mulyeog/rumahench,
		/obj/item/rogueweapon/greatsword/zhanmadao,
	)
