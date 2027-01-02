// Because no one fucking know about inheritance in this bleak codebase.
	// Yeah, you're telling me.

// Gloves, Light.
	// While Gloves don't actually have any AC ratings (yet?), this naming convention works the best for simplifying orders.
	// Accounts for anything like Cloth, Leather, and more.

// Gloves, Cloth.
	// Both armored and unarmored at the same time. How about that?
/obj/item/clothing/gloves/roguetown/cloth
	name = "padded mittens"
	desc = "A pair of gloves, quilted from cloth. Warmth for the pilgrim, reassurance for the laborer, and protection for the militiaman."
	icon_state = "paddedmitts"
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_LEG_LEATHER
	blocksound = SOFTUNDERHIT
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	anvilrepair = null
	sewrepair = TRUE
	unarmed_bonus = 1
	salvage_result = /obj/item/natural/cloth
	cold_protection = 6

/obj/item/clothing/gloves/roguetown/cloth/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_HONORBOUND)

// Gloves, Leather.
	// The closest you'll get to 'light armor' on the hands.
/obj/item/clothing/gloves/roguetown/leather
	name = "leather gloves"
	desc = "A pair of gloves, stitched together from cured leather."
	icon_state = "leather_gloves"
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_SIDE_LEATHER
	resistance_flags = FIRE_PROOF
	blocksound = SOFTHIT
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	anvilrepair = null
	sewrepair = TRUE
	unarmed_bonus = 1
	color = "#66584c"
	salvage_result = /obj/item/natural/hide/cured // this arbitrary nonsense was removed, only 1 glove is made per craft now
	cold_protection = 3

/obj/item/clothing/gloves/roguetown/leather/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_HONORBOUND)

/obj/item/clothing/gloves/roguetown/leather/black
	color = CLOTHING_BLACK

/obj/item/clothing/gloves/roguetown/fingerless
	name = "fingerless gloves"
	desc = "Cloth gloves to absorb palm sweat while leaving the fingers free for fine manipulation."
	icon_state = "fingerless_gloves"
	resistance_flags = FIRE_PROOF
	blocksound = SOFTHIT
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	anvilrepair = null
	sewrepair = TRUE

/obj/item/clothing/gloves/roguetown/fingerless/shadowgloves
	name = "fingerless gloves"
	desc = "Cloth gloves to absorb palm sweat while leaving the fingers free for fine manipulation."
	icon_state = "shadowgloves"
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/gloves/roguetown/fingerless/shadowgloves/spymaster
	name = "hand's gloves"
	desc = "Supple silk, cut at the fingertips to ensure absolute precision."
	icon_state = "handgloves"

/obj/item/clothing/gloves/roguetown/fingerless/shadowgloves/elflock
	name = "fingerless gloves"
	desc = "Cloth gloves to absorb palm sweat while leaving the fingers free for fine manipulation."
	icon_state = "shadowgloves"
	armor = ARMOR_MAILLE
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/gloves/roguetown/fingerless/shadowgloves/elflock/loadout
	name = "aesthetic shadowy fingerless gloves"

/obj/item/clothing/gloves/roguetown/fingerless/shadowgloves/elflock/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/gloves/roguetown/fingerless_leather
	name = "fingerless leather gloves"
	desc = "A pair of protective gloves favored by lockshimmers, laborers, and smokers for maintaining \
	manual dexterity over regular gloves."
	icon_state = "roguegloves"
	armor = ARMOR_LEATHER
	resistance_flags = FIRE_PROOF
	blocksound = SOFTHIT
	max_integrity = ARMOR_INT_SIDE_CLOTH
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	anvilrepair = null
	sewrepair = TRUE
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/gloves/roguetown/otavan
	name = "otavan leather gloves"
	desc = "A pair of heavy Otavan leather gloves, commonly used by fencers and renowned for their quality."
	icon_state = "fencergloves"
	item_state = "fencergloves"
	armor = ARMOR_MAILLE
	resistance_flags = FIRE_PROOF
	blocksound = SOFTHIT
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	anvilrepair = null
	sewrepair = TRUE
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/gloves/roguetown/otavan/inqgloves
	name = "inquisitorial leather gloves"
	desc = "Masterworked leather gloves, reinforced with a light weave of maille. Hanging from the left glove's cuff is a small rosary necklace; a warm reminder that even the Inquisitors are beholden to His authority."
	icon_state = "inqgloves"
	item_state = "inqgloves"
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/gloves/roguetown/otavan/psygloves
	name = "psydonic leather gloves"
	desc = "Thick leather mittens, stitched and cuffed to guard His children's palms from perforation."
	armor = ARMOR_LEATHER
	icon_state = "psydongloves"
	item_state = "psydongloves"
	salvage_result = /obj/item/natural/hide/cured
	allowed_race = ALL_RACES_TYPES

/obj/item/clothing/gloves/roguetown/angle
	name = "hardened leather gloves"
	desc = "A pair of heavy leather gloves, padded with the fur of a forest-dwelling beaste. The lengthened cuffs help to catch unseen bites from prowling monsters; a blessing, when even a single gnash can spread curses-most-foul."
	icon_state = "angle"
	armor = ARMOR_LEATHER
	resistance_flags = FIRE_PROOF
	blocksound = SOFTHIT
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	anvilrepair = null
	sewrepair = TRUE
	salvage_result = /obj/item/natural/fur
	color = "#7f829d"

/obj/item/clothing/gloves/roguetown/angle/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_HONORBOUND)

