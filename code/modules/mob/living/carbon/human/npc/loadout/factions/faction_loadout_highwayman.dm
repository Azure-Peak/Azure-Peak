//** ARCHETYPES **//

/datum/npc_archetype/highwayman
	origin = /datum/virtue/origin/azuria
	tactics = NPC_TACTICS_BASIC
	name = "Highwayman"
	job = "Highwayman"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_HIGH
	body = /datum/npc_body/northern_commoner/soldier/highwayman
	patron = NPC_MARTIAL_PATRONS
	statpack = /datum/npc_statpack/line/t1
	armor_training = ARMOR_CLASS_MEDIUM
	melee = SKILL_LEVEL_APPRENTICE
	magic = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_APPRENTICE
	survival = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/medium/bandit_line,
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/weapon/bandit_melee,
	)

/datum/npc_archetype/highwayman/mount_reaver
	name = "Mount Reaver"
	job = "Mount Reaver"
	threat_point = THREAT_TOUGH
	statpack = /datum/npc_statpack/line/t2
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/leather/iron_bracers,
		/datum/npc_loadout/kit/bandit_flavor/mount_reaver,
		/datum/npc_loadout/weapon/bandit_melee,
	)

/datum/npc_archetype/highwayman/archer
	name = "Highwayman Archer"
	job = "Highwayman Archer"
	statpack = /datum/npc_statpack/marksman/t1
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_EXPERT)
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/armor/light/bandit/archer,
		/datum/npc_loadout/weapon/bandit_bow,
	)
	ai_controller = /datum/ai_controller/human_npc/archer

/datum/npc_archetype/highwayman/light
	name = "Highwayman Cutpurse"
	job = "Highwayman Cutpurse"
	statpack = /datum/npc_statpack/light/t1
	armor_training = ARMOR_CLASS_LIGHT
	melee = SKILL_LEVEL_JOURNEYMAN
	skills = list(
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/armor/light/bandit,
		/datum/npc_loadout/weapon/bandit_swift,
	)

/datum/npc_archetype/highwayman/crossbowman
	name = "Highwayman Crossbowman"
	job = "Highwayman Crossbowman"
	statpack = /datum/npc_statpack/line/t1
	skills = list(/datum/skill/combat/crossbows = SKILL_LEVEL_EXPERT)
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/armor/medium/bandit_line/crossbowman,
		/datum/npc_loadout/weapon/bandit_crossbow,
	)
	ai_controller = /datum/ai_controller/human_npc/archer

/datum/npc_archetype/highwayman/bulwark
	name = "Highwayman Bulwark"
	job = "Highwayman Bulwark"
	threat_point = THREAT_TOUGH
	loadouts = list(
		/datum/npc_loadout/armor/medium/bandit_line,
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/weapon/bandit_melee,
		/datum/npc_loadout/kit/bandit_bulwark,
	)

/datum/npc_archetype/highwayman/road_knight
	name = "Road Knight"
	job = "Road Knight"
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/line/t3
	armor_training = ARMOR_CLASS_HEAVY
	traits = list(TRAIT_BADTRAINER)
	brawl = SKILL_LEVEL_JOURNEYMAN
	skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor/road_knight,
		/datum/npc_loadout/armor/heavy/iron_chain/iron_plate,
		/datum/npc_loadout/weapon/road_knight,
	)

/datum/npc_archetype/highwayman/sharpshooter
	name = "Highwayman Sharpshooter"
	job = "Highwayman Sharpshooter"
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/marksman/t3
	armor_training = ARMOR_CLASS_HEAVY
	traits = list(TRAIT_BADTRAINER)
	skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/bows = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor/sharpshooter,
		/datum/npc_loadout/armor/heavy/iron_chain/cuirass/open_helm,
		/datum/npc_loadout/weapon/sharpshooter_bow,
	)
	ai_controller = /datum/ai_controller/human_npc/archer

/datum/npc_archetype/highwayman/caster
	abstract_type = /datum/npc_archetype/highwayman/caster
	patron = NPC_MAGE_PATRONS
	joins_cabal = FALSE
	threat_point = THREAT_HIGH + THREAT_CASTER_PREMIUM
	statpack = /datum/npc_statpack/caster/t1
	armor_training = ARMOR_CLASS_LIGHT
	ai_controller = /datum/ai_controller/human_npc/caster

