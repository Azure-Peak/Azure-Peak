// Masks.
	// Ol' reliable.
	// Covers the face.
/obj/item/clothing/mask/rogue/facemask
	name = "iron mask"
	desc = "A simple, utilitarian mask designed to protect the face from oncoming blows."
	icon_state = "imask"
	max_integrity = ARMOR_INT_MASK_IRON
	blocksound = PLATEHIT
	break_sound = 'sound/foley/breaksound.ogg'
	drop_sound = 'sound/foley/dropsound/armor_drop.ogg'
	resistance_flags = FIRE_PROOF
	armor = ARMOR_PLATE
	flags_inv = HIDEFACE|HIDESNOUT
	body_parts_covered = FACE
	block2add = FOV_BEHIND
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HIP
	experimental_onhip = TRUE
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/iron
	stack_fovs = TRUE

/obj/item/clothing/mask/rogue/MiddleClick(mob/user)
	overarmor = !overarmor
	to_chat(user, span_info("I [overarmor ? "wear \the [src] under my hair" : "wear \the [src] over my hair"]."))
	if(overarmor)
		alternate_worn_layer = HOOD_LAYER //Below Hair Layer
	else
		alternate_worn_layer = BACK_LAYER //Above Hair Layer
	user.update_inv_wear_mask()

/obj/item/clothing/mask/rogue
	name = ""
	icon = 'icons/roguetown/clothing/object/masks.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/masks.dmi'
	body_parts_covered = FACE
	slot_flags = ITEM_SLOT_MASK
	experimental_inhand = TRUE
	experimental_onhip = TRUE
	var/overarmor = TRUE

/obj/item/clothing/mask/rogue/attack_right(mob/user)
	. = ..()

	if(!adjustable && initial(flags_inv) & HIDEFACE)
		flags_inv ^= HIDEFACE
		to_chat(user, span_notice("I adjust mask to [flags_inv & HIDEFACE ? "conceal" : "reveal"] identity."))
		user.update_inv_wear_mask()

/obj/item/clothing/mask/rogue/AltRightClick(mob/user)
	. = ..()
	if(!istype(loc, /mob/living/carbon))
		return
	var/mob/living/carbon/H = user
	if(toggle_snout())
		H.update_inv_wear_mask()

/obj/item/clothing/mask/rogue/get_mechanics_examine()
	. = ..()

	. += span_notice("Alt+RMB while on face to swap sprites between snout and standard variant, if it exists.")
	. += span_info("MMB will reveal my character's hair from underneath \the [src].")

/obj/item/clothing/mask/rogue/facemask/legacy
	desc = "Such a damndable sneer."
	icon_state = "imask_legacy"

/obj/item/clothing/mask/rogue/facemask/steel
	name = "steel mask"
	desc = "Expressionless steel sits where a face ought to be. It is better to be \
	safe than to be known."
	icon_state = "smask"
	max_integrity = ARMOR_INT_MASK_STEEL
	smeltresult = /obj/item/ingot/steel

/obj/item/clothing/mask/rogue/wildguard
	name = "wild guard"
	desc = "A mask shaped after the snarling beasts of Dendor."
	icon_state = "wildguard"
	blocksound = PLATEHIT
	break_sound = 'sound/foley/breaksound.ogg'
	drop_sound = 'sound/foley/dropsound/armor_drop.ogg'
	max_integrity = ARMOR_INT_MASK_IRON
	resistance_flags = FIRE_PROOF
	armor = ARMOR_PLATE
	flags_inv = HIDEFACE|HIDESNOUT
	body_parts_covered = FACE
	block2add = FOV_BEHIND
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HIP
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/iron
	stack_fovs = TRUE

/obj/item/clothing/mask/rogue/facemask/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)

/obj/item/clothing/mask/rogue/facemask/shadowfacemask
	name = "anthraxi war mask"
	desc = "A metal mask resembling a spider's face. Such a visage haunts many an older dark elf's nitemares - while the younger generation simply scoffs at such relics."
	icon_state = "shadowfacemask"
	smeltresult = /obj/item/ingot/drow
	smelt_bar_num = 1

/obj/item/clothing/mask/rogue/facemask/aalloy
	name = "decrepit mask"
	desc = "Rotted metal, molded into an unblinking visage. Only the statues, buried within the innards of Mount Decapitation, share its wrinkled lip and sneer of cold command."
	icon_state = "ancientmask"
	max_integrity = 75
	color = "#bb9696"
	chunkcolor = "#532e25"
	material_category = ARMOR_MAT_PLATE
	smeltresult = /obj/item/ingot/aaslag
	anvilrepair = null

/obj/item/clothing/mask/rogue/facemask/copper
	name = "copper mask"
	icon_state = "cmask"
	desc = "A crass-looking mask of copper, befittingly paired with a small viewing slit that nearly spans its entire width."
	armor = ARMOR_BRONZE
	smeltresult = /obj/item/ingot/copper

/obj/item/clothing/mask/rogue/facemask/bronze
	name = "bronze mask"
	desc = "Glimmering bronze, curved to veil its wearer's face from both judgement and harm."
	armor = ARMOR_BRONZE
	armor_class = ARMOR_CLASS_LIGHT
	icon_state = "bronzemask"
	item_state = "bronzemask"
	max_integrity = ARMOR_INT_MASK_BRONZE
	smeltresult = /obj/item/ingot/bronze

/obj/item/clothing/mask/rogue/facemask/bronze/classic
	name = "bronze death mask"
	icon_state = "bronzemask_legacy"
	item_state = "bronzemask_legacy"
	desc = "Glimmering bronze, meticulously shaped to mimic the guise of another. One of civilization's oldest superstitions is the belief that donning such masks would impart a sliver of the mimicked facebearer's power unto its wearer."

/obj/item/clothing/mask/rogue/facemask/bronze/anthro
	name = "bronze mask"
	icon_state = "bronzemask_snout"
	item_state = "bronzemask_snout"

/obj/item/clothing/mask/rogue/facemask/bronze/classic/anthro
	name = "bronze death mask"
	icon_state = "bronzemask_legacy_snout"
	item_state = "bronzemask_legacy_snout"

/obj/item/clothing/mask/rogue/facemask/steel/paalloy
	name = "ancient mask"
	desc = "Polished gilbranze, molded into an intimidating visage. Touch the cheek; it is warm, \
	like flesh. But it is not flesh. Not yet."
	icon_state = "ancientmask"
	smeltresult = /obj/item/ingot/aaslag

