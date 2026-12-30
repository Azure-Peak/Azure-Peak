// Footwear.
	// For protecting - or flaunting - your toes.
	// These technically don't have sleeve files, though they'll be present in the onmob.dmi if needed.

// Footwear, Shoes.
	// Can't be a classic.
/obj/item/clothing/shoes/roguetown
	name = "shoes"
	icon = 'icons/roguetown/clothing/object/feet.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/feet.dmi'
	desc = ""
	gender = PLURAL
	slot_flags = ITEM_SLOT_SHOES
	body_parts_covered = FEET
	body_parts_inherent = FEET
	bloody_icon_state = "shoeblood"
	equip_delay_self = 30
	resistance_flags = FIRE_PROOF
	experimental_inhand = TRUE
	salvage_amount = 0
	salvage_result = null
	var/bootknife = FALSE

/obj/item/clothing/shoes/roguetown/Initialize(mapload)
	.=..()
	if(bootknife)
		AddComponent(/datum/component/holster/boot)

/obj/item/clothing/shoes/roguetown/get_mechanics_examine(mob/user)
	.=..()
	if(bootknife)
		.+= span_info("This footwear can hold a tossblade, laborer's knife, profane dagger, or the Rotfang. Left-click it with one to sheathe it.")
		.+= span_info("Right-click to draw a sheathed weapon.")

/obj/item/clothing/shoes/roguetown/simpleshoes/lord
	name = "shoes"
	desc = "Common shoes for everyday wear by the peasantry."
	gender = PLURAL
	icon_state = "simpleshoe"
	item_state = "simpleshoe"
	resistance_flags = null
	color = "#cbcac9"

/obj/item/clothing/shoes/roguetown/gladiator
	name = "leather sandals"
	desc = "A pair of sturdy sandal-boots with extra straps on the shins."
	gender = PLURAL
	icon_state = "gladiator"
	item_state = "gladiator"
	sewrepair = TRUE
	bootknife = TRUE

/obj/item/clothing/shoes/roguetown/sandals
	name = "sandals"
	desc = "A humble pair of sandals with adjustable straps that allow a snug fit for almost anyone."
	gender = PLURAL
	icon_state = "sandals"
	item_state = "sandals"
	salvage_amount = 1
	salvage_result = /obj/item/natural/cloth
	sewrepair = TRUE

/obj/item/clothing/shoes/roguetown/sandals/aalloy
	name = "decrepit sandals"
	desc = "Rotted metal platforms, curled about to cradle the feet. The beaches that these sandals once trod are no more; pearly sands, long since turnt to glass from the Comet Syon's impact."
	icon_state = "ancientsandals"
	color = "#bb9696"
	max_integrity = ARMOR_INT_SIDE_DECREPIT
	armor = ARMOR_BRONZE

/obj/item/clothing/shoes/roguetown/sandals/paalloy
	name = "ancient sandals"
	desc = "Polished gilbranze platforms, laced with bog-reeds to remain secured beneath skeletal soles. A thousand yils later, and they still clack-and-clop like new."
	icon_state = "ancientsandals"
	color = null
	max_integrity = ARMOR_INT_SIDE_IRON
	armor = ARMOR_MAILLE			//Better than regular leather.

/obj/item/clothing/shoes/roguetown/shalal
	name = "babouche"
	desc = "A traditional, flat slipper of Ranesheri origin, typically made of soft leather or fabric and featuring an open back (no heel or quarters)."
	gender = PLURAL
	icon_state = "shalal"
	item_state = "shalal"
	sewrepair = TRUE
	salvage_amount = 1
	salvage_result = /obj/item/natural/hide/cured
/obj/item/clothing/shoes/roguetown/simpleshoes
	name = "shoes"
	desc = ""
	gender = PLURAL
	icon_state = "simpleshoe"
	item_state = "simpleshoe"
	sewrepair = TRUE
	resistance_flags = null
	color = "#473a30"
	salvage_amount = 1
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/shoes/roguetown/simpleshoes/white
	color = null

/obj/item/clothing/shoes/roguetown/simpleshoes/buckle
	name = "buckled shoes"
	icon_state = "buckleshoes"
	color = null

/obj/item/clothing/shoes/roguetown/boots/leather/reinforced/kazengun
	name = "armored sandals"
	desc = "Leather sandals, with steel ankle-protectors and socks of sturdy cloth."
	icon_state = "kazengunboots"
	item_state = "kazengunboots"
	detail_tag = "_detail"
	color = "#FFFFFF"
	detail_color = "#FFFFFF"
	var/picked = FALSE

