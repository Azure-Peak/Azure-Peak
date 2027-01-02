/datum/npc_archetype/outlaw
	abstract_type = /datum/npc_archetype/outlaw
	job = "Outlaw"
	category = FACTION_BANDITS
	threat_point = THREAT_ELITE
	brawl = SKILL_LEVEL_JOURNEYMAN
	traits = list(TRAIT_BADTRAINER)

/datum/npc_archetype/outlaw/duelist
	name = "Outlaw Duelist"
	body = /datum/npc_body/northern_commoner/outlaw/duelist
	statpack = /datum/npc_statpack/light/t4
	traits = list(TRAIT_BADTRAINER, TRAIT_LIGHT_STEP, TRAIT_DODGEEXPERT)
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/outlaw/duelist,
		/datum/npc_loadout/weapon/outlaw_duelist,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/ranger
	name = "Outlaw Ranger"
	body = /datum/npc_body/northern_commoner/outlaw/ranger
	statpack = /datum/npc_statpack/marksman/t4
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(
		/datum/skill/combat/bows = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/outlaw/ranger,
		/datum/npc_loadout/weapon/outlaw_ranger,
	)

/datum/npc_archetype/outlaw/tank
	name = "Outlaw Bulwark"
	body = /datum/npc_body/northern_commoner/outlaw/tank
	statpack = /datum/npc_statpack/racial_base
	stat_modifiers = list("strength" = 2, "willpower" = 2, "constitution" = 1)
	player_statpack = /datum/statpack/physical/trained
	armor_training = ARMOR_CLASS_HEAVY
	skills = list(
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/iron_chain/cuirass/outlaw_tank,
		/datum/npc_loadout/weapon/outlaw_tank,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/pugilist
	name = "Outlaw Pugilist"
	body = /datum/npc_body/northern_commoner/outlaw/pugilist
	statpack = /datum/npc_statpack/racial_base
	stat_modifiers = list("strength" = 2, "willpower" = 2, "constitution" = 1)
	player_statpack = /datum/statpack/physical/trained
	patron = list(
		/datum/patron/old_god,
		/datum/patron/divine/ravox,
		/datum/patron/inhumen/graggar,
		/datum/patron/inhumen/matthios,
	)
	athletics = SKILL_LEVEL_EXPERT
	survival = SKILL_LEVEL_JOURNEYMAN
	ai_controller = /datum/ai_controller/human_npc/melee/abilities
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT, TRAIT_CIVILIZEDBARBARIAN, TRAIT_NPC_PREFERS_UNARMED)
	skills = list(
		/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/magic/holy = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/kit/outlaw_pugilist,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/battlemaster
	abstract_type = /datum/npc_archetype/outlaw/battlemaster
	body = /datum/npc_body/northern_commoner/outlaw/battlemaster
	statpack = /datum/npc_statpack/racial_base
	stat_modifiers = list("strength" = 2, "willpower" = 1, "constitution" = 2)
	player_statpack = /datum/statpack/physical/trained
	armor_training = ARMOR_CLASS_MEDIUM
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/outlaw/battlemaster/mixed
	name = "Outlaw Battlemaster"
	variants = list(
		/datum/npc_archetype/outlaw/battlemaster/sword = 1,
		/datum/npc_archetype/outlaw/battlemaster/mace = 1,
		/datum/npc_archetype/outlaw/battlemaster/spear = 1,
	)

/datum/npc_archetype/outlaw/battlemaster/sword
	name = "Outlaw Battlemaster (Sword)"
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/outlaw_battlemaster,
		/datum/npc_loadout/weapon/outlaw_battlemaster/sword,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/battlemaster/mace
	name = "Outlaw Battlemaster (Mace)"
	skills = list(
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/outlaw_battlemaster,
		/datum/npc_loadout/weapon/outlaw_battlemaster/mace,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/battlemaster/spear
	name = "Outlaw Battlemaster (Spear)"
	skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/outlaw_battlemaster,
		/datum/npc_loadout/weapon/outlaw_battlemaster/spear,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/thespian
	abstract_type = /datum/npc_archetype/outlaw/thespian
	job = "Thespian-Errant"
	body = /datum/npc_body/northern_commoner/outlaw/thespian
	statpack = /datum/npc_statpack/racial_base
	stat_modifiers = list("strength" = 1, "willpower" = 3, "constitution" = 2, "speed" = -2)
	player_statpack = /datum/statpack/physical/trained
	melee = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	traits = list(TRAIT_BADTRAINER, TRAIT_STEELHEARTED, TRAIT_BLOOD_RESISTANCE)

/datum/npc_archetype/outlaw/thespian/mixed
	name = "Thespian-Errant"
	variants = list(
		/datum/npc_archetype/outlaw/thespian/thespian = 1,
		/datum/npc_archetype/outlaw/thespian/gladiator = 1,
		/datum/npc_archetype/outlaw/thespian/shieldbearer = 1,
		/datum/npc_archetype/outlaw/thespian/bulwark = 1,
	)

/datum/npc_archetype/outlaw/thespian/thespian
	name = "Thespian-Errant (Thespian)"
	statpack = /datum/npc_statpack/light/t4
	stat_modifiers = null
	player_statpack = null
	traits = list(TRAIT_BADTRAINER, TRAIT_STEELHEARTED, TRAIT_BLOOD_RESISTANCE, TRAIT_DODGEEXPERT)
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	loadouts = list(
		/datum/npc_loadout/armor/thespian/thespian,
		/datum/npc_loadout/weapon/thespian/thespian,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/thespian/gladiator
	name = "Thespian-Errant (Gladiator)"
	traits = list(TRAIT_BADTRAINER, TRAIT_STEELHEARTED, TRAIT_BLOOD_RESISTANCE, TRAIT_NOPAINSTUN)
	skills = list(
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/thespian/gladiator,
		/datum/npc_loadout/weapon/thespian/gladiator,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/thespian/shieldbearer
	name = "Thespian-Errant (Shieldbearer)"
	armor_training = ARMOR_CLASS_MEDIUM
	skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/thespian/shieldbearer,
		/datum/npc_loadout/weapon/thespian/shieldbearer,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/thespian/bulwark
	name = "Thespian-Errant (Bulwark)"
	armor_training = ARMOR_CLASS_HEAVY
	skills = list(
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/thespian/bulwark,
		/datum/npc_loadout/weapon/thespian/bulwark,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/paladin
	abstract_type = /datum/npc_archetype/outlaw/paladin
	job = "Fallen Paladin"
	body = /datum/npc_body/northern_commoner/outlaw/paladin
	statpack = /datum/npc_statpack/racial_base
	stat_modifiers = list("strength" = 2, "constitution" = 2, "willpower" = 1)
	player_statpack = /datum/statpack/physical/trained
	armor_training = ARMOR_CLASS_MEDIUM
	melee = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
		/datum/skill/magic/holy = SKILL_LEVEL_EXPERT,
	)

/datum/npc_archetype/outlaw/paladin/mixed
	name = "Fallen Paladin"
	variants = list(
		/datum/npc_archetype/outlaw/paladin/ravox = 1,
		/datum/npc_archetype/outlaw/paladin/astrata = 1,
		/datum/npc_archetype/outlaw/paladin/malum = 1,
		/datum/npc_archetype/outlaw/paladin/zizo = 1,
		/datum/npc_archetype/outlaw/paladin/graggar = 1,
	)

/datum/npc_archetype/outlaw/paladin/ravox
	name = "Fallen Paladin (Ravox)"
	patron = /datum/patron/divine/ravox
	loadouts = list(
		/datum/npc_loadout/armor/paladin,
		/datum/npc_loadout/weapon/paladin,
		/datum/npc_loadout/kit/paladin/ravox,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/paladin/ravox/infamous
	threat_point = THREAT_APEX
	stat_modifiers = list("strength" = 2, "constitution" = 2, "willpower" = 2)
	custom_fit_kit = TRUE
	armor_training = ARMOR_CLASS_HEAVY
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
		/datum/skill/magic/holy = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/paladin/infamous,
		/datum/npc_loadout/weapon/paladin/infamous,
		/datum/npc_loadout/kit/paladin/ravox,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/paladin/astrata
	name = "Fallen Paladin (Astrata)"
	patron = /datum/patron/divine/astrata
	loadouts = list(
		/datum/npc_loadout/armor/paladin,
		/datum/npc_loadout/weapon/paladin,
		/datum/npc_loadout/kit/paladin/astrata,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/paladin/malum
	name = "Fallen Paladin (Malum)"
	patron = /datum/patron/divine/malum
	loadouts = list(
		/datum/npc_loadout/armor/paladin,
		/datum/npc_loadout/weapon/paladin,
		/datum/npc_loadout/kit/paladin/malum,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/paladin/zizo
	name = "Fallen Paladin (Zizo)"
	patron = /datum/patron/inhumen/zizo
	loadouts = list(
		/datum/npc_loadout/armor/paladin,
		/datum/npc_loadout/weapon/paladin,
		/datum/npc_loadout/kit/paladin/inhumen,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_archetype/outlaw/paladin/graggar
	name = "Fallen Paladin (Graggar)"
	patron = /datum/patron/inhumen/graggar
	loadouts = list(
		/datum/npc_loadout/armor/paladin,
		/datum/npc_loadout/weapon/paladin,
		/datum/npc_loadout/kit/paladin/inhumen,
		/datum/npc_loadout/kit/outlaw_satchel,
	)

/datum/npc_body/northern_commoner/outlaw
	abstract_type = /datum/npc_body/northern_commoner/outlaw
	voicepack_chance = 100

/datum/npc_body/northern_commoner/outlaw/duelist
	voice = /datum/npc_voice/bandit/duelist
	voicepacks = list(list(/datum/voicepack/male/evil, /datum/voicepack/female/haughty))

/datum/npc_body/northern_commoner/outlaw/duelist/naledi
	voice = /datum/npc_voice/bandit/duelist/naledi
	languages = list(/datum/language/celestial)
	species_pool = NPC_NALEDI_SPECIES
	excluded_species = list(/datum/species/demihuman)

/datum/npc_body/northern_commoner/outlaw/pugilist/naledi
	voice = /datum/npc_voice/bandit/naledi
	languages = list(/datum/language/celestial)
	species_pool = NPC_NALEDI_SPECIES
	excluded_species = list(/datum/species/demihuman)

/datum/npc_body/northern_commoner/outlaw/duelist/ranesheni
	voice = /datum/npc_voice/bandit/duelist/ranesheni
	languages = list(/datum/language/raneshi)
	species_pool = NPC_RANESHENI_SPECIES

/datum/npc_body/northern_commoner/outlaw/battlemaster/ranesheni
	voice = /datum/npc_voice/bandit/ranesheni
	languages = list(/datum/language/raneshi)
	species_pool = NPC_RANESHENI_SPECIES

/datum/npc_body/northern_commoner/outlaw/duelist/etruscan
	voice = /datum/npc_voice/bandit/duelist/etruscan
	languages = list(/datum/language/etruscan)

/datum/npc_body/northern_commoner/outlaw/duelist/otavan
	voice = /datum/npc_voice/bandit/duelist/otavan
	languages = list(/datum/language/otavan)
	excluded_species = list(RACES_SMALL /datum/species/goblinp)

/datum/npc_body/northern_commoner/outlaw/duelist/aavnic
	voice = /datum/npc_voice/bandit/duelist/aavnic
	languages = list(/datum/language/aavnic)

/datum/npc_body/northern_commoner/outlaw/ranger
	voice = /datum/npc_voice/bandit/ranger
	voicepacks = list(list(/datum/voicepack/male/evil, /datum/voicepack/female/haughty))

/datum/npc_body/northern_commoner/outlaw/ranger/etruscan
	voice = /datum/npc_voice/bandit/ranger/etruscan
	languages = list(/datum/language/etruscan)

/datum/npc_body/northern_commoner/outlaw/ranger/aavnic
	voice = /datum/npc_voice/bandit/ranger/aavnic
	languages = list(/datum/language/aavnic)

/datum/npc_body/northern_commoner/outlaw/tank
	voice = /datum/npc_voice/bandit/tank
	voicepacks = list(list(/datum/voicepack/male/knight, /datum/voicepack/female/warrior))

/datum/npc_body/northern_commoner/outlaw/tank/kazengunese
	voice = /datum/npc_voice/bandit/tank/kazengunese
	languages = list(/datum/language/kazengunese)

/datum/npc_body/northern_commoner/outlaw/pugilist
	voice = /datum/npc_voice/bandit
	voicepacks = list(list(/datum/voicepack/male/warrior, /datum/voicepack/female/warrior))

/datum/npc_body/northern_commoner/outlaw/battlemaster
	voice = /datum/npc_voice/bandit
	voicepacks = list(list(/datum/voicepack/male/warrior, /datum/voicepack/female/warrior))

/datum/npc_body/northern_commoner/outlaw/battlemaster/aavnic
	voice = /datum/npc_voice/bandit/aavnic
	languages = list(/datum/language/aavnic)

/datum/npc_body/northern_commoner/outlaw/battlemaster/grenzelhoftian
	voice = /datum/npc_voice/bandit/grenzelhoftian
	languages = list(/datum/language/grenzelhoftian)

/datum/npc_body/northern_commoner/outlaw/thespian
	voice = /datum/npc_voice/bandit
	voicepacks = list(list(/datum/voicepack/male/warrior, /datum/voicepack/female/warrior))

/datum/npc_body/northern_commoner/outlaw/paladin
	voice = /datum/npc_voice/bandit
	voicepacks = list(list(/datum/voicepack/male/knight, /datum/voicepack/female/warrior))

/datum/npc_loadout/armor/light/outlaw
	abstract_type = /datum/npc_loadout/armor/light/outlaw
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	gloves = /obj/item/clothing/gloves/roguetown/leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/outlaw/duelist
	head = /obj/item/clothing/head/roguetown/helmet/sallet/visored/iron
	neck = /obj/item/clothing/neck/roguetown/bevor/iron

/datum/npc_loadout/armor/light/outlaw/ranger
	head = /obj/item/clothing/head/roguetown/helmet/kettle/iron
	neck = /obj/item/clothing/neck/roguetown/gorget
	mask = /obj/item/clothing/mask/rogue/facemask/steel
	cloak = /obj/item/clothing/cloak/raincloak/green

/datum/npc_loadout/armor/heavy/iron_chain/cuirass/outlaw_tank
	neck = /obj/item/clothing/neck/roguetown/bevor/iron
	gloves = /obj/item/clothing/gloves/roguetown/chain/iron

/datum/npc_loadout/kit/outlaw_pugilist
	miracle_tier = CLERIC_T2
	head = /obj/item/clothing/head/roguetown/headband/monk
	neck = /obj/item/clothing/neck/roguetown/coif/padded
	armor = /obj/item/clothing/suit/roguetown/armor/leather/studded/cuirbouilli
	shirt = /obj/item/clothing/suit/roguetown/shirt/robe/monk
	wrists = /obj/item/clothing/wrists/roguetown/bracers/cloth/monk
	gloves = /obj/item/clothing/gloves/roguetown/bandages/weighted
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/footwraps/padded
	belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
	beltl = NPC_PATRON_AMULET
	beltr = /obj/item/flashlight/flare/torch/lantern/prelit

/datum/npc_loadout/kit/outlaw_satchel
	backl = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/waterskin/water,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot,
		/obj/item/natural/whetstone,
	)

/datum/npc_loadout/weapon/outlaw_duelist
	beltr = /obj/item/rogueweapon/scabbard/sword
	beltl = /obj/item/flashlight/flare/torch/lantern/prelit
	backpack_contents = list(/obj/item/rogueweapon/huntingknife/idagger/steel/parrying)
	weapons = list(
		list(/obj/item/rogueweapon/sword/rapier, /obj/item/rogueweapon/shield/buckler),
		list(/obj/item/rogueweapon/sword/sabre, /obj/item/rogueweapon/shield/buckler),
	)

// Bow, quiver, scabbard and lamptern fill every hip and back slot, so the waterskin rides in the cloak.
/datum/npc_loadout/weapon/outlaw_ranger
	beltr = /obj/item/rogueweapon/scabbard/sword
	beltl = /obj/item/flashlight/flare/torch/lantern/prelit
	r_hand = /obj/item/rogueweapon/sword/rapier
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow
	backl = /obj/item/quiver/arrows
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/waterskin/water,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot,
		/obj/item/natural/whetstone,
	)

/datum/npc_loadout/weapon/outlaw_tank
	beltl = /obj/item/rogueweapon/mace/warhammer/steel
	beltr = /obj/item/flashlight/flare/torch/lantern/prelit
	r_hand = /obj/item/rogueweapon/mace/steel
	l_hand = /obj/item/rogueweapon/shield/tower

/datum/npc_loadout/armor/outlaw_battlemaster
	head = list(
		/obj/item/clothing/head/roguetown/helmet/sallet/iron = 1,
		/obj/item/clothing/head/roguetown/helmet/kettle/iron = 1,
		/obj/item/clothing/head/roguetown/helmet/bascinet/iron = 1,
	)
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	armor = list(
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron = 50,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron = 50,
	)
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/chainlegs/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	gloves = /obj/item/clothing/gloves/roguetown/chain/iron
	cloak = /obj/item/clothing/cloak/raincloak/furcloak/brown
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/weapon/outlaw_battlemaster
	abstract_type = /datum/npc_loadout/weapon/outlaw_battlemaster
	beltr = /obj/item/flashlight/flare/torch/lantern/prelit

/datum/npc_loadout/weapon/outlaw_battlemaster/sword
	beltl = /obj/item/rogueweapon/sword/short
	weapons = list(
		list(/obj/item/rogueweapon/sword, /obj/item/rogueweapon/shield/heater),
		list(/obj/item/rogueweapon/sword/long),
	)

/datum/npc_loadout/weapon/outlaw_battlemaster/mace
	beltl = /obj/item/rogueweapon/mace/warhammer/steel
	weapons = list(
		list(/obj/item/rogueweapon/mace/steel, /obj/item/rogueweapon/shield/heater),
		list(/obj/item/rogueweapon/mace/goden/steel),
	)

/datum/npc_loadout/weapon/outlaw_battlemaster/spear
	beltl = /obj/item/rogueweapon/sword/short
	weapons = list(
		list(/obj/item/rogueweapon/spear/billhook),
		list(/obj/item/rogueweapon/spear/partizan),
	)

/datum/npc_loadout/armor/thespian
	abstract_type = /datum/npc_loadout/armor/thespian
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/bronze
	beltl = /obj/item/net
	beltr = /obj/item/quiver/javelin/bronze
	backpack_contents = list(/obj/item/flashlight/flare/torch/lantern)

/datum/npc_loadout/armor/thespian/thespian
	head = /obj/item/clothing/head/roguetown/headband/red
	mask = /obj/item/clothing/mask/rogue/facemask/bronze
	neck = /obj/item/clothing/neck/roguetown/coif
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	armor = /obj/item/clothing/suit/roguetown/armor/plate/bronze/light
	wrists = /obj/item/clothing/wrists/roguetown/bracers/bronze
	pants = /obj/item/clothing/under/roguetown/skirt/red
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/thespian/gladiator
	head = /obj/item/clothing/head/roguetown/helmet/bronzegladiator
	shirt = /obj/item/clothing/suit/roguetown/armor/manual/resting/body/gladiator
	armor = /obj/item/clothing/suit/roguetown/armor/manual/resting/chest/gladiator
	wrists = /obj/item/clothing/wrists/roguetown/bracers/cloth/gladiator
	pants = /obj/item/clothing/under/roguetown/loincloth/brown
	belt = /obj/item/storage/belt/rogue/leather/battleskirt/breechcloth/red

/datum/npc_loadout/armor/thespian/shieldbearer
	head = /obj/item/clothing/head/roguetown/helmet/heavy/bronze
	neck = /obj/item/clothing/neck/roguetown/gorget/bronze
	armor = /obj/item/clothing/suit/roguetown/armor/plate/bronze
	wrists = /obj/item/clothing/wrists/roguetown/bracers/bronze
	cloak = /obj/item/clothing/cloak/cape/red
	pants = /obj/item/clothing/under/roguetown/skirt/red
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/thespian/bulwark
	head = /obj/item/clothing/head/roguetown/helmet/bronze
	neck = /obj/item/clothing/neck/roguetown/bevor/bronze
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/bronze/alt
	wrists = /obj/item/clothing/wrists/roguetown/bracers/bronze
	cloak = /obj/item/clothing/cloak/cape/red
	pants = /obj/item/clothing/under/roguetown/loincloth/brown
	belt = /obj/item/storage/belt/rogue/leather/battleskirt/breechcloth/red

/datum/npc_loadout/weapon/thespian
	abstract_type = /datum/npc_loadout/weapon/thespian

/datum/npc_loadout/weapon/thespian/thespian
	traits = list(TRAIT_DUALWIELDER)
	weapons = list(
		list(/obj/item/rogueweapon/sword/short/gladius, /obj/item/rogueweapon/sword/short/gladius),
		list(/obj/item/rogueweapon/sword/short/messer/bronze, /obj/item/rogueweapon/sword/short/messer/bronze),
		list(/obj/item/rogueweapon/sword/sabre/bronzekhopesh, /obj/item/rogueweapon/sword/sabre/bronzekhopesh),
		list(/obj/item/rogueweapon/sword/long/broadsword/bronze),
	)

/datum/npc_loadout/weapon/thespian/gladiator
	weapons = list(
		list(/obj/item/rogueweapon/greataxe/bronze),
		list(/obj/item/rogueweapon/spear/trident),
		list(/obj/item/rogueweapon/sword/long/broadsword/bronze),
	)

/datum/npc_loadout/weapon/thespian/shieldbearer
	weapons = list(
		list(/obj/item/rogueweapon/spear/bronze/winged, /obj/item/rogueweapon/shield/bronze/great),
		list(/obj/item/rogueweapon/sword/long/greatkhopesh, /obj/item/rogueweapon/shield/bronze/great),
		list(/obj/item/rogueweapon/spear/bronze, /obj/item/rogueweapon/shield/bronze),
		list(/obj/item/rogueweapon/sword/short/gladius, /obj/item/rogueweapon/shield/bronze),
		list(/obj/item/rogueweapon/sword/sabre/bronzekhopesh, /obj/item/rogueweapon/shield/bronze),
		list(/obj/item/rogueweapon/sword/falchion/militia/bronze, /obj/item/rogueweapon/shield/bronze),
	)

/datum/npc_loadout/weapon/thespian/bulwark
	weapons = list(
		list(/obj/item/rogueweapon/mace/warhammer/bronze, /obj/item/rogueweapon/shield/bronze/great),
		list(/obj/item/rogueweapon/flail/bronze, /obj/item/rogueweapon/shield/bronze/great),
		list(/obj/item/rogueweapon/sword/long/greatkhopesh, /obj/item/rogueweapon/shield/bronze/great),
		list(/obj/item/rogueweapon/stoneaxe/woodcut/bronze, /obj/item/rogueweapon/shield/bronze),
	)

/datum/npc_loadout/armor/paladin
	head = list(
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/iron = 1,
		/obj/item/clothing/head/roguetown/helmet/heavy/guard/iron = 1,
		/obj/item/clothing/head/roguetown/helmet/heavy/bucket/iron = 1,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/iron = 1,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/iron = 1,
		/obj/item/clothing/head/roguetown/helmet/sallet/visored/iron = 1,
	)
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	armor = list(
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron = 50,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron = 50,
	)
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/chainlegs/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	gloves = /obj/item/clothing/gloves/roguetown/chain/iron
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/paladin/infamous
	head = list(
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface = 1,
		/obj/item/clothing/head/roguetown/helmet/heavy/guard = 1,
		/obj/item/clothing/head/roguetown/helmet/heavy/bucket = 1,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight = 1,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet = 1,
		/obj/item/clothing/head/roguetown/helmet/sallet/visored = 1,
	)
	neck = /obj/item/clothing/neck/roguetown/bevor
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/platelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor

/datum/npc_loadout/weapon/paladin
	beltr = /obj/item/flashlight/flare/torch/lantern/prelit
	backr = /obj/item/rogueweapon/shield/heater
	weapons = list(
		list(/obj/item/rogueweapon/sword/long/iron, /obj/item/rogueweapon/shield/iron),
		list(/obj/item/rogueweapon/sword/short/messer/iron, /obj/item/rogueweapon/shield/iron),
		list(/obj/item/rogueweapon/sword/sabre/iron, /obj/item/rogueweapon/shield/iron),
		list(/obj/item/rogueweapon/sword/short/iron, /obj/item/rogueweapon/shield/iron),
	)

/datum/npc_loadout/weapon/paladin/infamous
	weapons = list(
		list(/obj/item/rogueweapon/sword/long, /obj/item/rogueweapon/shield/tower/metal),
		list(/obj/item/rogueweapon/mace/steel, /obj/item/rogueweapon/shield/tower/metal),
		list(/obj/item/rogueweapon/flail/sflail, /obj/item/rogueweapon/shield/tower/metal),
	)

/datum/npc_loadout/weapon/paladin/apply_weapons(datum/outfit/npc/outfit)
	..()
	outfit.beltl = outfit.r_hand

/datum/npc_loadout/kit/paladin
	abstract_type = /datum/npc_loadout/kit/paladin
	miracle_tier = CLERIC_T2
	id = NPC_PATRON_AMULET

/datum/npc_loadout/kit/paladin/ravox
	cloak = /obj/item/clothing/cloak/templar/ravoxcleric

/datum/npc_loadout/kit/paladin/astrata
	cloak = /obj/item/clothing/cloak/templar/astratancleric

/datum/npc_loadout/kit/paladin/malum
	cloak = /obj/item/clothing/cloak/tabard/devotee/malum

/datum/npc_loadout/kit/paladin/inhumen
	cloak = /obj/item/clothing/cloak/tabard/blkknight
