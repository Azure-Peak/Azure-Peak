// Overwear.
	// In essence, this handles most clothes that aren't exactly Cloaks or Robes, but also aren't just like regular Shirts.
	// Think of Jackets, Coats, Vests, and other bits-and-bobs like that.

// Vests.
	// Aren't Jackets simply Vests with sleeves?
/obj/item/clothing/suit/roguetown/armor/leather/vest
	name = "leather vest"
	desc = "A leather vest. Not very protective, but fashionable."
	icon_state = "vest"
	item_state = "vest"
	color = "#514339"
	armor = ARMOR_CLOTHING
	blocksound = SOFTHIT
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	body_parts_covered = COVERAGE_TORSO
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	sewrepair = TRUE
	sleevetype = null
	sleeved = null
	armor_class = ARMOR_CLASS_NONE
	grid_height = 64
	grid_height = 64

/obj/item/clothing/suit/roguetown/armor/leather/vest/white
	color = CLOTHING_WHITE

/obj/item/clothing/suit/roguetown/armor/leather/vest/black
	color = "#3c3a38"

/obj/item/clothing/suit/roguetown/armor/leather/vest/hand
	name = "hand's vest"
	desc = "A soft vest of finest fabric."
	icon_state = "handcoat"
	color = null
	allowed_sex = list(MALE, FEMALE)
	allowed_race = NON_DWARVEN_RACE_TYPES
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'

/obj/item/clothing/suit/roguetown/shirt/courtphysician
	name = "sanguine vest"
	desc = "A silk vest, perhaps it will make it another dae without being bloodied."
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	boobed = FALSE
	icon_state = "docvest"
	item_state = "docvest"
	detail_tag = "_detail"
	detail_color = CLOTHING_RED
	salvage_result = /obj/item/natural/silk

/obj/item/clothing/suit/roguetown/shirt/courtphysician/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/shirt/courtphysician/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/shirt/courtphysician/female
	name = "sanguine blouse"
	desc = "A silk blouse, elegant, but it does you no good in surgery."
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	boobed = FALSE
	icon_state = "docblouse"
	item_state = "docblouse"
	detail_tag = "_detail"
	detail_color = CLOTHING_RED
	salvage_result = /obj/item/natural/silk

/obj/item/clothing/suit/roguetown/shirt/courtphysician/female/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/shirt/courtphysician/female/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/workervest
	name = "striped tunic"
	desc = "This cheap tunic is often used by sturdy laborious men and women."
	icon_state = "workervest"
	armor = null
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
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

/obj/item/clothing/suit/roguetown/shirt/explorer
	name = "explorer's vest"
	desc = "Vest belonging to those who seek knowledge!"
	icon_state = "explorervest"
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	body_parts_covered = CHEST|GROIN|ARMS|VITALS
	boobed = TRUE
	flags_inv = HIDECROTCH|HIDEBOOB
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	allowed_sex = list(MALE, FEMALE)
	color = null

// Jackets.
	// Or, rather, are Vests simply fearless Jackets?
/obj/item/clothing/suit/roguetown/shirt/fancyjacket
	name = "fancy jacket"
	desc = "My, so modern -- so elegant. Which fine hands sewed this?"
	icon_state = "fancyjacket"
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	body_parts_covered = CHEST|GROIN|ARMS|VITALS
	boobed = FALSE
	flags_inv = HIDECROTCH|HIDEBOOB
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	allowed_sex = list(MALE, FEMALE)

/obj/item/clothing/suit/roguetown/armor/leather/jacket/artijacket
	name = "artificer jacket"
	icon_state = "artijacket"
	desc = "A thick leather jacket adorned with fur and cog decals. The height of Hagenwald fashion."
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'

/obj/item/clothing/suit/roguetown/armor/leather/vest/winterjacket
	name = "winter jacket"
	desc = "The most elegant of furs and vivid of royal dyes combined together into a most classy jacket."
	icon_state = "winterjacket"
	detail_tag = "_detail"
	color = CLOTHING_WHITE
	detail_color = CLOTHING_BLACK

/obj/item/clothing/suit/roguetown/armor/leather/vest/winterjacket/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/leather/vest/winterjacket/lordcolor(primary,secondary)
	detail_color = primary
	update_icon()

/obj/item/clothing/suit/roguetown/armor/leather/vest/winterjacket/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	else
		GLOB.lordcolor += src

