//** ARCHETYPES **//

/datum/npc_archetype/skeleton
	abstract_type = /datum/npc_archetype/skeleton
	origin = /datum/virtue/origin/unselectable/skeleton
	stat_modifiers = list("constitution" = -2, "willpower" = 2, "intelligence" = -6)
	tactics = NPC_TACTICS_NONE
	category = FACTION_UNDEAD
	faction_tag = "undead"

/datum/npc_archetype/skeleton/supereasy
	name = "Skeleton"
	threat_point = THREAT_LOW
	statpack = /datum/npc_statpack/line/t0
	melee = SKILL_LEVEL_NOVICE
	brawl = SKILL_LEVEL_NOVICE
	survival = SKILL_LEVEL_NOVICE
	skills = list(/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE)
	loadouts = list(
		/datum/npc_loadout/kit/skeleton_amulet,
		/datum/npc_loadout/kit/skeleton_scavenged,
		list(
			/datum/npc_loadout/kit/skeleton_rags = 1,
			/datum/npc_loadout/kit/skeleton_workervest = 1,
		),
		/datum/npc_loadout/weapon/skeleton_scavenged,
	)

/datum/npc_archetype/skeleton/easy
	name = "Skeleton Footsoldier"
	threat_point = THREAT_MODERATE
	statpack = /datum/npc_statpack/line/t0
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	survival = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/medium/aalloy,
		/datum/npc_loadout/kit/skeleton_amulet,
		/datum/npc_loadout/kit/skeleton_tabard,
		list( //50% chance of a decrepit helm w/coif
			/datum/npc_loadout/armor/medium/aalloy_helm = 1,
			NPC_NOTHING = 1,
		),
		/datum/npc_loadout/weapon/skeleton_footsoldier,
	)

/datum/npc_archetype/skeleton/pirate
	abstract_type = /datum/npc_archetype/skeleton/pirate
	threat_point = THREAT_MODERATE
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	survival = SKILL_LEVEL_APPRENTICE
	skills = list(/datum/skill/misc/swimming = SKILL_LEVEL_EXPERT) //YARR

/datum/npc_archetype/skeleton/pirate/mixed
	name = "Skeleton Pirate"
	variants = list(
		/datum/npc_archetype/skeleton/pirate/knives = 1,
		/datum/npc_archetype/skeleton/pirate/sabre = 1,
	)

/datum/npc_archetype/skeleton/pirate/knives
	name = "Skeleton Pirate (Knives)"
	statpack = /datum/npc_statpack/line/t0
	loadouts = list(
		/datum/npc_loadout/kit/skeleton_pirate,
		/datum/npc_loadout/weapon/skeleton_pirate_knives,
	)

/datum/npc_archetype/skeleton/pirate/sabre
	name = "Skeleton Pirate (Sabre)"
	statpack = /datum/npc_statpack/line/t0
	loadouts = list(
		/datum/npc_loadout/kit/skeleton_pirate,
		/datum/npc_loadout/weapon/skeleton_pirate_sabre,
	)

/datum/npc_archetype/skeleton/medium
	name = "Skeleton Soldier"
	threat_point = THREAT_HIGH
	statpack = /datum/npc_statpack/line/t1
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_APPRENTICE
	skills = list(/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/medium/aalloy_soldier,
		/datum/npc_loadout/kit/skeleton_amulet,
		/datum/npc_loadout/kit/skeleton_tabard/soldier,
		list( //20% chance to have overpowered levels of aurafarming
			/datum/npc_loadout/kit/skeleton_hijab = 1,
			NPC_NOTHING = 4,
		),
		list(
			/datum/npc_loadout/weapon/skeleton_soldier_sandals = 3,
			/datum/npc_loadout/weapon/skeleton_soldier_boots = 2,
		),
	)

// This combines the khopesh and withered dreadknight
/datum/npc_archetype/skeleton/hard
	abstract_type = /datum/npc_archetype/skeleton/hard
	threat_point = THREAT_DANGEROUS
	traits = list(TRAIT_NORUN) //I think the AI respects this, should stop them leaping or w/e which can cause them to lose their weapons.
	melee = SKILL_LEVEL_EXPERT
	brawl = SKILL_LEVEL_EXPERT
	skills = list(/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT)

/datum/npc_archetype/skeleton/hard/mixed
	name = "Skeleton Dreadnought"
	variants = list(
		/datum/npc_archetype/skeleton/hard/khopesh = 1,
		/datum/npc_archetype/skeleton/hard/withered = 1,
	)

/datum/npc_archetype/skeleton/hard/khopesh
	name = "Skeleton Dreadnought (Khopesh)"
	statpack = /datum/npc_statpack/light/t2
	survival = SKILL_LEVEL_EXPERT //Needed at expert else we lose our duel blades by falling over in water cause heavy
	loadouts = list(
		/datum/npc_loadout/armor/heavy/aalloy,
		/datum/npc_loadout/kit/skeleton_dreadnought/khopesh,
		list(
			/datum/npc_loadout/armor/heavy/aalloy_cuirass = 60,
			/datum/npc_loadout/armor/heavy/aalloy_hauberk = 40,
		),
		/datum/npc_loadout/weapon/skeleton_khopesh,
	)

