// Pants, Light.
	// Accounts for anything that covers the ol' trunks, but isn't fully made out of maille or plate.
	// Includes Cloth, Leather, and a handful of others.

// Pants, Cloth.
	// Good ol' pantaloons.
/obj/item/clothing/under/roguetown/tights
	name = "tights"
	desc = "A pair of form-fitting tights."
	gender = PLURAL
	icon_state = "tights"
	item_state = "tights"
//	adjustable = CAN_CADJUST

/obj/item/clothing/under/roguetown/tights/random/Initialize(mapload)
	color = pick("#544236", "#435436", "#543836", "#79763f")
	..()

/obj/item/clothing/under/roguetown/tights/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Shift-right click while targeting either leg to tear a sleeve off, which can be used to bandage wounds in an emergency.")
	. += span_info("The chance to successfully tear a sleeve off scales with your character's Strength.")

/obj/item/clothing/under/roguetown/tights/black
	color = CLOTHING_BLACK

/obj/item/clothing/under/roguetown/tights/red
	color = CLOTHING_RED

/obj/item/clothing/under/roguetown/tights/green
	color = CLOTHING_GREEN

/obj/item/clothing/under/roguetown/tights/purple
	color = CLOTHING_PURPLE

/obj/item/clothing/under/roguetown/tights/jester
	desc = "Funny tights!"
	color = "#1E3B20"

/obj/item/clothing/under/roguetown/tights/lord
	color = "#865c9c"

/obj/item/clothing/under/roguetown/tights/vagrant
	r_sleeve_status = SLEEVE_TORN
	body_parts_covered = GROIN|LEG_LEFT

/obj/item/clothing/under/roguetown/tights/vagrant/l
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_TORN
	body_parts_covered = GROIN|LEG_RIGHT

/obj/item/clothing/under/roguetown/tights/vagrant/Initialize(mapload)
	color = pick("#6b5445", "#435436", "#704542", "#79763f")
	..()

/obj/item/clothing/under/roguetown/tights/sailor
	name = "sailor's pants"
	icon_state = "sailorpants"
	salvage_amount = 1

/obj/item/clothing/under/roguetown/tights/explorerpants
	name = "explorer's pants"
	desc = "Practical and modest, you hope that it will survive the next cavedive."
	icon_state = "explorerpants"
	item_state = "explorerpants"

/obj/item/clothing/under/roguetown/tights/puritan
	name = "formal breeches"
	icon_state = "monkpants"
	item_state = "monkpants"
	color = CLOTHING_BLACK

/obj/item/clothing/under/roguetown/tights/formalfancy
	name = "formal trousers"
	desc = "A formal pair of formal trousers."
	icon_state = "butlerpants"
	item_state = "butlerpants"
	detail_tag = "_detail"
	sleeved = 'icons/roguetown/clothing/special/onmob/sleeves_maids.dmi'
	salvage_result = /obj/item/natural/cloth
	detail_color = CLOTHING_DARK_GREY

/obj/item/clothing/under/roguetown/tights/shorts
	name = "trouser shorts"
	desc = "A pair of formal trouser shorts, fit for any strapping young lad."
	icon_state = "butlershorts"
	item_state = "butlershorts"
	detail_color = CLOTHING_DARK_GREY

/obj/item/clothing/under/roguetown/webs
	name = "webbing"
	desc = "A fine webbing made from spidersilk, popular fashion within the Underdark."
	gender = PLURAL
	icon_state = "webs"
	item_state = "webs"
	r_sleeve_status = SLEEVE_NOMOD
	l_sleeve_status = SLEEVE_NOMOD
	salvage_result = /obj/item/natural/silk
	salvage_amount = 1

/obj/item/clothing/under/roguetown/loincloth
	name = "loincloth"
	desc = ""
	icon_state = "loincloth"
	item_state = "loincloth"
	r_sleeve_status = SLEEVE_NOMOD
	l_sleeve_status = SLEEVE_NOMOD
	salvage_amount = 1

/obj/item/clothing/under/roguetown/loincloth/brown
	color = CLOTHING_BROWN

