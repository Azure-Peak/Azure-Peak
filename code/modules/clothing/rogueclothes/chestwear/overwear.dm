// Overwear.
	// In essence, this handles most clothes that aren't exactly Cloaks or Robes, but also aren't just like regular Shirts.
	// Think of Jackets, Coats, Vests, and other bits-and-bobs like that.

// Robes.
	// For covering yourself up, of course, in a priestly manner.
/obj/item/clothing/suit/roguetown/shirt/robe
	name = "robe"
	desc = ""
	body_parts_covered = CHEST|GROIN|ARMS|LEGS|VITALS
	armor = ARMOR_CLOTHING
	icon_state = "robe"
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT|ITEM_SLOT_CLOAK
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	boobed = TRUE
	flags_inv = HIDEBOOB|HIDECROTCH
	color = "#7c6d5c"
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	experimental_inhand = TRUE
	var/storage = TRUE
	grid_width = 64
	grid_height = 64

/obj/item/clothing/suit/roguetown/shirt/robe/ComponentInitialize()
	. = ..()
	if(storage)
		AddComponent(/datum/component/storage/concrete/roguetown/cloak)

/obj/item/clothing/suit/roguetown/shirt/robe/dropped(mob/living/carbon/human/user)
	..()
	if(QDELETED(user)) // Wearer is despawning (far travel etc.), contents go with them.
		return
	var/datum/component/storage/STR = GetComponent(/datum/component/storage)
	if(STR)
		var/list/things = STR.contents()
		for(var/obj/item/I in things)
			STR.remove_from_storage(I, get_turf(src))

/obj/item/clothing/suit/roguetown/shirt/robe/black
	color = CLOTHING_BLACK

/obj/item/clothing/suit/roguetown/shirt/robe/white
	color = CLOTHING_WHITE

/obj/item/clothing/suit/roguetown/shirt/robe/courtmage
	color = "#6c6c6c"

/obj/item/clothing/suit/roguetown/shirt/robe/mage/Initialize(mapload)
	color = pick("#4756d8", "#759259", "#bf6f39", "#c1b144", "#b8252c")
	. = ..()

/obj/item/clothing/suit/roguetown/shirt/robe/mageblue
	color = "#4756d8"

/obj/item/clothing/suit/roguetown/shirt/robe/magegreen
	color = "#759259"

/obj/item/clothing/suit/roguetown/shirt/robe/mageorange
	color = "#bf6f39"

/obj/item/clothing/suit/roguetown/shirt/robe/magered
	color = "#b8252c"

/obj/item/clothing/suit/roguetown/shirt/robe/mageyellow
	color = "#c1b144"

/obj/item/clothing/suit/roguetown/shirt/robe/merchant
	name = "guilder jacket"
	icon_state = "merrobe"
	color = null

/obj/item/clothing/suit/roguetown/shirt/robe/nun
	name = "nun's habit"
	color = null
	icon_state = "nun"
	item_state = "nun"
	allowed_sex = list(MALE, FEMALE)

/obj/item/clothing/suit/roguetown/shirt/robe/wizard
	name = "wizard's robe"
	desc = "Billowy, oversized robes with golden star designs. Perfect for the practicing magos."
	icon_state = "wizardrobes"
	icon = 'icons/roguetown/clothing/object/shirts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/shirts.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/shirts.dmi'
	boobed = TRUE
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	allowed_sex = list(MALE, FEMALE)
	allowed_race = NON_DWARVEN_RACE_TYPES
	color = null
	sellprice = 100

/obj/item/clothing/suit/roguetown/shirt/robe/magician
	name = "mage robe"
	desc = "Simple but finely woven robes favored by the mages. The cloth is light, warm, and practical."
	icon_state = "magerobe"
	item_state = "magerobe"
	icon = 'icons/roguetown/clothing/object/armor.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/shirts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/armor.dmi'
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	storage = FALSE
	color = null
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT

/obj/item/clothing/suit/roguetown/shirt/robe/leopard/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Right-clicking this robe allows for it to be dynamically worn as a traditional robe, or as an open robe that partially exposes the chest.")

/obj/item/clothing/suit/roguetown/shirt/robe/spellcasterrobe
	name = "spellsinger robes"
	desc = "A set of reinforced, leather-padded robes worn by spellblades."
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	armor = ARMOR_LEATHER
	armor_class = ARMOR_CLASS_LIGHT
	icon_state = "spellcasterrobe"
	slot_flags = ITEM_SLOT_ARMOR
	sleeved = null
	color = null
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL

/obj/item/clothing/suit/roguetown/shirt/robe/leopard
	name = "leopard robe"
	desc = "An exquisite silky robe with a leopard pattern."
	icon_state = "lpbathrobe"
	item_state = "lpbathrobe"
	icon = 'icons/roguetown/clothing/object/shirts.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_shirts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/shirts.dmi'
	storage = FALSE
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	var/open_wear = FALSE

/obj/item/clothing/suit/roguetown/shirt/robe/leopard/alt
	name = "open leopard robe"
	desc = "An exquisite silky robe with a leopard pattern, untied to reveal what's beneath."
	icon_state = "lpbathrobe_open"
	item_state = "lpbathrobe_open"
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	icon = 'icons/roguetown/clothing/object/shirts.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_shirts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/shirts.dmi'
	storage = FALSE
	open_wear = TRUE

/obj/item/clothing/suit/roguetown/shirt/robe/leopard/MiddleClick(mob/user)
	..()
	user.update_inv_shirt()

/obj/item/clothing/suit/roguetown/shirt/robe/leopard/attack_right(mob/user)
	switch(open_wear)
		if(FALSE)
			name = "bared leopard robe"
			desc = "An exquisite silky robe with a leopard pattern, untied to reveal what's beneath."
			body_parts_covered = GROIN
			icon_state = "lpbathrobe_open"
			item_state = "lpbathrobe_open"
			open_wear = TRUE
			flags_inv = HIDECROTCH
			to_chat(usr, span_warning("You pull back the threaded cloth, baring your heart to Psydonia's eyes."))
		if(TRUE)
			name = "leopard robe"
			desc = "An exquisite silky robe with a leopard pattern."
			body_parts_covered = CHEST|GROIN
			icon_state = "lpbathrobe"
			item_state = "lpbathrobe"
			flags_inv = HIDECROTCH|HIDEBOOB
			open_wear = FALSE
			to_chat(usr, span_warning("You cloak yourself in the threaded cloth, veiling your heart from Psydonia's eyes."))
	update_icon()
	if(user)
		if(ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_cloak()
			H.update_inv_armor()

/obj/item/clothing/suit/roguetown/shirt/robe/feld
	name = "feldsher's robe"
	desc = "Red to hide the blood."
	icon_state = "feldrobe"
	item_state = "feldrobe"

/obj/item/clothing/suit/roguetown/shirt/robe/phys
	name = "physicker's robe"
	desc = "Part robe, part butcher's apron."
	icon_state = "surgrobe"
	item_state = "surgrobe"

/obj/item/clothing/suit/roguetown/shirt/robe/archivist
	name = "archivist's robe"
	desc = "Robes belonging to seekers of knowledge."
	icon_state = "archivist"
	body_parts_covered = CHEST|GROIN|ARMS|VITALS
	boobed = FALSE
	flags_inv = HIDECROTCH|HIDEBOOB
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	allowed_sex = list(MALE, FEMALE)

/obj/item/clothing/suit/roguetown/shirt/dress/silkdress/loudmouth
	name = "crier's garb"
	desc = "A robe that speaks volumes!"
	icon_state = "loudmouthrobe"
	item_state = "loudmouthrobe"
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	color = null

/obj/item/clothing/suit/roguetown/shirt/dress/silkdress/bishop
	name = "bishop's cassock"
	desc = "Thine authority, divine; thine faith, unfettered."
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	icon_state = "bishoprobe"
	item_state = "bishoprobe"
	allowed_race = NON_DWARVEN_RACE_TYPES
	color = null

/obj/item/clothing/suit/roguetown/shirt/robe/physician
	name = "plague coat"
	desc = "Medicum morbo adhibere."
	icon_state = "physcoat"
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK
	boobed = TRUE
	color = null
	flags_inv = HIDEBOOB|HIDETAIL
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	resistance_flags = FIRE_PROOF

/obj/item/clothing/suit/roguetown/shirt/robe/magician
	name = "mage robe"
	desc = "Simple but finely woven robes favored by the mages. The cloth is light, warm, and practical."
	icon_state = "magerobe"
	item_state = "magerobe"
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	storage = FALSE
	color = null
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT

/obj/item/clothing/suit/roguetown/shirt/robe/leopard/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Right-clicking this robe allows for it to be dynamically worn as a traditional robe, or as an open robe that partially exposes the chest.")

/obj/item/clothing/suit/roguetown/shirt/robe/leopard
	name = "leopard robe"
	desc = "An exquisite silky robe with a leopard pattern."
	icon_state = "lpbathrobe"
	item_state = "lpbathrobe"
	storage = FALSE
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	var/open_wear = FALSE

/obj/item/clothing/suit/roguetown/shirt/robe/leopard/alt
	name = "open leopard robe"
	desc = "An exquisite silky robe with a leopard pattern, untied to reveal what's beneath."
	icon_state = "lpbathrobe_open"
	item_state = "lpbathrobe_open"
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	storage = FALSE
	open_wear = TRUE

/obj/item/clothing/suit/roguetown/shirt/robe/leopard/MiddleClick(mob/user)
	..()
	user.update_inv_shirt()

/obj/item/clothing/suit/roguetown/shirt/robe/leopard/attack_right(mob/user)
	switch(open_wear)
		if(FALSE)
			name = "bared leopard robe"
			desc = "An exquisite silky robe with a leopard pattern, untied to reveal what's beneath."
			body_parts_covered = GROIN
			icon_state = "lpbathrobe_open"
			item_state = "lpbathrobe_open"
			open_wear = TRUE
			flags_inv = HIDECROTCH
			to_chat(usr, span_warning("You pull back the threaded cloth, baring your heart to Psydonia's eyes."))
		if(TRUE)
			name = "leopard robe"
			desc = "An exquisite silky robe with a leopard pattern."
			body_parts_covered = CHEST|GROIN
			icon_state = "lpbathrobe"
			item_state = "lpbathrobe"
			flags_inv = HIDECROTCH|HIDEBOOB
			open_wear = FALSE
			to_chat(usr, span_warning("You cloak yourself in the threaded cloth, veiling your heart from Psydonia's eyes."))
	update_icon()
	if(user)
		if(ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_cloak()
			H.update_inv_armor()

/obj/item/clothing/suit/roguetown/shirt/robe/feld
	name = "feldsher's robe"
	desc = "Red to hide the blood."
	icon_state = "feldrobe"
	item_state = "feldrobe"

/obj/item/clothing/suit/roguetown/shirt/robe/phys
	name = "physicker's robe"
	desc = "Part robe, part butcher's apron."
	icon_state = "surgrobe"
	item_state = "surgrobe"

// Robes, Church.
	// In prayer, there is peace.
/obj/item/clothing/suit/roguetown/shirt/robe/priest
	name = "solar vestments"
	desc = "Holy vestments sanctified by divine hands. Caution is advised if not a faithful."
	icon_state = "priestrobe"
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	resistance_flags = FIRE_PROOF // astratan
	armor = ARMOR_PADDED	//Equal to gamby
	color = null
	storage = FALSE

/obj/item/clothing/suit/roguetown/shirt/robe/priest/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CHOSEN, "VESTMENTS")

/obj/item/clothing/suit/roguetown/shirt/robe/priest/equipped(mob/living/user, slot)
	..()
	if(slot != SLOT_ARMOR|SLOT_SHIRT)
		return
	if(!HAS_TRAIT(user, TRAIT_CHOSEN))	//Requires this cus it's a priest-only thing.
		return
	ADD_TRAIT(user, TRAIT_MONK_ROBE, TRAIT_GENERIC)
	to_chat(user, span_notice("With my vows to poverty and my vestments, I feel vigorous - empowered by my God!"))

/obj/item/clothing/suit/roguetown/shirt/robe/priest/dropped(mob/living/user)
	..()
	REMOVE_TRAIT(user, TRAIT_MONK_ROBE, TRAIT_GENERIC)
	to_chat(user, span_notice("I must lay down my robes and rest; even God's chosen must rest.."))

/obj/item/clothing/suit/roguetown/shirt/robe/astrata
	name = "sun robe"
	desc = "Just as Her radiance rises upon each morning, so too will order reign across the kingdoms."
	body_parts_covered = CHEST|GROIN|LEGS|VITALS
	icon_state = "astratarobe"
	icon = 'icons/roguetown/clothing/object/armor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/armor.dmi'
	sleeved = null
	boobed = TRUE
	color = null
	resistance_flags = FIRE_PROOF
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL

/obj/item/clothing/suit/roguetown/shirt/robe/undivided
	name = "undivided robe"
	desc = "Undivided, we stand - a Pantheon of Ten, shepherding Psydonia's flock towards providence."
	body_parts_covered = CHEST|GROIN|LEGS|VITALS
	icon_state = "undividedrobe"
	icon = 'icons/roguetown/clothing/object/armor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/armor.dmi'
	sleeved = null
	boobed = TRUE
	color = null
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL

/obj/item/clothing/suit/roguetown/shirt/robe/undividedcleric
	name = "undivided clerical robe"
	desc = "Undivided, we walk - a Pantheon of Ten, guiding Psydonia's wanderers towards providence."
	body_parts_covered = CHEST|GROIN|LEGS|VITALS
	icon_state = "tenclericrobe"
	sleeved = null
	boobed = TRUE
	color = null
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL

/obj/item/clothing/suit/roguetown/shirt/robe/ravox
	name = "ravox robe"
	desc = "None are above justice; none are beneath redemption."
	body_parts_covered = CHEST|GROIN|LEGS|VITALS
	icon_state = "ravoxrobe"
	sleeved = null
	boobed = TRUE
	color = null
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL

/obj/item/clothing/suit/roguetown/shirt/robe/abyssor //thanks to cre for abyssor clothing sprites
	name = "depths robe"
	desc = "A long robe formed of many layers of thin, light fabric; designed not to become over-heavy \
	while waterlogged."
	body_parts_covered = CHEST|GROIN|ARMS|LEGS|VITALS
	icon_state = "abyssorrobe"
	boobed = TRUE
	color = null
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL

/obj/item/clothing/suit/roguetown/shirt/robe/noc
	name = "moon robe"
	desc = "Knowledge from within and without, cradled in the moonlight."
	body_parts_covered = CHEST|GROIN|ARMS|LEGS|VITALS
	icon_state = "nocrobe"
	sleeved = null
	boobed = TRUE
	color = null
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL

/obj/item/clothing/suit/roguetown/shirt/robe/lunar
	name = "moonlit robe"
	desc = "A moon-silver robe that catches the glint of Noc's light."
	icon_state = "lunarrobe"
	item_state = "lunarrobe"
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	storage = FALSE
	color = null

/obj/item/clothing/suit/roguetown/shirt/robe/eora
	name = "eoran robe"
	desc = "Holy robes, intended for use by followers of Eora."
	body_parts_covered = CHEST|GROIN|ARMS|LEGS|VITALS
	icon_state = "eorarobes"
	item_state = "eorarobes"
	boobed = TRUE
	color = null
	flags_inv = HIDEBOOB|HIDECROTCH
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	var/fanatic_wear = FALSE

/obj/item/clothing/suit/roguetown/shirt/robe/eora/alt
	name = "open eoran robe"
	desc = "Holy robes, intended for slightly less sanitized use by followers of Eora."
	body_parts_covered = null // Keyhole should show boob size and the outfit is too open to get in the way of sex
	icon_state = "eorastraps"
	item_state = "eorastraps"
	flags_inv = HIDEBOOB // This pretty much only prevents seeing underwear and or clipping if you have really big tits
	fanatic_wear = TRUE

/obj/item/clothing/suit/roguetown/shirt/robe/eora/attack_right(mob/user) // All this changes is the sprite which is okay
	switch(fanatic_wear)
		if(FALSE)
			name = "open eoran robe"
			desc = "Holy robes, intended for slightly less sanitized use by followers of Eora."
			body_parts_covered = null
			icon_state = "eorastraps"
			item_state = "eorastraps"
			fanatic_wear = TRUE
			flags_inv = HIDEBOOB
			to_chat(usr, span_warning("Now wearing radically!"))
		if(TRUE)
			name = "eoran robe"
			desc = "Holy robes, intended for use by followers of Eora."
			body_parts_covered = CHEST|GROIN|ARMS|LEGS|VITALS
			icon_state = "eorarobes"
			item_state = "eorarobes"
			fanatic_wear = FALSE
			flags_inv = HIDEBOOB|HIDECROTCH
			to_chat(usr, span_warning("Now wearing normally!"))
	update_icon()
	if(user)
		if(ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_cloak()
			H.update_inv_armor()

/obj/item/clothing/suit/roguetown/shirt/robe/monk
	name = "nomadic monk vestments"
	desc = "Nomadic vestments, worn by those who pursue faith above all else. The burlap is thickly-woven and padded, in order to ward off whatever threats may arise during one's pilgrimage: be it a biting chill or a volley of arrows."
	icon_state = "priestunder"
	item_state = "priestunder"
	color = null
	armor = ARMOR_PADDED	//Equal to a padded gambeson, like before.
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	storage = FALSE
	adjustable = CAN_CADJUST

/obj/item/clothing/suit/roguetown/shirt/robe/monk/ComponentInitialize()
	..()
	AddComponent(/datum/component/adjustable_clothing, CHEST|GROIN|ARMS|VITALS, null, null, 'sound/foley/cloth_wipe (1).ogg', null, UPD_CHEST)

/obj/item/clothing/suit/roguetown/shirt/robe/monk/holy
	name = "holy monk vestments"
	desc = "Holy vestments, worn by those who pursue faith above all else. Hundreds of heavy leather strips have been meticulously sheared-and-stitched onto the cloth, resulting in unparalleled comfort and protection. It's said that those who 'don the cloth' will never tire; a boon of unbreakable faith."
	icon_state = "monkvestments"
	item_state = "monkvestments"
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 1

/obj/item/clothing/suit/roguetown/shirt/robe/monk/holy/equipped(mob/living/user, slot)
	..()
	if(!HAS_TRAIT(user, TRAIT_CIVILIZEDBARBARIAN))	//Requires this cus it's a monk-only thing.
		return
	ADD_TRAIT(user, TRAIT_MONK_ROBE, TRAIT_GENERIC)
	to_chat(user, span_notice("With my vows to poverty and my vestments, I feel vigorous - empowered by my God!"))

/obj/item/clothing/suit/roguetown/shirt/robe/monk/holy/dropped(mob/living/user)
	..()
	REMOVE_TRAIT(user, TRAIT_MONK_ROBE, TRAIT_GENERIC)
	to_chat(user, span_notice("I must lay down my robes and rest; even God's chosen must rest.."))

/obj/item/clothing/suit/roguetown/shirt/undershirt/priest
	name = "undervestments"
	desc = "A soft garment designed to prevent chafing from wearing heavy robes all dae and night."
	icon_state = "priestunder"
	item_state = "priestunder"
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	allowed_sex = list(MALE, FEMALE)
	boobed = TRUE
	flags_inv= HIDEBOOB|HIDECROTCH
	body_parts_covered = CHEST|GROIN|ARMS|VITALS
	adjustable = CAN_CADJUST

/obj/item/clothing/suit/roguetown/shirt/undershirt/priest/ComponentInitialize()
	..()
	AddComponent(/datum/component/adjustable_clothing, CHEST|GROIN|ARMS|VITALS, null, null, 'sound/foley/cloth_wipe (1).ogg', null, UPD_CHEST)

/obj/item/clothing/suit/roguetown/armor/vestments_padded
	name = "padded undervestments"
	desc = "A soft garment designed to prevent chafing from wearing heavy robes all dae and night. This one has extra layers of thick fabric on the inside, preventing harm to the faithful."
	icon_state = "priestunder"
	item_state = "priestunder"
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	allowed_sex = list(MALE, FEMALE)
	boobed = TRUE
	flags_inv = HIDEBOOB|HIDECROTCH
	body_parts_covered = CHEST|GROIN|ARMS|VITALS
	max_integrity = ARMOR_INT_CHEST_LIGHT_BASE
	armor = ARMOR_PADDED_BAD
	icon = 'icons/roguetown/clothing/object/shirts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/shirts.dmi'
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	material_category = ARMOR_MAT_LEATHER //So it doesn't make plate armor noises taking damage
	sewrepair = TRUE
	adjustable = CAN_CADJUST

/obj/item/clothing/suit/roguetown/armor/vestments_padded/ComponentInitialize()
	..()
	AddComponent(/datum/component/adjustable_clothing, CHEST|GROIN|ARMS|VITALS, null, null, 'sound/foley/cloth_wipe (1).ogg', null, UPD_CHEST)

// Robes, Ascendant.
	// Crodux crou!
/obj/item/clothing/suit/roguetown/shirt/robe/necromancer
	name = "necromancer robes"
	desc = "Fetch me their souls!"
	body_parts_covered = CHEST|GROIN|ARMS|LEGS|VITALS
	icon_state = "necromrobe"
	sleeved = null
	boobed = TRUE
	color = null
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL

/obj/item/clothing/suit/roguetown/shirt/robe/necromancer/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, "The robes of Zizo's foul deadite-raisers"))

