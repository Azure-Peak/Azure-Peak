// Dresses.
	// More feminine versions of Shirts that may-or-may not include coverage of the legs, as well.
	// Note that there'll probably be some overlap, but that's okay.

// Dresses, Cloth.
/obj/item/clothing/suit/roguetown/shirt/dress
	name = "dress"
	desc = "A simple dress worn by women and the bold."
	body_parts_covered = CHEST|GROIN|LEGS|VITALS
	icon_state = "dress"
	item_state = "dress"
	allowed_sex = list(MALE, FEMALE)
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	flags_inv = HIDECROTCH|HIDEBOOB
	slot_flags = ITEM_SLOT_ARMOR
	icon = 'icons/roguetown/clothing/object/dresses.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/dresses.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_dresses.dmi'

/obj/item/clothing/suit/roguetown/shirt/dress/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[get_detail_state(icon_state)][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)
	if(get_altdetail_tag())
		var/mutable_appearance/pic2 = mutable_appearance(icon, "[get_detail_state(icon_state)][altdetail_tag]")
		pic2.appearance_flags = RESET_COLOR
		if(get_altdetail_color())
			pic2.color = get_altdetail_color()
		add_overlay(pic2)

/obj/item/clothing/suit/roguetown/shirt/dress/gen
	name = "dress"
	desc = "A simple dress worn by women and the bold."
	body_parts_covered = CHEST|GROIN|LEGS|VITALS
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	icon_state = "dressgen"
	item_state = "dressgen"
	color = "#6b5445"

/obj/item/clothing/suit/roguetown/shirt/dress/gen/black
	color = CLOTHING_BLACK

/obj/item/clothing/suit/roguetown/shirt/dress/gen/blue
	color = CLOTHING_BLUE

/obj/item/clothing/suit/roguetown/shirt/dress/gen/purple
	color = CLOTHING_PURPLE

/obj/item/clothing/suit/roguetown/shirt/dress/gen/random/Initialize(mapload)
	color = pick("#6b5445", "#435436", "#704542", "#79763f", CLOTHING_BLUE)
	..()

/obj/item/clothing/suit/roguetown/shirt/dress/silkdress
	name = "chemise"
	desc = "Comfortable yet elegant, it offers both style and comfort for everyday wear."
	body_parts_covered = CHEST|GROIN|LEGS|VITALS
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	icon_state = "silkdress"
	item_state = "silkdress"
	color = "#e6e5e5"
	salvage_result = /obj/item/natural/silk
	salvage_amount = 2

/obj/item/clothing/suit/roguetown/shirt/dress/silkdress/princess
	color = CLOTHING_WHITE

/obj/item/clothing/suit/roguetown/shirt/dress/silkdress/princess/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	GLOB.lordcolor += src

/obj/item/clothing/suit/roguetown/shirt/dress/silkdress/princess/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/suit/roguetown/shirt/dress/silkdress/black
	color = CLOTHING_BLACK

/obj/item/clothing/suit/roguetown/shirt/dress/silkdress/green
	color = CLOTHING_DARK_GREEN

/obj/item/clothing/suit/roguetown/shirt/dress/silkdress/random/Initialize(mapload)
	. = ..()
	color = pick("#e6e5e5", "#52BE80", "#C39BD3", "#EC7063","#5DADE2")

/obj/item/clothing/suit/roguetown/shirt/dress/gen/sexy
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	name = "sheer dress"
	desc = "A scandalously short dress made of extra fine fibers for a semi-sheer look."
	body_parts_covered = null
	icon_state = "sexydress"
	sleevetype = null
	sleeved = null
	flags_inv = HIDECROTCH|HIDEBOOB

/obj/item/clothing/suit/roguetown/shirt/dress/gen/sexy/random/Initialize(mapload)
	. = ..()
	color = pick(CLOTHING_WHITE, CLOTHING_RED, CLOTHING_PURPLE, CLOTHING_MAGENTA, CLOTHING_TEAL, CLOTHING_BLACK)

