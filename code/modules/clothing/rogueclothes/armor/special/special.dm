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
	sewrepair = FALSE
	item_flags = DROPDEL

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, TRAIT_GENERIC)

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/head
	name = "gnoll head hide"
	body_parts_covered = FULL_HEAD | NECK
	body_parts_inherent = FULL_HEAD | NECK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/head/generic
	icon_state = "templar"
	max_integrity = GNOLL_HEAD_PELT_INTEGRITY_GENERIC
	armor = ARMOR_GNOLL_STANDARD

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/head/champion
	icon_state = "knight"
	max_integrity = GNOLL_HEAD_PELT_INTEGRITY_CHAMPION
	armor = ARMOR_GNOLL_STRONG

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/head/shaman
	icon_state = "shaman"
	max_integrity = GNOLL_HEAD_PELT_INTEGRITY_SHAMAN
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/head/impure
	max_integrity = GNOLL_HEAD_PELT_INTEGRITY_IMPURE
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/torso
	name = "gnoll hide"
	body_parts_covered = COVERAGE_TORSO
	body_parts_inherent = COVERAGE_TORSO

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/torso/generic
	max_integrity = GNOLL_TORSO_PELT_INTEGRITY_GENERIC
	armor = ARMOR_GNOLL_STANDARD

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/torso/champion
	max_integrity = GNOLL_TORSO_PELT_INTEGRITY_CHAMPION
	armor = ARMOR_GNOLL_STRONG

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/torso/shaman
	max_integrity = GNOLL_TORSO_PELT_INTEGRITY_SHAMAN
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/torso/impure
	max_integrity = GNOLL_TORSO_PELT_INTEGRITY_IMPURE
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/arms
	name = "gnoll arm hide"
	body_parts_covered = ARMS | HANDS
	body_parts_inherent = ARMS | HANDS

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/arms/generic
	max_integrity = GNOLL_ARM_PELT_INTEGRITY_GENERIC
	armor = ARMOR_GNOLL_STANDARD

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/arms/champion
	max_integrity = GNOLL_ARM_PELT_INTEGRITY_CHAMPION
	armor = ARMOR_GNOLL_STRONG

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/arms/shaman
	max_integrity = GNOLL_ARM_PELT_INTEGRITY_SHAMAN
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/arms/impure
	max_integrity = GNOLL_ARM_PELT_INTEGRITY_IMPURE
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/legs
	name = "gnoll leg hide"
	body_parts_covered = LEGS | FEET
	body_parts_inherent = LEGS | FEET

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/legs/generic
	max_integrity = GNOLL_LEG_PELT_INTEGRITY_GENERIC
	armor = ARMOR_GNOLL_STANDARD

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/legs/champion
	max_integrity = GNOLL_LEG_PELT_INTEGRITY_CHAMPION
	armor = ARMOR_GNOLL_STRONG

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/legs/shaman
	max_integrity = GNOLL_LEG_PELT_INTEGRITY_SHAMAN
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/legs/impure
	max_integrity = GNOLL_LEG_PELT_INTEGRITY_IMPURE
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underhide
	name = "gnoll underhide"
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	body_parts_inherent = COVERAGE_ALL_BUT_HANDFEET
	armor = ARMOR_PADDED

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underhide/generic
	max_integrity = GNOLL_UNDERHIDE_INTEGRITY_GENERIC

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underhide/champion
	max_integrity = GNOLL_UNDERHIDE_INTEGRITY_CHAMPION

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underhide/shaman
	max_integrity = GNOLL_UNDERHIDE_INTEGRITY_SHAMAN

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underhide/impure
	max_integrity = GNOLL_UNDERHIDE_INTEGRITY_IMPURE