/obj/item/clothing/suit/roguetown/armor/leather/vest/winterjacket/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/suit/roguetown/armor/leather/jacket/noble
	name = "imperial jacket"
	desc = "A finely tailored coat of silken fabric, embellished with a golden trim. A fashionable style originating in the Grenzelhoft Empire, having since found favor amongst high societies abroad."
	detail_tag = "_detail"
	detail_color = CLOTHING_BLACK
	icon_state = "handcoat"
	item_state = "handcoat"
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'

/obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/courtphysician/female
	name = "sanguine jacket"
	desc = "An elegant jacket made of silk and padded with leather on the inside. It would be a shame to dirty this, but it is inevitable."
	icon_state = "docjacket"
	item_state = "docjacket"
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	color = null
	boobed = FALSE
	detail_tag = "_detail"
	detail_color = CLOTHING_RED

/obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/courtphysician/female/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/courtphysician/female/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/leather/vest/sailor
	name = "sea jacket"
	desc = "A sailor's garb."
	icon_state = "sailorvest"
	color = null
	slot_flags = ITEM_SLOT_ARMOR
	sleevetype = "shirt"
	sewrepair = TRUE

/obj/item/clothing/suit/roguetown/armor/leather/vest/sailor/nightman
	name = "silk jacket"
	desc = "A soft and comfortable jacket."
	icon_state = "nightman"
	allowed_sex = list(MALE, FEMALE)
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/suit/roguetown/armor/leather/vest/sailor/nightman
	name = "silk jacket"
	desc = "A soft and comfortable jacket."
	icon_state = "nightman"
	allowed_sex = list(MALE, FEMALE)
	allowed_race = NON_DWARVEN_RACE_TYPES

// Coats.
	// Ain't it cold outside.. ?
/obj/item/clothing/suit/roguetown/shirt/tunic/noblecoat
	name = "fancy coat"
	desc = "A fancy tunic and coat combo. How elegant."
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	alternate_worn_layer = TABARD_LAYER
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK
	icon_state = "noblecoat"
	sleevetype = "noblecoat"
	detail_tag = "_detail"
	detail_color = CLOTHING_AZURE
	color = CLOTHING_WHITE
	boobed = TRUE

/obj/item/clothing/suit/roguetown/shirt/tunic/noblecoat/astrocrat
	detail_color = CLOTHING_BLACK

/obj/item/clothing/suit/roguetown/shirt/dress/captainrobe
	name = "foreign robes"
	desc = "Flower-styled robes. The Azurian Trading Company's factor swears they came up the harbor from the southern Kazengunese region."
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	icon_state = "eastsuit4"
	item_state = "eastsuit4"
	allowed_race = NON_DWARVEN_RACE_TYPES
	sellprice = 25

/obj/item/clothing/suit/roguetown/armor/longcoat
	name = "longcoat"
	desc = "A padded longcoat meant to keep you warm in the frigid winters."
	icon_state = "longcoat"
	color = CLOTHING_BLACK
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT|ITEM_SLOT_CLOAK
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	sewrepair = TRUE
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	grid_width = 64
	grid_height = 64
	attachment_component = null

/obj/item/clothing/suit/roguetown/armor/longcoat/brown
	color = "#997C4F"

/obj/item/clothing/suit/roguetown/armor/longcoat/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/storage/concrete/roguetown/cloak)

/obj/item/clothing/suit/roguetown/armor/longcoat/snowcoat
	name = "snowcoat"
	desc = "Furred garments, fitted to the masculine form. Brought over to Azuria by Gronnic travelers and traders, the thick pelts do \
	wonders for thwarting the winter's bite."
	icon_state = "gronncoat"
	color = null
	salvage_result = /obj/item/natural/fur
	boobed = FALSE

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
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	sleevetype = "shirt"
	max_integrity = ARMOR_INT_CHEST_CIVILIAN
	armor_class = ARMOR_CLASS_LIGHT
	allowed_sex = list(MALE, FEMALE)
	allowed_race = CLOTHED_RACES_TYPES

/obj/item/clothing/suit/roguetown/armor/silkcoat/Initialize(mapload)
	. = ..()
	color = pick(CLOTHING_PURPLE, null,CLOTHING_GREEN, CLOTHING_RED)

/obj/item/clothing/suit/roguetown/armor/basiceast
	name = "simple dobo robe"
	desc = "An eastern-style dōbō robe with white lapels. Its fabric is said to be folded and woven a \
	thousand times to turn aside cuts and stabs alike, though it is notoriously prone to unraveling beneath heavy blunt force."
	icon_state = "eastsuit3"
	item_state = "eastsuit3"
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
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
	. = ..() //less integrity than a leather cuirass, incredibly weak to blunt damage - great against slash - standard leather value against stab
	loadoutize() //the intent for these armors is to create specific weaknesses/strengths for people to play with