/obj/item/clothing/under/roguetown/loincloth/pink
	color = "#b98ae3"

/obj/item/clothing/under/roguetown/loincloth/deprived
	color = "#464040"

/obj/item/clothing/under/roguetown/tights/hose
	name = "cloth hosen"
	icon_state = "hose" //Crafting-combining datum for maille hoses can be found in chain.dm.
	item_state = "hose"
	desc = "A pair of cloth leggings, traditionally worn in conjunction with one's shortclothes. These can be combined with maille hosen for \
	the perfect blend of function-and-fashion; just pray no one has the mind to aim below the belt."
	body_parts_covered = LEGS|FEET
	detail_tag = "_detail"
	altdetail_tag = "_detailalt"
	flags_inv = null
	color = null
	detail_color = CLOTHING_WHITE
	altdetail_color = CLOTHING_WHITE

/obj/item/clothing/under/roguetown/tights/hose/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/under/roguetown/tights/hose/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)
	if(get_altdetail_tag())
		var/mutable_appearance/pic2 = mutable_appearance(icon, "[icon_state][altdetail_tag]")
		pic2.appearance_flags = RESET_COLOR
		if(get_altdetail_color())
			pic2.color = get_altdetail_color()
		add_overlay(pic2)

/obj/item/clothing/under/roguetown/tights/clothlegs
	name = "padded chausses"
	icon_state = "paddedchausses"
	desc = "A pair of cloth-armored trousers, comprised of padded hoses worn atop thickly-quilted shortclothes. Originating as an answer to \
	labors and pilgrimages through harsher terrain, it's also been mobilized as a cost-effective means of protecting militia-legs aplenty."
	detail_tag = "_detail"
	altdetail_tag = "_detailalt"
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_LEG_LEATHER
	blocksound = SOFTUNDERHIT
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	sewrepair = TRUE
	body_parts_covered = GROIN|LEGS
	cold_protection = 10
	detail_color = CLOTHING_WHITE
	altdetail_color = CLOTHING_WHITE

/obj/item/clothing/under/roguetown/tights/clothlegs/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/under/roguetown/tights/clothlegs/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)
	if(get_altdetail_tag())
		var/mutable_appearance/pic2 = mutable_appearance(icon, "[icon_state][altdetail_tag]")
		pic2.appearance_flags = RESET_COLOR
		if(get_altdetail_color())
			pic2.color = get_altdetail_color()
		add_overlay(pic2)

/obj/item/clothing/under/roguetown/tights/dhoti
	name = "dhoti"
	icon_state = "dhoti"
	item_state = "dhoti"
	detail_tag = "_detail"
	detail_color = CLOTHING_WHITE
	desc = "A pair of baggy pants of Ranesheni origin, with a long banner-like cloth draped between the two pant legs."
	salvage_result = /obj/item/natural/cloth

/obj/item/clothing/under/roguetown/tights/shalwar
	name = "shalwar pants"
	icon_state = "shalwar"
	desc = "A pair of cloth shalwar pants, with a baggy fit and a tapered ankle. Originating from Ranesheni, these pants are known for their comfort and ease of movement."
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_LEG_LEATHER
	blocksound = SOFTUNDERHIT
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	sewrepair = TRUE
	body_parts_covered = GROIN|LEGS
	cold_protection = 10
	detail_tag = "_detail"
	detail_color = CLOTHING_WHITE

/obj/item/clothing/under/roguetown/tights/shalwar/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/under/roguetown/tights/shalwar/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/under/roguetown/trou
	name = "work trousers"
	desc = "Good quality trousers worn by laborers."
	gender = PLURAL
	icon_state = "trou"
	item_state = "trou"
//	adjustable = CAN_CADJUST
	sewrepair = TRUE
	armor = ARMOR_PADDED_BAD
	blocksound = SOFTHIT
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	armor_class = ARMOR_CLASS_LIGHT
	salvage_amount = 1