/obj/item/clothing/suit/roguetown/shirt/dress/gen/sexy/black/Initialize(mapload)
	. = ..()
	color = CLOTHING_BLACK

/obj/item/clothing/suit/roguetown/shirt/dress/slit
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	name = "slitted dress"
	desc = "A finely sewn dress with a slit to expose the thigh, how scandalous!"
	icon_state = "slitdress"
	item_state = "slitdress"
	r_sleeve_status = SLEEVE_NOMOD
	l_sleeve_status = SLEEVE_NOMOD
	color = CLOTHING_BLACK

// Dresses, Maid.
	// Do I even need to explain this?
/obj/item/clothing/suit/roguetown/shirt/dress/maid
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	name = "maid dress"
	desc = "A distinctive black dress that should be kept clean and tidy - unless you want to be disciplined."
	body_parts_covered = CHEST|GROIN|ARMS|LEGS|VITALS
	boobed = TRUE
	item_state = "maiddress"
	icon_state = "maiddress"
	var/open_wear = FALSE

/obj/item/clothing/suit/roguetown/shirt/dress/maid/attack_right(mob/user)
	switch(open_wear)
		if(FALSE)
			name = "open maid dress"
			body_parts_covered = null
			open_wear = TRUE
			flags_inv = HIDEBOOB
			to_chat(usr, span_warning("Now wearing radically!"))
		if(TRUE)
			name = "maid dress"
			body_parts_covered = CHEST|GROIN|ARMS|LEGS|VITALS
			open_wear = FALSE
			flags_inv = HIDEBOOB|HIDECROTCH
			to_chat(usr, span_warning("Now wearing normally!"))
	update_icon()
	if(user)
		if(ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_cloak()
			H.update_inv_armor()

/obj/item/clothing/suit/roguetown/shirt/dress/maidfancy
	name = "valorian maid dress"
	desc = "A dress befitting the housekeeper of a lord's staff. While not as intricate as a royal's, it is indicative of the house's status."
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	body_parts_covered = CHEST|GROIN|ARMS|VITALS
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	boobed = TRUE
	icon_state = "maiddressfancy"
	item_state = "maiddressfancy"
	detail_tag = "_detail"
	detail_color = CLOTHING_DARK_GREY
	salvage_amount = 1

/obj/item/clothing/suit/roguetown/shirt/dress/maidservant
	name = "maid gown"
	desc = "A dress worn by those of manors and noble staff. Commonly black, though some estates dye them to their house colors."
	icon_state = "maidgown"
	item_state = "maidgown"
	detail_color = CLOTHING_DARK_GREY

/obj/item/clothing/suit/roguetown/shirt/dress/green
	name = "light green dress"
	desc = "A simple light green dress, tailored to flatter the figure."
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	icon_state = "greendress"
	item_state = "greendress"
	sleevetype = null
	sleeved = null
	r_sleeve_status = SLEEVE_NOMOD
	l_sleeve_status = SLEEVE_NOMOD
	boobed = TRUE
	detail_tag = "_detail"
	altdetail_tag = "_detailalt"
	color = "#BEF686"
	detail_color = CLOTHING_WHITE
	altdetail_color = "#996633"

/obj/item/clothing/suit/roguetown/shirt/dress/blue
	name = "light blue dress"
	desc = "A simple light blue dress, tailored to flatter the figure."
	icon_state = "bluedress"
	item_state = "bluedress"
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	sleevetype = null
	sleeved = null
	r_sleeve_status = SLEEVE_NOMOD
	l_sleeve_status = SLEEVE_NOMOD
	boobed = TRUE
	detail_tag = "_detail"
	color = "#ADD8E6"
	detail_color = "#996633"

/obj/item/clothing/suit/roguetown/shirt/dress/tavern
	name = "tavern dress"
	desc = "A simple green dress with a corset, its skirt has slits for easy movement."
	icon_state = "taverndress"
	item_state = "taverndress"
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	sleevetype = null
	sleeved = null
	r_sleeve_status = SLEEVE_NOMOD
	l_sleeve_status = SLEEVE_NOMOD
	boobed = TRUE
	detail_tag = "_detail"
	color = "#BEF686"
	detail_color = "#996633"

/obj/item/clothing/suit/roguetown/shirt/dress/courtesan
	name = "courtesan dress"
	desc = "A luxurious dress designed to attract attention, often worn by courtesans."
	icon_state = "courtesandress"
	item_state = "courtesandress"
	boobed = TRUE
	detail_tag = "_detail"
	color = "#FFFF00"
	detail_color = "#FFFFFF"
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT

/obj/item/clothing/suit/roguetown/shirt/dress/nightgown
	name = "nightgown"
	desc = "An elegant and enticing nightgown, made for comfort and allure."
	icon_state = "nightgown"
	item_state = "nightgown"
	sleevetype = null
	sleeved = null
	r_sleeve_status = SLEEVE_NOMOD
	l_sleeve_status = SLEEVE_NOMOD
	boobed = TRUE
	color = "#FF0000"
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR

/obj/item/clothing/suit/roguetown/armor/armordress
	name = "padded dress"
	desc = "A thick, padded, and comfortable dress popular amongst nobility during winter. An errant gash might reveal a special secret beneath the silk: streaks of concealed leather, treated to disperse killing blows."
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	icon_state = "armordress"
	slot_flags = ITEM_SLOT_ARMOR
	armor = ARMOR_LEATHER
	blocksound = SOFTHIT
	allowed_sex = list(MALE, FEMALE)
	allowed_race = NON_DWARVEN_RACE_TYPES
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	sewrepair = TRUE
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	armor_class = ARMOR_CLASS_LIGHT
	icon = 'icons/roguetown/clothing/object/dresses.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/dresses.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_dresses.dmi'
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/suit/roguetown/armor/armordress/alt
	icon_state = "armordressalt"

/obj/item/clothing/suit/roguetown/armor/armordress/winterdress
	name = "winter dress"
	desc = "A thick, padded, and comfortable dress popular amongst nobility during winter."
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	icon_state = "winterdress"
	boobed = TRUE
	detail_tag = "_detail"
	detail_color = CLOTHING_BLACK
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	salvage_result = /obj/item/natural/silk
	salvage_amount = 2

/obj/item/clothing/suit/roguetown/armor/armordress/winterdress/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/armordress/winterdress/monarch //For the consort and apparently one migrant wave
	desc = "A thick, padded, and comfortable dress to maintain both temperature and safety when leaving the keep."
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER

/obj/item/clothing/suit/roguetown/armor/armordress/winterdress/monarch/lordcolor(primary,secondary)
	detail_color = primary
	update_icon()

/obj/item/clothing/suit/roguetown/armor/armordress/winterdress/monarch/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	else
		GLOB.lordcolor += src

/obj/item/clothing/suit/roguetown/armor/armordress/winterdress/monarch/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/suit/roguetown/armor/longcoat/snowdress
	name = "snowdress"
	desc = "Furred garments, fitted to the feminine form. Brought over to Azuria by Gronnic travelers and traders, the thick pelts do \
	wonders for thwarting the winter's bite."
	icon_state = "gronndress"
	color = null
	icon = 'icons/roguetown/clothing/object/dresses.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/dresses.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_dresses.dmi'
	boobed = FALSE
	salvage_result = /obj/item/natural/fur

// Dresses, Regal.
	// For anything that's a step above the rest.
/obj/item/clothing/suit/roguetown/shirt/dress/royal
	name = "royal gown"
	desc = "An elaborate ball gown, a favoured fashion of queens and elevated nobility throughout Psydonia." //Enigma references still exist in code, those are gonna need the chop.
	body_parts_covered = CHEST|GROIN|ARMS|VITALS
	icon_state = "royaldress"
	boobed = TRUE
	detail_tag = "_detail"
	detail_color = CLOTHING_BLACK
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL

/obj/item/clothing/suit/roguetown/shirt/dress/royal/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/shirt/dress/royal/lordcolor(primary, secondary)
	detail_color = primary
	color = secondary
	update_icon()

	if(ishuman(loc))
		var/mob/living/carbon/human/H = loc
		H.update_inv_armor()

/obj/item/clothing/suit/roguetown/shirt/dress/royal/Initialize(mapload)
	. = ..()
	GLOB.lordcolor += src
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary, GLOB.lordsecondary)

