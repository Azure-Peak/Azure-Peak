//** ARCHETYPES **//

/datum/npc_archetype/rogue_psydonite
	abstract_type = /datum/npc_archetype/rogue_psydonite
	job = "Rogue Psydonite"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_HIGH
	name_culture = /datum/name_culture/otava
	body = /datum/npc_body/northern_commoner/soldier/rogue_psydonite
	patron = /datum/patron/old_god
	carries_pouch = TRUE
	statpack = /datum/npc_statpack/line/t1
	armor_training = ARMOR_CLASS_MEDIUM
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/rogue_psydonite/disciple
	name = "Rogue Psydonite Disciple"
	brawl = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_CIVILIZEDBARBARIAN, TRAIT_NPC_PREFERS_UNARMED)
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_psydonite_disciple,
	)

/datum/npc_archetype/rogue_psydonite/confessor
	name = "Rogue Psydonite Confessor"
	statpack = /datum/npc_statpack/light/t2
	armor_training = ARMOR_CLASS_LIGHT
	traits = list(TRAIT_DODGEEXPERT)
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_psydonite_confessor,
		/datum/npc_loadout/weapon/rogue_psydonite_confessor,
	)

/datum/npc_archetype/rogue_psydonite/levy
	name = "Rogue Psydonite Devotee"
	threat_point = THREAT_MODERATE
	tactics = NPC_TACTICS_BASIC
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_psydonite_levy,
		/datum/npc_loadout/weapon/rogue_psydonite_levy,
	)

/datum/npc_archetype/rogue_psydonite/shieldman
	name = "Rogue Psydonite Templar"
	threat_point = THREAT_TOUGH
	statpack = /datum/npc_statpack/line/t2
	loadouts = list(
		/datum/npc_loadout/armor/medium/rogue_psydonite_shieldman,
		/datum/npc_loadout/weapon/rogue_psydonite_shield,
	)

/datum/npc_archetype/rogue_psydonite/crossbowman
	name = "Rogue Psydonite Chasseur"
	statpack = /datum/npc_statpack/marksman/t2
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/medium/rogue_psydonite_crossbowman,
		/datum/npc_loadout/weapon/rogue_psydonite_crossbow,
	)

/datum/npc_archetype/rogue_psydonite/psyaltrist
	name = "Rogue Psydonite Psyaltrist"
	threat_point = THREAT_HIGH + THREAT_CASTER_PREMIUM
	statpack = /datum/npc_statpack/light/t1
	armor_training = ARMOR_CLASS_LIGHT
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	traits = list(TRAIT_DODGEEXPERT)
	skills = list(/datum/skill/misc/music = SKILL_LEVEL_EXPERT)
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_psydonite_psyaltrist,
		/datum/npc_loadout/weapon/rogue_psydonite_psyaltrist,
	)

/datum/npc_archetype/rogue_psydonite/elite
	name = "Rogue Psydonite Adjudicator"
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/line/t3
	armor_training = ARMOR_CLASS_HEAVY
	custom_fit_kit = TRUE
	melee = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/rogue_psydonite_elite,
		/datum/npc_loadout/weapon/rogue_psydonite_elite,
	)

/datum/npc_archetype/rogue_psydonite/sojourner
	name = "Rogue Psydonite Sojourner"
	threat_point = THREAT_DANGEROUS + THREAT_CASTER_PREMIUM + THREAT_SPELLBLADE_PREMIUM
	name_culture = /datum/name_culture/naledi
	body = /datum/npc_body/northern_commoner/soldier/rogue_naledi
	statpack = /datum/npc_statpack/spellblade/t3
	armor_training = ARMOR_CLASS_LIGHT
	custom_fit_kit = TRUE
	magic = SKILL_LEVEL_EXPERT
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	traits = list(TRAIT_BADTRAINER, TRAIT_CIVILIZEDBARBARIAN)
	skills = list(
		/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/arcyne = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_psydonite_sojourner,
		/datum/npc_loadout/weapon/pontifex/katar,
	)

/datum/npc_archetype/infamous/inquisition
	abstract_type = /datum/npc_archetype/infamous/inquisition
	category = FACTION_BANDITS
	faction_tag = "bandits"
	name_culture = /datum/name_culture/otava
	patron = /datum/patron/old_god

