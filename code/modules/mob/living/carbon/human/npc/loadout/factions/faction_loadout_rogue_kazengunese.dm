//** ARCHETYPES **//

/datum/npc_archetype/rogue_kazengunese
	abstract_type = /datum/npc_archetype/rogue_kazengunese
	job = "Rogue Kazengunese"
	category = FACTION_BANDITS
	faction_tag = "bandits"
	threat_point = THREAT_HIGH
	name_culture = /datum/name_culture/kazengun
	body = /datum/npc_body/northern_commoner/soldier/rogue_kazengunese
	patron = NPC_EASTERN_PATRONS
	carries_pouch = TRUE
	statpack = /datum/npc_statpack/line/t1
	armor_training = ARMOR_CLASS_MEDIUM
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/rogue_kazengunese/spearman
	name = "Rogue Kazengunese Spearman"
	loadouts = list(
		/datum/npc_loadout/armor/medium/rogue_kazengunese,
		/datum/npc_loadout/weapon/rogue_kazengunese_spear,
	)

/datum/npc_archetype/rogue_kazengunese/levy
	name = "Rogue Kazengunese Levy"
	threat_point = THREAT_MODERATE
	tactics = NPC_TACTICS_BASIC
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_kazengunese_levy,
		/datum/npc_loadout/weapon/rogue_kazengunese_levy,
	)

/datum/npc_archetype/rogue_kazengunese/swordsman
	name = "Rogue Kazengunese Swordsman"
	threat_point = THREAT_TOUGH
	statpack = /datum/npc_statpack/line/t2
	loadouts = list(
		/datum/npc_loadout/armor/medium/rogue_kazengunese/masked,
		/datum/npc_loadout/weapon/rogue_kazengunese_sword,
	)

/datum/npc_archetype/rogue_kazengunese/archer
	name = "Rogue Kazengunese Archer"
	statpack = /datum/npc_statpack/marksman/t2
	ai_controller = /datum/ai_controller/human_npc/archer
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN)
	loadouts = list(
		/datum/npc_loadout/armor/medium/rogue_kazengunese,
		/datum/npc_loadout/weapon/rogue_kazengunese_bow,
	)

/datum/npc_archetype/rogue_kazengunese/elite
	name = "Rogue Kazengunese Heavy"
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/line/t3
	armor_training = ARMOR_CLASS_HEAVY
	custom_fit_kit = TRUE
	melee = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/rogue_kazengunese,
		/datum/npc_loadout/weapon/rogue_kazengunese_heavy,
	)

/datum/npc_archetype/rogue_kazengunese/assassin
	name = "Rogue Kazengunese Assassin"
	threat_point = THREAT_DANGEROUS
	statpack = /datum/npc_statpack/light/t3
	armor_training = ARMOR_CLASS_LIGHT
	custom_fit_kit = TRUE
	melee = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT)
	loadouts = list(
		/datum/npc_loadout/armor/light/rogue_kazengunese_assassin,
		/datum/npc_loadout/weapon/rogue_kazengunese_assassin,
	)

/datum/npc_archetype/infamous/hangyaku/rogue
	threat_point = THREAT_ELITE
	stat_modifiers = list("strength" = 1, "constitution" = 1, "willpower" = 1, "perception" = 1, "intelligence" = 1, "speed" = -1)

//** BODY **//

/datum/npc_body/northern_commoner/soldier/rogue_kazengunese
	voice = /datum/npc_voice/bandit/kazengunese
	languages = list(/datum/language/kazengunese)
	excluded_species = list(RACES_SMALL /datum/species/goblinp)

//** ARMOR **//

/datum/npc_loadout/armor/light/rogue_kazengunese_levy
	head = /obj/item/clothing/head/roguetown/helmet/leather
	head_aesthetic = /obj/item/clothing/head/roguetown/durag
	neck = /obj/item/clothing/neck/roguetown/leather
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/dark
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/eastshirt2
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather/black
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/light/rogue_kazengunese_assassin
	mask = /obj/item/clothing/mask/rogue/facemask/steel/kazengun
	neck = /obj/item/clothing/neck/roguetown/coif/heavypadding/black
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/black
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/black
	gloves = /obj/item/clothing/gloves/roguetown/eastgloves1
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/kazengun/black
	shoes = /obj/item/clothing/shoes/roguetown/armor/rumaclan
	belt = /obj/item/storage/belt/rogue/leather/tossbelt/blade/black/kazengun
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/medium/rogue_kazengunese
	custom_fit_slots = list("head", "mask", "armor", "pants", "shoes")
	head = /obj/item/clothing/head/roguetown/helmet/kettle/jingasa
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/haraate
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	gloves = /obj/item/clothing/gloves/roguetown/leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/kazengun
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced/kazengun
	belt = /obj/item/storage/belt/rogue/leather/black
	id = NPC_PATRON_AMULET

/datum/npc_loadout/armor/medium/rogue_kazengunese/masked
	mask = /obj/item/clothing/mask/rogue/facemask/steel/kazengun

/datum/npc_loadout/armor/heavy/rogue_kazengunese
	head = /obj/item/clothing/head/roguetown/helmet/heavy/kabuto
	mask = /obj/item/clothing/mask/rogue/facemask/steel/kazengun/full
	neck = /obj/item/clothing/neck/roguetown/gorget/steel/kazengun
	cloak = /obj/item/clothing/cloak/kazengun
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/samsibsa
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/plate/kote
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/kazengun
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced/kazengun
	belt = /obj/item/storage/belt/rogue/leather/black
	id = NPC_PATRON_AMULET

//** WEAPONS **//

/datum/npc_loadout/weapon/rogue_kazengunese_levy
	r_hand = /obj/item/rogueweapon/spear/militia

/datum/npc_loadout/weapon/rogue_kazengunese_spear
	scavenged_from = list(
		/obj/item/rogueweapon/spear/naginata = /obj/item/rogueweapon/spear,
	)
	beltl = /obj/item/rogueweapon/huntingknife
	r_hand = /obj/item/rogueweapon/spear/naginata

/datum/npc_loadout/weapon/rogue_kazengunese_sword
	weapons = list(
		list(/obj/item/rogueweapon/sword/long/kriegmesser/ssangsudo),
		list(/obj/item/rogueweapon/sword/short/kazengun),
	)
	bound_weapons = list(
		/obj/item/rogueweapon/sword/long/kriegmesser/ssangsudo,
		/obj/item/rogueweapon/sword/short/kazengun,
	)

/datum/npc_loadout/weapon/rogue_kazengunese_bow
	r_hand = /obj/item/rogueweapon/huntingknife
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve
	beltr = /obj/item/quiver/arrows

/datum/npc_loadout/weapon/rogue_kazengunese_assassin
	r_hand = /obj/item/rogueweapon/sword/short/kazengun
	l_hand = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun
	bound_weapons = list(
		/obj/item/storage/belt/rogue/leather/tossbelt/blade/black/kazengun,
		/obj/item/rogueweapon/sword/short/kazengun,
		/obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
	)

/datum/npc_loadout/weapon/rogue_kazengunese_heavy
	weapons = list(
		list(/obj/item/rogueweapon/greatsword/nodachi),
		list(/obj/item/rogueweapon/mace/goden/steel/kanabo),
	)
	bound_weapons = list(
		/obj/item/rogueweapon/greatsword/nodachi,
		/obj/item/rogueweapon/mace/goden/steel/kanabo,
	)
