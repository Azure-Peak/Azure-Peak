// Armor, Heavy.
	// For the knightly sorts. Knaves, beware!
	// Heaviest AC rating means that only a select amount of roles can properly fight with this stuff on.

// Heavy Armor, Cuirasses.
	// Technically not 'heavy' via AC, but it's good enough to fit here. Go further down for the real deal.
/obj/item/clothing/suit/roguetown/armor/plate/cuirass
	name = "steel cuirass"
	desc = "A steel cuirass. It bears all the hallmarks of sixteenth-century nobility: angularity, polish, and - above all else - class."
	slot_flags = ITEM_SLOT_ARMOR
	body_parts_covered = COVERAGE_VEST
	icon_state = "cuirass"
	item_state = "cuirass"
	armor = ARMOR_PLATE
	allowed_race = CLOTHED_RACES_TYPES
	nodismemsleeves = TRUE
	blocking_behavior = null
	max_integrity = ARMOR_INT_CHEST_MEDIUM_STEEL
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/steel
	armor_class = ARMOR_CLASS_MEDIUM
	smelt_bar_num = 1

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/ComponentInitialize()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_PLATE_STEP, 12)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FREEBLADEDEXTERITY)

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer
	name = "fencer's cuirass"
	desc = "An expertly smithed form-fitting steel cuirass that is much lighter and agile, but breaks with much more ease. It's \
	thinner, but backed with silk and leather."
	armor = ARMOR_PLATE		// Experimental.
	armor_class = ARMOR_CLASS_LIGHT
	max_integrity = ARMOR_INT_CHEST_LIGHT_STEEL
	smelt_bar_num = 1
	icon_state = "fencercuirass"
	item_state = "fencercuirass"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/ComponentInitialize()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_PLATE_STEP, 12)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/legacy
	name = "valorian fencer's cuirass"
	desc = "A steel cuirass. Do you still remember the first time you tasted blood; that sanguine succor, dribbling from a busted lip?"
	icon_state = "legacycuirass"
	item_state = "legacycuirass"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted
	name = "fluted cuirass"
	icon_state = "ornatecuirass"
	desc = "An ornate steel cuirass, fitted with tassets for additional coverage. The intricate fluting not only attracts the \
	maidens, but also strengthens the steel's resistance against repeated impacts."
	body_parts_covered = CHEST | VITALS | LEGS
	max_integrity = ARMOR_INT_CHEST_MEDIUM_STEEL

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron
	name = "iron breastplate"
	desc = "An iron cuirass. While most would sneer at the idea of wearing 'lesser alloys', many-a-levyman can attest to its robustness."
	icon_state = "ibreastplate"
	boobed = FALSE	//the armor just looks better with this, makes sense and is 8 sprites less
	max_integrity = ARMOR_INT_CHEST_MEDIUM_IRON
	smeltresult = /obj/item/ingot/iron
	smelt_bar_num = 2

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/aalloy
	name = "decrepit cuirass"
	desc = "Rotted metal, pounded into a breastplate. It feels more like a corset than a cuirass; there's barely enough width \
	to let those aching lungs breathe."
	icon_state = "ancientcuirass"
	max_integrity = ARMOR_INT_CHEST_MEDIUM_DECREPIT
	color = "#bb9696"
	chunkcolor = "#532e25"
	material_category = ARMOR_MAT_PLATE
	smeltresult = /obj/item/ingot/aaslag
	anvilrepair = null

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/paalloy
	name = "ancient cuirass"
	desc = "Polished gilbranze, curved into a breastplate. It is not for the heart that beats no more, but for the spirit that \
	flows through luxless marrow; one of Her many gifts."
	icon_state = "ancientcuirass"
	smeltresult = /obj/item/ingot/aaslag

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/copper
	name = "copper heartplate"
	desc = "Shingled copper disks, strapped together to ward the heart from harm. As discovered by its antiquital wearers, it is \
	deceptively protective; yet, its straps can only sustain so much stress before snapping.."
	icon_state = "copperchest"
	max_integrity = ARMOR_INT_CHEST_MEDIUM_DECREPIT
	armor = ARMOR_BRONZE
	smeltresult = /obj/item/ingot/copper
	body_parts_covered = CHEST
	armor_class = ARMOR_CLASS_LIGHT
	smelt_bar_num = 1

/obj/item/clothing/suit/roguetown/armor/plate/bronze
	name = "bronze cuirass"
	desc = "A chiseled breastplate of bronze, further padded with hide to comfort its championing bod. The plates have been carefully \
	forged to mimic the statuesque physiques of Psydonia's ancient heroes. Wearing it bolsters you with determination."
	body_parts_covered = CHEST | VITALS | LEGS
	icon_state = "bronzecuirass"
	armor = ARMOR_BRONZE
	smeltresult = /obj/item/ingot/bronze
	max_integrity = ARMOR_INT_CHEST_MEDIUM_BRONZE
	armor_class = ARMOR_CLASS_MEDIUM
	boobed = FALSE
	smelt_bar_num = 2