/obj/item/clothing/under/roguetown/trou/shadowpants
	name = "silk tights"
	desc = "Form-fitting legwear. Almost too form-fitting."
	icon_state = "shadowpants"
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/under/roguetown/trou/beltpants
	name = "belt-buckled trousers"
	desc = "Dark leather trousers adorned with far too many buckles to be pragmatic."
	icon_state = "beltpants"
	item_state = "beltpants"

/obj/item/clothing/under/roguetown/trou/apothecary
	name = "apothecary trousers"
	desc = "Heavily padded trousers. They're stained by countless herbs."
	icon_state = "apothpants"
	item_state = "apothpants"

/obj/item/clothing/under/roguetown/trou/artipants
	name = "tinker trousers"
	desc = "Thick leather trousers designed to protect the wearer from sparks or stray gear projectiles. Judging by the scouring, it's had plenty of use."
	icon_state = "artipants"
	item_state = "artipants"

// Pants, Leather.
	// No spandex here. Sorry, fellas.
/obj/item/clothing/under/roguetown/trou/leather
	name = "leather trousers"
	armor = ARMOR_LEATHER
	icon_state = "leathertrou"
	max_integrity = ARMOR_INT_LEG_LEATHER
	resistance_flags = FIRE_PROOF
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/under/roguetown/trou/leather/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_HONORBOUND)

/obj/item/clothing/under/roguetown/trou/leather/mourning
	name = "mourning trousers"
	icon_state = "leathertrou"
	color = "#151615"

/obj/item/clothing/under/roguetown/heavy_leather_pants
	name = "hardened leather trousers"
	desc = "Thick hide cut and sewn into a pair of very protective trousers. The dense leather can \
	turn away errant chops."
	gender = PLURAL
	icon_state = "roguepants"
	item_state = "roguepants"
	sewrepair = TRUE
	armor = ARMOR_LEATHER
	blocksound = SOFTHIT
	max_integrity = ARMOR_INT_LEG_HARDLEATHER
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	r_sleeve_status = SLEEVE_NOMOD
	l_sleeve_status = SLEEVE_NOMOD
	resistance_flags = FIRE_PROOF
	armor_class = ARMOR_CLASS_LIGHT
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/under/roguetown/heavy_leather_pants/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_HONORBOUND)

/obj/item/clothing/under/roguetown/heavy_leather_pants/shorts
	name = "hardened leather shorts"
	desc = "A thick hide pair of shorts, favored by some for their ease of motion in spite of \
	being less protective than full trousers."
	icon_state = "rogueshorts"
	item_state = "rogueshorts"
	body_parts_covered = GROIN
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 1

/obj/item/clothing/under/roguetown/heavy_leather_pants/otavan
	name = "otavan leather trousers"
	desc = "padded leather armor made by Otavan tailors, its quality is remarkable."
	icon_state = "fencerpants"

/obj/item/clothing/under/roguetown/heavy_leather_pants/otavan/shepherd
	name = "shepherd's pants"
	desc = "A pair of white pants decorated with red stripes and traditional patterning."
	icon_state = "shepherdpants"
	color = "#FFFFFF"

/obj/item/clothing/under/roguetown/heavy_leather_pants/otavan/generic
	name = "fencing breeches"
	desc = "A pair of loose breeches with leather reinforcements on the waist and legs. Worn with a cup."
	icon_state = "fencingbreeches"
	detail_tag = "_detail"
	color = "#FFFFFF"
	detail_color = "#5E4440"
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/under/roguetown/heavy_leather_pants/otavan/generic/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/under/roguetown/heavy_leather_pants/otavan/generic/Initialize(mapload)
	..()
	update_icon()

/obj/item/clothing/under/roguetown/heavy_leather_pants/otavan/generic/loadout
	name = "aesthetic fencing breeches"

/obj/item/clothing/under/roguetown/heavy_leather_pants/otavan/generic/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/under/roguetown/heavy_leather_pants/grenzelpants
	name = "grenzelhoftian paumpers"
	desc = "Padded pants for extra comfort and protection, adorned in vibrant colors."
	icon_state = "grenzelpants"
	item_state = "grenzelpants"
	detail_tag = "_detail"
	var/picked = FALSE
	armor_class = ARMOR_CLASS_LIGHT
	color = "#262927"
	detail_color = "#FFFFFF"
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 1

