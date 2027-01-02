// Hoods.
	// For hiding your gaze, your guise, and your gooneries.
	// Small request to any developer checking this out, afterwards; please try and avoid making duplicate .dms in the future.

/obj/item/clothing/head/roguetown/roguehood
	name = "hood"
	desc = "A head's best friend."
	color = CLOTHING_BROWN
	icon_state = "basichood"
	item_state = "basichood"
	icon = 'icons/roguetown/clothing/object/head.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head.dmi' //Overrides slot icon behavior
	alternate_worn_layer	= 8.9 //On top of helmet
	body_parts_covered = NECK|HAIR|EARS|HEAD
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	sleevetype = null
	sleeved = null
	dynamic_hair_suffix = ""
	edelay_type = 1
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	max_integrity = 100
	sewrepair = TRUE
	block2add = FOV_BEHIND
	salvage_result = /obj/item/natural/cloth
	salvage_amount = 1

/obj/item/clothing/head/roguetown/roguehood/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, 'sound/foley/equip/cloak (3).ogg', null, (UPD_HEAD|UPD_MASK))	//Standard hood

/obj/item/clothing/head/roguetown/roguehood/MiddleClick(mob/user)
	..()
	if(!ishuman(user))
		return
	user.update_inv_wear_mask()

/obj/item/clothing/head/roguetown/roguehood/AltRightClick(mob/user)
	. = ..()
	if(!istype(loc, /mob/living/carbon))
		return
	overarmor = !overarmor
	to_chat(user, span_info("I wear \the [src] [overarmor ? "under" : "over"] my hair."))
	if(overarmor)
		alternate_worn_layer = HOOD_LAYER //Below Hair Layer
	else
		alternate_worn_layer = BACK_LAYER //Above Hair Layer
	user.update_inv_wear_mask()
	user.update_inv_head()

/obj/item/clothing/head/roguetown/roguehood/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Right click to adjust the hood's coverage. Most fully-drawn hoods will hide the wearer's identity.")
	. += span_info("Alt Right click to move hood layer under or above hair.")

/obj/item/clothing/head/roguetown/roguehood/white
	color = CLOTHING_WHITE

/obj/item/clothing/head/roguetown/roguehood/red
	color = CLOTHING_RED

/obj/item/clothing/head/roguetown/roguehood/bogman
	name = "bogman's hood"
	desc = "A head's best friend, worn and proven by aeon's grip, its once-vibrant colors long worn out after its former owner deserted their post."
	color = "#7a8138"

/obj/item/clothing/head/roguetown/roguehood/bogman/black
	color = CLOTHING_BLACK

/obj/item/clothing/head/roguetown/roguehood/bogman/brown
	color = "#997C4F"

/obj/item/clothing/head/roguetown/roguehood/black
	color = CLOTHING_BLACK

/obj/item/clothing/head/roguetown/roguehood/mageblue
	color = CLOTHING_MAGE_BLUE

/obj/item/clothing/head/roguetown/roguehood/darkgreen
	color = "#264d26"

/obj/item/clothing/head/roguetown/roguehood/random/Initialize(mapload)
	color = pick("#544236", "#435436", "#543836", "#79763f")
	..()

/obj/item/clothing/head/roguetown/roguehood/mage/Initialize(mapload)
	color = pick("#4756d8", "#759259", "#bf6f39", "#c1b144", "#b8252c")
	..()

/obj/item/clothing/head/roguetown/roguehood/shalal
	name = "keffiyeh"
	desc = "A protective covering worn by those native to the desert."
	color = "#b8252c"
	icon_state = "shalal"
	item_state = "shalal"
	flags_inv = HIDEHAIR|HIDEFACIALHAIR|HIDEFACE|HIDEEARS
	sleevetype = null
	sleeved = null
	icon = 'icons/roguetown/clothing/object/head.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head.dmi' //Overrides slot icon behavior
	alternate_worn_layer	= 8.9 //On top of helmet
	body_parts_covered = HEAD|HAIR|EARS|NECK
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	dynamic_hair_suffix = ""
	edelay_type = 1
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	hidesnoutADJ = TRUE
	blocksound = SOFTHIT
	max_integrity = 100
	sewrepair = TRUE
	mask_override = TRUE
	overarmor = FALSE
	salvage_result = /obj/item/natural/cloth
	salvage_amount = 1