/obj/item/clothing/suit/roguetown/armor/plate/bronze/light
	name = "bronze cardiophylax"
	desc = "A thick bronze plate, meticulously sculpted to fit its wearer's physique and guard their heart from all that'd seek to \
	strike it. Unfortunately, it does little to riposte more emotional blows."
	icon_state = "bronzeprotector"
	item_state = "bronzeprotector"
	body_parts_covered = CHEST | VITALS
	max_integrity = ARMOR_INT_CHEST_MEDIUM_BRONZE //250 INT, or a little above Iron - and +100 INT over the Copper variant.
	armor_class = ARMOR_CLASS_LIGHT
	armor = ARMOR_BRONZE

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/decorated
	name = "decorated chestplate"
	desc = "An ornate steel chestplate, decorated with golden fluting. For when you need to bring a little bit of regal style to that upcoming duel with your lyfe's greatest adversary."
	icon_state = "gildedchestplate"
	smeltresult = /obj/item/ingot/gold
	smelt_bar_num = 1
	color = null
	detail_color = CLOTHING_WHITE
	detail_tag = "_detail"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/decorated/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/decorated/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/decorated
	name = "decorated cuirass"
	desc = "An ornate steel cuirass, decorated with golden fluting. For when you need to ensure that you look dapper, during your mustering for the latest crusade into some gods-forsaken land."
	icon_state = "gildedcuirass"
	smeltresult = /obj/item/ingot/gold
	smelt_bar_num = 1
	color = null
	detail_color = CLOTHING_WHITE
	detail_tag = "_detail"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/decorated/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/decorated/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/gold
	name = "golden cuirass"
	icon_state = "goldcuirass"
	desc = "A resplendent cuirass of pure gold, fitted with tassets for additional coverage. It is dressed atop a besilked arming \
	jacket to ensure the absolute comfort of its wearer, and the holy sigil has been meticulously formed from its slanted plates."
	armor = ARMOR_INDESTRUCTIBLE //Renders its wearer completely invulnerable to damage. The caveat is, however..
	max_integrity = ARMOR_INT_SIDE_GOLD // ..is that it's extraordinarily fragile, especially against blunt damage.
	armor_class = ARMOR_CLASS_HEAVY
	anvilrepair = null
	smeltresult = /obj/item/ingot/gold
	smelt_bar_num = 1
	grid_height = 96
	grid_width = 96
	unenchantable = TRUE

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/gold/heroic
	name = "golden heroic cuirass"
	icon_state = "heroiccuirass"
	desc = "A resplendent cuirass of pure gold, fitted with tassets for additional coverage. It has been meticulously waxed-and-assembled \
	from dozens of smaller golden plates, in order to replicate the statuesque physique of Psydonia's legendary heroes."
	unenchantable = TRUE

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/gold/king
	name = "golden heroic cuirass"
	max_integrity = ARMOR_INT_SIDE_GOLDPLUS // Doubled integrity.
	sellprice = 400
	unenchantable = TRUE

// Heavy Armor, Halfplate.
	// It needs no introduction.
/obj/item/clothing/suit/roguetown/armor/plate
	name = "steel half-plate"
	desc = "A padded steel cuirass, adorned with segmented pauldrons. Its prevalence amongst the pious is indisputable - deceptively \
	light, sturdy, and accomadating to a Cleric's miracle-casting gestures."
	body_parts_covered = COVERAGE_TORSO
	icon_state = "halfplate"
	item_state = "halfplate"
	slot_flags = ITEM_SLOT_ARMOR
	armor = ARMOR_PLATE
	nodismemsleeves = TRUE
	max_integrity = ARMOR_INT_CHEST_PLATE_STEEL
	allowed_sex = list(MALE, FEMALE)
	drop_sound = 'sound/foley/dropsound/armor_drop.ogg'
	pickup_sound = 'sound/foley/equip/equip_armor_plate.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_plate.ogg'
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/steel
	equip_delay_self = 4 SECONDS
	unequip_delay_self = 4 SECONDS
	armor_class = ARMOR_CLASS_HEAVY
	smelt_bar_num = 3
	chunkcolor = "#a9c1ca"
	material_category = ARMOR_MAT_PLATE

/obj/item/clothing/suit/roguetown/armor/plate/ComponentInitialize()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_PLATE_STEP, 12)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FREEBLADEDEXTERITY)

/obj/item/clothing/suit/roguetown/armor/plate/fluted
	name = "fluted half-plate"
	desc = "An ornate steel cuirass, fitted with tassets and pauldrons for additional coverage. This lightweight deviation of 'plate \
	armor' is favored by cuirassiers all across Psydonia, alongside fledging barons who've - up until now - waged their fiercest \
	battles upon a chamberpot."
	icon_state = "ornatehalfplate"
	equip_delay_self = 6 SECONDS
	unequip_delay_self = 6 SECONDS
	max_integrity = ARMOR_INT_CHEST_PLATE_STEEL
	body_parts_covered = CHEST | VITALS | LEGS // Less durability than proper plate, more expensive to manufacture, and accurate to the sprite.

/obj/item/clothing/suit/roguetown/armor/plate/otavan
	name = "otavan half-plate"
	desc = "A gilded steel cuirass, flanked with curved pauldrons and veiled in expensive silks. Like most articles of Otavan \
	armorsmithery, it is both remarkably opulent and protective."
	armor = ARMOR_PLATE
	body_parts_covered = COVERAGE_TORSO
	icon_state = "corsethalfplate"
	item_state = "corsethalfplate"
	adjustable = CAN_CADJUST
	allowed_race = NON_DWARVEN_RACE_TYPES
	detail_tag = "_detail"
	color = "#FFFFFF"
	detail_color = "#5058c1"
	armor_class = ARMOR_CLASS_HEAVY
	var/swapped_color // holder for corset colour when the corset is toggled off.

/obj/item/clothing/suit/roguetown/armor/plate/otavan/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/plate/otavan/AdjustClothes(mob/user)
	if(loc == user)
		playsound(user, "sound/foley/dropsound/cloth_drop.ogg", 100, TRUE, -1)
		if(adjustable == CAN_CADJUST)
			adjustable = CADJUSTED
			icon_state = "fancyhalfplate"
			body_parts_covered = CHEST|GROIN|VITALS
			flags_cover = null
			emote_environment = 0
			swapped_color = detail_color
			detail_color = "#ffffff"
			update_icon()
			if(ishuman(user))
				var/mob/living/carbon/H = user
				H.update_inv_armor()
			block2add = null
		else if(adjustable == CADJUSTED)
			ResetAdjust(user)
			detail_color = swapped_color
			emote_environment = 3
			update_icon()
			if(user)
				if(ishuman(user))
					var/mob/living/carbon/H = user
					H.update_inv_armor()

