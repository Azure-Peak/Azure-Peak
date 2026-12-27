//** GAMBESON **//

/datum/npc_loadout/armor/light
	abstract_type = /datum/npc_loadout/armor/light

/datum/npc_loadout/armor/light/gambeson
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather

/datum/npc_loadout/armor/light/gambeson/ranesheni_raider
	custom_fit_slots = list("head", "neck", "armor", "gloves", "wrists", "pants", "shoes")
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt
	armor = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/raneshen
	neck = /obj/item/clothing/neck/roguetown/coif/heavypadding
	head = /obj/item/clothing/head/roguetown/roguehood/shalal/hijab/raneshen
	gloves = /obj/item/clothing/gloves/roguetown/bandages
	wrists = /obj/item/clothing/wrists/roguetown/bracers/jackchain
	pants = /obj/item/clothing/under/roguetown/trou/leather/pontifex/raneshen
	shoes = /obj/item/clothing/shoes/roguetown/shalal

/datum/npc_loadout/armor/light/gambeson/helmeted
	armor = list(
		/obj/item/clothing/suit/roguetown/armor/leather = 1,
		NPC_NOTHING = 3,
	)
	head = list(
		/obj/item/clothing/head/roguetown/helmet/kettle/iron = 2,
		/obj/item/clothing/head/roguetown/helmet/sallet/iron = 1,
		/obj/item/clothing/head/roguetown/helmet/skullcap = 2,
		/obj/item/clothing/head/roguetown/armingcap = 1,
		NPC_NOTHING = 1,
	)

//** LEATHER **//

/datum/npc_loadout/armor/light/leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	armor = /obj/item/clothing/suit/roguetown/armor/leather
	pants = /obj/item/clothing/under/roguetown/trou/leather
	gloves = /obj/item/clothing/gloves/roguetown/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather

/datum/npc_loadout/armor/light/leather/iron_bracers
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron

//** HIDE **//

/datum/npc_loadout/armor/light/hide
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	armor = /obj/item/clothing/suit/roguetown/armor/leather/hide
	head = /obj/item/clothing/head/roguetown/helmet/leather

/datum/npc_loadout/armor/light/hide/mixed
	armor = list(
		/obj/item/clothing/suit/roguetown/armor/leather/hide,
		/obj/item/clothing/suit/roguetown/armor/leather,
	)
	head = list(
		/obj/item/clothing/head/roguetown/helmet/horned = 1, //SOVL
		/obj/item/clothing/head/roguetown/helmet/leather/volfhelm = 1,
		/obj/item/clothing/head/roguetown/helmet/leather = 1,
		NPC_NOTHING = 3,
	)

/datum/npc_loadout/armor/light/hide/gambeson
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	gloves = /obj/item/clothing/gloves/roguetown/leather
	pants = /obj/item/clothing/under/roguetown/trou/leather
	neck = /obj/item/clothing/neck/roguetown/coif
	mask = /obj/item/clothing/mask/rogue/facemask
	shoes = /obj/item/clothing/shoes/roguetown/boots
	head = list(
		/obj/item/clothing/head/roguetown/helmet/skullcap,
		/obj/item/clothing/head/roguetown/helmet/horned,
	)

//** STUDDED **//

/datum/npc_loadout/armor/light/studded
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	armor = /obj/item/clothing/suit/roguetown/armor/leather/studded
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	gloves = /obj/item/clothing/gloves/roguetown/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather

/datum/npc_loadout/armor/light/skeleton_caster
	head = /obj/item/clothing/head/roguetown/roguehood/black
	mask = /obj/item/clothing/mask/rogue/facemask/aalloy //Face protection
	shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron/aalloy
	wrists = /obj/item/clothing/wrists/roguetown/bracers/cloth/lich
	gloves = /obj/item/clothing/gloves/roguetown/bandages/lich //shittier version used for this
	belt = /obj/item/storage/belt/rogue/leather/rope/upgraded/dark
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/sandals/aalloy

//** BANDIT LIGHT **//

/datum/npc_loadout/armor/light/bandit
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	armor = /obj/item/clothing/suit/roguetown/armor/leather/studded
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	gloves = /obj/item/clothing/gloves/roguetown/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	head = list(
		/obj/item/clothing/head/roguetown/helmet/leather = 45,
		/obj/item/clothing/head/roguetown/helmet/leather/volfhelm = 30,
		/obj/item/clothing/head/roguetown/helmet/skullcap = 25,
	)

/datum/npc_loadout/armor/light/bandit/archer
	armor = /obj/item/clothing/suit/roguetown/armor/leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather

//** BOG DESERTER **//

/datum/npc_loadout/armor/light/leather/deserter
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	neck = /obj/item/clothing/neck/roguetown/coif
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	head = list(
		/obj/item/clothing/head/roguetown/helmet/kettle/iron = 40,
		/obj/item/clothing/head/roguetown/helmet/skullcap = 30,
		/obj/item/clothing/head/roguetown/helmet/sallet/iron = 30,
	)
