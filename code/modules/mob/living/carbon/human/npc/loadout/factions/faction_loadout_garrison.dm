//** ARCHETYPES **//

/datum/npc_archetype/garrison
	abstract_type = /datum/npc_archetype/garrison
	category = FACTION_STATION
	threat_point = THREAT_DEADLY
	body = /datum/npc_body/northern_commoner/soldier/garrison
	statpack = /datum/npc_statpack/racial_base
	player_statpack = /datum/statpack/physical/trained
	tactics = NPC_TACTICS_ELITE
	custom_fit_kit = TRUE
	traits = list(TRAIT_BADTRAINER, TRAIT_STEELHEARTED)
	brawl = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/garrison/footman
	name = "Footman"
	job = "Man at Arms"
	stat_modifiers = list("strength" = 2, "intelligence" = 1, "constitution" = 3, "willpower" = 1)
	armor_training = ARMOR_CLASS_MEDIUM
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN
	skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		list(
			/datum/npc_loadout/armor/medium/garrison_footman,
			/datum/npc_loadout/armor/medium/garrison_footman/maille,
		),
		list(
			/datum/npc_loadout/weapon/garrison_footman,
			/datum/npc_loadout/weapon/garrison_footman/polearm,
		),
	)

/datum/npc_archetype/garrison/skirmisher
	name = "Skirmisher"
	job = "Man at Arms"
	stat_modifiers = list("strength" = 1, "speed" = 2, "perception" = 2, "willpower" = 1)
	player_statpack = /datum/statpack/mental/aware
	armor_training = ARMOR_CLASS_MEDIUM
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(
		/datum/skill/combat/crossbows = SKILL_LEVEL_MASTER,
		/datum/skill/combat/bows = SKILL_LEVEL_MASTER,
		/datum/skill/combat/slings = SKILL_LEVEL_MASTER,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/garrison_skirmisher,
		list(
			/datum/npc_loadout/weapon/garrison_skirmisher/crossbow,
			/datum/npc_loadout/weapon/garrison_skirmisher/bow,
		),
	)

/datum/npc_archetype/garrison/knight
	abstract_type = /datum/npc_archetype/garrison/knight
	job = "Knight"
	body = /datum/npc_body/northern_commoner/soldier/garrison/knight
	armor_training = ARMOR_CLASS_HEAVY
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/garrison/knight/mixed
	name = "Knight"
	variants = list(
		/datum/npc_archetype/garrison/knight/heavy = 1,
		/datum/npc_archetype/garrison/knight/foot = 1,
	)

/datum/npc_archetype/garrison/knight/heavy
	name = "Heavy Knight"
	stat_modifiers = list("strength" = 3, "intelligence" = 3, "constitution" = 1, "willpower" = 1)
	skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/garrison_knight,
		/datum/npc_loadout/weapon/garrison_knight_heavy,
	)

/datum/npc_archetype/garrison/knight/foot
	name = "Foot Knight"
	stat_modifiers = list("strength" = 1, "intelligence" = 1, "constitution" = 4, "willpower" = 3, "perception" = 1)
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/garrison_knight,
		/datum/npc_loadout/weapon/garrison_knight_foot,
	)

//** BODY **//

/datum/npc_body/northern_commoner/soldier/garrison
	voice = /datum/npc_voice/fighter

/datum/npc_body/northern_commoner/soldier/garrison/knight
	voicepack_chance = 100
	voicepacks = list(list(/datum/voicepack/male/knight, /datum/voicepack/female/haughty))

//** ARMOR **//

/datum/npc_loadout/armor/medium/garrison_footman
	head = list(
		/obj/item/clothing/head/roguetown/helmet,
		/obj/item/clothing/head/roguetown/helmet/kettle,
		/obj/item/clothing/head/roguetown/helmet/bascinet,
		/obj/item/clothing/head/roguetown/helmet/sallet,
		/obj/item/clothing/head/roguetown/helmet/winged,
		/obj/item/clothing/head/roguetown/helmet/skullcap,
	)
	neck = /obj/item/clothing/neck/roguetown/gorget
	cloak = list(
		/obj/item/clothing/cloak/tabard/stabard/surcoat/guard,
		/obj/item/clothing/cloak/tabard/stabard/guard,
		/obj/item/clothing/cloak/tabard/stabard/guardhood,
	)
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light/retinue
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/plate/iron
	wrists = /obj/item/clothing/wrists/roguetown/bracers/brigandine
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/medium/garrison_footman/maille
	armor = /obj/item/clothing/suit/roguetown/armor/plate/scale
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/iron
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/chainlegs