/datum/npc_archetype/infamous/inquisition/inquisitor
	name = "Rogue Inquisitor"
	job = "Rogue Inquisitor"
	body = /datum/npc_body/northern_commoner/outlaw/duelist/otavan
	stat_modifiers = list("constitution" = 1, "perception" = 2, "intelligence" = 2, "willpower" = 2, "speed" = 2)
	player_statpack = /datum/statpack/agile/deft
	armor_training = ARMOR_CLASS_MEDIUM
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT)
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/rogue_inquisitor,
		/datum/npc_loadout/weapon/rogue_inquisitor,
		/datum/npc_loadout/kit/infamous_satchel/otavan,
	)

/datum/npc_archetype/infamous/inquisition/inquisitor/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("perception" = 1, "intelligence" = 1, "willpower" = 1, "speed" = 1)

/datum/npc_archetype/infamous/inquisition/ordinator
	name = "Rogue Ordinator"
	job = "Rogue Ordinator"
	body = /datum/npc_body/northern_commoner/outlaw/routier
	stat_modifiers = list("constitution" = 3, "willpower" = 3, "strength" = 3, "intelligence" = 1, "perception" = 1, "speed" = -3)
	armor_training = ARMOR_CLASS_HEAVY
	brawl = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_MASTER
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/rogue_ordinator,
		/datum/npc_loadout/weapon/rogue_ordinator,
		/datum/npc_loadout/kit/infamous_satchel/otavan,
	)

/datum/npc_archetype/infamous/inquisition/ordinator/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("constitution" = 2, "willpower" = 1, "strength" = 1, "speed" = -2)

//** BODY **//

/datum/npc_body/northern_commoner/soldier/rogue_psydonite
	voice = /datum/npc_voice/bandit/otavan
	languages = list(/datum/language/otavan)
	excluded_species = list(RACES_SMALL /datum/species/goblinp)

//** ARMOR **//

/datum/npc_loadout/armor/light/rogue_psydonite_levy
	head = /obj/item/clothing/head/roguetown/roguehood/psydon/black
	neck = /obj/item/clothing/neck/roguetown/leather
	cloak = /obj/item/clothing/cloak/tabard/psydontabard/black
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	gloves = /obj/item/clothing/gloves/roguetown/bandages
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan/generic
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather/rope
	id = /obj/item/clothing/neck/roguetown/psicross

/datum/npc_loadout/armor/light/rogue_psydonite_disciple
	scavenged_from = list(
		/obj/item/clothing/gloves/roguetown/knuckles/silver/psy/old = /obj/item/clothing/gloves/roguetown/knuckles/iron,
	)
	head = /obj/item/clothing/head/roguetown/roguehood/psydon
	neck = /obj/item/clothing/neck/roguetown/leather
	cloak = /obj/item/clothing/cloak/tabard/psydontabard/alt
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/inq
	gloves = /obj/item/clothing/gloves/roguetown/knuckles/silver/psy/old
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan
	shoes = /obj/item/clothing/shoes/roguetown/boots/psydonboots
	belt = /obj/item/storage/belt/rogue/leather/rope/upgraded/dark
	id = /obj/item/clothing/neck/roguetown/psicross

/datum/npc_loadout/armor/light/rogue_psydonite_confessor
	scavenged_from = list(
		/obj/item/clothing/mask/rogue/facemask/steel/confessor = /obj/item/clothing/mask/rogue/facemask,
	)
	head = /obj/item/clothing/head/roguetown/roguehood/psydon/confessor
	mask = /obj/item/clothing/mask/rogue/facemask/steel/confessor
	neck = /obj/item/clothing/neck/roguetown/gorget
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/confessor
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/otavan/psygloves
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan
	shoes = /obj/item/clothing/shoes/roguetown/boots/psydonboots
	belt = /obj/item/storage/belt/rogue/leather/black
	id = /obj/item/clothing/neck/roguetown/psicross

/datum/npc_loadout/armor/light/rogue_psydonite_psyaltrist
	head = /obj/item/clothing/head/roguetown/helmet/leather/chapeau
	neck = /obj/item/clothing/neck/roguetown/leather
	cloak = /obj/item/clothing/cloak/psyaltrist
	armor = /obj/item/clothing/suit/roguetown/armor/leather/studded/cuirbouilli
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/inq
	gloves = /obj/item/clothing/gloves/roguetown/otavan/psygloves
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan
	shoes = /obj/item/clothing/shoes/roguetown/boots/psydonboots
	belt = /obj/item/storage/belt/rogue/leather/black
	id = /obj/item/clothing/neck/roguetown/psicross

