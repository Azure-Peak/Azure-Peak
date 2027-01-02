//** ARCHETYPES **//

/datum/npc_archetype/deserter
	abstract_type = /datum/npc_archetype/deserter
	job = "Deserter"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	origin = /datum/virtue/origin/azuria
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

/datum/npc_archetype/deserter/peasant
	name = "Armed Peasant"
	threat_point = THREAT_LOW
	tactics = NPC_TACTICS_BASIC
	body = /datum/npc_body/northern_commoner/soldier/militia/deserter
	statpack = /datum/npc_statpack/line/t0
	traits = null
	melee = SKILL_LEVEL_NOVICE
	brawl = SKILL_LEVEL_NOVICE
	athletics = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/light/deserter_peasant,
		/datum/npc_loadout/weapon/deserter_peasant,
	)

/datum/npc_archetype/deserter/levyman
	name = "Levyman"
	threat_point = THREAT_MODERATE
	tactics = NPC_TACTICS_BASIC
	body = /datum/npc_body/northern_commoner/soldier/militia/deserter
	statpack = /datum/npc_statpack/line/t1
	traits = null
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/light/gambeson/helmeted,
		/datum/npc_loadout/kit/militia_flavor/deserter,
		/datum/npc_loadout/weapon/deserter_levyman,
	)

/datum/npc_archetype/deserter/armsman
	name = "Deserter Armsman"
	threat_point = THREAT_TOUGH
	tactics = NPC_TACTICS_BASIC
	melee = SKILL_LEVEL_JOURNEYMAN
	loadouts = list(
		/datum/npc_loadout/armor/medium/iron_hauberk/deserter,
		/datum/npc_loadout/weapon/deserter_armsman,
	)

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

/datum/npc_loadout/armor/light/deserter_peasant
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	pants = /obj/item/clothing/under/roguetown/trou
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather
	cloak = /obj/item/clothing/cloak/tabard/stabard/dungeon
	head = list(
		/obj/item/clothing/head/roguetown/armingcap = 1,
		NPC_NOTHING = 1,
	)

/datum/npc_loadout/armor/medium/iron_hauberk/deserter
	cloak = /obj/item/clothing/cloak/tabard/stabard/dungeon
	mask = /obj/item/clothing/head/roguetown/roguehood/bogman/black
	belt = /obj/item/storage/belt/rogue/leather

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

//** WEAPONS **//

/datum/npc_loadout/weapon/deserter_peasant
	weapons = list(
		list(/obj/item/rogueweapon/pitchfork),
		list(/obj/item/rogueweapon/scythe),
		list(/obj/item/rogueweapon/flail/peasantwarflail),
		list(/obj/item/rogueweapon/stoneaxe/woodcut),
		list(/obj/item/rogueweapon/mace/cudgel),
		list(/obj/item/rogueweapon/woodstaff/militia),
	)

/datum/npc_loadout/weapon/deserter_levyman
	weapons = list(
		list(/obj/item/rogueweapon/spear, /obj/item/rogueweapon/shield/wood),
		list(/obj/item/rogueweapon/spear/militia),
		list(/obj/item/rogueweapon/sword/falchion/militia, /obj/item/rogueweapon/shield/wood),
		list(/obj/item/rogueweapon/greataxe/militia),
	)

/datum/npc_loadout/weapon/deserter_armsman
	weapons = list(
		list(/obj/item/rogueweapon/sword/iron, /obj/item/rogueweapon/shield/iron),
		list(/obj/item/rogueweapon/mace/warhammer, /obj/item/rogueweapon/shield/iron),
		list(/obj/item/rogueweapon/spear, /obj/item/rogueweapon/shield/iron),
		list(/obj/item/rogueweapon/halberd/bardiche),
	)