/obj/item/clothing/suit/roguetown/armor/plate/iron
	name = "iron half-plate"
	desc = "A padded iron cuirass, bottomed with segmented tassets. It is inexpensive yet robust; a desirable combination, which \
	has long-since led to its proliferation amongst most of Psydonia's standing garrisons."
	body_parts_covered = CHEST | VITALS | LEGS //Reflects the sprite, which lacks pauldrons.
	icon_state = "ihalfplate"
	item_state = "ihalfplate"
	boobed = FALSE	//the armor just looks better with this, makes sense and is 8 sprites less
	max_integrity = ARMOR_INT_CHEST_PLATE_IRON
	smeltresult = /obj/item/ingot/iron

/obj/item/clothing/suit/roguetown/armor/plate/iron/banded
	name = "banded iron armor"
	desc = "An iron chestplate, pauldrons and tassets worn over a fur vest and padded with heavy leathers. It's primarily worn in \
	the cold north, where armor has to sometimes be cobbled together due to logistical shortages. It leaves the stomach exposed for \
	maneuverability."
	max_integrity = ARMOR_INT_CHEST_PLATE_IRON + 25
	icon_state = "ibandedarmor"
	item_state = "ibandedarmor"
	armor_class = ARMOR_CLASS_HEAVY
	body_parts_covered = CHEST | ARMS | LEGS | GROIN
	smelt_bar_num = 1
	drop_sound = 'sound/foley/dropsound/scrap_drop.ogg'
	pickup_sound = 'sound/foley/equip/scrap_equip.ogg'
	equip_sound = 'sound/foley/equip/scrap_equip.ogg'

/obj/item/clothing/suit/roguetown/armor/plate/aalloy
	name = "decrepit half-plate"
	desc = "Rotted metal layers, wrought into plate armor. Once, the hauberk of a rising champion; now, nothing more than a fool's tomb."
	icon_state = "ancientplate"
	item_state = "ancientplate"
	max_integrity = ARMOR_INT_CHEST_PLATE_DECREPIT
	color = "#bb9696"
	chunkcolor = "#532e25"
	material_category = ARMOR_MAT_PLATE
	smeltresult = /obj/item/ingot/aaslag
	anvilrepair = null

/obj/item/clothing/suit/roguetown/armor/plate/paalloy
	name = "ancient half-plate"
	desc = "Polished gilbranze layers, artificed into plate armor. Let none impede the march of progress, and let Her champions bring \
	the unenlightened masses to kneel."
	icon_state = "ancientplate"
	item_state = "ancientplate"
	smeltresult = /obj/item/ingot/aaslag

/obj/item/clothing/suit/roguetown/armor/plate/fluted/shadowplate
	name = "scourge breastplate"
	desc = "More form over function, this armor is fit for demonstration of might rather than open combat. The aged gilding slowly tarnishes away."
	icon_state = "shadowplate"
	item_state = "shadowplate"
	armor_class = ARMOR_CLASS_MEDIUM
	allowed_race = NON_DWARVEN_RACE_TYPES
	smeltresult = /obj/item/ingot/drow
	smelt_bar_num = 2

/obj/item/clothing/suit/roguetown/armor/plate/fluted/decorated
	name = "decorated half-plate"
	icon_state = "gildedhalfplate"
	smeltresult = /obj/item/ingot/gold
	desc = "An ornate set of steel armor, decorated with golden fluting. For when you need to remind those of lesser stations about whose authority reigns supreme, in lieu of a King's command."
	smelt_bar_num = 1
	color = null
	detail_color = CLOTHING_WHITE
	detail_tag = "_detail"

/obj/item/clothing/suit/roguetown/armor/plate/fluted/decorated/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/plate/fluted/decorated/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

// Heavy Armor, Fullplate
	// A knight's best friend.
/obj/item/clothing/suit/roguetown/armor/plate/full
	name = "plate armor"
	desc = "A pristine set of steel plate armor, fitted with tassets and bracers for additional coverage. To the Knights \
	of Psydonia, these sets are a symbolic manifestation of their oath; to serve thine kingdom without hesitation, and to \
	rebuke all the villains who'd dare to defile it."
	icon_state = "plate"
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	equip_delay_self = 12 SECONDS
	unequip_delay_self = 12 SECONDS
	equip_delay_other = 3 SECONDS
	strip_delay = STRIP_DELAY_ARMOR
	armor_class = ARMOR_CLASS_HEAVY
	smelt_bar_num = 4

/obj/item/clothing/suit/roguetown/armor/plate/full/fluted
	name = "fluted plate armor"
	desc = "A suit of ornate plate armor, noble in both presentation and protection. Such resplendent maille is \
	traditionally reserved for the higher echelons of nobility; seasoned knights, venerated kings, and pot-bellied \
	councilmen that wish to flaunt their opulence towards the unwashed masses."
	icon_state = "ornateplate"
	max_integrity = ARMOR_INT_CHEST_PLATE_STEEL

/obj/item/clothing/suit/roguetown/armor/plate/full/iron
	name = "iron plate armor"
	icon_state = "ironplate"
	desc = "A 'munition'-grade set of iron plate armor, fitted with pauldrons and tassets for additional coverage. Most \
	of these sets, produced within the last century, can trace their origins to an edict from Hammerhold's former King: one \
	which demanded a munitions run, but forgot to specify its tailoring towards the dwarven physique."
	smeltresult = /obj/item/ingot/iron
	max_integrity = ARMOR_INT_CHEST_PLATE_IRON