/datum/npc_archetype/skeleton/hard/withered
	name = "Skeleton Dreadnought (Withered)"
	statpack = /datum/npc_statpack/heavy/t2
	survival = SKILL_LEVEL_APPRENTICE //Tanky but falls over in water
	loadouts = list(
		/datum/npc_loadout/armor/heavy/aalloy/plated,
		/datum/npc_loadout/kit/skeleton_dreadnought/withered,
		list(
			/datum/npc_loadout/armor/heavy/aalloy_plate = 60,
			/datum/npc_loadout/armor/heavy/aalloy_hauberk = 40,
		),
		/datum/npc_loadout/weapon/skeleton_withered,
	)

/datum/npc_archetype/skeleton/archer
	name = "Skeleton Archer"
	threat_point = THREAT_HIGH
	statpack = /datum/npc_statpack/marksman/t0
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	survival = SKILL_LEVEL_APPRENTICE
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN)
	ai_controller = /datum/ai_controller/human_npc/archer
	loadouts = list(
		/datum/npc_loadout/armor/medium/aalloy_archer,
		/datum/npc_loadout/kit/skeleton_amulet,
		/datum/npc_loadout/kit/skeleton_tabard,
		/datum/npc_loadout/weapon/skeleton_archer,
	)

// For Duke Manor & Zizo Manor - Ground based spread, so no pirate in pool!
/datum/npc_archetype/skeleton/mediumspread
	name = "Skeleton (Mixed)"
	threat_point = THREAT_HIGH
	variants = list(
		/datum/npc_archetype/skeleton/supereasy = 1,
		/datum/npc_archetype/skeleton/easy = 1,
		/datum/npc_archetype/skeleton/medium = 1,
		/datum/npc_archetype/skeleton/hard/mixed = 1,
		/datum/npc_archetype/skeleton/archer = 1,
	)

// For underdark lich-miniboss + contracts - different spread
/datum/npc_archetype/skeleton/mediumspread/lich
	name = "Lich Skeleton (Mixed)"
	variants = list(
		/datum/npc_archetype/skeleton/supereasy = 1,
		/datum/npc_archetype/skeleton/easy = 1,
		/datum/npc_archetype/skeleton/medium = 1,
		/datum/npc_archetype/skeleton/hard/mixed = 1,
	)

// for Lich Dungeon
/datum/npc_archetype/skeleton/hardspread
	name = "Skeleton Dreadnought (Mixed)"
	threat_point = THREAT_TOUGH
	variants = list(
		/datum/npc_archetype/skeleton/hard/mixed = 2,
		/datum/npc_archetype/skeleton/medium = 1,
		/datum/npc_archetype/skeleton/pirate/mixed = 1,
		/datum/npc_archetype/skeleton/archer = 1,
	)

/datum/npc_archetype/skeleton/bogguard
	name = "Bog Skeleton"
	origin = /datum/virtue/origin/azuria
	threat_point = THREAT_MODERATE
	statpack = /datum/npc_statpack/line/t1
	armor_training = ARMOR_CLASS_MEDIUM
	melee = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/kit/bog_skeleton,
		/datum/npc_loadout/weapon/bog_skeleton,
	)

/datum/npc_archetype/skeleton/bogguard/archer
	name = "Bog Skeleton Archer"
	threat_point = THREAT_MODERATE
	statpack = /datum/npc_statpack/marksman/t1
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN)
	ai_controller = /datum/ai_controller/human_npc/archer
	loadouts = list(
		/datum/npc_loadout/kit/bog_skeleton,
		/datum/npc_loadout/kit/bog_skeleton_archer,
		/datum/npc_loadout/weapon/bog_skeleton,
		/datum/npc_loadout/weapon/bog_skeleton_archer,
	)

/datum/npc_archetype/skeleton/bogguard/master
	name = "Bog Skeleton Master"
	name_culture = /datum/name_culture/azurian
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/line/t3
	armor_training = ARMOR_CLASS_HEAVY
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_EXPERT
	loadouts = list(
		/datum/npc_loadout/kit/bog_skeleton,
		/datum/npc_loadout/kit/bog_skeleton_master,
		/datum/npc_loadout/weapon/bog_skeleton_master,
	)

/datum/npc_archetype/skeleton/fallenduke
	name = "The Fallen 'Duke'"
	name_culture = /datum/name_culture/celestial
	threat_point = THREAT_ELITE
	stat_modifiers = null
	tactics = NPC_TACTICS_TRAINED
	statpack = /datum/npc_statpack/skeleton/fallenduke
	patron = /datum/patron/inhumen/zizo
	melee = SKILL_LEVEL_MASTER
	brawl = SKILL_LEVEL_MASTER
	survival = SKILL_LEVEL_APPRENTICE
	skills = list(/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/aalloy/plated/guard,
		/datum/npc_loadout/armor/heavy/aalloy_plate,
		/datum/npc_loadout/kit/fallen_duke,
		/datum/npc_loadout/weapon/fallen_duke,
	)