/obj/item/clothing/suit/roguetown/armor/basiceast/crafteast
	name = "decorated dobo robe"
	desc = "An eastern-style dōbō robe adorned with a crimson tassel. Its layered fabric seems reinforced \
	by carefully sewn leather inlays along the chest, sleeves, and waist. Though retaining the flowing \
	silhouette of a traditional robe, its construction is unmistakably martial. Heavier, tougher, and \
	made to last more than ceremony or travel. It stands notably sturdier than your average dōbō."
	icon_state = "eastsuit2"
	item_state = "eastsuit2"
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER
	sellprice = 0

/obj/item/clothing/suit/roguetown/armor/basiceast/crafteast/loadout
	name = "aesthetic decorated dobo robe"

/obj/item/clothing/suit/roguetown/armor/basiceast/crafteast/loadout/ComponentInitialize()
	return

/obj/item/clothing/suit/roguetown/armor/basiceast/crafteast/loadout/Initialize(mapload)
	. = ..() //craftable variation of eastsuit, essentially requiring the presence of a tailor with relevant materials
	loadoutize() //still weak against blunt

/obj/item/clothing/suit/roguetown/armor/basiceast/mentorsuit
	name = "old dobo robe"
	desc = "A timeworn dōbō robe, faded by years of battle, travel, and discipline. Though plain and carefully \
	mended, it bears the quiet dignity of an old master."
	icon_state = "eastsuit1"
	item_state = "eastsuit1"
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER

/obj/item/clothing/suit/roguetown/armor/basiceast/mentorsuit/loadout
	name = "aesthetic old dobo robe"

/obj/item/clothing/suit/roguetown/armor/basiceast/mentorsuit/loadout/ComponentInitialize()
	return

/obj/item/clothing/suit/roguetown/armor/basiceast/mentorsuit/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/suit/roguetown/shirt/tunic/winter
	name = "winter coat"
	desc = "A thick, well-crafted winter coat designed to retain heat and protect against harsh cold while remaining comfortable for daily wear."
	icon_state = "wintercoat"
	item_state = "wintercoat"
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK
	boobed = FALSE
	detail_tag = "_detail"
	color = "#99CCFF"
	detail_color = "#FFFFFF"

/obj/item/clothing/suit/roguetown/armor/leather/heavy/tailcoat
	name = "tailcoat"
	desc = "A finely-sewn tailcoat often worn by those on the brink of the upper echelons of Astratan caste."
	icon_state = "butlercoat"
	item_state = "butlercoat"
	detail_tag = "_detail"
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	armor = ARMOR_LEATHER
	detail_color = CLOTHING_DARK_GREY
	slot_flags = ITEM_SLOT_ARMOR

/obj/item/clothing/suit/roguetown/armor/leather/druid
	name = "druid armor"
	desc = "A carefully layered armor of cured leather, living oak bark, and woven leaves. Flexible yet resilient, it carries the quiet strength of the forest."
	icon_state = "druidarmor"
	item_state = "druidarmor"
	color = null
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	slot_flags = ITEM_SLOT_ARMOR
	armor = ARMOR_LEATHER

/obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/courtphysician
	name = "sanguine coat"
	desc = "A padded coat made of a leather, perhaps this may keep the bloodstains away."
	icon_state = "doccoat"
	item_state = "doccoat"
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	color = null
	boobed = FALSE
	detail_tag = "_detail"
	detail_color = CLOTHING_RED

/obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/courtphysician/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/courtphysician/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

// Overwear, Special.
	// Pretty much anything else that doesn't fit in the preceding categories (or just hasn't been sorted yet. No shame there.)
/obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat
	name = "regal coat"
	desc = "A finely crafted leather coat adorned with rosas. A favorite among the more modest of Otavan nobility, \
	who choose not to clad themselves in silver."
	icon_state = "rosacoat7"
	icon = 'icons/roguetown/clothing/special/special.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/special_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/special_onmob.dmi'
	salvage_result = /obj/item/natural/hide/cured
	boobed = FALSE

/obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat/two
	name = "courtly coat"
	icon_state = "rosacoat8"

/obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat/three
	name = "royal coat"
	icon_state = "rosacoat9"

/obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat/four
	name = "stately coat"
	icon_state = "rosacoat10"