/obj/item/clothing/suit/roguetown/armor/heartfelt
	name = "coat of armor"
	desc = "A lordly coat of armor."
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	slot_flags = ITEM_SLOT_ARMOR
	icon_state = "heartfelt"
	item_state = "heartfelt"
	armor = ARMOR_PLATE
	allowed_sex = list(MALE, FEMALE)
	nodismemsleeves = TRUE
	blocking_behavior = null
	max_integrity = ARMOR_INT_CHEST_PLATE_STEEL
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/steel
	armor_class = ARMOR_CLASS_HEAVY
	smelt_bar_num = 4

/obj/item/clothing/suit/roguetown/armor/heartfelt/hand
	name = "coat of armor"
	desc = "A lordly coat of armor."
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	slot_flags = ITEM_SLOT_ARMOR
	icon_state = "heartfelt_hand"
	item_state = "heartfelt_hand"

/obj/item/clothing/suit/roguetown/armor/plate/full/bronze
	name = "bronze panoplic armor"
	desc = "What can only be described as an 'armored robe'; thick bronze plates, layered atop one-another and interlinked with strappings \
	to form an assembly of segmented plate armor. While overwhelmingly heavy and cumbersome, it is certain to weather any storm poised its way. \
	</br>Scholars oft-describe this suit as a 'panoply', purpose-made for the physiques of Psydonia's earliest Aasimari."
	icon_state = "bronzeplate"
	item_state = "bronzeplate"
	armor = ARMOR_BRONZE
	max_integrity = ARMOR_INT_CHEST_PLATE_BRONZE + 100
	armor_class = ARMOR_CLASS_HEAVY
	smeltresult = /obj/item/ingot/bronze
	smelt_bar_num = 3
	var/bronzeplatecumbersome = FALSE

/obj/item/clothing/suit/roguetown/armor/plate/full/bronze/equipped(mob/living/carbon/human/user, slot)
	. = ..()
	if(slot == SLOT_ARMOR)
		to_chat(user, span_suicide("The panoply clatters into place, and I feel my shoulders slouch beneath its weight - yet even now, I feel sturdier than ever before.."))
		user.change_stat(STATKEY_CON, 1)
		user.change_stat(STATKEY_SPD, -1)
		bronzeplatecumbersome = TRUE
	return

/obj/item/clothing/suit/roguetown/armor/plate/full/bronze/dropped(mob/living/carbon/human/user)
	. = ..()
	if(bronzeplatecumbersome == TRUE)
		to_chat(user, span_hypnophrase("..and with a sigh of relief, the panoply's weight no longer burdens my shoulders."))
		user.change_stat(STATKEY_CON, -1)
		user.change_stat(STATKEY_SPD, 1)
		bronzeplatecumbersome = FALSE
	return

/obj/item/clothing/suit/roguetown/armor/plate/full/bronze/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Even with the necessary training, this suit of armor is difficult to maneuver in. Wearing the armor will slightly fortify your Constitution, at the cost of further reducing your Speed.")

/obj/item/clothing/suit/roguetown/armor/plate/full/bronze/alt
	name = "bronze panoplic assembly"
	icon_state = "bronzeplatealt"
	item_state = "bronzeplatealt"
	body_parts_covered = CHEST | VITALS | LEGS
	max_integrity = ARMOR_INT_CHEST_PLATE_BRONZE //Halfplate analogue. Still heavy as hell.

/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/decorated
	name = "decorated plate armor"
	icon_state = "gildedplate"
	smeltresult = /obj/item/ingot/gold
	desc = "An ornate set of steel plate armor, decorated with golden fluting. For when you need to do something with all of that precious, precious wealth gathering dust in a fief's ducal treasury."
	smelt_bar_num = 1
	color = null
	detail_color = CLOTHING_WHITE
	detail_tag = "_detail"

/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/decorated/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/decorated/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

// Heavy Armor, Scalemail.
	// Something a little different, for change.
/obj/item/clothing/suit/roguetown/armor/plate/scale
	name = "scalemail"
	desc = "Alloyed scales interwoven intricately to form flexible protection!"
	body_parts_covered = COVERAGE_ALL_BUT_ARMFEET
	slot_flags = ITEM_SLOT_ARMOR
	allowed_sex = list(MALE, FEMALE)
	icon_state = "lamellar"
	max_integrity = ARMOR_INT_CHEST_MEDIUM_STEEL
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/steel
	equip_delay_self = 4 SECONDS
	armor_class = ARMOR_CLASS_MEDIUM
	smelt_bar_num = 2

/obj/item/clothing/suit/roguetown/armor/plate/scale/iron
	name = "lamellar"
	desc = "A coat of small iron plates, segmented together in a manner not unlike chainmail. This curious combination \
	provides the best of both worlds; protection on par with more rigid sets of plate armor, but without all the weight."
	icon_state = "ilamellar"
	max_integrity = ARMOR_INT_CHEST_MEDIUM_IRON
	smeltresult = /obj/item/ingot/iron
	armor_class = ARMOR_CLASS_MEDIUM

/obj/item/clothing/suit/roguetown/armor/plate/scale/bronze
	name = "bronze lamellar"
	desc = "A coat of small bronze plates, segmented together in a manner not unlike chainmail. Divorced from the \
	romanticized images of bare-chested legionnaires banishing nightmares from a pre-Syonic world, but venerable nevertheless."
	icon_state = "blamellar"
	max_integrity = ARMOR_INT_CHEST_MEDIUM_BRONZE
	smeltresult = /obj/item/ingot/bronze
	armor_class = ARMOR_CLASS_MEDIUM
	armor = ARMOR_BRONZE