/datum/npc_archetype/highwayman/caster/mixed
	name = "Highwayman Mage"
	variants = list(
		/datum/npc_archetype/highwayman/caster/pyromancer = 1,
		/datum/npc_archetype/highwayman/caster/fulgurmancer = 1,
		/datum/npc_archetype/highwayman/caster/geomancer = 1,
		/datum/npc_archetype/highwayman/caster/telomancer = 1,
		/datum/npc_archetype/highwayman/caster/cryomancer = 1,
		/datum/npc_archetype/highwayman/caster/ferramancer = 1,
	)

/datum/npc_archetype/highwayman/caster/pyromancer
	name = "Highwayman Pyromancer"
	job = "Highwayman Pyromancer"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/caster/pyromancer,
	)

/datum/npc_archetype/highwayman/caster/fulgurmancer
	name = "Highwayman Fulgurmancer"
	job = "Highwayman Fulgurmancer"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/caster/fulgurmancer,
	)

/datum/npc_archetype/highwayman/caster/geomancer
	name = "Highwayman Geomancer"
	job = "Highwayman Geomancer"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/caster/geomancer,
	)

/datum/npc_archetype/highwayman/caster/telomancer
	name = "Highwayman Telomancer"
	job = "Highwayman Telomancer"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/caster/telomancer,
	)

/datum/npc_archetype/highwayman/caster/cryomancer
	name = "Highwayman Cryomancer"
	job = "Highwayman Cryomancer"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/caster/cryomancer,
	)

/datum/npc_archetype/highwayman/caster/ferramancer
	name = "Highwayman Ferramancer"
	job = "Highwayman Ferramancer"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/caster/ferramancer,
	)
	ai_controller = /datum/ai_controller/human_npc/caster/melee

/datum/npc_archetype/highwayman/caster/magister
	tactics = NPC_TACTICS_TRAINED
	name = "Highwayman Magister"
	job = "Highwayman Magister"
	threat_point = THREAT_DANGEROUS_PLUS + THREAT_CASTER_PREMIUM
	statpack = /datum/npc_statpack/caster/t2
	magic = SKILL_LEVEL_EXPERT
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		list(
			/datum/npc_loadout/kit/caster/pyromancer = 1,
			/datum/npc_loadout/kit/caster/fulgurmancer = 1,
			/datum/npc_loadout/kit/caster/geomancer = 1,
			/datum/npc_loadout/kit/caster/telomancer = 1,
			/datum/npc_loadout/kit/caster/cryomancer = 1,
		),
		/datum/npc_loadout/kit/caster_magister,
	)

/datum/npc_archetype/highwayman/spellblade
	abstract_type = /datum/npc_archetype/highwayman/spellblade
	patron = NPC_MAGE_PATRONS
	joins_cabal = FALSE
	threat_point = THREAT_TOUGH + THREAT_CASTER_PREMIUM + THREAT_SPELLBLADE_PREMIUM
	statpack = /datum/npc_statpack/spellblade/t2
	armor_training = ARMOR_CLASS_LIGHT
	melee = SKILL_LEVEL_JOURNEYMAN
	ai_controller = /datum/ai_controller/human_npc/caster/melee

/datum/npc_archetype/highwayman/spellblade/mixed
	name = "Highwayman Spellblade"
	variants = list(
		/datum/npc_archetype/highwayman/spellblade/blade = 1,
		/datum/npc_archetype/highwayman/spellblade/phalangite = 1,
		/datum/npc_archetype/highwayman/spellblade/macebearer = 1,
		/datum/npc_archetype/highwayman/spellblade/spellfist = 1,
	)

/datum/npc_archetype/highwayman/spellblade/blade
	name = "Highwayman Spellblade (Blade)"
	job = "Highwayman Spellblade"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/spellblade/blade,
	)

/datum/npc_archetype/highwayman/spellblade/phalangite
	name = "Highwayman Spellblade (Phalangite)"
	job = "Highwayman Phalangite"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/spellblade/phalangite,
	)