/obj/item/clothing/shoes/roguetown/boots/leather/reinforced/kazengun/attack_right(mob/user)
	..()
	if(!picked)
		var/choice = tgui_input_list(user, "Choose a color.", "Uniform colors", COLOR_MAP)
		var/playerchoice = COLOR_MAP[choice]
		picked = TRUE
		detail_color = playerchoice
		detail_tag = "_detail"
		update_icon()
		if(loc == user && ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_armor()
			H.update_icon()

/obj/item/clothing/shoes/roguetown/boots/leather/reinforced/kazengun/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/shoes/roguetown/jester
	name = "funny shoes"
	desc = "The bells add a jostling jingle jangle to each step."
	icon_state = "jestershoes"
	detail_tag = "_detail"
	resistance_flags = null
	sewrepair = TRUE
	detail_color = CLOTHING_WHITE
	color = CLOTHING_AZURE
	salvage_amount = 1
	salvage_result = /obj/item/natural/cloth

/obj/item/clothing/shoes/roguetown/jester/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/shoes/roguetown/jester/lordcolor(primary,secondary)
	detail_color = secondary
	color = primary
	update_icon()

/obj/item/clothing/shoes/roguetown/jester/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_JINGLE_BELLS, 2)
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	else
		GLOB.lordcolor += src

/obj/item/clothing/shoes/roguetown/jester/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/shoes/roguetown/armor/rumaclan
	name = "raised sandals"
	desc = "A pair of strange sandals that push you off the ground."
	icon_state = "eastsandals"
	item_state = "eastsandals"
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER
	sewrepair = TRUE

/obj/item/clothing/shoes/roguetown/armor/rumaclan/shitty
	armor = ARMOR_CLOTHING

/obj/item/clothing/shoes/roguetown/courtphysician
	name = "sanguine shoes"
	desc = "Leather shoes, the solemn tap of these bears grim news, or salvation."
	icon_state = "docshoes"
	item_state = "docshoes"
	salvage_result = /obj/item/natural/hide/cured
	sewrepair = TRUE

/obj/item/clothing/shoes/roguetown/footwraps
	name = "cloth footwraps"
	desc = "Thickly-woven bandages that've been wrapped around the ankles to protect from any unwanted shattered teeth from sticking in your precious legs."
	gender = PLURAL
	icon_state = "footwraps"
	sewrepair = TRUE
	salvage_result = /obj/item/natural/cloth
	bootknife = TRUE

/obj/item/clothing/shoes/roguetown/footwraps/padded
	name = "padded cloth footwraps"
	desc = "Thickly-woven padded bandages wrapped about one's ankles to maintain mobility for climbing and kicking."
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER

/obj/item/clothing/shoes/roguetown/footwraps/hleather
	name = "hardened leather footwraps"
	desc = "A cut down pair of boots maintaining most of the cover they'd normally offer with added comfort for those with inhumen anatomy."
	icon_state = "footwraps_hleather"
	salvage_result = /obj/item/natural/hide/cured
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER

/obj/item/clothing/shoes/roguetown/sandals/toga
	name = "classical sandals"
	desc = "A fancy pair of sandals delicately woven in a style that hark back to bygone yils of antiquity."
	gender = PLURAL
	icon_state = "togasandals"
	item_state = "togasandals"
	salvage_amount = 1
	salvage_result = /obj/item/natural/cloth
	bootknife = TRUE

// Footwear, Boots.
	// Like Shoes, but longer. Armored, too!
/obj/item/clothing/shoes/roguetown/boots
	name = "dark boots"
	desc = "A pair of dark, well-cobbled boots. You have a feeling they're in your size."
	color = "#d5c2aa"
	gender = PLURAL
	icon_state = "blackboots"
	item_state = "blackboots"
	max_integrity = 80
	sewrepair = TRUE
	salvage_amount = 1
	armor = ARMOR_PADDED_BAD
	salvage_result = /obj/item/natural/hide/cured
	bootknife = TRUE

/obj/item/clothing/shoes/roguetown/boots/psydonboots
	name = "psydonic leather boots"
	desc = "Blacksteel-heeled boots. The leather refuses to be worn down, no matter how far you march through these lands."
	icon_state = "psydonboots"
	item_state = "psydonboots"
	color = null
	sewrepair = TRUE
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER //170 extra hp. stop footfragging my orthos.
	salvage_amount = 1
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/shoes/roguetown/boots/psydonboots/ComponentInitialize()
	.=..()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_HONORBOUND)

/obj/item/clothing/shoes/roguetown/boots/nobleboot
	name = "noble boots"
	//dropshrink = 0.75
	color = "#d5c2aa"
	desc = "Fine dark leather boots."
	gender = PLURAL
	icon_state = "nobleboots"
	item_state = "nobleboots"
	sewrepair = TRUE
	armor = ARMOR_PADDED_BAD
	salvage_amount = 2
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/shoes/roguetown/boots/nobleboot/ComponentInitialize()
	.=..()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_HONORBOUND)

/obj/item/clothing/shoes/roguetown/boots/nobleboot/steppesman
	name = "aavnic riding boots"
	desc = "A pair of sturdy riding boots with an iron heel and brass spurs."
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER

/obj/item/clothing/shoes/roguetown/shortboots
	name = "shortboots"
	color = "#d5c2aa"
	desc = ""
	gender = PLURAL
	icon_state = "shortboots"
	item_state = "shortboots"
	sewrepair = TRUE
	salvage_amount = 1
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/shoes/roguetown/ridingboots
	name = "riding boots"
	color = "#d5c2aa"
	desc = ""
	gender = PLURAL
	icon_state = "ridingboots"
	item_state = "ridingboots"
	sewrepair = TRUE
	salvage_amount = 1
	salvage_result = /obj/item/natural/hide/cured
	bootknife = TRUE