/obj/item/clothing/mask/rogue/facemask/steel/steppesman
	name = "steppesman war mask"
	desc = "A steel mask shaped like the face of a rather charismatic fellow! Pronounced cheeks, a nose, and a large mustache. Well, people outside of Aavnr don't think you'd look charismatic at all wearing this."
	max_integrity = ARMOR_INT_MASK_STEEL + 50
	icon_state = "steppemask"
	layer = HEAD_LAYER

/obj/item/clothing/mask/rogue/facemask/steel/steppesman/anthro
	name = "steppesman beast mask"
	desc = "A steel mask shaped like the face of a rather charismatic beastman! Pronounced cheeks, a nose, and small spikes for whiskers. Well, people outside of Aavnr don't think you'd look charismatic at all wearing this."
	icon_state = "steppemask_snout"

/obj/item/clothing/mask/rogue/facemask/goldmask
	name = "gold mask"
	icon_state = "goldmask"
	max_integrity = ARMOR_INT_MASK_GOLD
	smeltresult = /obj/item/ingot/gold

/obj/item/clothing/mask/rogue/facemask/goldmaskc
	name = "gold mask"
	icon_state = "goldmaskc"
	max_integrity = ARMOR_INT_MASK_GOLD
	smeltresult = /obj/item/ingot/gold

/obj/item/clothing/mask/rogue/lordmask
	name = "golden halfmask"
	desc = "Half of your face turned gold."
	icon_state = "lmask"
	sellprice = 50
	anvilrepair = /datum/skill/craft/armorsmithing
	resistance_flags = FIRE_PROOF

/obj/item/clothing/mask/rogue/lordmask/l
	icon_state = "lmask_l"

/obj/item/clothing/mask/rogue/lordmask/tarnished
	name = "tarnished golden halfmask"
	desc = "Runes and wards, meant for daemons; the gold has somehow rusted in unnatural, impossible agony. The gold is now worthless, but that is not why the Naledi wear them."
	sellprice = 20

/obj/item/clothing/mask/rogue/facemask/yoruku_oni
	name = "oni mask"
	desc = "A wood mask carved in the visage of demons said to stalk the mountains of Kazengun."
	icon_state = "oni"
	stack_fovs = FALSE
	max_integrity = ARMOR_INT_MASK_WOOD

/obj/item/clothing/mask/rogue/facemask/yoruku_kitsune
	name = "kitsune mask"
	desc = "A wood mask carved in the visage of the fox spirits said to ply their tricks in the forests of Kazengun."
	icon_state = "kitsune"
	stack_fovs = FALSE
	max_integrity = ARMOR_INT_MASK_WOOD

/obj/item/clothing/mask/rogue/facemask/steel/kazengun
	name = "soldier's half-mask"
	desc = "\"The first lesson of war is that it would be better to live in peace.\""
	block2add = null
	armor = ARMOR_PLATE
	max_integrity = ARMOR_INT_MASK_IRON //Half integrity of a full mask, but does not block fov
	icon_state = "kazengunmouthguard"
	item_state = "kazengunmouthguard"

/obj/item/clothing/mask/rogue/facemask/steel/kazengun/full
	name = "ogre mask"
	desc = "\"The second lesson: Rich men have dreams. Poor men die to make them come true.\""
	block2add = FOV_BEHIND
	max_integrity = ARMOR_INT_MASK_STEEL
	icon_state = "kazengunfaceguard"
	item_state = "kazengunfaceguard"

/obj/item/clothing/mask/rogue/shepherd
	name = "halfmask"
	icon_state = "shepherd"
	flags_inv = HIDEFACE|HIDEFACIALHAIR|HIDESNOUT
	block2add = null
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HIP
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	experimental_onhip = TRUE
	sewrepair = TRUE
	grid_width = 32
	grid_height = 32

/obj/item/clothing/mask/rogue/shepherd/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, 'sound/foley/equip/rummaging-03.ogg', null, (UPD_HEAD|UPD_MASK))	//Standard mask

/obj/item/clothing/mask/rogue/shepherd/shadowmask
	name = "purple halfmask"
	icon_state = "shadowmask"
	desc = "For when one wants to conceal their face while performing dastardly deeds in the name of the crown."

/obj/item/clothing/mask/rogue/shepherd/shadowmask/delf
	desc = "Tiny drops of white dye mark its front, not unlike teeth. A smile that leers from shadow."

/obj/item/clothing/mask/rogue/shepherd/shadowmask/spymaster
	name = "hand's halfmask"
	icon_state = "handmask"
	desc = "A sleek, contoured halfmask of silk."

/obj/item/clothing/mask/rogue/physician
	name = "plague mask"
	desc = "What better laboratory than the blood-soaked battlefield?"
	icon_state = "physmask"
	flags_inv = HIDEFACE|HIDEFACIALHAIR|HIDESNOUT
	body_parts_covered = FACE|EYES|MOUTH
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HIP
	sewrepair = TRUE
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 1
	grid_width = 32
	grid_height = 32

/obj/item/clothing/mask/rogue/physician/feld
	name = "feldsher's mask"
	desc = "Tragedy, neutrality, and comedy; the guise of a master, tempered against the most sorrowful and sudden consequences of bad medicine."
	icon_state = "pestramask"
	item_state = "pestramask"

/obj/item/clothing/mask/rogue/physician/phys
	name = "physicker's mask"
	desc = "A beaked guise, stuffed with herbs to keep one's humors unmarred during more grizzlesome labors."
	icon_state = "feldmask"
	item_state = "feldmask"

/obj/item/clothing/mask/rogue/physician/ComponentInitialize()
	AddElement(/datum/element/plague_ward)

/obj/item/clothing/mask/rogue/skullmask
	name = "skull mask"
	desc = "A mask in the shape of a skull, designed to terrify."
	icon_state = "skullmask"
	max_integrity = ARMOR_INT_MASK_BONE
	blocksound = PLATEHIT
	break_sound = 'sound/foley/breaksound.ogg'
	drop_sound = 'sound/foley/dropsound/gen_drop.ogg'
	resistance_flags = FIRE_PROOF
	armor = ARMOR_PADDED_BAD
	flags_inv = HIDEFACE|HIDESNOUT
	body_parts_covered = FACE
	block2add = FOV_BEHIND
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HIP
	experimental_onhip = TRUE
	smeltresult = /obj/item/natural/bone
	salvage_result = /obj/item/natural/bone
	salvage_amount = 1

