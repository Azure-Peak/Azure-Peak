//** IRON CHAIN **//

/datum/npc_loadout/armor/heavy
	abstract_type = /datum/npc_loadout/armor/heavy

/datum/npc_loadout/armor/heavy/iron_chain
	abstract_type = /datum/npc_loadout/armor/heavy/iron_chain
	head = /obj/item/clothing/head/roguetown/helmet/heavy/knight/iron
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	gloves = /obj/item/clothing/gloves/roguetown/plate/iron
	pants = /obj/item/clothing/under/roguetown/chainlegs/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/iron
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/heavy/iron_chain/iron_plate
	armor = /obj/item/clothing/suit/roguetown/armor/plate/iron

/datum/npc_loadout/armor/heavy/iron_chain/cuirass
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron

// Marksmen will not wear a close helm
/datum/npc_loadout/armor/heavy/iron_chain/cuirass/open_helm
	head = list(
		/obj/item/clothing/head/roguetown/helmet/kettle/iron = 50,
		/obj/item/clothing/head/roguetown/helmet/sallet/iron = 50,
	)

/datum/npc_loadout/armor/heavy/iron_chain/full_plate
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/iron
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full

/datum/npc_loadout/armor/heavy/iron_chain/full_plate/iron_coif
	neck = /obj/item/clothing/neck/roguetown/chaincoif/iron

/datum/npc_loadout/armor/heavy/iron_chain/mixed_plate
	armor = list(
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron,
		/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron,
		/obj/item/clothing/suit/roguetown/armor/plate/scale,
	)
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full
	head = /obj/item/clothing/head/roguetown/helmet/heavy/knight/skettle

/datum/npc_loadout/armor/heavy/iron_chain/scale
	armor = /obj/item/clothing/suit/roguetown/armor/plate/scale/iron
	head = /obj/item/clothing/head/roguetown/helmet/sallet/iron/banded
	gloves = /obj/item/clothing/gloves/roguetown/plate/iron/banded

/datum/npc_loadout/armor/heavy/ranesheni_raider
	custom_fit_slots = list("head", "neck", "armor", "shirt", "gloves", "wrists", "pants", "shoes")
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/raneshen
	armor = list(
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/raneshen,
		/obj/item/clothing/suit/roguetown/armor/plate/scale/iron,
	)
	neck = /obj/item/clothing/neck/roguetown/coif/padded
	head = /obj/item/clothing/head/roguetown/helmet/sallet/raneshen
	mask = /obj/item/clothing/head/roguetown/roguehood/shalal
	gloves = /obj/item/clothing/gloves/roguetown/plate/iron
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	pants = /obj/item/clothing/under/roguetown/chainlegs/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/iron

//** BANDED IRON **//

/datum/npc_loadout/armor/heavy/banded_iron
	armor = /obj/item/clothing/suit/roguetown/armor/plate/iron/banded
	gloves = /obj/item/clothing/gloves/roguetown/chain/iron
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail
	head = /obj/item/clothing/head/roguetown/helmet/sallet/iron/banded
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/chainlegs/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced //Stays cause this is slightly-higher-ended
	neck = list(
		/obj/item/clothing/neck/roguetown/gorget, //SOVL
		/obj/item/clothing/neck/roguetown/chaincoif/iron,
		/obj/item/clothing/neck/roguetown/bevor/iron,
	)

//** DeCREPIT ALLOY - SKELETONS **//

/datum/npc_loadout/armor/heavy/aalloy
	pants = /obj/item/clothing/under/roguetown/platelegs/aalloy
	shoes = /obj/item/clothing/shoes/roguetown/boots/aalloy
	neck = /obj/item/clothing/neck/roguetown/gorget/aalloy
	gloves = /obj/item/clothing/gloves/roguetown/chain/aalloy

/datum/npc_loadout/armor/heavy/aalloy/plated
	gloves = /obj/item/clothing/gloves/roguetown/plate/aalloy
	head = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/guard/aalloy = 60,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/aalloy = 40,
	)

/datum/npc_loadout/armor/heavy/aalloy/plated/guard
	head = /obj/item/clothing/head/roguetown/helmet/heavy/guard/aalloy

/datum/npc_loadout/armor/heavy/aalloy_cuirass
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/aalloy
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/aalloy
	wrists = /obj/item/clothing/wrists/roguetown/bracers/aalloy

/datum/npc_loadout/armor/heavy/aalloy_hauberk
	armor = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/aalloy/heavy
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	wrists = /obj/item/clothing/wrists/roguetown/bracers/aalloy/chain

/datum/npc_loadout/armor/heavy/aalloy_plate
	armor = /obj/item/clothing/suit/roguetown/armor/plate/aalloy
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/aalloy
	wrists = /obj/item/clothing/wrists/roguetown/bracers/aalloy

