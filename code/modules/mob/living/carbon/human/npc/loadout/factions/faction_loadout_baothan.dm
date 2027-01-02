//** ARCHETYPES **//

/datum/npc_archetype/baothan
	abstract_type = /datum/npc_archetype/baothan
	job = "Baothan Cultist"
	category = FACTION_DUNDEAD
	faction_tag = "FACTION_DUNDEAD"
	origin = /datum/virtue/origin/azuria
	threat_point = THREAT_HIGH
	body = /datum/npc_body/northern_commoner/soldier/baothan
	patron = /datum/patron/inhumen/baotha
	carries_pouch = TRUE
	statpack = /datum/npc_statpack/light/t2
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_JOURNEYMAN

/datum/npc_archetype/baothan/cultist
	name = "Baothan Cultist"
	threat_point = THREAT_MODERATE
	tactics = NPC_TACTICS_BASIC
	statpack = /datum/npc_statpack/light/t1
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	combat_drug = /obj/item/reagent_containers/powder/spice
	loadouts = list(
		/datum/npc_loadout/armor/light/baothan_cultist,
		/datum/npc_loadout/weapon/baothan_cultist,
	)

/datum/npc_archetype/baothan/knifeman
	name = "Baothan Knifeman"
	combat_drug = /obj/item/reagent_containers/powder/moondust
	loadouts = list(
		/datum/npc_loadout/armor/light/baothan_knifeman,
		/datum/npc_loadout/weapon/baothan_knifeman,
	)

/datum/npc_archetype/baothan/spearman
	name = "Baothan Spearman"
	threat_point = THREAT_TOUGH
	statpack = /datum/npc_statpack/line/t2
	combat_drug = /obj/item/reagent_containers/powder/ozium
	loadouts = list(
		/datum/npc_loadout/armor/light/baothan_spearman,
		/datum/npc_loadout/weapon/baothan_spearman,
	)

/datum/npc_archetype/baothan/elite
	name = "Baothan Elite"
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/line/t3
	custom_fit_kit = TRUE
	melee = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER)
	combat_drug = /obj/item/reagent_containers/powder/herozium
	loadouts = list(
		/datum/npc_loadout/armor/light/baothan_elite,
		/datum/npc_loadout/weapon/baothan_spearman,
	)

/datum/npc_archetype/baothan/heretic
	name = "Baothan Heretic"
	job = "Baothan Heretic"
	threat_point = THREAT_DEADLY + THREAT_CASTER_PREMIUM
	tactics = NPC_TACTICS_TRAINED
	statpack = /datum/npc_statpack/light/t4
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	custom_fit_kit = TRUE
	armor_training = ARMOR_CLASS_MEDIUM
	melee = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER)
	skills = list(/datum/skill/magic/holy = SKILL_LEVEL_EXPERT)
	loadouts = list(
		/datum/npc_loadout/armor/light/baothan_elite,
		/datum/npc_loadout/kit/baothan_heretic,
		/datum/npc_loadout/weapon/baotha,
	)

/datum/npc_archetype/baothan/templar
	name = "Baothan Templar"
	job = "Baothan Templar"
	threat_point = THREAT_ELITE_PLUS
	tactics = NPC_TACTICS_TRAINED
	statpack = /datum/npc_statpack/light/t4
	stat_modifiers = list("strength" = 2)
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	custom_fit_kit = TRUE
	armor_training = ARMOR_CLASS_LIGHT
	melee = SKILL_LEVEL_EXPERT
	brawl = SKILL_LEVEL_EXPERT
	athletics = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER)
	combat_drug = /obj/item/reagent_containers/powder/moondust
	loadouts = list(
		/datum/npc_loadout/armor/luxplate/baotha,
		/datum/npc_loadout/kit/baotha_knight_flavor,
		/datum/npc_loadout/weapon/baotha,
	)

//** BODY **//

/datum/npc_body/northern_commoner/soldier/baothan
	voice = /datum/npc_voice/deranged_knight/baotha

/datum/npc_body/northern_commoner/soldier/baothan/get_head_sellprice()
	return HEAD_BOUNTY_HIGHWAYMAN

//** ARMOR **//

/datum/npc_loadout/armor/light/baothan_cultist
	id = /obj/item/clothing/neck/roguetown/psicross/inhumen/baotha/wood
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light/magenta
	pants = /obj/item/clothing/under/roguetown/tights/magenta
	shoes = /obj/item/clothing/shoes/roguetown/simpleshoes
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/baothan_knifeman
	head = /obj/item/clothing/head/roguetown/helmet/leather
	head_aesthetic = /obj/item/clothing/head/roguetown/roguehood/shalal/magenta
	neck = /obj/item/clothing/neck/roguetown/leather
	mask = /obj/item/clothing/mask/rogue/faceveil
	id = /obj/item/clothing/neck/roguetown/psicross/inhumen/baotha/wood
	armor = /obj/item/clothing/suit/roguetown/armor/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light/magenta
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/baothan_spearman
	head = /obj/item/clothing/head/roguetown/roguehood/studded/magenta
	id = /obj/item/clothing/neck/roguetown/psicross/inhumen/baotha/wood
	neck = /obj/item/clothing/neck/roguetown/leather
	cloak = /obj/item/clothing/cloak/cape/magenta
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/magenta
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/baothan_elite
	neck = /obj/item/clothing/neck/roguetown/coif/baotha
	id = /obj/item/clothing/neck/roguetown/psicross/inhumen/baotha/wood
	cloak = /obj/item/clothing/cloak/raincloak/magenta
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/baotha
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light/magenta
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/baotha
	pants = /obj/item/clothing/under/roguetown/skirt/baotha
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/kit/baothan_heretic
	miracle_tier = CLERIC_T3
	head = /obj/item/clothing/head/roguetown/roguehood/shalal/magenta
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/baotha

//** WEAPONS **//

/datum/npc_loadout/weapon/baothan_cultist
	r_hand = /obj/item/rogueweapon/huntingknife

/datum/npc_loadout/weapon/baothan_knifeman
	r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel

/datum/npc_loadout/weapon/baothan_spearman
	r_hand = /obj/item/rogueweapon/spear