/datum/npc_loadout/armor/medium/garrison_skirmisher
	head = list(
		/obj/item/clothing/head/roguetown/helmet,
		/obj/item/clothing/head/roguetown/helmet/kettle,
		/obj/item/clothing/head/roguetown/helmet/bascinet,
		/obj/item/clothing/head/roguetown/helmet/sallet,
		/obj/item/clothing/head/roguetown/helmet/winged,
		/obj/item/clothing/head/roguetown/helmet/skullcap,
	)
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	cloak = list(
		/obj/item/clothing/cloak/tabard/stabard/surcoat/guard,
		/obj/item/clothing/cloak/tabard/stabard/guard,
		/obj/item/clothing/cloak/tabard/stabard/guardhood,
	)
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light/retinue
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/brigandine
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/heavy/garrison_knight
	head = list(
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface,
		/obj/item/clothing/head/roguetown/helmet/heavy/guard,
		/obj/item/clothing/head/roguetown/helmet/heavy/sheriff,
		/obj/item/clothing/head/roguetown/helmet/heavy/bucket,
		/obj/item/clothing/head/roguetown/helmet/heavy/bucket/crusader,
		/obj/item/clothing/head/roguetown/helmet/heavy/beakhelm,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/old,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/greatplume,
		/obj/item/clothing/head/roguetown/helmet/sallet/visored,
		/obj/item/clothing/head/roguetown/helmet/sallet/visored/snouted,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/snouted,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull,
		/obj/item/clothing/head/roguetown/helmet/bascinet/etruscan,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/skettle,
		/obj/item/clothing/head/roguetown/helmet/heavy/barbute/visor,
		/obj/item/clothing/head/roguetown/helmet/heavy/barbute/great,
		/obj/item/clothing/head/roguetown/helmet/heavy/burgonet,
		/obj/item/clothing/head/roguetown/helmet/heavy/volfplate,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/roundface,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/roundface/snouted,
	)
	neck = /obj/item/clothing/neck/roguetown/bevor
	cloak = list(
		/obj/item/clothing/cloak/tabard/stabard/surcoat/guard,
		/obj/item/clothing/cloak/tabard/stabard/guard,
		/obj/item/clothing/cloak/tabard/stabard/guardhood,
		/obj/item/clothing/cloak/tabard/retinue,
		/obj/item/clothing/cloak/cape/guard,
	)
	armor = list(
		/obj/item/clothing/suit/roguetown/armor/brigandine/retinue,
		/obj/item/clothing/suit/roguetown/armor/brigandine/heavy,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted,
	)
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/chainlegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/steel

//** WEAPONS **//

/datum/npc_loadout/weapon/garrison_footman
	beltl = /obj/item/rogueweapon/mace/cudgel
	weapons = list(
		list(/obj/item/rogueweapon/mace/warhammer, /obj/item/rogueweapon/shield/iron),
		list(/obj/item/rogueweapon/stoneaxe/woodcut/steel, /obj/item/rogueweapon/shield/iron),
		list(/obj/item/rogueweapon/sword, /obj/item/rogueweapon/shield/iron),
	)

/datum/npc_loadout/weapon/garrison_footman/polearm
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	beltl = /obj/item/rogueweapon/sword
	weapons = list(
		list(/obj/item/rogueweapon/halberd),
		list(/obj/item/rogueweapon/greataxe),
	)

/datum/npc_loadout/weapon/garrison_skirmisher
	abstract_type = /datum/npc_loadout/weapon/garrison_skirmisher
	beltl = /obj/item/rogueweapon/sword/short

/datum/npc_loadout/weapon/garrison_skirmisher/crossbow
	r_hand = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow
	beltr = /obj/item/quiver/bolt/standard

/datum/npc_loadout/weapon/garrison_skirmisher/bow
	r_hand = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/watchman
	beltr = /obj/item/quiver/arrows

/datum/npc_loadout/weapon/garrison_knight_heavy
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/special
	weapons = list(
		list(/obj/item/rogueweapon/greatsword/zwei),
		list(/obj/item/rogueweapon/mace/goden/steel),
		list(/obj/item/rogueweapon/stoneaxe/battle),
		list(/obj/item/rogueweapon/greataxe/steel/knight),
		list(/obj/item/rogueweapon/estoc),
		list(/obj/item/rogueweapon/halberd),
		list(/obj/item/rogueweapon/sword/long/ap),
		list(/obj/item/rogueweapon/eaglebeak/lucerne),
		list(/obj/item/rogueweapon/spear/partizan),
	)

/datum/npc_loadout/weapon/garrison_knight_foot
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/special
	weapons = list(
		list(/obj/item/rogueweapon/sword/long, /obj/item/rogueweapon/shield/tower/metal),
		list(/obj/item/rogueweapon/flail/sflail, /obj/item/rogueweapon/shield/tower/metal),
		list(/obj/item/rogueweapon/mace/warhammer/steel, /obj/item/rogueweapon/shield/tower/metal),
		list(/obj/item/rogueweapon/sword/sabre, /obj/item/rogueweapon/shield/tower/metal),
	)