/obj/item/clothing/suit/roguetown/shirt/robe/unholy
	name = "foreboding robes"
	desc = "Burlap, silk, cloth; it is none of this. The fabric itself is a paradox - lighter than a cloud, but heavier than blacksteel. Do not ponder the implication, lest you go inzane."
	max_integrity = ARMOR_INT_CHEST_LIGHT_BASE
	allowed_race = NON_DWARVEN_RACE_TYPES
	armor = ARMOR_PADDED
	color = null
	boobed = null
	item_state = "warlock"
	icon_state = "warlock"
	storage = FALSE

/obj/item/clothing/suit/roguetown/shirt/robe/unholy/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_ZIZO_MISC)) //So Lich/Necro aren't immedately fragged, but the robes are blatently not normal

/obj/item/clothing/suit/roguetown/shirt/robe/unholy/lich
	name = "ominous robes"
	desc = "An otherworldly veil, whispering a hundred paradoxical answers to the ultimate question. Her hand guides your grandest missive; to bring forth progress, no matter the cost."
	max_integrity = ARMOR_INT_CHEST_PLATE_ANTAG

/obj/item/clothing/suit/roguetown/shirt/robe/unholy/enchanted
	name = "ominously enchanted robes"
	desc = "An otherworldly veil, amythortz-woven and crackling with the constant ponderance of a runic enigma. Her hand guides your grandest missive; to bring forth progress, no matter the cost."
	armor = ARMOR_LEATHER
	allowed_race = ALL_RACES_TYPES
	item_state = "ewarlock"
	icon_state = "ewarlock"
	storage = FALSE

