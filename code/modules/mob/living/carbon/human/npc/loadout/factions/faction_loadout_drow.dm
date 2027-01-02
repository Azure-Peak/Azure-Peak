//** ARCHETYPES **//

/datum/npc_archetype/drow
	abstract_type = /datum/npc_archetype/drow
	job = "Drow Raider"
	category = FACTION_DROW
	faction_tag = "underdark"
	origin = /datum/virtue/origin/racial/underdark
	// Elven quickness, and hardier than the light role assumes since they raid rather than skirmish.
	stat_modifiers = list("speed" = 1, "constitution" = 2)
	melee = SKILL_LEVEL_EXPERT
	magic = SKILL_LEVEL_EXPERT
	brawl = SKILL_LEVEL_EXPERT
	survival = SKILL_LEVEL_APPRENTICE
	traits = list(TRAIT_DODGEEXPERT)

/datum/npc_archetype/drow/raider
	name = "Drow Raider"
	statpack = /datum/npc_statpack/light/t2
	loadouts = list(
		/datum/npc_loadout/armor/light/drow,
		/datum/npc_loadout/kit/drow_flavor,
		/datum/npc_loadout/weapon/drow_melee,
	)

/datum/npc_archetype/drow/raider/mixed
	name = "Drow Raider (Mixed)"
	variants = list(
		/datum/npc_archetype/drow/raider/apprentice = 30,
		/datum/npc_archetype/drow/archer/apprentice = 10,
		/datum/npc_archetype/drow/raider/journeyman = 30,
		/datum/npc_archetype/drow/archer/journeyman = 10,
		/datum/npc_archetype/drow/raider = 15,
		/datum/npc_archetype/drow/archer = 5,
	)

/datum/npc_archetype/drow/raider/apprentice
	name = "Drow Raider (Apprentice)"
	tactics = NPC_TACTICS_BASIC
	statpack = /datum/npc_statpack/line/t1
	stat_modifiers = null
	traits = null
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	loadouts = list(
		/datum/npc_loadout/armor/light/drow/apprentice,
		/datum/npc_loadout/kit/drow_flavor,
		/datum/npc_loadout/weapon/drow_melee/single,
	)

/datum/npc_archetype/drow/raider/journeyman
	name = "Drow Raider (Journeyman)"
	tactics = NPC_TACTICS_BASIC
	statpack = /datum/npc_statpack/line/t2
	stat_modifiers = list("speed" = 1)
	traits = null
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	loadouts = list(
		/datum/npc_loadout/armor/light/drow,
		/datum/npc_loadout/kit/drow_flavor,
		/datum/npc_loadout/weapon/drow_melee/single,
	)

/datum/npc_archetype/drow/archer
	name = "Drow Raider"
	statpack = /datum/npc_statpack/marksman/t2
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_EXPERT)
	loadouts = list(
		/datum/npc_loadout/armor/light/drow,
		/datum/npc_loadout/kit/drow_flavor/archer,
		/datum/npc_loadout/weapon/drow_bow,
	)
	ai_controller = /datum/ai_controller/human_npc/archer

/datum/npc_archetype/drow/archer/apprentice
	name = "Drow Archer (Apprentice)"
	tactics = NPC_TACTICS_BASIC
	statpack = /datum/npc_statpack/marksman/t1
	stat_modifiers = null
	traits = null
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_APPRENTICE)
	loadouts = list(
		/datum/npc_loadout/armor/light/drow/apprentice,
		/datum/npc_loadout/kit/drow_flavor/archer,
		/datum/npc_loadout/weapon/drow_bow,
	)

/datum/npc_archetype/drow/archer/journeyman
	name = "Drow Archer (Journeyman)"
	tactics = NPC_TACTICS_BASIC
	stat_modifiers = list("speed" = 1)
	traits = null
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	skills = list(/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN)

