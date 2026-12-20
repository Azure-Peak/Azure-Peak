/obj/item/clothing/suit/roguetown/armor/leather
	name = "leather armor"
	desc = "A flexible vest, stitched together from lengths of cured leather."
	icon_state = "roguearmor"
	body_parts_covered = COVERAGE_TORSO
	armor = ARMOR_LEATHER_NPC
	blocksound = SOFTHIT
	pickup_sound = 'sound/foley/equip/equip_armor.ogg'
	equip_sound = 'sound/foley/equip/equip_armor.ogg'
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	sewrepair = TRUE
	nodismemsleeves = TRUE
	max_integrity = ARMOR_INT_CHEST_LIGHT_BASE
	armor_class = ARMOR_CLASS_LIGHT
	salvage_result = /obj/item/natural/hide/cured
	chunkcolor = "#7e5d17"
	material_category = ARMOR_MAT_LEATHER

/obj/item/clothing/suit/roguetown/armor/leather/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_HONORBOUND)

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

/obj/item/clothing/suit/roguetown/armor/leather/jacket/artijacket
	name = "artificer jacket"
	icon_state = "artijacket"
	desc = "A thick leather jacket adorned with fur and cog decals. The height of Hagenwald fashion."

/obj/item/clothing/suit/roguetown/armor/leather/jacket/noble
	name = "imperial jacket"
	desc = "A finely tailored coat of silken fabric, embellished with a golden trim. A fashionable style originating in the Grenzelhoft Empire, having since found favor amongst high societies abroad."
	icon = 'icons/roguetown/clothing/shirts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/shirts.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_shirts.dmi'
	detail_tag = "_detail"
	detail_color = CLOTHING_BLACK
	icon_state = "handcoat"
	item_state = "handcoat"

/obj/item/clothing/suit/roguetown/armor/leather/cuirass
	name = "leather cuirass"
	desc = "A leather cuirass."
	icon_state = "leather"
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER
	color = "#7D6653"

/obj/item/clothing/suit/roguetown/armor/leather/hide
	name = "hide armor"
	desc = "A furred vest, stitched from the hide of a forest-dwelling beaste."
	icon_state = "hidearmor"
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM

/obj/item/clothing/suit/roguetown/armor/leather/studded/warden
	name = "forester's armor"
	desc = "A hardened leather harness with a large pauldron worn over a maille coat, associated with the Azurian wardens."
	icon = 'icons/roguetown/clothing/special/warden.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/warden.dmi'
	icon_state = "forestleather"

/obj/item/clothing/suit/roguetown/armor/leather/studded/warden/upgraded
	name = "forester's brigandine"
	desc = "A hardened leather harness with a large pauldron worn over a tasseted brigandine, imbued with Dendor's essence."
	icon_state = "forestbrig"
	armor = ARMOR_BRIGANDINE//is actually a brigandine now
	max_integrity = ARMOR_INT_CHEST_LIGHT_ELITE
	equip_delay_self = 50
	smeltresult = /obj/item/ingot/iron

/obj/item/clothing/suit/roguetown/armor/leather/studded
	name = "studded leather armor"
	desc = "Studded leather is the most durable of all hides and leathers and about as light."
	icon_state = "studleather"
	item_state = "studleather"
	blocksound = SOFTHIT
	armor = ARMOR_BRIGANDINE
	nodismemsleeves = TRUE
	body_parts_covered = COVERAGE_TORSO
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM // 50 less durability than light brigandines.
	smeltresult = /obj/item/ingot/iron
	sellprice = 25
	armor_class = ARMOR_CLASS_LIGHT

/obj/item/clothing/suit/roguetown/armor/leather/studded/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)