// Robes, Psydonic.
	// Like I said; monks with swords, for the win!
/obj/item/clothing/suit/roguetown/shirt/robe/hierophant
	name = "hierophant's kandys"
	desc = "A thin piece of fabric worn under a robe to stop chafing and keep one's dignity if a harsh blow of wind comes through. Despite the light fabric, it offers decent protection."
	armor = ARMOR_PADDED
	icon_state = "desertgown"
	item_state = "desertgown"
	color = null
	detail_color = null
	detail_tag = "_detail"
	naledicolor = TRUE
	storage = FALSE

/obj/item/clothing/suit/roguetown/shirt/robe/hierophant/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/shirt/robe/hierophant/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/shirt/robe/hierophant/loadout
	name = "aesthetic hierophant's kandys"

/obj/item/clothing/suit/roguetown/shirt/robe/hierophant/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/suit/roguetown/shirt/robe/pointfex
	name = "pontifex's qaba"
	desc = "A slimmed down, tighter fitting robe made of fine silks and fabrics. Somehow you feel more mobile in it than in the nude. Despite the light fabric, it offers decent protection."
	armor = ARMOR_PADDED
	icon_state = "monkcloth"
	item_state = "monkcloth"
	color = null
	detail_color = null
	detail_tag = "_detail"
	naledicolor = TRUE
	r_sleeve_status = SLEEVE_NOMOD
	l_sleeve_status = SLEEVE_NOMOD
	storage = FALSE