///obj/item/clothing/shoes/roguetown/ridingboots/Initialize(mapload)
//	. = ..()
//	AddComponent(/datum/component/squeak, list('sound/foley/spurs (1).ogg'sound/blank.ogg'=1), 50)

/obj/item/clothing/shoes/roguetown/boots/leather
	name = "leather boots"
	//dropshrink = 0.75
	desc = "Sturdy boots stitched together from tanned leather. They leak a little."
	gender = PLURAL
	icon_state = "leatherboots"
	item_state = "leatherboots"
	sewrepair = TRUE
	armor = ARMOR_PADDED_BAD
	salvage_amount = 1
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/shoes/roguetown/boots/leather/thigh
	name = "leather thighboots"
	desc = "Fancy leather boots that run all the way up to the thigh."
	icon_state = "thighboot"
	item_state = "thighboot"

/obj/item/clothing/shoes/roguetown/boots/leather/ComponentInitialize()
	.=..()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_HONORBOUND)

/obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	name = "hardened leather boots"
	desc = "Sturdy boots stitched together from cured leather. Stylish, firm, and sport a satisfying 'squeek' with each step."
	icon_state = "alboots"
	item_state = "alboots"
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER
	armor = ARMOR_LEATHER			//Better than regular leather.
	color = null

/obj/item/clothing/shoes/roguetown/boots/leather/reinforced/short
	name = "dress boots"
	desc = "A pair of sturdy boots stitched together from cured leather. These are shorter than usual, made for casual wear and dueling."
	icon_state = "albootsb"
	item_state = "albootsb"

/obj/item/clothing/shoes/roguetown/boots/leather/reinforced/shoddy
	name = "shoddy hardened leather boots"
	max_integrity = 75

/obj/item/clothing/shoes/roguetown/boots/otavan
	name = "otavan leather boots"
	desc = "Boots of outstanding craft, your fragile feet have never felt so protected and comfortable before."
	body_parts_covered = FEET
	icon_state = "fencerboots"
	item_state = "fencerboots"
	color = null
	blocksound = SOFTHIT
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER
	armor = ARMOR_LEATHER
	allowed_race = NON_DWARVEN_RACE_TYPES
	salvage_amount = 1
	salvage_result = /obj/item/natural/hide/cured
	sewrepair = TRUE

/obj/item/clothing/shoes/roguetown/boots/otavan/ComponentInitialize()
	.=..()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/shoes/roguetown/grenzelhoft
	name = "grenzelhoft boots"
	icon_state = "grenzelboots"
	item_state = "grenzelboots"
	sleeved = 'icons/roguetown/clothing/onmob/helpers/stonekeep_merc.dmi'
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER
	salvage_amount = 1
	salvage_result = /obj/item/natural/hide/cured
	sewrepair = TRUE
	bootknife = TRUE

/obj/item/clothing/shoes/roguetown/grenzelhoft/ComponentInitialize()
	.=..()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/shoes/roguetown/grenzelhoft/loadout
	name = "aesthetic grenzelhoft boots"

/obj/item/clothing/shoes/roguetown/grenzelhoft/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/shoes/roguetown/grenzelhoft/freifechter
	name = "fencing boots"
	desc = "A pair of lightweight snugly fitting boots. They're reinforced along the toes and ankles and offer a measure of protection against missteps and glancing blows during close exchanges, often favoured by duelists and other itinerant swordsmen."
	icon_state = "freiboots"
	item_state = "freiboots"
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER + ARMOR_INT_LIGHT_FENCER_MODIFIER

/obj/item/clothing/shoes/roguetown/grenzelhoft/freifechter/loadout
	name = "aesthetic fencing boots"

/obj/item/clothing/shoes/roguetown/grenzelhoft/freifechter/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/shoes/roguetown/boots/furlinedboots
	name = "fur lined boots"
	desc = "Leather boots, lined-and-cuffed with the fur of a forest-dwelling beaste."
	gender = PLURAL
	icon_state = "furlinedboots"
	item_state = "furlinedboots"
	sewrepair = TRUE
	max_integrity = 160
	armor = ARMOR_PADDED_BAD
	salvage_amount = 1
	salvage_result = /obj/item/natural/fur

/obj/item/clothing/shoes/roguetown/boots/furlinedanklets
	name = "fur lined anklets"
	desc = "Leather anklets lined with fur for a little extra protection while leaving the feet bare."
	gender = PLURAL
	icon_state = "furlinedanklets"
	item_state = "furlinedanklets"
	sewrepair = TRUE
	is_barefoot = TRUE
	armor = ARMOR_PADDED_BAD
	salvage_amount = 1
	salvage_result = /obj/item/natural/fur

/obj/item/clothing/shoes/roguetown/boots/clothlinedanklets
	name = "cloth lined anklets"
	desc = "Cloth anklets lined with fibers for warmth while leaving the feet bare."
	gender = PLURAL
	icon_state = "furlinedanklets"
	item_state = "furlinedanklets"
	is_barefoot = TRUE
	sewrepair = TRUE
	armor = ARMOR_PADDED_BAD
	salvage_amount = 2
	salvage_result = /obj/item/natural/cloth