/datum/npc_loadout/armor/light/rogue_psydonite_sojourner
	head = /obj/item/clothing/head/roguetown/headband/naledi
	mask = /obj/item/clothing/mask/rogue/lordmask/naledi/sojourner
	neck = /obj/item/clothing/neck/roguetown/leather
	cloak = /obj/item/clothing/cloak/tabard/psydontabard/alt
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/pontifex
	gloves = /obj/item/clothing/gloves/roguetown/bandages/weighted
	wrists = /obj/item/clothing/wrists/roguetown/bracers/cloth/naledi
	pants = /obj/item/clothing/under/roguetown/trou/leather/pontifex
	shoes = /obj/item/clothing/shoes/roguetown/boots/psydonboots
	belt = /obj/item/storage/belt/rogue/leather/rope/upgraded/dark
	id = /obj/item/clothing/neck/roguetown/psicross/naledi

/datum/npc_loadout/armor/medium/rogue_psydonite_crossbowman
	head = /obj/item/clothing/head/roguetown/helmet/sallet/iron
	head_aesthetic = /obj/item/clothing/head/roguetown/headband/bloodied
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	cloak = /obj/item/clothing/cloak/tabard/psydontabard/alt
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/chain/iron
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan
	shoes = /obj/item/clothing/shoes/roguetown/boots/psydonboots
	belt = /obj/item/storage/belt/rogue/leather/black
	id = /obj/item/clothing/neck/roguetown/psicross

/datum/npc_loadout/armor/medium/rogue_psydonite_shieldman
	head = /obj/item/clothing/head/roguetown/helmet/heavy/bucket/iron
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	cloak = /obj/item/clothing/cloak/tabard/psydontabard
	armor = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/chain/iron
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/chainlegs/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/psydonboots
	belt = /obj/item/storage/belt/rogue/leather/black
	id = /obj/item/clothing/neck/roguetown/psicross

/datum/npc_loadout/armor/heavy/rogue_psydonite_elite
	head = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/ornate/barbute,
		/obj/item/clothing/head/roguetown/helmet/heavy/ornate/sallet,
		/obj/item/clothing/head/roguetown/helmet/heavy/ornate/armet,
		/obj/item/clothing/head/roguetown/helmet/heavy/ornate/bucket,
		/obj/item/clothing/head/roguetown/helmet/heavy/ornate/volfhelm,
	)
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	cloak = /obj/item/clothing/cloak/tabard/psydontabard
	armor = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/ornate
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/inq
	gloves = /obj/item/clothing/gloves/roguetown/chain/psydon
	wrists = /obj/item/clothing/wrists/roguetown/bracers/chain
	pants = /obj/item/clothing/under/roguetown/chainlegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/psydonboots
	belt = /obj/item/storage/belt/rogue/leather/black
	id = /obj/item/clothing/neck/roguetown/psicross/silver

/datum/npc_loadout/armor/medium/rogue_inquisitor
	head = /obj/item/clothing/head/roguetown/inqhat
	mask = /obj/item/clothing/mask/rogue/spectacles/inq
	neck = /obj/item/clothing/neck/roguetown/gorget/steel
	armor = /obj/item/clothing/suit/roguetown/armor/plate/scale/inqcoat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/inq
	gloves = /obj/item/clothing/gloves/roguetown/otavan/inqgloves
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan
	shoes = /obj/item/clothing/shoes/roguetown/boots/otavan/inqboots
	belt = /obj/item/storage/belt/rogue/leather/black
	id = /obj/item/clothing/neck/roguetown/psicross/silver

/datum/npc_loadout/armor/heavy/rogue_ordinator
	head = /obj/item/clothing/head/roguetown/helmet/heavy/ornate/ordinator
	neck = /obj/item/clothing/neck/roguetown/gorget/steel
	cloak = /obj/item/clothing/cloak/ordinatorcape
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate/ordinator
	shirt = /obj/item/clothing/suit/roguetown/armor/leather/studded/cuirbouilli
	gloves = /obj/item/clothing/gloves/roguetown/otavan/inqgloves
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/platelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/otavan/inqboots
	belt = /obj/item/storage/belt/rogue/leather/steel/tasset
	id = /obj/item/clothing/neck/roguetown/psicross/silver