/obj/item/clothing/mask/rogue/ragmask
	name = "rag mask"
	icon_state = "ragmask"
	flags_inv = HIDEFACE|HIDEFACIALHAIR|HIDESNOUT
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HIP
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	experimental_onhip = TRUE
	sewrepair = TRUE
	grid_width = 32
	grid_height = 32

/obj/item/clothing/mask/rogue/ragmask/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, 'sound/foley/equip/rummaging-03.ogg', null, (UPD_HEAD|UPD_MASK))	//Standard mask

/obj/item/clothing/mask/rogue/ragmask/red //predyed mask for NPCs
	color = CLOTHING_RED

/obj/item/clothing/mask/rogue/ragmask/black
	color = CLOTHING_BLACK

/obj/item/clothing/mask/rogue/silkmask
	name = "giltsilk mask"
	icon_state = "silkmask"
	flags_inv = HIDEFACE|HIDEFACIALHAIR
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HIP
	sewrepair = TRUE
	adjustable = CAN_CADJUST
	toggle_icon_state = FALSE
	salvage_result = /obj/item/natural/silk
	salvage_amount = 2
	grid_width = 32
	grid_height = 32

/obj/item/clothing/mask/rogue/silkmask/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, 'sound/foley/equip/rummaging-03.ogg', null, (UPD_HEAD|UPD_MASK))	//Standard mask

/obj/item/clothing/mask/rogue/duelmask
	name = "duelist's mask"
	desc = "A black cloth mask for those masked duelists, doesn't grant any protection, but covers your eyes, and your identity... somehow."
	icon_state = "duelmask"
	flags_inv = HIDEFACE
	body_parts_covered = EYES
	slot_flags = ITEM_SLOT_MASK
	color = COLOR_ALMOST_BLACK
	detail_tag = "_detail"
	detail_color = COLOR_SILVER
	sewrepair = TRUE
	grid_width = 32
	grid_height = 32

/obj/item/clothing/mask/rogue/courtphysician
	name = "head physician's mask"
	desc = "This one is made with actual bone! Don't ask whose."
	icon = 'icons/roguetown/clothing/special/courtphys.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/courtphys.dmi'
	icon_state = "docmask"
	item_state = "docmask"
	salvage_result = /obj/item/natural/bone

/obj/item/clothing/mask/rogue/courtphysician/ComponentInitialize()
	AddElement(/datum/element/plague_ward)

// Masks, Gemcarved.
	// I'd buy that for a dollar!
/obj/item/clothing/mask/rogue/facemask/carved
	name = "carved mask"
	icon_state = "ancientmask"
	desc = "You shouldn't be seeing this."
	max_integrity = ARMOR_INT_MASK_STONE
	blocksound = PLATEHIT
	break_sound = 'sound/foley/breaksound.ogg'
	drop_sound = 'sound/foley/dropsound/armor_drop.ogg'
	armor = ARMOR_PLATE
	flags_inv = HIDEFACE
	body_parts_covered = FACE
	block2add = FOV_BEHIND
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HIP
	max_integrity = ARMOR_INT_SIDE_CLOTH
	anvilrepair = /datum/skill/craft/armorsmithing //Maybe these shouldn't be repairable, someone else can do that if they want.
	clothing_flags = CANT_SLEEP_IN
	smeltresult = null
	salvage_result = null

/obj/item/clothing/mask/rogue/facemask/carved/jademask
	name = "jade mask"
	icon_state = "mask_jade"
	desc = "A jade mask that both conceals and protects the face. It mimics the guise of a jubilant shaman."

/obj/item/clothing/mask/rogue/facemask/carved/turqmask
	name = "cerulite mask"
	icon_state = "mask_turq"
	desc = "A cerulite mask that both conceals and protects the face. It mimics the guise of a ferocious lion."

/obj/item/clothing/mask/rogue/facemask/carved/rosemask
	name = "rosestone mask"
	icon_state = "mask_rose"
	desc = "A rosestone mask that both conceals and protects the face. It mimics the guise of a contemplative monk."

/obj/item/clothing/mask/rogue/facemask/carved/shellmask
	name = "shell mask"
	icon_state = "mask_shell"
	desc = "A shell mask that both conceals and protects the face. It mimics the guise of a stoic wanderer."

/obj/item/clothing/mask/rogue/facemask/carved/coralmask
	name = "heartstone mask"
	icon_state = "mask_coral"
	desc = "An heartstone mask that both conceals and protects the face. It mimics the guise of a laughing spirit."

/obj/item/clothing/mask/rogue/facemask/carved/ambermask
	name = "amber mask"
	icon_state = "mask_amber"
	desc = "A amber mask that both conceals and protects the face. It mimics the guise of a stalwart king."

/obj/item/clothing/mask/rogue/facemask/carved/onyxamask
	name = "onyxa mask"
	icon_state = "mask_onyxa"
	desc = "An onyxa mask that both conceals and protects the face. It mimics the guise of a bulbous alchemist."

/obj/item/clothing/mask/rogue/facemask/carved/opalmask
	name = "opal mask"
	icon_state = "mask_opal"
	desc = "An opal mask that both conceals and protects the face. It mimics the guise of a jubilant shaman."

/obj/item/clothing/mask/rogue/xylixmask
	name = "jester mask"
	item_state = "xylixmask"
	icon_state = "xylixmask"
	desc = "A ceramic mask, forever stuck with the joyful smile its patron god favors. While it will shatter easily from blows, its smug countenance shall taunt its foes."
	max_integrity = ARMOR_INT_MASK_STONE
	armor = null
	flags_inv = HIDEFACE|HIDESNOUT
	body_parts_covered = FACE
	block2add = FOV_DEFAULT
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HIP
	smeltresult = null
	anvilrepair = /datum/skill/craft/ceramics
	sellprice = 0

/obj/item/clothing/mask/rogue/xylixmask/weathered
	name = "weathered mask"
	item_state = "xylix_weathered"
	icon_state = "xylix_weathered"
	desc = "An ancient ceramic face. It looks weathered, the sort molded by Xylixian worshippers of many yils past. Even when cast aside, it feels like the hardened clay has never left your hands. As if it always finds a way back into your palms."
	max_integrity = 200 // No armor anyways