/obj/item/clothing/shoes/roguetown/boots/otavan/inqboots
	name = "inquisitorial boots"
	desc = "Finely crafted boots, inlaid with clasps of silver and protective blacksteel insets of the toe and heel, made to stomp out darkness."
	icon_state = "inqboots"
	item_state = "inqboots"
	allowed_race = ALL_RACES_TYPES
	armor = ARMOR_PLATE

/obj/item/clothing/shoes/roguetown/boots/otavan/inqboots/heels
	name = "inquisitorial heels"
	desc = "Elegantly crafted heeled boots inlaid with silver clasps and blacksteel. They clack rhythmically with every stride, made to stomp out darkness."
	icon_state = "inqheels"
	item_state = "inqheels"

/obj/item/clothing/shoes/roguetown/boots/otavan/inqboots/heels/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_HEELS, 2)
	stepnoise_flag = STEPNOISE_HEELS

/obj/item/clothing/shoes/roguetown/boots/otavan/inqboots/heels/attack_self(mob/living/user)
	. = ..()
	user.visible_message(span_notice("[user] begins carefully detaching the heavy blacksteel heels from [src]..."))
	if(do_after(user, 3 SECONDS, target = src))
		var/obj/item/clothing/shoes/roguetown/boots/otavan/inqboots/B = new /obj/item/clothing/shoes/roguetown/boots/otavan/inqboots(get_turf(src.loc))
		if(user.is_holding(src))
			user.dropItemToGround(src)
			user.put_in_hands(B)
		B.obj_integrity = src.obj_integrity
		user.visible_message(span_notice("[user] snaps off the heels of [src], turning them back into standard inquisitorial boots."))
		qdel(src)
	else
		user.visible_message(span_notice("[user] stops adjusting [src]."))
		return

/obj/item/clothing/shoes/roguetown/courtphysician/female
	name = "sanguine heels"
	desc = "Leather heels, the solemn tap of these bears grim news, or salvation."
	icon_state = "docheels"
	item_state = "docheels"
	detail_tag = "_detail"
	detail_color = CLOTHING_RED
	bootknife = TRUE

/obj/item/clothing/shoes/roguetown/courtphysician/female/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/shoes/roguetown/courtphysician/female/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_HEELS, 2)
	stepnoise_flag = STEPNOISE_HEELS // This will prevent default footstep noise from being made by the heels (sounds odd)

/obj/item/clothing/shoes/roguetown/courtphysician/female/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/shoes/roguetown/courtphysician/female/keeper //unique to keepers, intended to also be unarmored. Role is grab-immune sire, please.
	name = "pestran heels" //Originally 'pestrian heels'. No idea if this is a typo or intentional variant of spelling. Feel free to revert if it's the latter.
	desc = "Leather heels, oft worn by those of Pestra's sects.</br> Raised just enough to fit the warped feet of those mutated by sickness without being uncomfortable; the solemn tap of these oft bears grim news, or salvation."
	detail_color = CLOTHING_GREEN

// Footwear, Armored Boots.
	// For when you really, really don't want to get your heel snipped.
/obj/item/clothing/shoes/roguetown/boots/armor
	name = "plated boots"
	desc = "Custom-fitted sabatons, made from a series of interlinking steel plates. The only weakness it has, beyond its inaffordability \
	amongst those of ignobility, is its inability to properly stand firm across softer surfaces. There's a very good reason as to why \
	you'd rarely see a knight treading the Terrorbog's muddied paths, after all."
	body_parts_covered = FEET
	icon_state = "armorboots"
	item_state = "armorboots"
	color = null
	blocksound = PLATEHIT
	resistance_flags = FIRE_PROOF
	max_integrity = ARMOR_INT_SIDE_STEEL
	armor = ARMOR_PLATE
	pickup_sound = 'sound/foley/equip/equip_armor_plate.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_plate.ogg'
	anvilrepair = /datum/skill/craft/armorsmithing
	sewrepair = FALSE
	smeltresult = /obj/item/ingot/steel

/obj/item/clothing/shoes/roguetown/boots/armor/ComponentInitialize()
	.=..()
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/shoes/roguetown/boots/armor/iron
	name = "iron plated boots"
	desc = "Antiquated sabatons, fitted to leather boots that've been reinforced with layers of iron maille. While it has largely fallen \
	out of favor with Psydonia's knights since the advent of custom-fitted steel sabatons, it nevertheless remains an excellent choice \
	for those who'd rather not catch an career-ending arrow to the knee."
	body_parts_covered = FEET
	icon_state = "iplateboots"
	item_state = "iplateboots"
	color = null
	blocksound = PLATEHIT
	max_integrity = ARMOR_INT_SIDE_IRON
	armor = ARMOR_PLATE
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/iron

/obj/item/clothing/shoes/roguetown/boots/aalloy
	name = "decrepit boots"
	desc = "Rotted metal greaves, shingled atop boots of rotted leather. The toebones of its former legionnaire remain within, rattling about with every step taken."
	max_integrity = ARMOR_INT_SIDE_DECREPIT
	armor = ARMOR_BRONZE
	icon_state = "ancientboots"
	smeltresult = /obj/item/ingot/aaslag
	color = "#bb9696"

