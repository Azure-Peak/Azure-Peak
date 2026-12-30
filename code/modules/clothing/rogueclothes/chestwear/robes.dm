// Robes.
	// Basically, a fancier version of the Cloak.
	// Nothing much else to note, there.

// Robes, Cloth.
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

/obj/item/clothing/suit/roguetown/shirt/robe/dendor
	name = "briar robe"
	desc = "A coarse, rough robe worn often by devout worshippers of Dendor, the Mad God, lord of all \
	the wild places of the world. It's quite terribly itchy."
	body_parts_covered = CHEST|GROIN|ARMS|LEGS|VITALS
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT|ITEM_SLOT_CLOAK
	icon_state = "dendorrobe"
	sleeved = null
	boobed = TRUE
	color = null
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL

/obj/item/clothing/suit/roguetown/shirt/robe/necra
	name = "mourning robe"
	desc = "Memento mori; remember this, for you too will eventually die."
	body_parts_covered = CHEST|GROIN|ARMS|LEGS|VITALS
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT|ITEM_SLOT_CLOAK
	icon_state = "necrarobe"
	boobed = TRUE
	color = null
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL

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

// Robes, Special.
	// Pretty much anything else that doesn't fit in the preceding categories (or just hasn't been sorted yet. No shame there.)
