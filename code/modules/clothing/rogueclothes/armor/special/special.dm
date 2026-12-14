/obj/item/clothing/suit/roguetown/armor/vampiric
	name = "vampiric armour"
	desc = "Abstract parent. Contact developer if you see this."
	icon_state = null
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	unenchantable = TRUE

	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'

	resistance_flags = FIRE_PROOF
	body_parts_covered = COVERAGE_FULL
	body_parts_inherent = COVERAGE_FULL
	flags_inv = null
	surgery_cover = FALSE
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	armor_class = ARMOR_CLASS_LIGHT
	blocksound = SOFTUNDERHIT
	armor = ARMOR_PADDED

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll
	name = "gnoll skin"
	desc = "An impenetrable hide of Graggar's fury."
	mob_overlay_icon = 'icons/roguetown/mob/monster/gnoll.dmi'
	icon = 'icons/roguetown/mob/monster/gnoll.dmi'
	icon_state = null
	body_parts_covered = FULL_BODY
	body_parts_inherent = FULL_BODY
	sewrepair = FALSE
	item_flags = DROPDEL

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/overlayer/generic
	icon_state = "templar"
	max_integrity = GNOLL_OVERLAYER_INTEGRITY_GENERIC
	armor = ARMOR_GNOLL_STANDARD

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/overlayer/champion
	icon_state = "knight"
	max_integrity = GNOLL_OVERLAYER_INTEGRITY_CHAMPION
	armor = ARMOR_GNOLL_STRONG

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/overlayer/shaman
	icon_state = "shaman"
	max_integrity = GNOLL_OVERLAYER_INTEGRITY_SHAMAN
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/overlayer/impure
	max_integrity = GNOLL_OVERLAYER_INTEGRITY_IMPURE
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underlayer
	name = "gnoll underhide"
	body_parts_covered = FULL_HEAD | NECK | COVERAGE_TORSO
	body_parts_inherent = FULL_HEAD | NECK | COVERAGE_TORSO
	armor_class = ARMOR_CLASS_LIGHT

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underlayer/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, TRAIT_GENERIC)

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underlayer/generic
	max_integrity = GNOLL_UNDERLAYER_INTEGRITY_GENERIC
	armor = ARMOR_GNOLL_STANDARD

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underlayer/champion
	max_integrity = GNOLL_UNDERLAYER_INTEGRITY_CHAMPION
	armor = ARMOR_GNOLL_STRONG

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underlayer/shaman
	max_integrity = GNOLL_UNDERLAYER_INTEGRITY_SHAMAN
	armor = ARMOR_GNOLL_WEAK