/obj/item/clothing/shoes/roguetown/boots/paalloy
	name = "ancient boots"
	desc = "Polished gilbranze sabatons, curved around to loosely mimic the calves of another. </br>It looks chivalry is dead, after all.. and walking, no less!"
	icon_state = "ancientboots"
	color = null
	blocksound = PLATEHIT
	resistance_flags = FIRE_PROOF
	max_integrity = ARMOR_INT_SIDE_STEEL
	color = "#FFFFFF"
	armor = ARMOR_PLATE
	pickup_sound = 'sound/foley/equip/equip_armor_plate.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_plate.ogg'
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/aaslag

/obj/item/clothing/shoes/roguetown/boots/armor/bare
	name = "sabatons"
	desc = "A set of overlapping metal lames that protect the feet and are usually worn with boots or a hose - you <b>are</b> wearing a hose, right?"
	icon_state = "feetplate"
	item_state = "feetplate"
	detail_tag = "_det"
	detail_color = "#FFFFFF"
	var/picked = FALSE

/obj/item/clothing/shoes/roguetown/boots/armor/bare/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/shoes/roguetown/boots/armor/bare/attack_right(mob/user)
	..()
	if(!picked)
		var/choice = tgui_input_list(user, "Choose a color.", "Sabaton colors", null|COLOR_MAP)
		if(!choice)
			return
		picked = TRUE
		detail_color = COLOR_MAP[choice]
		update_icon()
		if(loc == user && ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_shoes()

/obj/item/clothing/shoes/roguetown/boots/armor/bare/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/shoes/roguetown/boots/armor/blacksteel/modern
	name = "blacksteel plate boots"
	desc = "Magnificent sabatons of blacksteel, pointed-yet-restrained. By the click of your heels, a thousand levymen shall march without question - and 'pon a leaping start, they shall see the bravery that earned such alloyed gifts to begin with."
	icon_state = "bplateboots"
	item_state = "bplateboots"

/obj/item/clothing/shoes/roguetown/boots/armor/blacksteel
	name = "ancient blacksteel plate boots"
	desc = "Antiquated sabatons, forged from segmented plates of blacksteel. Am I the cancer that is killing this world? Is it my hate, my spite, my lust - that, which poisons the ones around me, and siphons away the hope of Man and God alike? When the last hearth is quenched and Psydonia is nothing more than a shriveled husk, will I still blame the corpses for what I had done? </br>‎	</br>Let go of your hate. Your lyfe is yours, and yours alone to arbitrate."
	icon_state = "bkboots"
	item_state = "bkboots"
	max_integrity = ARMOR_INT_SIDE_BLACKSTEEL
	armor = ARMOR_PLATE_BSTEEL
	smeltresult = /obj/item/ingot/blacksteel
	chunkcolor = "#303036"

/obj/item/clothing/shoes/roguetown/boots/armor/gold
	name = "golden greaves"
	desc = "Resplendent sabatons of pure gold, adorned with angled greaves that proudly bear the holy sigil. Its besilked cuffs have remained surprisingly bereft of debris - not even a sprig of lint remains to be criticized."
	icon_state = "goldgreaves"
	item_state = "goldgreaves"
	body_parts_covered = FEET | LEGS
	armor_class = ARMOR_CLASS_HEAVY //Ceremonial. Heavy is the head that bears the burden.
	armor = ARMOR_INDESTRUCTIBLE //Renders its wearer completely invulnerable to damage. The caveat is, however..
	max_integrity = ARMOR_INT_SIDE_GOLD // ..is that it's extraordinarily fragile. To note, this is lower than even Decrepit-tier armor.
	anvilrepair = null
	smeltresult = /obj/item/ingot/gold
	smelt_bar_num = 1
	grid_height = 96
	grid_width = 96
	unenchantable = TRUE

/obj/item/clothing/shoes/roguetown/boots/armor/gold/king
	name = "royal golden greaves"
	max_integrity = ARMOR_INT_SIDE_GOLDPLUS // Doubled integrity.
	sellprice = 300
	unenchantable = TRUE

/obj/item/clothing/shoes/roguetown/boots/armor/bronze
	name = "bronze greaves"
	desc = "Padded sabatons of bronze, tightly strapped together and padded with hide from a fearsome beaste. The sandals clack about, yet they do not feel obstructive; if anything, you've never felt more agile while beplated."
	icon_state = "bronzegreaves"
	body_parts_covered = FEET | LEGS
	smeltresult = /obj/item/ingot/bronze
	armor = ARMOR_BRONZE
	max_integrity = ARMOR_INT_SIDE_BRONZE

/obj/item/clothing/shoes/roguetown/boots/armor/iron
	name = "iron plated boots"
	desc = "A pair of leather boots, reinforced with smaller steel plates along the feet and ankles. Woven into the top of each boot's cuff is a \
	thick layer of chainmail, which further protects the wearer's lower legs from harm. Commonly worn by well-seasoned adventurers, who happen \
	to put more trust in their skills than their steel."
	body_parts_covered = FEET
	icon_state = "iplateboots"
	item_state = "iplateboots"
	color = null
	blocksound = PLATEHIT
	max_integrity = ARMOR_INT_SIDE_IRON
	armor = ARMOR_PLATE
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/iron

/obj/item/clothing/shoes/roguetown/boots/maille
	name = "maille boots"
	desc = "A pair of leather boots, reinforced with smaller steel plates along the feet and ankles. Woven into the top of each boot's cuff is a \
	thick layer of chainmail, which further protects the wearer's lower legs from harm. A favorite amongst men-at-arms and clerics, alongside the \
	occasional plucky squire that's a few sizes too short to properly wade in them."
	body_parts_covered = FEET
	icon_state = "shalfplateboots"
	item_state = "shalfplateboots"
	color = null
	max_integrity = ARMOR_INT_SIDE_STEEL
	armor = ARMOR_MAILLE
	resistance_flags = FIRE_PROOF
	blocksound = CHAINHIT
	break_sound = 'sound/foley/breaksound.ogg'
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	pickup_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	anvilrepair = /datum/skill/craft/armorsmithing
	sewrepair = FALSE
	smeltresult = /obj/item/ingot/steel

/obj/item/clothing/shoes/roguetown/boots/maille/ComponentInitialize()
	.=..()
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/shoes/roguetown/boots/maille/iron
	name = "iron maille boots"
	desc = "A pair of leather boots, reinforced with smaller iron plates along the feet and ankles. A thick layer of chainmail has been woven across \
	the cuffs of each boot, and tastefully riveted into place. Colloquially known as 'soldier's boots', due to its widespread usage amongst Psydonia's \
	oft-conscripted levies."
	icon_state = "soldierboots"
	item_state = "soldierboots"
	max_integrity = ARMOR_INT_SIDE_IRON
	smeltresult = /obj/item/ingot/iron

/obj/item/clothing/shoes/roguetown/boots/maille/bronze
	name = "bronze maille boots"
	desc = "A pair of leather boots, reinforced with smaller bronze plates along the feet and ankles. A thick layer of chainmail has been woven across \
	the cuffs of each boot, and tastefully stitched into place. Between the glory of Ur-Syon's collapse and the rise of the Celestial Empire, these soles \
	carried the steps of armies-a-plenty across the yet-supple steppes."
	icon_state = "bsoldierboots"
	item_state = "bsoldierboots"
	max_integrity = ARMOR_INT_SIDE_BRONZE
	smeltresult = /obj/item/ingot/bronze
	armor = ARMOR_BRONZE

/obj/item/clothing/shoes/roguetown/boots/maille/copper
	name = "copper lamellar boots"
	desc = "A pair of leather boots, reinforced with smaller copper plates along the feet and ankles. Rarely seen since the dawn of civilization, copper \
	garbs like these were the undersung heroes of humenity's earliest daes; a story of vintage proportions, still fresh in the minds of only a few blessed Aasimarites."
	icon_state = "csoldierboots"
	item_state = "csoldierboots"
	max_integrity = ARMOR_INT_SIDE_LEATHER
	armor = ARMOR_LEATHER
	smeltresult = /obj/item/ingot/copper

// Footwear, Restricted.
	// 'Restricted' in the sense that only specific Mercenaries or bodytypes're meant to wear it.
/obj/item/clothing/shoes/roguetown/boots/elven_boots/autumn
	name = "autumnwoad elven boots"
	desc = "A pair of mossboots that ache with the sounds of living nature, and teem with the colors \
	of perpetual autumnage. It is said that a Black Oak's armor will only fully blossom once they've \
	earned the mantle of guardianship; to forsake one's oath to nature is to dispel the ancient songs, \
	and to let the bark wither away. </br>'..those fallen leaves lie undisturbed now, 'cause you're not here!'"
	icon = 'icons/roguetown/clothing/special/culturearmor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/culturearmor_onmob.dmi'
	icon_state = "awelfshoes"
	item_state = "awelfshoes"
	max_integrity = ARMOR_INT_SIDE_LEATHER - 25 // -20% durability hit, with 175HP instead of 225HP.

/obj/item/clothing/shoes/roguetown/boots/armor/dwarven
	name = "isenban dwarven boots"
	desc = "A pair of stout plate boots, perhaps two-thirds the length at the sole of any \
	such footwear designed for a humen. It is heavily padded on the interior for the wearer's \
	comfort; no self-respecting dwarf abides blisters while travelling through the mountains, \
	nor risks abandoning their plate while on the march."
	icon = 'icons/roguetown/clothing/special/culturearmor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/culturearmor_onmob.dmi'
	allowed_race = list(/datum/species/dwarf, /datum/species/dwarf/mountain)
	icon_state = "dwarfshoe"
	item_state = "dwarfshoe"

/obj/item/clothing/shoes/roguetown/boots/elven_boots
	name = "woad elven boots"
	desc = "'Tread lightly, for the ground remembers every footfall.'"
	allowed_race = list(/datum/species/elf/wood, /datum/species/human/halfelf, /datum/species/elf/dark)
	armor = ARMOR_BLACKOAK //Resistant to blunt and stab, but very weak to slash.
	max_integrity = ARMOR_INT_SIDE_IRON
	resistance_flags = FIRE_PROOF
	blocksound = SOFTHIT
	icon = 'icons/roguetown/clothing/special/culturearmor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/culturearmor_onmob.dmi'
	icon_state = "welfshoes"
	item_state = "welfshoes"
	anvilrepair = /datum/skill/craft/carpentry
	smeltresult = /obj/item/rogueore/coal

/obj/item/clothing/shoes/roguetown/boots/elven_boots/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_WOOD_ARMOR, 10)