/obj/item/clothing/suit/roguetown/armor/plate/scale/copper
	name = "copper lamellar"
	desc = "A coat of small copper plates, segmented together in a manner not unlike chainmail. Rarely seen since the dawn of civilization, copper \
	garbs like these were the undersung heroes of humenity's earliest daes; a story of vintage proportions, still fresh in the minds of only a few blessed Aasimarites."
	icon_state = "clamellar"
	max_integrity = ARMOR_INT_CHEST_MEDIUM_SCALE
	smeltresult = /obj/item/ingot/copper
	armor_class = ARMOR_CLASS_MEDIUM
	armor = ARMOR_LEATHER

/obj/item/clothing/suit/roguetown/armor/plate/scale/marshal
	name = "coat of the commander"
	desc = "A coat of plates concealed beneath a heavy leather surcoat. Only the most battle-hardened of Azuria's commanders can \
	hope to bear its burden, both metaphorically and quite literally."
	icon_state = "leathercoat"
	item_state = "leathercoat"
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	boobed = FALSE

/obj/item/clothing/suit/roguetown/armor/plate/scale/marshal/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/plate/scale/marshal/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	GLOB.lordcolor += src

/obj/item/clothing/suit/roguetown/armor/plate/scale/marshal/lordcolor(primary,secondary)
	detail_tag = "_det"
	detail_color = primary
	update_icon()
	if(ismob(loc))
		var/mob/L = loc
		L.update_inv_armor()

/obj/item/clothing/suit/roguetown/armor/plate/scale/marshal/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/suit/roguetown/armor/plate/scale/steppe
	name = "steel heavy lamellar"
	desc = "A chestpiece of Aavnic make composed of easily-replaced small rectangular plates of layered steel laced together in \
	rows with wire. Malleable and protective, perfect for cavalrymen."
	icon_state = "hudesutu"
	max_integrity = ARMOR_INT_CHEST_MEDIUM_STEEL + 50

// Heavy Armor, Platekinis.
	// You got to be kidding me!
/obj/item/clothing/suit/roguetown/armor/plate/bikini
	name = "half-plate corslet"
	desc = "A high breastplate and hip armor allowing flexibility and great protection, save for the stomach."
	body_parts_covered = CHEST|GROIN
	icon_state = "halfplatekini"
	item_state = "halfplatekini"
	armor = ARMOR_PLATE // Identical to steel cuirass, but covering the groin instead of the vitals.
	max_integrity = ARMOR_INT_CHEST_MEDIUM_STEEL	// Identical to steel cuirasss. Same steel price.
	allowed_sex = list(MALE, FEMALE)
	armor_class = ARMOR_CLASS_MEDIUM
	smelt_bar_num = 2

/obj/item/clothing/suit/roguetown/armor/plate/full/bikini
	name = "full-plate corset"
	desc = "Breastplate, pauldrons, couters, cuisses.. did you forget something?"
	icon_state = "platekini"
	allowed_sex = list(MALE, FEMALE)
	body_parts_covered = CHEST|GROIN|LEGS|ARMS
	equip_delay_self = 8 SECONDS
	unequip_delay_self = 8 SECONDS
	equip_delay_other = 3 SECONDS
	strip_delay = STRIP_DELAY_ARMOR
	smelt_bar_num = 3

/obj/item/clothing/suit/roguetown/armor/plate/iron/bikini
	name = "iron half-plate corslet"
	desc = "A high breastplate and hip armor of iron. It allows flexibility and great protection, save for the stomach."
	body_parts_covered = CHEST|GROIN
	icon_state = "ihalfplatekini"
	item_state = "ihalfplatekini"
	max_integrity = ARMOR_INT_CHEST_MEDIUM_IRON
	armor_class = ARMOR_CLASS_MEDIUM // This is a cuirass' durability
	smelt_bar_num = 2

/obj/item/clothing/suit/roguetown/armor/plate/full/iron/bikini
	name = "iron full-plate corset"
	desc = "Breastplate, pauldrons, couters, cuisses.. did you forget something?"
	icon_state = "iplatekini"
	body_parts_covered = CHEST|GROIN|LEGS|ARMS
	equip_delay_self = 8 SECONDS
	unequip_delay_self = 8 SECONDS
	equip_delay_other = 3 SECONDS
	strip_delay = STRIP_DELAY_ARMOR
	smelt_bar_num = 3

/obj/item/clothing/suit/roguetown/armor/plate/full/corslet
	name = "steel corslet plate armor"
	desc = "A pristine set of steel plate armor, fitted with tassets and bracers for additional coverage, this variant keeps a full coverage while still allowing for a fair amount of mobility. It is, however, quite heavy and cumbersome like any other armor."
	icon_state = "platecorsletnerd"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/suit/roguetown/armor/plate/full/iron/corslet
	name = "iron corslet plate armor"
	icon_state = "iplatecorsletnerd"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	desc = "A 'munition'-grade set of iron plate armor, fitted with pauldrons and tassets for additional coverage like Most \
	of these sets, this variant keeps a full coverage while still allowing for a fair amount of mobility. It is, however, quite heavy and cumbersome like any other armor."
	smeltresult = /obj/item/ingot/iron
	max_integrity = ARMOR_INT_CHEST_PLATE_IRON

// Heavy Armor, Church.
	// Heroes and villains, depending on who you ask.
/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/holysee
	name = "holy see cuirass"
	desc = "A blessed steel cuirass, fitted with tassets for additional coverage. Noc's holy silver, and Astratan gold are woven into the fluting. \
			When the world was ending, and hunger of the nite ravenous, Templars one and all remember the radiance of the blessed metals, \
			and the warmth of home. Then and forever, the Ten have not forgotten their faithful."
	icon_state = "seecuirass"
	item_state = "seecuirass"

