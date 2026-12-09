//................ Corset.................... //
/obj/item/clothing/suit/roguetown/armor/corset
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	name = "corset"
	desc = "A leather binding to constrict one's figure... and lungs."
	icon_state = "corset"
	body_parts_covered = CHEST
	salvage_result = /obj/item/natural/hide/cured
	sewrepair = TRUE
	flags_inv = null
	salvage_amount = 1
	grid_height = 64
	grid_width = 64

/obj/item/clothing/suit/roguetown/armor/longcoat
	name = "longcoat"
	desc = "A padded longcoat meant to keep you warm in the frigid winters."
	icon_state = "longcoat"
	color = CLOTHING_BLACK
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT|ITEM_SLOT_CLOAK
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	sewrepair = TRUE
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	allowed_sex = list(MALE, FEMALE)
	grid_width = 64
	grid_height = 64
	attachment_component = null

/obj/item/clothing/suit/roguetown/armor/longcoat/brown
	color = "#997C4F"

/obj/item/clothing/suit/roguetown/armor/longcoat/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/storage/concrete/roguetown/cloak)

/obj/item/clothing/suit/roguetown/armor/leather/vest/black
	color = "#3c3a38"

/obj/item/clothing/suit/roguetown/armor/longcoat/snowcoat
	name = "snowcoat"
	desc = "Furred garments, fitted to the masculine form. Brought over to Azuria by Gronnic travelers and traders, the thick pelts do \
	wonders for thwarting the winter's bite."
	icon_state = "gronncoat"
	color = null
	icon = 'icons/roguetown/clothing/shirts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/shirts.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_shirts.dmi'
	allowed_sex = list(MALE)
	salvage_result = /obj/item/natural/fur

/obj/item/clothing/suit/roguetown/armor/longcoat/snowdress
	name = "snowdress"
	desc = "Furred garments, fitted to the feminine form. Brought over to Azuria by Gronnic travelers and traders, the thick pelts do \
	wonders for thwarting the winter's bite."
	icon_state = "gronndress"
	color = null
	icon = 'icons/roguetown/clothing/shirts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/shirts.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_shirts.dmi'
	allowed_sex = list(FEMALE)
	boobed = FALSE
	salvage_result = /obj/item/natural/fur

/obj/item/clothing/suit/roguetown/armor/workervest
	name = "striped tunic"
	desc = "This cheap tunic is often used by sturdy laborious men and women."
	icon_state = "workervest"
	armor = null
	blocksound = SOFTHIT
	body_parts_covered = COVERAGE_VEST
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	sewrepair = TRUE
	sleevetype = null
	sleeved = null
	nodismemsleeves = TRUE
	boobed = TRUE
	grid_height = 64
	grid_width = 64

/obj/item/clothing/suit/roguetown/armor/workervest/Initialize(mapload)
	color = pick("#94b4b6", "#ba8f9e", "#bd978c", "#92bd8c", "#c7c981")
	..()

/obj/item/clothing/suit/roguetown/armor/silkcoat
	name = "silk coat"
	desc = "A padded dressing made from the finest silks."
	icon_state = "bliaut"
	color = null
	armor = ARMOR_LEATHER
	blocksound = SOFTHIT
	slot_flags = ITEM_SLOT_ARMOR
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	sewrepair = TRUE
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_armor.dmi'
	sleevetype = "shirt"
	max_integrity = ARMOR_INT_CHEST_CIVILIAN
	armor_class = ARMOR_CLASS_LIGHT
	allowed_sex = list(MALE, FEMALE)
	allowed_race = CLOTHED_RACES_TYPES


/obj/item/clothing/suit/roguetown/armor/silkcoat/Initialize(mapload)
	. = ..()
	color = pick(CLOTHING_PURPLE, null,CLOTHING_GREEN, CLOTHING_RED)