//** WEAPONS **//

/datum/npc_loadout/weapon/rogue_psydonite_levy
	weapons = list(
		list(/obj/item/rogueweapon/spear/militia),
		list(/obj/item/rogueweapon/flail/militia),
	)

/datum/npc_loadout/weapon/rogue_psydonite_confessor
	scavenged_from = list(
		/obj/item/rogueweapon/sword/rapier = /obj/item/rogueweapon/sword/iron,
		/obj/item/rogueweapon/sword/short = /obj/item/rogueweapon/sword/short/iron,
		/obj/item/rogueweapon/mace/cudgel/psy/old = /obj/item/rogueweapon/mace,
	)
	weapons = list(
		list(/obj/item/rogueweapon/sword/rapier),
		list(/obj/item/rogueweapon/sword/short),
		list(/obj/item/rogueweapon/mace/cudgel/psy/old),
		list(/obj/item/rogueweapon/whip),
	)

/datum/npc_loadout/weapon/rogue_psydonite_shield
	scavenged_from = list(
		/obj/item/rogueweapon/sword/long/oldpsysword = /obj/item/rogueweapon/sword/long/iron,
		/obj/item/rogueweapon/spear/silver/psy/old = /obj/item/rogueweapon/spear,
	)
	weapons = list(
		list(/obj/item/rogueweapon/sword/long/oldpsysword, /obj/item/rogueweapon/shield/heater),
		list(/obj/item/rogueweapon/mace/cudgel/flanged/silver/psy/old, /obj/item/rogueweapon/shield/heater),
		list(/obj/item/rogueweapon/spear/silver/psy/old, /obj/item/rogueweapon/shield/heater),
	)

/datum/npc_loadout/weapon/rogue_psydonite_crossbow
	scavenged_from = list(
		/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/iron,
	)
	beltl = /obj/item/rogueweapon/huntingknife
	r_hand = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow
	beltr = /obj/item/quiver/bolt/standard

/datum/npc_loadout/weapon/rogue_psydonite_psyaltrist
	scavenged_from = list(
		/obj/item/rogueweapon/sword/short = /obj/item/rogueweapon/sword/short/iron,
		/obj/item/rogueweapon/mace/cudgel/psy/old = /obj/item/rogueweapon/mace,
	)
	bard_tier = BARD_T1
	spells = list(
		/datum/action/cooldown/spell/projectile/vicious_mockery,
		/datum/action/cooldown/spell/rhythm/resonating,
		/datum/action/cooldown/spell/song/fervor_song,
	)
	r_hand = /obj/item/rogue/instrument/psyaltery
	l_hand = list(
		/obj/item/rogueweapon/sword/short,
		/obj/item/rogueweapon/mace/cudgel/psy/old,
	)

/datum/npc_loadout/weapon/rogue_psydonite_elite
	weapons = list(
		list(/obj/item/rogueweapon/sword/long/silver/psy, /obj/item/rogueweapon/shield/tower/metal),
		list(/obj/item/rogueweapon/stoneaxe/battle/silver/psy, /obj/item/rogueweapon/shield/tower/metal),
		list(/obj/item/rogueweapon/flail/sflail/silver/psy, /obj/item/rogueweapon/shield/tower/metal),
		list(/obj/item/rogueweapon/greatsword/silver/psy),
		list(/obj/item/rogueweapon/halberd/silver/psy),
	)

/datum/npc_loadout/weapon/rogue_inquisitor
	weapons = list(
		list(/obj/item/rogueweapon/sword/rapier/silver/psy),
		list(/obj/item/rogueweapon/sword/long/silver/psy),
		list(/obj/item/rogueweapon/mace/cudgel/flanged/silver/psy),
		list(/obj/item/rogueweapon/whip/silver/psy),
	)

/datum/npc_loadout/weapon/rogue_ordinator
	weapons = list(
		list(/obj/item/rogueweapon/greatsword/silver/psy),
		list(/obj/item/rogueweapon/mace/goden/psy),
		list(/obj/item/rogueweapon/greataxe/steel/knight/silver/psy),
		list(/obj/item/rogueweapon/sword/long/broadsword/silver/psy),
	)