/obj/item/clothing/head/roguetown/roguehood/shalal/black
	color = CLOTHING_BLACK

/obj/item/clothing/head/roguetown/roguehood/shalal/purple
	color = CLOTHING_PURPLE

/obj/item/clothing/head/roguetown/roguehood/shalal/naledi
	color = CLOTHING_WOAD_BLUE

/obj/item/clothing/head/roguetown/roguehood/shalal/magenta
	color = CLOTHING_MAGENTA

/obj/item/clothing/head/roguetown/roguehood/shalal/hijab
	name = "hijab"
	desc = "Flowing like blood from a wound, this tithe of cloth-and-silk spills out to the shoulders. It carries the telltale mark of Naledian stitcheries."
	item_state = "hijab"
	icon_state = "hijab"
	hidesnoutADJ = FALSE
	flags_inv = HIDEEARS|HIDEHAIR|HIDEFACIALHAIR	//Does not hide face.
	block2add = null

/obj/item/clothing/head/roguetown/roguehood/shalal/hijab/white
	color = CLOTHING_WHITE

/obj/item/clothing/head/roguetown/roguehood/shalal/hijab/raneshen
	name = "padded headscarf"
	desc = "A common sight amongst those travelling the long desert routes, it offers protection from the heat and a modicum of it against the beasts that prowl its more comfortable nites."
	slot_flags = ITEM_SLOT_HEAD
	max_integrity = 200
	armor = ARMOR_LEATHER //basically the same as a warscholar hood
	item_state = "hijab"
	icon_state = "hijab"
	naledicolor = TRUE

/obj/item/clothing/head/roguetown/roguehood/shalal/hijab/raneshen/naledi
	color = CLOTHING_WOAD_BLUE

/obj/item/clothing/head/roguetown/roguehood/shalal/hijab/pyro
	name = "darksooted headscarf"
	desc = "A headscarf anointed in cursed soot and drenched in the blood of infernals. The foul mixture has seeped deep into its fibers, leaving behind a strange, smoldering quality that only those with a true fondness for fire can endure."
	slot_flags = ITEM_SLOT_HEAD
	max_integrity = 350 // 50 less dura for better visibility
	armor = ARMOR_INSULATED_LEATHER
	item_state = "hijab"
	icon_state = "hijab"
	naledicolor = FALSE
	color = COLOR_ALMOST_BLACK
	aura_color = "#ffa76d"

/obj/item/clothing/head/roguetown/roguehood/shalal/hijab/pyro/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, list(TRAIT_BOMBER_EXPERT), src)

/obj/item/clothing/head/roguetown/roguehood/shalal/heavyhood
	name = "heavy hood"
	desc = "This thick lump of burlap completely shrouds your head, protecting it from harsh weather and nosey protagonists alike."
	color = CLOTHING_BROWN
	item_state = "heavyhood"
	icon_state = "heavyhood"
	hidesnoutADJ = FALSE

/obj/item/clothing/head/roguetown/roguehood/shalal/hijab/yoruku
	name = "shadowed hood"
	desc = "It sits just so, obscuring the face just enough to spoil recognition."
	color = CLOTHING_BLACK

/obj/item/clothing/head/roguetown/roguehood/feld
	name = "feldsher's hood"
	desc = "My cure is most effective."
	icon_state = "feldhood"
	item_state = "feldhood"
	body_parts_covered = HEAD|EARS|NOSE
	color = null

/obj/item/clothing/head/roguetown/roguehood/phys
	name = "physicker's hood"
	desc = "My cure is mostly effective."
	icon_state = "surghood"
	item_state = "surghood"
	body_parts_covered = HEAD|EARS|NOSE
	color = null

/obj/item/clothing/head/roguetown/roguehood/shroudscarlet
	name = "scarlet shroud"
	desc = "A billowing hood, carrying the aroma of granulated rosas."
	icon_state = "feldhood"
	item_state = "feldhood"
	body_parts_covered = HEAD|EARS|NOSE
	color = null

/obj/item/clothing/head/roguetown/roguehood/shroudblack
	name = "black shroud"
	desc = "A billowing hood, carrying the aroma of smoldering charcoal."
	icon_state = "surghood"
	item_state = "surghood"
	body_parts_covered = HEAD|EARS|NOSE
	color = null

