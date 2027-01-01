// Armor, Light.
	// Handles anything worn on the chest, and - more specifically - anything without an AC rating.
	// Gambesons, leathers, and anything else relatively simple falls under here.

// Gambesons.
	// Padded jackets to keep your insides-- well, inside.
/obj/item/clothing/suit/roguetown/armor/gambeson
	name = "gambeson"
	desc = "A thick jacket of cloth, and the finest compatriot to alloyed chestpieces. In tymes of peace, the humble gambeson wards off a blizzard's chill - and in tymes of peril, it rebukes the crippling blows of bludgeons-and-bows alike."
	icon_state = "gambeson_grey"
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	armor = ARMOR_PADDED
	blocksound = SOFTUNDERHIT
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM
	pickup_sound = 'sound/foley/equip/equip_armor.ogg'
	equip_sound = 'sound/foley/equip/equip_armor.ogg'
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	sewrepair = TRUE
	color = "#ad977d"
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	armor_class = ARMOR_CLASS_LIGHT
	chunkcolor = "#978151"
	material_category = ARMOR_MAT_LEATHER
	cold_protection = 10
	var/shiftable = TRUE
	var/shifted = FALSE

/obj/item/clothing/suit/roguetown/armor/gambeson/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/suit/roguetown/armor/gambeson/attack_right(mob/user)
	if(!shiftable)
		return
	if(shifted)
		if(alert(user, "Would you like to wear your gambeson normally? This restores the new greyscaled style.",, "Yes", "No") != "No")
			icon_state = "gambeson_grey"
			color = "#976E6B"
			update_icon()
			shifted = FALSE
			if(user)
				if(ishuman(user))
					var/mob/living/carbon/H = user
					H.update_inv_shirt()
					H.update_inv_armor()
			return
	else
		if(alert(user, "Would you like to wear your gambeson traditionally? This restores the original coloration.",, "Yes", "No") != "No")
			icon_state = "gambeson"
			color = null
			update_icon()
			shifted = TRUE
			if(user)
				if(ishuman(user))
					var/mob/living/carbon/H = user
					H.update_inv_shirt()
					H.update_inv_armor()
			return

/obj/item/clothing/suit/roguetown/armor/gambeson/dark
	color = "#646464"

/obj/item/clothing/suit/roguetown/armor/gambeson/lord
	name = "arming jacket"
	desc = "A collared jacket, purpose-woven for warfare. The flared collar and sleeves keep the wearer's dexterity from being mitigated, while its tighter presentation helps to ward off killing blows from afar."
	icon_state = "dgamb"
	body_parts_covered = COVERAGE_ALL_BUT_HANDLEGS
	color = null
	chunkcolor = null
	allowed_sex = list(MALE, FEMALE)
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER //More integ than a gamberson, at the cost of leg protection
	shiftable = FALSE

/obj/item/clothing/suit/roguetown/armor/gambeson/lord/light
	name = "light arming jacket"
	desc = "A lightweight collared jacket, purpose-woven for skirmishes and battle. The modest weight and streamlined form make it ideal for wearing under a cuirass or elegant halfplate."
	icon_state = "dgamb"
	body_parts_covered = COVERAGE_ALL_BUT_HANDLEGS
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM //More integrity and superior protection vs a light gamberson, and cheaper than a proper gamberson with the same integrity.

/obj/item/clothing/suit/roguetown/armor/gambeson/shadowrobe
	name = "thin stalker robe"
	desc = "A thick robe in royal purple, befitting a travelling noble, while remaining easy for them to slip about in.."
	allowed_race = NON_DWARVEN_RACE_TYPES
	icon_state = "shadowrobe"
	color = null
	shiftable = FALSE
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'

/obj/item/clothing/suit/roguetown/armor/gambeson/raneshen
	name = "thin desert coat"
	desc = "A slim-fitting sherwani, a Ranesheni-styled coat meant to endure in the desert's climate. This one isn't padded, meant for a noble to wear."
	icon_state = "sherwani"
	color = "#eec39a"
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'

