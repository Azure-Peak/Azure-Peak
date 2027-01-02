//** ARCHETYPES **//

/datum/npc_archetype/fallen_ravoxite
	abstract_type = /datum/npc_archetype/fallen_ravoxite
	origin = /datum/virtue/origin/azuria
	tactics = NPC_TACTICS_BASIC
	job = "Fallen Ravoxite"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_TOUGH
	body = /datum/npc_body/northern_commoner/soldier/highwayman
	patron = /datum/patron/divine/ravox
	armor_training = ARMOR_CLASS_MEDIUM
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_APPRENTICE

/datum/npc_archetype/fallen_ravoxite/footman
	name = "Fallen Ravoxite"
	statpack = /datum/npc_statpack/line/t2
	loadouts = list(
		/datum/npc_loadout/armor/medium/bandit_line,
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/weapon/bandit_melee,
		/datum/npc_loadout/kit/fallen_ravoxite,
	)

/datum/npc_archetype/fallen_ravoxite/crossbowman
	name = "Fallen Ravoxite Crossbowman"
	job = "Fallen Ravoxite Crossbowman"
	threat_point = THREAT_HIGH
	statpack = /datum/npc_statpack/line/t1
	skills = list(/datum/skill/combat/crossbows = SKILL_LEVEL_EXPERT)
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/armor/medium/bandit_line/crossbowman,
		/datum/npc_loadout/weapon/bandit_crossbow,
		/datum/npc_loadout/kit/fallen_ravoxite,
	)
	ai_controller = /datum/ai_controller/human_npc/archer

/datum/npc_archetype/fallen_ravoxite/templar
	tactics = NPC_TACTICS_TRAINED
	name = "Fallen Templar (Ravox)"
	job = "Fallen Templar"
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/line/t3
	armor_training = ARMOR_CLASS_HEAVY
	traits = list(TRAIT_BADTRAINER)
	skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor/road_knight,
		/datum/npc_loadout/armor/heavy/iron_chain/iron_plate,
		/datum/npc_loadout/weapon/road_knight,
		/datum/npc_loadout/kit/fallen_ravoxite/templar,
	)

/datum/npc_archetype/fallen_ravoxite/acolyte
	name = "Fallen Acolyte (Ravox)"
	job = "Fallen Acolyte"
	threat_point = THREAT_HIGH + THREAT_CASTER_PREMIUM
	statpack = /datum/npc_statpack/caster/t1
	armor_training = ARMOR_CLASS_LIGHT
	skills = list(/datum/skill/magic/holy = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/fallen_ravoxite/acolyte,
	)
	ai_controller = /datum/ai_controller/human_npc/caster

//** FLAVOR **//

/datum/npc_loadout/kit/fallen_ravoxite
	id = NPC_PATRON_AMULET
	cloak = /obj/item/clothing/cloak/tabard/devotee/ravox

/datum/npc_loadout/kit/fallen_ravoxite/templar
	head = /obj/item/clothing/head/roguetown/helmet/heavy/ravoxhelm
	mask = /obj/item/clothing/head/roguetown/roguehood/ravoxgorget
	cloak = /obj/item/clothing/cloak/templar/ravox

/datum/npc_loadout/kit/fallen_ravoxite/acolyte
	miracle_tier = CLERIC_T1
	clear_slots = list("mask")
	head = /obj/item/clothing/head/roguetown/roguehood/ravox
	cloak = /obj/item/clothing/cloak/templar/ravox
	armor = /obj/item/clothing/suit/roguetown/shirt/robe/ravox
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	pants = /obj/item/clothing/under/roguetown/trou/leather
	r_hand = /obj/item/rogueweapon/mace/cudgel