/datum/npc_archetype/skeleton/lich
	name = "Lich Knight"
	name_culture = /datum/name_culture/celestial
	threat_point = THREAT_ELITE
	stat_modifiers = null
	tactics = NPC_TACTICS_TRAINED
	statpack = /datum/npc_statpack/skeleton/lich
	patron = /datum/patron/inhumen/zizo
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_EXPERT
	crafting = SKILL_LEVEL_NOVICE
	skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
	)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/black_knight,
		/datum/npc_loadout/weapon/lich_knight,
	)

/datum/npc_archetype/skeleton/notorious
	abstract_type = /datum/npc_archetype/skeleton/notorious
	threat_point = THREAT_ELITE
	statpack = /datum/npc_statpack/racial_base
	stat_modifiers = list("strength" = 3, "speed" = -1, "constitution" = -1, "intelligence" = -2)
	player_statpack = /datum/statpack/physical/trained
	tactics = NPC_TACTICS_ELITE
	patron = /datum/patron/inhumen/zizo
	armor_training = ARMOR_CLASS_HEAVY
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_EXPERT
	crafting = SKILL_LEVEL_NOVICE
	skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/riding = SKILL_LEVEL_APPRENTICE,
	)

/datum/npc_archetype/skeleton/notorious/lich_knight
	name = "Lich Knight"
	name_culture = /datum/name_culture/celestial
	loadouts = list(
		/datum/npc_loadout/armor/heavy/black_knight/padded,
		list(
			/datum/npc_loadout/weapon/lich_knight/notorious/lucerne = 1,
			/datum/npc_loadout/weapon/lich_knight/notorious/zweihander = 1,
		),
	)

/datum/npc_archetype/skeleton/notorious/ancient_knight
	name = "Ancient Death Knight"
	name_culture = /datum/name_culture/celestial
	loadouts = list(
		/datum/npc_loadout/armor/heavy/paalloy_halfplate,
		list(
			/datum/npc_loadout/weapon/ancient_knight/khopesh = 1,
			/datum/npc_loadout/weapon/ancient_knight/greatsword = 1,
			/datum/npc_loadout/weapon/ancient_knight/bardiche = 1,
			/datum/npc_loadout/weapon/ancient_knight/grand_mace = 1,
		),
	)

/datum/npc_archetype/skeleton/notorious/bog_master
	name = "Bog Skeleton Master"
	origin = /datum/virtue/origin/azuria
	name_culture = /datum/name_culture/azurian
	stat_modifiers = list("strength" = 2, "willpower" = 1, "constitution" = 2)
	loadouts = list(
		/datum/npc_loadout/kit/bog_skeleton,
		/datum/npc_loadout/kit/bog_skeleton_master/notorious,
		/datum/npc_loadout/weapon/bog_skeleton_master/notorious,
	)

//avantyne clad skeletons that will be used for adminbus + maybe a future dungeon, we'll see
//please, for the love of all that is (un?)holy, do not make this gear on luxplate skeles strippable, we do not need free ritual gear

/datum/npc_archetype/skeleton/zizo
	name = "Avantyne Skeleton Warrior"
	name_culture = /datum/name_culture/celestial
	statpack = /datum/npc_statpack/line/t3 //on par w/ dwarf skeletons
	stat_modifiers = null
	tactics = NPC_TACTICS_TRAINED
	patron = /datum/patron/inhumen/zizo
	melee = SKILL_LEVEL_EXPERT
	brawl = SKILL_LEVEL_EXPERT //needed so you can't tacklepin them
	survival = SKILL_LEVEL_APPRENTICE
	armor_training = ARMOR_CLASS_MEDIUM
	loadouts = list(
		/datum/npc_loadout/armor/luxplate/zizo,
		/datum/npc_loadout/kit/zizo_skele_avantyne_flavor,
		/datum/npc_loadout/kit/skeleton_tabard,
		/datum/npc_loadout/weapon/zizo,
	)

/datum/npc_archetype/skeleton/zizo_heavy
	name = "Avantyne Skeleton Bulwark"
	name_culture = /datum/name_culture/celestial
	statpack = /datum/npc_statpack/line/t3 //on par w/ dwarf skeletons
	stat_modifiers = null
	tactics = NPC_TACTICS_TRAINED
	patron = /datum/patron/inhumen/zizo
	melee = SKILL_LEVEL_EXPERT
	brawl = SKILL_LEVEL_EXPERT //needed so you can't tacklepin them
	survival = SKILL_LEVEL_APPRENTICE
	armor_training = ARMOR_CLASS_HEAVY
	loadouts = list(
		/datum/npc_loadout/armor/luxplate/zizo_heavy,
		/datum/npc_loadout/kit/zizo_skele_avantyne_flavor,
		/datum/npc_loadout/kit/skeleton_tabard,
		/datum/npc_loadout/weapon/zizo_heavy,
	)