/obj/item/clothing/under/roguetown/heavy_leather_pants/grenzelpants/attack_right(mob/user)
	..()
	if(!picked)
		var/choice = tgui_input_list(user, "Choose a color.", "Grenzelhoft colors", COLOR_MAP)
		var/playerchoice = COLOR_MAP[choice]
		picked = TRUE
		detail_color = playerchoice
		detail_tag = "_detail"
		update_icon()
		if(loc == user && ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_pants()

/obj/item/clothing/under/roguetown/heavy_leather_pants/grenzelpants/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/under/roguetown/heavy_leather_pants/grenzelpants/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/under/roguetown/heavy_leather_pants/grenzelpants/loadout
	name = "aesthetic grenzelhoftian paumpers"

/obj/item/clothing/under/roguetown/heavy_leather_pants/grenzelpants/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants1
	name = "cut-throat's pants"
	desc = "Foreign pants, with leather insewns."
	icon_state = "eastpants1"
	allowed_race = NON_DWARVEN_RACE_TYPES
	max_integrity = ARMOR_INT_LEG_HARDLEATHER

/obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants1/loadout
	name = "aesthetic cut-throat's pants"

/obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants1/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants2
	name = "strange ripped pants"
	desc = "Weird pants typically worn by the destitute in Kazengun. Or, those looking to make a fashion statement."
	icon_state = "eastpants2"
	allowed_race = NON_DWARVEN_RACE_TYPES
	max_integrity = ARMOR_INT_LEG_HARDLEATHER

/obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants2/loadout
	name = "aesthetic strange ripped pants"

/obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants2/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/under/roguetown/heavy_leather_pants/kazengun //no, not 'eastpants3', silly!
	name = "gambeson trousers"
	desc = "A form of Kazengunite peasant's trousers. The fabric used in their manufacture is strong, and could probably turn away a few blows."
	icon_state = "baggypants"
	item_state = "baggypants"
	max_integrity = ARMOR_INT_LEG_HARDLEATHER

/obj/item/clothing/under/roguetown/heavy_leather_pants/shadowpants
	name = "silk tights"
	desc = "Form-fitting legwear. Almost too form-fitting."
	icon_state = "shadowpants"
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/under/roguetown/heavy_leather_pants/shadowpants/loadout
	name = "aesthetic shadowy silk tights"

/obj/item/clothing/under/roguetown/heavy_leather_pants/shadowpants/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/under/roguetown/heavy_leather_pants/shadowpants/spymaster
	name = "hand's tights"
	desc = "Tailored from fine, unreflective silk that clings close to the form."
	icon_state = "handpants"

/obj/item/clothing/under/roguetown/heavy_leather_pants/bronzeskirt
	name = "bronze chain skirt"
	desc = "A knee-length maille skirt, made with hundreds of small bronze rings. It wards cuts against the thighs without slowing the feet."
	icon_state = "chain_skirt"
	item_state = "chain_skirt"
	color = "#f9d690"
	blocksound = CHAINHIT
	resistance_flags = FIRE_PROOF
	sewrepair = FALSE
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/bronze //Reskinned version of the Barbarian's heavy leather trousers. 1:1 functionality, but without the ability to sew-repair.

/obj/item/clothing/under/roguetown/trou/leathertights
	name = "leather tights"
	desc = "Classy leather tights, form-fitting but tasteful."
	icon_state = "leathertights"
	item_state = "leathertights"
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/under/roguetown/trou/leather/pontifex
	name = "pontifex's chaqchur"
	desc = "A handmade pair of baggy, thin leather pants. They end in a tight stocking around the calf, ballooning out around the thigh."
	icon_state = "monkpants"
	item_state = "monkpants"
	naledicolor = TRUE
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/under/roguetown/trou/leather/pontifex/loadout
	name = "aesthetic pontifex's chaqchur"

/obj/item/clothing/under/roguetown/trou/leather/pontifex/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/under/roguetown/trou/leather/pontifex/raneshen
	name = "baggy desert pants"
	desc = "A handmade pair of baggy, thin leather pants. Keeps sand out of your boots, sun off your legs, and a creacher's fangs from piercing your ankles."
	naledicolor = FALSE

/obj/item/clothing/under/roguetown/trou/leather/eastern
	icon_state = "eastpants1"
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/under/roguetown/trou/leather/courtphysician
	name = "sanguine trousers"
	desc = "A pair of formal trousers, clean to the best of the servant's ability, but some bloodstains are impossible to rid them of"
	icon_state = "docpants"
	salvage_result = /obj/item/natural/silk
	item_state = "docpants"
	icon = 'icons/roguetown/clothing/special/courtphys.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_courtphys.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/courtphys.dmi'

// Pants, Skirts.
	// Also known as 'kilts'. They're very masculine, mind you!
/obj/item/clothing/under/roguetown/skirt
	name = "skirt"
	desc = "Long, flowing, and modest."
	icon_state = "skirt"
	item_state = "skirt"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/pants.dmi'
	sleevetype = "skirt"
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_pants.dmi'
	alternate_worn_layer = (SHIRT_LAYER)
	salvage_amount = 1
	var/shiftable = TRUE
	var/shifted = FALSE

/obj/item/clothing/under/roguetown/skirt/random
	name = "skirt"

/obj/item/clothing/under/roguetown/skirt/random/Initialize(mapload)
	color = pick("#6b5445", "#435436", "#704542", "#79763f", CLOTHING_BLUE)
	..()

/obj/item/clothing/under/roguetown/skirt/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Shift-right click while targeting either leg to tear a sleeve off, which can be used to bandage wounds in an emergency.")
	. += span_info("The chance to successfully tear a sleeve off scales with your character's Strength.")

/obj/item/clothing/under/roguetown/skirt/blue
	color = CLOTHING_BLUE

/obj/item/clothing/under/roguetown/skirt/green
	color = CLOTHING_GREEN

/obj/item/clothing/under/roguetown/skirt/red
	color = CLOTHING_RED

/obj/item/clothing/under/roguetown/skirt/brown
	color = CLOTHING_BROWN

/obj/item/clothing/under/roguetown/skirt/black
	color = CLOTHING_BLACK

/obj/item/clothing/under/roguetown/skirt/desert
	name = "desert skirt"
	desc = "At least it cools me off, but what of the modesty?"
	icon_state = "desertskirt"
	item_state = "desertskirt"

/obj/item/clothing/under/roguetown/skirt/short
	name = "short skirt"
	desc = "short, flowing, and not very modest."
	item_state = "surcoatshortskirt"
	icon_state = "surcoatshortskirt"

/obj/item/clothing/under/roguetown/skirt/baotha
	name = "saccharine fauldcoat"
	desc = "Even as her sister gasped in despair and Ravox yelled in righteous fury, Baotha was born; her ploy was complete. She was cast out without protest. The Eleven became the Ten."
	armor = ARMOR_PADDED
	icon_state = "baothaskirt"
	chunkcolor = "#6d1c87"
	resistance_flags = FIRE_PROOF
	armor_class = ARMOR_CLASS_LIGHT
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER + 150
	body_parts_covered = GROIN | LEGS
	smeltresult = /obj/item/ingot/component/baotha
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/under/roguetown/skirt/baotha/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_DEPRAVED, "SKIRT")
	ADD_TRAIT(src, TRAIT_NODROP, CURSED_ITEM_TRAIT)