/obj/item/clothing/mask/rogue/xylixmask/ceramic
	name = "ceramic mask"
	item_state = "ceramicmask"
	icon_state = "ceramicmask"
	desc = "An ivory ceramic mask, plain and vacant. What is a joke with a smile missing? Ever so drought of what used to be painted with colors and joy."

/obj/item/clothing/mask/rogue/spectacles/iron
	name = "iron spectacles"
	desc = "Iron-framed spectacles built to weather rough treatment. They sit firm upon the face, no matter how heated the exchange."
	icon_state = "igoggles"
	max_integrity = 30
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE

/obj/item/clothing/mask/rogue/spectacles/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, 'sound/foley/equip/rummaging-03.ogg', null, (UPD_HEAD|UPD_MASK))	//Standard mask

/obj/item/clothing/mask/rogue/spectacles/bronze
	name = "bronze spectacles"
	desc = "Bronze frames holding thick glass lenses. Favored by those who would rather trust tempered metal than delicate craft."
	icon_state = "bgoggles"
	max_integrity = 30
	armor = ARMOR_PLATE_BSTEEL
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE

/obj/item/clothing/mask/rogue/spectacles/steel
	name = "steel spectacles"
	desc = "Steel spectacles wrought with a artificer's pragmatism. Clear sight is worth little if the frame shatters at the first strike."
	icon_state = "sgoggles"
	max_integrity = 40 // slightly more durable for the cqc nerds (stills 1 hit to break)
	armor = ARMOR_PLATE_BSTEEL
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE

/obj/item/clothing/mask/rogue/facemask/padded
	name = "padded mask" // PADDED MASKS, pretty much like the sack mask except is looking PRETTIER + has a state that's rolled down to show your identity.
	desc = "A padded cloth mask with a visor, it will prevent bad smells more than damage."
	icon_state = "gambesonmask"
	blocksound = SOFTHIT
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	max_integrity = ARMOR_INT_MASK_CLOTH
	armor = ARMOR_PADDED
	adjustable = CAN_CADJUST
	sewrepair = TRUE
	salvage_result = /obj/item/natural/fibers
	salvage_amount = 1
	smeltresult = /obj/item/natural/ash

/obj/item/clothing/mask/rogue/facemask/padded/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, 'sound/foley/equip/rummaging-03.ogg', null, (UPD_HEAD|UPD_MASK))	//Standard mask

/obj/item/clothing/mask/rogue/facemask/padded/shoddy
	name = "shoddy padded mask"
	max_integrity = 75

/obj/item/clothing/mask/rogue/facemask/leather
	name = "padded leather mask"
	desc = "A padded leather mask with a visor, it will prevent bad smells and some damage."
	icon_state = "leathermask"
	blocksound = SOFTHIT
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	max_integrity = ARMOR_INT_MASK_LEATHER //slightly more durable than the padded mask
	armor = ARMOR_LEATHER
	adjustable = CAN_CADJUST
	sewrepair = TRUE
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 1
	smeltresult = /obj/item/natural/ash

/obj/item/clothing/mask/rogue/facemask/leather/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, 'sound/foley/equip/rummaging-03.ogg', null, (UPD_HEAD|UPD_MASK))	//Standard mask

/obj/item/clothing/mask/rogue/facemask/maille
	name = "iron chainmaille mask"
	desc = "A padded chainmaille mask that will protect against some damage and can be rolled down to show your identity."
	icon_state = "imaillemask"
	blocksound = CHAINHIT
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	pickup_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	max_integrity = ARMOR_INT_MASK_IRON_MAILLE
	armor = ARMOR_MAILLE
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE

/obj/item/clothing/mask/rogue/facemask/maille/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, 'sound/foley/equip/chain_equip.ogg', null, (UPD_HEAD|UPD_MASK))	//Standard mask

/obj/item/clothing/mask/rogue/facemask/steel/maille
	name = "steel chainmaille mask"
	desc = "A padded chainmaille mask that will protect against some damage and can be rolled down to show your identity."
	icon_state = "smaillemask"
	blocksound = CHAINHIT
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	pickup_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	max_integrity = ARMOR_INT_MASK_STEEL_MAILLE //maille's get less defense but more durability than fullplate masks
	armor = ARMOR_MAILLE
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE

/obj/item/clothing/mask/rogue/facemask/steel/maille/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, 'sound/foley/equip/chain_equip.ogg', null, (UPD_HEAD|UPD_MASK))	//Standard mask

/obj/item/clothing/mask/rogue/facemask/steel/maille/fluted
	name = "steel fluted chainmaille mask"
	desc = "A padded chainmaille mask that will protect against some damage and can be rolled down to show your identity. The fluted design is meant to deflect blows and increase durability."
	icon_state = "sflutedmask"

/obj/item/clothing/mask/rogue/facemask/steel/maille/fluted/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, 'sound/foley/equip/chain_equip.ogg', null, (UPD_HEAD|UPD_MASK))	//Standard mask

/obj/item/clothing/mask/rogue/facemask/maille/fluted
	name = "iron fluted chainmaille mask"
	desc = "A padded chainmaille mask that will protect against some damage and can be rolled down to show your identity. The fluted design is meant to deflect blows and increase durability."
	icon_state = "iflutedmask"

/obj/item/clothing/mask/rogue/facemask/maille/fluted/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, 'sound/foley/equip/chain_equip.ogg', null, (UPD_HEAD|UPD_MASK))	//Standard mask

/obj/item/clothing/mask/rogue/facemask/steel/visor
	name = "helmetless visor"
	desc = "Fashion eschewing any practicality, or a knight's belonging so downtrodden the rest of their helmet was lost. Only seems to cover the eyes and nose, if barely."
	icon_state = "helmetless_visor"
	armor = ARMOR_PLATE
	flags_inv = HIDEFACE|HIDESNOUT
	body_parts_covered = EYES | NOSE
	block2add = FOV_DEFAULT
	max_integrity = ARMOR_INT_MASK_STEEL
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HIP|ITEM_SLOT_HEAD
	smeltresult = /obj/item/ingot/steel

