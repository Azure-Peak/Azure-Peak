//** ARCHETYPES **//

/datum/npc_archetype/matthiosite
	abstract_type = /datum/npc_archetype/matthiosite
	job = "Matthiosite"
	category = FACTION_DUNDEAD
	faction_tag = FACTION_DUNDEAD
	origin = /datum/virtue/origin/azuria
	threat_point = THREAT_HIGH
	body = /datum/npc_body/northern_commoner/soldier/matthiosite
	patron = /datum/patron/inhumen/matthios
	carries_pouch = TRUE
	statpack = /datum/npc_statpack/light/t2
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/matthiosite/thug
	name = "Matthiosite Thug"
	threat_point = THREAT_MODERATE
	tactics = NPC_TACTICS_BASIC
	statpack = /datum/npc_statpack/light/t1
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/light/matthiosite_thug,
		/datum/npc_loadout/weapon/matthiosite_thug,
	)

/datum/npc_archetype/matthiosite/cutpurse
	name = "Matthiosite Cutpurse"
	loadouts = list(
		/datum/npc_loadout/armor/light/matthiosite,
		/datum/npc_loadout/weapon/matthiosite_cutpurse,
	)

/datum/npc_archetype/matthiosite/crossbowman
	name = "Matthiosite Crossbowman"
	statpack = /datum/npc_statpack/marksman/t2
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/light/matthiosite,
		/datum/npc_loadout/weapon/matthiosite_crossbow,
	)

/datum/npc_archetype/matthiosite/bandit
	name = "Matthiosite Bandit"
	threat_point = THREAT_TOUGH
	statpack = /datum/npc_statpack/line/t2
	loadouts = list(
		/datum/npc_loadout/armor/light/matthiosite/bandit,
		/datum/npc_loadout/weapon/matthiosite_bandit,
	)

/datum/npc_archetype/matthiosite/elite
	name = "Matthiosite Elite"
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/line/t3
	custom_fit_kit = TRUE
	armor_training = ARMOR_CLASS_MEDIUM
	melee = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER)
	loadouts = list(
		/datum/npc_loadout/armor/medium/matthiosite_elite,
		/datum/npc_loadout/weapon/matthiosite_elite,
	)

/datum/npc_archetype/matthiosite/heretic
	name = "Matthiosite Heretic"
	job = "Matthiosite Heretic"
	threat_point = THREAT_DEADLY + THREAT_CASTER_PREMIUM
	tactics = NPC_TACTICS_TRAINED
	statpack = /datum/npc_statpack/line/t4
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	custom_fit_kit = TRUE
	armor_training = ARMOR_CLASS_MEDIUM
	melee = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER)
	skills = list(/datum/skill/magic/holy = SKILL_LEVEL_EXPERT)
	loadouts = list(
		/datum/npc_loadout/armor/medium/matthiosite_elite,
		/datum/npc_loadout/weapon/matthios_heavy,
		/datum/npc_loadout/kit/matthiosite_miracles,
	)

/datum/npc_archetype/matthiosite/templar
	name = "Matthiosite Templar"
	job = "Matthiosite Templar"
	threat_point = THREAT_ELITE_PLUS
	tactics = NPC_TACTICS_TRAINED
	statpack = /datum/npc_statpack/heavy/t4
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	custom_fit_kit = TRUE
	armor_training = ARMOR_CLASS_HEAVY
	melee = SKILL_LEVEL_EXPERT
	brawl = SKILL_LEVEL_EXPERT
	athletics = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER)
	loadouts = list(
		/datum/npc_loadout/armor/luxplate/matthios_heavy,
		/datum/npc_loadout/kit/matthios_knight_flavor,
		/datum/npc_loadout/weapon/matthios_heavy,
		/datum/npc_loadout/kit/matthiosite_miracles,
	)

/datum/npc_archetype/infamous/wretch/free_blade/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("strength" = 2, "willpower" = 1, "constitution" = 1)

//** BODY **//

/datum/npc_body/northern_commoner/soldier/matthiosite
	voice = /datum/npc_voice/deranged_knight/matthios

/datum/npc_body/northern_commoner/soldier/matthiosite/get_head_sellprice()
	return HEAD_BOUNTY_HIGHWAYMAN

//** ARMOR **//

/datum/npc_loadout/armor/light/matthiosite_thug
	head = /obj/item/clothing/head/roguetown/menacing/bandit
	id = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/wood
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/simpleshoes
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/matthiosite
	head = /obj/item/clothing/head/roguetown/helmet/leather
	head_aesthetic = /obj/item/clothing/head/roguetown/menacing/bandit
	neck = /obj/item/clothing/neck/roguetown/leather
	id = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/wood
	cloak = /obj/item/clothing/cloak/half/orange
	armor = /obj/item/clothing/suit/roguetown/armor/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/matthiosite/bandit
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/brown

/datum/npc_loadout/armor/medium/matthiosite_elite
	head = /obj/item/clothing/head/roguetown/helmet/skullcap/steel
	head_aesthetic = /obj/item/clothing/head/roguetown/menacing/bandit
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle/matthios
	id = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/wood
	cloak = /obj/item/clothing/cloak/half/orange
	armor = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/matthios
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/matthios
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	belt = /obj/item/storage/belt/rogue/leather/black

//** KIT **//

/datum/npc_loadout/kit/matthiosite_miracles
	miracle_tier = CLERIC_T3
	beltr = /obj/item/storage/belt/rogue/pouch/coins/mid

//** WEAPONS **//

/datum/npc_loadout/weapon/matthiosite_thug
	r_hand = /obj/item/rogueweapon/mace/cudgel

/datum/npc_loadout/weapon/matthiosite_cutpurse
	r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel

/datum/npc_loadout/weapon/matthiosite_crossbow
	scavenged_from = list(
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/iron,
	)
	beltl = /obj/item/rogueweapon/huntingknife
	r_hand = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow
	beltr = /obj/item/quiver/bolt/standard

/datum/npc_loadout/weapon/matthiosite_bandit
	r_hand = /obj/item/rogueweapon/flail/peasantwarflail

/datum/npc_loadout/weapon/matthiosite_elite
	r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel/matthios
