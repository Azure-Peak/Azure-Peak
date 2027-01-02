//** ARCHETYPES **//

/datum/npc_archetype/infamous
	abstract_type = /datum/npc_archetype/infamous
	statpack = /datum/npc_statpack/racial_base
	player_statpack = /datum/statpack/physical/trained
	threat_point = THREAT_APEX
	tactics = NPC_TACTICS_ELITE
	custom_fit_kit = TRUE
	traits = list(TRAIT_BADTRAINER)

/datum/npc_loadout/kit/infamous_satchel
	backl = /obj/item/storage/backpack/rogue/satchel/black
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/waterskin/water,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot,
		/obj/item/natural/whetstone,
	)

/datum/npc_loadout/kit/infamous_satchel/right
	backl = null
	backr = /obj/item/storage/backpack/rogue/satchel/black

//** ANTHRAXI **//

/datum/npc_archetype/infamous/anthraxi
	abstract_type = /datum/npc_archetype/infamous/anthraxi
	category = FACTION_DROW
	faction_tag = "underdark"
	origin = /datum/virtue/origin/racial/underdark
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
		/datum/npc_loadout/kit/infamous_satchel,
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

/datum/npc_archetype/infamous/anthraxi/assassin/sabres
	name = "\"Anthraxi\" Assassin (Sabres)"
	loadouts = list(
		/datum/npc_loadout/armor/light/anthraxi_assassin,
		/datum/npc_loadout/weapon/anthraxi_sabres,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/anthraxi/assassin/bow
	name = "\"Anthraxi\" Assassin (Bow)"
	player_statpack = /datum/statpack/mental/aware
	ai_controller = /datum/ai_controller/human_npc/archer
	loadouts = list(
		/datum/npc_loadout/armor/light/anthraxi_assassin,
		/datum/npc_loadout/weapon/anthraxi_bow,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_loadout/armor/medium/anthraxi_pursuer
	head = /obj/item/clothing/neck/roguetown/chaincoif/full/black
	mask = /obj/item/clothing/mask/rogue/facemask/shadowfacemask
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle
	armor = /obj/item/clothing/suit/roguetown/armor/plate/fluted/shadowplate
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/shadowrobe
	gloves = /obj/item/clothing/gloves/roguetown/plate/shadowgauntlets
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/chainlegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/armor/light/anthraxi_assassin
	head = /obj/item/clothing/neck/roguetown/chaincoif/full/black
	mask = /obj/item/clothing/mask/rogue/facemask/shadowfacemask
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle
	cloak = /obj/item/clothing/cloak/half/shadowcloak
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/shadowrobe
	shirt = /obj/item/clothing/suit/roguetown/shirt/shadowshirt/elflock
	gloves = /obj/item/clothing/gloves/roguetown/plate/shadowgauntlets
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/weapon/anthraxi_pursuer
	r_hand = /obj/item/rogueweapon/whip/spiderwhip
	l_hand = /obj/item/rogueweapon/shield/tower/spidershield
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/corroded/dirk
	bound_weapons = list(
		/obj/item/rogueweapon/shield/tower/spidershield,
		/obj/item/rogueweapon/huntingknife/idagger/steel/corroded/dirk,
	)

/datum/npc_loadout/weapon/anthraxi_sabres
	traits = list(TRAIT_DUALWIELDER)
	r_hand = /obj/item/rogueweapon/sword/sabre/stalker
	l_hand = /obj/item/rogueweapon/sword/sabre/stalker
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/corroded/dirk
	bound_weapons = list(/obj/item/rogueweapon/huntingknife/idagger/steel/corroded/dirk)

/datum/npc_loadout/weapon/anthraxi_bow
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/sword/sabre/stalker
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/short
	beltr = /obj/item/quiver/poisonarrows
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/corroded/dirk
	bound_weapons = list(
		/obj/item/quiver/poisonarrows,
		/obj/item/rogueweapon/huntingknife/idagger/steel/corroded/dirk,
	)

//** GRENZELHOFT **//

/datum/npc_archetype/infamous/grenzelhoft
	abstract_type = /datum/npc_archetype/infamous/grenzelhoft
	category = FACTION_BANDITS
	faction_tag = "bandits"
	name_culture = /datum/name_culture/grenzelhoft
	body = /datum/npc_body/northern_commoner/outlaw/battlemaster/grenzelhoftian
	patron = NPC_MARTIAL_PATRONS
	brawl = SKILL_LEVEL_APPRENTICE
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_EXPERT

/datum/npc_archetype/infamous/grenzelhoft/doppelsoldner
	name = "Doppelsoldner"
	job = "Doppelsoldner"
	stat_modifiers = list("constitution" = 3, "willpower" = 3, "strength" = 2, "perception" = 1, "speed" = -1)
	armor_training = ARMOR_CLASS_HEAVY
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/shields = SKILL_LEVEL_NOVICE,
	)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/grenzelhoft,
		/datum/npc_loadout/weapon/doppelsoldner,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/grenzelhoft/halberdier
	name = "Halberdier"
	job = "Halberdier"
	stat_modifiers = list("strength" = 2, "constitution" = 2, "willpower" = 2, "speed" = 1, "perception" = -1)
	armor_training = ARMOR_CLASS_HEAVY
	skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
	)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/grenzelhoft,
		/datum/npc_loadout/weapon/halberdier,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/grenzelhoft/armbrustschutze
	abstract_type = /datum/npc_archetype/infamous/grenzelhoft/armbrustschutze
	job = "Armbrustschutze"
	stat_modifiers = list("speed" = 2, "willpower" = 2, "perception" = 2, "strength" = 1, "constitution" = -1)
	player_statpack = /datum/statpack/mental/aware
	brawl = SKILL_LEVEL_NOVICE
	athletics = SKILL_LEVEL_JOURNEYMAN
	ai_controller = /datum/ai_controller/human_npc/archer
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT)
	skills = list(
		/datum/skill/combat/crossbows = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
	)

/datum/npc_archetype/infamous/grenzelhoft/armbrustschutze/mixed
	name = "Armbrustschutze"
	variants = list(
		/datum/npc_archetype/infamous/grenzelhoft/armbrustschutze/crossbow = 1,
		/datum/npc_archetype/infamous/grenzelhoft/armbrustschutze/siegebow = 1,
	)

