//** ARCHETYPES **//

/datum/npc_archetype/rogue_naledi
	abstract_type = /datum/npc_archetype/rogue_naledi
	job = "Rogue Naledi"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_HIGH
	name_culture = /datum/name_culture/naledi
	body = /datum/npc_body/northern_commoner/soldier/rogue_naledi
	patron = /datum/patron/old_god
	carries_pouch = TRUE
	statpack = /datum/npc_statpack/line/t1
	armor_training = ARMOR_CLASS_MEDIUM
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/rogue_naledi/soldier
	name = "Rogue Naledi Ralindi"
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_naledi,
		/datum/npc_loadout/weapon/rogue_naledi_soldier,
	)

/datum/npc_archetype/rogue_naledi/levy
	name = "Rogue Naledi Ghafir"
	threat_point = THREAT_MODERATE
	tactics = NPC_TACTICS_BASIC
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_naledi_levy,
		/datum/npc_loadout/weapon/rogue_naledi_levy,
	)

/datum/npc_archetype/rogue_naledi/shieldman
	name = "Rogue Naledi Ralindi Shieldbearer"
	threat_point = THREAT_TOUGH
	statpack = /datum/npc_statpack/line/t2
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_naledi_shieldman,
		/datum/npc_loadout/weapon/rogue_naledi_shield,
	)

/datum/npc_archetype/rogue_naledi/archer
	name = "Rogue Naledi Ralindi Archer"
	statpack = /datum/npc_statpack/marksman/t2
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_naledi,
		/datum/npc_loadout/weapon/rogue_naledi_bow,
	)

/datum/npc_archetype/rogue_naledi/caster
	name = "Rogue Naledi Warscholar"
	threat_point = THREAT_HIGH + THREAT_CASTER_PREMIUM
	statpack = /datum/npc_statpack/caster/t1
	armor_training = ARMOR_CLASS_LIGHT
	ai_controller = /datum/ai_controller/human_npc/caster
	skills = list(/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_naledi_warscholar,
		list(
			/datum/npc_loadout/kit/rogue_naledi_warscholar/pyromancer = 1,
			/datum/npc_loadout/kit/rogue_naledi_warscholar/fulgurmancer = 1,
		),
	)

/datum/npc_archetype/rogue_naledi/elite
	name = "Rogue Naledi Bilamak"
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/light/t3
	armor_training = ARMOR_CLASS_LIGHT
	custom_fit_kit = TRUE
	melee = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT)
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_naledi_elite,
		/datum/npc_loadout/weapon/rogue_naledi_elite,
	)

/datum/npc_archetype/rogue_naledi/pontifex
	name = "Rogue Naledi Pontifex"
	threat_point = THREAT_DANGEROUS + THREAT_CASTER_PREMIUM + THREAT_SPELLBLADE_PREMIUM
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
		/datum/npc_loadout/armor/light/rogue_naledi_pontifex,
		/datum/npc_loadout/weapon/pontifex/katar,
	)

/datum/npc_archetype/infamous/naledi/hierophant/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("intelligence" = 2, "willpower" = 1, "speed" = 1, "constitution" = -1)

/datum/npc_archetype/infamous/naledi/pontifex/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("constitution" = 2, "strength" = 1, "willpower" = 1)

//** BODY **//

/datum/npc_body/northern_commoner/soldier/rogue_naledi
	voice = /datum/npc_voice/bandit/naledi
	languages = list(/datum/language/celestial)
	species_pool = NPC_NALEDI_SPECIES
	species_taurs = list(/datum/species/demihuman = /obj/item/bodypart/taur/lamia)
	species_taur_chance = NPC_NALEDI_LAMIA_CHANCE
	species_taur_colors = NPC_LAMIA_COLORS

//** ARMOR **//

/datum/npc_loadout/armor/light/rogue_naledi_levy
	custom_fit_slots = list("head", "mask", "armor", "shirt", "shoes", "belt")
	head = /obj/item/clothing/head/roguetown/helmet/leather
	head_aesthetic = /obj/item/clothing/head/roguetown/turban
	mask = /obj/item/clothing/mask/rogue/ragmask/black
	neck = /obj/item/clothing/neck/roguetown/leather
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt
	gloves = /obj/item/clothing/gloves/roguetown/bandages
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/shalal
	belt = /obj/item/storage/belt/rogue/leather/shalal
	id = /obj/item/clothing/neck/roguetown/psicross/naledi

/datum/npc_loadout/armor/light/rogue_naledi
	custom_fit_slots = list("head", "mask", "armor", "shirt", "shoes", "belt")
	head = /obj/item/clothing/head/roguetown/roguehood/shalal/hijab/raneshen/naledi
	mask = /obj/item/clothing/head/roguetown/roguehood/shalal/naledi
	neck = /obj/item/clothing/neck/roguetown/leather
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hierophant/civilian/naledi
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt
	gloves = /obj/item/clothing/gloves/roguetown/leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/shalal
	belt = /obj/item/storage/belt/rogue/leather/shalal
	id = /obj/item/clothing/neck/roguetown/psicross/naledi