/datum/npc_archetype/skeleton/zizo_pyromancer
	name = "Avantyne Skeleton Pyromancer"
	name_culture = /datum/name_culture/celestial
	threat_point = THREAT_ELITE_PLUS + THREAT_CASTER_PREMIUM
	statpack = /datum/npc_statpack/caster/t4
	stat_modifiers = list("constitution" = 4, "willpower" = 2)
	tactics = NPC_TACTICS_TRAINED
	ai_controller = /datum/ai_controller/human_npc/caster
	patron = /datum/patron/inhumen/zizo
	melee = SKILL_LEVEL_EXPERT
	brawl = SKILL_LEVEL_EXPERT
	magic = SKILL_LEVEL_EXPERT
	aspect_variant = "mastery"
	armor_training = ARMOR_CLASS_HEAVY
	loadouts = list(
		/datum/npc_loadout/armor/luxplate/zizo_heavy,
		/datum/npc_loadout/kit/zizo_skele_avantyne_flavor,
		/datum/npc_loadout/kit/skeleton_tabard,
		/datum/npc_loadout/kit/zizo_pyromancer,
	)

/datum/npc_archetype/skeleton/king_guard
	name = "Forgotten Exarch Guard"
	name_culture = /datum/name_culture/celestial
	threat_point = THREAT_ELITE
	statpack = /datum/npc_statpack/line/t4
	stat_modifiers = null
	tactics = NPC_TACTICS_TRAINED
	melee = SKILL_LEVEL_EXPERT
	brawl = SKILL_LEVEL_EXPERT
	survival = SKILL_LEVEL_APPRENTICE
	armor_training = ARMOR_CLASS_HEAVY
	loadouts = list(
		/datum/npc_loadout/armor/heavy/king_guard,
		/datum/npc_loadout/weapon/king_guard,
	)

/datum/npc_archetype/skeleton/forgotten_king
	name = "Forgotten Exarch"
	name_culture = /datum/name_culture/celestial
	threat_point = THREAT_ELITE_PLUS
	statpack = /datum/npc_statpack/skeleton/forgotten_king
	stat_modifiers = null
	tactics = NPC_TACTICS_TRAINED
	melee = SKILL_LEVEL_MASTER
	brawl = SKILL_LEVEL_MASTER
	survival = SKILL_LEVEL_APPRENTICE
	armor_training = ARMOR_CLASS_HEAVY
	loadouts = list(
		/datum/npc_loadout/armor/luxplate/blacksteel,
		/datum/npc_loadout/weapon/forgotten_king,
	)

//caster skeletons

/datum/npc_archetype/skeleton/caster
	abstract_type = /datum/npc_archetype/skeleton/caster
	statpack = /datum/npc_statpack/caster/t2 //decent but not high-end
	stat_modifiers = null
	tactics = NPC_TACTICS_BASIC
	ai_controller = /datum/ai_controller/human_npc/caster
	patron = /datum/patron/inhumen/zizo
	magic = SKILL_LEVEL_JOURNEYMAN
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_APPRENTICE //intended to be weak vs tackles

/datum/npc_archetype/skeleton/caster/mixed
	name = "Skeleton Mage"
	variants = list(
		/datum/npc_archetype/skeleton/caster/fulgarmancer = 1,
		/datum/npc_archetype/skeleton/caster/geomancer = 1,
		/datum/npc_archetype/skeleton/caster/telomancer = 1,
		/datum/npc_archetype/skeleton/caster/ferramancer = 1,
		/datum/npc_archetype/skeleton/caster/cryomancer = 1,
		/datum/npc_archetype/skeleton/caster/pyromancer = 1,
	)

/datum/npc_archetype/skeleton/caster/fulgarmancer
	name = "Skeleton Fulgarmancer"
	loadouts = list(
		/datum/npc_loadout/armor/light/skeleton_caster,
		/datum/npc_loadout/kit/skeleton_amulet,
		/datum/npc_loadout/kit/caster_skele_fulgurmancer,
		/datum/npc_loadout/kit/skeleton_tabard,
	)

/datum/npc_archetype/skeleton/caster/geomancer
	name = "Skeleton Geomancer"
	loadouts = list(
		/datum/npc_loadout/armor/light/skeleton_caster,
		/datum/npc_loadout/kit/skeleton_amulet,
		/datum/npc_loadout/kit/caster_skele_geomancer,
		/datum/npc_loadout/kit/skeleton_tabard,
	)

/datum/npc_archetype/skeleton/caster/telomancer
	name = "Skeleton Telomancer"
	loadouts = list(
		/datum/npc_loadout/armor/light/skeleton_caster,
		/datum/npc_loadout/kit/skeleton_amulet,
		/datum/npc_loadout/kit/caster_skele_telomancer,
		/datum/npc_loadout/kit/skeleton_tabard,
	)

/datum/npc_archetype/skeleton/caster/ferramancer
	name = "Skeleton Ferramancer"
	loadouts = list(
		/datum/npc_loadout/armor/light/skeleton_caster,
		/datum/npc_loadout/kit/skeleton_amulet,
		/datum/npc_loadout/kit/caster_skele_ferramancer,
		/datum/npc_loadout/kit/skeleton_tabard,
	)