/obj/item/clothing/suit/roguetown/armor/leather/studded/psyaltrist
	name = "cuir-bouilli armor"
	desc = "A padded vest that's been reinforced with 'cuir-bouilli' - leather that's been treated, water-boiled, and composite-layered together. The \
	thickness makes it an excellent alternative to lighter cuirasses, at the cost of being unfittable beneath most dedicated suits of armor. If the \
	blacksteel-studded reinforcements and psystitchings're anything to go by, this particular vest was likely fashioned to vestume Otava's finest. "
	icon_state = "cuirbouilli"
	item_state = "cuirbouilli"
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER + ARMOR_INT_LIGHT_BETWEENTIER_MODIFIER

/obj/item/clothing/suit/roguetown/armor/leather/studded/cuirbouilli
	name = "cuir-bouilli vest"
	desc = "A padded vest that's been reinforced with 'cuir-bouilli' - leather that's been treated, water-boiled, and composite-layered together. It \
	is traditionally worn beneath a heavier cuirass to protect against bludgeons-and-thrusts, but can be confidently worn on its own without qualm."
	icon_state = "cuirbouilli"
	item_state = "cuirbouilli"
	body_parts_covered = CHEST | VITALS
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER - ARMOR_INT_LIGHT_BETWEENTIER_MODIFIER

/obj/item/clothing/suit/roguetown/armor/leather/heavy
	name = "hardened leather armor"
	desc = "A heavy steerhide jerkin with enough body to stand on its own. It forms a stiff, protective mantle \
	for its wearer, shielding from blows and weather alike."
	icon_state = "roguearmor_belt"
	item_state = "roguearmor_belt"
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER
	color = "#7D6653"

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	name = "hardened leather coat"
	desc = "A heavy steerhide jerkin that reaches past the hips and better protects the vitals."
	icon_state = "roguearmor_coat"
	item_state = "roguearmor_coat"
	body_parts_covered = COVERAGE_ALL_BUT_ARMFEET
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER
	color = "#7D6653"

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/lamplighter
	name = "lampwicker's overcoat"
	desc = "A Lamplighters overcoat is made to protect them both from the elements and from their own tools, treated to be resistant to flames, these hardy overcoats often still aren’t enough, evidenced by the many burns lamplighters seem to carry regardless."
	icon = 'icons/roguetown/clothing/special/lamplighter.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/lamplighter.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/lamplighter.dmi'
	icon_state = "lampcoat1"
	color = null

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/lamplighter/warden
	name = "lampwarden's overcoat"
	desc = "A heavier leather overcoat favored by Lampwardens, when combined with the usual collar stand covering the neck, these overcoats protect Lampwardens from the fire and oil of their own staves as they escort travellers. The burns covering their grim owners are evidence that these often still aren’t ."
	icon = 'icons/roguetown/clothing/special/lamplighter.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/lamplighter.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/lamplighter.dmi'
	icon_state = "lampcoat2"

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/confessor
	name = "confessional coat"
	desc = "A sturdy raincoat draped atop of a tightly-fastened boiled leather cuirass. Saint Astratan youths often fashion little pieces of memorabilia and stitch it on the inner pockets of the coat to remind the confessors that their cause is virtuous, and that they mustn't lose sight of what matters."
	icon_state = "confessorcoat"
	item_state = "confessorcoat"
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_armor.dmi'
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_BASE
	color = null
	underlayers = list(/obj/item/clothing/suit/roguetown/armor/leather/studded/cuirbouilli)

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/raneshen
	name = "megarmach scale coat"
	desc = "A set of lightweight armor fashioned from the scales of the Ranesheni \"megarmach\", an armored reptilian creacher that ambushes prey by the riverside, and drags them deep into Abyssor's domain."
	icon_state = "pangolin"
	item_state = "pangolin"
	color = null

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/steppe
	name = "fur-woven chargah coat"
	desc = "A finely woven chargah coat, replacing much of its scaled armor with fine furs and reinforced padding for lighter rides."
	icon_state = "chargahfur"
	item_state = "chargahfur"
	color = null

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/elven
	name = "fur-lined trophy robes"
	desc = "A heavy set of hardened robes, lined with fur. The leather is composed of several creatures that were notably difficult to fell by arrow. A proof or rangership among many."
	icon_state = "hatangafur"
	item_state = "hatangafur"
	color = null

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/elven/loadout
	name = "aesthetic fur-lined trophy robes"

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/elven/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/steppe/loadout
	name = "aesthetic fur-woven hatanga coat"

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/steppe/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/gravecoat
	name = "gravetender's coat"
	desc = "A padded coat bearing the same hues one would find on a Necran. Small steel braces adorn the wrists, a symbol of Necra's grasp on those who serve her."
	icon_state = "gravecoat"
	item_state = "gravecoat"
	max_integrity = ARMOR_INT_CHEST_LIGHT_BASE
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	color = null

/obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket
	name = "hardened leather jacket"
	desc = "A heavy leather jacket that covers the arms and protects the vitals."
	icon_state = "leatherjacketo"
	item_state = "leatherjacketo"
	body_parts_covered = COVERAGE_ALL_BUT_HANDLEGS
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER

/obj/item/clothing/suit/roguetown/armor/leather/heavy/shadowvest
	name = "drowcraft vest"
	desc = "Traditional Drow armour, made from the hide of one of the Underdark's many beasts. Durable yet still flexible, perfect for skirmishers."
	icon_state = "shadowvest"
	item_state = "shadowvest"
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/suit/roguetown/armor/leather/heavy/shadowvest/drowraider
	name = "custom-fit drowcraft vest"
	desc = "Traditional Drow armour, made from the hide of one of the Underdark's many beasts. Durable yet still flexible, perfect for skirmishers. Custom-fit for its (now deceased) wearer."
	allowed_race = list(/datum/species/elf/dark/raider)

/obj/item/clothing/suit/roguetown/armor/leather/heavy/freifechter
	name = "fencing jacket"
	desc = "A light, flexible button-up leather jacket that will keep your vitals out of harm's way."
	icon_state = "freijacket"
	item_state = "freijacket"
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER + ARMOR_INT_LIGHT_FENCER_MODIFIER
	detail_tag = "_detail"
	color = "#5E4440"
	detail_color = "#c08955"

/obj/item/clothing/suit/roguetown/armor/leather/heavy/freifechter/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/leather/heavy/freifechter/Initialize(mapload)
	..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/leather/heavy/freifechter/loadout
	name = "aesthetic fencing jacket"

/obj/item/clothing/suit/roguetown/armor/leather/heavy/freifechter/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/suit/roguetown/armor/leather/heavy/shepherd
	name = "shepherd's vest"
	desc = "A light, flexible leather vest worn by shepherds in the forested peaks of Aavnr."
	icon_state = "freijacket"
	item_state = "freijacket"
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM
	color = "#313131"

/obj/item/clothing/suit/roguetown/armor/leather/heavy/aristocrataavnr
	name = "noble's vest"
	desc = "A light, custom-tailored flimsy leather and silken vest worn by nobility in the forested peaks of Aavnr."
	icon_state = "freijacket"
	item_state = "freijacket"
	max_integrity = ARMOR_INT_CHEST_LIGHT_BASE - ARMOR_INT_LIGHT_BETWEENTIER_MODIFIER //It'll save you from a blow or two but then it'll break quickly
	color = "#292626"

/obj/item/clothing/suit/roguetown/armor/leather/bikini
	name = "leather corslet"
	desc = "Flexible cowhide armor. Lightweight, better than nothing. Trimmed to protect the heart and hips."
	body_parts_covered = CHEST|GROIN
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT // cause I never see those being used
	icon_state = "leatherkini"
	item_state = "leatherkini"
	allowed_sex = list(FEMALE, MALE)
	allowed_race = CLOTHED_RACES_TYPES
	color = "#7D6653"