/datum/npc_loadout/armor/heavy/paalloy_halfplate
	armor = /obj/item/clothing/suit/roguetown/armor/plate/paalloy
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	wrists = /obj/item/clothing/wrists/roguetown/bracers/paalloy
	pants = /obj/item/clothing/under/roguetown/platelegs/paalloy
	shoes = /obj/item/clothing/shoes/roguetown/boots/paalloy
	gloves = /obj/item/clothing/gloves/roguetown/plate/paalloy
	neck = /obj/item/clothing/neck/roguetown/gorget/paalloy
	mask = /obj/item/clothing/head/roguetown/armingcap/padded
	belt = /obj/item/storage/belt/rogue/leather/black
	head = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/paalloy = 1,
		/obj/item/clothing/head/roguetown/helmet/heavy/guard/paalloy = 1,
	)
	scavenged_from = list(
		/obj/item/clothing/suit/roguetown/armor/plate/paalloy = /obj/item/clothing/suit/roguetown/armor/plate/aalloy,
		/obj/item/clothing/wrists/roguetown/bracers/paalloy = /obj/item/clothing/wrists/roguetown/bracers/aalloy,
		/obj/item/clothing/under/roguetown/platelegs/paalloy = /obj/item/clothing/under/roguetown/platelegs/aalloy,
		/obj/item/clothing/shoes/roguetown/boots/paalloy = /obj/item/clothing/shoes/roguetown/boots/aalloy,
		/obj/item/clothing/gloves/roguetown/plate/paalloy = /obj/item/clothing/gloves/roguetown/plate/aalloy,
		/obj/item/clothing/neck/roguetown/gorget/paalloy = /obj/item/clothing/neck/roguetown/gorget/aalloy,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/paalloy = /obj/item/clothing/head/roguetown/helmet/heavy/knight/aalloy,
		/obj/item/clothing/head/roguetown/helmet/heavy/guard/paalloy = /obj/item/clothing/head/roguetown/helmet/heavy/guard/aalloy,
	)

//** BLACK KNIGHT **//

/datum/npc_loadout/armor/heavy/black_knight
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	gloves = /obj/item/clothing/gloves/roguetown/plate/blkknight/death
	armor = /obj/item/clothing/suit/roguetown/armor/plate/blkknight/death
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/blkknight/death
	pants = /obj/item/clothing/under/roguetown/platelegs/blkknight/death
	neck = /obj/item/clothing/neck/roguetown/bevor
	head = /obj/item/clothing/head/roguetown/helmet/heavy/knight/black
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/armor/heavy/black_knight/padded
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	scavenged_from = list(
		/obj/item/clothing/wrists/roguetown/bracers = /obj/item/clothing/wrists/roguetown/bracers/iron,
		/obj/item/clothing/gloves/roguetown/plate/blkknight/death = /obj/item/clothing/gloves/roguetown/plate/iron,
		/obj/item/clothing/suit/roguetown/armor/plate/blkknight/death = /obj/item/clothing/suit/roguetown/armor/plate/iron,
		/obj/item/clothing/shoes/roguetown/boots/armor/blkknight/death = /obj/item/clothing/shoes/roguetown/boots/armor/iron,
		/obj/item/clothing/under/roguetown/platelegs/blkknight/death = /obj/item/clothing/under/roguetown/platelegs/iron,
		/obj/item/clothing/neck/roguetown/bevor = /obj/item/clothing/neck/roguetown/bevor/iron,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/black = /obj/item/clothing/head/roguetown/helmet/heavy/knight/iron,
	)

//** STEEL CHAIN **//

/datum/npc_loadout/armor/heavy/steel_chain
	armor = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/heavy
	gloves = /obj/item/clothing/gloves/roguetown/chain/iron
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	head = /obj/item/clothing/head/roguetown/helmet
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs

//** HEDGE KNIGHT IN FULL BLACKSTEEL **//
/datum/npc_loadout/armor/heavy/hedgeknight
	wrists = /obj/item/clothing/wrists/roguetown/bracers/blacksteel/modern
	gloves = /obj/item/clothing/gloves/roguetown/plate/blacksteel/modern
	armor = /obj/item/clothing/suit/roguetown/armor/plate/blacksteel/modern
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/blacksteel/modern
	pants = /obj/item/clothing/under/roguetown/platelegs/blacksteel/modern
	neck = /obj/item/clothing/neck/roguetown/bevor/blacksteel/modern
	head = list(
		/obj/item/clothing/head/roguetown/helmet/blacksteel/modern = 80,
		/obj/item/clothing/head/roguetown/helmet/blacksteel/modern/grenzelhoft = 20,
	)

/datum/npc_loadout/armor/heavy/king_guard
	armor = /obj/item/clothing/suit/roguetown/armor/plate/scale
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	pants = /obj/item/clothing/under/roguetown/platelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	gloves = /obj/item/clothing/gloves/roguetown/plate
	head = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	cloak = /obj/item/clothing/cloak/tabard/stabard/dungeon
	belt = /obj/item/storage/belt/rogue/leather