/obj/item/clothing/head/roguetown/roguehood/shroudwhite
	name = "robed shroud"
	desc = "A billowing hood, carrying the aroma of a distant memory."
	icon_state = "whitehood"
	item_state = "whitehood"
	body_parts_covered = HEAD|EARS|NOSE
	color = null

/obj/item/clothing/head/roguetown/roguehood/shroudwhite/evil_ah_ah
	color = CLOTHING_SCARLET

/obj/item/clothing/head/roguetown/roguehood/hierophant
	name = "hierophant's pashmina"
	desc = "A thick hood that covers one's entire head, should they desire, or merely acts as a scarf otherwise. Made with spell-laced fabric to provide some protection against daemons and mortals alike."
	max_integrity = ARMOR_INT_HELMET_LEATHER
	armor = ARMOR_LEATHER
	icon_state = "hijab"
	item_state = "hijab"
	naledicolor = TRUE
	salvage_result = /obj/item/natural/cloth
	salvage_amount = 1

/obj/item/clothing/head/roguetown/roguehood/pontifex
	name = "pontifex's pashmina"
	desc = "A slim hood with thin, yet dense fabric. Stretchy and malleable, allowing for full flexibility and mobility. Made with spell-laced fabric to provide some protection against daemons and mortals alike."
	max_integrity = ARMOR_INT_HELMET_LEATHER
	armor = ARMOR_LEATHER
	icon_state = "monkhood"
	item_state = "monkhood"
	naledicolor = TRUE
	salvage_result = /obj/item/natural/cloth
	salvage_amount = 1

/obj/item/clothing/head/roguetown/roguehood/studded
	name = "studded hood"
	desc = "A padded hood splinted across creating a cocoon for whoever wears it - won't protect your face however."
	icon_state = "studhood"
	item_state = "studhood"
	body_parts_covered = NECK | HEAD | HAIR
	slot_flags = ITEM_SLOT_HEAD
	flags_inv = HIDEEARS|HIDEHAIR
	blocksound = SOFTHIT
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER
	dynamic_hair_suffix = ""
	edelay_type = 1
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	block2add = null
	salvage_result = /obj/item/natural/cloth
	salvage_amount = 1
	color = CLOTHING_BROWN

/obj/item/clothing/head/roguetown/roguehood/studded/retinue //For skirmisher
	desc = "A padded hood splinted across creating a cocoon for whoever wears it - won't protect your face however. This one bears the heraldry of the local lord."
	detail_tag = "_detail"
	color = CLOTHING_AZURE
	detail_color = CLOTHING_WHITE

/obj/item/clothing/head/roguetown/roguehood/studded/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, 'sound/foley/equip/cloak (3).ogg', null, (UPD_HEAD))
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/head/roguetown/roguehood/studded/retinue/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/head/roguetown/roguehood/studded/retinue/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	GLOB.lordcolor += src

/obj/item/clothing/head/roguetown/roguehood/studded/retinue/lordcolor(primary,secondary)
	color = primary
	detail_color = secondary
	update_icon()
	if(ismob(loc))
		var/mob/L = loc
		L.update_inv_head()

/obj/item/clothing/head/roguetown/roguehood/studded/retinue/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/head/roguetown/roguehood/studded/purple
	color = CLOTHING_PURPLE

/obj/item/clothing/head/roguetown/roguehood/studded/magenta
	color = CLOTHING_MAGENTA

/obj/item/clothing/head/roguetown/antlerhood
	name = "antlerhood"
	desc = "A hood suited for druids and shamans."
	color = null
	flags_inv = HIDEEARS|HIDEHAIR
	icon_state = "antlerhood"
	item_state = "antlerhood"
	icon = 'icons/roguetown/clothing/object/head.dmi'
	body_parts_covered = HEAD|HAIR|EARS|NECK
	slot_flags = ITEM_SLOT_HEAD
	max_integrity = 80
	armor = ARMOR_PADDED_BAD
	anvilrepair = null
	sewrepair = TRUE
	blocksound = SOFTHIT
	salvage_result = /obj/item/natural/hide

/obj/item/clothing/head/roguetown/roguehood/warden
	name = "warden's hood"
	desc = "A hunter's leather hood with two linen layers, sewn larger than usual to accommodate a helmet - or an animal's skull."
	color = null
	icon_state = "wardenhood"
	item_state = "wardenhood"
	body_parts_covered = NECK
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	max_integrity = 200