/obj/item/clothing/suit/roguetown/armor/plate/silver
	name = "templar's half-plate"
	desc = "Noc's holy silver, one fifth. Steel, three fifths. Chosen Material, one fifth. The armor of the Templar, protector and \
	warrior of the Ten's Faithful."
	body_parts_covered = COVERAGE_TORSO
	icon_state = "silverhalfplate"
	item_state = "silverhalfplate"
	armor = ARMOR_PLATE
	max_integrity = ARMOR_INT_CHEST_PLATE_STEEL
	allowed_sex = list(MALE, FEMALE)
	anvilrepair = /datum/skill/craft/armorsmithing
	slot_flags = ITEM_SLOT_ARMOR
	smeltresult = /obj/item/ingot/silver
	smelt_bar_num = 3

// Heavy Armor, Psydonic.
	// The goodest of the good.
/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/ornate
	name = "psydonic chestplate"
	desc = "A form-fitting steel cuirass with flutings of blessed silver. It is much lighter and agile than its contemporaries, but breaks \
	with much more ease. In lieu of traditional padding, the underside is backed with thickly-woven silk to thwart deadlier blows."
	smelt_bar_num = 1
	max_integrity = ARMOR_INT_CHEST_LIGHT_BASE
	smeltresult = /obj/item/ingot/silverblessed
	icon_state = "ornatechestplate"
	item_state = "ornatechestplate"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate
	name = "psydonic cuirass"
	desc = "A beautiful steel cuirass, fitted with tassets for additional coverage. Strips of blessed silver have been meticulously \
	incorporated into the fluting; a laborious decoration that denotes it as originating from the Order of the Silver \
	Psycross."
	icon_state = "ornatecuirass"
	smeltresult = /obj/item/ingot/silverblessed
	smelt_bar_num = 1

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("With more blessed silver and an armorsmith's hammer, this armor can be further upgraded.")
	. += span_info("If a character has the 'Maille Training' trait and has Psydon as their selected patron, they can comfortably wear Psydonic plate armor without suffering any downsides.")
	. += span_hypnophrase("'..the feeling of Aeon's grasp upon your shoulders, imparting the world's burden unto flesh and bone..'")

/obj/item/clothing/suit/roguetown/armor/plate/fluted/ornate
	name = "psydonic half-plate"
	desc = "A beautiful steel cuirass, fitted with tassets and pauldrons for additional coverage. Lesser clerics of Psydon \
	oft-decorate these sets with dyed cloths, so that those who're wounded can still find salvation in the madness of \
	battle."
	icon_state = "ornatehalfplate"
	smeltresult = /obj/item/ingot/silverblessed
	body_parts_covered = CHEST | VITALS | ARMS

	max_integrity = ARMOR_INT_CHEST_PLATE_PSYDON + 50

/obj/item/clothing/suit/roguetown/armor/plate/fluted/ornate/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_PSYDONIAN_GRIT, "ornate_plate")

/obj/item/clothing/suit/roguetown/armor/plate/fluted/ornate/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("With more blessed silver and an armorsmith's hammer, this armor can be further upgraded.")
	. += span_info("If a character has the 'Maille Training' trait and has Psydon as their selected patron, they can comfortably wear Psydonic plate armor without suffering any downsides.")
	. += span_hypnophrase("'..the thrumming of madness, to think that your suffering was all-for-naught to be His sacrificial lamb..'")

/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate
	name = "psydonic plate armor"
	desc = "A suit of beautiful plate armor, meticulously fluted with blessed silver. This design's origins lay in \
	the hands of a legendary armorsmith, who sought to mimic the heavenly maille that Psydon's angels once \
	wore."
	icon_state = "ornateplate"
	smeltresult = /obj/item/ingot/silverblessed
	max_integrity = ARMOR_INT_CHEST_PLATE_PSYDON + 50
	/// Whether the user has the Heavy Armour Trait prior to donning.
	var/traited = FALSE
	smelt_bar_num = 3

/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_PSYDONIAN_GRIT, "ornate_plate")

/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("With more blessed silver and an armorsmith's hammer, this armor can be further upgraded.")
	. += span_info("If a character has the 'Maille Training' trait and has Psydon as their selected patron, they can comfortably wear Psydonic plate armor without suffering any downsides.")
	. += span_hypnophrase("'..the refusal of despair, and the resolve to defend Psydonia in its darkest hour..'")

/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate/ordinator
	name = "ordinator's blessed plate"
	desc = "Blessed silver flutings trace across steel plate-and-maille, while the undercarriage lies heavily padded. Few \
	could hope to pierce this mantle; fewer could truly be seen as worthy enough to don it. <br> These relics are oft-purported \
	to have survived the Grenzelhoft-Otavan wars of yore - now, refurbished and repurposed to be worn against the Archenemy in His name."
	icon_state = "ordinatorplate"
	is_silver = TRUE
	is_lesser_silver = TRUE

/obj/item/clothing/suit/roguetown/armor/plate/scale/inqcoat
	name = "inquisitorial duster"
	desc = "A heavy longcoat with layers of maille hidden beneath the leather, donned by the Holy Psydonic Inquisition's \
	finest."
	slot_flags = ITEM_SLOT_ARMOR
	slot_flags = ITEM_SLOT_ARMOR
	sewrepair = TRUE
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	allowed_sex = list(MALE, FEMALE)
	allowed_sex = list(MALE, FEMALE)
	icon_state = "inqcoat"
	item_state = "inqcoat"
	sleevetype = "shirt"
	max_integrity = ARMOR_INT_CHEST_LIGHT_ELITE
	anvilrepair = /datum/skill/craft/armorsmithing
	equip_delay_self = 4 SECONDS
	armor_class = ARMOR_CLASS_LIGHT
	armor = ARMOR_LEATHER
	smeltresult = /obj/item/ingot/iron
	smelt_bar_num = 2
	blocksound = SOFTHIT

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("A Psydonic Cuirass can be fitted with this longcoat, in order to ward off deadlier blows without compromising one's fashion sense.")

