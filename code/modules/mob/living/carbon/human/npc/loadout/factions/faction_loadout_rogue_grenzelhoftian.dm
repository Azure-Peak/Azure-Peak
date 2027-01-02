//** ARCHETYPES **//

/datum/npc_archetype/rogue_grenzelhoftian
	abstract_type = /datum/npc_archetype/rogue_grenzelhoftian
	job = "Rogue Grenzelhoftian"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_HIGH
	name_culture = /datum/name_culture/grenzelhoft
	body = /datum/npc_body/northern_commoner/soldier/rogue_grenzelhoftian
	patron = NPC_MARTIAL_PATRONS
	carries_pouch = TRUE
	statpack = /datum/npc_statpack/line/t1
	armor_training = ARMOR_CLASS_MEDIUM
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/rogue_grenzelhoftian/halberdier
	name = "Rogue Grenzelhoftian Halberdier"
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_grenzelhoftian,
		/datum/npc_loadout/weapon/rogue_grenzelhoftian_polearm,
	)

/datum/npc_archetype/rogue_grenzelhoftian/recruit
	name = "Rogue Grenzelhoftian Recruit"
	threat_point = THREAT_MODERATE
	tactics = NPC_TACTICS_BASIC
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_grenzelhoftian_recruit,
		/datum/npc_loadout/weapon/rogue_grenzelhoftian_recruit,
	)

/datum/npc_archetype/rogue_grenzelhoftian/shieldman
	name = "Rogue Grenzelhoftian Swordsman"
	threat_point = THREAT_TOUGH
	statpack = /datum/npc_statpack/line/t2
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_grenzelhoftian/helmed,
		/datum/npc_loadout/weapon/rogue_grenzelhoftian_sword,
	)

/datum/npc_archetype/rogue_grenzelhoftian/crossbowman
	name = "Rogue Grenzelhoftian Crossbowman"
	statpack = /datum/npc_statpack/marksman/t2
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_grenzelhoftian,
		/datum/npc_loadout/weapon/rogue_grenzelhoftian_crossbow,
	)

/datum/npc_archetype/rogue_grenzelhoftian/elite
	name = "Rogue Grenzelhoftian Doppelsoldner"
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/line/t3
	custom_fit_kit = TRUE
	melee = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER)
	loadouts = list(
		/datum/npc_loadout/armor/medium/rogue_grenzelhoftian,
		/datum/npc_loadout/weapon/rogue_grenzelhoftian_doppelsoldner,
	)

/datum/npc_archetype/infamous/grenzelhoft/gefechtsgelehrter/mixed/rogue
	threat_point = THREAT_ELITE
	variants = list(
		/datum/npc_archetype/infamous/grenzelhoft/gefechtsgelehrter/pyromancer/rogue = 1,
		/datum/npc_archetype/infamous/grenzelhoft/gefechtsgelehrter/geomancer/rogue = 1,
	)

/datum/npc_archetype/infamous/grenzelhoft/gefechtsgelehrter/pyromancer/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("intelligence" = 2, "willpower" = 2, "strength" = -1, "perception" = 2)

/datum/npc_archetype/infamous/grenzelhoft/gefechtsgelehrter/geomancer/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("intelligence" = 2, "willpower" = 2, "strength" = -1, "perception" = 2)

//** BODY **//

/datum/npc_body/northern_commoner/soldier/rogue_grenzelhoftian
	voice = /datum/npc_voice/bandit/grenzelhoftian
	languages = list(/datum/language/grenzelhoftian)

//** ARMOR **//

/datum/npc_loadout/armor/light/rogue_grenzelhoftian_recruit
	custom_fit_slots = list("cloak")
	head = /obj/item/clothing/head/roguetown/helmet/leather
	neck = /obj/item/clothing/neck/roguetown/leather
	cloak = /obj/item/clothing/cloak/tabard/stabard/grenzelhoft
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/grenzelpants
	shoes = /obj/item/clothing/shoes/roguetown/grenzelhoft
	belt = /obj/item/storage/belt/rogue/leather/black
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/light/rogue_grenzelhoftian
	custom_fit_slots = list("armor")
	head = /obj/item/clothing/head/roguetown/grenzelhofthat
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/grenzelhoft
	gloves = /obj/item/clothing/gloves/roguetown/angle/grenzelgloves
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/grenzelpants
	shoes = /obj/item/clothing/shoes/roguetown/grenzelhoft
	belt = /obj/item/storage/belt/rogue/leather/black
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/light/rogue_grenzelhoftian/helmed
	custom_fit_slots = list("head", "armor")
	head = /obj/item/clothing/head/roguetown/helmet/sallet/grenzelhoft
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron

/datum/npc_loadout/armor/medium/rogue_grenzelhoftian
	head = /obj/item/clothing/head/roguetown/helmet/sallet/grenzelhoft
	neck = /obj/item/clothing/neck/roguetown/bevor/iron
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/grenzelhoft
	gloves = /obj/item/clothing/gloves/roguetown/angle/grenzelgloves
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/grenzelpants
	shoes = /obj/item/clothing/shoes/roguetown/grenzelhoft
	belt = /obj/item/storage/belt/rogue/leather/black
	id = NPC_PATRON_AMULET

//** WEAPONS **//

/datum/npc_loadout/weapon/rogue_grenzelhoftian_recruit
	r_hand = /obj/item/rogueweapon/spear

/datum/npc_loadout/weapon/rogue_grenzelhoftian_polearm
	scavenged_from = list(
		/obj/item/rogueweapon/halberd = /obj/item/rogueweapon/eaglebeak/lucerne,
		/obj/item/rogueweapon/spear/partizan = /obj/item/rogueweapon/spear,
	)
	beltl = /obj/item/rogueweapon/huntingknife
	weapons = list(
		list(/obj/item/rogueweapon/halberd),
		list(/obj/item/rogueweapon/spear/partizan),
	)

/datum/npc_loadout/weapon/rogue_grenzelhoftian_sword
	scavenged_from = list(
		/obj/item/rogueweapon/sword/long/kriegmesser = /obj/item/rogueweapon/sword/long/iron,
	)
	r_hand = /obj/item/rogueweapon/sword/long/kriegmesser
	l_hand = /obj/item/rogueweapon/shield/buckler

/datum/npc_loadout/weapon/rogue_grenzelhoftian_crossbow
	scavenged_from = list(
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/iron,
	)
	beltl = /obj/item/rogueweapon/huntingknife
	r_hand = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow
	beltr = /obj/item/quiver/bolt/standard

/datum/npc_loadout/weapon/rogue_grenzelhoftian_doppelsoldner
	r_hand = /obj/item/rogueweapon/greatsword/grenz