/datum/npc_archetype/drow/scourge
	name = "Drow Scourge"
	job = "Drow Scourge"
	statpack = /datum/npc_statpack/light/t4
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT)
	skills = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT)
	loadouts = list(
		/datum/npc_loadout/armor/light/drow,
		/datum/npc_loadout/kit/drow_flavor/scourge,
		/datum/npc_loadout/weapon/drow_scourge,
	)

/datum/npc_archetype/drow/drider
	name = "Drow Drider"
	job = "Drow Drider"
	statpack = /datum/npc_statpack/light/t4
	stat_modifiers = list("strength" = 3, "constitution" = 2)
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT)
	skills = list(/datum/skill/misc/climbing = SKILL_LEVEL_MASTER)
	taur_type = /obj/item/bodypart/taur/spider/drider
	taur_colors = list("#0f0463", "#1a1540", "#271633", "#212021", "#361213", "#540305")
	loadouts = list(
		/datum/npc_loadout/armor/light/drow,
		/datum/npc_loadout/kit/drow_flavor/drider,
		/datum/npc_loadout/weapon/drow_drider,
	)

/datum/npc_archetype/drow/caster
	abstract_type = /datum/npc_archetype/drow/caster
	threat_point = THREAT_DANGEROUS + THREAT_CASTER_PREMIUM
	statpack = /datum/npc_statpack/caster/t1
	armor_training = ARMOR_CLASS_LIGHT
	ai_controller = /datum/ai_controller/human_npc/caster

/datum/npc_archetype/drow/caster/mixed
	name = "Drow Mage"
	variants = list(
		/datum/npc_archetype/drow/caster/telomancer = 1,
		/datum/npc_archetype/drow/caster/geomancer = 1,
	)

/datum/npc_archetype/drow/caster/telomancer
	name = "Drow Telomancer"
	job = "Drow Telomancer"
	loadouts = list(
		/datum/npc_loadout/kit/caster/telomancer,
		/datum/npc_loadout/armor/light/drow,
		/datum/npc_loadout/kit/drow_flavor/caster,
	)

/datum/npc_archetype/drow/caster/geomancer
	name = "Drow Geomancer"
	job = "Drow Geomancer"
	loadouts = list(
		/datum/npc_loadout/kit/caster/geomancer,
		/datum/npc_loadout/armor/light/drow,
		/datum/npc_loadout/kit/drow_flavor/caster,
	)

/datum/npc_archetype/drow/spellblade
	name = "Drow Spellblade"
	job = "Drow Spellblade"
	threat_point = THREAT_DANGEROUS + THREAT_CASTER_PREMIUM + THREAT_SPELLBLADE_PREMIUM
	statpack = /datum/npc_statpack/spellblade/t2
	armor_training = ARMOR_CLASS_LIGHT
	loadouts = list(
		/datum/npc_loadout/kit/spellblade/blade/drow,
		/datum/npc_loadout/armor/light/drow,
		/datum/npc_loadout/kit/drow_flavor,
	)
	ai_controller = /datum/ai_controller/human_npc/caster/melee

//** ARMOR **//

/datum/npc_loadout/armor/light/drow
	custom_fit_slots = list("armor", "shirt", "pants")
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/shadowvest
	shirt = /obj/item/clothing/suit/roguetown/shirt/shadowshirt/elflock
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/shadowpants
	gloves = /obj/item/clothing/gloves/roguetown/fingerless/shadowgloves/elflock
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced

/datum/npc_loadout/armor/light/drow/apprentice
	armor = /obj/item/clothing/suit/roguetown/armor/leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots

//** FLAVOR **//