/obj/item/clothing/suit/roguetown/armor/gambeson/light
	name = "light gambeson"
	desc = "A light and insulating jacket, hewn from cloth. Peasants tend to wear these in the colder months, though they've also been repurposed - by more desperate hands - as armor-padding."
	armor = ARMOR_PADDED_BAD
	max_integrity = ARMOR_INT_CHEST_LIGHT_BASE
	shiftable = FALSE

/obj/item/clothing/suit/roguetown/armor/gambeson/light/magenta
	color = CLOTHING_MAGENTA

/obj/item/clothing/suit/roguetown/armor/gambeson/light/dark
	color = "#646464"

/obj/item/clothing/suit/roguetown/armor/gambeson/light/magenta
	color = CLOTHING_MAGENTA

/obj/item/clothing/suit/roguetown/armor/gambeson/lord/heavy
	name = "padded arming jacket"
	desc = "A collared jacket, intended to be worn underneath plate armor. The thicker padding ensures that any gaps left within its alloyed shell are thoroughly protected - lest an unforeseen bowstrike, landing true, ruptures the vulnerable flesh beneath."
	icon_state = "dgamb"
	body_parts_covered = COVERAGE_ALL_BUT_HANDLEGS
	max_integrity = ARMOR_INT_CHEST_LIGHT_ELITE //More integ than a padded gamberson, at the cost of leg protection

