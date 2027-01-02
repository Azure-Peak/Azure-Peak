/datum/npc_loadout/kit/caster
	clear_slots = list("head", "armor", "cloak", "l_hand", "r_hand")
	skills = list(/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN)
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	cloak = list(
		/obj/item/clothing/suit/roguetown/shirt/robe/black = 60,
		/obj/item/clothing/suit/roguetown/shirt/robe/white = 40,
	)
	head = list(
		/obj/item/clothing/head/roguetown/roguehood/black = 70,
		NPC_NOTHING = 30,
	)
	pants = /obj/item/clothing/under/roguetown/trou/leather
	gloves = /obj/item/clothing/gloves/roguetown/leather
	mask = /obj/item/clothing/mask/rogue/facemask/padded/shoddy
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced/shoddy
	r_hand = /obj/item/rogueweapon/woodstaff/implement

/datum/npc_loadout/kit/caster/fulgurmancer
	magic_aspects = list(
		/datum/magic_aspect/fulgurmancy,
	)
	cloak = list(
		/obj/item/clothing/suit/roguetown/shirt/robe/mageblue = 50,
		/obj/item/clothing/suit/roguetown/shirt/robe/mageyellow = 50,
	)
	head = list(
		/obj/item/clothing/head/roguetown/roguehood/mageblue = 50,
		/obj/item/clothing/head/roguetown/roguehood/black = 30,
		NPC_NOTHING = 20,
	)

/datum/npc_loadout/kit/caster/geomancer
	magic_aspects = list(
		/datum/magic_aspect/geomancy,
	)
	cloak = list(
		/obj/item/clothing/suit/roguetown/shirt/robe/magegreen = 60,
		/obj/item/clothing/suit/roguetown/shirt/robe/black = 40,
	)
	head = list(
		/obj/item/clothing/head/roguetown/roguehood/darkgreen = 50,
		/obj/item/clothing/head/roguetown/roguehood/black = 30,
		NPC_NOTHING = 20,
	)

/datum/npc_loadout/kit/caster/telomancer
	magic_aspects = list(
		/datum/magic_aspect/telomancy,
	)
	cloak = list(
		/obj/item/clothing/suit/roguetown/shirt/robe/courtmage = 50,
		/obj/item/clothing/suit/roguetown/shirt/robe/white = 50,
	)
	head = list(
		/obj/item/clothing/head/roguetown/roguehood/white = 40,
		/obj/item/clothing/head/roguetown/roguehood/black = 40,
		NPC_NOTHING = 20,
	)

/datum/npc_loadout/kit/caster/ferramancer
	magic_aspects = list(
		/datum/magic_aspect/ferramancy,
		/datum/magic_aspect/aegiscraft,
	)
	r_hand = null
	armor = list(
		/obj/item/clothing/suit/roguetown/armor/leather/studded = 60,
		/obj/item/clothing/suit/roguetown/armor/leather = 40,
	)
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	cloak = list(
		/obj/item/clothing/suit/roguetown/shirt/robe/black = 60,
		/obj/item/clothing/suit/roguetown/shirt/robe/courtmage = 40,
	)
	head = list(
		/obj/item/clothing/head/roguetown/roguehood/black = 60,
		NPC_NOTHING = 40,
	)

/datum/npc_loadout/kit/caster/cryomancer
	magic_aspects = list(
		/datum/magic_aspect/cryomancy,
	)
	cloak = list(
		/obj/item/clothing/suit/roguetown/shirt/robe/white = 50,
		/obj/item/clothing/suit/roguetown/shirt/robe/mageblue = 50,
	)
	head = list(
		/obj/item/clothing/head/roguetown/roguehood/white = 40,
		/obj/item/clothing/head/roguetown/roguehood/mageblue = 40,
		NPC_NOTHING = 20,
	)

/datum/npc_loadout/kit/caster/pyromancer
	magic_aspects = list(
		/datum/magic_aspect/pyromancy,
	)
	cloak = list(
		/obj/item/clothing/suit/roguetown/shirt/robe/mageorange = 60,
		/obj/item/clothing/suit/roguetown/shirt/robe/black = 40,
	)
	head = list(
		/obj/item/clothing/head/roguetown/roguehood/red = 50,
		/obj/item/clothing/head/roguetown/roguehood/black = 35,
		NPC_NOTHING = 15,
	)

/datum/npc_loadout/kit/caster_boss
	skills = list(/datum/skill/combat/staves = SKILL_LEVEL_EXPERT)
	spells = list(
		/datum/action/cooldown/spell/augment_buff/guidance,
		/datum/action/cooldown/spell/augment_buff/blood_rush,
		/datum/action/cooldown/spell/augment_buff/surge,
	)
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	armor = /obj/item/clothing/suit/roguetown/armor/leather/studded
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	gloves = /obj/item/clothing/gloves/roguetown/angle
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	neck = /obj/item/clothing/neck/roguetown/leather
	mask = /obj/item/clothing/mask/rogue/facemask/leather
	beltr = /obj/item/flashlight/flare/torch/lantern/prelit
	backl = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/waterskin/water,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot,
		/obj/item/natural/whetstone,
	)

/datum/npc_loadout/kit/caster_magister
	r_hand = /obj/item/rogueweapon/woodstaff/implement/greater
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	neck = /obj/item/clothing/neck/roguetown/coif
	mask = /obj/item/clothing/mask/rogue/facemask/leather

/datum/npc_loadout/kit/caster_magister/ferramancer
	r_hand = null