/datum/npc_loadout/kit/drow_flavor
	custom_fit_slots = list("mask")
	cloak = /obj/item/clothing/cloak/raincloak/purple
	mask = list(
		/obj/item/clothing/head/roguetown/roguehood/shalal/purple = 60,
		/obj/item/clothing/mask/rogue/facemask/shadowfacemask = 40,
	)
	neck = list(
		/obj/item/clothing/neck/roguetown/coif/heavypadding/black = 34,
		/obj/item/clothing/neck/roguetown/leather = 33,
		/obj/item/clothing/neck/roguetown/gorget = 33,
	)
	head = list(
		/obj/item/clothing/head/roguetown/helmet/kettle/iron = 66,
		/obj/item/clothing/head/roguetown/roguehood/studded/purple = 34,
	)

/datum/npc_loadout/kit/drow_flavor/archer
	custom_fit_slots = list("mask", "cloak")
	cloak = /obj/item/clothing/cloak/half/shadowcloak
	mask = /obj/item/clothing/mask/rogue/facemask/shadowfacemask
	neck = /obj/item/clothing/neck/roguetown/coif/heavypadding/black
	head = /obj/item/clothing/head/roguetown/roguehood/studded/purple

/datum/npc_loadout/kit/drow_flavor/caster
	custom_fit_slots = list("armor", "mask", "cloak")
	cloak = /obj/item/clothing/cloak/half/shadowcloak
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/shadowrobe
	head = /obj/item/clothing/head/roguetown/roguehood/studded/purple

/datum/npc_loadout/kit/drow_flavor/scourge
	cloak = /obj/item/clothing/cloak/scaledcloak
	mask = /obj/item/clothing/head/roguetown/roguehood/shalal/purple
	neck = /obj/item/clothing/neck/roguetown/gorget
	head = /obj/item/clothing/head/roguetown/helmet/kettle/iron
	belt = /obj/item/storage/belt/rogue/leather/black
	shoes = /obj/item/clothing/shoes/roguetown/boots/maille/iron

/datum/npc_loadout/kit/drow_flavor/drider
	clear_slots = list("shoes")
	cloak = null
	head = null
	mask = /obj/item/clothing/mask/rogue/facemask/shadowfacemask
	neck = /obj/item/clothing/neck/roguetown/coif/heavypadding/black

//** WEAPONS **//

/datum/npc_loadout/weapon/drow_melee
	traits = list(TRAIT_DUALWIELDER)
	weapons = list(
		list(/obj/item/rogueweapon/whip),
		list(/obj/item/rogueweapon/sword/falx/stalker, /obj/item/rogueweapon/sword/falx/stalker, 100),
		list(/obj/item/rogueweapon/huntingknife/idagger/steel/stalker, /obj/item/rogueweapon/huntingknife/idagger/steel/stalker, 100),
	)

/datum/npc_loadout/weapon/drow_melee/single
	traits = null
	weapons = list(
		list(/obj/item/rogueweapon/whip),
		list(/obj/item/rogueweapon/spear),
		list(/obj/item/rogueweapon/sword/falx/stalker),
		list(/obj/item/rogueweapon/huntingknife/idagger/steel/stalker),
	)

/datum/npc_loadout/weapon/drow_bow
	r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel/stalker
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve
	backl = /obj/item/quiver/npc

/datum/npc_loadout/weapon/drow_scourge
	r_hand = /obj/item/rogueweapon/whip/spiderwhip
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/elvish
	beltr = /obj/item/flashlight/flare/torch/lantern/prelit
	backl = /obj/item/storage/backpack/rogue/satchel/black
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/waterskin/water,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot,
		/obj/item/natural/whetstone,
	)

/datum/npc_loadout/weapon/drow_drider
	traits = list(TRAIT_DUALWIELDER)
	weapons = list(
		list(/obj/item/rogueweapon/whip/spiderwhip),
		list(/obj/item/rogueweapon/sword/sabre/stalker, /obj/item/rogueweapon/sword/sabre/stalker, 100),
		list(/obj/item/rogueweapon/huntingknife/idagger/steel/elvish, /obj/item/rogueweapon/huntingknife/idagger/steel/elvish, 100),
	)