/obj/item/clothing/mask/rogue/facemask/steel/visor/flimsy
	name = "flimsy helmetless visor"
	desc = "Hand-made by misplaced Ranesheni tailors that had never touched a real iron bar, this flimsy mask offers barely any protection, as it was made for fashion."
	armor = ARMOR_BRONZE
	max_integrity = ARMOR_INT_MASK_STONE
	smeltresult = null

/obj/item/clothing/mask/rogue/facemask/steel/visor/cleric
	name = "clerical helmetless visor"
	desc = "A thin visor of flimsy iron and a thin-silver coating with faint runic-wards and etchings into the material in strange runic wards and sigils, \
	while this flimsy mask offers barely any protection, the many Noccite cults of Psydonia aclaim the gaps make it easier for Noc's silvered light to enighten the mind."

/obj/item/clothing/mask/rogue/facemask/leather/lamplighter
	name = "lamplighter's mask"
	desc = "A leather mask meant to shield your face from claw and oil."
	icon = 'icons/roguetown/clothing/special/lamplighter.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/lamplighter.dmi'
	icon_state = "lampmask1"
	adjustable = CANT_CADJUST

/obj/item/clothing/mask/rogue/facemask/leather/lamplighter/beaked
	name = "lamplighter's beaked mask"
	desc = "A beaked leather mask meant to shield your face from claw and oil."
	icon = 'icons/roguetown/clothing/special/lamplighter.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/lamplighter.dmi'
	icon_state = "lampmask2"
	flags_inv = HIDEFACE|HIDESNOUT|HIDEHAIR|HIDEEARS

// Spectacles.
	// Includes anything that looks like glasses.
/obj/item/clothing/mask/rogue/spectacles
	name = "spectacles"
	icon_state = "glasses"
	break_sound = "glassbreak"
	attacked_sound = 'sound/combat/hits/onglass/glasshit.ogg'
	max_integrity = 20
	integrity_failure = 0.5
	resistance_flags = FIRE_PROOF
	body_parts_covered = EYES
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HEAD
	anvilrepair = /datum/skill/craft/armorsmithing
	grid_width = 32
	grid_height = 32
	/// Can these spectacles be attached to specific items? (Make this FALSE if it's something too unusual to do this with)
	var/attachable = TRUE

/obj/item/clothing/mask/rogue/spectacles/thin
	name = "thin-lensed spectacles"
	icon_state = "glassesa"

/obj/item/clothing/mask/rogue/spectacles/fancy
	name = "fancy spectacles"
	desc = "Delicate, thin-lensed spectacles of foreign make, their craft finer than most local wares."
	icon_state = "glassesb"
	max_integrity = 35

/obj/item/clothing/mask/rogue/spectacles/fancy/dark
	name = "fancy tinted spectacles"
	desc = "Delicate, thin-lensed spectacles of foreign make, their craft finer than most local wares. This variant has a darker tint to its lenses."
	icon_state = "glassesb_dark"

/obj/item/clothing/mask/rogue/faceveil
	name = "simple veil"
	desc = "A remarkably plain veil meant to conceal ones face... if you wore this, a gust of wind would be all it takes to reveal your identity."
	icon_state = "faceveil"
	flags_inv = HIDEFACE|HIDESNOUT
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	grid_width = 32
	grid_height = 32

/obj/item/clothing/mask/rogue/faceveil/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, 'sound/foley/equip/rummaging-03.ogg', null, (UPD_HEAD|UPD_MASK))	//Standard mask

/obj/item/clothing/mask/rogue/spectacles/golden
	name = "golden spectacles"
	icon_state = "goggles"
	max_integrity = 35 //this'll stop one or two good hits
	armor = ARMOR_PLATE_BSTEEL //however, it can stop some *very strong* piercing. Essentially, ablative armor
	adjustable = CAN_CADJUST
	var/active_item = FALSE

/obj/item/clothing/mask/rogue/spectacles/golden/equipped(mob/user, slot)
	..()
	if(active_item)
		return
	else if(slot == SLOT_WEAR_MASK || slot == SLOT_HEAD)
		if (user.get_skill_level(/datum/skill/craft/engineering) >= 2)
			ADD_TRAIT(user, TRAIT_ENGINEERING_GOGGLES, "[type]")
			user.mind.AddSpell(new /obj/effect/proc_holder/spell/invoked/engineeranalyze)
			to_chat(user, span_green("Time to get to work."))
			active_item = TRUE
			return
		else
			to_chat(user, span_notice("I can't make sense of the words and numbers before my eyes."))
			return
	else
		return

/obj/item/clothing/mask/rogue/spectacles/golden/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Wear these on your face or head to activate them.")
	. += span_info("With Apprentice Engineering or higher, they grant Analyze and engineering goggles, letting you inspect a structure's integrity and linked machinery details.")
	. += span_info("Removing them disables the effect.")

/obj/item/clothing/mask/rogue/spectacles/golden/dropped(mob/user, slot)
	..()
	if(active_item)
		active_item = FALSE
		REMOVE_TRAIT(user, TRAIT_ENGINEERING_GOGGLES, "[type]")
		user.mind.RemoveSpell(new /obj/effect/proc_holder/spell/invoked/engineeranalyze)
		to_chat(user, span_warning("Time to stop working."))

/obj/item/clothing/mask/rogue/spectacles/golden/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, 'sound/foley/equip/rummaging-03.ogg', null, (UPD_HEAD|UPD_MASK))	//Standard mask

/obj/item/clothing/mask/rogue/spectacles/monocle
	name = "silver monocle"
	icon_state = "monocle"
	max_integrity = 35
	attachable = FALSE // It's only one lens!

/obj/item/clothing/mask/rogue/spectacles/sglasses
	name = "smokey onyxa spectacles"
	desc = "Death has come to your little town, Sheriff. Now, you can either ignore it, or you can help me to stop it."
	icon_state = "sglasses"

/obj/item/clothing/mask/rogue/spectacles/Initialize(mapload)
	..()
	AddComponent(/datum/component/spill, null, 'sound/blank.ogg')

/obj/item/clothing/mask/rogue/spectacles/Crossed(mob/crosser)
	if(isliving(crosser) && !obj_broken)
		take_damage(11, BRUTE, "blunt", 1)
	..()

/obj/item/clothing/mask/rogue/equipped(mob/user, slot)
	..()
	user.update_fov_angles()
	restore_snout()

/obj/item/clothing/mask/rogue/dropped(mob/user)
	..()
	user.update_fov_angles()