/obj/item/clothing/under/roguetown/skirt/baotha/dropped(mob/living/carbon/human/user)
	. = ..()
	if(QDELETED(src))
		return
	qdel(src)

/obj/item/clothing/under/roguetown/skirt/baotha/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_BAOTHA_ARMOR))

/obj/item/clothing/under/roguetown/skirt/courtphysician
	name = "sanguine skirt"
	desc = "An elegant velvet skirt that does you no good when running to someone's aid."
	icon_state = "docskirt"
	item_state = "docskirt"
	icon = 'icons/roguetown/clothing/special/courtphys.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_courtphys.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/courtphys.dmi'
	detail_tag = "_detail"
	detail_color = CLOTHING_RED
	alternate_worn_layer = (SHIRT_LAYER)
	salvage_result = /obj/item/natural/silk

/obj/item/clothing/under/roguetown/skirt/courtphysician/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/under/roguetown/skirt/courtphysician/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/under/roguetown/skirt/gambeson
	name = "gambesoned kilt"
	desc = "Long, flowing, and modest; and more importantly, quilted for protection."
	icon_state = "patkilt_grey"
	item_state = "patkilt_grey"
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_LEG_LEATHER
	blocksound = SOFTUNDERHIT
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	sewrepair = TRUE
	body_parts_covered = GROIN | LEGS
	cold_protection = 10
	color = "#ad977d"
	chunkcolor = "#978151"