// Footwear, Horseshoes.
	// Sadly, these don't come with any hotdogs or hand grenades.
/obj/item/clothing/shoes/roguetown/horseshoes
	name = "iron horseshoes"
	desc = "A pair of sturdy iron horseshoes nailed onto thick leather soles. These are ready to be attached to some hooves."
	mob_overlay_icon = 'icons/roguetown/clothing/special/saigagear_onmob.dmi'
	icon_state = "iron_horseshoes"
	item_state = "iron_horseshoes"
	clothing_flags = TAUR_COMPATIBLE
	max_integrity = ARMOR_INT_LEG_IRON_PLATE
	sewrepair = FALSE
	armor = ARMOR_PLATE
	smeltresult = /obj/item/ingot/iron

/obj/item/clothing/shoes/roguetown/horseshoes/build_worn_icon(default_layer, default_icon_file, isinhands, femaleuniform, override_state, female, customi, sleeveindex, boobed_overlay, icon/clip_mask)
	var/mutable_appearance/image = ..()
	image.pixel_x = -16
	image.pixel_y = -1
	return image

/obj/item/clothing/shoes/roguetown/horseshoes/mob_can_equip(mob/living/M, mob/living/equipper, slot, disable_warning)
	var/mob/living/equipped_to_mob = equipper || M
	var/obj/item/bodypart/taur/taur = equipped_to_mob.get_taur_tail()
	if(!istype(taur, /obj/item/bodypart/taur/horse))
		if(!disable_warning)
			to_chat(M, span_warning("These horseshoes can only be equipped by beings with hooves."))
		return FALSE
	return ..()