/obj/item/clothing/gloves/roguetown/angle/grenzelgloves
	name = "grenzelhoft gloves"
	desc = "Regal gloves of Grenzelhoftian design; more a fashion statement than actual protection."
	icon_state = "grenzelgloves"
	item_state = "grenzelgloves"
	color = "#ffffff"

/obj/item/clothing/gloves/roguetown/angle/grenzelgloves/loadout
	name = "aesthetic grenzelhoft gloves"

/obj/item/clothing/gloves/roguetown/angle/grenzelgloves/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/gloves/roguetown/angle/grenzelgloves/blacksmith
	name = "forge gauntlets"
	color = "#ffffff"

/obj/item/clothing/gloves/roguetown/bandages/pontifex
	name = "rune-scrybed wrappings"
	desc = "Paper and cloth bandages inscrybed with powerful naledian runes. They do an ample job of protecting their user's hands in combat."
	color = "#ffffff"
	unarmed_bonus = 5

/obj/item/clothing/gloves/roguetown/angle/freifechter
	name = "fencing gloves"
	desc = "A pair of hardened leather gloves used by fencers who aren't exactly convinced of losing a finger to a particularly strong feder cut. The inside is padded for extra durability."
	icon_state = "freigloves"
	item_state = "freigloves"
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER + ARMOR_INT_LIGHT_FENCER_MODIFIER
	color = null

/obj/item/clothing/gloves/roguetown/angle/freifechter/loadout
	name = "aesthetic fencing gloves"

/obj/item/clothing/gloves/roguetown/angle/freifechter/loadout/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/gloves/roguetown/angle/feld
	name = "feldsher's gloves"
	desc = "And when he woke up, his whole skeleton was missing, and the physicker was never heard of again! </br>Ah, anyways; that's how I lost my writ of practice."
	icon_state = "feldgloves"
	item_state = "feldgloves"

/obj/item/clothing/gloves/roguetown/angle/phys/cleric
	name = "thin physicker's gloves"
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_SIDE_LEATHER

/obj/item/clothing/gloves/roguetown/angle/phys
	name = "physicker's gloves"
	desc = "Are you sure this will work?! </br>I have no idea!"
	icon_state = "surggloves"
	item_state = "surggloves"

/obj/item/clothing/gloves/roguetown/eastgloves1
	name = "black gloves"
	desc = "Sleek gloves typically used by swordsmen."
	icon_state = "eastgloves1"
	item_state = "eastgloves1"
	armor = ARMOR_LEATHER
	resistance_flags = null
	blocksound = SOFTHIT
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	anvilrepair = null
	sewrepair = TRUE

/obj/item/clothing/gloves/roguetown/eastgloves2
	name = "stylish gloves"
	desc = "Unusual gloves worn by foreign gangs."
	icon_state = "eastgloves2"
	item_state = "eastgloves2"
	armor = ARMOR_LEATHER
	resistance_flags = null
	blocksound = SOFTHIT
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	anvilrepair = null
	sewrepair = TRUE

/obj/item/clothing/gloves/roguetown/courtphysician
	name = "sanguine gloves"
	desc = "Carefully sewn leather gloves, unrestricting to your ability to wield surgical tools, and stylish!"
	icon_state = "docgloves"
	item_state = "docgloves"
	detail_tag = "_detail"
	detail_color = CLOTHING_RED
	armor = ARMOR_LEATHER
	resistance_flags = null
	blocksound = SOFTHIT
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	anvilrepair = null
	sewrepair = TRUE
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/gloves/roguetown/courtphysician/female
	name = "sanguine sleeves"
	desc = "Carefully sewn leather gloves with silk sleeves covering them, unrestricting to your ability to wield surgical tools, and stylish!"
	icon_state = "docsleeves"
	item_state = "docsleeves"
	detail_tag = "_detail"
	detail_color = CLOTHING_RED
	salvage_result = /obj/item/natural/silk

/obj/item/clothing/gloves/roguetown/courtphysician/female/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/gloves/roguetown/courtphysician/female/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

// Unique Gloves, Light.
	// Pretty much anything else that doesn't fit in the preceding categories (or just hasn't been sorted yet. No shame there.)
/obj/item/clothing/gloves/roguetown/rosa
	name = "ivory gloves"
	desc = "Finely crafted gloves of silk and leather."
	icon_state = "rosagloves1"
	icon = 'icons/roguetown/clothing/special/special.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/special_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/special_onmob.dmi'
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/gloves/roguetown/rosa/two
	name = "scarlet gloves"
	icon_state = "rosagloves2"

/obj/item/clothing/gloves/roguetown/rosa/three
	name = "silvered gloves"
	icon_state = "rosagloves3"

/obj/item/clothing/gloves/roguetown/rosa/four
	name = "obsidian gloves"
	icon_state = "rosagloves4"

/obj/item/clothing/gloves/roguetown/rosa/five
	name = "sable gloves"
	icon_state = "rosagloves5"

/obj/item/clothing/gloves/roguetown/rosa/six
	name = "maroon gloves"
	icon_state = "rosagloves6"

/obj/item/clothing/gloves/roguetown/rosa/seven
	name = "regal gloves"
	icon_state = "rosagloves7"

/obj/item/clothing/gloves/roguetown/rosa/eight
	name = "courtly gloves"
	icon_state = "rosagloves8"

/obj/item/clothing/gloves/roguetown/rosa/nine
	name = "royal gloves"
	icon_state = "rosagloves9"

/obj/item/clothing/gloves/roguetown/rosa/ten
	name = "stately gloves"
	icon_state = "rosagloves10"