/obj/item/clothing/mask/rogue/spectacles/duelist
	name = "iron duelist goggles" // Duelist Goggles = New invention that protects your eyes against critical hits +	doesn't hide your identity
	desc = "A rigid pair of protective goggles made for fencing bouts, shielding the eyes without concealing the face."
	icon_state = "iduelist"
	break_sound = "garrote_snap"
	blocksound = PLATEHIT
	max_integrity = 125 //more durability due to less covered areas in compairson to a mask
	armor = ARMOR_PLATE
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/natural/ash
	stack_fovs = TRUE
	attachable = FALSE

/obj/item/clothing/mask/rogue/spectacles/duelist/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, 'sound/foley/equip/rummaging-03.ogg', null, (UPD_HEAD|UPD_MASK))	//Standard mask

/obj/item/clothing/mask/rogue/spectacles/duelist/steel
	name = "steel duelist goggles"
	desc = "Steel duelist goggles forged for the most punishing exchanges. They guard the eyes while leaving pride and identity uncovered."
	icon_state = "sduelist"
	max_integrity = 150

/obj/item/clothing/mask/rogue/spectacles/duelist/bronze
	name = "bronze duelist goggles"
	desc = "Bronze duelist goggles offering modest protection without obscuring one's features. Every victory deserves a witness."
	icon_state = "bduelist"
	max_integrity = 125

/obj/item/clothing/mask/rogue/eyepatch
	name = "eyepatch"
	desc = "An eyepatch, fitted for the right eye."
	icon_state = "eyepatch"
	max_integrity = 20
	integrity_failure = 0.5
	block2add = FOV_RIGHT
	body_parts_covered = EYES
	sewrepair = TRUE
	grid_width = 32
	grid_height = 32

/obj/item/clothing/mask/rogue/eyepatch/left
	desc = "An eyepatch, fitted for the left eye."
	icon_state = "eyepatch_l"
	block2add = FOV_LEFT

/obj/item/clothing/mask/rogue/blindfold
	name = "blindfold"
	desc = "A strip of cloth tied around the eyes to block vision."
	icon_state = "blindfold"
	item_state = "blindfold"
	body_parts_covered = EYES
	sewrepair = TRUE
	tint = 3
	mob_overlay_icon = 'icons/mob/clothing/eyes.dmi'
	icon = 'icons/obj/clothing/glasses.dmi'
	grid_width = 32
	grid_height = 32

/obj/item/clothing/mask/rogue/blindfold/fake
	desc = "A strip of cloth tied around the eyes. It's too transparent to block vision."
	tint = 0

// Masks, Church.
	// Sanctity in anonymity.
/obj/item/clothing/head/roguetown/priestmask
	name = "solar visage"
	desc = "The sanctified helm of the most devoted. Thieves beware."
	color = null
	icon_state = "priesthead"
	item_state = "priesthead"
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR|HIDESNOUT
	resistance_flags = FIRE_PROOF // astratan
	dynamic_hair_suffix = ""
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/priestmask/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CHOSEN, "VISAGE")

/obj/item/clothing/head/roguetown/eoramask
	name = "eoran mask"
	desc = "A silver mask in the likeness of a rabbit. Usually worn by the faithful of Eora during their rituals, but it's not like anyone's going to stop you. Right?"
	color = null
	icon_state = "eoramask"
	item_state = "eoramask"
	flags_inv = HIDEFACE
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	dynamic_hair_suffix = ""
	resistance_flags = FIRE_PROOF // Made of metal
	salvage_result = /obj/item/natural/silk
	salvage_amount = 2
	worn_offsets = list("x" = 0, "y" = 1)

/obj/item/clothing/head/roguetown/eoramask/equipped(mob/living/carbon/human/user, slot) //Copying Eora bud pacifism
	. = ..()
	if(slot == SLOT_HEAD || slot == SLOT_WEAR_MASK)
		ADD_TRAIT(user, TRAIT_PACIFISM, "eoramask_[REF(src)]")

/obj/item/clothing/head/roguetown/eoramask/dropped(mob/living/carbon/human/user)
	..()
	REMOVE_TRAIT(user, TRAIT_PACIFISM, "eoramask_[REF(src)]")

/obj/item/clothing/head/roguetown/eoramask/MouseDrop(atom/over_object)
	if(iscarbon(usr))
		var/mob/living/carbon/C = usr
		if(src == C.head || src == C.wear_mask)
			return
	return ..()

/obj/item/clothing/head/roguetown/eoramask/attack_hand(mob/user)
	if(iscarbon(user))
		var/mob/living/carbon/C = user
		if(src == C.head || src == C.wear_mask)
			to_chat(user, "<span class='warning'>I need some time to remove the mask peacefully.</span>")
			if(do_after(user, 50))
				return ..()
			return
	return ..()

// Masks, Psydonic.
	// Talk about a 'death mask'.
/obj/item/clothing/mask/rogue/facemask/psydonmask
	name = "psydonic mask"
	desc = "A silver mask, forever locked in a rigor of uncontestable joy. The Order of Saint Xylix can't decide on whether it's meant to represent Psydon's 'mirthfulness,' 'theatricality,' or the unpredictable melding of both."
	icon_state = "psydonmask"
	item_state = "psydonmask"

/obj/item/clothing/mask/rogue/lordmask/naledi/lesser
	name = "naledian runed mask"
	desc = "Runes and wards, meant for daemons; the gold has somehow rusted in unnatural, impossible agony. The most prominent of these etchings is in the shape of the Naledian psycross. Lightly armored to protect the wearer's face."

/obj/item/clothing/mask/rogue/lordmask/naledi/lesser/inlaid_spectacles
	has_inlaid_spectacles = TRUE

/obj/item/clothing/mask/rogue/lordmask/naledi
	name = "war scholar's mask"
	item_state = "naledimask"
	icon_state = "naledimask"
	desc = "Runes and wards, meant for daemons; the gold has somehow rusted in unnatural, impossible agony. The most prominent of these etchings is in the shape of the Naledian psycross. Armored to protect the wearer's face."
	max_integrity = ARMOR_INT_MASK_IRON
	armor = ARMOR_PLATE
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HIP
	flags_inv = HIDEFACE|HIDESNOUT
	sellprice = 10
	/// If TRUE, this mask will function as spectacles... So long as it isn't broken.
	var/has_inlaid_spectacles = FALSE