/obj/item/clothing/shoes/roguetown/horseshoes/steel
	name = "steel horseshoes"
	desc = "A pair of robust steel horseshoes nailed onto thick leather soles. These are ready to be attached to some hooves."
	icon_state = "steel_horseshoes"
	item_state = "steel_horseshoes"
	max_integrity = ARMOR_INT_LEG_STEEL_CHAIN
	sewrepair = FALSE
	armor = ARMOR_PLATE
	smeltresult = /obj/item/ingot/steel

/obj/item/clothing/shoes/roguetown/horseshoes/silver
	name = "silver horseshoes"
	desc = "A pair of shining silver horseshoes nailed onto thick leather soles. These are ready to be attached to some hooves."
	icon_state = "silver_horseshoes"
	item_state = "silver_horseshoes"
	max_integrity = ARMOR_INT_LEG_HARDLEATHER
	sewrepair = FALSE
	armor = ARMOR_PLATE
	smeltresult = /obj/item/ingot/silver

/obj/item/clothing/shoes/roguetown/horseshoes/gold
	name = "gold horseshoes"
	desc = "A pair of opulent golden horseshoes nailed onto thick leather soles. These are ready to be attached to some hooves."
	icon_state = "gold_horseshoes"
	item_state = "gold_horseshoes"
	max_integrity = ARMOR_INT_LEG_LEATHER
	sewrepair = FALSE
	armor = ARMOR_PLATE // these are awful!
	smeltresult = /obj/item/ingot/gold

/obj/item/clothing/shoes/roguetown/horseshoes/bronze
	name = "bronze horseshoes"
	desc = "A pair of venerable bronze horseshoes nailed onto thick leather soles. These are ready to be attached to some hooves."
	icon_state = "bronze_horseshoes"
	item_state = "bronze_horseshoes"
	clothing_flags = TAUR_COMPATIBLE
	max_integrity = ARMOR_INT_LEG_BRONZE
	sewrepair = FALSE
	smeltresult = /obj/item/ingot/bronze

// Footwear, Ascendant.
	// How else are you going to ascend?
/obj/item/clothing/shoes/roguetown/boots/armor/graggar
	name = "vicious boots"
	desc = "Fluted sabatons, dusted with the bonedust of a thousand crushed skulls. Spit this final act, thine embodiment of sin - why would you ever want for something else, when you are God?"
	max_integrity = ARMOR_INT_SIDE_ANTAG
	armor = ARMOR_PLATE_BSTEEL
	icon_state = "graggarplateboots"
	smeltresult = /obj/item/ingot/component/graggar
	unenchantable = TRUE
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/shoes/roguetown/boots/armor/graggar/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_HORDE, "ARMOR", "RENDERED ASUNDER")

/obj/item/clothing/shoes/roguetown/boots/armor/graggar/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_GRAGGAR_ARMOR))

/obj/item/clothing/shoes/roguetown/boots/armor/matthios
	name = "gilded boots"
	desc = "Gilded tombs do worm enfold."
	icon_state = "matthiosboots"
	max_integrity = ARMOR_INT_SIDE_ANTAG
	armor = ARMOR_PLATE_BSTEEL
	smeltresult = /obj/item/ingot/component/matthios
	unenchantable = TRUE
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/shoes/roguetown/boots/armor/matthios/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_MATTHIOS_ARMOR))