/datum/npc_archetype/skeleton/caster/cryomancer
	name = "Skeleton Cryomancer"
	loadouts = list(
		/datum/npc_loadout/armor/light/skeleton_caster,
		/datum/npc_loadout/kit/skeleton_amulet,
		/datum/npc_loadout/kit/caster_skele_cryomancer,
		/datum/npc_loadout/kit/skeleton_tabard,
	)

/datum/npc_archetype/skeleton/caster/pyromancer
	name = "Skeleton Pyromancer"
	loadouts = list(
		/datum/npc_loadout/armor/light/skeleton_caster,
		/datum/npc_loadout/kit/skeleton_amulet,
		/datum/npc_loadout/kit/caster_skele_pyromancer,
		/datum/npc_loadout/kit/skeleton_tabard,
	)

//** STATS **//















/datum/npc_statpack/skeleton/fallenduke
	strength = 15
	speed = 12
	constitution = 15
	willpower = 13
	intelligence = 5

/datum/npc_statpack/skeleton/forgotten_king
	strength = 18
	speed = 14
	constitution = 18
	willpower = 16
	perception = 14
	intelligence = 18

/datum/npc_statpack/skeleton/lich
	strength = 15
	speed = 10
	constitution = 15
	willpower = 13
	intelligence = 1

//** FLAVOR **//

/datum/npc_loadout/kit/skeleton_amulet
	id = list(
		/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy = 1, //ZIZO. ZIZO. ZIZO.
		/obj/item/clothing/neck/roguetown/psicross/aalloy = 1,
		/obj/item/clothing/neck/roguetown/psicross/noc/aalloy = 1,
		NPC_NOTHING = 27,
	)

/datum/npc_loadout/kit/skeleton_scavenged
	cloak = list(
		/obj/item/clothing/cloak/raincloak/brown = 10,
		NPC_NOTHING = 90,
	)
	pants = list(
		/obj/item/clothing/under/roguetown/tights/random,
		/obj/item/clothing/under/roguetown/loincloth/brown,
	)
	shoes = list(
		/obj/item/clothing/shoes/roguetown/simpleshoes = 60,
		/obj/item/clothing/shoes/roguetown/boots/leather/reinforced/shoddy = 40,
	)
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	head = list(
		/obj/item/clothing/head/roguetown/cap = 1,
		/obj/item/clothing/head/roguetown/roguehood = 1,
		/obj/item/clothing/head/roguetown/fisherhat = 1,
		/obj/item/clothing/head/roguetown/knitcap = 1,
		NPC_NOTHING = 6,
	)

/datum/npc_loadout/kit/skeleton_rags
	shirt = /obj/item/clothing/suit/roguetown/shirt/rags

/datum/npc_loadout/kit/skeleton_workervest
	armor = /obj/item/clothing/suit/roguetown/armor/workervest

/datum/npc_loadout/kit/skeleton_tabard
	cloak = list(
		/obj/item/clothing/cloak/tabard/toga/lich,
		/obj/item/clothing/cloak/half/lich,
		/obj/item/clothing/cloak/tabard/toga/lich/alt,
	)

/datum/npc_loadout/kit/skeleton_tabard/soldier
	cloak = list(
		/obj/item/clothing/cloak/tabard/toga/lich,
		/obj/item/clothing/cloak/tabard/toga/lich/alt,
		/obj/item/clothing/cloak/tabard/stabard/surcoat/lich, // Ooo Spooky Old Dead MAA
	)
	belt = /obj/item/storage/belt/rogue/leather/rope
	beltl = list(
		/obj/item/repair_kit/bad = 15,
		NPC_NOTHING = 85,
	)
	beltr = list(
		/obj/item/storage/belt/rogue/pouch/coins/aalloy = 10,
		NPC_NOTHING = 90,
	)

/datum/npc_loadout/kit/skeleton_hijab
	mask = /obj/item/clothing/head/roguetown/roguehood/shalal/hijab/lich
	wrists = /obj/item/clothing/wrists/roguetown/bracers/aalloy/chain

/datum/npc_loadout/kit/skeleton_pirate
	head = /obj/item/clothing/head/roguetown/helmet/tricorn
	armor = /obj/item/clothing/suit/roguetown/armor/leather/vest/sailor
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/aalloy
	pants = /obj/item/clothing/under/roguetown/tights/sailor
	shoes = /obj/item/clothing/shoes/roguetown/sandals/aalloy
	gloves = /obj/item/clothing/gloves/roguetown/knuckles/decrepit
	wrists = list(
		/obj/item/clothing/wrists/roguetown/bracers/aalloy/chain = 20, //DO WHAT YOU WANT BECAUSE A PIRATE IS FREE
		/obj/item/clothing/wrists/roguetown/bracers/aalloy = 80,
	)
	id = list(
		/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy = 5, //ZIZO. ZIZO. ZIZO.
		/obj/item/clothing/neck/roguetown/psicross/aalloy = 5,
		/obj/item/clothing/neck/roguetown/psicross/noc/aalloy = 5,
		/obj/item/clothing/neck/roguetown/psicross/abyssor = 15,
		NPC_NOTHING = 70,
	)