/obj/item/clothing/head/roguetown/roguehood/warden/antler
	name = "warden's antlered hood"
	desc = "A hunter's leather hood with two linen layers, sewn larger than usual tooo accommodate a helmet, and fitted with the large horns of an elder saiga."
	icon_state = "wardenhoodalt"
	item_state = "wardenhoodalt"
	worn_offsets = list("x" = 0, "y" = 4)

/obj/item/clothing/head/roguetown/roguehood/warden/munitioneer
	name = "forgehound's hood"
	desc = "<i><font color='ff9933'>'Beneath his gleaming mask, the fyrmanne smiles. He is a salamander upon the worlde, belching flame, cleaning away history, and leaving a new land for the lyving.'</font></i>\
	</br>A thick hood of masterwork quality, it is expertly fitted with thick-leather within the fabric to cushion the skull from blows."
	max_integrity = ARMOR_INT_HELMET_LEATHER
	armor = ARMOR_LEATHER

/obj/item/clothing/head/roguetown/menacing
	name = "sack hood"
	desc = "A hood commonly worn by executioners to hide their face; The stigma of such a role, and all the grisly work it entails, makes many executioners outcasts in their own right."
	icon_state = "menacing"
	item_state = "menacing"
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR|HIDESNOUT
	dynamic_hair_suffix = ""
	sewrepair = TRUE
	color = "#999999"
	//dropshrink = 0.75

/obj/item/clothing/head/roguetown/menacing/bandit
	icon_state = "bandithood"

/obj/item/clothing/head/roguetown/menacing/executioner
	name = "executioners hood"
	icon_state = "dungeoneer"
	color = null

/obj/item/clothing/head/roguetown/jester
	name = "jester's hat"
	desc = "A funny-looking hat with jingly bells attached to it."
	icon_state = "jester"
	item_state = "jester"
	detail_tag = "_detail"
	altdetail_tag = "_detailalt"
	dynamic_hair_suffix = "+generic"
	sewrepair = TRUE
	flags_inv = HIDEEARS
	detail_color = CLOTHING_WHITE
	color = CLOTHING_AZURE
	altdetail_color = CLOTHING_WHITE

/obj/item/clothing/head/roguetown/jester/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[get_detail_state(icon_state)][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/head/roguetown/jester/lordcolor(primary,secondary)
	detail_color = secondary
	color = primary
	update_icon()

/obj/item/clothing/head/roguetown/jester/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_JINGLE_BELLS, 2)
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	else
		GLOB.lordcolor += src

/obj/item/clothing/head/roguetown/jester/jester/Destroy()
	GLOB.lordcolor -= src
	return ..()

// Hoods, Church.
	// A cold wind blows..
/obj/item/clothing/head/roguetown/roguehood/astrata
	name = "sun hood"
	desc = "A hood worn by those who favor Astrata, guarding the devoted from Her radiant flames. It is said that \
	those of particular devotion will often combine their hoods with golden masks that've been sculpted in Her divine \
	visage, further guarding them from those who'd seek to harm them."
	color = null
	icon_state = "astratahood"
	item_state = "astratahood"
	icon = 'icons/roguetown/clothing/object/head.dmi'
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	adjustable = CAN_CADJUST
	max_integrity = 180
	resistance_flags = FIRE_PROOF

/obj/item/clothing/head/roguetown/roguehood/astrata/stonekeep
	name = "sunwrought visage"
	desc = "A ceremonial hood that billows around a golden mask, stylized in tribute to Astrata's divine radiance. It \
	is traditionally worn by devoted Acolytes and Priests, though it isn't uncommon to be seen worn by others who \
	revere the sun above all else."
	color = null
	armor = ARMOR_MAILLE
	icon_state = "astratahoodmasked"
	item_state = "astratahoodmasked"
	adjustable = CAN_CADJUST
	max_integrity = 180
	worn_offsets = list("x" = 0, "y" = 2)

/obj/item/clothing/head/roguetown/roguehood/nochood
	name = "moon hood"
	desc = "A hood worn by those who favor Noc with a mask in the shape of a crescent."
	color = null
	icon_state = "nochood"
	item_state = "nochood"
	sewrepair = TRUE
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	max_integrity = 180

/obj/item/clothing/head/roguetown/roguehood/abyssor
	name = "depths hood"
	desc = "A hood worn by the followers of Abyssor, with a unique, coral-shaped mask. How do they even see out of this?"
	color = null
	icon_state = "abyssorhood"
	item_state = "abyssorhood"

