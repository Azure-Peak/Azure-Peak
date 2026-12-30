// Helmets, Special.
	// For anything that's considered 'outside the norm' and isn't already secluded into another .dm file.
	// Blacksteel's stored here, most importantly.

// Blacksteel Helmets.
	// The real star of the show.
/obj/item/clothing/head/roguetown/helmet/blacksteel/modern
	name = "blacksteel armet"
	desc = "A magnificent greathelm of blacksteel, bearing the handiwork of Psydonia's finest blacksmiths. Beneath the \
	visor most-assuredly lays a legendary guise; be it a commander's glare, a conquerer's sneer, or a champion's observance."
	icon_state = "bplatehelm"
	item_state = "bplatehelm"
	adjustable = CAN_CADJUST
	flags_inv = HIDEEARS|HIDEFACE|HIDESNOUT|HIDEHAIR

/obj/item/clothing/head/roguetown/helmet/blacksteel/modern/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, (HEAD|EARS|HAIR), (HIDEEARS|HIDEHAIR), null, 'sound/items/visor.ogg', null, UPD_HEAD)	//Standard helmet
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/head/roguetown/helmet/blacksteel/modern/attackby(obj/item/W, mob/living/user, params)
	..()
	if(istype(W, /obj/item/natural/feather) && !detail_tag)
		var/choice = tgui_input_list(user, "Choose a color.", "Plume", COLOR_MAP)
		user.visible_message(span_warning("[user] adds [W] to [src]."))
		user.transferItemToLoc(W, src, FALSE, FALSE)
		detail_color = COLOR_MAP[choice]
		detail_tag = "_detail"
		update_icon()
		if(loc == user && ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_head()
	if(istype(W, /obj/item/natural/cloth) && !altdetail_tag)
		var/choicealt = tgui_input_list(user, "Choose a color.", "Orle", COLOR_MAP+GLOB.pridelist)
		user.visible_message(span_warning("[user] adds [W] to [src]."))
		user.transferItemToLoc(W, src, FALSE, FALSE)
		altdetail_color = COLOR_MAP[choicealt]
		altdetail_tag = "_detailalt"
		if(choicealt in GLOB.pridelist)
			detail_tag = "_detailp"
		update_icon()
		if(loc == user && ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_head()

/obj/item/clothing/head/roguetown/helmet/blacksteel/modern/update_icon()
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

/obj/item/clothing/head/roguetown/helmet/blacksteel
	name = "blacksteel bucket helm"
	desc = "An antiquated greathelm of blacksteel, crested with a thick and luscious plume. How much will it take for \
	your faith to sway - and how little will it be? Will you clasp to the atrocities of the past and believe yourself \
	unredeemable, or will you mantle the burden of doing what is right? </br>‎	</br>It is never too late to \
	change; for the better, and for the worse."
	icon_state = "bkhelm"
	item_state = "bkhelm"
	body_parts_covered = FULL_HEAD
	flags_inv = HIDEEARS|HIDEFACE|HIDESNOUT
	flags_cover = HEADCOVERSEYES | HEADCOVERSMOUTH
	armor = ARMOR_PLATE_BSTEEL
	block2add = FOV_BEHIND
	max_integrity = ARMOR_INT_HELMET_BLACKSTEEL
	smeltresult = /obj/item/ingot/blacksteel
	smelt_bar_num = 2
	chunkcolor = "#303036"
	material_category = ARMOR_MAT_PLATE
	armor_class = ARMOR_CLASS_MEDIUM

/obj/item/clothing/head/roguetown/helmet/blacksteel/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/head/roguetown/helmet/heavy/bucket/crusader/blacksteel
	name = "blacksteel sugarloaf helmet"
	desc = "A greathelmet of blacksteel that offers excellent protection to the head, while also ensuring total coverage to its most vulnerable spots. It \
	resembles a freshly baked loave when worn - ergo, 'sugarloaf helmet'. Blessed fool, your faith will be challenged at every crevice-and-turn; will you \
	succumb to despair's allure, or will your virtue shine forth in Psydonia's darkest hour?"
	icon_state = "crusader_helmb3"
	icon = 'icons/roguetown/clothing/special/crusader.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/crusader.dmi'
	smeltresult = /obj/item/ingot/blacksteel
	armor = ARMOR_PLATE_BSTEEL
	block2add = FOV_BEHIND
	max_integrity = ARMOR_INT_HELMET_BLACKSTEEL
	smelt_bar_num = 2

/obj/item/clothing/head/roguetown/helmet/heavy/bucket/crusader/blacksteel/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("If handed to a Tailor, this Blacksteel Sugarloaf Helmet can be used to stitch a uniquely matching surcoat.")

/obj/item/clothing/head/roguetown/helmet/blacksteel/psythorns
	name = "crown of psydonian thorns"
	desc = "Thorns fashioned from pliable yet durable blacksteel - woven and interlinked, fashioned to be worn upon the head."
	body_parts_covered = HAIR | HEAD
	icon_state = "psybarbs"
	item_state = "psybarbs"
	icon = 'icons/roguetown/clothing/object/wrists.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head.dmi'
	alternate_worn_layer	= 8.9 //On top of helmet
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	armor_class = ARMOR_CLASS_NONE
	block2add = FOV_DEFAULT
	flags_cover = null
	flags_inv = null
	smeltresult = /obj/item/ingot/bsslag

/obj/item/clothing/head/roguetown/helmet/blacksteel/psythorns/attack_self(mob/living/user)
	. = ..()
	user.visible_message(span_warning("[user] starts to reshape the [src]."))
	if(do_after(user, 4 SECONDS))
		var/obj/item/clothing/wrists/roguetown/bracers/psythorns/P = new /obj/item/clothing/wrists/roguetown/bracers/psythorns(get_turf(src.loc))
		if(user.is_holding(src))
			user.dropItemToGround(src)
			user.put_in_hands(P)
		P.obj_integrity = src.obj_integrity
		user.adjustBruteLoss(25)
		qdel(src)
	else
		user.visible_message(span_warning("[user] stops reshaping [src]."))
		return

/obj/item/clothing/head/roguetown/helmet/blacksteel/psychains
	name = "length of psydonian chains"
	desc = "Chains fashioned from blacksteel, ritualistically worn atop helmets to testify one's unshatterable bond to Him."
	icon_state = "psychains"
	armor = ARMOR_PLATE_BSTEEL
	body_parts_covered = HAIR
	max_integrity = ARMOR_INT_SIDE_COVERAGE_BONUS //Translates into 50INT. Tremendously weaker - intended for aesthetics above all else.
	alternate_worn_layer	= 8.9 //On top of helmet
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	armor_class = ARMOR_CLASS_NONE
	block2add = FOV_DEFAULT
	flags_cover = null
	flags_inv = null
	smeltresult = /obj/item/ingot/bsslag

/obj/item/clothing/neck/roguetown/bevor/blacksteel
	name = "ancient blacksteel neckguard"
	desc = "An antiquated bevor of blacksteel, unfettered in both pristineness and protection. What good comes from creation, if you never \
	stop to savor it? </br>‎	</br>A lyfe with labor has meaning; a lyfe dedicated to labor, none."
	icon_state = "bsneckguardclassic"
	smeltresult = /obj/item/ingot/blacksteel
	armor = ARMOR_PLATE_BSTEEL
	max_integrity = ARMOR_INT_SIDE_BLACKSTEEL
	anvilrepair = /datum/skill/craft/armorsmithing

/obj/item/clothing/neck/roguetown/bevor/blacksteel/modern
	name = "blacksteel neckguard"
	desc = "A magnificent gorget of blacksteel, unfettered in both pristineness and protection. The alloyed plates covering the jawline are beheld \
	to an ornate mechanism, allowing them to be easily retracted back into the gorget without issue."
	icon_state = "bsneckguard"

// Grenzelhelmets.
	// An artifact that allows you to physically 'craft' helmet variants with the Grenzelhoftian beret on them.
/obj/item/clothing/head/roguetown/helmet/sallet/grenzelhoft
	name = "sallet w/plume hat"
	desc = "A Grenzelhoftian plume hat placed atop a regular steel sallet, staying fashionable while protecting the wearer's head to a better degree."
	icon_state = "grenzelmid"
	item_state = "grenzelmid"
	icon = 'icons/roguetown/clothing/special/grenzelhats.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/grenzelhats.dmi'
	detail_tag = "_detail"
	altdetail_tag = "_detailalt"
	resistance_flags = FIRE_PROOF
	var/picked = FALSE
	color = "#FFFFFF"
	detail_color = "#262927"
	altdetail_color = "#FFFFFF"
	max_integrity = ARMOR_INT_HELMET_STEEL + 15

/obj/item/clothing/head/roguetown/helmet/sallet/grenzelhoft/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/head/roguetown/helmet/sallet/grenzelhoft/update_icon()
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

/obj/item/clothing/head/roguetown/helmet/bascinet/etruscan/grenzelhoft
	name = "etruscan bascinet w/plume hat"
	desc = "A Grenzelhoftian plume hat placed atop an Etruscan bascinet, staying fashionable while protecting the wearer's head to a better degree."
	icon_state = "grenzelheavy"
	item_state = "grenzelheavy"
	icon = 'icons/roguetown/clothing/special/grenzelhats.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/grenzelhats.dmi'
	detail_tag = "_detail"
	altdetail_tag = "_detailalt"
	resistance_flags = FIRE_PROOF
	var/picked = FALSE
	color = "#FFFFFF"
	detail_color = "#262927"
	altdetail_color = "#FFFFFF"
	max_integrity = ARMOR_INT_HELMET_STEEL + 10

/obj/item/clothing/head/roguetown/helmet/bascinet/etruscan/grenzelhoft/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/head/roguetown/helmet/bascinet/etruscan/grenzelhoft/update_icon()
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

/obj/item/clothing/head/roguetown/helmet/sallet/visored/grenzelhoft
	name = "visored sallet w/plume hat"
	desc = "A Grenzelhoftian plume hat placed atop a visored sallet, staying fashionable while protecting the wearer's head for a better degree."
	icon_state = "grenzelvisor"
	item_state = "grenzelvisor"
	icon = 'icons/roguetown/clothing/special/grenzelhats.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/grenzelhats.dmi'
	detail_tag = "_detail"
	altdetail_tag = "_detailalt"
	resistance_flags = FIRE_PROOF
	var/picked = FALSE
	color = "#FFFFFF"
	detail_color = "#262927"
	altdetail_color = "#FFFFFF"
	max_integrity = ARMOR_INT_HELMET_STEEL + 15

/obj/item/clothing/head/roguetown/helmet/sallet/visored/grenzelhoft/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/head/roguetown/helmet/sallet/visored/grenzelhoft/update_icon()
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

/obj/item/clothing/head/roguetown/helmet/blacksteel/modern/grenzelhoft
	name = "blacksteel armet w/plume hat"
	desc = "A Grenzelhoftian plume hat placed atop a blacksteel armet, staying fashionable while protecting the wearer's head for a better degree. Aren't you the affluent mercenary."
	icon_state = "grenzelblack"
	item_state = "grenzelblack"
	icon = 'icons/roguetown/clothing/special/grenzelhats.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/grenzelhats.dmi'
	detail_tag = "_detail"
	altdetail_tag = "_detailalt"
	resistance_flags = FIRE_PROOF
	var/picked = FALSE
	color = "#FFFFFF"
	detail_color = "#262927"
	altdetail_color = "#FFFFFF"

/obj/item/clothing/head/roguetown/helmet/blacksteel/modern/grenzelhoft/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/head/roguetown/helmet/blacksteel/modern/grenzelhoft/update_icon()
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

/datum/crafting_recipe/roguetown/sewing/grenzelhelm
	name = "grenzelhoftian hat with steel sallet"
	result = list(/obj/item/clothing/head/roguetown/helmet/sallet/grenzelhoft)
	reqs = list(/obj/item/clothing/head/roguetown/grenzelhofthat = 1,
				/obj/item/clothing/head/roguetown/helmet/sallet = 1)
	blacklist = list(/obj/item/clothing/head/roguetown/helmet/sallet/iron,
					/obj/item/clothing/head/roguetown/helmet/sallet/iron/banded,
					/obj/item/clothing/head/roguetown/helmet/sallet/iron/legacy)
	craftdiff = 0
	skip_quality = TRUE

/datum/crafting_recipe/roguetown/sewing/grenzelhelm/off
	name = "take hat off steel sallet"
	result = list(/obj/item/clothing/head/roguetown/grenzelhofthat = 1, /obj/item/clothing/head/roguetown/helmet/sallet = 1)
	reqs = list(/obj/item/clothing/head/roguetown/helmet/sallet/grenzelhoft = 1)
	bypass_dupe_test = TRUE
	craftdiff = 0
	skip_quality = TRUE

/datum/crafting_recipe/roguetown/sewing/grenzelklapper
	name = "grenzelhoftian hat with klappvisier"
	result = list(/obj/item/clothing/head/roguetown/helmet/bascinet/etruscan/grenzelhoft)
	reqs = list(/obj/item/clothing/head/roguetown/grenzelhofthat = 1,
				/obj/item/clothing/head/roguetown/helmet/bascinet/etruscan = 1)
	blacklist = list(/obj/item/clothing/head/roguetown/helmet/bascinet/etruscan/iron)
	bypass_dupe_test = TRUE
	craftdiff = 0
	skip_quality = TRUE

/datum/crafting_recipe/roguetown/sewing/grenzelklapper/off
	name = "take hat off etruscan bascinet"
	result = list(/obj/item/clothing/head/roguetown/grenzelhofthat = 1, /obj/item/clothing/head/roguetown/helmet/bascinet/etruscan = 1)
	reqs = list(/obj/item/clothing/head/roguetown/helmet/bascinet/etruscan/grenzelhoft = 1)
	bypass_dupe_test = TRUE
	craftdiff = 0
	skip_quality = TRUE

/datum/crafting_recipe/roguetown/sewing/grenzelsalletvis
	name = "grenzelhoftian hat with visored sallet"
	result = list(/obj/item/clothing/head/roguetown/helmet/sallet/visored/grenzelhoft)
	reqs = list(/obj/item/clothing/head/roguetown/grenzelhofthat = 1,
				/obj/item/clothing/head/roguetown/helmet/sallet/visored = 1)
	blacklist = list(/obj/item/clothing/head/roguetown/helmet/sallet/visored/iron,
					/obj/item/clothing/head/roguetown/helmet/sallet/visored/iron/snouted,
					/obj/item/clothing/head/roguetown/helmet/sallet/visored/iron/legacy)
	bypass_dupe_test = TRUE
	craftdiff = 0
	skip_quality = TRUE

/datum/crafting_recipe/roguetown/sewing/grenzelsalletvis/off
	name = "take hat off visored sallet"
	result = list(/obj/item/clothing/head/roguetown/grenzelhofthat = 1, /obj/item/clothing/head/roguetown/helmet/sallet/visored = 1)
	reqs = list(/obj/item/clothing/head/roguetown/helmet/sallet/visored/grenzelhoft = 1)
	bypass_dupe_test = TRUE
	craftdiff = 0
	skip_quality = TRUE

/datum/crafting_recipe/roguetown/sewing/grenzelblack
	name = "grenzelhoftian hat with blacksteel armet"
	result = list(/obj/item/clothing/head/roguetown/helmet/blacksteel/modern/grenzelhoft)
	reqs = list(/obj/item/clothing/head/roguetown/grenzelhofthat = 1,
				/obj/item/clothing/head/roguetown/helmet/blacksteel/modern = 1)
	bypass_dupe_test = TRUE
	craftdiff = 0
	skip_quality = TRUE

// Heavy Helmets, Restricted.
	// 'Restricted' in the sense that only specific Mercenaries or bodytypes're meant to wear it.
/obj/item/clothing/head/roguetown/helmet/heavy/dwarven
	name = "isenban dwarven helm"
	desc = "As easily as humens are drawn to working with the earth are dwarves given easily to crafts of \
	metal. This is a typical example of a heavy dwarven helm, although little less remarkable for it; \
	there are few forces in the world which could shatter a shield wall of dwarves armed to such a standard."
	body_parts_covered = HEAD|MOUTH|NOSE|EYES|EARS|NECK	//This specifically omits hair so you could hang your beard out of the helm
	armor = ARMOR_PLATE
	allowed_race = list(/datum/species/dwarf, /datum/species/dwarf/mountain)
	icon = 'icons/roguetown/clothing/special/culturearmor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/culturearmor_onmob.dmi'
	icon_state = "dwarfhead"
	item_state = "dwarfhead"
	bloody_icon = 'icons/effects/blood64.dmi'
	smeltresult = /obj/item/ingot/steel
	experimental_inhand = FALSE
	experimental_onhip = FALSE

/obj/item/clothing/head/roguetown/helmet/heavy/dwarven/smith
	name = "isenban smith helm"
	desc = "A hardy dwarven helmet. It lets one's dwarvenly beard to poke out. \
	This one is intended for the smiths of the clan. No less protective. All the more stylish."
	icon_state = "dsmithhead"
	item_state = "dsmithhead"

/obj/item/clothing/head/roguetown/helmet/heavy/elven_helm
	name = "woad elven helm"
	desc = "A helm of thickly woven trunk, kept alive by ancient song and shaped to guard both face and spirit. Living \
	fibers tighten and shift with each movement, as if the forest itself resists every blow struck against it. It is not \
	merely worn - it watches alongside its bearer."
	allowed_race = list(/datum/species/elf/wood, /datum/species/human/halfelf, /datum/species/elf/dark)
	body_parts_covered = FULL_HEAD|NECK
	armor = ARMOR_BLACKOAK //Resistant to blunt & stab, but very weak to slash.
	icon = 'icons/roguetown/clothing/special/culturearmor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/culturearmor_onmob.dmi'
	icon_state = "welfhead"
	item_state = "welfhead"
	block2add = FOV_BEHIND
	bloody_icon = 'icons/effects/blood64.dmi'
	drop_sound = 'sound/foley/dropsound/wooden_drop.ogg'
	smeltresult = /obj/item/rogueore/coal
	anvilrepair = /datum/skill/craft/carpentry
	max_integrity = ARMOR_INT_HELMET_HEAVY_IRON // Weaker than usual because it is good vs blunt and stab
	blocksound = SOFTHIT
	experimental_inhand = FALSE
	experimental_onhip = FALSE

/obj/item/clothing/head/roguetown/helmet/heavy/elven_helm/light
	name = "woad elven barbute"
	desc = "A helm of woven trunk, kept alive by ancient song and crowned with living leaves of endless verdure. Lighter and more pliant \
	than it's fuller counterpart, it bends with the will of it's bearer, never truly severed from the living grove."
	body_parts_covered = HEAD|HAIR|NOSE|EARS|NECK
	icon = 'icons/roguetown/clothing/special/culturearmor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/culturearmor_onmob.dmi'
	icon_state = "welfheadalt"
	item_state = "welfheadalt"
	block2add = null
	max_integrity = ARMOR_INT_HELMET_IRON
	armor_class = ARMOR_CLASS_LIGHT

/obj/item/clothing/head/roguetown/helmet/heavy/elven_helm/autumn
	name = "autumnwoad elven helm"
	desc = "A helmet of thickly woven trunk, kept alive by ancient song and bristled with leaves \
	of perpetual autumnage. Unblossomed woadmaille can be splintered far easier than their \
	springlyfed counterparts, but - consequently - becomes far lighter to maneuver with. </br>'..the \
	winter winds will be much colder, now you're not here..'"
	icon = 'icons/roguetown/clothing/special/culturearmor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/culturearmor_onmob.dmi'
	icon_state = "awelfhead"
	item_state = "awelfhead"
	bloody_icon = 'icons/effects/blood64.dmi'
	armor_class = ARMOR_CLASS_LIGHT //Very good protection against stabbing and crushing, but completely unprotected to cutting and chopping. Unique to this specific class, and appropriately weakened to compensate.
	max_integrity = ARMOR_INT_HELMET_HARDLEATHER //-15% durability hit, with 250HP instead of 300HP.

/obj/item/clothing/head/roguetown/helmet/heavy/elven_helm/autumn/light
	name = "autumnwoad elven barbute"
	desc = "A helmet of woven trunk, kept alive by ancient song and bristled with leaves \
	of perpetual autumnage. Unblossomed woadmaille can be splintered far easier than their \
	springlyfed counterparts, but - consequently - becomes far lighter to maneuver with. </br>'..the \
	winter winds will be much colder, now you're not here..'"
	icon = 'icons/roguetown/clothing/special/culturearmor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/culturearmor_onmob.dmi'
	icon_state = "awelfheadalt"
	item_state = "awelfheadalt"
	bloody_icon = 'icons/effects/blood64.dmi'
	armor_class = ARMOR_CLASS_LIGHT //Very good protection against stabbing and crushing, but completely unprotected to cutting and chopping. Unique to this specific class, and appropriately weakened to compensate.
	max_integrity = ARMOR_INT_HELMET_LEATHER //-33% durability hit, with 200HP instead of 300HP.
	body_parts_covered = HEAD|HAIR|NOSE|EARS

// Unique Helmets, Special.
	// Pretty much anything else that doesn't fit in the preceding categories (or just hasn't been sorted yet. No shame there.)