/datum/npc_loadout/kit/skeleton_dreadnought
	abstract_type = /datum/npc_loadout/kit/skeleton_dreadnought
	beltr = list(
		/obj/item/storage/belt/rogue/pouch/coins/aalloy = 15,
		NPC_NOTHING = 85,
	)

/datum/npc_loadout/kit/skeleton_dreadnought/khopesh
	cloak = /obj/item/clothing/cloak/tabard/toga/lich
	mask = /obj/item/clothing/mask/rogue/facemask/aalloy
	head = /obj/item/clothing/head/roguetown/roguehood/shalal/hijab/lich
	belt = /obj/item/storage/belt/rogue/leather/black
	beltl = list(
		/obj/item/repair_kit/bad = 20,
		NPC_NOTHING = 80,
	)
	id = list( //Cultist look so, no Psydon choice
		/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy,
		/obj/item/clothing/neck/roguetown/psicross/noc/aalloy,
	)

/datum/npc_loadout/kit/skeleton_dreadnought/withered
	cloak = list(
		/obj/item/clothing/cloak/tabard/toga/lich,
		/obj/item/clothing/cloak/tabard/toga/lich/alt,
		/obj/item/clothing/cloak/tabard/blkknight, // SOVL
	)
	belt = /obj/item/storage/belt/rogue/leather
	beltl = list(
		/obj/item/repair_kit/metal/bad = 15,
		/obj/item/repair_kit/bad = 17,
		NPC_NOTHING = 68,
	)

/datum/npc_loadout/kit/bog_skeleton
	wrists = list(
		/obj/item/clothing/wrists/roguetown/bracers/leather = 1,
		NPC_NOTHING = 1,
	)
	armor = list(
		/obj/item/clothing/suit/roguetown/armor/chainmail/iron = 10,
		NPC_NOTHING = 30,
	)
	shirt = list(
		/obj/item/clothing/suit/roguetown/armor/gambeson/light = 40,
		/obj/item/clothing/suit/roguetown/armor/gambeson = 10,
	)
	pants = list(
		/obj/item/clothing/under/roguetown/tights/vagrant = 12,
		/obj/item/clothing/under/roguetown/chainlegs/iron = 3,
		/obj/item/clothing/under/roguetown/trou/leather = 15,
		NPC_NOTHING = 5,
	)
	head = list(
		/obj/item/clothing/head/roguetown/helmet/skullcap = 20, //old sovl
		/obj/item/clothing/head/roguetown/helmet/skullcap/old = 1, //old SOVL (rare b.c its a triumph thing otherwise)
		/obj/item/clothing/head/roguetown/helmet/kettle/iron = 8,
		/obj/item/clothing/head/roguetown/helmet/leather = 15,
		/obj/item/clothing/head/roguetown/helmet/heavy/guard/bogman/iron = 3,
		/obj/item/clothing/head/roguetown/roguehood/bogman = 8, //no colored varients, these were who didn't defect
		NPC_NOTHING = 10,
	)
	neck = list(
		/obj/item/clothing/neck/roguetown/coif = 25,
		/obj/item/clothing/neck/roguetown/chaincoif/iron = 1,
	)
	mask = list(
		/obj/item/clothing/mask/rogue/facemask = 1,
		/obj/item/clothing/mask/rogue/ragmask/black = 3,
		/obj/item/clothing/mask/rogue/ragmask/red = 3,
		NPC_NOTHING = 10,
	)
	cloak = list(
		/obj/item/clothing/cloak/tabard/stabard/bog = 1,
		NPC_NOTHING = 1,
	)
	gloves = list(
		/obj/item/clothing/gloves/roguetown/fingerless_leather = 3,
		/obj/item/clothing/gloves/roguetown/leather = 3,
		/obj/item/clothing/gloves/roguetown/chain/iron = 1,
	)
	shoes = list(
		/obj/item/clothing/shoes/roguetown/boots/leather/reinforced/shoddy = 1,
		/obj/item/clothing/shoes/roguetown/boots/leather = 3,
	)
	belt = list(
		/obj/item/storage/belt/rogue/leather = 1,
		/obj/item/storage/belt/rogue/leather/cloth = 2,
		/obj/item/storage/belt/rogue/leather/rope = 2,
		NPC_NOTHING = 3,
	)

/datum/npc_loadout/kit/bog_skeleton_archer
	clear_slots = list("head", "mask", "neck")
	armor = /obj/item/clothing/suit/roguetown/shirt/rags

/datum/npc_loadout/kit/bog_skeleton_master
	head = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull/iron
	gloves = /obj/item/clothing/gloves/roguetown/plate/iron
	pants = /obj/item/clothing/under/roguetown/chainlegs/iron
	cloak = /obj/item/clothing/cloak/tabard/stabard/bog
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	armor = /obj/item/clothing/suit/roguetown/armor/plate/scale/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/iron
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/kit/bog_skeleton_master/notorious
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron

