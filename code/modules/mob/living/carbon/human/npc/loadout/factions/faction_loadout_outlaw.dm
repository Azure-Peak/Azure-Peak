/datum/npc_archetype/outlaw
	abstract_type = /datum/npc_archetype/outlaw
	job = "Outlaw"
	category = FACTION_BANDITS
	threat_point = THREAT_ELITE
	brawl = SKILL_LEVEL_JOURNEYMAN
	traits = list(TRAIT_BADTRAINER)

/datum/npc_archetype/outlaw/duelist
	name = "Outlaw Duelist"
	body = /datum/npc_body/northern_commoner/outlaw/duelist
	statpack = /datum/npc_statpack/light/t4
	traits = list(TRAIT_BADTRAINER, TRAIT_LIGHT_STEP, TRAIT_DODGEEXPERT)
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/outlaw/duelist,
		/datum/npc_loadout/weapon/outlaw_duelist,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/ranger
	name = "Outlaw Ranger"
	body = /datum/npc_body/northern_commoner/outlaw/ranger
	statpack = /datum/npc_statpack/marksman/t4
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(
		/datum/skill/combat/bows = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/outlaw/ranger,
		/datum/npc_loadout/weapon/outlaw_ranger,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/tank
	name = "Outlaw Bulwark"
	body = /datum/npc_body/northern_commoner/outlaw/tank
	statpack = /datum/npc_statpack/heavy/t4
	armor_training = ARMOR_CLASS_HEAVY
	skills = list(
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/iron_chain/cuirass/outlaw_tank,
		/datum/npc_loadout/weapon/outlaw_tank,
	)

/datum/npc_body/northern_commoner/outlaw
	abstract_type = /datum/npc_body/northern_commoner/outlaw
	voicepack_chance = 100

/datum/npc_body/northern_commoner/outlaw/duelist
	voice = /datum/npc_voice/bandit/duelist
	voicepacks = list(list(/datum/voicepack/male/evil, /datum/voicepack/female/haughty))

/datum/npc_body/northern_commoner/outlaw/ranger
	voice = /datum/npc_voice/bandit/ranger
	voicepacks = list(list(/datum/voicepack/male/evil, /datum/voicepack/female/haughty))

/datum/npc_body/northern_commoner/outlaw/tank
	voice = /datum/npc_voice/bandit/tank
	voicepacks = list(list(/datum/voicepack/male/knight, /datum/voicepack/female/warrior))

/datum/npc_loadout/armor/light/outlaw
	abstract_type = /datum/npc_loadout/armor/light/outlaw
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	gloves = /obj/item/clothing/gloves/roguetown/leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/outlaw/duelist
	head = /obj/item/clothing/head/roguetown/helmet/sallet/visored/iron
	neck = /obj/item/clothing/neck/roguetown/bevor/iron

/datum/npc_loadout/armor/light/outlaw/ranger
	head = /obj/item/clothing/head/roguetown/helmet/kettle/iron
	neck = /obj/item/clothing/neck/roguetown/gorget
	mask = /obj/item/clothing/mask/rogue/facemask/steel

/datum/npc_loadout/armor/heavy/iron_chain/cuirass/outlaw_tank
	neck = /obj/item/clothing/neck/roguetown/bevor/iron
	gloves = /obj/item/clothing/gloves/roguetown/chain/iron

/datum/npc_loadout/kit/outlaw_satchel
	backl = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/waterskin/water,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot,
	)

/datum/npc_loadout/weapon/outlaw_duelist
	beltr = /obj/item/rogueweapon/scabbard/sword
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying
	weapons = list(
		list(/obj/item/rogueweapon/sword/rapier, /obj/item/rogueweapon/shield/buckler),
		list(/obj/item/rogueweapon/sword/sabre, /obj/item/rogueweapon/shield/buckler),
	)

/datum/npc_loadout/weapon/outlaw_ranger
	beltr = /obj/item/rogueweapon/scabbard/sword
	beltl = /obj/item/quiver/npc
	r_hand = /obj/item/rogueweapon/sword/rapier
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow

/datum/npc_loadout/weapon/outlaw_tank
	beltl = /obj/item/rogueweapon/mace/warhammer/steel
	beltr = /obj/item/reagent_containers/glass/bottle/waterskin/water
	backpack_contents = list(/obj/item/reagent_containers/glass/bottle/alchemical/healthpot)
	r_hand = /obj/item/rogueweapon/mace/steel
	l_hand = /obj/item/rogueweapon/shield/tower