/datum/npc_archetype/highwayman/spellblade/macebearer
	name = "Highwayman Spellblade (Macebearer)"
	job = "Highwayman Macebearer"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/spellblade/macebearer,
	)

/datum/npc_archetype/highwayman/spellblade/spellfist
	name = "Highwayman Spellblade (Spellfist)"
	job = "Highwayman Spellfist"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		list(
			/datum/npc_loadout/kit/spellblade/spellfist/katar = 1,
			/datum/npc_loadout/kit/spellblade/spellfist/knuckles = 1,
		),
	)

/datum/npc_archetype/highwayman/spellblade/champion
	abstract_type = /datum/npc_archetype/highwayman/spellblade/champion
	tactics = NPC_TACTICS_TRAINED
	name = "Highwayman Spellblade Champion"
	job = "Highwayman Spellblade Champion"
	threat_point = THREAT_DANGEROUS + THREAT_CASTER_PREMIUM + THREAT_SPELLBLADE_PREMIUM
	statpack = /datum/npc_statpack/spellblade/t3
	armor_training = ARMOR_CLASS_MEDIUM
	melee = SKILL_LEVEL_EXPERT
	magic = SKILL_LEVEL_EXPERT

/datum/npc_archetype/highwayman/spellblade/champion/mixed
	variants = list(
		/datum/npc_archetype/highwayman/spellblade/champion/blade = 2,
		/datum/npc_archetype/highwayman/spellblade/champion/phalangite = 2,
		/datum/npc_archetype/highwayman/spellblade/champion/macebearer = 2,
		/datum/npc_archetype/highwayman/spellblade/champion/spellfist = 2,
	)

/datum/npc_archetype/highwayman/spellblade/champion/blade
	name = "Highwayman Spellblade Champion (Blade)"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/spellblade/blade,
		/datum/npc_loadout/kit/spellblade_champion,
		/datum/npc_loadout/weapon/spellblade_boss/blade,
	)

/datum/npc_archetype/highwayman/spellblade/champion/phalangite
	name = "Highwayman Spellblade Champion (Phalangite)"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/spellblade/phalangite,
		/datum/npc_loadout/kit/spellblade_champion,
		/datum/npc_loadout/weapon/spellblade_boss/phalangite,
	)

/datum/npc_archetype/highwayman/spellblade/champion/macebearer
	name = "Highwayman Spellblade Champion (Macebearer)"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/spellblade/macebearer,
		/datum/npc_loadout/kit/spellblade_champion,
		/datum/npc_loadout/weapon/spellblade_boss/macebearer,
	)

/datum/npc_archetype/highwayman/spellblade/champion/spellfist
	name = "Highwayman Spellblade Champion (Spellfist)"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		list(
			/datum/npc_loadout/kit/spellblade/spellfist/katar/expert = 1,
			/datum/npc_loadout/kit/spellblade/spellfist/knuckles/expert = 1,
		),
		/datum/npc_loadout/kit/spellblade_champion,
	)

/datum/npc_archetype/highwayman/caster/boss
	tactics = NPC_TACTICS_TRAINED
	abstract_type = /datum/npc_archetype/highwayman/caster/boss
	threat_point = THREAT_ELITE + THREAT_CASTER_PREMIUM
	statpack = /datum/npc_statpack/caster/t4
	magic = SKILL_LEVEL_EXPERT

/datum/npc_archetype/highwayman/caster/boss/mixed
	name = "Highwayman Boss Mage"
	variants = list(
		/datum/npc_archetype/highwayman/caster/boss/pyromancer = 1,
		/datum/npc_archetype/highwayman/caster/boss/fulgurmancer = 1,
		/datum/npc_archetype/highwayman/caster/boss/geomancer = 1,
		/datum/npc_archetype/highwayman/caster/boss/telomancer = 1,
		/datum/npc_archetype/highwayman/caster/boss/cryomancer = 1,
		/datum/npc_archetype/highwayman/caster/boss/ferramancer = 1,
	)

/datum/npc_archetype/highwayman/caster/boss/pyromancer
	name = "Highwayman Boss Mage (Pyromancer)"
	job = "Highwayman Pyromancer"
	default_ward = /datum/action/cooldown/spell/conjure_arcyne_ward/dragonhide
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/caster/pyromancer,
		/datum/npc_loadout/kit/caster_magister,
		/datum/npc_loadout/kit/caster_boss,
	)