/datum/npc_loadout/kit/fallen_duke
	traits = list(TRAIT_NOBLE) //Its a duke, sire. Sovl (also its only 1 NPC, it won't affect Astrata's score that badly)
	cloak = /obj/item/clothing/cloak/lordcloak
	belt = /obj/item/storage/belt/rogue/leather/black
	beltl = /obj/item/rogueweapon/scabbard/sword/royal
	backl = /obj/item/storage/backpack/rogue/satchel/short/black
	backpack_contents = list(
		/obj/item/clothing/head/roguetown/crown/fakecrown = 1,
		/obj/item/storage/belt/rogue/pouch/coins/aalloy/rich = 1, //funny
		/obj/item/roguegem/diamond = 1,
	)
	beltl = list(
		/obj/item/repair_kit/bad = 20,
		NPC_NOTHING = 80,
	)

/datum/npc_loadout/kit/zizo_skele_avantyne_flavor
	belt = list(
		/obj/item/storage/belt/rogue/leather = 1,
		/obj/item/storage/belt/rogue/leather/black = 1,
	)
	id = list(
		/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy = 1, //ZIZO. ZIZO. ZIZO.
		NPC_NOTHING = 5,
	)

//** WEAPONS **//

/datum/npc_loadout/weapon/skeleton_scavenged
	weapons = list(
		list(/obj/item/rogueweapon/stoneaxe/woodcut/aaxe),
		list(/obj/item/rogueweapon/sword/short/ashort),
		list(/obj/item/rogueweapon/spear/aalloy),
		list(/obj/item/rogueweapon/mace/alloy),
		list(/obj/item/rogueweapon/mace/woodclub),
	)

/datum/npc_loadout/weapon/skeleton_footsoldier
	weapons = list(
		list(/obj/item/rogueweapon/stoneaxe/woodcut/aaxe),
		list(/obj/item/rogueweapon/sword/short/ashort),
		list(/obj/item/rogueweapon/spear/aalloy),
		list(/obj/item/rogueweapon/mace/alloy),
	)

/datum/npc_loadout/weapon/skeleton_pirate_knives
	r_hand = /obj/item/rogueweapon/huntingknife/idagger/adagger
	l_hand = /obj/item/rogueweapon/huntingknife/idagger/adagger
	traits = list(TRAIT_DUALWIELDER) //Rapid knives build

/datum/npc_loadout/weapon/skeleton_pirate_sabre
	r_hand = /obj/item/rogueweapon/sword/sabre/alloy //Its the closet thing to an ancient cutlass, matie

/datum/npc_loadout/weapon/skeleton_soldier_sandals
	shoes = /obj/item/clothing/shoes/roguetown/sandals/aalloy //Legionnarie look
	weapons = list(
		list(/obj/item/rogueweapon/stoneaxe/woodcut/aaxe, /obj/item/rogueweapon/shield/tower/metal/alloy, 20),
		list(/obj/item/rogueweapon/sword/short/gladius/agladius, /obj/item/rogueweapon/shield/bronze/aalloy, 45), // ave
		list(/obj/item/rogueweapon/flail/aflail, /obj/item/rogueweapon/shield/bronze/aalloy, 65),
	)

/datum/npc_loadout/weapon/skeleton_soldier_boots
	shoes = /obj/item/clothing/shoes/roguetown/boots/aalloy //Bulwark look
	weapons = list(
		list(/obj/item/rogueweapon/mace/warhammer/alloy, /obj/item/rogueweapon/shield/tower/metal/alloy, 40), //Nastier for MAA skele
		list(/obj/item/rogueweapon/halberd/bardiche/aalloy),
	)

/datum/npc_loadout/weapon/skeleton_khopesh
	r_hand = /obj/item/rogueweapon/sword/sabre/alloy
	l_hand = /obj/item/rogueweapon/sword/sabre/alloy
	traits = list(TRAIT_DUALWIELDER) //Parity slightly with deadlier dreadknight + swift on heavy armor no longer being cracked

/datum/npc_loadout/weapon/skeleton_withered
	weapons = list(
		list(/obj/item/rogueweapon/greatsword/aalloy),
		list(/obj/item/rogueweapon/mace/goden/aalloy),
		list(/obj/item/rogueweapon/greatsword/grenz/flamberge/aalloy),
		list(/obj/item/rogueweapon/flail/aflail, /obj/item/rogueweapon/shield/bronze/great/aalloy), //THE WALL, THE WALL, THE WALL
	)

/datum/npc_loadout/weapon/skeleton_archer
	r_hand = /obj/item/rogueweapon/mace/alloy
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve
	backl = /obj/item/quiver/randomfill/skeleton

/datum/npc_loadout/weapon/bog_skeleton
	weapons = list(
		list(/obj/item/rogueweapon/sword/iron),
		list(/obj/item/rogueweapon/spear),
		list(/obj/item/rogueweapon/mace),
	)

/datum/npc_loadout/weapon/bog_skeleton_archer
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve
	backl = /obj/item/quiver/randomfill/skeleton

