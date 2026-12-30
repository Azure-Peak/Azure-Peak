//** ARCHETYPES **//

/datum/npc_archetype/goblin
	abstract_type = /datum/npc_archetype/goblin
	job = "Goblin"
	category = FACTION_ORCS
	faction_tag = "goblins"
	statpack = /datum/npc_statpack/line/t0
	stat_modifiers = list("speed" = -2, "perception" = -2, "intelligence" = -3)
	tactics = NPC_TACTICS_NONE
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	magic = SKILL_LEVEL_APPRENTICE
	survival = SKILL_LEVEL_APPRENTICE
	crafting = SKILL_LEVEL_NOVICE //player gobs exist, enough to do something

/datum/npc_archetype/goblin/warrior
	name = "Goblin"
	loadouts = list(
		list(
			/datum/npc_loadout/kit/goblin_spear = 20,
			/datum/npc_loadout/kit/goblin_axe = 20,
			/datum/npc_loadout/kit/goblin_club = 20,
			/datum/npc_loadout/kit/goblin_armed = 15,
			/datum/npc_loadout/kit/goblin_knives = 5,
			/datum/npc_loadout/kit/goblin_heavy = 20,
		),
	)

/datum/npc_archetype/goblin/warrior/moon
	stat_modifiers = list("perception" = -2, "intelligence" = 1)
	tactics = NPC_TACTICS_BASIC

/datum/npc_archetype/goblin/warrior/hell
	stat_modifiers = list("perception" = -2, "intelligence" = -3, "constitution" = 2)

/datum/npc_archetype/goblin/archer
	name = "Goblin Archer"
	statpack = /datum/npc_statpack/marksman/t0
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_APPRENTICE)
	loadouts = list(/datum/npc_loadout/kit/goblin_bow)
	ai_controller = /datum/ai_controller/human_npc/archer

/datum/npc_archetype/goblin/archer/moon
	stat_modifiers = list("perception" = -2, "intelligence" = 1)
	tactics = NPC_TACTICS_BASIC

/datum/npc_archetype/goblin/archer/hell
	stat_modifiers = list("perception" = -2, "intelligence" = -3, "constitution" = 2)

/datum/npc_archetype/goblin/slinger
	name = "Goblin Slinger"
	statpack = /datum/npc_statpack/marksman/t0
	skills = list(/datum/skill/combat/slings = SKILL_LEVEL_APPRENTICE)
	loadouts = list(/datum/npc_loadout/kit/goblin_sling)
	ai_controller = /datum/ai_controller/human_npc/archer

/datum/npc_archetype/goblin/slinger/moon
	stat_modifiers = list("perception" = -2, "intelligence" = 1)
	tactics = NPC_TACTICS_BASIC

/datum/npc_archetype/goblin/slinger/hell
	stat_modifiers = list("perception" = -2, "intelligence" = -3, "constitution" = 2)

/datum/npc_archetype/goblin/bomber
	name = "Goblin Pyromancer"
	job = "Goblin Pyromancer"
	loadouts = list(/datum/npc_loadout/kit/goblin_bombs)
	ai_controller = /datum/ai_controller/human_npc/bomber

/datum/npc_archetype/goblin/bomber/moon
	stat_modifiers = list("perception" = -2, "intelligence" = 1)
	tactics = NPC_TACTICS_BASIC

/datum/npc_archetype/goblin/bomber/hell
	stat_modifiers = list("perception" = -2, "intelligence" = -3, "constitution" = 2)

/datum/npc_archetype/goblin/bomber/lieutenant
	name = "Goblin Pyromancer Lieutenant"
	loadouts = list(/datum/npc_loadout/kit/goblin_bombs/lieutenant)
	ai_controller = /datum/ai_controller/human_npc/bomber/caster

/datum/npc_archetype/goblin/bomber/lieutenant/moon
	stat_modifiers = list("perception" = -2, "intelligence" = 1)
	tactics = NPC_TACTICS_BASIC

/datum/npc_archetype/goblin/bomber/lieutenant/hell
	stat_modifiers = list("perception" = -2, "intelligence" = -3, "constitution" = 2)

/datum/npc_archetype/goblin/brickomancer
	name = "Goblin Brickomancer"
	job = "Goblin Brickomancer"
	statpack = /datum/npc_statpack/caster/t1
	loadouts = list(/datum/npc_loadout/kit/goblin_brick)
	ai_controller = /datum/ai_controller/human_npc/caster

