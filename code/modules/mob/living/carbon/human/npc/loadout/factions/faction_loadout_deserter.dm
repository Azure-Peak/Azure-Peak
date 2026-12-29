//** ARCHETYPES **//

/datum/npc_archetype/deserter
	abstract_type = /datum/npc_archetype/deserter
	job = "Deserter"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_DANGEROUS
	body = /datum/npc_body/northern_commoner/soldier/deserter
	statpack = /datum/npc_statpack/line/t2
	armor_training = ARMOR_CLASS_MEDIUM
	custom_fit_kit = TRUE
	traits = list(TRAIT_STEELHEARTED)
	melee = SKILL_LEVEL_EXPERT
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/deserter/footman
	name = "Deserter Footman"
	loadouts = list(
		list(
			/datum/npc_loadout/armor/medium/garrison_footman/deserter,
			/datum/npc_loadout/armor/medium/garrison_footman/maille/deserter,
		),
		/datum/npc_loadout/weapon/garrison_footman/polearm,
	)

/datum/npc_archetype/deserter/shieldman
	name = "Deserter Shieldman"
	loadouts = list(
		list(
			/datum/npc_loadout/armor/medium/garrison_footman/deserter,
			/datum/npc_loadout/armor/medium/garrison_footman/maille/deserter,
		),
		/datum/npc_loadout/weapon/garrison_footman,
	)

/datum/npc_archetype/deserter/skirmisher
	name = "Deserter Skirmisher"
	statpack = /datum/npc_statpack/marksman/t2
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(
		/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/garrison_skirmisher/deserter,
		list(
			/datum/npc_loadout/weapon/garrison_skirmisher/crossbow,
			/datum/npc_loadout/weapon/garrison_skirmisher/bow,
		),
	)

/datum/npc_archetype/garrison/knight/mixed/deserter
	name = "Deserter Knight"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_ELITE
	variants = list(
		/datum/npc_archetype/garrison/knight/heavy/deserter = 1,
		/datum/npc_archetype/garrison/knight/foot/deserter = 1,
	)

/datum/npc_archetype/garrison/knight/heavy/deserter
	name = "Deserter Heavy Knight"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_ELITE
	body = /datum/npc_body/northern_commoner/soldier/garrison/knight/deserter
	loadouts = list(
		/datum/npc_loadout/armor/heavy/garrison_knight/deserter,
		/datum/npc_loadout/weapon/garrison_knight_heavy,
	)

/datum/npc_archetype/garrison/knight/foot/deserter
	name = "Deserter Foot Knight"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_ELITE
	body = /datum/npc_body/northern_commoner/soldier/garrison/knight/deserter
	loadouts = list(
		/datum/npc_loadout/armor/heavy/garrison_knight/deserter,
		/datum/npc_loadout/weapon/garrison_knight_foot,
	)

/datum/npc_archetype/infamous/wretch/disgraced_knight/deserter
	threat_point = THREAT_ELITE
	stat_modifiers = list("strength" = 2, "willpower" = 2, "constitution" = 1)

/datum/npc_archetype/militia/deserter/black
	loadouts = list(
		/datum/npc_loadout/armor/light/gambeson/helmeted,
		/datum/npc_loadout/kit/militia_flavor/deserter,
		/datum/npc_loadout/weapon/militia_melee,
	)

//** BODY **//

/datum/npc_body/northern_commoner/soldier/deserter
	voice = /datum/npc_voice/fighter

/datum/npc_body/northern_commoner/soldier/deserter/get_head_sellprice()
	return HEAD_BOUNTY_DESERTER

/datum/npc_body/northern_commoner/soldier/garrison/knight/deserter/get_head_sellprice()
	return HEAD_BOUNTY_BIG_GUY

//** ARMOR **//

/datum/npc_loadout/armor/medium/garrison_footman/deserter
	cloak = /obj/item/clothing/cloak/tabard/stabard/dungeon
	mask = /obj/item/clothing/head/roguetown/roguehood/bogman/black

/datum/npc_loadout/armor/medium/garrison_footman/maille/deserter
	cloak = /obj/item/clothing/cloak/tabard/stabard/dungeon
	mask = /obj/item/clothing/head/roguetown/roguehood/bogman/black

/datum/npc_loadout/armor/medium/garrison_skirmisher/deserter
	cloak = /obj/item/clothing/cloak/tabard/stabard/dungeon
	mask = /obj/item/clothing/head/roguetown/roguehood/bogman/black

/datum/npc_loadout/armor/heavy/garrison_knight/deserter
	cloak = /obj/item/clothing/cloak/tabard/stabard/dungeon

//** FLAVOR **//

/datum/npc_loadout/kit/militia_flavor/deserter
	cloak = /obj/item/clothing/cloak/tabard/stabard/dungeon