/datum/npc_loadout/armor/light/rogue_naledi_shieldman
	custom_fit_slots = list("head", "mask", "armor", "shirt", "shoes", "belt")
	head = /obj/item/clothing/head/roguetown/helmet/skullcap
	head_aesthetic = /obj/item/clothing/head/roguetown/turban
	mask = /obj/item/clothing/mask/rogue/ragmask/black
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	armor = /obj/item/clothing/suit/roguetown/armor/plate/scale/iron
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hierophant/civilian/naledi
	gloves = /obj/item/clothing/gloves/roguetown/leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/shalal
	belt = /obj/item/storage/belt/rogue/leather/shalal
	id = /obj/item/clothing/neck/roguetown/psicross/naledi

/datum/npc_loadout/armor/light/rogue_naledi_warscholar
	custom_fit_slots = list("head", "mask", "armor", "shirt", "shoes", "belt")
	head = /obj/item/clothing/head/roguetown/roguehood/shalal/hijab/raneshen/naledi
	mask = /obj/item/clothing/head/roguetown/roguehood/shalal/naledi
	neck = /obj/item/clothing/neck/roguetown/leather
	cloak = /obj/item/clothing/suit/roguetown/shirt/robe/white
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	gloves = /obj/item/clothing/gloves/roguetown/bandages
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/sandals
	belt = /obj/item/storage/belt/rogue/leather/shalal
	id = /obj/item/clothing/neck/roguetown/psicross/naledi

/datum/npc_loadout/armor/light/rogue_naledi_elite
	head = /obj/item/clothing/head/roguetown/helmet/skullcap
	head_aesthetic = /obj/item/clothing/head/roguetown/turban/naledi
	mask = /obj/item/clothing/mask/rogue/ragmask/black
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	cloak = /obj/item/clothing/cloak/half/naledi
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hierophant/civilian/naledi
	gloves = /obj/item/clothing/gloves/roguetown/angle
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	belt = /obj/item/storage/belt/rogue/leather/shalal
	id = /obj/item/clothing/neck/roguetown/psicross/naledi

/datum/npc_loadout/armor/light/rogue_naledi_pontifex
	head = /obj/item/clothing/head/roguetown/roguehood/pontifex
	mask = /obj/item/clothing/mask/rogue/lordmask/naledi/lesser
	neck = /obj/item/clothing/neck/roguetown/leather
	cloak = /obj/item/clothing/suit/roguetown/shirt/robe/pointfex
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/pontifex
	gloves = /obj/item/clothing/gloves/roguetown/bandages/pontifex
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/trou/leather/pontifex
	shoes = /obj/item/clothing/shoes/roguetown/shalal
	belt = /obj/item/storage/belt/rogue/leather/shalal
	id = /obj/item/clothing/neck/roguetown/psicross/naledi

//** WEAPONS **//

/datum/npc_loadout/weapon/rogue_naledi_levy
	r_hand = /obj/item/rogueweapon/spear/assegai/iron

/datum/npc_loadout/weapon/rogue_naledi_soldier
	weapons = list(
		list(/obj/item/rogueweapon/sword/sabre/iron),
		list(/obj/item/rogueweapon/sword/sabre/bronzekhopesh),
		list(/obj/item/rogueweapon/sword/long/shotel/iron),
		list(/obj/item/rogueweapon/spear/assegai/iron),
	)

/datum/npc_loadout/weapon/rogue_naledi_shield
	weapons = list(
		list(/obj/item/rogueweapon/spear/assegai/iron, /obj/item/rogueweapon/shield/iron),
		list(/obj/item/rogueweapon/sword/sabre/bronzekhopesh, /obj/item/rogueweapon/shield/iron),
	)

/datum/npc_loadout/weapon/rogue_naledi_bow
	r_hand = /obj/item/rogueweapon/sword/sabre/iron
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve
	backl = /obj/item/quiver/npc

/datum/npc_loadout/weapon/rogue_naledi_elite
	r_hand = /obj/item/rogueweapon/sword/sabre/dec

/datum/npc_loadout/kit/rogue_naledi_warscholar
	abstract_type = /datum/npc_loadout/kit/rogue_naledi_warscholar
	r_hand = /obj/item/rogueweapon/woodstaff/implement

/datum/npc_loadout/kit/rogue_naledi_warscholar/pyromancer
	magic_aspects = list(/datum/magic_aspect/pyromancy)

/datum/npc_loadout/kit/rogue_naledi_warscholar/fulgurmancer
	magic_aspects = list(/datum/magic_aspect/fulgurmancy)