/datum/npc_archetype/goblin/brickomancer/moon
	stat_modifiers = list("perception" = -2, "intelligence" = 1)
	tactics = NPC_TACTICS_BASIC

/datum/npc_archetype/goblin/brickomancer/hell
	stat_modifiers = list("perception" = -2, "intelligence" = -3, "constitution" = 2)

/datum/npc_archetype/goblin/knifomancer
	name = "Goblin Knifomancer"
	job = "Goblin Knifomancer"
	statpack = /datum/npc_statpack/caster/t1
	loadouts = list(/datum/npc_loadout/kit/goblin_aetherknife)
	ai_controller = /datum/ai_controller/human_npc/caster

/datum/npc_archetype/goblin/knifomancer/moon
	stat_modifiers = list("perception" = -2, "intelligence" = 1)
	tactics = NPC_TACTICS_BASIC

/datum/npc_archetype/goblin/knifomancer/hell
	stat_modifiers = list("perception" = -2, "intelligence" = -3, "constitution" = 2)

/datum/npc_archetype/goblin/magos
	name = "Goblin Magos"
	job = "Goblin Magos"
	statpack = /datum/npc_statpack/caster/t1
	loadouts = list(/datum/npc_loadout/kit/goblin_bolt)
	ai_controller = /datum/ai_controller/human_npc/caster

/datum/npc_archetype/goblin/magos/moon
	stat_modifiers = list("perception" = -2, "intelligence" = 1)
	tactics = NPC_TACTICS_BASIC

/datum/npc_archetype/goblin/magos/hell
	stat_modifiers = list("perception" = -2, "intelligence" = -3, "constitution" = 2)

/datum/npc_archetype/goblin/siege //smarter + deadlier than NPCs in the wilds
	name = "Goblin Soldier" //we getting serious here
	loadouts = list(/datum/npc_loadout/kit/goblin_siege)
	statpack = /datum/npc_statpack/line/t1 //rougher fight
	stat_modifiers = list("perception" = -2) //lower per by a bit
	tactics = NPC_TACTICS_BASIC
	melee = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_APPRENTICE

/datum/npc_archetype/goblin/chief
	name = "Goblin Chief"
	job = "Goblin Chief"
	threat_point = THREAT_ELITE
	statpack = /datum/npc_statpack/goblin/chief
	stat_modifiers = null
	tactics = NPC_TACTICS_TRAINED
	armor_training = ARMOR_CLASS_HEAVY
	brawl = SKILL_LEVEL_EXPERT
	traits = list(
		TRAIT_BIGGUY,
		TRAIT_NOMOOD,
		TRAIT_NOHUNGER,
		TRAIT_LEECHIMMUNE,
		TRAIT_BREADY,
		TRAIT_NOPAIN,
		TRAIT_NOPAINSTUN,
		TRAIT_RAGE,
	)
	skills = list(
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/kit/goblin_chief,
		list(
			/datum/npc_loadout/weapon/goblin_chief/mace,
			/datum/npc_loadout/weapon/goblin_chief/greataxe,
			/datum/npc_loadout/weapon/goblin_chief/flail,
		),
	)

/datum/npc_statpack/goblin
	abstract_type = /datum/npc_statpack/goblin

/datum/npc_statpack/goblin/chief
	strength = 16
	speed = 10
	constitution = 16
	willpower = 12
	perception = 6
	intelligence = 8
	luck = 10

//** GEAR **//

/datum/npc_loadout/kit/goblin_spear
	armor = /obj/item/clothing/suit/roguetown/armor/leather/hide/goblin
	r_hand = /obj/item/rogueweapon/spear/stone

/datum/npc_loadout/kit/goblin_axe
	armor = /obj/item/clothing/suit/roguetown/armor/leather/hide/goblin
	r_hand = /obj/item/rogueweapon/stoneaxe

/datum/npc_loadout/kit/goblin_club
	armor = /obj/item/clothing/suit/roguetown/armor/leather/hide/goblin
	r_hand = /obj/item/rogueweapon/mace/woodclub
	head = list(
		/obj/item/clothing/head/roguetown/helmet/leather/goblin = 10,
		NPC_NOTHING = 90,
	)