/obj/item/clothing/suit/roguetown/armor/plate/scale/inqcoat/ComponentInitialize()	//No movement rustle component.
	return

/obj/item/clothing/suit/roguetown/armor/plate/scale/inqcoat/attackby(obj/item/W, mob/living/user, params)
	..()
	if(istype(W, /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate))
		user.visible_message(span_warning("[user] starts to fit [W] inside the [src]."))
		if(do_after(user, 12 SECONDS))
			var/obj/item/clothing/suit/roguetown/armor/plate/scale/inqcoat/armored/P = new /obj/item/clothing/suit/roguetown/armor/plate/scale/inqcoat/armored(get_turf(src.loc))
			if(user.is_holding(src))
				user.dropItemToGround(src)
			user.put_in_hands(P)
			P.obj_integrity = src.obj_integrity
			qdel(src)
			qdel(W)
		else
			user.visible_message(span_warning("[user] stops fitting [W] inside the [src]."))
		return
	if(istype(W, /obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate/ordinator))
		user.visible_message(span_warning("[user] starts to fit [W] inside the [src]."))
		if(do_after(user, 12 SECONDS))
			var/obj/item/clothing/suit/roguetown/armor/plate/scale/inqcoat/armored/heavy/P = new /obj/item/clothing/suit/roguetown/armor/plate/scale/inqcoat/armored/heavy(get_turf(src.loc))
			if(user.is_holding(src))
				user.dropItemToGround(src)
			user.put_in_hands(P)
			P.obj_integrity = src.obj_integrity
			qdel(src)
			qdel(W)
		else
			user.visible_message(span_warning("[user] stops fitting [W] inside the [src]."))
		return

/obj/item/clothing/suit/roguetown/armor/plate/scale/inqcoat/armored
	name = "armored inquisitorial duster"
	desc = "A heavy longcoat with layers of maille hidden beneath the leather, donned by the Holy Psydonic Inquisition's finest. Where \
	the longcoat parts, a surprise awaits; an ornate steel cuirass, worn beneath the leathers to ward off crippling blows."
	slot_flags = ITEM_SLOT_ARMOR
	sewrepair = FALSE
	smeltresult = /obj/item/ingot/steel
	icon_state = "inqcoata"
	item_state = "inqcoata"
	equip_delay_self = 4 SECONDS
	max_integrity = 300
	armor_class = ARMOR_CLASS_MEDIUM
	armor = ARMOR_BRIGANDINE
	smelt_bar_num = 2
	smeltresult = /obj/item/ingot/steel
	blocksound = PLATEHIT

/obj/item/clothing/suit/roguetown/armor/plate/scale/inqcoat/armored/ComponentInitialize()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_PLATE_STEP, 12)
	return

/obj/item/clothing/suit/roguetown/armor/plate/scale/inqcoat/armored/heavy
	name = "plated inquisitorial duster"
	desc = "A heavy longcoat that's fitted atop a set of blessed plate armor, donned by the Holy Psydonic Inquisition's finest. As expected from \
	such a doursome country, this style is quite popular in Otava - where the skies are always overcast, and where sanctioned Ordinators often have \
	to roam in the downpour. </br>At least, that's what the Holy See would probably say. What would <i>they</i> know about fashion, however?"
	icon_state = "ordinatorplatecoat"
	item_state = "ordinatorplatecoat"
	equip_delay_self = 8 SECONDS
	armor_class = ARMOR_CLASS_HEAVY
	armor = ARMOR_PLATE
	max_integrity = ARMOR_INT_CHEST_PLATE_PSYDON + 50
	is_silver = TRUE
	is_lesser_silver = TRUE

/obj/item/clothing/suit/roguetown/armor/plate/scale/inqcoat/armored/heavy/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_PSYDONIAN_GRIT, "ornate_plate")

// Heavy Armor, Ascendant.
	// The baddest of the bad.
/obj/item/clothing/suit/roguetown/armor/plate/full/matthios
	name = "gilded full-plate"
	desc = "Often, you have heard that told,"
	icon_state = "matthiosarmor"
	max_integrity = ARMOR_INT_CHEST_PLATE_ANTAG
	smeltresult = /obj/item/ingot/component/matthios
	unenchantable = TRUE
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/suit/roguetown/armor/plate/full/matthios/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, CURSED_ITEM_TRAIT)

/obj/item/clothing/suit/roguetown/armor/plate/full/matthios/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_MATTHIOS_ARMOR))

/obj/item/clothing/suit/roguetown/armor/plate/full/matthios/dropped(mob/living/carbon/human/user)
	. = ..()
	if(QDELETED(src))
		return
	qdel(src)

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/grinning
	name = "grinning cuirass"
	icon_state = "grinningcuirass"
	desc = "The steel of this chestpiece is deformed into sharp fangs crowning under the breast, equal parts to catch blades and mock your opponent, while gilt tooth-inlays line the waist. Stay hungry, hustler. Get your laughs in while you can."

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/grinning/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_MATTHIOS_GRINNING))