/obj/item/clothing/head/roguetown/roguehood/eorahood
	name = "opera hood"
	desc = "An opera mask worn by the faithful of Eora, usually during their rituals. Comes with a hood that can be pulled up for warmth."
	color = null
	icon_state = "eorahood"
	resistance_flags = FIRE_PROOF
	toggle_icon_state = TRUE
	max_integrity = 180

/obj/item/clothing/head/roguetown/roguehood/ravoxgorget
	name = "ravox's tabard gorget"
	color = null
	icon_state = "ravoxgorget"
	item_state = "ravoxgorget"
	body_parts_covered = NECK
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	flags_inv = HIDENECK
	dynamic_hair_suffix = ""
	sewrepair = TRUE
	block2add = null
	icon = 'icons/roguetown/clothing/object/helmets.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/helmets.dmi'

/obj/item/clothing/head/roguetown/roguehood/undivided
	name = "undivided hood"
	desc = "A hood of those devoted to upholding the Decadivinity in their dae-to-dae duties."
	color = null
	icon_state = "undividedhood"
	item_state = "undividedhood"
	icon = 'icons/roguetown/clothing/object/head.dmi'
	hidesnoutADJ = FALSE
	flags_inv = HIDEEARS|HIDEHAIR|HIDEFACIALHAIR	//Does not hide face.
	block2add = null
	toggle_icon_state = TRUE
	max_integrity = 180

/obj/item/clothing/head/roguetown/roguehood/eora
	name = "eoran hood"
	desc = "A hood of devotees of Eora, coupled with her silver cabbit mask. Does not pacify the wearer for every rose has it's thorns."
	color = null
	icon = 'icons/roguetown/clothing/object/head.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head.dmi'
	icon_state = "eoramonk"//Stonekeep sprite
	item_state = "eoramonk"
	hidesnoutADJ = FALSE
	flags_inv = HIDEEARS|HIDEHAIR|HIDEFACIALHAIR	//Does not hide face.
	block2add = null
	toggle_icon_state = TRUE
	max_integrity = 180
	worn_offsets = list("x" = 0, "y" = 1)

/obj/item/clothing/head/roguetown/roguehood/ravox
	name = "ravox hood"
	desc = "A hood of those devoted to upholding Justicar's will. Justice might be blind but not it's servants."
	color = null
	icon_state = "ravoxhood"
	item_state = "ravoxhood"
	icon = 'icons/roguetown/clothing/object/head.dmi'
	hidesnoutADJ = FALSE
	flags_inv = HIDEEARS|HIDEHAIR|HIDEFACIALHAIR	//Does not hide face.
	block2add = null
	toggle_icon_state = TRUE
	max_integrity = 180

/obj/item/clothing/head/roguetown/roguehood/undividedcleric
	name = "undivided clerical hood"
	desc = "A hood of those devoted to guiding those with deca-divinity across Psydonia."
	color = "#999999"
	icon_state = "monkhood"
	item_state = "monkhood"
	icon = 'icons/roguetown/clothing/object/head.dmi'
	hidesnoutADJ = FALSE
	flags_inv = HIDEEARS|HIDEHAIR|HIDEFACIALHAIR	//Does not hide face.
	block2add = null
	toggle_icon_state = TRUE
	max_integrity = 180

/obj/item/clothing/head/roguetown/necrahood
	name = "death shroud"
	desc = "Wisps of dark fabric that cover your entire head and flutter gently in the breeze. Often worn by those who usher the dead to the afterlife."
	color = null
	icon_state = "necrahood"
	item_state = "necrahood"
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR|HIDESNOUT
	dynamic_hair_suffix = ""
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/necramask
	name = "death mask"
	desc = "A hood with a decorated jaw bone at the chin, normally worn by some followers of Necra as a form of devotion."
	color = null
	icon_state = "deathface"
	item_state = "deathface"
	icon = 'icons/roguetown/clothing/object/head.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head.dmi' //Overrides slot icon behavior
	body_parts_covered = NECK|MOUTH //Jaw bone
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	flags_inv = HIDEEARS|HIDESNOUT|HIDEHAIR|HIDEFACIALHAIR
	dynamic_hair_suffix = ""
	sewrepair = TRUE
	mask_override = TRUE