/datum/npc_loadout/weapon/bog_skeleton_master
	r_hand = /obj/item/rogueweapon/halberd

/datum/npc_loadout/weapon/bog_skeleton_master/notorious
	skills = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)
	beltl = /obj/item/rogueweapon/sword/iron

/datum/npc_loadout/weapon/fallen_duke
	weapons = list(
		list(/obj/item/rogueweapon/sword/rapier/lord, /obj/item/rogueweapon/shield/tower/metal/alloy),
		list(/obj/item/rogueweapon/sword/long/lord),
	)

/datum/npc_loadout/weapon/lich_knight
	beltl = /obj/item/rogueweapon/sword
	beltr = /obj/item/flashlight/flare/torch/lantern/prelit
	backpack_contents = list(/obj/item/natural/whetstone)
	weapons = list(
		list(/obj/item/rogueweapon/eaglebeak/lucerne),
		list(/obj/item/rogueweapon/greatsword/zwei),
	)

/datum/npc_loadout/weapon/lich_knight/notorious
	abstract_type = /datum/npc_loadout/weapon/lich_knight/notorious
	beltl = /obj/item/rogueweapon/sword/iron

/datum/npc_loadout/weapon/lich_knight/notorious/lucerne
	skills = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)
	weapons = list(list(/obj/item/rogueweapon/eaglebeak/lucerne))

/datum/npc_loadout/weapon/lich_knight/notorious/zweihander
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	weapons = list(list(/obj/item/rogueweapon/greatsword/zwei))

/datum/npc_loadout/weapon/king_guard
	r_hand = /obj/item/rogueweapon/greatsword/zwei

/datum/npc_loadout/weapon/forgotten_king
	r_hand = /obj/item/rogueweapon/mace/maul/spiked

/datum/npc_loadout/weapon/ancient_knight
	abstract_type = /datum/npc_loadout/weapon/ancient_knight
	beltl = /obj/item/rogueweapon/sword/sabre/palloy
	scavenged_from = list(
		/obj/item/rogueweapon/sword/sabre/palloy = /obj/item/rogueweapon/sword/sabre/alloy,
		/obj/item/rogueweapon/shield/tower/metal/palloy = /obj/item/rogueweapon/shield/tower/metal/alloy,
		/obj/item/rogueweapon/greatsword/paalloy = /obj/item/rogueweapon/greatsword/aalloy,
		/obj/item/rogueweapon/halberd/bardiche/paalloy = /obj/item/rogueweapon/halberd/bardiche/aalloy,
		/obj/item/rogueweapon/mace/goden/steel/paalloy = /obj/item/rogueweapon/mace/goden/aalloy,
		/obj/item/rogueweapon/mace/steel/palloy = /obj/item/rogueweapon/mace/alloy,
	)

/datum/npc_loadout/weapon/ancient_knight/khopesh
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/sword/sabre/palloy
	l_hand = /obj/item/rogueweapon/shield/tower/metal/palloy

/datum/npc_loadout/weapon/ancient_knight/greatsword
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/greatsword/paalloy

/datum/npc_loadout/weapon/ancient_knight/bardiche
	skills = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/halberd/bardiche/paalloy

/datum/npc_loadout/weapon/ancient_knight/grand_mace
	skills = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/mace/goden/steel/paalloy
	beltl = /obj/item/rogueweapon/mace/steel/palloy

//casters

/datum/npc_loadout/kit/caster_skele_fulgurmancer
	magic_aspects = list(
		/datum/magic_aspect/fulgurmancy,
	)
	r_hand = /obj/item/rogueweapon/woodstaff/implement/amethyst

/datum/npc_loadout/kit/caster_skele_geomancer
	magic_aspects = list(
		/datum/magic_aspect/geomancy,
	)
	r_hand = /obj/item/rogueweapon/woodstaff/implement/amethyst

/datum/npc_loadout/kit/caster_skele_telomancer
	magic_aspects = list(
		/datum/magic_aspect/telomancy,
	)
	r_hand = /obj/item/rogueweapon/woodstaff/implement/amethyst

/datum/npc_loadout/kit/caster_skele_ferramancer
	armor = /obj/item/clothing/suit/roguetown/armor/leather/studded //otherwise they'll die too fast
	magic_aspects = list(
		/datum/magic_aspect/ferramancy,
		/datum/magic_aspect/aegiscraft,
	)
	r_hand = null

/datum/npc_loadout/kit/caster_skele_cryomancer
	magic_aspects = list(
		/datum/magic_aspect/cryomancy,
	)
	r_hand = /obj/item/rogueweapon/woodstaff/implement/amethyst

/datum/npc_loadout/kit/zizo_pyromancer
	magic_aspects = list(
		/datum/magic_aspect/pyromancy,
	)
	spells = list(/datum/action/cooldown/spell/blink)
	skills = list(/datum/skill/combat/staves = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/woodstaff/implement/grand

/datum/npc_loadout/kit/caster_skele_pyromancer
	magic_aspects = list(
		/datum/magic_aspect/pyromancy,
	)
	r_hand = /obj/item/rogueweapon/woodstaff/implement/amethyst