/obj/item/clothing/suit/roguetown/armor/leather/studded/bikini
	name = "studded leather corslet"
	desc = "Studded leather is the most durable of all hides and leathers and about as light. Trimmed to protect the heart and hips."
	body_parts_covered = CHEST|GROIN
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	icon_state = "studleatherkini"
	item_state = "studleatherkini"
	allowed_sex = list(MALE, FEMALE)
	allowed_race = CLOTHED_RACES_TYPES

/obj/item/clothing/suit/roguetown/armor/leather/hide/bikini
	name = "hide corslet"
	desc = "A light armor of wildbeast hide. Far more durable than leather. Trimmed to protect the heart and hips."
	body_parts_covered = CHEST|GROIN
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	icon_state = "hidearmorkini"
	item_state = "hidearmorkini"
	allowed_sex = list(MALE, FEMALE)
	allowed_race = CLOTHED_RACES_TYPES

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
	sewrepair = TRUE
	sleevetype = null
	sleeved = null
	armor_class = ARMOR_CLASS_NONE
	grid_height = 64
	grid_height = 64

/obj/item/clothing/suit/roguetown/armor/leather/vest/sailor
	name = "sea jacket"
	desc = "A sailor's garb."
	icon_state = "sailorvest"
	color = null
	slot_flags = ITEM_SLOT_ARMOR
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_armor.dmi'
	sleevetype = "shirt"
	sewrepair = TRUE

/obj/item/clothing/suit/roguetown/armor/leather/vest/white
	color = CLOTHING_WHITE

/obj/item/clothing/suit/roguetown/armor/leather/vest/sailor/nightman
	name = "silk jacket"
	desc = "A soft and comfortable jacket."
	icon_state = "nightman"
	sleeved = 'icons/roguetown/clothing/onmob/armor.dmi'
	allowed_sex = list(MALE, FEMALE)
	allowed_race = NON_DWARVEN_RACE_TYPES


/obj/item/clothing/suit/roguetown/armor/leather/vest/hand
	name = "hand's vest"
	desc = "A soft vest of finest fabric."
	icon_state = "handcoat"
	color = null
	allowed_sex = list(MALE, FEMALE)
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/courtphysician
	name = "sanguine coat"
	desc = "A padded coat made of a leather, perhaps this may keep the bloodstains away."
	icon_state = "doccoat"
	item_state = "doccoat"
	color = null
	boobed = FALSE
	icon = 'icons/roguetown/clothing/special/courtphys.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_courtphys.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/courtphys.dmi'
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

/obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/courtphysician/female
	name = "sanguine jacket"
	desc = "An elegant jacket made of silk and padded with leather on the inside. It would be a shame to dirty this, but it is inevitable."
	icon_state = "docjacket"
	item_state = "docjacket"
	color = null
	boobed = FALSE
	icon = 'icons/roguetown/clothing/special/courtphys.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_courtphys.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/courtphys.dmi'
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

/obj/item/clothing/suit/roguetown/armor/leather/heavy/tailcoat
	name = "tailcoat"
	desc = "A finely-sewn tailcoat often worn by those on the brink of the upper echelons of Astratan caste."
	icon_state = "butlercoat"
	item_state = "butlercoat"
	detail_tag = "_detail"
	sleeved = 'icons/roguetown/clothing/special/onmob/sleeves_maids.dmi'
	armor = ARMOR_LEATHER
	detail_color = CLOTHING_DARK_GREY
	slot_flags = ITEM_SLOT_ARMOR

/obj/item/clothing/suit/roguetown/armor/leather/druid
	name = "druid armor"
	desc = "A carefully layered armor of cured leather, living oak bark, and woven leaves. Flexible yet resilient, it carries the quiet strength of the forest."
	icon_state = "druidarmor"
	item_state = "druidarmor"
	color = null
	icon = 'icons/roguetown/clothing/armor.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_armor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/armor.dmi'
	slot_flags = ITEM_SLOT_ARMOR
	armor = ARMOR_LEATHER

