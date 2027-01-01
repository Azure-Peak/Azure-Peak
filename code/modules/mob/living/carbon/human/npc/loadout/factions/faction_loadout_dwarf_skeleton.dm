//** ARCHETYPES **//

/datum/npc_archetype/dwarfskeleton
	abstract_type = /datum/npc_archetype/dwarfskeleton
	job = "Dwarf Skeleton"
	category = FACTION_DUNDEAD
	faction_tag = "undead"
	stat_modifiers = list("constitution" = -2, "willpower" = 2, "intelligence" = -6)
	tactics = NPC_TACTICS_NONE

/datum/npc_archetype/dwarfskeleton/warrior
	name = "Dwarf Skeleton"
	threat_point = THREAT_ELITE
	statpack = /datum/npc_statpack/line/t3
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/kit/dwarf_skeleton,
		/datum/npc_loadout/weapon/dwarf_skeleton,
	)

/datum/npc_archetype/dwarfskeleton/knight
	name = "Dwarf Skeleton Knight"
	name_culture = /datum/name_culture/dwarven
	threat_point = THREAT_ELITE
	statpack = /datum/npc_statpack/heavy/t4
	melee = SKILL_LEVEL_EXPERT
	brawl = SKILL_LEVEL_EXPERT
	survival = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/kit/dwarf_skeleton/knight,
		/datum/npc_loadout/weapon/dwarf_skeleton/knight,
	)

/datum/npc_archetype/dwarfskeleton/smith
	name = "Giant Skeleton Smith"
	name_culture = /datum/name_culture/dwarven
	job = "Giant Skeleton Smith"
	threat_point = THREAT_ELITE
	statpack = /datum/npc_statpack/heavy/t4
	stat_modifiers = list("strength" = 2, "willpower" = 2, "intelligence" = -6)
	tactics = NPC_TACTICS_TRAINED
	custom_fit_kit = TRUE
	melee = SKILL_LEVEL_EXPERT
	brawl = SKILL_LEVEL_EXPERT
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_EXPERT
	loadouts = list(
		/datum/npc_loadout/kit/dwarf_skeleton_smith,
		/datum/npc_loadout/weapon/dwarf_skeleton_smith,
	)

/datum/npc_archetype/baroness
	name = "Baroness"
	job = "Baroness"
	category = FACTION_DUNDEAD
	faction_tag = "undead"
	threat_point = THREAT_APEX
	body = /datum/npc_body/mountain_dwarf/baroness
	statpack = /datum/npc_statpack/baroness
	tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/caster
	patron = /datum/patron/inhumen/zizo
	melee = SKILL_LEVEL_EXPERT
	brawl = SKILL_LEVEL_EXPERT
	magic = SKILL_LEVEL_EXPERT
	athletics = SKILL_LEVEL_EXPERT
	aspect_variant = "mastery"
	default_ward = null
	traits = list(TRAIT_CRITICAL_RESISTANCE, TRAIT_NOPAINSTUN, TRAIT_SILVER_WEAK, TRAIT_NOZIZORECRUIT)
	loadouts = list(
		/datum/npc_loadout/kit/baroness,
	)

/datum/npc_statpack/baroness
	strength = 14
	speed = 10
	constitution = 18
	willpower = 18
	perception = 16
	intelligence = 18

//** GEAR **//

/datum/npc_loadout/kit/baroness
	magic_aspects = list(
		/datum/magic_aspect/fulgurmancy,
		/datum/magic_aspect/cryomancy,
	)
	spells = list(/datum/action/cooldown/spell/baroness_summon)
	neck = /obj/item/clothing/neck/roguetown/ornateamulet
	cloak = /obj/item/clothing/cloak/raincloak/furcloak/black
	armor = /obj/item/clothing/suit/roguetown/shirt/robe/black
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	gloves = /obj/item/clothing/gloves/roguetown/angle
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	belt = /obj/item/storage/belt/rogue/leather/black
	r_hand = /obj/item/rogueweapon/woodstaff/implement/greater/ruby

/datum/npc_loadout/kit/dwarf_skeleton
	cloak = list(
		/obj/item/clothing/cloak/raincloak/furcloak/black = 50,
		/obj/item/clothing/cloak/raincloak/mortus = 50,
	)
	wrists = /obj/item/clothing/wrists/roguetown/bracers/copper
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/copper
	shirt = list(
		/obj/item/clothing/suit/roguetown/armor/gambeson = 54,
		/obj/item/clothing/suit/roguetown/armor/gambeson/heavy = 40,
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk = 6,
	)
	pants = list(
		/obj/item/clothing/under/roguetown/chainlegs/iron = 60,
		/obj/item/clothing/under/roguetown/heavy_leather_pants = 40,
	)
	head = list(
		/obj/item/clothing/head/roguetown/helmet = 50,
		/obj/item/clothing/head/roguetown/helmet/horned = 50,
	)
	neck = /obj/item/clothing/neck/roguetown/gorget
	mask = list(
		/obj/item/clothing/mask/rogue/facemask = 60,
		/obj/item/clothing/mask/rogue/facemask/copper = 36,
		/obj/item/clothing/mask/rogue/facemask/steel = 4,
	)
	shoes = list(
		/obj/item/clothing/shoes/roguetown/boots/maille/copper = 60,
		/obj/item/clothing/shoes/roguetown/boots/maille/bronze = 40,
	)
	gloves = list(
		/obj/item/clothing/gloves/roguetown/chain/iron = 90,
		/obj/item/clothing/gloves/roguetown/knuckles/bronze = 10,
	)

/datum/npc_loadout/kit/dwarf_skeleton/knight
	cloak = /obj/item/clothing/cloak/tabard/stabard/dungeon
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	armor = /obj/item/clothing/suit/roguetown/armor/plate/scale/iron
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	pants = /obj/item/clothing/under/roguetown/platelegs/iron
	head = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/iron
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/iron
	gloves = /obj/item/clothing/gloves/roguetown/plate/iron
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/kit/dwarf_skeleton_smith
	head = /obj/item/clothing/head/roguetown/helmet/heavy/dwarven/smith
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/dwarven/smith
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate/dwarven
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/platelegs/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/dwarven
	belt = /obj/item/storage/belt/rogue/leather
	beltl = /obj/item/rogueweapon/hammer/iron

//** WEAPONS **//

/datum/npc_loadout/weapon/dwarf_skeleton
	weapons = list(
		list(/obj/item/rogueweapon/spear/bronze),
		list(/obj/item/rogueweapon/sword/short/gladius, /obj/item/rogueweapon/shield/wood, 100),
	)

/datum/npc_loadout/weapon/dwarf_skeleton/knight
	weapons = list(
		list(/obj/item/rogueweapon/greataxe),
	)

/datum/npc_loadout/weapon/dwarf_skeleton_smith
	bound_weapons = list(/obj/item/rogueweapon/mace/maul/spiked)
	weapons = list(
		list(/obj/item/rogueweapon/mace/maul/spiked),
	)