/obj/item/clothing/under/roguetown/skirt/gambeson/attack_right(mob/user)
	if(!shiftable)
		return
	if(shifted)
		if(alert(user, "Would you like to wear your gambesoned kilt normally? This restores the new greyscaled style.",, "Yes", "No") != "No")
			icon_state = "patkilt_grey"
			color = "#976E6B"
			update_icon()
			shifted = FALSE
			if(user)
				if(ishuman(user))
					var/mob/living/carbon/H = user
					H.update_inv_pants()
			return
	else
		if(alert(user, "Would you like to wear your gambesoned kilt traditionally? This restores the original coloration.",, "Yes", "No") != "No")
			icon_state = "patkilt"
			color = null
			update_icon()
			shifted = TRUE
			if(user)
				if(ishuman(user))
					var/mob/living/carbon/H = user
					H.update_inv_pants()
			return

/obj/item/clothing/under/roguetown/skirt/gambeson/light
	name = "light gambesoned kilt"
	desc = "Long, flowing, and modest; a light padding lines the undercarriage, providing milder protection and warmth."
	icon_state = "patkilt_grey"
	item_state = "patkilt_grey"
	armor = ARMOR_PADDED_BAD
	max_integrity = ARMOR_INT_LEG_LEATHER - 50
	shiftable = FALSE

/obj/item/clothing/under/roguetown/skirt/gambeson/heavy
	name = "padded gambesoned kilt"
	desc = "Long, flowing, and modest; thickly padded, yet surprisingly unfettered in terms of agility."
	icon_state = "patkilt_grey"
	item_state = "patkilt_grey"
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_LEG_HARDLEATHER
	color = "#976E6B"

/obj/item/clothing/under/roguetown/skirt/gambeson/heavy/attack_right(mob/user)
	if(!shiftable)
		return
	if(shifted)
		if(alert(user, "Would you like to wear your padded gambesoned kilt normally? This restores the new greyscaled style.",, "Yes", "No") != "No")
			icon_state = "patkilt_grey"
			color = "#976E6B"
			update_icon()
			shifted = FALSE
			if(user)
				if(ishuman(user))
					var/mob/living/carbon/H = user
					H.update_inv_pants()
			return
	else
		if(alert(user, "Would you like to wear your padded gambesoned kilt traditionally? This restores the original coloration.",, "Yes", "No") != "No")
			icon_state = "patkilt"
			color = null
			update_icon()
			shifted = TRUE
			if(user)
				if(ishuman(user))
					var/mob/living/carbon/H = user
					H.update_inv_pants()
			return

/obj/item/clothing/under/roguetown/skirt/formal
	name = "knee-high skirt"
	desc = "A fitted skirt tailored to follow the line of the legs, narrowing toward the hem."
	icon_state = "formalskirt"
	item_state = "formalskirt"
	sleevetype = "skirt"
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_pants.dmi'
	detail_tag = "_detail"
	detail_color = CLOTHING_WHITE

// Unique Pants, Light.
	// Pretty much anything else that doesn't fit in the preceding categories (or just hasn't been sorted yet. No shame there.)
