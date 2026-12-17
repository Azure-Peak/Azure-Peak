/datum/npc_archetype/infamous/wretch
	abstract_type = /datum/npc_archetype/infamous/wretch
	category = FACTION_BANDITS
	faction_tag = "bandits"

/datum/npc_archetype/infamous/wretch/outlaw
	name = "Outlaw"
	job = "Outlaw"
	body = /datum/npc_body/northern_commoner/outlaw/duelist
	stat_modifiers = list("speed" = 3, "willpower" = 2, "perception" = 1)
	player_statpack = /datum/statpack/agile/deft
	armor_training = ARMOR_CLASS_MEDIUM
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT)
	skills = list(
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/wretch_outlaw,
		list(
			/datum/npc_loadout/weapon/wretch_outlaw/rapier = 1,
			/datum/npc_loadout/weapon/wretch_outlaw/whip = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/free_blade
	name = "Free Blade"
	job = "Free Blade"
	body = /datum/npc_body/northern_commoner/outlaw/duelist
	patron = /datum/patron/inhumen/matthios
	stat_modifiers = list("intelligence" = 3, "strength" = 2, "willpower" = 2, "perception" = 1, "constitution" = 1)
	player_statpack = /datum/statpack/mental/aware
	armor_training = ARMOR_CLASS_MEDIUM
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER, TRAIT_FREEBLADE, TRAIT_FREEBLADEDEXTERITY)
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/wretch_free_blade,
		list(
			/datum/npc_loadout/weapon/wretch_free_blade/emancipator = 1,
			/datum/npc_loadout/weapon/wretch_free_blade/rapier = 1,
			/datum/npc_loadout/weapon/wretch_free_blade/sabre = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/deserter
	name = "Deserter"
	job = "Deserter"
	body = /datum/npc_body/northern_commoner/outlaw/battlemaster
	stat_modifiers = list("strength" = 2, "willpower" = 2, "intelligence" = 1, "constitution" = 1, "perception" = 1)
	armor_training = ARMOR_CLASS_MEDIUM
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER, TRAIT_BOGWALKER)
	skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/wretch_deserter,
		/datum/npc_loadout/weapon/wretch_deserter,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/wretch/disgraced_knight
	name = "Disgraced Knight"
	job = "Disgraced Knight"
	body = /datum/npc_body/northern_commoner/outlaw/tank
	stat_modifiers = list("willpower" = 3, "constitution" = 2, "strength" = 2, "perception" = 2)
	armor_training = ARMOR_CLASS_HEAVY
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_EXPERT
	athletics = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER, TRAIT_BOGWALKER)
	skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/wretch_disgraced_knight,
		/datum/npc_loadout/weapon/wretch_disgraced_knight,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/berserker
	name = "Berserker"
	job = "Berserker"
	body = /datum/npc_body/northern_commoner/outlaw/pugilist
	stat_modifiers = list("strength" = 3, "constitution" = 2, "willpower" = 1, "speed" = 1, "intelligence" = -2)
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_EXPERT
	athletics = SKILL_LEVEL_EXPERT
	ai_controller = /datum/ai_controller/human_npc/melee/abilities
	traits = list(TRAIT_BADTRAINER, TRAIT_STRONGBITE, TRAIT_IGNOREDAMAGESLOWDOWN, TRAIT_NOPAINSTUN, TRAIT_BLOOD_RESISTANCE, TRAIT_RAGE)
	skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		list(
			/datum/npc_loadout/armor/light/wretch_berserker = 1,
			/datum/npc_loadout/armor/light/wretch_berserker/bare_skin = 1,
		),
		list(
			/datum/npc_loadout/weapon/wretch_berserker/greatsword = 1,
			/datum/npc_loadout/weapon/wretch_berserker/battle_axe = 1,
			/datum/npc_loadout/weapon/wretch_berserker/grand_mace = 1,
			/datum/npc_loadout/weapon/wretch_berserker/falx = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/wretch/mistwalker
	abstract_type = /datum/npc_archetype/infamous/wretch/mistwalker
	name = "Mistwalker"
	job = "Mistwalker"
	body = /datum/npc_body/northern_commoner/outlaw/ruma
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_EXPERT
	athletics = SKILL_LEVEL_EXPERT
	ai_controller = /datum/ai_controller/human_npc/melee/abilities
	traits = list(TRAIT_BADTRAINER, TRAIT_NOPAINSTUN, TRAIT_BLOOD_RESISTANCE, TRAIT_JOURNEYS_END)
	skills = list(
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
	)

/datum/npc_archetype/infamous/wretch/mistwalker/mixed
	variants = list(
		/datum/npc_archetype/infamous/wretch/mistwalker/greatblade = 2,
		/datum/npc_archetype/infamous/wretch/mistwalker/kanabo = 1,
		/datum/npc_archetype/infamous/wretch/mistwalker/naginata = 1,
		/datum/npc_archetype/infamous/wretch/mistwalker/hwando = 1,
		/datum/npc_archetype/infamous/wretch/mistwalker/kodachi = 1,
	)

/datum/npc_archetype/infamous/wretch/mistwalker/greatblade
	stat_modifiers = list("constitution" = 3, "strength" = 2, "intelligence" = 2, "willpower" = 1)
	loadouts = list(
		list(
			/datum/npc_loadout/armor/light/wretch_mistwalker = 1,
			/datum/npc_loadout/armor/light/wretch_mistwalker/inks = 1,
		),
		list(
			/datum/npc_loadout/weapon/wretch_mistwalker/ssangsudo = 1,
			/datum/npc_loadout/weapon/wretch_mistwalker/nodachi = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/mistwalker/kanabo
	stat_modifiers = list("strength" = 3, "constitution" = 3, "willpower" = 1)
	loadouts = list(
		list(
			/datum/npc_loadout/armor/light/wretch_mistwalker = 1,
			/datum/npc_loadout/armor/light/wretch_mistwalker/inks = 1,
		),
		/datum/npc_loadout/weapon/wretch_mistwalker/kanabo,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/mistwalker/naginata
	stat_modifiers = list("strength" = 2, "perception" = 2, "intelligence" = 2, "constitution" = 1, "willpower" = 1)
	loadouts = list(
		list(
			/datum/npc_loadout/armor/light/wretch_mistwalker = 1,
			/datum/npc_loadout/armor/light/wretch_mistwalker/inks = 1,
		),
		/datum/npc_loadout/weapon/wretch_mistwalker/naginata,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/mistwalker/hwando
	stat_modifiers = list("strength" = 2, "intelligence" = 2, "constitution" = 1, "willpower" = 1, "speed" = 1)
	loadouts = list(
		list(
			/datum/npc_loadout/armor/light/wretch_mistwalker = 1,
			/datum/npc_loadout/armor/light/wretch_mistwalker/inks = 1,
		),
		/datum/npc_loadout/weapon/wretch_mistwalker/hwando,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/mistwalker/kodachi
	stat_modifiers = list("strength" = 2, "speed" = 2, "constitution" = 1, "willpower" = 1)
	loadouts = list(
		list(
			/datum/npc_loadout/armor/light/wretch_mistwalker = 1,
			/datum/npc_loadout/armor/light/wretch_mistwalker/inks = 1,
		),
		/datum/npc_loadout/weapon/wretch_mistwalker/kodachi,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/poacher
	name = "Poacher"
	job = "Poacher"
	body = /datum/npc_body/northern_commoner/outlaw/ranger
	stat_modifiers = list("perception" = 3, "speed" = 2, "willpower" = 2, "constitution" = 1)
	player_statpack = /datum/statpack/mental/aware
	brawl = SKILL_LEVEL_APPRENTICE
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_EXPERT
	ai_controller = /datum/ai_controller/human_npc/archer
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT, TRAIT_AZURENATIVE)
	skills = list(
		/datum/skill/combat/bows = SKILL_LEVEL_MASTER,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/wretch_poacher,
		/datum/npc_loadout/weapon/wretch_poacher,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_loadout/armor/light/wretch_outlaw
	head = /obj/item/clothing/head/roguetown/helmet/kettle
	mask = /obj/item/clothing/mask/rogue/facemask/steel
	neck = /obj/item/clothing/neck/roguetown/bevor
	cloak = /obj/item/clothing/cloak/tabard/stabard/dungeon
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/tossbelt/blade/black/steel

/datum/npc_loadout/armor/medium/wretch_free_blade
	head = /obj/item/clothing/head/roguetown/helmet/sallet/visored/grinning
	neck = /obj/item/clothing/neck/roguetown/bevor
	id = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/grinning
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/lord/heavy
	gloves = /obj/item/clothing/gloves/roguetown/chain
	wrists = /obj/item/clothing/wrists/roguetown/bracers/jackchain/alloyed
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/plaquegold

/datum/npc_loadout/armor/medium/wretch_deserter
	head = list(
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull,
		/obj/item/clothing/head/roguetown/helmet/sallet/visored,
	)
	mask = /obj/item/clothing/head/roguetown/roguehood/bogman
	neck = /obj/item/clothing/neck/roguetown/bevor
	cloak = /obj/item/clothing/cloak/tabard/stabard/bog
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/chainlegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/heavy/wretch_disgraced_knight
	head = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/knight,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet,
		/obj/item/clothing/head/roguetown/helmet/heavy/bucket,
	)
	neck = /obj/item/clothing/neck/roguetown/bevor
	cloak = /obj/item/clothing/cloak/tabard/black
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/platelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/steel/tasset

/datum/npc_loadout/armor/light/wretch_berserker
	head = /obj/item/clothing/head/roguetown/helmet/heavy/volfplate/berserker
	neck = /obj/item/clothing/neck/roguetown/bevor
	cloak = /obj/item/clothing/cloak/raincloak/furcloak/brown
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/rope/upgraded/dark

/datum/npc_loadout/armor/light/wretch_berserker/bare_skin
	armor = /obj/item/clothing/suit/roguetown/armor/manual/resting/chest/berzerker
	shirt = /obj/item/clothing/suit/roguetown/armor/manual/resting/body/berzerker

/datum/npc_loadout/armor/light/wretch_mistwalker
	head = /obj/item/clothing/head/roguetown/mentorhat
	mask = /obj/item/clothing/mask/rogue/facemask/steel/kazengun/full
	neck = /obj/item/clothing/neck/roguetown/gorget/steel/kazengun
	armor = /obj/item/clothing/suit/roguetown/armor/basiceast/mentorsuit
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/black
	gloves = /obj/item/clothing/gloves/roguetown/plate/kote
	wrists = /obj/item/clothing/wrists/roguetown/bracers/black
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/armor/light/wretch_mistwalker/inks
	traits = list(TRAIT_HONORBOUND)
	neck = /obj/item/clothing/neck/roguetown/leather
	armor = /obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats/mistwalker
	shirt = /obj/item/clothing/suit/roguetown/armor/manual/meditation/chest/easttats/mistwalker
	gloves = /obj/item/clothing/gloves/roguetown/chain
	wrists = /obj/item/clothing/wrists/roguetown/bracers/jackchain
	shoes = /obj/item/clothing/shoes/roguetown/armor/rumaclan

/datum/npc_loadout/armor/light/wretch_poacher
	head = /obj/item/clothing/head/roguetown/helmet/kettle
	mask = /obj/item/clothing/mask/rogue/wildguard
	neck = /obj/item/clothing/neck/roguetown/bevor
	cloak = /obj/item/clothing/cloak/raincloak/furcloak/darkgreen
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/weapon/wretch_outlaw
	abstract_type = /datum/npc_loadout/weapon/wretch_outlaw
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/special

/datum/npc_loadout/weapon/wretch_outlaw/rapier
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/sword/rapier

/datum/npc_loadout/weapon/wretch_outlaw/whip
	skills = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/whip

/datum/npc_loadout/weapon/wretch_free_blade
	abstract_type = /datum/npc_loadout/weapon/wretch_free_blade
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying

/datum/npc_loadout/weapon/wretch_free_blade/emancipator
	r_hand = /obj/item/rogueweapon/sword/long/matthios
	bound_weapons = list(/obj/item/rogueweapon/sword/long/matthios)

/datum/npc_loadout/weapon/wretch_free_blade/rapier
	r_hand = /obj/item/rogueweapon/sword/rapier/vaquero
	bound_weapons = list(/obj/item/rogueweapon/sword/rapier/vaquero)

/datum/npc_loadout/weapon/wretch_free_blade/sabre
	r_hand = /obj/item/rogueweapon/sword/sabre

/datum/npc_loadout/weapon/wretch_deserter
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	beltl = /obj/item/rogueweapon/mace/cudgel
	weapons = list(
		list(/obj/item/rogueweapon/mace/warhammer/steel, /obj/item/rogueweapon/shield/heater),
		list(/obj/item/rogueweapon/sword/sabre, /obj/item/rogueweapon/shield/heater),
		list(/obj/item/rogueweapon/stoneaxe/woodcut/steel, /obj/item/rogueweapon/shield/heater),
		list(/obj/item/rogueweapon/spear/billhook),
		list(/obj/item/rogueweapon/greataxe/steel),
		list(/obj/item/rogueweapon/halberd),
	)

/datum/npc_loadout/weapon/wretch_disgraced_knight
	backr = /obj/item/rogueweapon/scabbard/gwstrap
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/special
	weapons = list(
		list(/obj/item/rogueweapon/estoc),
		list(/obj/item/rogueweapon/sword/long, /obj/item/rogueweapon/shield/tower/metal),
		list(/obj/item/rogueweapon/mace/steel, /obj/item/rogueweapon/shield/tower/metal),
		list(/obj/item/rogueweapon/flail/sflail, /obj/item/rogueweapon/shield/tower/metal),
		list(/obj/item/rogueweapon/greataxe/steel/knight),
		list(/obj/item/rogueweapon/eaglebeak),
		list(/obj/item/rogueweapon/mace/goden/steel),
	)

/datum/npc_loadout/weapon/wretch_berserker
	abstract_type = /datum/npc_loadout/weapon/wretch_berserker
	spells = list(/datum/action/cooldown/spell/rage)
	beltl = /obj/item/rogueweapon/huntingknife/combat

/datum/npc_loadout/weapon/wretch_berserker/greatsword
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/greatsword/paalloy

/datum/npc_loadout/weapon/wretch_berserker/battle_axe
	skills = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/stoneaxe/battle

/datum/npc_loadout/weapon/wretch_berserker/grand_mace
	skills = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT)
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/mace/goden/steel

/datum/npc_loadout/weapon/wretch_berserker/falx
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/sword/falx

/datum/npc_loadout/weapon/wretch_mistwalker
	abstract_type = /datum/npc_loadout/weapon/wretch_mistwalker
	spells = list(/datum/action/cooldown/spell/bloodlet)
	beltr = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun

/datum/npc_loadout/weapon/wretch_mistwalker/ssangsudo
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/sword/long/kriegmesser/ssangsudo

/datum/npc_loadout/weapon/wretch_mistwalker/nodachi
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	backr = /obj/item/rogueweapon/scabbard/gwstrap/nodachi
	r_hand = /obj/item/rogueweapon/greatsword/nodachi

/datum/npc_loadout/weapon/wretch_mistwalker/kanabo
	skills = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT)
	backr = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/mace/goden/steel/kanabo
	bound_weapons = list(/obj/item/rogueweapon/mace/goden/steel/kanabo)

/datum/npc_loadout/weapon/wretch_mistwalker/naginata
	skills = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)
	backr = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/spear/naginata

/datum/npc_loadout/weapon/wretch_mistwalker/hwando
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	l_hand = /obj/item/rogueweapon/sword/sabre/mulyeog
	r_hand = /obj/item/rogueweapon/scabbard/sword/kazengun

/datum/npc_loadout/weapon/wretch_mistwalker/kodachi
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	l_hand = /obj/item/rogueweapon/sword/short/kazengun
	r_hand = /obj/item/rogueweapon/scabbard/sword/kazengun/kodachi

/datum/npc_loadout/weapon/wretch_poacher
	backl = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow
	beltr = /obj/item/quiver/arrows
	r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel
	beltl = /obj/item/rogueweapon/scabbard/sheath