/obj/item/clothing/suit/roguetown/shirt/dress/royal/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/suit/roguetown/shirt/dress/royal/princess
	name = "pristine dress"
	desc = "A flowy, intricate dress made by the finest tailors in the land for the monarch's children."
	icon_state = "princess"
	boobed = TRUE
	detail_color = CLOTHING_BLUE
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR

/obj/item/clothing/suit/roguetown/shirt/dress/royal/prince
	name = "gilded dress shirt"
	desc = "A gold-embroidered dress shirt specially tailored for the monarch's children."
	icon_state = "prince"
	boobed = TRUE
	detail_color = CLOTHING_MAGENTA
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR

/obj/item/clothing/suit/roguetown/shirt/dress/royal/prince/lord
	desc = "A gold-embroidered dress shirt specially tailored by the finest tailors in the land for the monarch of Azuria."

/obj/item/clothing/suit/roguetown/shirt/dress/royal/hand_m
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	name = "gilded dress shirt"
	desc = "A gold-embroidered dress shirt tailored for the right hand man."
	icon_state = "prince"
	boobed = TRUE
	detail_color = CLOTHING_AZURE

/obj/item/clothing/suit/roguetown/shirt/dress/royal/hand_f
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	name = "pristine dress"
	desc = "A flowy, intricate dress made by the finest tailors in the land for the right hand man."
	icon_state = "princess"
	boobed = TRUE
	detail_color = CLOTHING_AZURE