/datum/npc_loadout/kit/goblin_armed
	armor = /obj/item/clothing/suit/roguetown/armor/leather/goblin
	head = list(
		/obj/item/clothing/head/roguetown/helmet/leather/goblin = 80,
		NPC_NOTHING = 20,
	)
	weapons = list(
		list(/obj/item/rogueweapon/sword/iron, /obj/item/rogueweapon/shield/wood, 30),
		list(/obj/item/rogueweapon/mace/spiked, /obj/item/rogueweapon/shield/wood, 30),
	)

/datum/npc_loadout/kit/goblin_knives
	armor = /obj/item/clothing/suit/roguetown/armor/leather/goblin
	traits = list(TRAIT_DUALWIELDER)
	r_hand = /obj/item/rogueweapon/huntingknife/stoneknife
	l_hand = /obj/item/rogueweapon/huntingknife/stoneknife
	head = list(
		/obj/item/clothing/head/roguetown/helmet/leather/goblin = 80,
		NPC_NOTHING = 20,
	)

/datum/npc_loadout/kit/goblin_siege
	//more often in plate
	armor = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/goblin = 40,
		/obj/item/clothing/suit/roguetown/armor/leather/goblin = 60,
	)
	head = list(
		/obj/item/clothing/head/roguetown/helmet/goblin = 85,
		/obj/item/clothing/head/roguetown/helmet/leather/goblin = 15,
	)
	//nastier weapons, more varity too
	weapons = list(
		list(/obj/item/rogueweapon/sword/iron, /obj/item/rogueweapon/shield/wood, 40),
		list(/obj/item/rogueweapon/spear),
		list(/obj/item/rogueweapon/mace/spiked, /obj/item/rogueweapon/shield/wood, 40),
		list(/obj/item/rogueweapon/stoneaxe/woodcut),
		list(/obj/item/rogueweapon/flail, /obj/item/rogueweapon/shield/wood, 100),
	)

/datum/npc_loadout/kit/goblin_heavy
	armor = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/goblin = 30,
		/obj/item/clothing/suit/roguetown/armor/leather/goblin = 70,
	)
	head = list(
		/obj/item/clothing/head/roguetown/helmet/goblin = 80,
		/obj/item/clothing/head/roguetown/helmet/leather/goblin = 20,
	)
	weapons = list(
		list(/obj/item/rogueweapon/sword/iron),
		list(/obj/item/rogueweapon/mace/spiked),
		list(/obj/item/rogueweapon/flail, /obj/item/rogueweapon/shield/wood, 100),
	)

/datum/npc_loadout/kit/goblin_bow
	armor = /obj/item/clothing/suit/roguetown/armor/leather/hide/goblin
	r_hand = /obj/item/rogueweapon/huntingknife/stoneknife
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow
	backl = /obj/item/quiver/stonearrows

/datum/npc_loadout/kit/goblin_sling
	armor = /obj/item/clothing/suit/roguetown/armor/leather/hide/goblin
	r_hand = /obj/item/rogueweapon/huntingknife/stoneknife
	wrists = /obj/item/gun/ballistic/revolver/grenadelauncher/sling
	neck = /obj/item/quiver/sling/stone

/datum/npc_loadout/kit/goblin_bombs
	armor = /obj/item/clothing/suit/roguetown/armor/leather/hide/goblin
	r_hand = /obj/item/rogueweapon/huntingknife/stoneknife
	neck = /obj/item/storage/belt/rogue/pouch/bombs
	belt = /obj/item/storage/belt/rogue/leather/rope
	beltl = /obj/item/storage/belt/rogue/pouch/bombs

/datum/npc_loadout/kit/goblin_bombs/lieutenant
	spells = list(/datum/action/cooldown/spell/projectile/spitfire)

/datum/npc_loadout/kit/goblin_brick
	skills = list(/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN)
	armor = /obj/item/clothing/suit/roguetown/armor/leather/hide/goblin
	spells = list(/datum/action/cooldown/spell/magicians_brick = 2)

/datum/npc_loadout/kit/goblin_bolt
	skills = list(/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN)
	armor = /obj/item/clothing/suit/roguetown/armor/leather/hide/goblin
	r_hand = /obj/item/rogueweapon/woodstaff/implement
	spells = list(/datum/action/cooldown/spell/projectile/greater_arcyne_bolt)