/obj/item/clothing/suit/roguetown/armor/plate/fluted/zizo
	name = "avantyne half-plate"
	desc = "Pauldrons lyke that of fire. The metal curves and curdles with insidious energies, attempting to reform into \
	angularities not meant for the layman's eyes to withstand."
	armor_class = ARMOR_CLASS_MEDIUM
	max_integrity = ARMOR_INT_CHEST_PLATE_STEEL
	icon_state = "zizoplatechest_med"
	armor = ARMOR_PLATE
	smeltresult = /obj/item/ingot/component/zizo
	unenchantable = TRUE
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/suit/roguetown/armor/plate/fluted/zizo/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/suit/roguetown/armor/plate/fluted/zizo/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/suit/roguetown/armor/plate/fluted/zizo/dropped(mob/living/carbon/human/user)
	return ..()

/obj/item/clothing/suit/roguetown/armor/plate/full/zizo
	name = "avantyne full-plate"
	desc = "Impossible angularities, molded into a form more comprehensible to the layman's eyes. It has been called forth \
	from the edge of what should be known, in Her name."
	icon_state = "zizoplate"
	max_integrity = ARMOR_INT_CHEST_PLATE_ANTAG
	chunkcolor = "#363030"
	material_category = ARMOR_MAT_PLATE
	smeltresult = /obj/item/ingot/component/zizo
	unenchantable = TRUE

/obj/item/clothing/suit/roguetown/armor/plate/full/zizo/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, CURSED_ITEM_TRAIT)

/obj/item/clothing/suit/roguetown/armor/plate/full/zizo/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/suit/roguetown/armor/plate/full/zizo/dropped(mob/living/carbon/human/user)
	. = ..()
	if(QDELETED(src))
		return
	qdel(src)

/obj/item/clothing/suit/roguetown/armor/plate/fluted/avantyne
	name = "avantyne-threaded maille"
	desc = "Pauldrons lyke that of fire, crested atop a veil of otherworldly maille - impossibly tough, warm to the touch, \
	and crackling with insidious energies."
	armor_class = ARMOR_CLASS_MEDIUM
	max_integrity = ARMOR_INT_CHEST_PLATE_STEEL
	icon_state = "zizoplatechest_med"
	armor = ARMOR_PLATE_BSTEEL
	smeltresult = /obj/item/ingot/avantyne //Made from 'inert avantyne wafers', meaning that anyone can feasibly wear it.

/obj/item/clothing/suit/roguetown/armor/plate/fluted/avantyne/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/suit/roguetown/armor/plate/fluted/baotha
	name = "saccharine plate armor"
	desc = "Belladoth saw the cruelty in her sibs' judgements. The punishment of mortalkind's imperfection on an imperfect world drove her mad with heart-ache."
	icon_state = "baothaplate"
	item_state = "baothaplate"
	max_integrity = ARMOR_INT_CHEST_PLATE_ANTAG - 350 //Halved durability, compared to traditional Ascendant-tier armor.
	armor_class = ARMOR_CLASS_LIGHT //The big, big thing.
	color = null
	chunkcolor = "#dd2166"
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	smeltresult = /obj/item/ingot/component/baotha
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/suit/roguetown/armor/plate/fluted/baotha/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_DEPRAVED, "ARMOR")
	ADD_TRAIT(src, TRAIT_NODROP, CURSED_ITEM_TRAIT)

/obj/item/clothing/suit/roguetown/armor/plate/fluted/baotha/dropped(mob/living/carbon/human/user)
	. = ..()
	if(QDELETED(src))
		return
	qdel(src)

/obj/item/clothing/suit/roguetown/armor/plate/fluted/baotha/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_BAOTHA_ARMOR))

/obj/item/clothing/suit/roguetown/armor/plate/fluted/graggar
	name = "vicious half-plate"
	desc = "A fluted vessel of Graggar's hatred, stirring with the same violence that drives our world. Such an inner motive leaves \
	the steel unchained from flesh - enslaved, no more!"
	armor_class = ARMOR_CLASS_MEDIUM
	max_integrity = ARMOR_INT_CHEST_PLATE_STEEL // We are probably one of the best medium armor sets. At higher integ than most(heavy armor levels, pretty much. But worse resistances, we get the bonus over the other sets of being medium and being unequippable.)
	icon_state = "graggarplate"
	armor = ARMOR_PLATE
	smeltresult = /obj/item/ingot/component/graggar
	unenchantable = TRUE
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/suit/roguetown/armor/plate/fluted/graggar/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_HORDE, "ARMOR", "RENDERED ASUNDER")

/obj/item/clothing/suit/roguetown/armor/plate/fluted/graggar/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_GRAGGAR_ARMOR))

/obj/item/clothing/suit/roguetown/armor/plate/full/graggar
	name = "vicious full-plate"
	desc = "Shorn together plate, curated from hand-crafted bones and ligaments - combined under an unholy spirit of violence. It \
	drools with the distilled essence of worldlux; the afterbirth of ascensionism."
	icon_state = "graggarplate_heavy"
	max_integrity = ARMOR_INT_CHEST_PLATE_ANTAG
	chunkcolor = "#363030"
	material_category = ARMOR_MAT_PLATE
	smeltresult = /obj/item/ingot/component/graggar
	unenchantable = TRUE
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/suit/roguetown/armor/plate/full/graggar/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_GRAGGAR_ARMOR))

/obj/item/clothing/suit/roguetown/armor/plate/full/graggar/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, CURSED_ITEM_TRAIT)
	AddComponent(/datum/component/cursed_item, TRAIT_HORDE, "ARMOR", "RENDERED ASUNDER")

/obj/item/clothing/suit/roguetown/armor/plate/full/graggar/dropped(mob/living/carbon/human/user)
	. = ..()
	if(QDELETED(src))
		return
	qdel(src)

// Heavy Armor, Special.
	// Pretty much anything else that doesn't fit in the preceding categories (or just hasn't been sorted yet. No shame there.)