/datum/npc_archetype/highwayman/caster/boss/fulgurmancer
	name = "Highwayman Boss Mage (Fulgurmancer)"
	job = "Highwayman Fulgurmancer"
	default_ward = /datum/action/cooldown/spell/conjure_arcyne_ward/dragonhide
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/caster/fulgurmancer,
		/datum/npc_loadout/kit/caster_magister,
		/datum/npc_loadout/kit/caster_boss,
	)

/datum/npc_archetype/highwayman/caster/boss/geomancer
	name = "Highwayman Boss Mage (Geomancer)"
	job = "Highwayman Geomancer"
	default_ward = /datum/action/cooldown/spell/conjure_arcyne_ward/crystalhide
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/caster/geomancer,
		/datum/npc_loadout/kit/caster_magister,
		/datum/npc_loadout/kit/caster_boss,
	)

/datum/npc_archetype/highwayman/caster/boss/telomancer
	name = "Highwayman Boss Mage (Telomancer)"
	job = "Highwayman Telomancer"
	default_ward = /datum/action/cooldown/spell/conjure_arcyne_ward/crystalhide
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/caster/telomancer,
		/datum/npc_loadout/kit/caster_magister,
		/datum/npc_loadout/kit/caster_boss,
	)

/datum/npc_archetype/highwayman/caster/boss/cryomancer
	name = "Highwayman Boss Mage (Cryomancer)"
	job = "Highwayman Cryomancer"
	default_ward = /datum/action/cooldown/spell/conjure_arcyne_ward/crystalhide
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/caster/cryomancer,
		/datum/npc_loadout/kit/caster_magister,
		/datum/npc_loadout/kit/caster_boss,
	)

/datum/npc_archetype/highwayman/caster/boss/ferramancer
	name = "Highwayman Boss Mage (Ferramancer)"
	job = "Highwayman Ferramancer"
	default_ward = /datum/action/cooldown/spell/conjure_arcyne_ward/crystalhide
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/caster/ferramancer,
		/datum/npc_loadout/kit/caster_magister/ferramancer,
		/datum/npc_loadout/kit/caster_boss,
	)

/datum/npc_archetype/highwayman/spellblade/boss
	tactics = NPC_TACTICS_TRAINED
	abstract_type = /datum/npc_archetype/highwayman/spellblade/boss
	threat_point = THREAT_ELITE + THREAT_CASTER_PREMIUM + THREAT_SPELLBLADE_PREMIUM
	statpack = /datum/npc_statpack/racial_base
	stat_modifiers = list("strength" = 1, "intelligence" = 1, "perception" = 1, "constitution" = 1, "willpower" = 2)
	player_statpack = /datum/statpack/physical/tactician
	armor_training = ARMOR_CLASS_MEDIUM
	melee = SKILL_LEVEL_EXPERT
	magic = SKILL_LEVEL_EXPERT

/datum/npc_archetype/highwayman/spellblade/boss/mixed
	name = "Highwayman Boss Spellblade"
	variants = list(
		/datum/npc_archetype/highwayman/spellblade/boss/blade = 1,
		/datum/npc_archetype/highwayman/spellblade/boss/phalangite = 1,
		/datum/npc_archetype/highwayman/spellblade/boss/macebearer = 1,
		/datum/npc_archetype/highwayman/spellblade/boss/spellfist = 1,
	)

/datum/npc_archetype/highwayman/spellblade/boss/blade
	name = "Highwayman Boss Spellblade (Blade)"
	job = "Highwayman Spellblade"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/spellblade/blade,
		/datum/npc_loadout/kit/spellblade_champion,
		/datum/npc_loadout/weapon/spellblade_boss/blade,
	)

/datum/npc_archetype/highwayman/spellblade/boss/phalangite
	name = "Highwayman Boss Spellblade (Phalangite)"
	job = "Highwayman Phalangite"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/spellblade/phalangite,
		/datum/npc_loadout/kit/spellblade_champion,
		/datum/npc_loadout/weapon/spellblade_boss/phalangite,
	)