/obj/item/clothing/shoes/roguetown/boots/armor/matthios/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, CURSED_ITEM_TRAIT)

/obj/item/clothing/shoes/roguetown/boots/armor/matthios/dropped(mob/living/carbon/human/user)
	. = ..()
	if(QDELETED(src))
		return
	qdel(src)

/obj/item/clothing/shoes/roguetown/boots/armor/zizo
	name = "avantyne boots"
	desc = "Bolstered by threads of avantyne, these lighter sabatons remain practical enough to be removed once the rite is done."
	icon_state = "zizoboots"
	max_integrity = ARMOR_INT_SIDE_STEEL
	chunkcolor = "#363030"
	material_category = ARMOR_MAT_PLATE
	armor = ARMOR_PLATE_BSTEEL
	armor_class = ARMOR_CLASS_MEDIUM
	smeltresult = /obj/item/ingot/component/zizo
	unenchantable = TRUE
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/shoes/roguetown/boots/armor/zizo/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/shoes/roguetown/boots/armor/zizo/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/shoes/roguetown/boots/armor/avantyne
	name = "avantyne-threaded sabatons"
	desc = "Marrow, flesh, ash; the bedrock of a new reality, fated to suffer until the final breath. It is this prognosis that commands Her disciples to \
	work towards ascensionism - for no sacrifice is too great, in the pursuit of bringing lyfe back to this dying world."
	icon_state = "zizoboots"
	max_integrity = ARMOR_INT_SIDE_STEEL
	chunkcolor = "#363030"
	material_category = ARMOR_MAT_PLATE
	armor = ARMOR_PLATE_BSTEEL
	armor_class = ARMOR_CLASS_MEDIUM
	smeltresult = /obj/item/ingot/avantyne

/obj/item/clothing/shoes/roguetown/boots/armor/avantyne/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/shoes/roguetown/boots/armor/baotha
	name = "saccharine heels"
	desc = "Yet, as the lepers begged for comfort from Eora, she gave them naught but love and platitude; and Belladoth's heart throbbed with pity."
	icon_state = "baothaboots"
	item_state = "baothaboots"
	chunkcolor = "#6d1c87"
	max_integrity = ARMOR_INT_SIDE_ANTAG - 250
	armor_class = ARMOR_CLASS_LIGHT
	smeltresult = /obj/item/ingot/component/baotha
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/shoes/roguetown/boots/armor/baotha/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_DEPRAVED, "BOOTS")
	ADD_TRAIT(src, TRAIT_NODROP, CURSED_ITEM_TRAIT)

/obj/item/clothing/shoes/roguetown/boots/armor/baotha/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_HEELS, 2)
	stepnoise_flag = STEPNOISE_HEELS // This will prevent default footstep noise from being made by the heels (sounds odd)

/obj/item/clothing/shoes/roguetown/boots/armor/baotha/dropped(mob/living/carbon/human/user)
	. = ..()
	if(QDELETED(src))
		return
	qdel(src)

/obj/item/clothing/shoes/roguetown/boots/armor/baotha/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_BAOTHA_ARMOR))

// Unique Footwear.
	// Pretty much anything else that doesn't fit in the preceding categories (or just hasn't been sorted yet. No shame there.)
/obj/item/clothing/shoes/roguetown/anklets
	name = "golden anklets"
	desc = "Luxurious anklets made of the finest gold. They leave the feet bare while adding a silky flair."
	gender = PLURAL
	icon_state = "anklets"
	item_state = "anklets"
	is_barefoot = TRUE
	sewrepair = TRUE
	armor = ARMOR_PADDED_BAD

/obj/item/clothing/shoes/roguetown/rosa
	name = "ivory shoes"
	desc = "Finely crafted shoes of silk and leather."
	icon_state = "rosashoes1"
	icon = 'icons/roguetown/clothing/special/special.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/special_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/special_onmob.dmi'

/obj/item/clothing/shoes/roguetown/rosa/two
	name = "scarlet shoes"
	icon_state = "rosashoes2"

/obj/item/clothing/shoes/roguetown/rosa/three
	name = "silvered shoes"
	icon_state = "rosashoes3"

/obj/item/clothing/shoes/roguetown/rosa/four
	name = "obsidian shoes"
	icon_state = "rosashoes4"

/obj/item/clothing/shoes/roguetown/rosa/five
	name = "sable shoes"
	icon_state = "rosashoes5"

/obj/item/clothing/shoes/roguetown/rosa/six
	name = "maroon shoes"
	icon_state = "rosashoes6"

/obj/item/clothing/shoes/roguetown/rosa/seven
	name = "regal shoes"
	icon_state = "rosashoes7"

/obj/item/clothing/shoes/roguetown/rosa/eight
	name = "courtly shoes"
	icon_state = "rosashoes8"

/obj/item/clothing/shoes/roguetown/rosa/nine
	name = "royal shoes"
	icon_state = "rosashoes9"

/obj/item/clothing/shoes/roguetown/rosa/ten
	name = "stately shoes"
	icon_state = "rosashoes10"