/obj/item/clothing/suit/roguetown/shirt/robe/pointfex/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/shirt/robe/pointfex/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/shirt/robe/pointfex/loadout
	name = "aesthetic pontifex's qaba"

/obj/item/clothing/suit/roguetown/shirt/robe/pointfex/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

// Robes, Tabardic.
	// Not actual Tabards, of course, but close enough.
/obj/item/clothing/suit/roguetown/shirt/robe/tabardscarlet
	name = "scarlet tabard"
	desc = "Sleeveless robes, hued like rosas."
	color = null
	icon_state = "feldrobe"
	item_state = "feldrobe"

/obj/item/clothing/suit/roguetown/shirt/robe/tabardblack
	name = "black tabard"
	desc = "Sleeveless robes, tinged like charcoal."
	color = null
	icon_state = "surgrobe"
	item_state = "surgrobe"

/obj/item/clothing/suit/roguetown/shirt/robe/tabardwhite
	name = "robed tabard"
	desc = "Sleeveless robes, billowing in the breeze."
	color = null
	icon_state = "whiterobe"
	item_state = "whiterobe"

/obj/item/clothing/suit/roguetown/shirt/robe/tabardwhite/evil_ah_ah
	color = CLOTHING_SCARLET

/obj/item/clothing/suit/roguetown/shirt/robe/bared
	name = "bared robe"
	desc = "A robe of basic cloth, it's chest bared open to expose what lay underneath."
	icon_state = "openrobe"
	item_state = "openrobe"
	icon = 'icons/roguetown/clothing/object/armor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/armor.dmi'
	color = CLOTHING_WHITE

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