/obj/item/clothing/suit/roguetown/armor/gambeson/lord/heavy/silkjacket
	name = "besilked jacket"
	desc = "A lightweight jacket, whose besilked stitchwork allows it to catch thrusts-and-arrows alike without compromise. For reasons that needn't be spoken, such traits make it coveted among lesser nobility."
	icon = 'icons/roguetown/clothing/object/shirts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/shirts.dmi'
	icon_state = "puritan_shirt"

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	name = "padded gambeson"
	desc = "A heavyweight jacket, further tightened with dorpel-styled stitchwork. On its own, it is a masterwork that can reduce a crushing blow into a slight tickle; beneath an alloyed chestplate, it can ward off anything short of a greater fireball."
	icon_state = "gambesonp_grey"
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER
	color = "#976E6B"
	shiftable = TRUE
	shifted = FALSE

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/squire
	name = "the singular squire padded gambeson"
	desc = "A gambeson with some padding, tucked and hidden away from prying Knightly eyes. Someone got lucky!"

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/holysee
	color = "#d6dce6"

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/attack_right(mob/user)
	if(!shiftable)
		return
	if(shifted)
		if(alert(user, "Would you like to wear your padded gambeson normally? -Restores greyscaling, new style.",, "Yes", "No") != "No")
			icon_state = "gambesonp_grey"
			color = "#976E6B"
			update_icon()
			shifted = FALSE
			if(user)
				if(ishuman(user))
					var/mob/living/carbon/H = user
					H.update_inv_shirt()
					H.update_inv_armor()
			return
	else
		if(alert(user, "Would you like to wear your padded gambeson traditionally? -Removes Greyscaling, old style.",, "Yes", "No") != "No")
			icon_state = "gambesonp"
			color = null
			update_icon()
			shifted = TRUE
			if(user)
				if(ishuman(user))
					var/mob/living/carbon/H = user
					H.update_inv_shirt()
					H.update_inv_armor()
			return

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/otavan
	name = "fencing gambeson"
	desc = "A large shirt with heavy padding meant to be used below armor. Will probably stop an arrow, unlikely to stop a bolt."
	icon_state = "fancygamb"
	allowed_race = NON_DWARVEN_RACE_TYPES
	color = "#5058c1"
	detail_color = "#e98738"
	detail_tag = "_detail"
	shiftable = FALSE
	var/picked = FALSE

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/otavan/attack_right(mob/user)
	..()
	if(!picked)
		var/choice = tgui_input_list(user, "Choose a color.", "Otavan colors", COLOR_MAP)
		var/playerchoice = COLOR_MAP[choice]
		picked = TRUE
		detail_color = playerchoice
		detail_tag = "_detail"
		update_icon()
		if(loc == user && ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_shirt()
			H.update_icon()

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/otavan/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/otavan/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/chargah
	name = "padded caftan"
	desc = "A long overcoat commonly worn in Naledi, Kazengun, and Aavnr - but mostly associated with steppesmen. This specific kind rivals a padded gambeson in protection."
	icon_state = "chargah"
	color = "#ffffff"
	boobed = TRUE
	shiftable = FALSE

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hatanga
	name = "beast-hide coat"
	desc = "Layered robes reinforced with quilted padding and stitched hides from formidable beasts."
	icon_state = "hatanga"
	color = "#ffffff"
	boobed = TRUE
	shiftable = FALSE

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/grenzelhoft
	name = "grenzelhoftian hip-shirt"
	desc = "Padded shirt for extra comfort and protection, adorned in vibrant colors."
	body_parts_covered = COVERAGE_ALL_BUT_HANDLEGS
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	icon_state = "grenzelshirt"
	boobed = FALSE // Temporary fix, set to FALSE because for some reason boobed and details don't want to work together, removing the ability to dye it or it's details for the onmob
	detail_tag = "_detail"
	detail_color = CLOTHING_WHITE
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	color = "#1d1d22"
	detail_color = "#FFFFFF"
	var/picked = FALSE
	shiftable = FALSE

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/grenzelhoft/attack_right(mob/user)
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
			H.update_inv_shirt()

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/grenzelhoft/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/grenzelhoft/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/grenzelhoft/loadout
	name = "aesthetic grenzelhoftian hip-shirt"

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/grenzelhoft/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/grenzelhoft/loadout/astrocrat
	name = "thin grenzelhoftian hip-shirt"

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/raneshen
	name = "padded desert coat"
	desc = "A slim-fitting sherwani, a Ranesheni-styled coat meant to endure in the desert's climate. This one is heavily padded, meant for a warrior to wear."
	icon_state = "sherwani"
	color = "#eec39a"
	shiftable = FALSE
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hierophant
	name = "hierophant's shawl"
	icon_state = "desertrobe"
	item_state = "desertrobe"
	desc = "A thick robe intervowen with spell-laced fabrics. Thick and protective while remaining light and breezy; the perfect gear for protecting one from the threats of the sun, the desert and the daemons, yet still allowing one to cast spells aptly."
	color = null
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	naledicolor = TRUE
	shiftable = FALSE

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hierophant/loadout
	name = "aesthetic hierophant's shawl"

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hierophant/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/pontifex
	name = "pontifex's kaftan"
	icon_state = "monkleather"
	item_state = "monkleather"
	desc = "Tight boiled leathers that stretch and fit to one's frame perfectly."
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	shiftable = FALSE

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/pontifex/loadout
	name = "aesthetic pontifex's kaftan"

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/pontifex/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/inq
	name = "inquisitorial leather tunic"
	desc = "The finest leather tunic; made to ENDURE, made to INQUIRE, come heretic or hellfire."
	icon_state = "leathertunic"
	color = null
	armor = ARMOR_PADDED
	shiftable = FALSE
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/inq/cleric //trash varient for aura
	name = "worn psydonic leather tunic"
	desc = "A firm and rugged leather tunic; made to ENDURE, made to PERSIST, its seen a lot of wear and tear in its tyme."
	armor = ARMOR_PADDED_BAD
	max_integrity = ARMOR_INT_CHEST_LIGHT_BASE

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/shadowrobe
	name = "stalker robe"
	desc = "A robe-like gambeson of moth-eaten cloth and cheap purple dye. No self-respecting elf would be seen wearing this."
	allowed_race = NON_DWARVEN_RACE_TYPES
	icon_state = "shadowrobe"
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	color = null
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM + ARMOR_INT_LIGHT_BETWEENTIER_MODIFIER //225

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/shadowrobe/loadout
	name = "aesthetic stalker robe"

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/shadowrobe/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hand
	name = "hand's gambeson"
	desc = "Sturdy leather, fine silks and ornaments of gold. Opulent and imperial, for any one who must say <i>\"I am in charge.\"</i> holds no power at all."
	icon_state = "handgambeson"
	color = null
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	detail_tag = "_detail"
	detail_color = "#6e423a"
	shiftable = FALSE

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hand/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hand/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hand/advisor
	detail_color = "#6678c9"

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hand/spymaster
	detail_color = "#742277"

// Light Armor, Leather.
	// Can't forget the stiffer stuff.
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
	desc = "A Lamplighters overcoat is made to protect them both from the elements and from their own \
	tools, treated to be resistant to flames, these hardy overcoats often still aren’t enough, evidenced \
	by the many burns lamplighters seem to carry regardless."
	icon_state = "lampcoat1"
	color = null

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/lamplighter/warden
	name = "lampwarden's overcoat"
	desc = "A heavier leather overcoat favored by Lampwardens, when combined with the usual collar stand \
	covering the neck, these overcoats protect Lampwardens from the fire and oil of their own staves as they \
	escort travellers. The burns covering their grim owners are evidence that these often still aren’t ."
	icon_state = "lampcoat2"

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/confessor
	name = "confessional coat"
	desc = "A sturdy raincoat draped atop of a tightly-fastened boiled leather cuirass. Saint Astratan youths often \
	fashion little pieces of memorabilia and stitch it on the inner pockets of the coat to remind the confessors that \
	their cause is virtuous, and that they mustn't lose sight of what matters."
	icon_state = "confessorcoat"
	item_state = "confessorcoat"
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_armor.dmi'
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_BASE
	color = null
	underlayers = list(/obj/item/clothing/suit/roguetown/armor/leather/studded/cuirbouilli)

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/raneshen
	name = "megarmach scale coat"
	desc = "A set of lightweight armor fashioned from the scales of the Ranesheni \"megarmach\", an armored reptilian \
	creacher that ambushes prey by the riverside, and drags them deep into Abyssor's domain."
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
	desc = "A heavy set of hardened robes, lined with fur. The leather is composed of several creatures that were \
	notably difficult to fell by arrow. A proof or rangership among many."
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
	desc = "A padded coat bearing the same hues one would find on a Necran. Small steel braces adorn the \
	wrists, a symbol of Necra's grasp on those who serve her."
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
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	body_parts_covered = COVERAGE_ALL_BUT_HANDLEGS
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER

/obj/item/clothing/suit/roguetown/armor/leather/heavy/shadowvest
	name = "drowcraft vest"
	desc = "Traditional Drow armour, made from the hide of one of the Underdark's many beasts. Durable yet \
	still flexible, perfect for skirmishers."
	icon_state = "shadowvest"
	item_state = "shadowvest"
	allowed_race = NON_DWARVEN_RACE_TYPES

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

/obj/item/clothing/suit/roguetown/armor/corset
	name = "corset"
	desc = "A leather binding to constrict one's figure... and lungs."
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	icon_state = "corset"
	body_parts_covered = CHEST
	salvage_result = /obj/item/natural/hide/cured
	sewrepair = TRUE
	flags_inv = null
	salvage_amount = 1
	grid_height = 64
	grid_width = 64

// Light Armor, Ascendant.
	// A bit skimpy, don't you think?
/obj/item/clothing/suit/roguetown/armor/gambeson/baotha
	name = "saccharine vestments"
	desc = "Although mighty Ravox's hand demanded justice for the Eoran priestess' treachery, Eora stayed \
	it, and merely stripped her of vestments and title. The lepers would die, but they would die in comfort and love."
	icon_state = "baothagamb"
	armor_class = ARMOR_CLASS_LIGHT
	armor = ARMOR_PADDED
	color = null
	max_integrity = ARMOR_INT_CHEST_LIGHT_ANTAG
	armor_class = ARMOR_CLASS_LIGHT
	resistance_flags = FIRE_PROOF
	body_parts_covered = CHEST | GROIN | ARMS
	icon = 'icons/roguetown/clothing/object/armor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/armor.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_armor.dmi'
	smeltresult = /obj/item/ingot/component/baotha
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/suit/roguetown/armor/gambeson/baotha/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_DEPRAVED, "VESTMENTS")
	ADD_TRAIT(src, TRAIT_NODROP, CURSED_ITEM_TRAIT)

/obj/item/clothing/suit/roguetown/armor/gambeson/baotha/dropped(mob/living/carbon/human/user)
	. = ..()
	if(QDELETED(src))
		return
	qdel(src)

/obj/item/clothing/suit/roguetown/armor/gambeson/baotha/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_BAOTHA_ARMOR))

// Light Armor, Special.
	// Pretty much anything else that doesn't fit in the preceding categories (or just hasn't been sorted yet. No shame there.)
