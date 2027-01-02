// NPC-Exclusive Clothing.
	// Handles a particularly niche bit of code; dedicated clothes that only fit-slash-work on complex NPCs.
	// Goblin-specific clothes fitting on PCs as well could be very funny. Explore, later?
/obj/item/clothing/head/roguetown/helmet/hobgoblin
	name = "hoblin helmet"
	icon_state = "plate_helm_item"
	item_state = "plate_helm"
	icon = 'icons/roguetown/mob/monster/hobgoblins.dmi'
	smeltresult = /obj/item/ingot/iron
	allowed_race = list(/datum/species/hobgoblin)
	body_parts_covered = HEAD|EARS|HAIR|EYES|NOSE
	sellprice = 7

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/hobgoblin
	name = "hoblin plate"
	icon_state = "plate_armor_item"
	item_state = "plate_armor"
	icon = 'icons/roguetown/mob/monster/hobgoblins.dmi'
	smeltresult = /obj/item/ingot/iron
	allowed_race = list(/datum/species/hobgoblin)
	body_parts_covered = CHEST|GROIN|ARMS|LEGS|VITALS|HANDS|FEET
	sellprice = 7

/obj/item/clothing/head/roguetown/helmet/leather/hobgoblin
	name = "hoblin leather helmet"
	icon_state = "leather_helmet_item"
	item_state = "leather_helm"
	icon = 'icons/roguetown/mob/monster/hobgoblins.dmi'
	smeltresult = /obj/item/ingot/iron
	allowed_race = list(/datum/species/hobgoblin)
	body_parts_covered = HEAD|EARS|HAIR|EYES|NOSE
	sellprice = 4

/obj/item/clothing/suit/roguetown/armor/leather/hobgoblin
	name = "hoblin armor"
	icon_state = "leather_armor_item"
	item_state = "leather_armor"
	icon = 'icons/roguetown/mob/monster/hobgoblins.dmi'
	body_parts_covered = CHEST|GROIN|ARMS|VITALS|LEGS|HANDS|FEET
	allowed_race = list(/datum/species/hobgoblin)
	sellprice = 4

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/goblin
	name = "goblin mail"
	icon_state = "plate_armor_item"
	item_state = "plate_armor"
	icon = 'icons/roguetown/mob/monster/goblins.dmi'
	smeltresult = /obj/item/ingot/iron
	allowed_race = list(/datum/species/goblin, /datum/species/goblin/hell, /datum/species/goblin/cave, /datum/species/goblin/sea, /datum/species/goblin/moon)
	body_parts_covered = CHEST|GROIN|ARMS|LEGS|VITALS
	sellprice = 0

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/goblin/chief
	max_integrity = ARMOR_INT_CHEST_PLATE_IRON

/obj/item/clothing/suit/roguetown/armor/skin_armor/goblin_skin
	slot_flags = null
	name = "goblin skin"
	desc = ""
	icon_state = null
	body_parts_covered = NECK|NOSE|MOUTH|HANDS|FEET
	body_parts_inherent = NECK|NOSE|MOUTH|HANDS|FEET
	armor = ARMOR_PLATE
	blocksound = SOFTHIT
	blade_dulling = DULLING_BASHCHOP
	sewrepair = FALSE
	max_integrity = ARMOR_INT_CHEST_MEDIUM_STEEL
	item_flags = DROPDEL

/obj/item/clothing/suit/roguetown/armor/leather/goblin
	name = "goblin armor"
	icon_state = "leather_armor_item"
	item_state = "leather_armor"
	icon = 'icons/roguetown/mob/monster/goblins.dmi'
	body_parts_covered = CHEST|GROIN|ARMS|VITALS
	allowed_race = list(/datum/species/goblin, /datum/species/goblin/hell, /datum/species/goblin/cave, /datum/species/goblin/sea, /datum/species/goblin/moon)
	sellprice = 0

/obj/item/clothing/suit/roguetown/armor/leather/hide/goblin
	name = "goblin loincloth"
	icon_state = "cloth_armor"
	item_state = "cloth_armor"
	icon = 'icons/roguetown/mob/monster/goblins.dmi'
	allowed_race = list(/datum/species/goblin, /datum/species/goblin/hell, /datum/species/goblin/cave, /datum/species/goblin/sea, /datum/species/goblin/moon)
	body_parts_covered = GROIN
	armor = null
	sellprice = 0

/obj/item/clothing/head/roguetown/helmet/leather/goblin
	name = "goblin helmet"
	icon_state = "leather_helm_item"
	item_state = "leather_helm"
	icon = 'icons/roguetown/mob/monster/goblins.dmi'
	allowed_race = list(/datum/species/goblin, /datum/species/goblin/hell, /datum/species/goblin/cave, /datum/species/goblin/sea, /datum/species/goblin/moon)
	sellprice = 0

/obj/item/clothing/head/roguetown/helmet/goblin
	name = "goblin helmet"
	icon_state = "plate_helm_item"
	item_state = "plate_helm"
	icon = 'icons/roguetown/mob/monster/goblins.dmi'
	allowed_race = list(/datum/species/goblin, /datum/species/goblin/hell, /datum/species/goblin/cave, /datum/species/goblin/sea, /datum/species/goblin/moon)
	body_parts_covered = HEAD|EARS|HAIR|EYES
	sellprice = 0
	smeltresult = /obj/item/ingot/iron