/datum/npc_archetype/highwayman/spellblade/boss/macebearer
	name = "Highwayman Boss Spellblade (Macebearer)"
	job = "Highwayman Macebearer"
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		/datum/npc_loadout/kit/spellblade/macebearer,
		/datum/npc_loadout/kit/spellblade_champion,
		/datum/npc_loadout/weapon/spellblade_boss/macebearer,
	)

/datum/npc_archetype/highwayman/spellblade/boss/spellfist
	name = "Highwayman Boss Spellblade (Spellfist)"
	job = "Highwayman Spellfist"
	stat_modifiers = list("strength" = 2, "willpower" = 1, "constitution" = 2)
	player_statpack = /datum/statpack/physical/trained
	brawl = SKILL_LEVEL_EXPERT
	loadouts = list(
		/datum/npc_loadout/kit/bandit_flavor,
		list(
			/datum/npc_loadout/kit/spellblade/spellfist/katar/expert = 1,
			/datum/npc_loadout/kit/spellblade/spellfist/knuckles/expert = 1,
		),
		/datum/npc_loadout/kit/spellblade_champion,
	)

//** BODY **//

/datum/npc_body/northern_commoner/soldier/highwayman
	voice = /datum/npc_voice/bandit

/datum/npc_body/northern_commoner/soldier/highwayman/get_head_sellprice()
	return HEAD_BOUNTY_HIGHWAYMAN

//** FLAVOR **//

/datum/npc_loadout/kit/bandit_flavor
	shoes = list(
		/obj/item/clothing/shoes/roguetown/boots/leather,
		/obj/item/clothing/shoes/roguetown/boots,
	)
	belt = list(
		/obj/item/storage/belt/rogue/leather/rope = 90,
		/obj/item/storage/belt/rogue/leather/tossbelt/blade/iron = 10,
	)
	neck = list(
		/obj/item/clothing/neck/roguetown/coif = 49,
		/obj/item/clothing/neck/roguetown/leather = 49,
		/obj/item/storage/belt/rogue/pouch/bombs = 2,
	)
	cloak = list(
		/obj/item/clothing/cloak/raincloak/furcloak/brown = 3,
		/obj/item/clothing/cloak/raincloak/red = 3,
		/obj/item/clothing/cloak/raincloak/green = 3,
		/obj/item/clothing/cloak/raincloak/blue = 3,
		/obj/item/clothing/cloak/raincloak/brown = 3,
		NPC_NOTHING = 35,
	)
	mask = list(
		/obj/item/clothing/mask/rogue/ragmask/red = 1,
		/obj/item/clothing/mask/rogue/ragmask/black = 1,
		/obj/item/clothing/mask/rogue/facemask/padded/shoddy = 4,
	)
	head = list(
		/obj/item/clothing/head/roguetown/helmet/leather = 20,
		/obj/item/clothing/head/roguetown/helmet/leather/volfhelm = 15,
		/obj/item/clothing/head/roguetown/helmet/kettle/iron = 15,
		/obj/item/clothing/head/roguetown/helmet/skullcap = 15,
		/obj/item/clothing/head/roguetown/helmet/sallet/iron = 10,
		/obj/item/clothing/head/roguetown/menacing/bandit = 5,
		/obj/item/clothing/head/roguetown/armingcap = 5,
		NPC_NOTHING = 15,
	)

/datum/npc_loadout/kit/bandit_flavor/mount_reaver
	mask = /obj/item/clothing/mask/rogue/ragmask/black
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	belt = list(
		/obj/item/storage/belt/rogue/leather/rope = 77,
		/obj/item/storage/belt/rogue/leather/tossbelt/blade/iron = 23,
	)