/datum/npc_archetype/infamous/grenzelhoft/armbrustschutze/crossbow
	name = "Armbrustschutze (Crossbow)"
	loadouts = list(
		/datum/npc_loadout/armor/light/armbrustschutze,
		/datum/npc_loadout/weapon/armbrustschutze/crossbow,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/grenzelhoft/armbrustschutze/siegebow
	name = "Armbrustschutze (Siegebow)"
	stat_modifiers = list("speed" = 1, "willpower" = 2, "perception" = 2, "strength" = 2, "constitution" = -1)
	loadouts = list(
		/datum/npc_loadout/armor/light/armbrustschutze,
		/datum/npc_loadout/weapon/armbrustschutze/siegebow,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/grenzelhoft/gefechtsgelehrter
	abstract_type = /datum/npc_archetype/infamous/grenzelhoft/gefechtsgelehrter
	job = "Gefechtsgelehrter"
	patron = NPC_MAGE_PATRONS
	joins_cabal = FALSE
	stat_modifiers = list("intelligence" = 3, "willpower" = 3, "strength" = -1, "perception" = 3, "speed" = 1)
	player_statpack = /datum/statpack/mental/scholarly
	brawl = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_APPRENTICE
	survival = SKILL_LEVEL_NOVICE
	magic = SKILL_LEVEL_JOURNEYMAN
	ai_controller = /datum/ai_controller/human_npc/caster
	traits = list(TRAIT_BADTRAINER, TRAIT_STEELHEARTED, TRAIT_INTELLECTUAL)
	skills = list(
		/datum/skill/combat/arcyne = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/staves = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
	)

/datum/npc_archetype/infamous/grenzelhoft/gefechtsgelehrter/mixed
	name = "Gefechtsgelehrter"
	variants = list(
		/datum/npc_archetype/infamous/grenzelhoft/gefechtsgelehrter/pyromancer = 1,
		/datum/npc_archetype/infamous/grenzelhoft/gefechtsgelehrter/geomancer = 1,
	)

/datum/npc_archetype/infamous/grenzelhoft/gefechtsgelehrter/pyromancer
	name = "Gefechtsgelehrter (Pyromancer)"
	default_ward = /datum/action/cooldown/spell/conjure_arcyne_ward/dragonhide
	loadouts = list(
		/datum/npc_loadout/armor/light/gefechtsgelehrter,
		/datum/npc_loadout/kit/gefechtsgelehrter/pyromancer,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/grenzelhoft/gefechtsgelehrter/geomancer
	name = "Gefechtsgelehrter (Geomancer)"
	default_ward = /datum/action/cooldown/spell/conjure_arcyne_ward/crystalhide
	loadouts = list(
		/datum/npc_loadout/armor/light/gefechtsgelehrter,
		/datum/npc_loadout/kit/gefechtsgelehrter/geomancer,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_loadout/armor/heavy/grenzelhoft
	head = /obj/item/clothing/head/roguetown/helmet/sallet/visored/grenzelhoft
	neck = /obj/item/clothing/neck/roguetown/bevor
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/blacksteel
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/grenzelhoft
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/platelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/armbrustschutze
	head = /obj/item/clothing/head/roguetown/helmet/sallet/grenzelhoft
	mask = /obj/item/clothing/mask/rogue/facemask/steel
	neck = /obj/item/clothing/neck/roguetown/bevor
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/grenzelhoft
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/gefechtsgelehrter
	head = /obj/item/clothing/head/roguetown/helmet/sallet/grenzelhoft
	mask = /obj/item/clothing/mask/rogue/facemask/steel
	neck = /obj/item/clothing/neck/roguetown/bevor
	cloak = /obj/item/clothing/cloak/tabard/stabard/grenzelmage
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/grenzelhoft
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/battleskirt

/datum/npc_loadout/kit/gefechtsgelehrter
	abstract_type = /datum/npc_loadout/kit/gefechtsgelehrter
	r_hand = /obj/item/rogueweapon/woodstaff/implement/greater/blacksteel
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel
	bound_weapons = list(/obj/item/rogueweapon/woodstaff/implement/greater/blacksteel)

/datum/npc_loadout/kit/gefechtsgelehrter/pyromancer
	magic_aspects = list(/datum/magic_aspect/pyromancy)
	spells = list(
		/datum/action/cooldown/spell/fire_strike,
		/datum/action/cooldown/spell/augment_buff/guidance,
		/datum/action/cooldown/spell/augment_buff/blood_rush,
		/datum/action/cooldown/spell/augment_buff/surge,
	)

/datum/npc_loadout/kit/gefechtsgelehrter/geomancer
	magic_aspects = list(/datum/magic_aspect/geomancy)
	spells = list(
		/datum/action/cooldown/spell/grenzel_meteor,
		/datum/action/cooldown/spell/augment_buff/guidance,
		/datum/action/cooldown/spell/augment_buff/blood_rush,
		/datum/action/cooldown/spell/augment_buff/surge,
	)

/datum/npc_loadout/weapon/doppelsoldner
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel
	weapons = list(
		list(/obj/item/rogueweapon/greatsword/grenz),
		list(/obj/item/rogueweapon/sword/long/kriegmesser, /obj/item/rogueweapon/shield/buckler),
	)
	bound_weapons = list(/obj/item/rogueweapon/greatsword/grenz)

/datum/npc_loadout/weapon/halberdier
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel
	weapons = list(
		list(/obj/item/rogueweapon/halberd),
		list(/obj/item/rogueweapon/spear/partizan),
	)

/datum/npc_loadout/weapon/armbrustschutze
	abstract_type = /datum/npc_loadout/weapon/armbrustschutze
	beltl = /obj/item/rogueweapon/stoneaxe/woodcut/steel

/datum/npc_loadout/weapon/armbrustschutze/crossbow
	r_hand = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow
	beltr = /obj/item/quiver/bolt/standard

/datum/npc_loadout/weapon/armbrustschutze/siegebow
	r_hand = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/heavy
	beltr = /obj/item/quiver/bolt/heavy/standard
	bound_weapons = list(/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/heavy)

//** DWARVES **//

/datum/npc_archetype/infamous/dwarf
	abstract_type = /datum/npc_archetype/infamous/dwarf
	category = FACTION_BANDITS
	faction_tag = "bandits"
	body = /datum/npc_body/mountain_dwarf

/datum/npc_archetype/infamous/dwarf/isenban_dreng
	name = "Isenban Dreng"
	job = "Isenban Dreng"
	stat_modifiers = list("constitution" = 5, "willpower" = 4, "strength" = 2, "speed" = -2)
	armor_training = ARMOR_CLASS_HEAVY
	brawl = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_JOURNEYMAN
	skills = list(
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_NOVICE,
	)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/isenban_dreng,
		list(
			/datum/npc_loadout/weapon/isenban_dreng/axe = 1,
			/datum/npc_loadout/weapon/isenban_dreng/mace = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/dwarf/hornwulf
	name = "Hornwulf"
	job = "Hornwulf"
	stat_modifiers = list("strength" = 2, "constitution" = 5, "willpower" = 2, "intelligence" = -3, "speed" = -1, "perception" = -1)
	brawl = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_EXPERT
	ai_controller = /datum/ai_controller/human_npc/melee/abilities
	traits = list(TRAIT_BADTRAINER, TRAIT_CRITICAL_RESISTANCE, TRAIT_NOPAINSTUN, TRAIT_RAGE)
	skills = list(
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/hornwulf,
		list(
			/datum/npc_loadout/weapon/hornwulf/hatchets = 1,
			/datum/npc_loadout/weapon/hornwulf/greataxe = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_loadout/armor/heavy/isenban_dreng
	head = /obj/item/clothing/head/roguetown/helmet/heavy/dwarven
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	cloak = /obj/item/clothing/cloak/forrestercloak/snow
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/dwarven
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate/dwarven
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/platelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/dwarven
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/hornwulf
	armor = /obj/item/clothing/suit/roguetown/armor/manual/pushups/hornwulf/torso
	shirt = /obj/item/clothing/suit/roguetown/armor/manual/pushups/hornwulf/underskin
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	belt = /obj/item/storage/belt/rogue/leather/hornwulf
	beltr = /obj/item/storage/hip/headhook

/datum/npc_loadout/armor/hornwulf/apply(datum/outfit/npc/outfit, mob/living/carbon/human/H, visualsOnly = FALSE)
	. = ..()
	if(!visualsOnly && !H.skin_armor)
		H.skin_armor = new /obj/item/clothing/suit/roguetown/armor/manual/pushups/hornwulf/extremities(H)

/datum/npc_loadout/weapon/isenban_dreng
	abstract_type = /datum/npc_loadout/weapon/isenban_dreng
	backr = /obj/item/rogueweapon/scabbard/gwstrap
	bound_weapons = list(
		/obj/item/rogueweapon/shield/tower/metal/dwarf,
		/obj/item/rogueweapon/pick/militia/steel/warpick,
		/obj/item/rogueweapon/mace/maul/steel,
	)

/datum/npc_loadout/weapon/isenban_dreng/axe
	skills = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT)
	beltl = /obj/item/rogueweapon/stoneaxe/woodcut/steel
	weapons = list(
		list(/obj/item/rogueweapon/pick/militia/steel/warpick, /obj/item/rogueweapon/shield/tower/metal/dwarf),
		list(/obj/item/rogueweapon/stoneaxe/battle, /obj/item/rogueweapon/shield/tower/metal/dwarf),
		list(/obj/item/rogueweapon/greataxe/steel),
	)

/datum/npc_loadout/weapon/isenban_dreng/mace
	skills = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT)
	beltl = /obj/item/rogueweapon/mace/steel
	weapons = list(
		list(/obj/item/rogueweapon/mace/cudgel/flanged, /obj/item/rogueweapon/shield/tower/metal/dwarf),
		list(/obj/item/rogueweapon/mace/maul/steel),
		list(/obj/item/rogueweapon/mace/goden/steel),
	)

/datum/npc_loadout/weapon/hornwulf
	abstract_type = /datum/npc_loadout/weapon/hornwulf
	spells = list(/datum/action/cooldown/spell/rage/axedance)
	beltl = /obj/item/rogueweapon/stoneaxe/woodcut/steel
	bound_weapons = list(
		/obj/item/rogueweapon/stoneaxe/woodcut/steel/hornwulf,
		/obj/item/rogueweapon/stoneaxe/battle/hornwulf,
	)

/datum/npc_loadout/weapon/hornwulf/hatchets
	traits = list(TRAIT_DUALWIELDER)
	r_hand = /obj/item/rogueweapon/stoneaxe/woodcut/steel/hornwulf
	l_hand = /obj/item/rogueweapon/stoneaxe/woodcut/steel/hornwulf

/datum/npc_loadout/weapon/hornwulf/greataxe
	r_hand = /obj/item/rogueweapon/stoneaxe/battle/hornwulf

//** GRONN **//

/datum/npc_archetype/infamous/gronn
	abstract_type = /datum/npc_archetype/infamous/gronn
	category = FACTION_GRONNMEN
	faction_tag = "raiders"
	name_culture = /datum/name_culture/gronn
	body = /datum/npc_body/northern_commoner/searaider
	patron = list(
		/datum/patron/inhumen/graggar = 40,
		/datum/patron/inhumen/zizo = 20,
		/datum/patron/inhumen/matthios = 20,
		/datum/patron/inhumen/baotha = 20,
		/datum/patron/divine/abyssor = 20,
		/datum/patron/divine/dendor = 20,
	)
	joins_cabal = FALSE
	brawl = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_EXPERT

/datum/npc_archetype/infamous/gronn/varangian
	name = "Atgervi Varangian"
	job = "Atgervi Varangian"
	stat_modifiers = list("willpower" = 3, "constitution" = 3, "strength" = 2, "perception" = 1, "speed" = -1)
	armor_training = ARMOR_CLASS_MEDIUM
	skills = list(
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/varangian,
		/datum/npc_loadout/weapon/varangian,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/gronn/jarnklaeddur
	name = "Fjall Járnklæddur"
	job = "Fjall Járnklæddur"
	stat_modifiers = list("willpower" = 3, "strength" = 3, "constitution" = 3, "intelligence" = 2, "perception" = -1, "speed" = -3)
	armor_training = ARMOR_CLASS_HEAVY
	brawl = SKILL_LEVEL_JOURNEYMAN
	skills = list(
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/jarnklaeddur,
		/datum/npc_loadout/weapon/jarnklaeddur,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/gronn/ledurhals
	name = "Leðurháls"
	job = "Leðurháls"
	stat_modifiers = list("strength" = 2, "perception" = 2, "willpower" = 2, "constitution" = 2, "intelligence" = -1)
	armor_training = ARMOR_CLASS_MEDIUM
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/ledurhals,
		/datum/npc_loadout/weapon/ledurhals,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/gronn/skemmdarvargur
	name = "Skemmdarvargur"
	job = "Skemmdarvargur"
	stat_modifiers = list("willpower" = 2, "speed" = 2, "perception" = 2, "constitution" = 1)
	player_statpack = /datum/statpack/agile/deft
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT)
	skills = list(
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/skemmdarvargur,
		list(
			/datum/npc_loadout/weapon/skemmdarvargur/katar = 1,
			/datum/npc_loadout/weapon/skemmdarvargur/hatchets = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/gronn/shaman
	name = "Atgervi Shaman"
	job = "Atgervi Shaman"
	stat_modifiers = list("strength" = 3, "constitution" = 2, "willpower" = 1, "speed" = 1, "intelligence" = -1, "perception" = -1)
	brawl = SKILL_LEVEL_EXPERT
	survival = SKILL_LEVEL_APPRENTICE
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	traits = list(TRAIT_BADTRAINER, TRAIT_STRONGBITE, TRAIT_CIVILIZEDBARBARIAN, TRAIT_IGNOREDAMAGESLOWDOWN, TRAIT_NOPAINSTUN, TRAIT_BLOOD_RESISTANCE, TRAIT_NPC_PREFERS_UNARMED)
	skills = list(
		/datum/skill/magic/holy = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/atgervi_shaman,
		/datum/npc_loadout/kit/atgervi_shaman,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_loadout/armor/medium/varangian
	head = /obj/item/clothing/head/roguetown/helmet/bascinet/atgervi
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle
	id = NPC_GRONN_TALISMAN
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/gronn
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/atgervi
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/chainlegs/gronn
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/heavy/jarnklaeddur
	head = /obj/item/clothing/head/roguetown/helmet/heavy/bucket/gronn
	neck = /obj/item/clothing/neck/roguetown/bevor
	id = NPC_GRONN_TALISMAN
	cloak = /obj/item/clothing/cloak/volfmantle
	armor = /obj/item/clothing/suit/roguetown/armor/plate/iron/gronn
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/platelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/medium/ledurhals
	head = /obj/item/clothing/head/roguetown/helmet/bascinet/atgervi/gronn/ownel
	mask = /obj/item/clothing/mask/rogue/facemask/steel
	neck = /obj/item/clothing/neck/roguetown/leather
	id = NPC_GRONN_TALISMAN
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/gronn
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/chainlegs/gronn
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/skemmdarvargur
	head = /obj/item/clothing/head/roguetown/helmet/bascinet/atgervi/gronn
	mask = /obj/item/clothing/mask/rogue/facemask/steel
	neck = /obj/item/clothing/neck/roguetown/coif/heavypadding
	id = NPC_GRONN_TALISMAN
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/gronn
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate/atgervi
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/atgervi_shaman
	head = /obj/item/clothing/head/roguetown/helmet/leather/shaman_hood
	mask = /obj/item/clothing/mask/rogue/facemask/steel
	neck = /obj/item/clothing/neck/roguetown/bevor
	id = NPC_GRONN_TALISMAN
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/atgervi
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate/atgervi
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/weapon/varangian
	r_hand = /obj/item/rogueweapon/stoneaxe/woodcut/steel/atgervi
	l_hand = /obj/item/rogueweapon/shield/atgervi
	beltl = /obj/item/rogueweapon/stoneaxe/woodcut/steel
	bound_weapons = list(/obj/item/rogueweapon/shield/atgervi)

/datum/npc_loadout/weapon/jarnklaeddur
	backr = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/mace/maul
	beltl = /obj/item/rogueweapon/mace/steel

/datum/npc_loadout/weapon/ledurhals
	r_hand = /obj/item/rogueweapon/sword/short/gronn
	l_hand = /obj/item/rogueweapon/shield/iron
	beltl = /obj/item/rogueweapon/sword/short
	bound_weapons = list(/obj/item/rogueweapon/sword/short/gronn)

/datum/npc_loadout/weapon/skemmdarvargur
	abstract_type = /datum/npc_loadout/weapon/skemmdarvargur

/datum/npc_loadout/weapon/skemmdarvargur/katar
	skills = list(/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/katar
	backpack_contents = list(/obj/item/rogueweapon/katar)

/datum/npc_loadout/weapon/skemmdarvargur/hatchets
	skills = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT)
	traits = list(TRAIT_DUALWIELDER)
	r_hand = /obj/item/rogueweapon/stoneaxe/woodcut/steel
	l_hand = /obj/item/rogueweapon/stoneaxe/woodcut/steel

/datum/npc_loadout/kit/atgervi_shaman
	miracle_tier = CLERIC_T2
	r_hand = /obj/item/rogueweapon/katar
	backpack_contents = list(/obj/item/rogueweapon/katar)

//** ROUTIERS **//

/datum/npc_archetype/infamous/routier
	abstract_type = /datum/npc_archetype/infamous/routier
	name = "Routier"
	job = "Routier"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	name_culture = /datum/name_culture/otava
	body = /datum/npc_body/northern_commoner/outlaw/routier
	patron = NPC_OTAVAN_PATRONS
	stat_modifiers = list("constitution" = 4, "willpower" = 2, "strength" = 2, "perception" = 1, "speed" = -1)
	armor_training = ARMOR_CLASS_HEAVY
	brawl = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN
	skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
	)

/datum/npc_archetype/infamous/routier/falchion
	loadouts = list(
		/datum/npc_loadout/armor/heavy/routier,
		/datum/npc_loadout/weapon/routier/falchion,
		/datum/npc_loadout/kit/infamous_satchel/otavan,
	)

/datum/npc_archetype/infamous/routier/mace
	loadouts = list(
		/datum/npc_loadout/armor/heavy/routier,
		/datum/npc_loadout/weapon/routier/mace,
		/datum/npc_loadout/kit/infamous_satchel/otavan,
	)

/datum/npc_archetype/infamous/routier/flail
	loadouts = list(
		/datum/npc_loadout/armor/heavy/routier,
		/datum/npc_loadout/weapon/routier/flail,
		/datum/npc_loadout/kit/infamous_satchel/otavan,
	)

/datum/npc_archetype/infamous/routier/lancer
	loadouts = list(
		/datum/npc_loadout/armor/heavy/routier,
		/datum/npc_loadout/weapon/routier/lancer,
		/datum/npc_loadout/kit/infamous_satchel/otavan,
	)

/datum/npc_archetype/infamous/routier/longsword
	loadouts = list(
		/datum/npc_loadout/armor/heavy/routier,
		/datum/npc_loadout/weapon/routier/longsword,
		/datum/npc_loadout/kit/infamous_satchel/otavan,
	)

/datum/npc_archetype/infamous/routier/stretcher
	loadouts = list(
		/datum/npc_loadout/armor/heavy/routier,
		/datum/npc_loadout/weapon/routier/stretcher,
		/datum/npc_loadout/kit/infamous_satchel/otavan,
	)

/datum/npc_body/northern_commoner/outlaw/routier
	voice = /datum/npc_voice/bandit/otavan
	languages = list(/datum/language/otavan)
	voicepacks = list(list(/datum/voicepack/male/knight, /datum/voicepack/female/warrior))
	excluded_species = list(RACES_SMALL /datum/species/goblinp)

/datum/npc_loadout/kit/infamous_satchel/otavan
	backl = null
	backr = /obj/item/storage/backpack/rogue/satchel/otavan

/datum/npc_loadout/armor/heavy/routier
	head = /obj/item/clothing/head/roguetown/helmet/otavan
	head_aesthetic = /obj/item/clothing/head/roguetown/decoration/greatplume/otavan
	neck = /obj/item/clothing/neck/roguetown/fencerguard
	cloak = /obj/item/clothing/cloak/half/otavan
	armor = /obj/item/clothing/suit/roguetown/armor/plate/otavan
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/otavan
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/platelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/weapon/routier
	abstract_type = /datum/npc_loadout/weapon/routier
	beltl = /obj/item/rogueweapon/sword

/datum/npc_loadout/weapon/routier/falchion
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/sword/short/falchion
	l_hand = /obj/item/rogueweapon/shield/tower/metal

/datum/npc_loadout/weapon/routier/mace
	skills = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/mace/steel/morningstar
	l_hand = /obj/item/rogueweapon/shield/tower/metal
	beltl = /obj/item/rogueweapon/mace/steel

/datum/npc_loadout/weapon/routier/flail
	skills = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/flail/sflail
	l_hand = /obj/item/rogueweapon/shield/tower/metal
	beltl = /obj/item/rogueweapon/flail/sflail

/datum/npc_loadout/weapon/routier/lancer
	skills = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/halberd

/datum/npc_loadout/weapon/routier/longsword
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/sword/long

/datum/npc_loadout/weapon/routier/stretcher
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/estoc

//** FORLORN HOPE **//

/datum/npc_archetype/infamous/forlorn_hope
	name = "Forlorn Hope Mercenary"
	job = "Forlorn Hope Mercenary"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	name_culture = /datum/name_culture/forlorn_hope
	body = /datum/npc_body/northern_commoner/outlaw/battlemaster
	stat_modifiers = list("willpower" = 3, "strength" = 2, "constitution" = 2)
	brawl = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN
	traits = list(TRAIT_BADTRAINER, TRAIT_NOPAINSTUN, TRAIT_CRITICAL_RESISTANCE)
	skills = list(
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/forlorn_hope,
		list(
			/datum/npc_loadout/weapon/forlorn_hope/warhammer = 1,
			/datum/npc_loadout/weapon/forlorn_hope/warpick = 1,
			/datum/npc_loadout/weapon/forlorn_hope/falchion = 1,
			/datum/npc_loadout/weapon/forlorn_hope/spear = 1,
			/datum/npc_loadout/weapon/forlorn_hope/greataxe = 1,
			/datum/npc_loadout/weapon/forlorn_hope/thresher = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_loadout/armor/light/forlorn_hope
	head = /obj/item/clothing/head/roguetown/helmet/heavy/volfplate/light
	neck = /obj/item/clothing/neck/roguetown/gorget/forlorncollar
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/lord/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/weapon/forlorn_hope
	abstract_type = /datum/npc_loadout/weapon/forlorn_hope

/datum/npc_loadout/weapon/forlorn_hope/warhammer
	skills = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/mace/warhammer/steel
	l_hand = /obj/item/rogueweapon/shield/heater
	beltl = /obj/item/rogueweapon/mace/steel

/datum/npc_loadout/weapon/forlorn_hope/warpick
	skills = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/pick/militia/steel
	backl = /obj/item/rogueweapon/shield/heater
	beltl = /obj/item/rogueweapon/stoneaxe/woodcut/steel

/datum/npc_loadout/weapon/forlorn_hope/falchion
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/sword/short/falchion
	l_hand = /obj/item/rogueweapon/shield/heater
	beltl = /obj/item/rogueweapon/sword

/datum/npc_loadout/weapon/forlorn_hope/spear
	skills = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/spear/boar
	beltl = /obj/item/rogueweapon/sword

/datum/npc_loadout/weapon/forlorn_hope/greataxe
	skills = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT)
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/greataxe/steel
	beltl = /obj/item/rogueweapon/stoneaxe/woodcut/steel

/datum/npc_loadout/weapon/forlorn_hope/thresher
	skills = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT)
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/flail/peasantwarflail
	beltl = /obj/item/rogueweapon/flail/sflail

//** DESERT RIDERS **//

/datum/npc_archetype/infamous/desert_rider
	abstract_type = /datum/npc_archetype/infamous/desert_rider
	category = FACTION_BANDITS
	faction_tag = "bandits"
	name_culture = /datum/name_culture/raneshen
	body = /datum/npc_body/northern_commoner/outlaw/battlemaster/ranesheni

/datum/npc_archetype/infamous/desert_rider/janissary
	name = "Desert Rider Janissary"
	job = "Desert Rider Janissary"
	stat_modifiers = list("strength" = 2, "willpower" = 2, "speed" = 2)
	armor_training = ARMOR_CLASS_MEDIUM
	brawl = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_JOURNEYMAN
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/janissary,
		list(
			/datum/npc_loadout/weapon/janissary/goden = 1,
			/datum/npc_loadout/weapon/janissary/spear = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/desert_rider/zeybek
	abstract_type = /datum/npc_archetype/infamous/desert_rider/zeybek
	job = "Desert Rider Zeybek"
	stat_modifiers = list("speed" = 3, "willpower" = 2, "intelligence" = 1)
	player_statpack = /datum/statpack/agile/deft
	brawl = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT)
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/shields = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/polearms = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
	)

/datum/npc_archetype/infamous/desert_rider/zeybek/mixed
	name = "Desert Rider Zeybek"
	variants = list(
		/datum/npc_archetype/infamous/desert_rider/zeybek/shamshirs = 1,
		/datum/npc_archetype/infamous/desert_rider/zeybek/whip = 1,
	)

/datum/npc_archetype/infamous/desert_rider/zeybek/shamshirs
	name = "Desert Rider Zeybek"
	loadouts = list(
		/datum/npc_loadout/armor/light/zeybek,
		/datum/npc_loadout/weapon/zeybek/shamshirs,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/desert_rider/zeybek/whip
	name = "Desert Rider Zeybek"
	loadouts = list(
		/datum/npc_loadout/armor/light/zeybek,
		/datum/npc_loadout/weapon/zeybek/whip,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/desert_rider/zeybek/bow
	name = "Desert Rider Zeybek"
	player_statpack = /datum/statpack/mental/aware
	ai_controller = /datum/ai_controller/human_npc/archer
	loadouts = list(
		/datum/npc_loadout/armor/light/zeybek,
		/datum/npc_loadout/weapon/zeybek/bow,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/desert_rider/almah
	name = "Desert Rider Almah"
	job = "Desert Rider Almah"
	stat_modifiers = list("willpower" = 2, "speed" = 1, "intelligence" = 1, "perception" = 1, "constitution" = 1)
	player_statpack = /datum/statpack/physical/tactician
	armor_training = ARMOR_CLASS_MEDIUM
	brawl = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN
	magic = SKILL_LEVEL_APPRENTICE
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_NOVICE,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/janissary,
		list(
			/datum/npc_loadout/weapon/almah/blade/shamshirs = 3,
			/datum/npc_loadout/weapon/almah/blade/marlin = 3,
			/datum/npc_loadout/weapon/almah/phalangite/spear = 3,
			/datum/npc_loadout/weapon/almah/phalangite/dory = 3,
			/datum/npc_loadout/weapon/almah/macebearer/mace = 2,
			/datum/npc_loadout/weapon/almah/macebearer/warhammer = 1,
			/datum/npc_loadout/weapon/almah/macebearer/goden = 1,
			/datum/npc_loadout/weapon/almah/macebearer/battle_axe = 1,
			/datum/npc_loadout/weapon/almah/macebearer/greataxe = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/desert_rider/sahir
	abstract_type = /datum/npc_archetype/infamous/desert_rider/sahir
	job = "Desert Rider Sahir"
	body = /datum/npc_body/northern_commoner/outlaw/duelist/ranesheni
	stat_modifiers = list("intelligence" = 3, "willpower" = 2, "perception" = 2, "speed" = 1)
	player_statpack = /datum/statpack/mental/scholarly
	brawl = SKILL_LEVEL_APPRENTICE
	survival = SKILL_LEVEL_NOVICE
	athletics = SKILL_LEVEL_JOURNEYMAN
	magic = SKILL_LEVEL_JOURNEYMAN
	default_ward = /datum/action/cooldown/spell/conjure_arcyne_ward/crystalhide
	skills = list(
		/datum/skill/combat/arcyne = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/staves = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
	)

/datum/npc_archetype/infamous/desert_rider/sahir/mixed
	name = "Desert Rider Sahir"
	variants = list(
		/datum/npc_archetype/infamous/desert_rider/sahir/staff = 1,
		/datum/npc_archetype/infamous/desert_rider/sahir/shamshirs = 1,
	)

/datum/npc_archetype/infamous/desert_rider/sahir/staff
	name = "Desert Rider Sahir (Staff)"
	ai_controller = /datum/ai_controller/human_npc/caster
	loadouts = list(
		/datum/npc_loadout/armor/light/zeybek,
		list(
			/datum/npc_loadout/kit/sahir/geomancer = 1,
			/datum/npc_loadout/kit/sahir/pyromancer = 1,
		),
		/datum/npc_loadout/weapon/sahir/staff,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/desert_rider/sahir/shamshirs
	name = "Desert Rider Sahir (Shamshirs)"
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	loadouts = list(
		/datum/npc_loadout/armor/light/zeybek,
		list(
			/datum/npc_loadout/kit/sahir/geomancer = 1,
			/datum/npc_loadout/kit/sahir/pyromancer = 1,
		),
		/datum/npc_loadout/weapon/sahir/shamshirs,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_loadout/armor/medium/janissary
	head = /obj/item/clothing/head/roguetown/helmet/sallet/raneshen
	mask = /obj/item/clothing/mask/rogue/facemask/steel
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full
	armor = /obj/item/clothing/suit/roguetown/armor/plate/scale
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/raneshen
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/chainlegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/shalal

/datum/npc_loadout/armor/light/zeybek
	head = /obj/item/clothing/head/roguetown/roguehood/shalal/hijab/raneshen
	mask = /obj/item/clothing/mask/rogue/facemask/steel/paalloy
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/raneshen
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/raneshen
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/shalal

/datum/npc_loadout/weapon/janissary
	abstract_type = /datum/npc_loadout/weapon/janissary
	spells = list(/datum/action/cooldown/spell/zeybek_momentum/janissary)
	beltl = /obj/item/rogueweapon/sword/long/marlin
	bound_weapons = list(
		/obj/item/rogueweapon/sword/long/marlin,
		/obj/item/rogueweapon/shield/tower/raneshen,
	)

/datum/npc_loadout/weapon/janissary/goden
	skills = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/mace/goden/steel
	backl = /obj/item/rogueweapon/shield/tower/raneshen

/datum/npc_loadout/weapon/janissary/spear
	skills = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/spear
	l_hand = /obj/item/rogueweapon/shield/tower/raneshen

/datum/npc_loadout/weapon/zeybek
	abstract_type = /datum/npc_loadout/weapon/zeybek
	spells = list(/datum/action/cooldown/spell/zeybek_momentum/zeybek)

/datum/npc_loadout/weapon/zeybek/shamshirs
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	traits = list(TRAIT_DUALWIELDER)
	r_hand = /obj/item/rogueweapon/sword/sabre/shamshir
	l_hand = /obj/item/rogueweapon/sword/sabre/shamshir
	backl = /obj/item/quiver/javelin/iron

/datum/npc_loadout/weapon/zeybek/whip
	skills = list(
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
	)
	l_hand = /obj/item/rogueweapon/whip
	r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying

/datum/npc_loadout/weapon/zeybek/bow
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/sword/sabre/shamshir
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve
	beltr = /obj/item/quiver/arrows

/datum/npc_loadout/weapon/almah
	abstract_type = /datum/npc_loadout/weapon/almah
	beltl = /obj/item/rogueweapon/huntingknife/idagger/navaja
	bound_weapons = list(
		/obj/item/rogueweapon/sword/long/marlin,
		/obj/item/rogueweapon/shield/tower/raneshen,
	)

/datum/npc_loadout/weapon/almah/blade
	abstract_type = /datum/npc_loadout/weapon/almah/blade
	spellblade_chant = "blade"
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)

/datum/npc_loadout/weapon/almah/blade/shamshirs
	traits = list(TRAIT_DUALWIELDER)
	r_hand = /obj/item/rogueweapon/sword/sabre/shamshir
	l_hand = /obj/item/rogueweapon/sword/sabre/shamshir
	beltl = /obj/item/rogueweapon/sword/sabre

/datum/npc_loadout/weapon/almah/blade/marlin
	r_hand = /obj/item/rogueweapon/sword/long/marlin
	l_hand = /obj/item/rogueweapon/shield/tower/raneshen
	beltl = /obj/item/rogueweapon/sword/sabre

/datum/npc_loadout/weapon/almah/phalangite
	abstract_type = /datum/npc_loadout/weapon/almah/phalangite
	spellblade_chant = "phalangite"
	skills = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)

/datum/npc_loadout/weapon/almah/phalangite/spear
	r_hand = /obj/item/rogueweapon/spear
	backl = /obj/item/rogueweapon/scabbard/gwstrap

/datum/npc_loadout/weapon/almah/phalangite/dory
	r_hand = /obj/item/rogueweapon/spear/spellblade
	l_hand = /obj/item/rogueweapon/shield/tower/raneshen

/datum/npc_loadout/weapon/almah/macebearer
	abstract_type = /datum/npc_loadout/weapon/almah/macebearer
	spellblade_chant = "macebearer"
	skills = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT)

/datum/npc_loadout/weapon/almah/macebearer/mace
	r_hand = /obj/item/rogueweapon/mace/steel
	beltl = /obj/item/rogueweapon/mace/steel

/datum/npc_loadout/weapon/almah/macebearer/warhammer
	r_hand = /obj/item/rogueweapon/mace/warhammer/steel
	l_hand = /obj/item/rogueweapon/shield/tower/raneshen
	beltl = /obj/item/rogueweapon/mace/steel

/datum/npc_loadout/weapon/almah/macebearer/goden
	r_hand = /obj/item/rogueweapon/mace/goden/steel
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	beltl = /obj/item/rogueweapon/mace/steel

/datum/npc_loadout/weapon/almah/macebearer/battle_axe
	skills = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/stoneaxe/battle
	beltl = /obj/item/rogueweapon/stoneaxe/woodcut/steel

/datum/npc_loadout/weapon/almah/macebearer/greataxe
	skills = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/greataxe/steel
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	beltl = /obj/item/rogueweapon/stoneaxe/woodcut/steel

/datum/npc_loadout/kit/sahir
	abstract_type = /datum/npc_loadout/kit/sahir
	spells = list(
		/datum/action/cooldown/spell/sahir_sandstorm,
		/datum/action/cooldown/spell/augment_buff/guidance,
		/datum/action/cooldown/spell/augment_buff/blood_rush,
		/datum/action/cooldown/spell/augment_buff/surge,
	)

/datum/npc_loadout/kit/sahir/geomancer
	magic_aspects = list(/datum/magic_aspect/geomancy)

/datum/npc_loadout/kit/sahir/pyromancer
	magic_aspects = list(/datum/magic_aspect/pyromancy)

/datum/npc_loadout/weapon/sahir
	abstract_type = /datum/npc_loadout/weapon/sahir

/datum/npc_loadout/weapon/sahir/staff
	r_hand = /obj/item/rogueweapon/woodstaff/implement/greater
	beltl = /obj/item/rogueweapon/huntingknife/idagger/navaja

/datum/npc_loadout/weapon/sahir/shamshirs
	r_hand = /obj/item/rogueweapon/sword/sabre/shamshir
	l_hand = /obj/item/rogueweapon/sword/sabre/shamshir

//** ETRUSCANS **//

/datum/npc_archetype/infamous/etrusca
	abstract_type = /datum/npc_archetype/infamous/etrusca
	category = FACTION_BANDITS
	faction_tag = "bandits"
	name_culture = /datum/name_culture/etrusca
	patron = NPC_ETRUSCAN_PATRONS

/datum/npc_archetype/infamous/etrusca/condottiero
	name = "Condottiero Ringleader"
	job = "Condottiero Ringleader"
	body = /datum/npc_body/northern_commoner/outlaw/duelist/etruscan
	stat_modifiers = list("strength" = 2, "constitution" = 2, "intelligence" = 2, "willpower" = 1)
	armor_training = ARMOR_CLASS_MEDIUM
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/condottiero,
		/datum/npc_loadout/weapon/condottiero,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/etrusca/balestriero
	name = "Balestriero Guildsman"
	job = "Balestriero Guildsman"
	body = /datum/npc_body/northern_commoner/outlaw/ranger/etruscan
	stat_modifiers = list("perception" = 3, "willpower" = 2, "speed" = 2)
	player_statpack = /datum/statpack/mental/aware
	brawl = SKILL_LEVEL_APPRENTICE
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_JOURNEYMAN
	ai_controller = /datum/ai_controller/human_npc/archer
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT)
	skills = list(
		/datum/skill/combat/crossbows = SKILL_LEVEL_MASTER,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/balestriero,
		/datum/npc_loadout/weapon/balestriero,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/etrusca/vaquero
	name = "Vaquero"
	job = "Vaquero"
	body = /datum/npc_body/northern_commoner/outlaw/duelist/etruscan/vaquero
	name_culture = /datum/name_culture/vaquero
	stat_modifiers = list("speed" = 3, "intelligence" = 2, "willpower" = 1)
	player_statpack = /datum/statpack/agile/deft
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT)
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/vaquero,
		/datum/npc_loadout/weapon/vaquero,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_body/northern_commoner/outlaw/duelist/etruscan/vaquero
	excluded_species = list(RACES_SMALL /datum/species/goblinp)

/datum/npc_loadout/armor/medium/condottiero
	head = /obj/item/clothing/head/roguetown/helmet/bascinet/etruscan
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	cloak = /obj/item/clothing/cloak/tabard/blkknight
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/chainlegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/battleskirt

/datum/npc_loadout/armor/light/balestriero
	head = /obj/item/clothing/head/roguetown/helmet/kettle
	mask = /obj/item/clothing/mask/rogue/facemask/steel
	neck = /obj/item/clothing/neck/roguetown/bevor
	cloak = /obj/item/clothing/cloak/thief_cloak
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/tossbelt/blade/black/steel

/datum/npc_loadout/weapon/condottiero
	traits = list(TRAIT_DUALWIELDER)
	r_hand = /obj/item/rogueweapon/sword/long/dec
	l_hand = /obj/item/rogueweapon/sword/long/dec
	beltr = /obj/item/rogueweapon/huntingknife/idagger/navaja

/datum/npc_loadout/weapon/balestriero
	r_hand = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow
	beltr = /obj/item/quiver/bolt/standard
	beltl = /obj/item/rogueweapon/sword/short

/datum/npc_loadout/armor/light/vaquero
	head = /obj/item/clothing/head/roguetown/bardhat
	mouth = /obj/item/alch/rosa
	mask = /obj/item/clothing/mask/rogue/facemask/steel
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full
	cloak = /obj/item/clothing/cloak/half/rider/red
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/weapon/vaquero
	l_hand = /obj/item/rogueweapon/sword/rapier/vaquero
	r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying/vaquero
	bound_weapons = list(/obj/item/rogueweapon/sword/rapier/vaquero)

//** FREIFECHTERS **//

/datum/npc_archetype/infamous/freifechter
	abstract_type = /datum/npc_archetype/infamous/freifechter
	category = FACTION_BANDITS
	faction_tag = "bandits"
	name_culture = /datum/name_culture/aavnr
	body = /datum/npc_body/northern_commoner/outlaw/duelist
	patron = /datum/patron/old_god
	player_statpack = /datum/statpack/mental/precise
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_EXPERT

/datum/npc_archetype/infamous/freifechter/fencer
	name = "Freifechter Fencer"
	job = "Freifechter Fencer"
	stat_modifiers = list("intelligence" = 3, "perception" = 3, "willpower" = 2, "constitution" = 1)
	traits = list(TRAIT_BADTRAINER, TRAIT_INTELLECTUAL, TRAIT_FENCERDEXTERITY, TRAIT_LONGSWORDSMAN)
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/freifechter,
		list(
			/datum/npc_loadout/weapon/freifechter/longsword = 1,
			/datum/npc_loadout/weapon/freifechter/longsword/reformist = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/freifechter/lancer
	name = "Freifechter Lancer"
	job = "Freifechter Lancer"
	stat_modifiers = list("perception" = 3, "constitution" = 2, "willpower" = 2, "strength" = 1)
	brawl = SKILL_LEVEL_NOVICE
	athletics = SKILL_LEVEL_JOURNEYMAN
	traits = list(TRAIT_BADTRAINER, TRAIT_INTELLECTUAL, TRAIT_FENCERDEXTERITY)
	skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_MASTER,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/freifechter,
		/datum/npc_loadout/weapon/freifechter/lancer,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/freifechter/sabrist
	name = "Freifechter Sabrist"
	job = "Freifechter Sabrist"
	stat_modifiers = list("perception" = 3, "intelligence" = 2, "speed" = 2)
	traits = list(TRAIT_BADTRAINER, TRAIT_INTELLECTUAL, TRAIT_FENCERDEXTERITY, TRAIT_SABRIST)
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/freifechter,
		/datum/npc_loadout/weapon/freifechter/sabre,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_loadout/armor/light/freifechter
	head = /obj/item/clothing/head/roguetown/helmet/sallet/visored
	neck = /obj/item/clothing/neck/roguetown/bevor
	id = /obj/item/clothing/neck/roguetown/psicross/reform
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer
	shirt = /obj/item/clothing/suit/roguetown/shirt/freifechter
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers/jackchain
	pants = /obj/item/clothing/under/roguetown/splintlegs
	shoes = /obj/item/clothing/shoes/roguetown/grenzelhoft/freifechter
	belt = /obj/item/storage/belt/rogue/leather/sash

/datum/npc_loadout/weapon/freifechter
	abstract_type = /datum/npc_loadout/weapon/freifechter

/datum/npc_loadout/weapon/freifechter/longsword
	r_hand = /obj/item/rogueweapon/sword/long/etruscan
	beltr = /obj/item/rogueweapon/huntingknife/idagger/navaja/freifechter
	bound_weapons = list(/obj/item/rogueweapon/huntingknife/idagger/navaja/freifechter)

/datum/npc_loadout/weapon/freifechter/longsword/reformist
	r_hand = /obj/item/rogueweapon/sword/long/etruscan/freifechter
	bound_weapons = list(
		/obj/item/rogueweapon/sword/long/etruscan/freifechter,
		/obj/item/rogueweapon/huntingknife/idagger/navaja/freifechter,
	)

/datum/npc_loadout/weapon/freifechter/lancer
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	id = /obj/item/rogueweapon/katar/punchdagger/frei
	weapons = list(
		list(/obj/item/rogueweapon/spear/boar/frei),
		list(/obj/item/rogueweapon/spear/boar/frei/pike),
		list(/obj/item/rogueweapon/spear/boar/frei/pike/reformist),
	)
	bound_weapons = list(
		/obj/item/rogueweapon/spear/boar/frei,
		/obj/item/rogueweapon/spear/boar/frei/pike,
		/obj/item/rogueweapon/spear/boar/frei/pike/reformist,
		/obj/item/rogueweapon/katar/punchdagger/frei,
	)

/datum/npc_loadout/weapon/freifechter/sabre
	r_hand = /obj/item/rogueweapon/sword/sabre/freifechter
	beltr = /obj/item/rogueweapon/huntingknife/idagger/navaja/freifechter
	bound_weapons = list(
		/obj/item/rogueweapon/sword/sabre/freifechter,
		/obj/item/rogueweapon/huntingknife/idagger/navaja/freifechter,
	)

//** HANGYAKU **//

/datum/npc_archetype/infamous/hangyaku
	name = "Hangyaku-Kouken"
	job = "Hangyaku-Kouken"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	name_culture = /datum/name_culture/kazengun
	body = /datum/npc_body/northern_commoner/outlaw/tank/kazengunese
	patron = NPC_EASTERN_PATRONS
	stat_modifiers = list("strength" = 2, "constitution" = 2, "willpower" = 2, "perception" = 2, "intelligence" = 1, "speed" = -1)
	armor_training = ARMOR_CLASS_HEAVY
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_EXPERT
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
	)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/hangyaku,
		list(
			/datum/npc_loadout/weapon/hangyaku/kodachi = 1,
			/datum/npc_loadout/weapon/hangyaku/kanabo = 1,
			/datum/npc_loadout/weapon/hangyaku/naginata = 1,
			/datum/npc_loadout/weapon/hangyaku/nodachi = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_loadout/armor/heavy/hangyaku
	head = /obj/item/clothing/head/roguetown/helmet/heavy/kabuto
	mask = /obj/item/clothing/mask/rogue/facemask/steel/kazengun/full
	neck = /obj/item/clothing/neck/roguetown/gorget/steel/kazengun
	cloak = /obj/item/clothing/cloak/kazengun
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/samsibsa
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk
	gloves = /obj/item/clothing/gloves/roguetown/plate/kote
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/platelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/cloth/upgraded

/datum/npc_loadout/weapon/hangyaku
	abstract_type = /datum/npc_loadout/weapon/hangyaku
	beltr = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun

/datum/npc_loadout/weapon/hangyaku/kodachi
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/sword/short/kazengun

/datum/npc_loadout/weapon/hangyaku/kanabo
	skills = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT)
	backr = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/mace/goden/steel/kanabo
	bound_weapons = list(/obj/item/rogueweapon/mace/goden/steel/kanabo)

/datum/npc_loadout/weapon/hangyaku/naginata
	skills = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)
	backr = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/spear/naginata

/datum/npc_loadout/weapon/hangyaku/nodachi
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	backr = /obj/item/rogueweapon/scabbard/gwstrap/nodachi
	r_hand = /obj/item/rogueweapon/greatsword/nodachi

//** STEPPESMEN **//

/datum/npc_archetype/infamous/steppesman
	abstract_type = /datum/npc_archetype/infamous/steppesman
	category = FACTION_BANDITS
	faction_tag = "bandits"
	name_culture = /datum/name_culture/aavnr
	body = /datum/npc_body/northern_commoner/outlaw/duelist/aavnic
	patron = NPC_MARTIAL_PATRONS
	brawl = SKILL_LEVEL_APPRENTICE
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/infamous/steppesman/szabrista
	name = "Szabrista"
	job = "Szabrista"
	stat_modifiers = list("strength" = 2, "constitution" = 2, "willpower" = 1, "speed" = 1)
	armor_training = ARMOR_CLASS_MEDIUM
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/steppesman,
		/datum/npc_loadout/weapon/szabrista,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/steppesman/arkasz
	name = "Árkász"
	job = "Árkász"
	stat_modifiers = list("willpower" = 3, "strength" = 2, "constitution" = 2, "perception" = 2, "speed" = -2)
	armor_training = ARMOR_CLASS_MEDIUM
	athletics = SKILL_LEVEL_EXPERT
	skills = list(
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/steppesman,
		/datum/npc_loadout/weapon/arkasz,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/steppesman/kozak
	name = "Kozak"
	job = "Kozak"
	body = /datum/npc_body/northern_commoner/outlaw/battlemaster/aavnic
	stat_modifiers = list("speed" = 2, "perception" = 2, "strength" = 1, "willpower" = 1)
	player_statpack = /datum/statpack/agile/deft
	brawl = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT, TRAIT_OUTDOORSMAN)
	skills = list(
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/shields = SKILL_LEVEL_NOVICE,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/kozak,
		/datum/npc_loadout/weapon/kozak,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/steppesman/druzhina
	name = "Druzhina"
	job = "Druzhina"
	body = /datum/npc_body/northern_commoner/outlaw/ranger/aavnic
	stat_modifiers = list("perception" = 3, "willpower" = 2, "speed" = 2)
	player_statpack = /datum/statpack/mental/aware
	ai_controller = /datum/ai_controller/human_npc/archer
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT)
	skills = list(
		/datum/skill/combat/bows = SKILL_LEVEL_MASTER,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/slings = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/druzhina,
		/datum/npc_loadout/weapon/druzhina,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_loadout/armor/medium/steppesman
	head = /obj/item/clothing/head/roguetown/helmet/sallet/shishak
	mask = /obj/item/clothing/mask/rogue/facemask/steel/steppesman
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	armor = /obj/item/clothing/suit/roguetown/armor/plate/scale/steppe
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/chargah
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/chainlegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/armor/light/kozak
	head = /obj/item/clothing/head/roguetown/helmet/sallet/shishak
	mask = /obj/item/clothing/mask/rogue/facemask/steel/steppesman
	neck = /obj/item/clothing/neck/roguetown/bevor
	cloak = /obj/item/clothing/cloak/volfmantle
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/steppe
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/chargah
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/armor/light/druzhina
	head = /obj/item/clothing/head/roguetown/helmet/sallet/shishak
	mask = /obj/item/clothing/mask/rogue/facemask/steel/steppesman
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	cloak = /obj/item/clothing/cloak/raincloak/furcloak
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/steppe
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/chargah
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/weapon/szabrista
	cloak = /obj/item/clothing/cloak/raincloak/furcloak
	r_hand = /obj/item/rogueweapon/sword/sabre/steppesman
	l_hand = /obj/item/rogueweapon/shield/iron/steppesman
	beltl = /obj/item/rogueweapon/sword/sabre
	bound_weapons = list(
		/obj/item/rogueweapon/sword/sabre/steppesman,
		/obj/item/rogueweapon/shield/iron/steppesman,
	)

/datum/npc_loadout/weapon/arkasz
	r_hand = /obj/item/rogueweapon/stoneaxe/battle/steppesman
	l_hand = /obj/item/rogueweapon/shield/iron/steppesman
	beltl = /obj/item/rogueweapon/stoneaxe/woodcut/steel
	bound_weapons = list(
		/obj/item/rogueweapon/stoneaxe/battle/steppesman,
		/obj/item/rogueweapon/shield/iron/steppesman,
	)

/datum/npc_loadout/weapon/kozak
	r_hand = /obj/item/rogueweapon/whip
	l_hand = /obj/item/rogueweapon/shield/buckler
	beltl = /obj/item/rogueweapon/flail/sflail

/datum/npc_loadout/weapon/druzhina
	r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel
	backl = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/steppesman
	beltl = /obj/item/quiver/arrows
	beltr = /obj/item/quiver/javelin/iron
	bound_weapons = list(/obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/steppesman)

//** NALEDI **//

/datum/npc_archetype/infamous/naledi
	abstract_type = /datum/npc_archetype/infamous/naledi
	category = FACTION_BANDITS
	faction_tag = "bandits"
	name_culture = /datum/name_culture/naledi
	patron = /datum/patron/old_god
	default_ward = /datum/action/cooldown/spell/conjure_arcyne_ward/crystalhide

/datum/npc_archetype/infamous/naledi/hierophant
	name = "Naledi Hierophant"
	job = "Naledi Hierophant"
	body = /datum/npc_body/northern_commoner/outlaw/duelist/naledi
	stat_modifiers = list("intelligence" = 3, "willpower" = 2, "speed" = 2, "perception" = 1, "constitution" = -1)
	player_statpack = /datum/statpack/mental/scholarly
	survival = SKILL_LEVEL_NOVICE
	athletics = SKILL_LEVEL_JOURNEYMAN
	magic = SKILL_LEVEL_EXPERT
	ai_controller = /datum/ai_controller/human_npc/caster
	skills = list(
		/datum/skill/combat/staves = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/hierophant,
		list(
			/datum/npc_loadout/kit/hierophant/pyromancer = 1,
			/datum/npc_loadout/kit/hierophant/telomancer = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/naledi/pontifex
	name = "Naledi Pontifex"
	job = "Naledi Pontifex"
	body = /datum/npc_body/northern_commoner/outlaw/pugilist/naledi
	stat_modifiers = list("constitution" = 3, "strength" = 2, "willpower" = 2)
	player_statpack = /datum/statpack/mental/zealous
	brawl = SKILL_LEVEL_APPRENTICE
	survival = SKILL_LEVEL_NOVICE
	athletics = SKILL_LEVEL_JOURNEYMAN
	magic = SKILL_LEVEL_APPRENTICE
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	traits = list(TRAIT_BADTRAINER, TRAIT_CIVILIZEDBARBARIAN)
	skills = list(
		/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/arcyne = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/pontifex,
		/datum/npc_loadout/weapon/pontifex/katar,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_loadout/armor/light/hierophant
	head = /obj/item/clothing/head/roguetown/roguehood/hierophant
	mask = /obj/item/clothing/mask/rogue/lordmask/naledi
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full
	id = /obj/item/clothing/neck/roguetown/psicross/naledi
	cloak = /obj/item/clothing/cloak/hierophant
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hierophant
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/armor/light/pontifex
	head = /obj/item/clothing/head/roguetown/roguehood/pontifex
	mask = /obj/item/clothing/mask/rogue/lordmask/naledi
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full
	id = /obj/item/clothing/neck/roguetown/psicross/naledi
	cloak = /obj/item/clothing/suit/roguetown/shirt/robe/pointfex
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/pontifex
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/kit/hierophant
	abstract_type = /datum/npc_loadout/kit/hierophant
	r_hand = /obj/item/rogueweapon/woodstaff/implement/grand/naledi
	beltl = /obj/item/rogueweapon/huntingknife/idagger
	spells = list(
		/datum/action/cooldown/spell/augment_buff/guidance,
		/datum/action/cooldown/spell/augment_buff/blood_rush,
		/datum/action/cooldown/spell/augment_buff/surge,
	)

/datum/npc_loadout/kit/hierophant/pyromancer
	magic_aspects = list(/datum/magic_aspect/pyromancy)

/datum/npc_loadout/kit/hierophant/telomancer
	magic_aspects = list(/datum/magic_aspect/telomancy)

/datum/npc_loadout/weapon/pontifex
	abstract_type = /datum/npc_loadout/weapon/pontifex
	spellblade_chant = "unarmed"
	magic_aspects = list(/datum/magic_aspect/pseudo/wards)

/datum/npc_loadout/weapon/pontifex/katar
	r_hand = /obj/item/rogueweapon/katar
	beltl = /obj/item/rogueweapon/katar

//** BLACK OAK **//

/datum/npc_archetype/infamous/blackoak
	abstract_type = /datum/npc_archetype/infamous/blackoak
	category = FACTION_BANDITS
	faction_tag = "bandits"
	body = /datum/npc_body/black_oak
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT

/datum/npc_archetype/infamous/blackoak/guardian
	name = "Black Oaken Guardian"
	job = "Black Oaken Guardian"
	stat_modifiers = list("strength" = 3, "willpower" = 2, "constitution" = 1, "perception" = 1, "intelligence" = -1)
	armor_training = ARMOR_CLASS_MEDIUM
	traits = list(TRAIT_BADTRAINER, TRAIT_AZURENATIVE, TRAIT_OUTDOORSMAN, TRAIT_WOODWALKER)
	skills = list(
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/blackoak,
		list(
			/datum/npc_loadout/weapon/blackoak_guardian/glaive = 1,
			/datum/npc_loadout/weapon/blackoak_guardian/curveblade = 1,
			/datum/npc_loadout/weapon/blackoak_guardian/longsword = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/blackoak/adept
	name = "Black Oaken Adept"
	job = "Black Oaken Adept"
	stat_modifiers = list("speed" = 2, "intelligence" = 1, "perception" = 1, "constitution" = 1, "willpower" = 1)
	player_statpack = /datum/statpack/physical/tactician
	armor_training = ARMOR_CLASS_MEDIUM
	magic = SKILL_LEVEL_APPRENTICE
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	traits = list(TRAIT_BADTRAINER, TRAIT_AZURENATIVE, TRAIT_OUTDOORSMAN)
	skills = list(
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/blackoak,
		list(
			/datum/npc_loadout/weapon/blackoak_adept/blade/longsword = 2,
			/datum/npc_loadout/weapon/blackoak_adept/blade/sabre = 2,
			/datum/npc_loadout/weapon/blackoak_adept/blade/curveblade = 2,
			/datum/npc_loadout/weapon/blackoak_adept/phalangite = 6,
			/datum/npc_loadout/weapon/blackoak_adept/macebearer/mace = 2,
			/datum/npc_loadout/weapon/blackoak_adept/macebearer/warhammer = 1,
			/datum/npc_loadout/weapon/blackoak_adept/macebearer/goden = 1,
			/datum/npc_loadout/weapon/blackoak_adept/macebearer/battle_axe = 1,
			/datum/npc_loadout/weapon/blackoak_adept/macebearer/greataxe = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/blackoak/ranger
	name = "Black Oaken Ranger"
	job = "Black Oaken Ranger"
	stat_modifiers = list("speed" = 3, "willpower" = 2, "perception" = 2, "constitution" = -1)
	player_statpack = /datum/statpack/mental/aware
	ai_controller = /datum/ai_controller/human_npc/archer
	traits = list(TRAIT_BADTRAINER, TRAIT_AZURENATIVE, TRAIT_OUTDOORSMAN, TRAIT_WOODWALKER, TRAIT_DODGEEXPERT)
	skills = list(
		/datum/skill/combat/bows = SKILL_LEVEL_MASTER,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/blackoak_ranger,
		/datum/npc_loadout/weapon/blackoak_ranger,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_loadout/armor/medium/blackoak
	head = /obj/item/clothing/head/roguetown/helmet/heavy/elven_helm
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	cloak = /obj/item/clothing/cloak/forrestercloak
	armor = /obj/item/clothing/suit/roguetown/armor/plate/elven_plate
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hatanga
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/chainlegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/armor/light/blackoak_ranger
	head = /obj/item/clothing/head/roguetown/helmet/heavy/elven_helm/light
	mask = /obj/item/clothing/mask/rogue/facemask/steel
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full
	cloak = /obj/item/clothing/cloak/forrestercloak
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/elven
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hatanga
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/weapon/blackoak_guardian
	abstract_type = /datum/npc_loadout/weapon/blackoak_guardian
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/elvish
	bound_weapons = list(
		/obj/item/rogueweapon/halberd/glaive/elvish,
		/obj/item/rogueweapon/greatsword/elvish,
		/obj/item/rogueweapon/sword/long/elvish,
	)

/datum/npc_loadout/weapon/blackoak_guardian/glaive
	skills = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)
	backr = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/halberd/glaive/elvish

/datum/npc_loadout/weapon/blackoak_guardian/curveblade
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	backr = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/greatsword/elvish
	beltl = /obj/item/rogueweapon/sword/long

/datum/npc_loadout/weapon/blackoak_guardian/longsword
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/sword/long/elvish
	beltl = /obj/item/rogueweapon/sword/long

/datum/npc_loadout/weapon/blackoak_adept
	abstract_type = /datum/npc_loadout/weapon/blackoak_adept
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/special
	bound_weapons = list(
		/obj/item/rogueweapon/halberd/glaive/elvish,
		/obj/item/rogueweapon/greatsword/elvish,
		/obj/item/rogueweapon/sword/long/elvish,
	)

/datum/npc_loadout/weapon/blackoak_adept/blade
	abstract_type = /datum/npc_loadout/weapon/blackoak_adept/blade
	spellblade_chant = "blade"
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)

/datum/npc_loadout/weapon/blackoak_adept/blade/longsword
	r_hand = /obj/item/rogueweapon/sword/long/elvish
	l_hand = /obj/item/rogueweapon/shield/heater
	beltl = /obj/item/rogueweapon/sword/long

/datum/npc_loadout/weapon/blackoak_adept/blade/sabre
	r_hand = /obj/item/rogueweapon/sword/sabre/elf
	l_hand = /obj/item/rogueweapon/shield/heater
	beltl = /obj/item/rogueweapon/sword/sabre

/datum/npc_loadout/weapon/blackoak_adept/blade/curveblade
	r_hand = /obj/item/rogueweapon/greatsword/elvish
	backr = /obj/item/rogueweapon/scabbard/gwstrap
	beltl = /obj/item/rogueweapon/sword/long

/datum/npc_loadout/weapon/blackoak_adept/phalangite
	spellblade_chant = "phalangite"
	skills = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/halberd/glaive/elvish
	backr = /obj/item/rogueweapon/scabbard/gwstrap

/datum/npc_loadout/weapon/blackoak_adept/macebearer
	abstract_type = /datum/npc_loadout/weapon/blackoak_adept/macebearer
	spellblade_chant = "macebearer"
	skills = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT)

/datum/npc_loadout/weapon/blackoak_adept/macebearer/mace
	r_hand = /obj/item/rogueweapon/mace/steel
	l_hand = /obj/item/rogueweapon/shield/heater
	beltl = /obj/item/rogueweapon/mace/steel

/datum/npc_loadout/weapon/blackoak_adept/macebearer/warhammer
	r_hand = /obj/item/rogueweapon/mace/warhammer/steel
	l_hand = /obj/item/rogueweapon/shield/heater
	beltl = /obj/item/rogueweapon/mace/steel

/datum/npc_loadout/weapon/blackoak_adept/macebearer/goden
	r_hand = /obj/item/rogueweapon/mace/goden/steel
	backr = /obj/item/rogueweapon/scabbard/gwstrap
	beltl = /obj/item/rogueweapon/mace/steel

/datum/npc_loadout/weapon/blackoak_adept/macebearer/battle_axe
	skills = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/stoneaxe/battle
	l_hand = /obj/item/rogueweapon/shield/heater
	beltl = /obj/item/rogueweapon/stoneaxe/woodcut/steel

/datum/npc_loadout/weapon/blackoak_adept/macebearer/greataxe
	skills = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/greataxe/steel
	backr = /obj/item/rogueweapon/scabbard/gwstrap
	beltl = /obj/item/rogueweapon/stoneaxe/woodcut/steel

/datum/npc_loadout/weapon/blackoak_ranger
	r_hand = /obj/item/rogueweapon/sword/short/elvish
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/blackoak
	beltr = /obj/item/quiver/arrows
	bound_weapons = list(
		/obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/blackoak,
		/obj/item/rogueweapon/sword/short/elvish,
	)

//** RUMA CLAN **//

/datum/npc_archetype/infamous/ruma
	abstract_type = /datum/npc_archetype/infamous/ruma
	category = FACTION_BANDITS
	faction_tag = "bandits"
	name_culture = /datum/name_culture/ruma
	body = /datum/npc_body/northern_commoner/outlaw/ruma/lingyuese
	patron = NPC_EASTERN_PATRONS
	brawl = SKILL_LEVEL_JOURNEYMAN
	traits = list(TRAIT_BADTRAINER, TRAIT_BLOOD_RESISTANCE, TRAIT_NOPAINSTUN, TRAIT_HONORBOUND)

/datum/npc_archetype/infamous/ruma/gunin
	name = "Ruma Clan Gun-in"
	job = "Ruma Clan Gun-in"
	stat_modifiers = list("constitution" = 3, "willpower" = 3, "strength" = 2, "perception" = 1, "speed" = -1)
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		list(
			/datum/npc_loadout/armor/light/ruma = 1,
			/datum/npc_loadout/armor/light/ruma/defiant = 1,
			/datum/npc_loadout/armor/light/ruma/enduring = 1,
		),
		list(
			/datum/npc_loadout/weapon/gunin/hwando = 1,
			/datum/npc_loadout/weapon/gunin/samjeongdo = 1,
			/datum/npc_loadout/weapon/gunin/ssangsudo = 1,
			/datum/npc_loadout/weapon/gunin/nodachi = 1,
			/datum/npc_loadout/weapon/gunin/naginata = 1,
			/datum/npc_loadout/weapon/gunin/kodachi = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/ruma/sasu
	name = "Ruma Clan Sasu"
	job = "Ruma Clan Sasu"
	stat_modifiers = list("speed" = 4, "perception" = 2, "willpower" = 2, "strength" = -1, "constitution" = -1)
	player_statpack = /datum/statpack/mental/aware
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(
		/datum/skill/combat/bows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		list(
			/datum/npc_loadout/armor/light/ruma = 1,
			/datum/npc_loadout/armor/light/ruma/defiant = 1,
			/datum/npc_loadout/armor/light/ruma/enduring = 1,
		),
		list(
			/datum/npc_loadout/weapon/sasu/tanto = 1,
			/datum/npc_loadout/weapon/sasu/kodachi = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_body/northern_commoner/outlaw/ruma
	voice = /datum/npc_voice/bandit
	voicepacks = list(list(/datum/voicepack/male/warrior, /datum/voicepack/female/warrior))
	excluded_species = list(RACES_SMALL /datum/species/goblinp)

/datum/npc_body/northern_commoner/outlaw/ruma/lingyuese
	voice = /datum/npc_voice/bandit/lingyuese
	languages = list(/datum/language/lingyuese)

/datum/npc_loadout/armor/light/ruma
	head = /obj/item/clothing/head/roguetown/mentorhat
	mask = /obj/item/clothing/mask/rogue/facemask/steel/kazengun/full
	neck = /obj/item/clothing/neck/roguetown/leather
	cloak = /obj/item/clothing/cloak/eastcloak1
	armor = /obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats/ruma
	shirt = /obj/item/clothing/suit/roguetown/armor/manual/meditation/chest/easttats/ruma
	gloves = /obj/item/clothing/gloves/roguetown/chain
	wrists = /obj/item/clothing/wrists/roguetown/bracers/jackchain
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/armor/rumaclan
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/armor/light/ruma/defiant
	armor = /obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats/ruma/blacksteel

/datum/npc_loadout/armor/light/ruma/enduring
	armor = /obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats/ruma/padded

/datum/npc_loadout/weapon/gunin
	abstract_type = /datum/npc_loadout/weapon/gunin
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	beltr = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun

/datum/npc_loadout/weapon/gunin/hwando
	l_hand = /obj/item/rogueweapon/sword/sabre/mulyeog/rumahench
	r_hand = /obj/item/rogueweapon/scabbard/sword/kazengun/steel
	bound_weapons = list(
		/obj/item/rogueweapon/sword/sabre/mulyeog/rumahench,
		/obj/item/rogueweapon/scabbard/sword/kazengun/steel,
	)

/datum/npc_loadout/weapon/gunin/samjeongdo
	l_hand = /obj/item/rogueweapon/sword/sabre/mulyeog/rumacaptain
	r_hand = /obj/item/rogueweapon/scabbard/sword/kazengun/gold
	bound_weapons = list(
		/obj/item/rogueweapon/sword/sabre/mulyeog/rumacaptain,
		/obj/item/rogueweapon/scabbard/sword/kazengun/gold,
	)

/datum/npc_loadout/weapon/gunin/ssangsudo
	r_hand = /obj/item/rogueweapon/sword/long/kriegmesser/ssangsudo

/datum/npc_loadout/weapon/gunin/nodachi
	backr = /obj/item/rogueweapon/scabbard/gwstrap/nodachi
	r_hand = /obj/item/rogueweapon/greatsword/nodachi

/datum/npc_loadout/weapon/gunin/naginata
	skills = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)
	backr = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/spear/naginata

/datum/npc_loadout/weapon/gunin/kodachi
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
	)
	l_hand = /obj/item/rogueweapon/sword/short/kazengun
	r_hand = /obj/item/rogueweapon/scabbard/sword/kazengun/kodachi

/datum/npc_loadout/weapon/sasu
	abstract_type = /datum/npc_loadout/weapon/sasu
	backl = /obj/item/gun/ballistic/revolver/grenadelauncher/bow
	beltr = /obj/item/quiver/arrows

/datum/npc_loadout/weapon/sasu/tanto
	skills = list(
		/datum/skill/combat/bows = SKILL_LEVEL_MASTER,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
	)
	r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun
	beltl = /obj/item/rogueweapon/scabbard/sheath/kazengun

/datum/npc_loadout/weapon/sasu/kodachi
	skills = list(
		/datum/skill/combat/bows = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
	)
	r_hand = /obj/item/rogueweapon/sword/short/kazengun
	beltl = /obj/item/rogueweapon/scabbard/sword/kazengun/kodachi