/datum/npc_loadout/kit/goblin_aetherknife
	skills = list(/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN)
	armor = /obj/item/clothing/suit/roguetown/armor/leather/hide/goblin
	spells = list(/datum/action/cooldown/spell/aetherknife)

/datum/npc_loadout/kit/goblin_chief
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/goblin/chief
	head = /obj/item/clothing/head/roguetown/helmet/goblin
	belt = /obj/item/storage/belt/rogue/leather
	beltl = /obj/item/flashlight/flare/torch/lantern/prelit
	beltr = /obj/item/rogueweapon/stoneaxe/handaxe
	backr = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/waterskin/water,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot,
		/obj/item/natural/whetstone,
	)

/datum/npc_loadout/weapon/goblin_chief
	abstract_type = /datum/npc_loadout/weapon/goblin_chief

/datum/npc_loadout/weapon/goblin_chief/mace
	r_hand = /obj/item/rogueweapon/mace/steel
	l_hand = /obj/item/rogueweapon/shield/heater

/datum/npc_loadout/weapon/goblin_chief/greataxe
	r_hand = /obj/item/rogueweapon/greataxe
	backl = /obj/item/rogueweapon/scabbard/gwstrap

/datum/npc_loadout/weapon/goblin_chief/flail
	r_hand = /obj/item/rogueweapon/flail
	l_hand = /obj/item/rogueweapon/shield/heater

//** HOBGOBLIN **//

/datum/npc_archetype/hobgoblin
	name = "Hoblin"
	job = "Hoblin"
	category = FACTION_ORCS
	faction_tag = "goblins"
	statpack = /datum/npc_statpack/heavy/t1
	// No additional speed penalty
	stat_modifiers = list("perception" = -2, "intelligence" = -3)
	tactics = NPC_TACTICS_NONE
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	loadouts = list(
		list(
			/datum/npc_loadout/kit/hoblin_leather = 50,
			/datum/npc_loadout/kit/hoblin_shield = 20,
			/datum/npc_loadout/kit/hoblin_daggers = 10,
			/datum/npc_loadout/kit/hoblin_knuckles = 10,
			/datum/npc_loadout/kit/hoblin_greatsword = 10,
		),
	)

/datum/npc_loadout/kit/hoblin_leather
	armor = /obj/item/clothing/suit/roguetown/armor/leather/hobgoblin
	head = list(
		/obj/item/clothing/head/roguetown/helmet/leather/hobgoblin = 35,
		/obj/item/clothing/head/roguetown/helmet/hobgoblin = 10,
		NPC_NOTHING = 55,
	)
	weapons = list(
		list(/obj/item/rogueweapon/spear),
		list(/obj/item/rogueweapon/stoneaxe/handaxe),
		list(/obj/item/rogueweapon/mace),
		list(/obj/item/rogueweapon/sword/short/messer/iron),
		list(/obj/item/rogueweapon/mace/warhammer),
	)

/datum/npc_loadout/kit/hoblin_shield
	head = list(
		/obj/item/clothing/head/roguetown/helmet/hobgoblin = 60,
		/obj/item/clothing/head/roguetown/helmet/leather/hobgoblin = 40,
	)
	armor = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/hobgoblin = 60,
		/obj/item/clothing/suit/roguetown/armor/leather/hobgoblin = 40,
	)
	weapons = list(
		list(/obj/item/rogueweapon/sword/short/iron, /obj/item/rogueweapon/shield/heater, 100),
		list(/obj/item/rogueweapon/spear, /obj/item/rogueweapon/shield/heater, 100),
	)

/datum/npc_loadout/kit/hoblin_daggers
	armor = /obj/item/clothing/suit/roguetown/armor/leather/hobgoblin
	r_hand = /obj/item/rogueweapon/huntingknife/idagger
	l_hand = /obj/item/rogueweapon/huntingknife/idagger

/datum/npc_loadout/kit/hoblin_knuckles
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/hobgoblin
	gloves = /obj/item/clothing/gloves/roguetown/knuckles/bronze

/datum/npc_loadout/kit/hoblin_greatsword
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/hobgoblin
	head = /obj/item/clothing/head/roguetown/helmet/hobgoblin
	r_hand = /obj/item/rogueweapon/greatsword/iron