/obj/item/clothing/head/roguetown/dendormask
	name = "briarmask"
	desc = "A mask of wood and thorns worn by druids in service to Dendor."
	color = null
	icon_state = "dendormask"
	item_state = "dendormask"
	icon = 'icons/roguetown/clothing/object/head.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head.dmi'
	body_parts_covered = MOUTH
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	flags_inv = HIDEFACE|HIDEFACIALHAIR|HIDESNOUT
	dynamic_hair_suffix = ""
	sewrepair = TRUE
	mask_override = TRUE

// Hoods, Psydonic.
	// Monks with swords!
/obj/item/clothing/head/roguetown/roguehood/psydon
	name = "psydonian hood"
	desc = "A hood worn by the adherents of the Holy Psydonic Inquisition, oft-donned in conjunction with its matching tabard. Made with spell-laced fabric to provide some protection."
	icon_state = "psydonhood"
	item_state = "psydonhood"
	color = null
	blocksound = SOFTHIT
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	body_parts_covered = NECK | HEAD | HAIR
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR|HIDESNOUT
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_HELMET_LEATHER

/obj/item/clothing/head/roguetown/roguehood/psydon/black
	name = "blessed hood"
	desc = "A hood worn by the worshippers of Psydon, oft-donned in conjunction with its matching tabard. Mourn, but do not despair; for even the smallest spark of faith might yet reignite the hearth of this dying world."
	icon_state = "blackpsydonhood"
	item_state = "blackpsydonhood"

/obj/item/clothing/head/roguetown/roguehood/psydon/confessor
	name = "confessional hood"
	desc = "A loose-fitting piece of leatherwear that can be tightened on the move. Keeps rain, blood, and the tears of the sullied away."
	icon_state = "confessorhood"
	item_state = "confessorhood"
	color = null
	body_parts_covered = NECK | HEAD | HAIR | EARS
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR

// Hoods, Ascendant.
	// ..and with it, Hell followed.
/obj/item/clothing/head/roguetown/roguehood/unholy
	name = "foreboding hood"
	desc = "A veil to the cultic and capricious. The runic sigils stitched along the hems teem with unimaginable knowledge, in the most literal sense of the word."
	max_integrity = ARMOR_INT_HELMET_CLOTH
	armor = ARMOR_PADDED
	color = null
	item_state = "warlockhood"
	icon_state = "warlockhood"

/obj/item/clothing/head/roguetown/roguehood/unholy/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_ZIZO_MISC)) //So Lich/Necro aren't immedately fragged, but the robes are blatently not normal

/obj/item/clothing/head/roguetown/roguehood/unholy/lich
	name = "ominous hood"
	desc = "An otherworldly veil, whispering the constant ponderances of a runic enigma. She watches over you; and Her grin is crooked into one of eternal malice."
	max_integrity = ARMOR_INT_HELMET_ANTAG

/obj/item/clothing/head/roguetown/roguehood/unholy/enchanted
	name = "ominously enchanted hood"
	desc = "An otherworldly veil, amythortz-woven and crackling with the unignorable truths of a runic enigma. She watches over you; and Her grin is crooked into one of eternal malice."
	armor = ARMOR_LEATHER
	item_state = "ewarlockhood"
	icon_state = "ewarlockhood"

/obj/item/clothing/head/roguetown/necromhood
	name = "necromancers hood"
	color = null
	icon_state = "necromhood"
	item_state = "necromhood"
	body_parts_covered = NECK
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR|HIDESNOUT
	dynamic_hair_suffix = ""
	sewrepair = TRUE

// Unique Hoods.
	// Pretty much anything else that doesn't fit in the preceding categories (or just hasn't been sorted yet. No shame there.)
/obj/item/clothing/head/roguetown/beekeeper
	name = "beekeeper's hood"
	desc = "Buzz-buzz!"
	flags_inv = HIDEEARS|HIDEHAIR
	icon_state = "beekeeper"
	item_state = "beekeeper"
	icon = 'icons/roguetown/clothing/object/head.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head.dmi'
	alternate_worn_layer	= 8.9 //On top of helmet
	body_parts_covered = HEAD|HAIR|EARS|NECK
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	sleevetype = null
	sleeved = null
	dynamic_hair_suffix = ""
	edelay_type = 1
	adjustable = CANT_CADJUST
	toggle_icon_state = FALSE
	max_integrity = 100
	sewrepair = TRUE
