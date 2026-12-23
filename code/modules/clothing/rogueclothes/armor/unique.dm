/obj/item/clothing/suit/roguetown/shirt/robe/spellcasterrobe
	slot_flags = ITEM_SLOT_ARMOR
	name = "spellsinger robes"
	desc = "A set of reinforced, leather-padded robes worn by spellblades."
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	armor = ARMOR_LEATHER
	armor_class = ARMOR_CLASS_LIGHT
	icon_state = "spellcasterrobe"
	icon = 'icons/roguetown/clothing/armor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/armor.dmi'
	sleeved = null
	color = null
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL

/obj/item/clothing/suit/roguetown/armor/basiceast
	name = "simple dobo robe"
	desc = "An eastern-style dōbō robe with white lapels. Its fabric is said to be folded and woven a thousand times to turn aside cuts and stabs alike, though it is notoriously prone to unraveling beneath heavy blunt force."
	icon_state = "eastsuit3"
	item_state = "eastsuit3"
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_armor.dmi'
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM
	blocksound = SOFTHIT
	sewrepair = TRUE
	nodismemsleeves = TRUE
	sellprice = 20
	armor_class = ARMOR_CLASS_LIGHT
	allowed_race = NON_DWARVEN_RACE_TYPES
	flags_inv = HIDEBOOB|HIDECROTCH

/obj/item/clothing/suit/roguetown/armor/basiceast/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_HONORBOUND)

/obj/item/clothing/suit/roguetown/armor/basiceast/loadout
	name = "aesthetic simple dobo robe"

/obj/item/clothing/suit/roguetown/armor/basiceast/loadout/ComponentInitialize()
	return

/obj/item/clothing/suit/roguetown/armor/basiceast/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

//less integrity than a leather cuirass, incredibly weak to blunt damage - great against slash - standard leather value against stab
//the intent for these armors is to create specific weaknesses/strengths for people to play with

/obj/item/clothing/suit/roguetown/armor/basiceast/crafteast
	name = "decorated dobo robe"
	desc = "An eastern-style dōbō robe adorned with a crimson tassel. Its layered fabric seems reinforced by carefully sewn leather inlays along the chest, sleeves, and waist. Though retaining the flowing silhouette of a traditional robe, its construction is unmistakably martial. Heavier, tougher, and made to last more than ceremony or travel. It stands notably sturdier than your average dōbō."
	icon_state = "eastsuit2"
	item_state = "eastsuit2"
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER
	sellprice = 0

/obj/item/clothing/suit/roguetown/armor/basiceast/crafteast/loadout
	name = "aesthetic decorated dobo robe"

/obj/item/clothing/suit/roguetown/armor/basiceast/crafteast/loadout/ComponentInitialize()
	return

/obj/item/clothing/suit/roguetown/armor/basiceast/crafteast/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

//craftable variation of eastsuit, essentially requiring the presence of a tailor with relevant materials
//still weak against blunt

/obj/item/clothing/suit/roguetown/armor/basiceast/mentorsuit
	name = "old dobo robe"
	desc = "A timeworn dōbō robe, faded by years of battle, travel, and discipline. Though plain and carefully mended, it bears the quiet dignity of an old master."
	icon_state = "eastsuit1"
	item_state = "eastsuit1"
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_armor.dmi'
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER

/obj/item/clothing/suit/roguetown/armor/basiceast/mentorsuit/loadout
	name = "aesthetic old dobo robe"

/obj/item/clothing/suit/roguetown/armor/basiceast/mentorsuit/loadout/ComponentInitialize()
	return

/obj/item/clothing/suit/roguetown/armor/basiceast/mentorsuit/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/suit/roguetown/armor/plate/full/dwarven
	name = "isenban dwarven plate"
	desc = "The pride of the Mountainhomes, and the progenitor of many of their victories; \
	a multi-layered set of dwarven steel plate designed to fit a stout figure. By these means \
	will tales of triumph be written, to be retold to the next generation."
	icon = 'icons/roguetown/clothing/special/race_armor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/race_armor.dmi'
	allowed_race = list(/datum/species/dwarf, /datum/species/dwarf/mountain)
	icon_state = "dwarfchest"
	item_state = "dwarfchest"
	smelt_bar_num = 4

/obj/item/clothing/suit/roguetown/armor/plate/full/dwarven/smith
	name = "isenban splint apron"
	desc = "This is what qualifies as light armour in the throngs of the Mountainhomes; thin steel \
	plate, under which is layered dense maille. Dwarves can rarely be said to leave things to chance. \
	Affectionately dubbed an 'apron' by the soldiers of Isenban companies, as it is usually worn by smiths."
	icon_state = "dsmithchest"
	item_state = "dsmithchest"
	armor_class = ARMOR_CLASS_MEDIUM
	body_parts_covered = CHEST|GROIN|VITALS|LEGS
	max_integrity = ARMOR_INT_CHEST_MEDIUM_STEEL
	smelt_bar_num = 3

/obj/item/clothing/suit/roguetown/armor/plate/elven_plate
	name = "woad elven plate"
	desc = "An assembly of thickly woven trunk, bound together by ancient song and tool of the oldest elven druids. It still creaks and weeps with forlorn reminiscence of a bygone era. It looks like only Elves can fit in it."
	allowed_race = list(/datum/species/elf/wood, /datum/species/human/halfelf, /datum/species/elf/dark)
	armor = ARMOR_BLACKOAK
	armor_class = ARMOR_CLASS_MEDIUM
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	icon = 'icons/roguetown/clothing/special/race_armor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/race_armor.dmi'
	icon_state = "welfchest"
	item_state = "welfchest"
	anvilrepair = /datum/skill/craft/carpentry
	smeltresult = /obj/item/rogueore/coal
	smelt_bar_num = 4
	blocksound = SOFTHIT

/obj/item/clothing/suit/roguetown/armor/plate/elven_plate/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_WOOD_ARMOR, 10)

/obj/item/clothing/suit/roguetown/armor/plate/elven_plate/light
	name = "woad elven maille"
	desc = "An assembly of woven trunk, bound together by ancient song and tool of the oldest elven druids. It still creaks and weeps with forlorn reminiscence of a bygone era. It looks like only Elves can fit in it."
	icon_state = "welfchestalt"
	item_state = "welfchestalt"
	armor_class = ARMOR_CLASS_LIGHT
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM //-27 % durability hit
	body_parts_covered = CHEST | VITALS | LEGS