/obj/item/clothing/suit/roguetown/shirt/dress/silkydress
	name = "silky dress"
	desc = "Despite not actually being made of silk, the legendary expertise needed to sew this puts the quality on par."
	body_parts_covered = CHEST|GROIN|ARMS|VITALS
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK
	icon_state = "silkydress"
	item_state = "silkydress"
	sleevetype = null
	sleeved = null
	flags_inv = HIDECROTCH|HIDEBOOB

/obj/item/clothing/suit/roguetown/shirt/dress/silkydress/random/Initialize(mapload)
	color = pick("#e6e5e5", "#249589", "#a32121", "#428138", "#8747b1", "#007fff")
	..()

/obj/item/clothing/suit/roguetown/shirt/dress/gown
	name = "spring gown"
	desc = "A delicate gown that captures the essence of the season of renewal."
	body_parts_covered = CHEST|GROIN|ARMS|VITALS
	icon_state = "springgown"
	boobed = TRUE
	detail_tag = "_detail"
	detail_color = CLOTHING_DARK_GREEN
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	var/picked = FALSE

/obj/item/clothing/suit/roguetown/shirt/dress/gown/summergown
	name = "summer gown"
	desc = "A breezy flowing gown fit for warm weathers."
	icon_state = "summergown"
	boobed = TRUE
	detail_color = "#e395bb"
	salvage_result = /obj/item/natural/silk
	salvage_amount = 2

/obj/item/clothing/suit/roguetown/shirt/dress/gown/fallgown
	name = "fall gown"
	desc = "A solemn long-sleeved gown that signifies the season of year's end."
	icon_state = "fallgown"
	boobed = TRUE
	detail_color = "#8b3f00"