/obj/item/clothing/mask/rogue/lordmask/naledi/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_NALEDI, "naledi_mask")

/obj/item/clothing/mask/rogue/lordmask/naledi/attackby(obj/item/I, mob/user, params)
	. = ..()
	if(!ishuman(user))
		return
	if(istype(I, /obj/item/clothing/mask/rogue/spectacles) && !has_inlaid_spectacles)
		var/mob/living/carbon/human/H = user
		var/obj/item/clothing/mask/rogue/spectacles/S = I
		if(!S.attachable)
			to_chat(user, span_notice("This eyewear is too esoteric to fit onto the mask."))
			return
		if(!ontable())
			to_chat(user, span_notice("I need to put the mask on a table first."))
		user.visible_message(span_notice("\The [user] starts fitting \the [S] into \the [src]."), span_notice("I begin to fit \the [S] into \the [src]. This is a delicate process..."))
		if(!do_after(user, 5 SECONDS, target = src))
			return
		playsound(src, 'sound/items/gems (2).ogg', 50)
		balloon_alert_to_viewers("*click!*")
		H.dropItemToGround(I, silent = TRUE)
		qdel(I)
		has_inlaid_spectacles = TRUE
		// Integrity loss for having easily breakable spectacles
		name = "bespectacled [name]"
		max_integrity *= 0.75
		obj_integrity = min(obj_integrity, max_integrity)

/obj/item/clothing/mask/rogue/lordmask/naledi/Initialize(mapload)
	. = ..()
	// If we have spectacles, we lose some integrity.
	if(has_inlaid_spectacles)
		max_integrity *= 0.75
		obj_integrity = max_integrity
		name = "bespectacled [name]"

/obj/item/clothing/mask/rogue/lordmask/naledi/examine(mob/user)
	. = ..()
	if(has_inlaid_spectacles)
		. += span_notice("It has a pair of spectacle lenses embedded into the eye sockets. The mask is a bit more fragile as a result.")

/obj/item/clothing/mask/rogue/lordmask/naledi/get_mechanics_examine()
	. = ..()
	if(!has_inlaid_spectacles)
		. += span_smallracialstatinfo("This mask can have a set of spectacles embedded into it, for Naledians with poor eyesight, at the cost of some of its durability. Place the mask on a table and use a pair of spectacles to set them in. Spectacles that have been summoned via magicks or those that are generally too unusual cannot be inlaid.")

/obj/item/clothing/mask/rogue/lordmask/naledi/inlaid_spectacles
	has_inlaid_spectacles = TRUE

/obj/item/clothing/mask/rogue/lordmask/naledi/sojourner
	name = "sojourner's mask"
	item_state = "naledimask"
	icon_state = "naledimask"
	desc = "A golden mask, gnarled by the sustained agonies of djinnic corruption; yet as long as its Naledian hexes endure, so too will its wearer. Hand-fitted shingles flank the sides to repel incoming strikes. </br>'... Clad with the stereotype of abruptly disappearing without any forewarning, the typical Sojourner is in constant pursuit of diversifying their erudition. One might arrive to learn the local witch's recipe of sanctifying atropa extract and spend yils in the community trying to master it, while another might work alongside the region's Orthodoxic chapter to slay a lycker lord in exchange for his archive, only to vanish the very next day...'"
	max_integrity = ARMOR_INT_MASK_IRON + 50
	armor = ARMOR_PLATE
	flags_inv = HIDEFACE|HIDESNOUT
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HIP
	sellprice = 0

/obj/item/clothing/mask/rogue/lordmask/naledi/sojourner/inlaid_spectacles
	has_inlaid_spectacles = TRUE

/obj/item/clothing/mask/rogue/facemask/steel/confessor
	name = "strange mask"
	desc = "It is said that the original version of this mask was used for obscure rituals prior to the fall of the Empire of the Holy Celestia, and now it has been repurposed as a veil for the cunning hand of the Otavan Orthodoxy.<br> <br>Others say it is a piece of heresy, a necessary evil, capable of keeping its user safe from left-handed magicks. You can taste copper whenever you draw breath."
	icon_state = "confessormask"
	max_integrity = ARMOR_INT_MASK_STEEL
	equip_sound = 'sound/items/confessormaskon.ogg'
	smeltresult = /obj/item/ingot/steel
	var/worn = FALSE
	slot_flags = ITEM_SLOT_MASK
	stack_fovs = FALSE

/obj/item/clothing/mask/rogue/facemask/steel/confessor/equipped(mob/living/carbon/human/user, slot)
	. = ..()
	if(user.wear_mask == src)
		worn = TRUE

/obj/item/clothing/mask/rogue/facemask/steel/confessor/ComponentInitialize()
	AddElement(/datum/element/plague_ward)

/obj/item/clothing/mask/rogue/facemask/steel/confessor/dropped(mob/user)
	. = ..()
	if(worn)
		playsound(user, 'sound/items/confessormaskoff.ogg', 80)
		worn = FALSE

/obj/item/clothing/mask/rogue/facemask/steel/confessor/attackby(obj/item/I, mob/user, params)
	. = ..()
	if(istype(I, /obj/item/clothing/mask/rogue/spectacles/inq))
		user.visible_message(span_warning("[user] starts to insert [I]'s lenses into [src]."))
		if(do_after(user, 4 SECONDS))
			var/obj/item/clothing/mask/rogue/facemask/steel/confessor/lensed/P = new /obj/item/clothing/mask/rogue/facemask/steel/confessor/lensed(get_turf(src.loc))
			if(user.is_holding(src))
				user.dropItemToGround(src)
				user.put_in_hands(P)
			P.obj_integrity = src.obj_integrity
			qdel(src)
			qdel(I)
		else
			user.visible_message(span_warning("[user] stops inserting the lenses into [src]."))
		return

/obj/item/clothing/mask/rogue/facemask/steel/confessor/lensed
	name = "stranger mask"
	desc = "It is said that the original version of this mask was used for obscure rituals prior to the fall of the Empire of the Holy Celestia, and now it has been repurposed as a veil for the cunning hand of the Otavan Orthodoxy.<br> <br>Others say it is a piece of heresy, a necessary evil, capable of keeping its user safe from left-handed magicks. You can taste copper whenever you draw breath."
	icon_state = "confessormask_lens"
	var/lensmoved = TRUE

