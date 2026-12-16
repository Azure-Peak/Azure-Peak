//** ARCHETYPES **//

/datum/npc_archetype/infamous
	abstract_type = /datum/npc_archetype/infamous
	statpack = /datum/npc_statpack/racial_base
	player_statpack = /datum/statpack/physical/trained
	threat_point = THREAT_APEX
	tactics = NPC_TACTICS_ELITE
	custom_fit_kit = TRUE
	traits = list(TRAIT_BADTRAINER)

//** ANTHRAXI **//

/datum/npc_archetype/infamous/anthraxi
	abstract_type = /datum/npc_archetype/infamous/anthraxi
	category = FACTION_DROW
	faction_tag = "underdark"
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT

/datum/npc_archetype/infamous/anthraxi/pursuer
	name = "\"Black Venom\" Pursuer"
	job = "\"Black Venom\" Pursuer"
	stat_modifiers = list("strength" = 2, "constitution" = 2, "willpower" = 2, "perception" = 1)
	armor_training = ARMOR_CLASS_MEDIUM
	traits = list(TRAIT_BADTRAINER, TRAIT_ANTHRAXI)
	skills = list(
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/anthraxi_pursuer,
		/datum/npc_loadout/weapon/anthraxi_pursuer,
	)

/datum/npc_archetype/infamous/anthraxi/assassin
	abstract_type = /datum/npc_archetype/infamous/anthraxi/assassin
	job = "\"Anthraxi\" Assassin"
	stat_modifiers = list("willpower" = 2, "perception" = 2, "intelligence" = 1, "speed" = 2)
	player_statpack = /datum/statpack/agile/deft
	traits = list(TRAIT_BADTRAINER, TRAIT_ANTHRAXI, TRAIT_DODGEEXPERT)
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)

/datum/npc_archetype/infamous/anthraxi/assassin/mixed
	name = "\"Anthraxi\" Assassin"
	variants = list(
		/datum/npc_archetype/infamous/anthraxi/assassin/sabres = 1,
		/datum/npc_archetype/infamous/anthraxi/assassin/bow = 1,
	)

/datum/npc_archetype/infamous/anthraxi/assassin/sabres
	name = "\"Anthraxi\" Assassin (Sabres)"
	loadouts = list(
		/datum/npc_loadout/armor/light/anthraxi_assassin,
		/datum/npc_loadout/weapon/anthraxi_sabres,
	)

/datum/npc_archetype/infamous/anthraxi/assassin/bow
	name = "\"Anthraxi\" Assassin (Bow)"
	player_statpack = /datum/statpack/mental/aware
	ai_controller = /datum/ai_controller/human_npc/archer
	loadouts = list(
		/datum/npc_loadout/armor/light/anthraxi_assassin,
		/datum/npc_loadout/weapon/anthraxi_bow,
	)

/datum/npc_loadout/armor/medium/anthraxi_pursuer
	head = /obj/item/clothing/neck/roguetown/chaincoif/full/black
	mask = /obj/item/clothing/mask/rogue/facemask/shadowfacemask
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle
	armor = /obj/item/clothing/suit/roguetown/armor/plate/fluted/shadowplate
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/shadowrobe
	gloves = /obj/item/clothing/gloves/roguetown/plate/shadowgauntlets
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/shadowpants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/armor/light/anthraxi_assassin
	head = /obj/item/clothing/neck/roguetown/chaincoif/full/black
	mask = /obj/item/clothing/mask/rogue/shepherd/shadowmask/delf
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle
	cloak = /obj/item/clothing/cloak/half/shadowcloak
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/shadowrobe
	shirt = /obj/item/clothing/suit/roguetown/shirt/shadowshirt/elflock
	gloves = /obj/item/clothing/gloves/roguetown/fingerless/shadowgloves/elflock
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/shadowpants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/weapon/anthraxi_pursuer
	r_hand = /obj/item/rogueweapon/whip/spiderwhip
	l_hand = /obj/item/rogueweapon/shield/tower/spidershield
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/corroded/dirk
	bound_weapons = list(/obj/item/rogueweapon/shield/tower/spidershield)

/datum/npc_loadout/weapon/anthraxi_sabres
	traits = list(TRAIT_DUALWIELDER)
	r_hand = /obj/item/rogueweapon/sword/sabre/stalker
	l_hand = /obj/item/rogueweapon/sword/sabre/stalker
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/corroded/dirk

/datum/npc_loadout/weapon/anthraxi_bow
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/sword/sabre/stalker
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/short
	beltr = /obj/item/quiver/poisonarrows
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/corroded/dirk
	bound_weapons = list(/obj/item/quiver/poisonarrows)