/obj/item/clothing/suit/roguetown/shirt/dress/gown/wintergown
	name = "winter gown"
	desc = "A warm elegant gown adorned with soft fur for the cold winter."
	icon_state = "wintergown"
	boobed = TRUE
	detail_color = "#45749d"
	salvage_result = /obj/item/natural/silk
	salvage_amount = 2

/obj/item/clothing/suit/roguetown/shirt/dress/gown/wintergown/aristocratotava
	detail_color = "#1f1818ff"
	color = "#ffffffff"

/obj/item/clothing/suit/roguetown/shirt/dress/silkdress/steward
	color = null
	name = "ornate silk dress"
	desc = "A dress woven of only the finest, softest silks. Golden thread is inlaid with a deep royal crimson, expressing the owner's exquisite wealth."
	icon_state = "stewarddress"
	item_state = "stewarddress"
	icon = 'icons/roguetown/clothing/object/shirts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/shirts.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_shirts.dmi'

/obj/item/clothing/suit/roguetown/shirt/dress/silkdress/weddingdress
	name = "wedding silk dress"
	desc = "A dress woven from fine silks, with golden threads inlaid in it. Made for that special day."
	icon_state = "weddingdress"
	item_state = "weddingdress"

/obj/item/clothing/suit/roguetown/shirt/dress/velvetdress
	name = "velvet dress"
	desc = "A garment made with embroidered velvet, both elegant and warm. Poetry made manifest in swaying fabric."
	icon_state = "velvetdress"
	item_state = "velvetdress"

/obj/item/clothing/suit/roguetown/shirt/dress/nobledress
	name = "noble's pinafore"
	desc = "A comfortable dress adapted from simpler garments often worn by working-class women."
	icon_state = "nobledress"
	item_state = "nobledress"
	detail_tag = "_detail"
	detail_color = CLOTHING_WHITE

/obj/item/clothing/suit/roguetown/shirt/dress/nobledress/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/shirt/dress/nobledress/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/shirt/tunic/thinwinterdress
	name = "thin winter dress"
	desc = "A thin and light version of a comfortable dress popular amongst nobility during winter."
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	icon_state = "winterdress"
	icon = 'icons/roguetown/clothing/object/dresses.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/dresses.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_dresses.dmi'
	boobed = TRUE
	detail_tag = "_detail"
	detail_color = CLOTHING_BLACK
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	salvage_result = /obj/item/natural/silk
	salvage_amount = 2

/obj/item/clothing/suit/roguetown/shirt/tunic/thinwinterdress/triumph
	detail_color = CLOTHING_BLACK
	color = CLOTHING_BLACK

/obj/item/clothing/suit/roguetown/shirt/tunic/thinwinterdress/raneshen
	detail_color = CLOTHING_RED
	color = CLOTHING_RED

// Dresses, Special.
	// Pretty much anything else that doesn't fit in the preceding categories (or just hasn't been sorted yet. No shame there.)
/obj/item/clothing/suit/roguetown/shirt/tunic/rosa
	name = "ivory dress"
	desc = "A finely crafted dress adorned with rosas. A common sight among less silver inclined Otavan nobility."
	icon_state = "rosadress1"
	icon = 'icons/roguetown/clothing/special/special.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/special_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/special_onmob.dmi'
	boobed = FALSE

/obj/item/clothing/suit/roguetown/shirt/tunic/rosa/two
	name = "scarlet dress"
	icon_state = "rosadress2"

/obj/item/clothing/suit/roguetown/shirt/tunic/rosa/three
	name = "velvet dress"
	icon_state = "rosadress3"

/obj/item/clothing/suit/roguetown/shirt/tunic/rosa/four
	name = "obsidian dress"
	icon_state = "rosadress4"

/obj/item/clothing/suit/roguetown/shirt/tunic/rosa/five
	name = "sable dress"
	icon_state = "rosadress5"

/obj/item/clothing/suit/roguetown/shirt/tunic/rosa/six
	name = "maroon dress"
	icon_state = "rosadress6"