/obj/item/clothing/mask/rogue/facemask/steel/confessor/lensed/equipped(mob/user, slot)
	..()
	if(slot == SLOT_WEAR_MASK || slot == SLOT_HEAD)
		if(!lensmoved)
			ADD_TRAIT(user, TRAIT_NOCSHADES, "redlens")
			return

/obj/item/clothing/mask/rogue/facemask/steel/confessor/lensed/attack_right(mob/user, slot)
	if(!lensmoved)
		playsound(user, 'sound/items/inqglassesoff.ogg', 80)
		to_chat(user, span_info("You discreetly slide the inner lenses out of the way."))
		REMOVE_TRAIT(user, TRAIT_NOCSHADES, "redlens")
		lensmoved = TRUE
		return
	playsound(user, 'sound/items/inqglasseson.ogg', 80)
	to_chat(user, span_info("You discreetly slide the inner lenses back into place."))
	ADD_TRAIT(user, TRAIT_NOCSHADES, "redlens")
	lensmoved = FALSE

/obj/item/clothing/mask/rogue/facemask/steel/confessor/lensed/dropped(mob/user, slot)
	..()
	if(slot != SLOT_WEAR_MASK || slot == SLOT_HEAD)
		if(!lensmoved)
			REMOVE_TRAIT(user, TRAIT_NOCSHADES, "redlens")
			return

/obj/item/clothing/mask/rogue/facemask/steel/confessor/pyro
	name = "insulated breath-mask"
	desc = "A product of strange artifice, painstakingly replicated from ancient design. Protects the wearer from noxious fumes and shrapnel to the eyes. You can taste soot whenever you draw breath."
	icon_state = "pyromask"
	max_integrity = ARMOR_INT_MASK_IRON
	resistance_flags = FIRE_PROOF | UNACIDABLE | ACID_PROOF
	armor = ARMOR_INSULATED_LEATHER
	smeltresult = /obj/item/ingot/bronze
	block2add = FOV_DEFAULT //similar to the malpractitioner's mask, you get full vision for the sake of drip. You do not, however, gain the full integrity of the confessor's mask

/obj/item/clothing/mask/rogue/facemask/steel/confessor/pyro/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/clothing/mask/rogue/spectacles/inq))
		to_chat(user, span_info("These lenses won't fit in this mask."))
		return
	return ..()

/obj/item/clothing/mask/rogue/spectacles/inq
	name = "otavan nocshade lens-pair"
	icon_state = "bglasses"
	desc = "Made to both ENDURE and incite debate within those few Noc-Sainted within Otava. Noc-lit walks, yae or nae? The lenses look like they can be brushed aside with a carefully guided right-pointer finger led motion."
	max_integrity = 300
	var/lensmoved = FALSE
	attachable = FALSE

/obj/item/clothing/mask/rogue/spectacles/inq/equipped(mob/user, slot)
	..()
	if(slot == SLOT_WEAR_MASK || slot == SLOT_HEAD)
		if(!lensmoved)
			ADD_TRAIT(user, TRAIT_NOCSHADES, "redlens")
			return

/obj/item/clothing/mask/rogue/spectacles/inq/update_icon(mob/user, slot)
	cut_overlays()
	..()
	if(slot == SLOT_WEAR_MASK || slot == SLOT_HEAD)
		var/mutable_appearance/redlenses = mutable_appearance(mob_overlay_icon, "bglasses_glow")
		redlenses.layer = 19
		redlenses.plane = 20
		user.add_overlay(redlenses)

/obj/item/clothing/mask/rogue/spectacles/inq/attack_right(mob/user, slot)
	..()
	if(!lensmoved)
		playsound(user, 'sound/items/inqglassesoff.ogg', 80)
		to_chat(user, span_info("You discreetly slide the inner lenses out of the way."))
		REMOVE_TRAIT(user, TRAIT_NOCSHADES, "redlens")
		lensmoved = TRUE
		return
	playsound(user, 'sound/items/inqglasseson.ogg', 80)
	to_chat(user, span_info("You discreetly slide the inner lenses back into place."))
	ADD_TRAIT(user, TRAIT_NOCSHADES, "redlens")
	lensmoved = FALSE

/obj/item/clothing/mask/rogue/spectacles/inq/dropped(mob/user, slot)
	..()
	if(slot != SLOT_WEAR_MASK || slot == SLOT_HEAD)
		if(!lensmoved)
			REMOVE_TRAIT(user, TRAIT_NOCSHADES, "redlens")
			return
		lensmoved = FALSE

/obj/item/clothing/mask/rogue/sack/psy
	name = "psydonic sack mask"
	desc = "An ordinary brown sack. This one has eyeholes cut into it, bearing a crude chalk drawing of Psydon's cross upon its visage. Unsettling for most."
	icon_state = "sackmask_psy"

// Masks, Ascendant.
	// Relatively niche, but it's still good to flag 'em when possible.
/obj/item/clothing/mask/rogue/facemask/steel/graggar
	name = "vicious jawmask"
	desc = "Shattered jaws, chipped teeth, sunken metal - fit for a skull of the same. It snarls in mimicry of the Sinistar's visage."
	icon_state = "graggarplatemask_heavy"
	block2add = null
	body_parts_covered = MOUTH|NOSE
	flags_inv = HIDEFACE|HIDESNOUT
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/mask/rogue/facemask/steel/graggar/ComponentInitialize()
	AddComponent(/datum/component/cursed_item, TRAIT_HORDE, "ARMOR", "RENDERED ASUNDER")

/obj/item/clothing/mask/rogue/facemask/steel/graggar/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_GRAGGAR_ARMOR))

// Unique Masks.
	// Pretty much anything else that doesn't fit in the preceding categories (or just hasn't been sorted yet. No shame there.)
/obj/item/clothing/mask/rogue/sack
	name = "sack mask"
	desc = "A brown sack with eyeholes cut into it."
	icon_state = "sackmask"
	blocksound = SOFTHIT
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	max_integrity = ARMOR_INT_MASK_CLOTH
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	flags_inv = HIDEFACE|HIDESNOUT|HIDEHAIR|HIDEEARS
	body_parts_covered = FACE|HEAD
	block2add = FOV_BEHIND
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HIP
	armor = ARMOR_PADDED
	sewrepair = TRUE