// Applied last so it overwrites bandit_flavor's head and neck rolls.
/datum/npc_loadout/kit/bandit_bulwark
	statpack = /datum/npc_statpack/heavy/t2
	clear_slots = list("l_hand", "r_hand")
	skills = list(/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN)
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	armor = list(
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron = 60,
		/obj/item/clothing/suit/roguetown/armor/chainmail/iron = 40,
	)
	head = list(
		/obj/item/clothing/head/roguetown/helmet/sallet/visored/iron = 40,
		/obj/item/clothing/head/roguetown/helmet/bascinet/iron/aventail = 35,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/iron = 25,
	)
	neck = list(
		/obj/item/clothing/neck/roguetown/chaincoif/iron = 50,
		/obj/item/clothing/neck/roguetown/coif/heavypadding = 30,
		/obj/item/clothing/neck/roguetown/bevor/iron = 20,
	)
	pants = list(
		/obj/item/clothing/under/roguetown/chainlegs/iron/kilt = 45,
		/obj/item/clothing/under/roguetown/splintlegs = 30,
		/obj/item/clothing/under/roguetown/heavy_leather_pants = 25,
	)
	mask = list(
		/obj/item/clothing/mask/rogue/facemask = 35,
		/obj/item/clothing/mask/rogue/ragmask/black = 30,
		/obj/item/clothing/mask/rogue/skullmask = 20,
		NPC_NOTHING = 15,
	)
	weapons = list(
		list(/obj/item/rogueweapon/mace, /obj/item/rogueweapon/shield/tower, 90),
		list(/obj/item/rogueweapon/mace/warhammer, /obj/item/rogueweapon/shield/tower, 85),
		list(/obj/item/rogueweapon/mace/cudgel, /obj/item/rogueweapon/shield/tower, 90),
		list(/obj/item/rogueweapon/flail, /obj/item/rogueweapon/shield/wood, 80),
	)

/datum/npc_loadout/kit/bandit_flavor/road_knight
	cloak = /obj/item/clothing/cloak/raincloak/furcloak/brown
	beltr = /obj/item/reagent_containers/glass/bottle/waterskin/water
	beltl = /obj/item/flashlight/flare/torch/lantern/prelit
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot,
		/obj/item/natural/whetstone,
	)

/datum/npc_loadout/kit/bandit_flavor/sharpshooter
	cloak = /obj/item/clothing/cloak/raincloak/green

//** WEAPONS **//

/datum/npc_loadout/weapon/bandit_melee
	weapons = list(
		list(/obj/item/rogueweapon/sword/short/iron, /obj/item/rogueweapon/shield/wood, 45),
		list(/obj/item/rogueweapon/sword/short, /obj/item/rogueweapon/shield/wood, 45),
		list(/obj/item/rogueweapon/mace/cudgel, /obj/item/rogueweapon/shield/wood, 25),
		list(/obj/item/rogueweapon/sword/falchion/militia, /obj/item/rogueweapon/shield/wood, 20),
		list(/obj/item/rogueweapon/pick/militia, /obj/item/rogueweapon/shield/buckler, 35),
		list(/obj/item/rogueweapon/greataxe/militia),
		list(/obj/item/rogueweapon/woodstaff/militia),
		list(/obj/item/rogueweapon/huntingknife/idagger, /obj/item/rogueweapon/shield/buckler, 65),
	)

/datum/npc_loadout/weapon/bandit_swift
	weapons = list(
		list(/obj/item/rogueweapon/huntingknife/idagger, /obj/item/rogueweapon/huntingknife/idagger, 60),
		list(/obj/item/rogueweapon/sword/sabre/iron, /obj/item/rogueweapon/huntingknife/idagger, 45),
		list(/obj/item/rogueweapon/sword/short/iron, /obj/item/rogueweapon/shield/buckler, 50),
		list(/obj/item/rogueweapon/sword/short/iron, /obj/item/rogueweapon/huntingknife/idagger, 55),
	)

/datum/npc_loadout/weapon/bandit_bow
	r_hand = /obj/item/rogueweapon/sword/short/iron
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow
	backl = /obj/item/quiver/randomfill/highwayman

/datum/npc_loadout/weapon/bandit_crossbow
	r_hand = /obj/item/rogueweapon/huntingknife/idagger
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/iron
	backl = /obj/item/quiver/bolt/npc

/datum/npc_loadout/weapon/road_knight
	r_hand = /obj/item/rogueweapon/sword/iron
	l_hand = /obj/item/rogueweapon/shield/heater

/datum/npc_loadout/weapon/sharpshooter_bow
	beltr = /obj/item/rogueweapon/sword/short/iron
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow
	backl = /obj/item/quiver/randomfill/reaver
