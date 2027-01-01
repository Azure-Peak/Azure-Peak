// Sister file to donator_modkit.dm.

// Donor Items, Universal.
	// Either the result of morphing elixirs that aren't CKEY-restricted, or through the Donator-exclusive Loadout tab.
	// Some items here might already be folded into the game itself. If that's the case, that's okay.

/obj/item/herbseed/rosa/azure
	name = "azurosa seeds"
	seed_identity = "azurosa seeds"
	makes_herb = /obj/structure/flora/roguegrass/herb/rosa/azure

/obj/item/storage/belt/rogue/pouch/azurosa_seeds
	name = "pouch of azurosa seeds"
	desc = "A pouch that's been filled with seeds of the Azurosa flower, freshly harvested from the highest plateaus of the Azure Peak."
	populate_contents = list(
	/obj/item/herbseed/rosa/azure,
	/obj/item/herbseed/rosa/azure,
	/obj/item/herbseed/rosa/azure,
	/obj/item/herbseed/rosa/azure,
	)

/obj/structure/flora/roguegrass/herb/rosa/azure
	name = "azurosa"
	desc = "A prickly, blueish mutation of the common Rosa found uniquely in the plains of \
	central Azuria, this flower rarely grows upon the Azurian coast. Its sight here means only \
	one thing: a donation from the inner lands."
	icon_state = "azurosa_plant"
	icon = 'icons/roguetown/items/donator_objects.dmi'
	herbtype = /obj/item/alch/rosa/azure

/obj/item/alch/rosa/azure
	name = "azurosa"
	icon_state = "azurosa"
	item_state = "azurosa"
	desc = "A reminder, hued blue, that happiness is always worth fighting for."
	sellprice = SELLPRICE_HERB_COMMON
	icon = 'icons/roguetown/items/donator_objects.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK|ITEM_SLOT_MOUTH
	body_parts_covered = NONE
	w_class = WEIGHT_CLASS_TINY
	spitoutmouth = FALSE
	muteinmouth = FALSE
	alternate_worn_layer	= 8.9 //On top of helmet
	mill_result = /obj/item/reagent_containers/food/snacks/grown/rogue/rosa_petals/azure
	major_pot = /datum/alch_cauldron_recipe/lck_potion
	med_pot = /datum/alch_cauldron_recipe/antidote
	minor_pot = /datum/alch_cauldron_recipe/restoration_potion

/obj/item/alch/rosa/azure/equipped(mob/living/carbon/human/user, slot)
	. = ..()
	if(slot == SLOT_MOUTH)
		icon_state = "azurosa_mouth"
		user.update_inv_mouth()
	else
		icon_state = "azurosa"
		user.update_icon()

/obj/item/flowercrown/rosa/azure
	name = "crown of azurosa"
	desc = "A crown formed of azurosas, freshly plucked from the plains of central Azuria. Often worn during \
	the many festivals and holidaes that're celebrated throughout the yil, as a sign of pride and propserity."
	icon = 'icons/roguetown/items/donator_objects.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "azurosa_crown"
	icon_state = "azurosa_crown"

/obj/item/bouquet/rosa/azure
	name = "azurosa bouquet"
	desc = "Azurian affections bundled together in string, most popularly seen in the grand tournmanets that're \
	hosted, every yil, at the summer's solstice. Should a jousting knight successfully catch such a bouquet during \
	their charge, they're surely to be blessed with incoming fortune by a higher power; that, or they might just \
	be particularly dextrous."
	icon = 'icons/roguetown/items/donator_objects.dmi'
	item_state = "azurosa_bouquet"
	icon_state = "azurosa_bouquet"

/obj/item/reagent_containers/food/snacks/grown/rogue/rosa_petals/azure
	name = "fresh azurosa petals"
	desc = "Crushed azurosa petals, teeming with a sweet fragrance. Long ago, Azuria's original settlers used these herbs \
	as an antiquated treatment for poisonings and sickness. Though alchemical solutions are more popular nowadaes, those who \
	grew up in Azuria's highest peaks might still remember chewing on these leaves in their youngest yils, to riposte fell humors."
	icon = 'icons/roguetown/items/donator_objects.dmi'
	icon_state = "azurosa_petal"
	tastes = list("pleasantly mild sweetness" = 1)
	seed = /obj/item/herbseed/rosa/azure
	bitesize = 1
	list_reagents = list(/datum/reagent/consumable/nutriment = 3, /datum/reagent/medicine/antidote = 2)
	rotprocess = null
	w_class = WEIGHT_CLASS_TINY

/obj/item/reagent_containers/food/snacks/grown/rogue/rosa_petals_dried/azure
	name = "dried azurosa petals"
	desc = "Dried azurosa petals, fragrant and fragile. When dried out on a tanning rack and steeped in \
	boiling water for long enough, these petals brew into a bright herbal tea; a cultural delight, commonly \
	served to visiting diplomats and to those who're recovering from both injury-and-malaise alike."
	icon = 'icons/roguetown/items/donator_objects.dmi'
	icon_state = "azurosa_petal_dry"
	seed = /obj/item/herbseed/rosa/azure
	tastes = list("pleasantly mild sweetness" = 1)
	bitesize = 1
	list_reagents = list(/datum/reagent/consumable/nutriment = 3, /datum/reagent/medicine/antidote = 2)
	rotprocess = null
	w_class = WEIGHT_CLASS_TINY

/datum/reagent/consumable/azurosa_tea
	name = "azurosa tea"
	description = "A herbal tea that's been brewed from steeped-and-dried azurosa petals, providing slightly more health regeneration and antidotal properties."
	cuisine = CUISINE_SOUTH_IMPERIAL
	drink_type = DRINKTYPE_CAFFEINE
	quality = DRINK_VERYGOOD
	hydration_factor = 5
	reagent_state = LIQUID
	color = "#5e50e9"
	taste_description = "pleasantly floral sweetness"
	overdose_threshold = 0
	metabolization_rate = REAGENTS_METABOLISM
	alpha = 173

/datum/reagent/consumable/azurosa_tea/on_mob_life(mob/living/carbon/M)
	. = ..()
	if (M.mob_biotypes & MOB_BEAST)
		M.adjustFireLoss(0.5	* REAGENTS_EFFECT_MULTIPLIER)
	else
		M.adjustBruteLoss(-0.3	* REAGENTS_EFFECT_MULTIPLIER)
		M.adjustFireLoss(-0.3	* REAGENTS_EFFECT_MULTIPLIER)
		M.adjustOxyLoss(-0.3, 0)
		M.adjustToxLoss(-3, 0)
		var/list/our_wounds = M.get_wounds()
		if (LAZYLEN(our_wounds))
			var/upd = M.heal_wounds(1)
			if (upd)
				M.update_damage_overlays()

/datum/crafting_recipe/roguetown/dryazurrosa
	name = "dry azurosa petals"
	category = FOOD_CAT_DRYING
	display_category = ITEM_CAT_FOODSTUFF_PRESERVED
	result = /obj/item/reagent_containers/food/snacks/grown/rogue/rosa_petals_dried/azure
	reqs = list(/obj/item/reagent_containers/food/snacks/grown/rogue/rosa_petals/azure = 1)
	structurecraft = /obj/machinery/tanningrack
	time = 2 SECONDS
	verbage_simple = "dry"
	verbage = "dries"
	craftsound = null
	skillcraft = /datum/skill/craft/cooking
	craftdiff = 0

/datum/crafting_recipe/roguetown/survival/flowercrown_azurosa
	name = "azurosa crown"
	category = "Clothes"
	result = /obj/item/flowercrown/rosa/azure
	reqs = list(
		/obj/item/alch/rosa/azure = 4,
		/obj/item/natural/fibers = 2,
		)
	craftdiff = 0
	verbage_simple = "tied"
	verbage = "ties"

/datum/crafting_recipe/roguetown/bouquet_azurosa
	name = "azurosa bouquet"
	result = /obj/item/bouquet/rosa/azure
	reqs = list(/obj/item/alch/rosa/azure = 4,
				/obj/item/natural/fibers = 2,
				/obj/item/paper/scroll = 1)
	craftdiff = 0
	verbage_simple = "arranged"
	verbage = "arranges"

/obj/item/clothing/shoes/roguetown/simpleshoes/heels
	name = "high-heeled shoes"
	desc = "Elegant shoes that're lightly elevated in the rear, providing a distinctive 'click' with each step. Allegedly, it's \
	quite the fashion statement in Heartfelt's noble galas - a sentiment yet to be fully appreciated by Azuria's own."
	icon_state = "heels"
	item_state = "heels"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	detail_tag = "_detail"
	color = "#FFFFFF"
	detail_color = "#FFFFFF"
	var/picked = FALSE

/obj/item/clothing/shoes/roguetown/simpleshoes/heels/attack_right(mob/user)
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

/obj/item/clothing/shoes/roguetown/simpleshoes/heels/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_HEELS, 2)
	stepnoise_flag = STEPNOISE_HEELS // This will prevent default footstep noise from being made by the heels (sounds odd)

/obj/item/clothing/shoes/roguetown/simpleshoes/heels/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/shoes/roguetown/simpleshoes/heels/donator_gold
	name = "high-heeled golden shoes"
	desc = "Gold-laced shoes that're lightly elevated in the rear, providing a distinctive 'click' with each step. Allegedly, it's \
	quite the fashion statement in Heartfelt's noble galas - a sentiment yet to be fully appreciated by Azuria's own."
	icon_state = "goldheels"
	item_state = "goldheels"

/obj/item/clothing/shoes/roguetown/simpleshoes/heels/donator_silver
	name = "high-heeled silver shoes"
	desc = "Silver-laced shoes that're lightly elevated in the rear, providing a distinctive 'click' with each step. Allegedly, it's \
	quite the fashion statement in Heartfelt's noble galas - a sentiment yet to be fully appreciated by Azuria's own."
	icon_state = "silverheels"
	item_state = "silverheels"

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/donator
	name = "maillekini"
	desc = "A curious - and particularly revealing - variant of a common maille-aketon. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "chainkinis"
	icon_state = "chainkinis"

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron/donator
	name = "iron maillekini"
	desc = "A curious - and particularly revealing - variant of an iron maille-aketon. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "chainkinii"
	icon_state = "chainkinii"

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/bronze/donator
	name = "bronze maillekini"
	desc = "A curious - and particularly revealing - variant of a bronze maille-aketon. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "chainkinib"
	icon_state = "chainkinib"

/obj/item/clothing/cloak/donator_goldmaillekini
	name = "golden maillekini"
	desc = "A curious - and particularly revealing - variant of a common maille-aketon, fashioned from interlinked rings of pure gold. Unlike \
	its iron- and steel-mailled cousins, this regal corset is far too fragile to double as armor; but that's not going to stop you, is it? </br> It \
	feels light enough to be worn above-or-below most garments."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "chainking"
	icon_state = "chainking"
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	pickup_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK

/obj/item/clothing/suit/roguetown/armor/chainmail/donator
	name = "cropped haubergeon"
	desc = "A curious - and particularly revealing - variant of a common maille-garment. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	item_state = "cropmailles"
	icon_state = "cropmailles"

/obj/item/clothing/suit/roguetown/armor/chainmail/iron/donator
	name = "cropped iron haubergeon"
	desc = "A curious - and particularly revealing - variant of an iron maille-garment. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	item_state = "cropmaillei"
	icon_state = "cropmaillei"

/obj/item/clothing/suit/roguetown/armor/chainmail/bronze/donator
	name = "cropped iron haubergeon"
	desc = "A curious - and particularly revealing - variant of a bronze maille-garment. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	item_state = "cropmailleb"
	icon_state = "cropmailleb"

/obj/item/clothing/suit/roguetown/armor/chainmail/donator_elven
	name = "elven haubergeon"
	desc = "An ancestral design, passed down from the oldest of Azuria's native elven inhabitants. The greenish tint present along the leatherbound \
	steel maille is the byproduct of its links being fashioned through magicks, not a forge's heat."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	item_state = "elven_chain"
	icon_state = "elven_chain"

/obj/item/clothing/suit/roguetown/armor/chainmail/iron/donator_elven
	name = "elven haubergeon"
	desc = "An ancestral design, passed down from the oldest of Azuria's native elven inhabitants. The greenish tint present along the leatherbound \
	iron maille is the byproduct of its links being fashioned through magicks, not a forge's heat."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	item_state = "elven_chain"
	icon_state = "elven_chain"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/heartplate
	name = "steel heartplate"
	desc = "A curious - and particularly revealing - variant of a common cuirass. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "heartplates"
	icon_state = "heartplates"

/obj/item/clothing/suit/roguetown/armor/plate/heartplate
	name = "heavy steel heartplate"
	desc = "A curious - and particularly revealing - variant of a half-plated cuirass. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "heartplates"
	icon_state = "heartplates"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/heartplate
	name = "iron heartplate"
	desc = "A curious - and particularly revealing - variant of an iron cuirass. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "heartplatei"
	icon_state = "heartplatei"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/bronze/heartplate
	name = "bronze heartplate"
	desc = "A curious - and particularly revealing - variant of a bronze cuirass. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "heartplateb"
	icon_state = "heartplateb"

/obj/item/clothing/suit/roguetown/armor/leather/heartplate
	name = "leather heartplate"
	desc = "A curious - and particularly revealing - variant of a leather vest. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "heartplatel"
	icon_state = "heartplatel"

/obj/item/clothing/suit/roguetown/armor/leather/heavy/heartplate
	name = "heavy leather heartplate"
	desc = "A curious - and particularly revealing - variant of a heavy leather vest. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "heartplatel"
	icon_state = "heartplatel"

/obj/item/clothing/suit/roguetown/armor/leather/studded/heartplate
	name = "studded leather heartplate"
	desc = "A curious - and particularly revealing - variant of a studded leather vest. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "heartplatel"
	icon_state = "heartplatel"

/obj/item/clothing/suit/roguetown/armor/leather/donator_cuirass
	name = "heroic leather cuirass"
	desc = "A flexible vest, stitched together from lengths of cured leather. It hugs the wearer's form, gifting them a mimicked form \
	of a sculpted physique - or maybe that's just a byproduct of it being so damn tight."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "leathercuirass"
	icon_state = "leathercuirass"

/obj/item/clothing/suit/roguetown/armor/leather/heavy/donator_cuirass
	name = "heroic leather cuirass"
	desc = "A flexible vest, stitched together from lengths of cured leather. It hugs the wearer's form, gifting them a mimicked form \
	of a sculpted physique - or maybe that's just a byproduct of it being so damn tight."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "leathercuirass"
	icon_state = "leathercuirass"

/obj/item/clothing/suit/roguetown/armor/leather/studded/donator_cuirass
	name = "heroic leather cuirass"
	desc = "A flexible vest, stitched together from lengths of cured leather. It hugs the wearer's form, gifting them a mimicked form \
	of a sculpted physique - or maybe that's just a byproduct of it being so damn tight."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "leathercuirass"
	icon_state = "leathercuirass"

/obj/item/clothing/suit/roguetown/armor/leather/studded/psyaltrist/donator_cuirass
	name = "heroic leather cuirass"
	desc = "A flexible vest, stitched together from lengths of cured leather. It hugs the wearer's form, gifting them a mimicked form \
	of a sculpted physique - or maybe that's just a byproduct of it being so damn tight."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "leathercuirass"
	icon_state = "leathercuirass"

/obj/item/storage/belt/rogue/leather/donator_steelgirdle
	name = "steel belted plackart"
	desc = "A fine leather belt that carries a pair of segmented steel plates, providing minimal coverage to the lower stomach."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "plackarts"
	icon_state = "plackarts"

/obj/item/storage/belt/rogue/leather/donator_irongirdle
	name = "iron belted plackart"
	desc = "A fine leather belt that carries a pair of segmented iron plates, providing minimal coverage to the lower stomach."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "plackarti"
	icon_state = "plackarti"

/obj/item/storage/belt/rogue/leather/donator_bronzegirdle
	name = "bronze belted plackart"
	desc = "A fine leather belt that carries a pair of segmented bronze plates, providing minimal coverage to the lower stomach."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "plackartb"
	icon_state = "plackartb"

/obj/item/storage/belt/rogue/leather/donator_leathergirdle
	name = "belted plackart"
	desc = "A fine leather belt that's thickly padded at the front and back, providing minimal coverage to the lower stomach."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "plackartleather"
	icon_state = "plackartleather"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/donator_girdle
	name = "steel plackart"
	desc = "A curious - and particularly revealing - variant of a common cuirass. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "plackarts"
	icon_state = "plackarts"
	body_parts_covered = CHEST | VITALS
	flags_inv = null

/obj/item/clothing/suit/roguetown/armor/plate/donator_girdle
	name = "heavy steel plackart"
	desc = "A curious - and particularly revealing - variant of a half-plated cuirass. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "plackarts"
	icon_state = "plackarts"
	body_parts_covered = CHEST | VITALS
	flags_inv = null

/obj/item/clothing/suit/roguetown/armor/plate/fluted/donator_girdle
	name = "fluted plackart"
	desc = "A curious - and particularly revealing - variant of a fluted cuirass. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "plackarts"
	icon_state = "plackarts"
	body_parts_covered = CHEST | VITALS
	flags_inv = null

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/donator_girdle
	name = "iron plackart"
	desc = "A curious - and particularly revealing - variant of an iron cuirass. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "plackarti"
	icon_state = "plackarti"
	body_parts_covered = CHEST | VITALS
	flags_inv = null

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/bronze/donator_girdle
	name = "bronze plackart"
	desc = "A curious - and particularly revealing - variant of a bronze cuirass. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "plackartb"
	icon_state = "plackartb"
	body_parts_covered = CHEST | VITALS
	flags_inv = null

/obj/item/clothing/suit/roguetown/armor/leather/donator_girdle
	name = "leather plackart"
	desc = "A curious - and particularly revealing - variant of a common leather cuirass. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "plackartleather"
	icon_state = "plackartleather"
	body_parts_covered = CHEST | VITALS
	flags_inv = null

/obj/item/clothing/suit/roguetown/armor/leather/studded/donator_girdle
	name = "studded leather plackart"
	desc = "A curious - and particularly revealing - variant of a studded leather cuirass. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "plackartleather"
	icon_state = "plackartleather"
	body_parts_covered = CHEST | VITALS
	flags_inv = null

/obj/item/clothing/suit/roguetown/armor/leather/heavy/donator_girdle
	name = "heavy leather plackart"
	desc = "A curious - and particularly revealing - variant of a heavy leather cuirass. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "plackartleather"
	icon_state = "plackartleather"
	body_parts_covered = CHEST | VITALS
	flags_inv = null

/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/burgeonet
	name = "gothic burgonet"
	desc = "A magnificent steel helmet, and the newest of the venerable armet's lineage. The intricate fluting serves as a clear sign of its \
	Grenzelhoftian heritage; ornate, but not obnoxiously so."
	item_state = "burgeonet"
	icon_state = "burgeonet"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/head/roguetown/helmet/sallet/burgeonet
	name = "gothic burgonet"
	desc = "A magnificent steel helmet, unburdening to one's guise. The intricate fluting serves as a clear sign of its \
	Grenzelhoftian heritage; ornate, but not obnoxiously so."
	item_state = "burgeonet_t"
	icon_state = "burgeonet_t"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/head/roguetown/helmet/sallet/visored/gothic
	name = "gothic sallet"
	desc = "An ornate steel sallet, and the most modern design of its kind. These helms are commonly worn by Grenzelhoft's knights, and \
	feature a much more aggressive shape and longer tail than sallets common of munition arms."
	item_state = "gsallet"
	icon_state = "gsallet"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/donator_gothic
	name = "gothic cuirass"
	desc = "A magnificent steel cuirass, assembled by an Azurian mastersmith. The intricate fluting and interlocked plates are clear \
	signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "gcuirass"
	icon_state = "gcuirass"

/obj/item/clothing/suit/roguetown/armor/plate/donator_gothic
	name = "gothic half-plate"
	desc = "A magnificent steel cuirass, fitted with tassets and assembled by an Azurian mastersmith. The intricate fluting \
	and interlocked plates are clear signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what \
	truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	item_state = "ghalfplate"
	icon_state = "ghalfplate"

/obj/item/clothing/suit/roguetown/armor/plate/full/donator_gothic
	name = "gothic plate armor"
	desc = "A magnificent set of steel plate armor, assembled by an Azurian mastersmith. The intricate fluting \
	and interlocked plates are clear signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what \
	truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	item_state = "gplate"
	icon_state = "gplate"

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/heavy/donator_gothic
	name = "gothic plate-and-maille"
	desc = "A magnificent steel cuirass, fitted atop a hauberk and assembled by an Azurian mastersmith. The intricate fluting \
	and interlocked plates are clear signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what \
	truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	item_state = "gcuirasshauberk"
	icon_state = "gcuirasshauberk"

/datum/crafting_recipe/roguetown/survival/gothicmailledhauberk
	name = "layer a gothic cuirass atop hauberk"
	result = list(/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/heavy/donator_gothic)
	reqs = list(/obj/item/clothing/suit/roguetown/armor/plate/cuirass/donator_gothic = 1,
				/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk = 1)
	craftdiff = 0
	req_table = TRUE
	bypass_dupe_test = TRUE

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/donator_gothic
	name = "gothic chestplate"
	desc = "A magnificent steel cuirass, assembled by an Azurian mastersmith. The intricate fluting and interlocked plates are clear \
	signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "gcuirass"
	icon_state = "gcuirass"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/ornate/donator_gothic
	name = "gothic chestplate"
	desc = "A magnificent ornate cuirass, assembled by an Azurian mastersmith. The intricate fluting and interlocked plates are clear \
	signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "gcuirass"
	icon_state = "gcuirass"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/donator_gothic
	name = "gothic cuirass"
	desc = "A magnificent fluted cuirass, assembled by an Azurian mastersmith. The intricate fluting and interlocked plates are clear \
	signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "gflutedcuirass"
	icon_state = "gflutedcuirass"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate/donator_gothic
	name = "gothic cuirass"
	desc = "A magnificent ornate cuirass, assembled by an Azurian mastersmith. The intricate fluting and interlocked plates are clear \
	signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "gpsycuirass"
	icon_state = "gpsycuirass"

/obj/item/clothing/suit/roguetown/armor/plate/fluted/donator_gothic_ornate
	name = "gothic half-plate"
	desc = "A magnificent ornate set of half-plated steel armor, assembled by an Azurian mastersmith. The intricate fluting and interlocked plates are clear \
	signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "gpsycuirass"
	icon_state = "gpsycuirass"

/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate/donator_gothic
	name = "gothic plate armor"
	desc = "A magnificent set of ornate plate armor, assembled by an Azurian mastersmith. The intricate fluting \
	and interlocked plates are clear signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what \
	truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	item_state = "gplate"
	icon_state = "gplate"

/obj/item/clothing/suit/roguetown/armor/plate/fluted/donator_gothic
	name = "gothic half-plate"
	desc = "A magnificent set of half-plated steel armor, assembled by an Azurian mastersmith. The intricate fluting \
	and interlocked plates are clear signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what \
	truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	item_state = "gflutedhalfplate"
	icon_state = "gflutedhalfplate"

/obj/item/clothing/suit/roguetown/armor/plate/fluted/ornate/donator_gothic
	name = "gothic half-plate"
	desc = "A magnificent set of half-plated ornate armor, assembled by an Azurian mastersmith. The intricate fluting \
	and interlocked plates are clear signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what \
	truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	item_state = "ghalfplate"
	icon_state = "ghalfplate"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate/donator_ornate
	name = "silvered gothic cuirass"
	desc = "A magnificent ornate cuirass, assembled by an Azurian mastersmith. The intricate fluting and interlocked plates are clear \
	signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "gflutedcuirass"
	icon_state = "gflutedcuirass"

/datum/crafting_recipe/roguetown/survival/ornatemailledhauberk
	name = "layer a silvered gothic cuirass atop hauberk"
	result = list(/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/heavy/donator_gothic)
	reqs = list(/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate/donator_ornate = 1,
				/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk = 1)
	craftdiff = 0
	req_table = TRUE
	bypass_dupe_test = TRUE

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/donator_gothic
	name = "gothic iron cuirass"
	desc = "A magnificent iron cuirass, assembled by an Azurian mastersmith. The intricate fluting and interlocked plates are clear \
	signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "igcuirass"
	icon_state = "igcuirass"

/obj/item/clothing/suit/roguetown/armor/plate/iron/donator_gothic
	name = "gothic iron half-plate"
	desc = "A magnificent iron cuirass, fitted with tassets and assembled by an Azurian mastersmith. The intricate fluting \
	and interlocked plates are clear signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what \
	truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "ighalfplate"
	icon_state = "ighalfplate"

/obj/item/clothing/suit/roguetown/armor/plate/full/iron/donator_gothic
	name = "gothic iron plate armor"
	desc = "A magnificent set of iron plate armor, assembled by an Azurian mastersmith. The intricate fluting \
	and interlocked plates are clear signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what \
	truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	item_state = "igplate"
	icon_state = "igplate"

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron/heavy/donator_gothic
	name = "gothic iron plate-and-maille"
	desc = "A magnificent iron cuirass, fitted atop a hauberk and assembled by an Azurian mastersmith. The intricate fluting \
	and interlocked plates are clear signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what \
	truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	item_state = "igcuirasshauberk"
	icon_state = "igcuirasshauberk"

/datum/crafting_recipe/roguetown/survival/gothicironmailledhauberk
	name = "layer a gothic iron cuirass atop hauberk"
	result = list(/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron/heavy/donator_gothic)
	reqs = list(/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/donator_gothic = 1,
				/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron = 1)
	craftdiff = 0
	req_table = TRUE
	bypass_dupe_test = TRUE

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/donator
	name = "steel heartplate"
	desc = "A curious - and particularly revealing - variant of a common cuirass. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "heartplates"
	icon_state = "heartplates"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/donator_girdle
	name = "steel plackart"
	desc = "A curious - and particularly revealing - variant of a common cuirass. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "plackarts"
	icon_state = "plackarts"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/donator_gothic
	name = "gothic fencing cuirass"
	desc = "A magnificent steel cuirass, assembled by an Azurian mastersmith. The intricate fluting and interlocked plates are clear \
	signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "gcuirass"
	icon_state = "gcuirass"

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/donator_cropped
	name = "low cut padded gambeson"
	desc = "A gambeson that's padded in the areas that matter, and trimmed down at the top and below by design to be more revealing and fitted to the body for more comfort."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "cropgambeson"
	icon_state = "cropgambeson"
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/suit/roguetown/armor/gambeson/donator_cropped
	name = "low cut gambeson"
	desc = "An ordinary gambeson, trimmed down at the top and below by design to be more revealing and fitted to the body for more comfort."
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	item_state = "cropgambeson"
	icon_state = "cropgambeson"
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/storage/belt/rogue/leather/donator
	name = "belt of caped leathers"
	desc = "A fine leather belt that's been decorated with a skirt of thin leather strips."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "leatherbases"
	icon_state = "leatherbases"

/obj/item/storage/belt/rogue/leather/donator_fur
	name = "belt of caped fur"
	desc = "A fine leather belt that's been decorated with a skirt of well-groomed fur."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "furbases"
	icon_state = "furbases"

/obj/item/storage/belt/rogue/leather/donator_steel
	name = "belt of maille"
	desc = "A fine leather belt that's been decorated with a skirt of steel chainmail."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "chainbases"
	icon_state = "chainbases"

/obj/item/storage/belt/rogue/leather/donator_iron
	name = "belt of iron maille"
	desc = "A fine leather belt that's been decorated with a skirt of iron chainmail."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "chainbasei"
	icon_state = "chainbasei"

/obj/item/storage/belt/rogue/leather/donator_bronze
	name = "belt of bronze maille"
	desc = "A fine leather belt that's been decorated with a skirt of bronze chainmail."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "chainbaseb"
	icon_state = "chainbaseb"

/obj/item/clothing/suit/roguetown/armor/plate/full/donator_triheartfelt
	name = "azurian plate armor"
	desc = "A complete set of Heartfeltian-styled plate armor, decorated with a furred coif and a silk robe that's been dyed with \
	dried azurosa powder. Most intimately associated with Azuria's diplomats and champions, these suits are traditionally restricted \
	to the battlefields of garish noble courtrooms and balls."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	item_state = "triheartfelt"
	icon_state = "triheartfelt"

/obj/item/clothing/wrists/roguetown/bracers/armharness
	name = "plate arm harness"
	desc = "A pair of interlocked steel plate arm harnesses, composed of pauldrons, rerebraces, couters, and vambraces - all snugly latched around the limb and secured to one another thanks to a series of leather straps, metal aglets, and sliding rivets. The engineering is so meticulous that flexibility of the limb is hardly impeded."
	item_state = "armharness"
	icon_state = "armharness"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/wrists/roguetown/bracers/iron/armharness
	name = "iron plate arm harness"
	desc = "A pair of interlocked iron plate arm harnesses, composed of pauldrons, rerebraces, couters, and vambraces - all snugly latched around the limb and secured to one another thanks to a series of leather straps, metal aglets, and sliding rivets. The engineering is so meticulous that flexibility of the limb is hardly impeded."
	item_state = "iarmharness"
	icon_state = "iarmharness"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/wrists/roguetown/bracers/bronze/armharness
	name = "bronze plate arm harness"
	desc = "A pair of interlocked bronze plate arm harnesses, composed of pauldrons, rerebraces, couters, and vambraces - all snugly latched around the limb and secured to one another thanks to a series of leather straps, metal aglets, and sliding rivets. The engineering is so meticulous that flexibility of the limb is hardly impeded."
	item_state = "barmharness"
	icon_state = "barmharness"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/wrists/roguetown/bracers/aalloy/armharness
	name = "decrepit plate arm harness"
	desc = "A frayed pair of interlocked bronze plate arm harnesses, composed of pauldrons, rerebraces, couters, and vambraces - all snugly latched around the limb and secured to one another thanks to a series of leather straps, metal aglets, and sliding rivets. The engineering is so meticulous that flexibility of the limb is hardly impeded."
	item_state = "aarmharness"
	icon_state = "aarmharness"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/wrists/roguetown/bracers/paalloy/armharness
	name = "ancient plate arm harness"
	desc = "A polished pair of interlocked gilbranze plate arm harnesses, composed of pauldrons, rerebraces, couters, and vambraces - all snugly latched around the limb and secured to one another thanks to a series of leather straps, metal aglets, and sliding rivets. The engineering is so meticulous that flexibility of the limb is hardly impeded."
	item_state = "aarmharness"
	icon_state = "aarmharness"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/head/roguetown/decoration
	armor = null

/obj/item/clothing/head/roguetown/decoration/orle
	name = "noble striped decoration"
	desc = "A delicate weaving of colored fabric, intended to be worn atop a helmet; a touch of elegance, indiscriminate of the alloy."
	item_state = "d_stripes" //Originally found in icons/roguetown/topadd/johnie/noldor.dmi. Full credit to Johnie, who - from what I might guess - was a very early contributor to Roguetown. Hi!
	icon_state = "d_stripes" //Hatcheted implementation. If someone ever finds out how to use onmob offsets, use the sprites in onmob/donor_clothes with an offset of +7 Y instead.
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	worn_offsets = list("x" = 0, "y" = 7) // Allows for dynamic offsets, so that headpieces normally requiring a 64x .dmi can fit in a 32x .dmi.
	color = null

/obj/item/clothing/head/roguetown/decoration/orle/donator_oathkeeper
	name = "oathkeeper's noble decoration"
	desc = "A delicate weaving of colored fabric, intended to be worn atop a helmet; a touch of elegance, indiscriminate of the alloy. This weave is crested with a \
	golden winged shield; an unofficial coat-of-arms used to represent Azuria's many noble houses. To wear such garments is to command respect from those that've come after you; hopefully, not undue."
	item_state = "d_oathtaker"
	icon_state = "d_oathtaker"
	worn_offsets = list("x" = 0, "y" = 7) // X is a horizontal offset, Y is a vertical offset. In this case, it's offset to be seven pixels north.
	alternate_worn_layer = 8.9

/obj/item/clothing/head/roguetown/decoration/orle/donator_oathkeeper/crest
	name = "oathkeeper's noble crest"
	desc = "A decoration that takes the form of a golden winged shield; an unofficial coat-of-arms used to represent Azuria's many noble houses. To wear such garments is to command respect from those that've come after you; hopefully, not undue."
	item_state = "d_oathtaker_lone"
	icon_state = "d_oathtaker_lone"

/obj/item/clothing/head/roguetown/decoration/orle/donator_dyeable
	name = "orle"
	desc = "A delicate weaving of striped fabric, intended to be dyed in contrasting colors and worn atop a helmet. Perfect for tournaments."
	item_state = "orle"
	icon_state = "orle"
	detail_tag = "_detail"
	altdetail_tag = "_detailalt"
	detail_color = CLOTHING_SCARLET
	altdetail_color = CLOTHING_AZUROSA

/obj/item/clothing/head/roguetown/decoration/orle/donator_dyeable/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/head/roguetown/decoration/orle/donator_dyeable/update_icon()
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

/obj/item/clothing/head/roguetown/decoration/greatplume
	name = "helmet's greatplume"
	desc = "A magnificent plume, intended to be worn atop a helmet; a touch of flamboyance, indiscriminate of the alloy."
	item_state = "greatplume" //Won't look perfect on some helmets (due to the lack of direction-specific clipping), but it'll do.
	icon_state = "greatplume"
	slot_flags = ITEM_SLOT_HEAD //Not designed to be worn outside of a helmet's cosmetic inventory. Going to see how this goes.
	icon = 'icons/roguetown/clothing/object/head.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head.dmi'
	worn_offsets = list("x" = 0, "y" = 2)
	color = null

/obj/item/clothing/head/roguetown/decoration/greatplume/otavan
	color = CLOTHING_OTAVAN_ORANGE

/obj/item/clothing/head/roguetown/decoration/featherplume
	name = "helmet's featherplume"
	desc = "A resplendent plume, intended to be worn atop a helmet; a touch of flamboyance, indiscriminate of the alloy."
	item_state = "pplume"
	icon_state = "pplume"
	icon = 'icons/roguetown/clothing/object/head.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head.dmi'
	slot_flags = ITEM_SLOT_HEAD
	worn_offsets = list("x" = 0, "y" = 5)
	color = null
	detail_tag = "_detail"
	detail_color = CLOTHING_WHITE

/obj/item/clothing/head/roguetown/decoration/featherplume/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/head/roguetown/decoration/featherplume/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/head/roguetown/decoration/featherplume/otavan
	color = CLOTHING_OTAVAN_BLUE
	detail_color = CLOTHING_OTAVAN_ORANGE

/obj/item/clothing/head/roguetown/decoration/crestplume
	name = "helmet's crestplume"
	desc = "An excellent plume, intended to be worn atop a helmet; a touch of flamboyance, indiscriminate of the alloy."
	item_state = "cplume" //Won't look perfect on some helmets (due to the lack of direction-specific clipping), but it'll do.
	icon_state = "cplume"
	icon = 'icons/roguetown/clothing/object/head.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head.dmi'
	slot_flags = ITEM_SLOT_HEAD //Not designed to be worn outside of a helmet's cosmetic inventory. Going to see how this goes.
	worn_offsets = list("x" = 0, "y" = 7)
	color = null

/obj/item/clothing/cloak/tabard/stabard/donator_shoulderguard
	name = "ecranche"
	desc = "An alloyed shoulderguard, strapped to the shoulder. While traditionally fielded in tournaments to serve as protective targets for \
	jousts on saigaback, it isn't uncommon to see them fielded in battle as well - though the effectiveness is dubious, at best."
	item_state = "shoulderguard"
	icon_state = "shoulderguard"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	color = null
	custom_design = TRUE
	body_parts_covered = CHEST
	slot_flags = ITEM_SLOT_HEAD | ITEM_SLOT_CLOAK
	storage = null
	grid_width = 32
	grid_height = 32

/obj/item/clothing/cloak/tabard/stabard/donator_oathkeeper
	name = "oathkeeper's noble surcoat"
	icon_state = "oa_fancy_short"
	icon_state = "oa_fancy_short"
	desc = "An elegant surcoat, toned in cadence with the unofficial coat-of-arms that's used to represent Azuria's many noble houses. One shoulder is decorated with a golden-laced \
	sleeve, while the other supports a small ecranche. To wear such garments is to command respect from those that've come after you; hopefully, not undue."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	color = null
	custom_design = TRUE

/obj/item/clothing/cloak/tabard/stabard/surcoat/donator_oathkeeper
	name = "oathkeeper's noble jupon"
	icon_state = "oa_fancy_long"
	icon_state = "oa_fancy_long"
	desc = "An elegant jupon, toned in cadence with the unofficial coat-of-arms that's used to represent Azuria's many noble houses. One shoulder is decorated with a golden-laced \
	sleeve, while the other supports a small ecranche. To wear such garments is to command respect from those that've come after you; hopefully, not undue."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	color = null
	custom_design = TRUE

/obj/item/clothing/mask/rogue/facemask/donator
	name = "jade halfmask"
	desc = "An intimidating mandible, chiseled from jade and decorated with indeterminable alloys. It is smiling back at you with eternal malice."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "elegantjademask"
	item_state = "elegantjademask"
	smeltresult = /obj/item/ingot/jadeslag

/obj/item/clothing/mask/rogue/facemask/steel/donator
	name = "jade halfmask"
	desc = "An intimidating mandible, chiseled from jade and decorated with indeterminable alloys. It is smiling back at you with eternal malice."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "elegantjademask"
	item_state = "elegantjademask"
	smeltresult = /obj/item/ingot/jadeslag

/obj/item/clothing/mask/rogue/facemask/bronze/donator
	name = "jade halfmask"
	desc = "An intimidating mandible, chiseled from jade and decorated with indeterminable alloys. It is smiling back at you with eternal malice."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "elegantjademask"
	item_state = "elegantjademask"
	smeltresult = /obj/item/ingot/jadeslag

/obj/item/clothing/mask/rogue/facemask/carved/jademask/donator
	name = "jade halfmask"
	desc = "An intimidating mandible, chiseled from jade and decorated with indeterminable alloys. It is smiling back at you with eternal malice."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "elegantjademask"
	item_state = "elegantjademask"
	smeltresult = /obj/item/ingot/jadeslag

/obj/item/clothing/suit/roguetown/shirt/doublet
	name = "doublet"
	desc = "A snug-fitting tunic, favored by Azurians during the chillier daes of autumn."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	icon_state = "doublet"
	item_state = "doublet"
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	body_parts_covered = CHEST|VITALS

/obj/item/clothing/suit/roguetown/shirt/apothshirt/donator
	name = "doublet"
	desc = "A snug-fitting tunic, favored by Azurians during the chillier daes of autumn. It has been dyed with a pale, green tone."

/obj/item/clothing/cloak/donator_greatcoat
	name = "greatcoat"
	desc = "A product of fashionable apparel originating from the Island Nation of Etrusca's Tailor Society. Popularized by renowned \
	duelists, privateers, and the likes of Etrusca all over. It now has been seen in the hands of many others across Psydonia."
	icon_state = "greatcoat"
	item_state = "greatcoat"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	color = null
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = FALSE
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK|ITEM_SLOT_BACK_R
	flags_inv = HIDEBOOB
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 1
	var/flipped = FALSE

/obj/item/clothing/cloak/donator_greatcoat/MiddleClick(mob/user)
	return

/obj/item/clothing/cloak/donator_greatcoat/attack_right(mob/user)
	if(!flipped)
		icon_state += "alt"
		flipped = TRUE
		flags_inv = null
	else
		icon_state = initial(icon_state)
		flipped = FALSE
	user.regenerate_icons()

/obj/item/clothing/cloak/donator_greatcoat/dyeable
	name = "greatcoat"
	icon_state = "dgreatcoat"
	item_state = "dgreatcoat"
	detail_tag = "_detail"
	detail_color = CLOTHING_WHITE

/obj/item/clothing/cloak/donator_greatcoat/dyeable/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/cloak/donator_greatcoat/dyeable/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/mask/rogue/spectacles/iron/drow
	name = "skikuldic-framed goggles"
	desc = "Spectacles with double-layered lenses, wide enough to bring focus to even the most minute details in darkened workshops."
	icon_state = "dgoggles"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	smeltresult = /obj/item/ingot/drow
	armor = null

/obj/item/clothing/head/roguetown/shawl/donator
	name = "scarfed shawl"
	desc = "Keeps the hair in check, and looks proper."
	icon_state = "clothheadveil"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/head/roguetown/helmet/heavy/barbute/avantyne
	name = "avantyne-threaded barbute"
	desc = "A barbute that seems to be more avantyne than steel. Some might assume that the presence of yet-uncovered steel means this helmet \
	can be saved, but rest assured.. </br> <font color='FF0000'>..that it has already been corrupted from the inside-out.</font>"
	icon_state = "dakken_zizhelm"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/head/roguetown/helmet/heavy/barbute/avantyne/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/head/roguetown/roguehood/shadedhat
	name = "shaded hat"
	desc = "A friend to travelers across antique and distant lands; the sort where Astrata's light is bright enough to blind the unprepared, specifically."
	color = null
	icon_state = "shadedhat"
	item_state = "shadedhat"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	body_parts_covered = HEAD|HAIR
	block2add = null
	flags_inv = HIDEHAIR

/obj/item/clothing/head/roguetown/roguehood/shadedhat/attackby(obj/item/W, mob/living/user, params)
	..()
	if(istype(W, /obj/item/natural/fur) && !detail_tag)
		var/choice = tgui_input_list(user, "Choose a color.", "Fur", COLOR_MAP)
		detail_color = COLOR_MAP[choice]
		detail_tag = "_detail"
		user.visible_message(span_warning("[user] adds [W] to [src]."))
		user.transferItemToLoc(W, src, FALSE, FALSE)
		update_icon()
		if(loc == user && ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_head()
	if(istype(W, /obj/item/natural/cloth) && !altdetail_tag)
		var/choice = tgui_input_list(user, "Choose a color.", "Cloth", COLOR_MAP)
		detail_color = COLOR_MAP[choice]
		detail_tag = "_detailalt"
		user.visible_message(span_warning("[user] adds [W] to [src]."))
		user.transferItemToLoc(W, src, FALSE, FALSE)
		update_icon()
		if(loc == user && ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_head()

/obj/item/clothing/head/roguetown/roguehood/shadedhat/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[get_detail_state(icon_state)][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)
	if(get_altdetail_tag())
		var/mutable_appearance/pic2 = mutable_appearance(icon, "[get_detail_state(icon_state)][altdetail_tag]")
		pic2.appearance_flags = RESET_COLOR
		if(get_altdetail_color())
			pic2.color = get_altdetail_color()
		add_overlay(pic2)

/obj/item/clothing/head/roguetown/roguehood/shadedhat/dyeable
	icon_state = "dshadedhat"
	item_state = "dshadedhat"

/obj/item/storage/backpack/rogue/backpack/donator_beltpack
	name = "belted backpack"
	desc = "A backpack that is neither worn on the back, nor happens to function as a belt. It certainly beats dealing with more shoulder-strain, however."
	icon_state = "beltedpackl"
	item_state = "beltedpackl"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/wrists/roguetown/bracers/donator_decapauldron
	name = "decablessed pauldrons"
	desc = "Oversized blessed steel pauldrons that protect the forearms and upper-arms. Surprisingly protective and regal, but heavy...!"
	item_state = "decapauldron"
	icon_state = "decapauldron"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/wrists/roguetown/bracers/donator_steelpauldron
	name = "steel pauldrons"
	desc = "Oversized steel pauldrons that protect the forearms and upper-arms. Surprisingly protective and durable, but heavy...!"
	item_state = "steelpauldron"
	icon_state = "steelpauldron"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/suit/roguetown/armor/gambeson/donator_arming
	name = "jacketed gambeson"
	icon_state = "darming_grey"
	item_state = "darming_grey"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/suit/roguetown/armor/gambeson/donator_arming/attack_right(mob/user)
	if(!shiftable)
		return
	if(shifted)
		if(alert(user, "Would you like to wear your jacketed gambeson normally? This restores the new greyscaled style.",, "Yes", "No") != "No")
			icon_state = "darming_grey"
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
		if(alert(user, "Would you like to wear your jacketed gambeson traditionally? This restores the original coloration.",, "Yes", "No") != "No")
			icon_state = "darming"
			color = null
			update_icon()
			shifted = TRUE
			if(user)
				if(ishuman(user))
					var/mob/living/carbon/H = user
					H.update_inv_shirt()
					H.update_inv_armor()
			return

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/donator_arming
	name = "heavy jacketed gambeson"
	icon_state = "darming_grey"
	item_state = "darming_grey"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/donator_arming/attack_right(mob/user)
	if(!shiftable)
		return
	if(shifted)
		if(alert(user, "Would you like to wear your heavy jacketed gambeson normally? This restores the new greyscaled style.",, "Yes", "No") != "No")
			icon_state = "darming_grey"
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
		if(alert(user, "Would you like to wear your heavy jacketed gambeson traditionally? This restores the original coloration.",, "Yes", "No") != "No")
			icon_state = "darming"
			color = null
			update_icon()
			shifted = TRUE
			if(user)
				if(ishuman(user))
					var/mob/living/carbon/H = user
					H.update_inv_shirt()
					H.update_inv_armor()
			return

/obj/item/clothing/suit/roguetown/armor/gambeson/light/donator_arming
	name = "light jacketed gambeson"
	icon_state = "darming_grey"
	item_state = "darming_grey"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/suit/roguetown/armor/gambeson/donator_jacket
	name = "jacketed gambeson"
	icon_state = "djacket_grey"
	item_state = "djacket_grey"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/suit/roguetown/armor/gambeson/donator_jacket/attack_right(mob/user)
	if(!shiftable)
		return
	if(shifted)
		if(alert(user, "Would you like to wear your jacketed gambeson normally? This restores the new greyscaled style.",, "Yes", "No") != "No")
			icon_state = "djacket_grey"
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
		if(alert(user, "Would you like to wear your jacketed gambeson traditionally? This restores the original coloration.",, "Yes", "No") != "No")
			icon_state = "djacket"
			color = null
			update_icon()
			shifted = TRUE
			if(user)
				if(ishuman(user))
					var/mob/living/carbon/H = user
					H.update_inv_shirt()
					H.update_inv_armor()
			return

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/donator_jacket
	name = "heavy jacketed gambeson"
	icon_state = "djacket_grey"
	item_state = "djacket_grey"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/donator_jacket/attack_right(mob/user)
	if(!shiftable)
		return
	if(shifted)
		if(alert(user, "Would you like to wear your heavy jacketed gambeson normally? This restores the new greyscaled style.",, "Yes", "No") != "No")
			icon_state = "djacket_grey"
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
		if(alert(user, "Would you like to wear your heavy jacketed gambeson traditionally? This restores the original coloration.",, "Yes", "No") != "No")
			icon_state = "djacket"
			color = null
			update_icon()
			shifted = TRUE
			if(user)
				if(ishuman(user))
					var/mob/living/carbon/H = user
					H.update_inv_shirt()
					H.update_inv_armor()
			return

/obj/item/clothing/suit/roguetown/armor/gambeson/light/donator_jacket
	name = "light jacketed gambeson"
	icon_state = "djacket_grey"
	item_state = "djacket_grey"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/head/roguetown/helmet/heavy/knight/rockhill
	name = "knight-errant's armet"
	desc = "Originating in Rockhill's armories, this particular helmet - truthfully closer to a burgonet than an armet - was borne to further \
	plate its men-at-arms against rising perils. A wider visor offers better vision in a torch-snuffed street, and small studs along the neckguard \
	allow for it to be scarfed with ducal colors."
	icon_state = "rockhillarmet"
	item_state = "rockhillarmet"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/head/roguetown/helmet/heavy/knight/rockhill/attackby(obj/item/W, mob/living/user, params)
	..()
	if(istype(W, /obj/item/natural/cloth) && !altdetail_tag)
		var/choicealt = tgui_input_list(user, "Choose a color.", "Scarf", COLOR_MAP + GLOB.pridelist)
		user.visible_message(span_warning("[user] adds [W] to [src]."))
		user.transferItemToLoc(W, src, FALSE, FALSE)
		altdetail_color = COLOR_MAP[choicealt]
		altdetail_tag = "_detailalt"
		update_icon()
		if(loc == user && ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_head()

/obj/item/clothing/head/roguetown/helmet/heavy/knight/rockhill/iron
	name = "knight-errant's armet"
	desc = "Originating in Rockhill's armories, this particular helmet - truthfully closer to a burgonet than an armet - was borne to further \
	plate its men-at-arms against rising perils. A wider visor offers better vision in a torch-snuffed street, and small studs along the neckguard \
	allow for it to be scarfed with ducal colors."
	icon_state = "irockhillarmet"
	item_state = "irockhillarmet"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	smeltresult = /obj/item/ingot/iron
	max_integrity = ARMOR_INT_HELMET_HEAVY_IRON

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/heavy/rockhill
	name = "jacketed plate-and-maille"
	desc = "A maille-aketon of steel, comfortably fitted beneath a matching cuirass and a thick clothspun jacket. Originating from Rockhill's \
	armories, this slightly-less-expensive alternative to plate armor was fashioned to ensure every man-at-arms could stand and face the fief's \
	rising perils. The fabric can be dyed in ducal colors, to avert cases of 'friendly fireballing'."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	icon_state = "rockhillmaille"
	item_state = "rockhillmaille"
	detail_tag = "_detail"
	detail_color = COLOR_WHITE

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/heavy/rockhill/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/heavy/rockhill/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron/heavy/rockhill
	name = "jacketed iron plate-and-maille"
	desc = "A maille-aketon of iron, comfortably fitted beneath a matching cuirass and a thick clothspun jacket. Originating from Rockhill's \
	armories, this slightly-less-expensive alternative to plate armor was fashioned to ensure every man-at-arms could stand and face the fief's \
	rising perils. The fabric can be dyed in ducal colors, to avert cases of 'friendly fireballing'."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	icon_state = "irockhillmaille"
	item_state = "irockhillmaille"
	detail_tag = "_detail"
	detail_color = COLOR_WHITE

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron/heavy/rockhill/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron/heavy/rockhill/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/rogueweapon/huntingknife/idagger/steel/donator
	name = "cackledagger"
	desc = "A curious iteration of the steel dagger, fitted with a wooden handle that's been carved in mimicry of a certain anatomical feature. While \
	no one's quite sure as to where this design originated from, one thing's clear; it's not fit to be wielded by the faint-hearted."
	icon_state = "bollockdagger"
	sheathe_icon = "bollockdagger"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/huntingknife/idagger/steel/decorated/donator
	name = "decorated cackledagger"
	desc = "A decorated iteration of the steel dagger, fitted with a wooden handle that's been carved in mimicry of a certain anatomical feature. While \
	no one's quite sure as to where this design originated from, one thing's clear; it's not fit to be wielded by the faint-hearted."
	icon_state = "decbollockdagger"
	sheathe_icon = "decbollockdagger"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/example/donator_longsword
	name = "elegant longsword"
	desc = "A lethal and perfectly balanced weapon, endowed with regional flair. The longsword is the protagonist of endless tales and myths \
	all across Psydonia, seen in the hands of noblemen and an ever-decreasing quantity of master duelists. \
	It has great cultural significance in the empires of Grenzelhoft and Etrusca, where legendary swordsmen \
	have created and perfected many fighting techniques of todae."
	icon_state = "longswordalt"
	sheathe_icon = "longswordalt"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/stoneaxe/woodcut/steel/donator_elegant
	name = "elegant axe"
	desc = "An elegant axe for an elegant wielder."
	icon_state = "donator_axe"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/stoneaxe/battle/donator_elegant
	name = "elegant battle axe"
	desc = "An elegant battle axe for an elegant wielder."
	icon_state = "donator_battleaxe"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/mace/steel/donator_elegant
	name = "elegant mace"
	desc = "An elegant mace for an elegant wielder."
	icon_state = "donator_mace"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/mace/steel/silver/donator_elegant
	name = "elegant bar mace"
	desc = "An elegant bar mace for an elegant wielder."
	icon_state = "donator_barmace"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/mace/warhammer/steel/donator_elegant
	name = "elegant warhammer"
	desc = "An elegant warhammer for an elegant wielder."
	icon_state = "donator_hammer"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/flail/sflail/donator_elegant
	name = "elegant flail"
	desc = "An elegant flail for an elegant wielder."
	icon_state = "donator_flail"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/huntingknife/idagger/steel/donator_elegant
	name = "elegant dagger"
	desc = "An elegant dagger for an elegant wielder."
	icon_state = "donator_dagger"
	sheathe_icon = "donator_dagger"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/huntingknife/idagger/steel/decorated/donator_elegant
	name = "elegantly decorated dagger"
	desc = "An elegantly decorated dagger for an elegantly decorated wielder."
	icon_state = "donator_decdagger"
	sheathe_icon = "donator_decdagger"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/sword/sabre/dec/donator_elegant
	name = "elegantly decorated sabre"
	desc = "An elegantly decorated sabre for an elegantly decorated wielder."
	icon_state = "donator_decsabre"
	sheathe_icon = "donator_decsword"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/katar/donator_elegant
	name = "elegant handblade"
	desc = "An elegant handblade for an elegant wielder."
	icon_state = "donatorkatarclaw"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/sword/donator_elegant
	name = "elegant sword"
	desc = "An elegant sword for an elegant wielder."
	icon_state = "donator_sword"
	sheathe_icon = "donator_sword"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/sword/decorated/donator_elegant
	name = "elegantly decorated sword"
	desc = "An elegantly decorated sword for an elegantly decorated wielder."
	icon_state = "donator_decsword"
	sheathe_icon = "donator_decsword"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/sword/short/donator_elegant
	name = "elegant shortsword"
	desc = "An elegant shortsword for an elegant wielder."
	icon_state = "donator_messer"
	sheathe_icon = "donator_messer"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/sword/short/messer/donator_elegant
	name = "elegant messer"
	desc = "An elegant messer for an elegant wielder."
	icon_state = "donator_messer"
	sheathe_icon = "donator_messer"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/sword/sabre/donator_elegant
	name = "elegant sabre"
	desc = "An elegant sabre for an elegant wielder."
	icon_state = "donator_sabre"
	sheathe_icon = "donator_sabre"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/halberd/donator_elegant
	name = "elegant halberd"
	desc = "An elegant halberd for an elegant wielder."
	icon_state = "donator_halberd"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/sword/long/ap/donator_elegant
	name = "elegant stecher"
	desc = "An elegant armor-piercing longsword for an elegant wielder."
	icon_state = "donatorestoc"
	sheathe_icon = "donatorestoc"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/estoc/donator_elegant
	name = "elegant estoc"
	desc = "An elegant estoc for an elegant wielder."
	icon_state = "donatorestoc"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/spear/lance/donator_elegant
	name = "elegant lance"
	desc = "An elegant lance for an elegant wielder."
	icon_state = "donator_lance"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/eaglebeak/donator_elegant
	name = "elegant polehammer"
	desc = "An elegant polehammer for an elegant wielder."
	icon_state = "donator_eaglebeak"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/greataxe/steel/donator_elegant
	name = "elegant greataxe"
	desc = "An elegant greataxe for an elegant wielder."
	icon_state = "donator_greataxe"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/sword/rapier/donator_elegant
	name = "elegant rapier"
	desc = "An elegant rapier for an elegant wielder."
	icon_state = "donatorrapier"
	sheathe_icon = "donatorrapier"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/sword/rapier/dec/donator_elegant
	name = "elegantly decorated rapier"
	desc = "An elegant rapier for an elegantly decorated wielder."
	icon_state = "donatordecrapier"
	sheathe_icon = "decrapier"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/sword/long/donator_elegant
	name = "elegant longsword"
	desc = "An elegant longsword for an elegant wielder."
	icon_state = "donatorlongsword"
	sheathe_icon = "donatorlongsword"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/woodstaff/quarterstaff/steel/donator_elegant
	name = "elegant quarterstaff"
	desc = "An elegant quarterstaff for an elegant wielder."
	icon_state = "quarterstaff_donator"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/sword/long/dec/donator_elegant
	name = "elegantly decorated longsword"
	desc = "An elegantly decorated longsword for an elegantly decorated wielder."
	icon_state = "donatordeclongsword"
	sheathe_icon = "donatordeclongsword"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/spear/boar/donator_elegant
	name = "elegant spear"
	desc = "An elegant spear for an elegant wielder."
	icon_state = "donatorspear"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/spear/psyspear/old/donator_elegant
	name = "elegant winged spear"
	desc = "An elegant winged spear for an elegant wielder."
	icon_state = "donatorspear"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE
	color = null

/obj/item/rogueweapon/mace/goden/steel/donator_elegant
	name = "elegant grand mace"
	desc = "Good morrow, sire."
	icon_state = "donatorgmace"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/shield/tower/metal/donator_elegant
	name = "elegant kite shield"
	desc = "An elegant kite shield for an elegant wielder."
	icon_state = "donatorsh"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/shield/tower/metal/woad
	name = "\improper Rossan shield"
	desc = "A shield designed and used by the peoples of Rosa and Eveswood. These kite shields bear the green of Black Oak cloaks \
	and are made of a solid and hardy wood, specially prepared for this."
	icon_state = "woadsh"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	possible_item_intents = list(SHIELD_BASH, SHIELD_BLOCK, SHIELD_SMASH)
	attacked_sound = list('sound/combat/parry/shield/towershield (1).ogg','sound/combat/parry/shield/towershield (2).ogg','sound/combat/parry/shield/towershield (3).ogg')
	parrysound = list('sound/combat/parry/shield/towershield (1).ogg','sound/combat/parry/shield/towershield (2).ogg','sound/combat/parry/shield/towershield (3).ogg')

/obj/item/clothing/gloves/roguetown/knuckles/donator_elegant
	name = "elegant knuckles"
	desc = "An elegant pair of knuckledusters for an elegant wielder."
	icon_state = "donator_knuckle"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/greatsword/donator_elegant
	name = "elegant greatsword"
	desc = "An elegant greatsword for an elegant wielder."
	icon_state = "donatorgreatsword"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/greatsword/grenz/donator_elegant
	name = "elegant zweihander"
	desc = "An elegant zweihander for an elegant wielder."
	icon_state = "donatorgreatsword"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/sword/long/exe/donator_elegant
	name = "elegant executioner's sword"
	desc = "An elegant executioner's sword for an elegant headsman."
	icon_state = "donatorexesword"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/flail/peasantwarflail/iron/donator_elegant
	name = "elegant greatflail"
	desc = "An elegant greatflail for an elegant wielder."
	icon_state = "donatorgreatflail"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/contraption/linker/mace/big/steel/donator_elegant
	name = "elegant wrench"
	desc = "An elegant wrench for an elegant artificer."
	icon_state = "donatorwrench"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/example/donator_elegant_whip
	name = "elegant whip"
	desc = "An elegant whip for an elegant wielder."
	icon_state = "donator_whip"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/example/donator_elegant_urumi
	name = "elegant urumi"
	desc = "An elegant urumi for an elegant wielder."
	icon_state = "donator_urumi"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/example/donator_imbuedlongsword
	name = "imbued longsword"
	desc = "A lethal and perfectly balanced weapon, imbued with decorative flair. The longsword is the protagonist of endless tales and myths \
	all across Psydonia, seen in the hands of noblemen and an ever-decreasing quantity of master duelists. \
	It has great cultural significance in the empires of Grenzelhoft and Etrusca, where legendary swordsmen \
	have created and perfected many fighting techniques of todae."
	icon_state = "longswordaltred"
	sheathe_icon = "longswordaltred"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/sword/donator_smallsword
	name = "smallsword"
	desc = "A thinner and lighter relative to the rapier, oft-carried upon the hips of nobility as a sidearm for the courts. Don't mistake the \
	sleekness, however; it's still an armor-piercing length of steel, at the end of the dae."
	icon_state = "smallsword"
	sheathe_icon = "smallsword"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	dropshrink = null
	max_blade_int = 230
	possible_item_intents = list(/datum/intent/sword/thrust/rapier, /datum/intent/sword/cut/rapier, /datum/intent/sword/thrust/rapier/lunge)
	gripped_intents = null
	special = /datum/special_intent/piercing_lunge
	parrysound = list(
		'sound/combat/parry/bladed/bladedthin (1).ogg',
		'sound/combat/parry/bladed/bladedthin (2).ogg',
		'sound/combat/parry/bladed/bladedthin (3).ogg',
		)
	swingsound = BLADEWOOSH_SMALL
	minstr = 6
	wdefense = 7
	wbalance = WBALANCE_SWIFT

/obj/item/rogueweapon/example/donator_grenzshortsword
	name = "katzbalger"
	desc = "A wide-bladed shortsword with a winding handguard, not unlike a rapier in terms of presentation. Famously carried on the hips \
	of Grenzelhoftian mercenaries and career-soldiers, yet seldom drawn."
	icon_state = "katzbalger"
	sheathe_icon = "katzbalger"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/example/woadblade
	name = "heirloom woadblade"
	desc = "Ancient Lyving-Woad, these blades were long abandoned in favour of easier produced steel. Yet the few remnants of these Rossan blades \
	are no less lethal. Solid lyving oak grows 'long the handle and into the form of a solid cleaver. Its blade abounds with the druidic magicks that brought it life."
	icon_state = "woadblade"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/donator
	name = "steel heartplate"
	desc = "A curious - and particularly revealing - variant of a common cuirass. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "heartplates"
	icon_state = "heartplates"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/donator_girdle
	name = "steel plackart"
	desc = "A curious - and particularly revealing - variant of a common cuirass. It's said that the intentionally provocative design \
	excels at diverting strikes that'd otherwise pierce the wearer's unprotected regions."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "plackarts"
	icon_state = "plackarts"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/donator_gothic
	name = "gothic cuirass"
	desc = "A magnificent steel cuirass, assembled by an Azurian mastersmith. The intricate fluting and interlocked plates are clear \
	signs of its Grenzelhoftian heritage; expensive, but second-to-none when it comes to what truly matters in life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "gcuirass"
	icon_state = "gcuirass"

// Donor Items, Specific.
	// Like before, these are specifically locked to a CKEY (or series of CKEYs).
	// These should be kept exclusive to a reasonable degree. Any modifications to these items should be prefaced by talking to the CKEY(s) they're attached to, first.

// Plexiant
/obj/item/rogueweapon/sword/rapier/aliseo
	name = "Rapier di Aliseo"
	desc = "A rapier of sporting a steel blade and decorative silver-plating. Elaborately designed in classic intricate yet functional Etrucian style, the pommel appears to be embedded with a cut emerald with a family crest engraved in the fine leather grip of the handle."
	icon_state = "plex"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

// Ryebread
/obj/item/rogueweapon/estoc/worttrager
	name = "Wortträger"
	desc = "An imported Grenzelhoftian panzerstecher, a superbly crafted implement devoid of armory marks- merely bearing a maker's mark and the Zenitstadt seal. This one has a grip of walnut wood, and a pale saffira set within the crossguard. The ricasso is engraved with Ravoxian scripture."
	icon_state = "mansa"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

// Srusu
/obj/item/clothing/suit/roguetown/shirt/dress/emerald
	name = "emerald dress"
	desc = "A silky smooth emerald-green dress, only for the finest of ladies."
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR	//Goes either slot, no armor on it after all.
	icon_state = "laciedress"
	sleevetype = "laciedress"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/head/roguetown/circlet/saffiratiara
	name = "saffira encrusted tiara"
	desc = "An ornate gold tiara, inset with a Saffira in its peak."
	icon_state = "eekasqueak"
	item_state = "eekasqueak"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

// Funkymonke
/obj/item/clothing/suit/roguetown/shirt/dress/funkydress
	name = "padded dress"
	desc = "A trimmed down version of a would be protective dress."
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	icon_state = "funkydress"
	sleevetype = "funkydress"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

// Lucine
/obj/item/clothing/suit/roguetown/shirt/dress/silkdress/steward/donator_fregian_mage
	name = "violet silk gown"
	desc = "A gown of deep violet silk, seamed in silver thread, with a slate yoke rising to a high collar."
	icon_state = "raina_dress"
	item_state = "raina_dress"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/head/roguetown/donator_scholar_beret
	name = "scholar's beret"
	desc = "A flat-crowned beret of deep violet wool, banded in pale silver, with a silver tassel hanging at the back."
	icon_state = "scholar_beret"
	item_state = "scholar_beret"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sewrepair = TRUE

/obj/item/clothing/suit/roguetown/shirt/undershirt/donator_scholar_top
	name = "scholar's blouse and corset"
	desc = "A white blouse with elbow-length sleeves and a violet bow at the throat, laced under a black corset threaded with silver. It is cut so close that the buttons look braced for the worst, and one has to wonder how anyone ever got into it."
	icon_state = "scholar_top"
	item_state = "scholar_top"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR

/obj/item/storage/belt/rogue/leather/donator_scholar_skirt
	name = "scholar's skirt"
	desc = "A close-cut black skirt, belted at the waist with a narrow band of violet."
	icon_state = "scholar_skirt"
	item_state = "scholar_skirt"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/gloves/roguetown/fingerless/donator_scholar_gloves
	name = "scholar's gloves"
	desc = "Snug violet gloves that fit close to the hand."
	icon_state = "scholar_gloves"
	item_state = "scholar_gloves"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/shoes/roguetown/boots/leather/donator_scholar_boots
	name = "scholar's boots"
	desc = "Violet boots with silver at the cuff and a black toe cap."
	icon_state = "scholar_boots"
	item_state = "scholar_boots"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

// Strudle
/obj/item/clothing/cloak/tabard/stabard/surcoat/sofiavest
	name = "grenzelhoftian mages vest"
	desc = "A vest often worn by those of the Grenzelhoftian mages college."
	icon_state = "sofiavest"
	item_state = "sofiavest"
	sleevetype = "sofiavest"
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_CLOAK|ITEM_SLOT_ARMOR
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	flags_inv = HIDEBOOB
	color = null
	nodismemsleeves = TRUE // prevents sleeves from being torn

/obj/item/clothing/cloak/templar/xylixian/faux
	name = "xylixian fasching leotard"
	desc = "Look at you! Swing and Jingle your hips, maybe even crack some whips. Today is going to be a fun day!"
	icon_state = "fauxoutfit"
	item_state = "fauxoutfit"
	alternate_worn_layer = TABARD_LAYER
	boobed = FALSE
	flags_inv = HIDECROTCH|HIDEBOOB
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_CLOAK|ITEM_SLOT_ARMOR
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = null
	nodismemsleeves = TRUE
	color = CLOTHING_DARK_GREY
	detail_tag = "_detail"
	detail_color = CLOTHING_WHITE

/obj/item/rogueweapon/woodstaff/implement/fellowshippe
	name = "\improper Experimental Azurian Fellowshippe Staff"
	base_implement_name = "\improper Experimental Azurian Fellowshippe Staff"
	desc = "A sleek, purpose driven staff with a blacksteel shaft running the entirety of it's lenght. \
	Using a special crystalization technique and a gating system, a thin feeder duct exists in \
	the middle of the shaft allowing a alchemically synthetsized dorpel to run the full lenght,  \
	head to heel. The thin dorpel connector allows the wielder to grip the crystal foregrip for better  \
	channeling of mana into the crystal head."
	icon_state = "fellowshippe"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/rogueweapon/woodstaff/implement/greater/fellowshippe
	name = "\improper Experimental Azurian Fellowshippe Staff"
	base_implement_name = "\improper Experimental Azurian Fellowshippe Staff"
	desc = "A sleek, purpose driven staff with a blacksteel shaft running the entirety of it's lenght. \
	Using a special crystalization technique and a gating system, a thin feeder duct exists in \
	the middle of the shaft allowing a alchemically synthetsized dorpel to run the full lenght,  \
	head to heel. The thin dorpel connector allows the wielder to grip the crystal foregrip for better  \
	channeling of mana into the crystal head."
	icon_state = "fellowshippe"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/rogueweapon/woodstaff/implement/grand/fellowshippe
	name = "\improper Experimental Azurian Fellowshippe Staff"
	base_implement_name = "\improper Experimental Azurian Fellowshippe Staff"
	desc = "A sleek, purpose driven staff with a blacksteel shaft running the entirety of it's lenght. \
	Using a special crystalization technique and a gating system, a thin feeder duct exists in \
	the middle of the shaft allowing a alchemically synthetsized dorpel to run the full lenght,  \
	head to heel. The thin dorpel connector allows the wielder to grip the crystal foregrip for better  \
	channeling of mana into the crystal head."
	icon_state = "fellowshippe"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/rogueweapon/woodstaff/implement/grand/magos/fellowshippe
	name = "\improper Experimental Azurian Fellowshippe Staff"
	base_implement_name = "\improper Experimental Azurian Fellowshippe Staff"
	desc = "A sleek, purpose driven staff with a blacksteel shaft running the entirety of it's lenght. \
	Using a special crystalization technique and a gating system, a thin feeder duct exists in \
	the middle of the shaft allowing a alchemically synthetsized dorpel to run the full lenght,  \
	head to heel. The thin dorpel connector allows the wielder to grip the crystal foregrip for better  \
	channeling of mana into the crystal head."
	icon_state = "fellowshippe"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	possible_item_intents = list(/datum/intent/spear/bash/staff/onehand, /datum/intent/magos_electrocute) // for some reason the transformation item likes to delete the magos electrocute intent
	gripped_intents = list(/datum/intent/spear/bash/staff, /datum/intent/mace/smash/wood/ranged, /datum/intent/magos_electrocute)

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/strudels
	name = "form-fitting padded gambeson"
	desc = "A normal looking padded gambeson that seems to have been custom fitted to a specific body for more comfort."
	icon_state = "formfit"
	item_state = "formfit"
	color = "#ffffff"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

//Bat
/obj/item/rogue/instrument/harp/handcarved
	name = "handcrafted harp"
	desc = "A handcrafted harp."
	icon_state = "batharp"
	icon = 'icons/roguetown/items/donator_objects.dmi'

//Rebel0
/obj/item/clothing/head/roguetown/helmet/sallet/visored/gilded
	name = "gilded visored sallet"
	desc = "A steel helmet with gilded trim which protects the ears, nose, and eyes."
	icon_state = "gildedsallet_visor"
	item_state = "gildedsallet_visor"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/rogueweapon/sword/sabre/tribute
	name = "'Tribute'"
	desc = "A sabre that has been crafted and refined with unmatched care; a testament to the skill and dedication of its maker. \
	The word <i>'Tribute'</i> is inscribed along the fuller of the blade. The inscription itself written in a flowing, elegant script. \
	<br><br> \
	This is accompanied by a strange crimson gem embedded in the handle of the blade, setting forth a red, shimmering light upon reflection."
	icon_state = "tribute_sabre"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	sheathe_icon = "tribute_sabre"
	bigboy = TRUE
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	var/unpossessed_desc

/obj/item/rogueweapon/sword/sabre/tribute/Initialize(mapload)
	. = ..()
	RegisterSignal(src, COMSIG_COMPONENT_ADDED, PROC_REF(on_component_added))
	RegisterSignal(src, COMSIG_COMPONENT_REMOVING, PROC_REF(on_component_removing))


/obj/item/rogueweapon/sword/sabre/tribute/proc/on_component_added(datum/source, datum/component/possessed_item/possession)
	SIGNAL_HANDLER
	if(istype(possession) && istype(possession.spirit, /mob/living/carbon/human/species/familiar/infernal))
		set_sprite_state("[initial(icon_state)]_alt")
		unpossessed_desc = desc
		desc = "A sabre that has been crafted and refined with unmatched care; a testament to the skill and dedication of its maker. \
		The word <i>'Tribute'</i> is inscribed along the fuller of the blade. The inscription itself written in a flowing, elegant script. \
		<br><br> \
		This is accompanied by a strange crimson gem embedded in the handle of the blade, setting forth a red, shimmering light upon reflection. \
		When holding the blade you swear you can almost hear an odd whisper emenating from the gem itself. Like a low-toned whistle of the wind.."

/obj/item/rogueweapon/sword/sabre/tribute/proc/on_component_removing(datum/source, datum/component/removed)
	SIGNAL_HANDLER
	if(!istype(removed, /datum/component/possessed_item))
		return
	set_sprite_state(null)
	if(unpossessed_desc)
		desc = unpossessed_desc
		unpossessed_desc = null

/obj/item/rogueweapon/sword/sabre/tribute/proc/set_sprite_state(new_state)
	override_state = new_state
	icon_state = "[new_state || initial(icon_state)]"
	update_transform()
	if(ismob(loc))
		var/mob/holder = loc
		holder.regenerate_icons()

// Bigfoot
/obj/item/clothing/head/roguetown/helmet/heavy/knight/gilded
	name = "gilded knight's helmet"
	desc = "A noble knight's helm made of steel and completed with a gilded trim."
	icon_state = "gildedknight"
	item_state = "gildedknight"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/head/roguetown/helmet/heavy/knight/gilded/attackby(obj/item/W, mob/living/user, params)
	..()
	if(!(istype(W, /obj/item/natural/feather) && !detail_tag))
		return
	user.visible_message(span_warning("[user] adds [W] to [src]."))
	user.transferItemToLoc(W, src, FALSE, FALSE)
	detail_tag = "_detail"
	update_icon()
	if(loc == user && ishuman(user))
		var/mob/living/carbon/H = user
		H.update_inv_head()

/obj/item/rogueweapon/greataxe/steel/gilded
	name = "Aureline"
	desc = "An axe crafted of carefully forged steel, this weapon bears the mark of many hours toiling over a forge.	\
	Inlaid with gold patterns depicting a side-facing griffon with interwoven vines of fabric trailing in a curve along the centre of the axe.	\
	The axe head itself is a more darkened metal save for the edge of the blade itself, a strip of curved, deadly silver against the black and gold of the rest of the axe.	\
	Not a single flaw is to be found in the metal itself, no matter how many times it is brought to wielded; not a chip in the blade nor loss of its bite.	\
	Evidently it is a very well cared for piece. \n\
	\n\
	The handle itself is no less impressive, made of a darkened heartwood and banded with gold-appearing steel to both fasten the weapon and provide contrast along the bottom and top.	\
	Inlaid at the bottom most band is the sigil of House Xulu, a long ago served house that is carried in remembrance of an Oath he is now released from."
	icon_state = "orin"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

// Zydras
/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron/heavy/zycuirass
	name = "iron gardbrace and fauld"
	desc = "An aged piece of damaged mailled cuirass, with only its skirt and a spiked shoulder remaining. It glimmers with a reddish hue."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "zy_cuirass"
	item_state = "zy_cuirass"
	sleevetype = "zy_cuirass"
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/rogueweapon/greataxe/zygreataxe
	name = "Bourreau"
	desc = "This Greataxe has seen better days. It will see even worse ones, by the looks of its wielder."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "zy_greataxe"

// Eiren
/obj/item/clothing/suit/roguetown/armor/longcoat/eiren //Longcoat has no armor, ignore the /armor/ path.
	name = "Darkwood's Embrace"
	desc = "A tough leather coat, taken from one of the few remaining arcyne studies of Lord Darkwood. Ancient, but in remarkably good condition as the weight of memory and sin tries to drag you down."
	sleeved = TRUE
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	icon_state = "eirencoat"
	item_state = "eirencoat"
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	sleevetype = "eirencoat"
	detail_tag = "_detail"
	detail_color = CLOTHING_RED
	color = CLOTHING_WHITE
	boobed = FALSE

/obj/item/clothing/suit/roguetown/armor/longcoat/eiren/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/longcoat/eiren/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/rogueweapon/eirenxiv/eiren_m
	name = "glintstone longsword"
	desc = "A glimmering blade, forged from a blue-white ore found rarely within the Greyglint mines, located on the edge of the Ashen Forest. \
			Identical to steel in its properties, the tempering process to preserve the blue sheen is extensive and time consuming. \
			Failure in performing a single step of the procedure causes the material to shift hue and redden, a process called 'Bleeding', which renders it brittle and unusable. \
			\n\
			With the fall of the Darkwoods that once held possession of the mines this material and blades like these have become a rare sight. \
			Only recently more seem to have been forged, with the secrets of tempering glintstone rediscovered, alongside the long-thought lost heir to the house. \
			Now, the blue glint raised high once again, shines as an unmistakable signature that even from nothing but ashes new glory and greatness may be forged."
	icon_state = "eiren_m"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	sheathe_icon = "eiren_m"
	bigboy = TRUE

/obj/item/clothing/head/roguetown/duelhat/pretzel
	name = "rethrifted gravedigger's hat"
	desc = "A gravetender's dark leather slouch, refitted with a golden dragon-sigil. Who needs a steel skullcap when you have dumb luck? <br> \
	\"You ever feel like nothin' good was ever gonna happen to you?\" <br> \
	\"Yeah, and nothin' did. So what?\""
	color = null
	icon_state = "pretzel_stolenhat"
	item_state = "pretzel_stolenhat"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

// ZoeTheOrc
/obj/item/clothing/cloak/raincloak/feather_cloak
	name = "shroud of the Undermaiden"
	desc = "A fine cloak made from the feathers of Necra's servants, each gifted to a favoured child of the Lady of Veils. While it offers no physical protection, perhaps it ensures that the Undermaiden's gaze is never far from its wearer..."
	icon_state = "feather_cloak"
	item_state = "feather_cloak"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	boobed = FALSE
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	sleevetype = "feather_cloak"
	hoodtype = /obj/item/clothing/head/hooded/rainhood/feather_hood

/obj/item/clothing/head/hooded/rainhood/feather_hood
	name = "feather hood"
	desc = "This one will shelter me from the weather and my identity too."
	icon_state = "feather_hood"
	item_state = "feather_hood"
	slot_flags = ITEM_SLOT_HEAD
	dynamic_hair_suffix = ""
	edelay_type = 1
	body_parts_covered = HEAD
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR|HIDETAIL
	block2add = FOV_BEHIND
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/suit/roguetown/armor/longcoat/wyrd_cloak
	name = "cloak of the Wyrd"
	desc = "Sewn by ways unknown to the land, what may have been garbs fitting for royalty once now lays aged beyond measure. However, it would surely provide much-needed warmth for the cold and uncaring bog..."
	icon_state = "wyrd_cloak"
	item_state = "wyrd_cloak"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	armor = ARMOR_CLOTHING
	boobed = FALSE
	toggle_icon_state = FALSE
	flags_inv = HIDEBOOB|HIDECROTCH
	color = null
	hoodtype = /obj/item/clothing/head/hooded/rainhood/wyrd_hood

/obj/item/clothing/head/hooded/rainhood/wyrd_hood
	name = "hood of the Wyrd"
	desc = "Heavy is the head that hides beneath this shadowy hood, for what knowledge lays inside ought to never come into the light..."
	icon_state = "wyrd_hood"
	item_state = "wyrd_hood"
	slot_flags = ITEM_SLOT_HEAD
	dynamic_hair_suffix = ""
	edelay_type = 1
	body_parts_covered = HEAD
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR|HIDETAIL
	block2add = FOV_BEHIND
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/rogueweapon/shovel/zoe_silence
	name = "Silence"
	desc = "This relic, bestowed on the Order of the Veiled Lady, is cold to the touch. Faint whispers of the lost and the damned can be heard in its presence, and an inscription on the handle reads the Order's motto: \"Rest to the Restless, Death to the Deathless\""
	icon_state = "zoe_silence"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/rogueweapon/shovel/zoe_silence/getonmobprop(tag)
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.4,
"sx" = 0,
"sy" = -10,
"nx" = -6,
"ny" = -8,
"wx" = -9,
"wy" = -8,
"ex" = 5,
"ey" = -11,
"northabove" = 0,
"southabove" = 1,
"eastabove" = 1,
"westabove" = 0,
"nturn" = 195,
"sturn" = -180,
"wturn" = -90,
"eturn" = 0,
"nflip" = 0,
"sflip" = 8,
"wflip" = 8,
"eflip" = 1)
			if("wielded")
				return list("shrink" = 0.5,
"sx" = 6,
"sy" = -7,
"nx" = -8,
"ny" = -5,
"wx" = -6,
"wy" = -3,
"ex" = 6,
"ey" = -5,
"northabove" = 0,
"southabove" = 1,
"eastabove" = 1,
"westabove" = 1,
"nturn" = 225,
"sturn" = -225,
"wturn" = -45,
"eturn" = -45,
"nflip" = 0,
"sflip" = 8,
"wflip" = 8,
"eflip" = 1)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

// DasFox
/obj/item/rogueweapon/spear/lance/dasfox
	name = "La Rosa de la Chevalerie"
	desc = "A jousting lance, designed to look much like the flower- a softness backed by steel. \
		Handwoven silk is draped down the length and kept in place by steel vines, while heart-shaped ties keep silk on the grip from moving much even during proper jousts. \
		The cup guard has been forged, in lieu of its natural shape, into a blooming rosa - genteel and pleasant in view for a weapon of war."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "dasfox_lance"

/obj/item/rogueweapon/sword/long/etruscan/freifechter/tyesca
	name = "reliquary Reformist montante"
	desc = "Once upon a time, such swords as these were the Etruscan Isles' specialty for two handed combat. This one has been forged shorter in an archaic \
	pattern, utilized by old Fencers who wished to have a more defensively capable blade for use in the field. Transformed from simple sword to reliquary of \
	the past, a time capsule decorated by bronze, red silk and black prayer beads. A simple engraving on the crossguard pleads; 'Draw Me Only At The End.'"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "tyesca_sword"

/obj/item/rogueweapon/scabbard/sword/tyesca
	name = "reliquary montante scabbard"
	desc = "A scabbard designed in equal parts to match the sword it was crafted for. Catches and loops sit for prayer beads and drapes of silk to hang down \
	the bronze-and-pewter decorated length. The throat and locket are forged to make the bottom of a Psycross when held upright, allowing the sword when \
	sheathed to complete the piece as a mark of faith when placed away from the world. Down the length, it preaches; 'There Is No World To Lyve In Which A \
	Sword Is The Answer.'"
	icon_state = "reliquaryscabbard"
	item_state = "reliquaryscabbard"
	valid_blade = /obj/item/rogueweapon/sword/long/etruscan/freifechter
	cant_strip = TRUE

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/tyesca
	name = "fencing brigandine"
	desc = "A lightweight set of Szöréndnížine brigandine, designed in part to match the archaic Etruscan sets that came over at the head of the Reformation. \
	A sewn in surcoat bearing the City-State's colors is sewn in as the interior lining, showing the Elephantine heraldry on the interior."
	icon_state = "fencerbrig"
	item_state = "fencerbrig"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/suit/roguetown/armor/brigandine/light/tyesca
	name = "fencing brigandine"
	desc = "A lightweight set of Szöréndnížine brigandine, designed in part to match the archaic Etruscan sets that came over at the head of the Reformation. \
	A sewn in surcoat bearing the City-State's colors is sewn in as the interior lining, showing the Elephantine heraldry on the interior."
	icon_state = "fencerbrig"
	item_state = "fencerbrig"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/cloak/raincloak/tyesca
	name = "\improper Szöréndnížine banner-cloak"
	desc = "A harsh reality that comes from yils of travel is the lack of protections one might have. This cloak is designed from the repurposed canvas \
	of a Szöréndnížine banner that's often in the belongings of Freelancers so far from home. Both serving as a reminder of what they travel and fight \
	for, and some protection from the elements."
	icon_state = "fencercloak"
	item_state = "fencercloak"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	boobed = FALSE
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	sleevetype = "feather_cloak"
	hoodtype = /obj/item/clothing/head/hooded/rainhood/tyesca

/obj/item/clothing/head/hooded/rainhood/tyesca
	name = "\improper Szöréndnížine banner-hood"
	desc = "Coming from the depths of a repurposed banner for use as a cloak, this hood will serve well in its heavy canvas to keep the wind and light \
	rain from the wearer's head and face. At least, for the most part."
	icon_state = "fencerhood"
	item_state = "fencerhood"
	slot_flags = ITEM_SLOT_HEAD
	dynamic_hair_suffix = ""
	edelay_type = 1
	body_parts_covered = HEAD
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR|HIDETAIL
	block2add = FOV_BEHIND
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/suit/roguetown/armor/plate/elven_plate/dasfox_ranger
	name = "ranger's woadmaille bodysleeve"
	desc = "A bodysleeve seen among some of the members of the Black Oaks. This one is made of exceptionally lightweight maillerings, molded together \
	by the Woad Keepers and Smiths of the Black Oak Enclaves."
	icon_state = "dasfox_elfmaille"
	item_state = "dasfox_elfmaille"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	allowed_sex = list(FEMALE)

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/dasfox_ranger
	name = "ranger's maille bodysleeve"
	desc = "A bodysleeve seen among some of the members of the Black Oaks. This one is made of exceptionally lightweight maillerings, molded together \
	by the Woad Keepers and Smiths of the Black Oak Enclaves."
	icon_state = "dasfox_elfmaille"
	item_state = "dasfox_elfmaille"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	allowed_sex = list(FEMALE)

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/dasfox_ranger
	name = "ranger's undersuit"
	desc = "A bodysleeve seen among some members of the Black Oaks. This one is made of exceptionally well-padded fabrics with a silken lining."
	icon_state = "dasfox_elfgamb"
	item_state = "dasfox_elfgamb"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	color = null
	shiftable = FALSE
	allowed_sex = list(FEMALE)

/obj/item/clothing/gloves/roguetown/elven_gloves/dasfox_ranger
	name = "ranger's woadwoven demigaunts"
	desc = "A pair of woven demigaunts seen among some of the members of the Black Oaks. Woadwoven leather is fitted to the form, to keep glancing \
	blows away from the hands."
	icon_state = "dasfox_elfbracers"
	item_state = "dasfox_elfbracers"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	allowed_sex = list(FEMALE)

/obj/item/clothing/gloves/roguetown/angle/dasfox_ranger
	name = "ranger's woadwoven demigaunts"
	desc = "A pair of woven demigaunts seen among some of the members of the Black Oaks. Woadwoven leather is fitted to the form, to keep glancing \
	blows away from the hands."
	icon_state = "dasfox_elfbracers"
	item_state = "dasfox_elfbracers"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	color = null
	allowed_sex = list(FEMALE)

/obj/item/clothing/shoes/roguetown/boots/elven_boots/dasfox_ranger
	name = "ranger's woadwoven stirruped schynbalds"
	desc = "A stirruped, soleless pair of woven schynbalds seen among some of the members of the Black Oaks. Woadwoven leather is fitted to the form, \
	to keep glancing blows away from the lower legs and feet. And for keeping your feet to the ground."
	icon_state = "dasfox_elfboots"
	item_state = "dasfox_elfboots"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	allowed_sex = list(FEMALE)

/obj/item/clothing/shoes/roguetown/boots/leather/reinforced/dasfox_ranger
	name = "ranger's woven stirruped schynbalds"
	desc = "A stirruped, soleless pair of woven schynbalds seen among some of the members of the Black Oaks. Woadwoven leather is fitted to the form, \
	to keep glancing blows away from the lower legs and feet. And for keeping your feet to the ground."
	icon_state = "dasfox_elfboots"
	item_state = "dasfox_elfboots"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	color = null
	allowed_sex = list(FEMALE)

/obj/item/clothing/cloak/dasfox_ranger
	name = "\improper Black Oak ranger's mantle"
	desc = "A mantle with a draping tabard, seen among a few less cloak-inclined members of the Black Oaks. A fur collar with a colorful scarf marks it \
	as belonging to a ranger, while the fabric drape bears the typical Black Oak greens to be cinched together by a neat leather belt."
	icon_state = "dasfox_elftabard"
	item_state = "dasfox_elftabard"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	alternate_worn_layer = TABARD_LAYER
	slot_flags = ITEM_SLOT_CLOAK
	body_parts_covered = CHEST|GROIN
	allowed_sex = list(FEMALE)

// IamCrystalClear
/obj/item/clothing/mask/rogue/iamcrystalclear
	name = "porcelain mask"
	desc = "A porcelain mask with black eyes and no mouth."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	icon_state = "porc_mask"
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	adjustable = CAN_CADJUST
	var/list/toggles = list(
		"porc_mask",
		"porc_mask_red",
		"porc_mask_blue"
		)

/obj/item/clothing/mask/rogue/iamcrystalclear/AdjustClothes(mob/user)
	for(var/i in 1 to length(toggles))
		if(toggles[i] == icon_state)
			if(i == length(toggles))
				icon_state = toggles[1]
			else
				icon_state = toggles[i+1]
			break
	to_chat(user, span_info("My mask shifts its contours."))
	update_icon()
	user.update_inv_head()
	user.update_inv_wear_mask()

// Ryan180602
/obj/item/caparison/ryan
	name = "western estates caparison"
	desc = "To the west, Grenzelhoft. The scrawny coastlines make it hard to lay anchor. The waters flow, regardless."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	icon_state = "ryan_caparison"
	caparison_icon = 'icons/roguetown/clothing/special/donator_caparisons.dmi'
	caparison_state = "ryan_caparison"
	female_caparison_state = "ryan_caparison-f"

/obj/item/clothing/head/roguetown/helmet/heavy/psydonhelm/ryan
	name = "maimed psydonic helm"
	desc = "Disavowed lamb, suicidal hero, cursed idiot - Psydon is dead. Will you follow Him to the grave, as a beacon of dying hope, or surrender to temptation?"
	icon_state = "ryan_maimedhelm"
	worn_offsets = list("x" = 0, "y" = 1)
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/mask/rogue/facemask/steel/kazengun/full/ryan
	name = "snouted ogre mask"
	desc = "\"Fortune is an ugly, two-faced goddess.\""
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "ryan_ogremask"
	item_state = "ryan_ogremask"

/obj/item/rogueweapon/example/ryan_naginata
	name = "+5 common profane naginata"
	desc = "A traditional Kazengunite polearm, tarnished with profane iconography. A caged slave of a weapon under new management."
	icon_state = "naginata_ryan"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	grid_height = 64
	grid_width = 64
	bigboy = TRUE
	examine_highlight_severity = EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING
	examine_highlight_desc = HERESYDESC_ZIZO_WEAPON
	twirly = SKILL_LEVEL_JOURNEYMAN
	twirl_speed = 6

// Koruu
/obj/item/clothing/head/roguetown/mentorhat/koruu
	name = "well-worn bamboo hat"
	desc = "A bamboo hat, made from shaven rice straw and woven into place alongside a coating of lacquer. This particular hat seems worn with age, yet well maintained. The phrase, '葉隠' can be seen stitched in gold in the inner lining of the hat."
	armor = ARMOR_CLOTHING

/obj/item/rogueweapon/spear/naginata/koruu
	name = "Sixty Five Yils"
	desc = "A beautiful guandao forged out of steel and interlocked with blacksteel, much like few blades before. The inscription, 'At fifteen, I went to join the army; only at eighty was I finally able to return home.' is inscribed in gold into the haft of the guandao."
	icon_state = "koruu_naginata"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/rogueweapon/spear/naginata/koruu/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 3,"sy" = 4,"nx" = -1,"ny" = 4,"wx" = -8,"wy" = 3,"ex" = 7,"ey" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 15,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onback")
				return list("shrink" = 0.5,"sx" = -1,"sy" = 2,"nx" = 0,"ny" = 2,"wx" = 2,"wy" = 1,"ex" = 0,"ey" = 1,"nturn" = 0,"sturn" = 0,"wturn" = 70,"eturn" = 15,"nflip" = 1,"sflip" = 1,"wflip" = 1,"eflip" = 1,"northabove" = 1,"southabove" = 0,"eastabove" = 0,"westabove" = 0)

/obj/item/rogueweapon/halberd/glaive/koruu
	name = "Sixty Five Yils"
	desc = "A beautiful guandao forged out of steel and interlocked with blacksteel, much like very few blades before. </br>‎	</br> 'At fifteen, I went to join the army; only at eighty was I finally able to return home.'-- </br>‎	</br>--Is inscribed in gold into the haft of the guandao."
	icon_state = "koruu_naginata"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/rogueweapon/koruu/kukri
	name = "leachwhacker"
	desc = "A curved blade proudly made of Azurean Origin. Forged for wading through the hellish Terrorbog, it is a symbol of Azurean Tenacity. \
	It is said that the name is derived from old rituals of severing the leaves of a westleach bush while the iron is still hot to bless it. \
	The bane of Maneaters, Brigands, and Invaders."
	icon_state = "koruu_kukri"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	sheathe_icon = "koruu_kukri"

/obj/item/rogueweapon/koruu/kukri/warden
	name = "warden's leachwhacker"
	desc = "A curved blade proudly made of Azurean Origin. Forged for wading through the hellish Terrorbog, it is a symbol of Azurean Tenacity. \
	It is said that the name is derived from old rituals of severing the leaves of a westleach bush while the iron is still hot to bless it. \
	The bane of Maneaters, Brigands, and Invaders. An azure cloth could be seen wrapped around the handle."
	icon_state = "koruu_kukri_warden"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	sheathe_icon = "koruu_kukri_warden"

/obj/item/rogueweapon/koruu/kukri/silver
	name = "psydonic leachwhacker"
	desc = "Sometimes... I still hear her voice in the darkness, when the lampterns are out. \
	Verzeih mir, Erika."
	icon_state = "wazia_kukri_silver"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	sheathe_icon = "wazia_kukri_silver"

/obj/item/rogueweapon/example/koruu_longsword
	name = "Excaliber"
	desc = "One day...I'll craft a legendary weapon, a truly legendary sword. One that shall be known. As Excaliber."
	icon_state = "wazialong"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	sheathe_icon = "wazialong"
	bigboy = TRUE

/obj/item/rogueweapon/example/pneumothorax_etrusc
	name = "Colada"
	desc = "The wounds received in battle bestow honor, they do not take it away..."
	icon_state = "waziaetrusc"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	sheathe_icon = "waziaetrusc"
	bigboy = TRUE

/obj/item/rogueweapon/example/pneumothorax_judgement
	name = "A Durthurian Tale"
	desc = "Strength Above All. To Protect What We Love."
	icon_state = "waziajudgement"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	sheathe_icon = "waziajudgement"
	bigboy = TRUE

/obj/item/clothing/cloak/templar/ravoxcleric/koruu
	name = "Sefirot's cloak"
	desc = "A tattered red tabard dyed in the bold colors of Ravox. Its striking crimson fabric stands out on the front lines, signaling unyielding judgment. For a thousand yils, our ancestors have defied the darkness. May their descendants defy the darkness for a thousand more."
	armor = ARMOR_CLOTHING

/obj/item/clothing/head/roguetown/helmet/heavy/ravoxhelm/cleric/koruu
	name = "Gebura"
	desc = "Adorned with powerful ox horns and a seamless blindfold, this helm embodies the steadfast resolve of Ravox. Blind, is our justice. Ever-defying, is our tenacity."
	icon_state = "ravoxclerichelmet"
	item_state = "ravoxclerichelmet"

/obj/item/clothing/cloak/templar/astratancleric/koruu
	name = "cloak of the Order of the Sun"
	desc = "A golden-colored cloak with frayed edges, bearing the radiant hues of Astrata. It marks the wearer as a beacon of light amidst the chaos of battle."
	armor = ARMOR_CLOTHING

/obj/item/clothing/head/roguetown/helmet/heavy/astratahelm/cleric/koruu
	name = "Lux In Tenebris"
	desc = "Topped with a magnificent plume, this helmet turns the wearer into a walking beacon of Astrata's wrath. Designed to cut a striking silhouette, it strikes terror into the hearts of nonbelievers from afar."
	icon_state = "astrataclerichelm"
	item_state = "astrataclerichelm"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/bloakplate
	name = "woad blessed cuirass"
	desc = "A blend of the old and new. Tradition and innovation. Forgesteel, blessed with the creations of the Woad-Mother. Songs \
	and dance learned over centuries now regrow yonder the surface, reclaiming what was theirs once more."
	body_parts_covered = COVERAGE_VEST
	slot_flags = ITEM_SLOT_ARMOR
	icon_state = "bloak_plate"
	item_state = "bloak_plate"

/obj/item/clothing/suit/roguetown/armor/plate/elven_plate/bloakplate
	name = "woad blessed cuirass"
	desc = "A blend of the old and new. Tradition and innovation. Forgesteel, blessed with the creations of the Woad-Mother. Songs \
	and dance learned over centuries now regrow yonder the surface, reclaiming what was theirs once more."
	body_parts_covered = COVERAGE_VEST
	slot_flags = ITEM_SLOT_ARMOR
	icon_state = "bloak_plate"
	item_state = "bloak_plate"
	icon = 'icons/roguetown/clothing/object/armor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/armor.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_armor.dmi'

/obj/item/clothing/head/roguetown/helmet/sallet/warden/bloakbarbute
	name = "woad blessed barbute"
	desc = "A blend of the old and new. Tradition and innovation. Forgesteel, blessed with the creations of the Woad-Mother. Songs \
	and dance learned over centuries now regrow yonder the surface, rising to defend against the metal horde."
	icon_state = "bloak_barbute"
	worn_offsets = list("x" = 0, "y" = 3)
	icon = 'icons/roguetown/clothing/object/helmets.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/helmets.dmi'

/obj/item/clothing/head/roguetown/helmet/heavy/elven_helm/bloakbarbute
	name = "woad blessed barbute"
	desc = "A blend of the old and new. Tradition and innovation. Forgesteel, blessed with the creations of the Woad-Mother. Songs \
	and dance learned over centuries now regrow yonder the surface, rising to defend against the metal horde."
	icon_state = "bloak_barbute"
	worn_offsets = list("x" = 0, "y" = 3)
	icon = 'icons/roguetown/clothing/object/helmets.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/helmets.dmi'

// Dakken12
/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull/dakken
	name = "armoured avantyne barbute"
	desc = "A heavy-metal barbute that seems to be more avantyne than steel. It carries a tormented lustre about it, glinting under the sun as threads of the dark metal wind through its visor."
	icon_state = "dakken_zizbarb"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/dakken
	name = "armoured avantyne barbute"
	desc = "A heavy-metal barbute that seems to be more avantyne than steel. It carries a tormented lustre about it, glinting under the sun as threads of the dark metal wind through its visor."
	icon_state = "dakken_zizbarb"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/head/roguetown/helmet/heavy/barbute/visor/dakken
	name = "armoured avantyne barbute"
	desc = "A heavy-metal barbute that seems to be more avantyne than steel. It carries a tormented lustre about it, glinting under the sun as threads of the dark metal wind through its visor."
	icon_state = "dakken_zizbarb"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull/dakken/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_AVANTYNE))

/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/dakken/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_AVANTYNE))

/obj/item/clothing/head/roguetown/helmet/heavy/barbute/visor/dakken/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_AVANTYNE))

/obj/item/rogueweapon/sword/dakken_sword
	name = "avantyne-threaded sword"
	desc = "'Threads of dark metal wind through what was formerly a simple steel blade. Cracks and chips are filled in as the weapon of war is reshaped into a symbol of faith.'"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	icon_state = "alloybsword_32"
	sheathe_icon = "alloybsword"

/obj/item/rogueweapon/sword/dakken_sword/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_AVANTYNE))

/obj/item/rogueweapon/sword/long/dakken_longsword
	name = "avantyne-threaded longsword"
	desc = "'Threads of dark metal wind through what was formerly a simple steel blade. Cracks and chips are filled in as the weapon of war is reshaped into a symbol of faith.'"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "alloyblongsword"
	sheathe_icon = "alloybsword"

/obj/item/rogueweapon/sword/long/dakken_longsword/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_AVANTYNE))

/obj/item/rogueweapon/spear/boar/frei/pike/stinketh
	name = "Kindness of Ravens Standard"
	desc = "A Freifechter's steel pike with a reinforced spruce shaft sporting a black banner with a strange blend of religious symbols."
	icon_state = "stinkethbanner"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

// DRD21
/obj/item/rogueweapon/sword/long/drd
	name = "ornate basket-hilted longsword"
	desc = "A longsword, fitted with a basket-hilt. The grip is made out of a fine green-stained leather, with a piece of spiral-cared walnut connecting it to a lion-shaped pommel. A purple glowing rune sits atop the blade."
	icon_state = "drd_lsword"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/caparison/drd
	name = "\improper House Woerden caparison"
	desc = "The livery of House Woerden: Pale blue, and white. A deer's head marks the flanks of the caparison."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	icon_state = "drd_caparison"
	caparison_icon = 'icons/roguetown/clothing/special/donator_caparisons.dmi'
	caparison_state = "drd_caparison"
	female_caparison_state = "drd_caparison-f"

/obj/item/rogueweapon/drd/shield
	name = "kite shield"
	desc = "The heraldry of the near-fallen House Woerden: Argent and celestial-azure, per bend, in fess point a deer head erased affronty gray."
	icon_state = "drd_shield"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/sword/donator_smallsword/drd_maere
	name = "'Mære'"
	desc = "Ivory-gripped, golden-guarded. For a blade that's outlasted generations of wielders, the tip remains impossibly sharp. One can only \
	wonder if it's courtesy of a diligent and skillful hand, or if it's a consequence of disuse beyond decorating the waistline."
	icon_state = "drd_decsmallsword"
	sheathe_icon = "drd_decsmallsword"

/obj/item/clothing/head/roguetown/nyle/consortcrown/drd
	name = "ornate coronet"
	desc = "A mimicry of the antlered inheritor's guise; golden branches, twisting inwards to form a suitably delicate tiara. Though \
	it fits perfectly atop heads-of-velvet, those without protrusions might struggle to keep this coronet in place."
	icon_state = "drd_tiara"
	item_state = "drd_tiara"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

// LMWEVIL
/obj/item/clothing/mask/rogue/courtphysician/brassbeak
	name = "\improper Society of the Brass Beak mask"
	desc = "A plague mask fitted with a brass-embossed beak, indicating membership in an erudite society of like-minded physickers. \
	This one is utterly filled with a pungent array of dried herbs to ward off ill humours, shielding from the outside world one breath at a time."
	icon_state = "brassbeak"
	item_state = "brassbeak"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

// Shudderfly
/obj/item/rogueweapon/huntingknife/idagger/steel/shudderfly
	name = "\improper Eoran Spike"
	desc = "An ornately decorated steel dagger with the initials M.D. engraved on one side and the word Amor on the other. \
	Around its crossguard is bound a rosa that never seems to wilt, the weapon is obviously cared for, but has seen many fights. \
	You can’t help but shake the feeling that the weapon itself resists being used."
	icon_state = "eoranspike"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

// Maesune
/obj/item/clothing/suit/roguetown/shirt/maesune
	name = "mercantile union's garb"
	desc = "Baubles, Trinkets, Merchandise galore! Come seek your finest wares, store them in your many pockets! Made for the finery of the naturalistic entrepreneurs! Mercantilism, ho!"
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	icon_state = "merchantgarb"
	sleevetype = "merchantgarb"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/rogueweapon/maesune/sabre
	name = "\improper Y Ceirw"
	desc = "A masterfully forged sword, trimmed in gold, embedded with a gem in the guard. Built as a weapon against injustice. So we may carve out a better world. \
	Borne upon the blade, a faded inscription reads, \"A Light Shineth In the Darkness\"."
	icon_state = "maesune_sabre"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/maesune/shield
	name = "\improper Fy Annwyl"
	desc = "A balanced shield, trimmed in silver, and bearing the crest of a golden deer's head with gleaming gemstone eyes. A bulwark against the howling abyss. Endvring, so we may all live in a better world. \
	Borne upon it, a freshly carved inscription reads, \"But The Darkness Comprehended It Not\"."
	icon_state = "maesune_shield"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

// WalkTheWaste
/obj/item/clothing/head/roguetown/mentorhat/walkthewaste
	armor = ARMOR_CLOTHING

// SciDragon
/obj/item/rogueweapon/sword/sabre/shamshir/dono_scidragon_flame
	name = "flametongue"
	desc = "An eternal flame dances and flickers across the blade of this shamshir, fueled by the passion of its wielder, promising to bring the heat of the long-away desert to its victims."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "sci_firetongue"

/obj/item/rogueweapon/sword/sabre/shamshir/dono_scidragon_flame/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/ignitable/fluff/sci_flame)

/obj/item/rogueweapon/sword/sabre/shamshir/dono_scidragon_sand
	name = "sandlash"
	desc = "Fury of an untamable desert sandstorm, conjured along the steel of this shamshir, destined to bite and lash at the target of its owner's ire. Or perhaps just business."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "sci_sandlash"

/obj/item/rogueweapon/sword/sabre/shamshir/dono_scidragon_sand/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/ignitable/fluff/sci_sand)

// Nauticall
/obj/item/rogueweapon/example/regnum
	name = "Regnum"
	desc = "<i>'In war, the moral is to the physical as three is to one.'</i> <br> \
	An armor-piercing longsword. The finest steel, wrapped in the finest leather. Its rear-biased weight distribution makes it more of a scalpel than a slasher, while its sharp taper implies its purpose of skewering enemies with graceful precision. \
	The immaculate craftsmanship, the red leather, and the sparse but tasteful gold ornaments tell anyone who may pick this blade up that 'tis truly fit for a sovereign."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "regnum"
	sheathe_icon = "regnum"
	bigboy = TRUE

/obj/item/rogueweapon/example/aeternum
	name = "Aeternum"
	desc = "<i>'Lay by your pleading, law lies a-bleeding / Burn all your studies down, and throw away your reading; small power the word has, and can afford us / Not half so many privileges as the sword has.'</i> <br> \
	A bespoke polished montante. Austere yet ornate, formal yet functional. Like its smaller sibling, it comes with hardware of real gold and a handgrip of supple red leather. Where most monarchs' blades are meant for ceremony, this one tells a \
	different story altogether, for it is made for only one purpose: war."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "aeternum"
	bigboy = TRUE

/obj/item/clothing/head/roguetown/crown_hat
	name = "crown hat"
	desc = "Oft worn in place of a crown, this hat is the signature headwear of the Grand Duke. Its iconic feather stretches tall above its peers."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "shenara_hat"
	detail_tag = "_detail"
	detail_color = CLOTHING_SCARLET
	adjustable = CAN_CADJUST

/obj/item/clothing/head/roguetown/crown_hat/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/adjustable_clothing, null, null, null, null, null, UPD_HEAD)
	update_icon()

/obj/item/clothing/head/roguetown/crown_hat/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

// Ketrai
/obj/item/clothing/head/roguetown/octopus
	name = "octopus hat"
	desc = "A deep red, slimy cephalopod that clings to your scalp. Its tentacles can be adjusted."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "octopus"
	adjustable = CAN_CADJUST
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR
	body_parts_covered = HEAD|EARS|HAIR
	armor = null
	resistance_flags = FIRE_PROOF
	sellprice = 30

// Spaz
/obj/item/clothing/head/roguetown/helmet/heavy/barbute/visor/spaz
	name = "hound-nosed bascinet"
	desc = "A sturdy bascinet that seems to have been fitted with a long visor."
	icon_state = "spaz_helm"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull/spaz
	name = "hound-nosed bascinet"
	desc = "A sturdy bascinet that seems to have been fitted with a long visor."
	icon_state = "spaz_helm"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/spaz
	name = "hound-nosed bascinet"
	desc = "A sturdy bascinet that seems to have been fitted with a long visor."
	icon_state = "spaz_helm"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

// LimeTease
/obj/item/clothing/head/roguetown/helmet/sallet/visored/limetease
	name = "serpentine bascinet"
	desc = "A sturdy bascinet that seems to have been fitted with a long visor. Loosely resembles a drakynn or some sort of sea serpent."
	icon_state = "limehelm"
	worn_offsets = list("x" = 0, "y" = 2)
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/head/roguetown/helmet/heavy/abyssorgreathelm/limetease
	name = "serpentine bascinet"
	desc = "A sturdy bascinet that seems to have been fitted with a long visor. Loosely resembles a drakynn or some sort of sea serpent."
	icon_state = "limehelm"
	worn_offsets = list("x" = 0, "y" = 2)
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/head/roguetown/helmet/heavy/abyssorgreathelm/limetease/ComponentInitialize()
	..()
	AddComponent(/datum/component/adjustable_clothing, (HEAD|EARS|HAIR), (HIDEEARS|HIDEHAIR), null, 'sound/items/visor.ogg', null, UPD_HEAD)

/obj/item/clothing/suit/roguetown/shirt/robe/limetease
	name = "noviciate robe"
	desc = "Used by more risque followers of the arcayne"
	body_parts_covered = null // Keyhole should show boob size and the outfit is too open to get in the way of sex
	icon_state = "limedress"
	item_state = "limedress"
	flags_inv = null
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	sleevetype = "limedress"
	color = null

/obj/item/clothing/suit/roguetown/shirt/robe/limetease/equipped(mob/user, slot)
	. = ..()
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		var/obj/item/organ/breasts/B = H.getorganslot(ORGAN_SLOT_BREASTS)

		if(B && B.breast_size == 3)
			flags_inv &= ~HIDEBOOB
			boobed = TRUE
			boobed_detail = TRUE
		else
			flags_inv |= HIDEBOOB
			boobed = FALSE
			boobed_detail = FALSE

		H.update_inv_wear_suit()

/obj/item/clothing/suit/roguetown/shirt/robe/limetease/color
	name = "noviciate robe"
	desc = "Used by more risque followers of the arcayne, this one seem to dye easily"
	icon_state = "limedress_color"
	item_state = "limedress_color"
	detail_tag = "_detail"
	detail_color = "#FFFFFF"

/obj/item/clothing/head/roguetown/octopus/ComponentInitialize()
	..()
	AddComponent(/datum/component/adjustable_clothing, \
		(HEAD|EARS|HAIR), \
		(HIDEEARS|HIDEFACE|HIDEHAIR),\
		null, \
		'sound/magic/slimesquish.ogg', \
		null, \
		UPD_HEAD)

/obj/item/clothing/head/roguetown/octopus/MiddleClick(mob/user)
	if(!ishuman(user))
		return
	if(flags_inv & HIDEHAIR)
		flags_inv &= ~HIDEHAIR
		to_chat(user, span_info("You pull your hair out from under the [src]."))
	else
		flags_inv |= HIDEHAIR
		to_chat(user, span_info("You tuck your hair under the [src]."))
	user.update_inv_head()

/obj/item/rogueweapon/halberd/limetease
	name = "ornate swordpsear"
	desc = "A steel swordspear, an odd implement decorated with gold ornaments and inlays. \
	Is it more spear, or is it more sword? It's hard to tell in the hands of a skilled user, dancing seamlessly between the two fighting styles."
	icon_state = "lime_swordspear"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/rogueweapon/greatsword/limetease
	name = "ornate swordpsear"
	desc = "A steel swordspear, an odd implement decorated with gold ornaments and inlays. \
	Is it more spear, or is it more sword? It's hard to tell in the hands of a skilled user, dancing seamlessly between the two fighting styles."
	icon_state = "lime_swordspear"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/rogueweapon/greatsword/limetease/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/rogueweapon/sword/sabre/donator_limetease
	name = "malevolent sabre"
	desc = "A sinister-looking sabre with a deep malevolent aura. Its blade seems to pulse with an otherworldly energy only a god could imbue."
	icon_state = "limesaber"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogue/instrument/guitar/rosa_silveredguitar
	name = "silvered rosa guitar"
	desc = "A guitar adorned with rosas, silvered strings, and a mauve body, crafted by the finest luthiers of Rosawood. Its sound resonates with a clarity that can soothe even the most troubled soul."
	icon = 'icons/roguetown/items/donator_objects.dmi'
	icon_state = "rosa_silveredguitar"

/obj/item/rogue/instrument/guitar/silveredguitar
	name = "silvered guitar"
	desc = "A guitar adorned with silvered strings and a mauve body, crafted by the finest luthiers of Rosawood. Its sound resonates with a clarity that can soothe even the most troubled soul."
	icon = 'icons/roguetown/items/donator_objects.dmi'
	icon_state = "silveredguitar"

/obj/item/rogueweapon/sword/long/ap/yoshi_estoc
	name = "Dénouement"
	desc = "A peculiar take on the more traditional Azurian estoc, fastened to it's crossguard are two small bells and held in place by purple and green tassles.  It's blade is wrapped in cloth, a more personalised addition by the wielder rather than the smith. The bells jingle with every graceful chassé the wielder performs in the dance of lyfe and death.          The curtain call is nigh but the show must go on! Dance for the Gods! Make thy foe bleed and roll the die, their tyme is nigh."
	icon_state = "yoshi_estoc"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/clothing/cloak/tabard/limeastratatabard
	name = "Astratan tabard"
	desc = "A unique tabard adorned with the golden markings of the sun monarch, the wearers of this tabard are often."
	icon_state = "limeastratatabard"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/cloak/tabard/limetabard
	name = "leathery tabard"
	desc = "A warm tabard that's snatched at the waist, inside that leathery coffin is ."
	icon_state = "limetabard"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/head/roguetown/helmet/heavy/astratahelm/limeastratahelm
	name = "the True Astratan Helmet"
	desc = "An ornate steel cap, adorned with a firey sun crown. Optionally worn with a coif, this fashionable statement of faith is usually given to astratans who give their nobility up in the sake of faith."
	item_state = "limeastratahelm"
	icon_state = "limeastratahelm"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	adjustable = CAN_CADJUST

/obj/item/clothing/head/roguetown/helmet/heavy/astratahelm/limeastratahelm/ComponentInitialize()
	..()
	AddComponent(/datum/component/adjustable_clothing, \
		(HEAD|EARS|HAIR), \
		(HIDEEARS|HIDEHAIR),\
		null, \
		'sound/items/visor.ogg', \
		null, \
		UPD_HEAD)

/obj/item/clothing/cloak/poncho/guidress
	name = "kazengunite silken lounge jacket"
	desc = "A fine silken jacket from the shores of Kazegun, although calling this garment a jacket is a stretch. Typically worn by courtesans or those of ill-repute. The long sleaves give an air of elegance while the low-cut in front bring the viewer's eyes to the wearer's more delicate 'assets'."
	icon_state = "guidress"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/cloak/poncho/guidress/equipped(mob/user, slot)
	. = ..()
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		var/obj/item/organ/breasts/B = H.getorganslot(ORGAN_SLOT_BREASTS)

		if(B && B.breast_size == 3)
			flags_inv &= ~HIDEBOOB
			boobed = TRUE
			boobed_detail = TRUE
		else
			flags_inv |= HIDEBOOB
			boobed = FALSE
			boobed_detail = FALSE

		H.update_inv_wear_suit()

/obj/item/storage/belt/rogue/leather/ulqbelt
	name = "belt of the Potionkeeper"
	desc = "Gronnic leather adorned with a golden volf-esque symbol, this belt carries heavy sloshing potions that radiate a terrible feeling."
	icon_state = "ulqbelt"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/storage/belt/rogue/leather/ulqsusbelt
	name = "messy belt of the Potionkeeper"
	desc = "Gronnic leather adorned with a golden volf-esque symbol, this belt carries heavy sloshing waste that exudes a freeky feeling."
	icon_state = "ulqsusbelt"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/cloak/eastcloak2/limerobes
	name = "eastern yukata"
	desc = "The Yukata, a traditional Kazengun garment, is a casual summer kimono made of cotton or synthetic fabric. \
	The Yukata is often seen at summer festivals, grand displays, and bathhouses."
	body_parts_covered = null // Keyhole should show boob size and the outfit is too open to get in the way of sex
	icon_state = "limerobes"
	item_state = "limerobes"
	flags_inv = null
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	sleevetype = "limerobes"
	color = null

/obj/item/clothing/cloak/eastcloak2/limerobes/equipped(mob/user, slot)
	. = ..()
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		var/obj/item/organ/breasts/B = H.getorganslot(ORGAN_SLOT_BREASTS)

		if(B && B.breast_size == 3)
			flags_inv &= ~HIDEBOOB
			boobed = TRUE
			boobed_detail = TRUE
		else
			flags_inv |= HIDEBOOB
			boobed = FALSE
			boobed_detail = FALSE

		H.update_inv_wear_suit()

/obj/item/clothing/suit/roguetown/armor/basiceast/crafteast/loadout/unirobes
	name = "eastern yukata"
	desc = "The Yukata, a traditional Kazengun garment, is a casual summer kimono made of cotton or synthetic fabric. \
	The Yukata is often seen at summer festivals, grand displays, and bathhouses."
	body_parts_covered = null // Keyhole should show boob size and the outfit is too open to get in the way of sex
	icon_state = "unirobes"
	item_state = "unirobes"
	flags_inv = null
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	sleevetype = "unirobes"
	color = null
	detail_color = CLOTHING_RED
	detail_tag = "_detail"

/obj/item/clothing/suit/roguetown/armor/basiceast/crafteast/loadout/unirobes/equipped(mob/user, slot)
	. = ..()
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		var/obj/item/organ/breasts/B = H.getorganslot(ORGAN_SLOT_BREASTS)

		if(B && B.breast_size == 3)
			flags_inv &= ~HIDEBOOB
			boobed = TRUE
			boobed_detail = TRUE
		else
			flags_inv |= HIDEBOOB
			boobed = FALSE
			boobed_detail = FALSE

		H.update_inv_wear_suit()

// CastorTroy23
/obj/item/rogueweapon/example/darling
	name = "Darling"
	desc = "<i>'... since this is the basic tenet of swordsmanship: that a man is always in motion and never at rest.'</i> <br> \
	Elaborately forged at the edge, reinforced at the tip, and restrained at the handle with fine leathers and coiling of taut sylveren wire, \
	this sleek longsword is a most modern marvel of metallurgy blended with one of the oldest symbols of majesty, its blade boasting a diamond cross section \
	and a thin fuller to boot. The color and insignia on the fine silken cloth wrapped around its ricasso does not quite seem to fit with the wielder's own."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "darling"
	sheathe_icon = "darling"
	bigboy = TRUE

// RiverCadaver
/obj/item/rogueweapon/example/sumquoderis
	name = "Sum Quod Eris"
	desc = "<b>'I AM AS YOU WERE. YOU WILL BE AS I AM NOW.'</b> <br> \
	A staggeringly large executioner's sword seemingly formed from one great slab of metal. A horrific implement for a singular task. \
	The handle of the blade is wreathed in blood-red vines sprouting from hollows within the crossguard. Crimson ichor drips from the thorns. \
	A surprisingly heavy pommel allows for deceptively quick strikes, but the grotesque weight of the blade is capable of cleaving bodies in twain. \
	The weapon is entirely without adornment, bare metal facing the world. <i>When you fall, leave behind a beautiful corpse. Do not die of decay.</i>"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "sumquoderis"
	bigboy = TRUE

/obj/item/rogueweapon/example/euthanasia
	name = "Euthanasia"
	desc = "A curved, flowing dagger of dappled steel, formed in one piece as if born, not made. <br> \
	Strings of rough, red hemp-rope tie in tight coils around the haft and crossguard, forming a surprisingly makeshift grip. \
	No adornments or inscription lies on the blade. Its purpose is fulfilled intrinsically, a sarkic weapon, fit for one sole purpose. \
	<i>Take the instrument into your hands, O murderer mine. The garden is on fire, and soon the stars must go out.</i>"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	icon_state = "euthanasia"

/obj/item/clothing/shoes/roguetown/boots/tabi
	name = "tabis"
	desc = "A pair of unique leather boots, platformed in the back and hooved along the toes. One must wonder if there's any \
	sense to wearing such footwear, beyond the battlefield of a banquet."
	icon_state = "river_tabi"
	item_state = "river_tabi"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	allowed_sex = list(MALE, FEMALE)
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 1

/obj/item/clothing/shoes/roguetown/boots/tabi/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_HEELS, 2) //Slay, sire.
	stepnoise_flag = STEPNOISE_HEELS

/obj/item/clothing/shoes/roguetown/boots/tabi/otavan
	name = "psydonic tabis"
	icon_state = "river_otavatabi"
	item_state = "river_otavatabi"
	color = null
	sewrepair = TRUE
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER

/obj/item/clothing/shoes/roguetown/boots/tabi/otavan/inqboots
	name = "inquisitorial tabis"
	color = null
	armor = ARMOR_PLATE

/obj/item/clothing/shoes/roguetown/boots/tabi/hardened
	name = "hardened tabis"
	color = null
	sewrepair = TRUE
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER

/obj/item/clothing/shoes/roguetown/boots/tabi/hardened/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_HONORBOUND)

// Magi1138
/obj/item/clothing/cloak/magi1138
	name = "reappropriated Xylixian cloak"
	desc = "A Xylixian Cloak, without all the bells and whistles."
	icon_state = "magi_xylix"
	item_state = "magi_xylix"
	alternate_worn_layer = TABARD_LAYER
	flags_inv = HIDEBOOB
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_CLOAK|ITEM_SLOT_ARMOR
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	nodismemsleeves = TRUE

/obj/item/clothing/mask/rogue/spectacles/magi1138
	name = "modified Nocshade lens-pair"
	desc = "A pair of Otavan Nocshade Lenses with cut and polished amythortz lenses."
	icon_state = "magi_glasses"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/suit/roguetown/shirt/dress/willmbrink
	name = "padded dress"
	desc = "A padded, sleeved dress. The padding looks far more for fluff, than to act as armour, however."
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	icon_state = "willmbrink_dress"
	sleevetype = "willmbrink_dress"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

// NEROCAVALIER
/obj/item/rogueweapon/example/nero_sylvanlsword
	name = "sylvan longsword"
	desc = "The blades of Men are broad, heavy, and simple in countenance. This is no such blade. \n\
			\n\
			It is as slender as a riverland reed, yet with an edge as keen as winter lightning. \
			Its golden hilt, wrought in softened hue and swaddled in leather dark as the heart of a cedar grove, \
			flows into curved quillons fashioned in the likeness of reaching branches.\n\
			\n\
			It is said these blades seek to paint the battlefield a sunset’s shade that has not been witnessed since \
			the time of the father's father. Its song is a metallic ode of rebellious mem’ry."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "sylvan_longsword"
	sheathe_icon = "sylvan_longsword"
	bigboy = TRUE

/obj/item/rogueweapon/example/nero_sylvansabre
	name = "sylvan sabre"
	desc = "An elegant fusion of auld and new, this single-edged sabre is hewn from both steel and the bark of an Azurian elk tree. \
			Traditionally, these blades would be forged from faeiron or silver, but necessity has triumphed over tradition. \
			Today, examples such as these are sometimes seen in the hands of those who have reached an accord with the duchy of Azuria."
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	icon_state = "sylvan_sabre"
	sheathe_icon = "sylvan_sabre"

/obj/item/rogueweapon/example/nero_sylvandagger
	name = "sylvan dagger"
	desc = "A classic elvish dagger is a design of elegance and beauty; its blade of silver reminiscent of water crashing upon the shore. \
			This is not that dagger. The elk wood and gold gilding of its predecessor remain, but the metal has been supplanted by steel. \
			Its blade is now long and slim, tapering off at the tip. What exists now is a cultivated knight killer."
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	icon_state = "sylvan_dagger"
	sheathe_icon = "sylvan_dagger"

/* -- REMOVED BY REQUEST. KEPT FOR POSTERITY. NOW USED AS "BLACKSTEEL LONGSWORD".
/obj/item/rogueweapon/nerocavalier/flsword
	name = "blacksteel longsword"
	desc = "A sleek blade of a dark, and burnished hue. A handle carved from a rosawood branch. A pairing that should sing a melody sweeter than any harp as it parts the air.. and yet, beautiful it may be, it is not worthy of song."
	icon_state = "flsword"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE
*/

// Desminus
/obj/item/rogueweapon/example/des_gaebolg
	name = "Gae Bolg"
	desc = "A double headed polearm with sharp curvacious edges that come to a point. \
	One side is fit with a large viscious blade whilst the dull and flattend. \
	Adorned with blackened steel that rusted to a dark crimson along the handle and blade; \
	the rust has hardened to time to ressemble blood dripping along the blade, whom over owned \
	it must not have seen it well cared for in their deliverance. \n\
	\n\ \
	Along the Handle reads a silver engraving, 'Justice in Blood'"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "gae_bolg"
	bigboy = TRUE

// Inverserun
/obj/item/rogueweapon/example/arra_amdir
	name = "Amdir"
	desc = "This is a strange weapon, a mix of Elven steel, and obvious Otavan silversmithing. \
	The blade glints with the light of reflected stars. \
	Inscribed on the leaf patterned staff is a single word in Elvish. \
	Amdir- Look Up. Along one of the braces is a psycross, dangling, jangling \
	and shining with a defiant light.\n\n\
	\"Look up. Do you not hope to see the stars? Astrata's light? Noc's gaze? Look up. \
	To do that, is to hope.\""
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "amdir"
	bigboy = TRUE

/obj/item/rogueweapon/example/inverserun_greatsword
	name = "Votive Thorns"
	desc = "Promises hurt, but so does plucking rosa. Hoping hurts, but so does looking at the beauty of Astrata's light. Pick yourself back up. Remember your promise, despite the thorns."
	icon_state = "inverse"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

// Pessime959
/obj/item/rogue/instrument/guitar/pes_guitar
	name = "Red-Stained Guitar"
	desc = "\"A song sang, love shared, and promise fulfilled. \
	A well loved guitar, stained to the colors left behind by our Weeping God.\""
	icon = 'icons/roguetown/items/donator_objects.dmi'
	icon_state = "redstainedguitar"

// Vakiova
/obj/item/clothing/cloak/vaki_gravetender
	name = "\improper Gravetender's Winter Coat"
	desc = "A fine woven coat that excels at protecting from the cold. It signifies the wearer as one who tends to those in her embrace."
	icon_state = "vaki_necradress"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

	alternate_worn_layer = TABARD_LAYER
	body_parts_covered = CHEST|GROIN|ARMS
	slot_flags = ITEM_SLOT_CLOAK
	flags_inv = HIDECROTCH|HIDEBOOB

// Sakyuzo
/obj/item/rogueweapon/sakuyzo/sword
	name = "Hævatein"
	desc = "A precious Relic of the highest rarity - a blacksteel sword coated in dragonfyre, found at the base of a river of lava. Inscribed with runic symbols, it is deeply attuned in the arcyne and serves any Spellblade as a vessel for channeling overwhelming power through it - Ironically, at the cost of requiring an aptitude to wield it."
	icon_state = "sakuyzo"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	sheathe_icon = "sakuyzo"
	bigboy = TRUE

// Ollanius
/obj/item/clothing/suit/roguetown/armor/chainmail/ollanius_maille
	name = "shoulderless haubergeon"
	desc = "A maille shirt fashioned from hundreds of interlinked steel rings. This blouse covers all the little nooks-and-crannies \
	that're neglected by a standard cuirass, save for the shoulders and biceps; a curious concession, ostensibly made for agility's sake."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	item_state = "ollanius_hoeburk"
	icon_state = "ollanius_hoeburk"
	flags_inv = HIDEBOOB

/obj/item/rogueweapon/example/ollanius_sword
	name = "azurosa-wrapped sword"
	desc = "<font color='007FFF'>I DID NO MORE THAN YOU LET ME DO.</font>"
	icon_state = "ollanius_sword"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	sheathe_icon = "ollanius_sword"

// JadeManique
/obj/item/rogue/instrument/guitar/jade_guitar
	name = "gilbranzed guitar"
	desc = "\"A sturdy guitar with gilded strings, as well as numerous nicks and scratches, poorly hidden under loving maintenance \
	The gilbranze fastens seem to be of museum quality, with a touchmark in the form of the initials 'AWE' on one end.\""
	icon = 'icons/roguetown/items/donator_objects.dmi'
	icon_state = "gilbranzeguitar"

// Nicksone
/obj/item/rogueweapon/example/ssangsudo_long
	name = "Dark Delight"
	desc = "A blade fashioned out of blackened steel with a red vein of some foreign material forged into it. An engraving in Kazengunese runs along the back of the blade. 'Relish. Relinquish. Remember.'"
	icon_state = "sssangsudo_long"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

// Stinkethstoneth
/obj/item/rogueweapon/example/stinketh_sabre
	name = "fencer's shashka"
	desc = "A heirloom shashka with guardless hilt plated in silver and adorned	with a Mamuk hide grip. A sabre's blade has been added in place of the old one, affording it lethality and reach whilst dismounted."
	icon_state = "stinketh_shashka"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

// Olympus7
/obj/item/rogueweapon/greatsword/olygsword
	name = "Gre'as'anto d'Shar"
	desc = "A profoundly lavish, late 14th century royal Yuethindrynn kriegsmesser, reforged with Hammerholdian bluntness into a \
	greatsword impregnated with dark alloy threads	that knit together forming cracks.\
	From the wielder’s perspective,<i>Dro'xun phor jal dkinoss.</i> is engraved as a reminder.\
	The center piece of The crossguard features a clan emblem of a shattered symbol of progress held together by arcane energy, \
	in place of the intersection of the cross is a slited eye within a halo, the arms of the cross are triangular.\
	This is not a blade of faith or morals, it is a tool with a purpose to it's user."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "olygsword"
	bigboy = TRUE

// SpartanBobby
/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/spartanbobby
	name = "holy astratan bascinet"
	desc = "A silver bascinet with an ornate, golden klappvisier molded in HER image.</br>‎<font color='46bacf'>ASTRATA IMPRESSED.</font>"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "astrata_impressed"

// KadenceKatari
/obj/item/clothing/head/roguetown/decoration/gazelleskull
	name = "gazelle skull"
	desc = "A skull, carved from a gazelle that rests overhead. The tribal identity of the gazelle is seen as an omen of sorts. \
	Known for being quick to act and fleetfooted, it symbolizes the need to be fast to react and the need to get out of danger. \
	Sometimes, you will encounter an insurmountable threat, and in order to survive against such a threat, \
	you must flee. That is a fact of life."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	alternate_worn_layer	= 8.9
	icon_state = "donor_skull"
	worn_offsets = list("x" = 0, "y" = 14)
	color = null

/obj/item/clothing/cloak/longest_night
	name = "Longest Night cloak"
	desc = "A silver lined cloak, capable of quickly being wrapped around the arm for comfort. \
	The Longest Night sect is an underground 'association,' those involved are often those who wish to be the least, and those who wish to be a part will never be. \
	Few know of the sect, fewer of their secrets.\ </br>Inside the cloak, woven words preach,\ </br>‎<font color='c4c9d2'>Are those within the cave to be faulted, when all they know of reality are the shadows it casts on the wall?\
		</br>Fault or not, it falls upon us to lead them out of that wretched cave.</font>"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	experimental_inhand = FALSE
	experimental_onback = FALSE
	alternate_worn_layer = 16
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "night_cloak"
	lefthand_file = 'icons/mob/inhands/weapons/rogue_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/rogue_righthand.dmi'
	item_state = "night_cloak"
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_BACK_L

/obj/item/rogueweapon/example/dussack/moonlight
	name = "moonlight dussack"
	desc = "A curved blade with a sharpened short-edge on the back. Originating in Grenzelhoft, dussack mostly refers to a training item for fechters, however \
	sometimes seen are steel blades like these with a rounded-tip, a strong cutting weapon that permits some thrusting, not too dissimilar to the Aavnic's szabla sabres or the messer. This one is made of a unique alloy it seems, bearing hints of blue. \
	Arcyne energy seems to travel through it quite a bit easier."
	icon_state = "kadedussack"
	sheathe_icon = "kadedussack"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	grid_height = 64
	grid_width = 64

/obj/item/rogueweapon/example/kadeguandao
	name = "Dawn Cometh"
	desc = "A polearm fashioned after those in lingyue. How it ended up here is a wonder. It bears only one true cutting edge, though the false edge is sometimes used for hooking blades away. \
	The blade is curved and bears some sort of yari-cross guard to catch blades. Wrapped around the wood handle is red string, taut and tight. \
	On one strand, a bell like that of a xylixian's lies dormant. It might've rung once, but now it is silent.\
	</br>‎<font color='ab6141'>	Still morning comes, and you can't outrun</br></font>‎<font color='e0b172'> 	the warm glow of the sun.</font>"
	icon_state = "kadedao"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	grid_height = 64
	grid_width = 64
	bigboy = TRUE

/obj/item/rogueweapon/example/kadedao
	name = "Spring Cometh"
	desc = "A blade fashioned after Lingyue's 'Niuweidao,' known mostly for featuring in their fictional literature. How it ended up here is a wonder. It boasts a single profiled cutting edge, and a crescent within the false edge \
	This blade has a sort of crossguard, which is uncommon for most dao, more often is a Hūshǒu, a disc-shaped guard similar to Tsubas in Kazengun. Instead of a pommel, there's a ring with red string tied around it, taut and tight. \
	On one strand, a bell like that of a xylixian's lies dormant. It might've rung once, but now it is silent.\
	</br>‎<font color='ab6141'>	'Cause winter will end just the same</br></font>‎<font color='e0b172'> 	no matter what</font>"
	icon_state = "kadedaosword"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	grid_height = 64
	grid_width = 64
	bigboy = TRUE

/obj/item/clothing/suit/roguetown/armor/leather/druid/kade
	name = "shortened druidic robes"
	desc = "A set of armor, more akin to robes than anything. Layers of bark, cloth, branches, and leather coat the body, as is traditional. Though, these appear to be more personalized to fit a user seeking more mobility and less restriction on the body."
	icon_state = "kadedruidarmor"
	item_state = "kadedruidarmor"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	flags_inv = null


// Racobio
/obj/item/rogueweapon/woodstaff/implement/racobio

	base_implement_name = "Obsidian Tower"
	name = "Obsidian Tower"
	desc = "An exceptionally long, smooth staff of polished black obsidian. It lacks the traditional gem-top of most casting implements. Careful observation would note that the flawless obelisk of stone does not reflect nearby lights, but light from some other place."
	icon_state = "racobiostaff"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/rogueweapon/woodstaff/implement/grand/magos/racobio

	base_implement_name = "Obsidian Tower"
	name = "Obsidian Tower"
	desc = "An exceptionally long, smooth staff of polished black obsidian. It lacks the traditional gem-top of most casting implements. Careful observation would note that the flawless obelisk of stone does not reflect nearby lights, but light from some other place."
	icon_state = "racobiostaff"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	possible_item_intents = list(/datum/intent/spear/bash/staff/onehand, /datum/intent/magos_electrocute)
	gripped_intents = list(/datum/intent/spear/bash/staff, /datum/intent/mace/smash/wood/ranged, /datum/intent/magos_electrocute)

/obj/item/rogueweapon/woodstaff/implement/racobio/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.8,"sx" = -9,"sy" = 5,"nx" = 9,"ny" = 5,"wx" = -4,"wy" = 4,"ex" = 4,"ey" = 4,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 32,"eturn" = -23,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.8,"sx" = 8,"sy" = 0,"nx" = -1,"ny" = 0,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)

// Cobb Anti-Christ
/obj/item/rogueweapon/sword/long/cobb
	name = "\improper Conviction"
	desc = "This longsword appears at first glance to be a replica of the silver-alloyed Psydonic Longsword of the Orthodoxy's many soldiers, though it is clearly made of steel and by a foreign smith imitating the design. \
	The cross-guard is gilded in gold, and etched with tiny, abstract emblems to resemble the Ten; what passes to resembling a sun, a flower, a moon and so on. \
	The hilt, wrapped in a blackened leather strap, was fashioned out of chestnut and whittled for a central waistline. \
	The pommel itself, a steel disc, was embedded with a large blue gem, faceted such that on a close look, one could be able to just see through it.<br><br>\
	Perhaps most notably about this sword is that it was never bereft of the silver psycross that was wrapped around the base of the blade and hilt both, tightly woven like an imprisoning chain."
	icon_state = "jehanpsysword"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

// Athena14
/obj/item/rogueweapon/sword/rapier/athena
	name = "Solace"
	desc = "A rapier bearing a glimmer of which only Psydonic silver can give, though it differs immensely from the standards seen within the Otavan Orthodoxy. \
	Following a much older design from the daes of Elder Rock's oldest silver smiths, or simply in imitation of their ancient and revered crafts. \
	Its crossguards are absent with its profile greatly decreased, favoring a much slimmer design in exchange for protection. \
	Strangely the silver appears to have dulled, whether from time or an unknown circumstance. \
	Much of the blade has thusly lost its color, however some fragments remain.<br><br>\
	<font color='1B1B2A'>'Even though He may be gone, we have not lost the ability to Endure hardship.'</font>"
	icon_state = "athena_psyrapier"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

// Aticius
/obj/item/rogueweapon/sword/long/aticius
	name = "For Love's Sake"
	desc = "An oversized cleaver, fashioned out of polished gilbranze. A psycruciform starguard fits at the hilt, where a strip of cloth has been tied, dyed in Eoran pink.<br>\
	The metal is not alive. Perhaps it never will be. Perhaps that is the point. A blade for a tyme that is not now, and may never be - yet it is here, and undeniable.<br>\
	'Liebe. Do you know how long forever is?'<br>\
	'Liebe. This is a promise to remember. From me, to you.'<br>\
	'I promise that, 'til the sands are amaranthine and Noc wanders darkly...'<br>\
	'That I will be here with you. For love's sake.'"
	icon_state = "fls"
	sheathe_icon = "fls"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	swingsound = BLADEWOOSH_HUGE

/obj/item/rogueweapon/sword/long/aticius/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ODD, HERESYDESC_GILBRANZE_ARTIFICE))

// Waffai
/obj/item/rogueweapon/example/waffai_broadsword
	name = "Weeper's Lathe"
	desc = "'This will happen again. It will all happen again, forever. We are mere vermin to be crushed upon the wheel of fate itself- over and over as She spins the wheel and LAUGHS AT GOD!'"
	icon_state = "pretzelgsword"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/example/waffai_flamberge
	name = "Xenolalia"
	desc = "Excerpt, Ordres des Pauvres Chevaliers d'SYON, (16th Edition, published 1501): <br> 'Hark! This is my testament; if you truly believe in kindness, know this. It must be cultivated; it must be won, fiercely! And it must be defended- with every last drop of blood! God, called PSYDON, has entrusted us with the world itself- how can we be so prideful as to judge it?'"
	icon_state = "pretzelflam"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

// Octus
/obj/item/rogueweapon/greatsword/falling_star
	name = "Falling Star"
	desc = "A curved executioner's blade designated as suicidal because of its ridiculously unwieldy nature. \
	Its niche gained popularity among Graggarite warlords for its sheer raw force and homage to the Darkstar, a descending omen of devastation and war. \
	The curved blade design makes it suitable for swings and chops, but poor for stabbing victims."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "fallingstar"

// Oddbomber3768
/obj/item/clothing/head/roguetown/halo
	name = "halo"
	desc = "<font color='FFFF00'>'Don't forget, I'm with you in the dark.'</font>"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	alternate_worn_layer = HALO_LAYER
	body_parts_covered = null
	resistance_flags = FIRE_PROOF | ACID_PROOF
	icon_state = "chiv_halo"
	item_state = "chiv_halo"
	smeltresult = /obj/item/ingot/gold
	max_integrity = 777

/obj/item/rogueweapon/sword/long/aasimar
	name = "solar longsword"
	desc = "A long blade of polished gilbranze, unfettered by Aeon's grasp. Solar motifs decorate the crossguard, denoting it as a weapon of \
	Astrata's earliest legionnaires. The only imperfections along its edge are crusty smudges of crimson; the last remnants from a war known \
	only through scripture."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "chiv_alongblade"
	sheathe_icon = "chiv_alongblade"
	smeltresult = /obj/item/ingot/aaslag

/obj/item/rogueweapon/mace/steel/aasimar
	name = "solar mace"
	desc = "Shaped bronze, solar might. </br>Bulwark of Her legionnaires. </br>Sundering darkness."
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	icon_state = "chiv_amace"
	smeltresult = /obj/item/ingot/aaslag

/obj/item/rogueweapon/spear/boar/aasimar
	name = "solar spear"
	desc = "Once believed to've been a standard of Astrata's ancient legions, the fabric has long-rotten off the shaft. Even so, the polished \
	gilbranze underneath still looks as tough as the dae it was first forged."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "chiv_aspear"
	smeltresult = /obj/item/ingot/aaslag

/obj/item/rogueweapon/spear/partizan/aasimar
	name = "solar spear"
	desc = "Once believed to've been a standard of Astrata's ancient legions, the fabric has long-rotten off the shaft. Even so, the polished \
	gilbranze underneath still looks as tough as the dae it was first forged."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "chiv_aspear"
	smeltresult = /obj/item/ingot/aaslag

/obj/item/clothing/head/roguetown/helmet/sallet/visored/aasimar
	name = "aasimari sayovard"
	desc = "Statuesque beauty, forever preserved in polished gilbranze."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "chiv_adeathmask"
	smeltresult = /obj/item/ingot/aaslag
	chunkcolor = "#532e25"
	worn_offsets = list("x" = 0, "y" = 1) //Offset to account for the adjustable aura.

/obj/item/clothing/head/roguetown/helmet/sallet/visored/aasimar/ComponentInitialize()
	..()
	AddComponent(/datum/component/adjustable_clothing, (HEAD|EARS|HAIR|NOSE|EYES), HIDEEARS|HIDEFACE|HIDESNOUT|HIDEHAIR, null, 'sound/magic/bless.ogg', FOV_BEHIND, UPD_HEAD) //Hatcheted fix for now.

/obj/item/clothing/head/roguetown/helmet/sallet/visored/aasimar/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Right-clicking can either reveal or hide the helmet's ornamental halo.")

/obj/item/clothing/neck/roguetown/bevor/aasimar
	name = "aasimari gorget"
	desc = "Chiseled lips of polished gilbranze, forever curled to mimic an expression you can't quite parse."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "chiv_abevor"
	smeltresult = /obj/item/ingot/aaslag
	chunkcolor = "#532e25"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/aasimar
	name = "aasimari cuirass"
	desc = "A cuirass of polished gilbranze, tasseted and pauldroned. It has been meticulously sculpted to only fit the physique of its wearer; \
	one of Astrata's divine legionnaires."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "chiv_acuirass"
	smeltresult = /obj/item/ingot/aaslag
	chunkcolor = "#532e25"
	allowed_sex = list(FEMALE) //Donator-exclusive to a Female Aasimar character. Applies to all other non-headpieces in the '/aasimar' branch.

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/aasimar
	name = "aasimari cuirass"
	desc = "A cuirass of polished gilbranze, tasseted and pauldroned. It has been meticulously sculpted to only fit the physique of its wearer; \
	one of Astrata's divine legionnaires."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "chiv_acuirass"
	smeltresult = /obj/item/ingot/aaslag
	chunkcolor = "#532e25"
	allowed_sex = list(FEMALE) //Donator-exclusive to a Female Aasimar character. Applies to all other non-headpieces in the '/aasimar' branch.

/obj/item/clothing/under/roguetown/platelegs/aasimar
	name = "aasimari plated chausses"
	desc = "Plated chausses of polished gilbranze, unfettered by Aeon's grasp. It has been meticulously sculpted to only fit the physique of its wearer; \
	one of Astrata's divine legionnaires."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "chiv_achaussus"
	smeltresult = /obj/item/ingot/aaslag
	chunkcolor = "#532e25"
	allowed_sex = list(FEMALE)

/obj/item/clothing/shoes/roguetown/boots/armor/aasimar
	name = "aasimari plated boots"
	desc = "Boots of polished gilbranze, kept clean from mud and blood. It has been meticulously sculpted to only fit the physique of its wearer; \
	one of Astrata's divine legionnaires."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "chiv_aboots"
	smeltresult = /obj/item/ingot/aaslag
	chunkcolor = "#532e25"
	allowed_sex = list(FEMALE)

/obj/item/clothing/gloves/roguetown/plate/aasimar
	name = "aasimari plated gauntlets"
	desc = "Gauntlets of polished gilbranze, grooved to ensure bloodied grips don't slip. It has been meticulously sculpted to only fit the physique of its wearer; \
	one of Astrata's divine legionnaires."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "chiv_agauntlets"
	smeltresult = /obj/item/ingot/aaslag
	chunkcolor = "#532e25"
	allowed_sex = list(FEMALE)

/obj/item/clothing/wrists/roguetown/bracers/aasimar
	name = "aasimari bracers"
	desc = "Bracers of polished gilbranze, fluted with arterial designs. It has been meticulously sculpted to only fit the physique of its wearer; \
	one of Astrata's divine legionnaires."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "chiv_abracers"
	smeltresult = /obj/item/ingot/aaslag
	chunkcolor = "#532e25"
	allowed_sex = list(FEMALE)

// Lagomorphica, Stalkerino
/obj/item/clothing/head/roguetown/helmet/shadowplate
	name = "scourge mantle"
	desc = "Gilded fangs, darkened iron; a warning of the venom not held by itself, but by the one who has taken up this mantle."
	item_state = "chiv_drowhelm"
	icon_state = "chiv_drowhelm"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	adjustable = CAN_CADJUST
	emote_environment = 3
	body_parts_covered = FULL_HEAD
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDESNOUT
	flags_cover = HEADCOVERSEYES
	body_parts_covered = HEAD|EARS|HAIR|NOSE|EYES|MOUTH
	block2add = FOV_BEHIND
	smeltresult = /obj/item/ingot/drow
	smelt_bar_num = 2
	stack_fovs = TRUE
	worn_offsets = list("x" = 0, "y" = 2)

/obj/item/clothing/head/roguetown/helmet/shadowplate/ComponentInitialize()
	..()
	AddComponent(/datum/component/adjustable_clothing, (HEAD|EARS|HAIR), (HIDEEARS), null, 'sound/items/visor.ogg', null, UPD_HEAD)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)

/obj/item/clothing/head/roguetown/helmet/shadowplate/attackby(obj/item/W, mob/living/user, params)
	..()
	if(!(istype(W, /obj/item/natural/feather) && !detail_tag))
		return
	user.visible_message(span_warning("[user] adds [W] to [src]."))
	user.transferItemToLoc(W, src, FALSE, FALSE)
	detail_color = COLOR_WHITE
	detail_tag = "_detail"
	update_icon()
	if(loc == user && ishuman(user))
		var/mob/living/carbon/H = user
		H.update_inv_head()

/obj/item/clothing/head/roguetown/helmet/shadowplate/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[get_detail_state(icon_state)][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/rogueweapon/flail/peasantwarflail/drow
	name = "skikudic greatflail"
	desc = "Bend the knee."
	icon_state = "drowgreatflail"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	wdefense = 6
	minstr = 12
	anvilrepair = /datum/skill/craft/weaponsmithing
	smeltresult = /obj/item/ingot/drow

/obj/item/rogueweapon/flail/peasantwarflail/drow/alt
	icon_state = "drowgreatflailb"

/obj/item/rogueweapon/example/lagomorphica_obligatoire
	name = "Obligatoire"
	desc = "A refined, narrower sword of correction and punishment, a representation of the original symbolism of the blade: authority, judgement, and \
	divine sanction. To draw it is to act in the name of the Sun-Tyrants order itself, and to know that you are just."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "lago_zestysword"
	sheathe_icon = "lago_zestysword"
	bigboy = TRUE

/obj/item/rogueweapon/example/lagomorphica_delirante
	name = "Delirante"
	desc = "A slightly curved sword of Ranesheni origin, designed for cleaving bone and flesh alike to inflict punishment. A representation of the true nature of the blade: violence, combat, and \
	war. To draw it is to act in the name of the Justicar, if one can convince themselves of that."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "lago_zestycleaver"
	sheathe_icon = "lago_zestycleaver"
	bigboy = TRUE

/obj/item/rogueweapon/example/lagomorphica_traitresse
	name = "Traitresse"
	desc = "A large, singular piece of metal sharpened to a killing edge and embedded within a handle of wood. There is no representation or nature to this - it does not try to deceive, or pretend it \
	is something it is not. To draw it is to act in the name of oneself, and to finally accept glorious purpose."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "lago_buriedpolearmwrapalt"
	bigboy = TRUE

/obj/item/rogueweapon/example/stalkerino_drowsword
	name = "skikudic sword"
	desc = "A rare combination of appearance and functionality, rare for the Drow that is. A wise matriarch shares the view of the past, one can't retain their nobility without a sword. As gilded and \
	threatening it may be, it won't make your ears longer."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "stalkerino_drowsword"
	sheathe_icon = "stalkerino_drowsword"
	bigboy = TRUE
	smeltresult = /obj/item/ingot/drow

/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/donator_stalkerino
	name = "skikuldic crossbow"
	desc = "A stripped down, yet metallic crossbow specifically made for the small engagement ranges of the Underdark and caverns. A practical Lady protects their image by never showing themselves - after \
	all, your image is something to hide deep under a cave."
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	icon_state = "stalkerino_crossbowalt0"
	item_state = "stalkerino_crossbowalt"
	smeltresult = /obj/item/ingot/drow

/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/slurbow/donator_stalkerino
	name = "skikuldic slurbow"
	desc = "A stripped down, yet metallic slurbow specifically made for the small engagement ranges of the Underdark and caverns. A practical Lady protects their image by never showing themselves - after \
	all, your image is something to hide deep under a cave."
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	icon_state = "stalkerino_crossbowalt0"
	item_state = "stalkerino_crossbowalt"
	smeltresult = /obj/item/ingot/drow

/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/donator_stalkerino
	name = "skikudic savoyard"
	desc = "A helmet forged in the great Underdark, no doubt a Duergar had a hand in making this. The material has started to lose its color under Astrata's gaze, yet one feature stands above all - a combination \
	of a visor and gold that inspires happiness, or tries to. Lighten up, will you?"
	icon_state = "stalkerino_smilehelm"
	item_state = "stalkerino_smilehelm"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	smeltresult = /obj/item/ingot/drow

// Truill
/obj/item/rogueweapon/sword/long/oldpsysword/donator_truill
	name = "beflowered longsword"
	desc = "A longsword belonging to the Order of Saint Eora, wrapped in thorny vines that prickle the hand-that-grasps. Rosas, calendulas, and \
	matricarias decorate the blade like a steel-edged bouquet; a colorful reminder that evil can never hope to tarnish Psydonia's beauty."
	icon_state = "truill_flowerblade"
	sheathe_icon = "truill_flowerblade"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/sword/long/oldpsysword/donator_truill/pickup(mob/living/user)
	. = ..()
	to_chat(user, span_warning ("The thorns prick me."))
	user.adjustBruteLoss(1)

/obj/item/rogueweapon/sword/long/cleric/donator_truill
	name = "beflowered longsword"
	desc = "A longsword belonging to the Order of Saint Eora, wrapped in thorny vines that prickle the hand-that-grasps. Rosas, calendulas, and \
	matricarias decorate the blade like a steel-edged bouquet; a colorful reminder that evil can never hope to tarnish Psydonia's beauty."
	icon_state = "truill_flowerblade"
	sheathe_icon = "truill_flowerblade"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE

/obj/item/rogueweapon/sword/long/cleric/donator_truill/pickup(mob/living/user)
	. = ..()
	to_chat(user, span_warning ("The thorns prick me."))
	user.adjustBruteLoss(1)

/obj/item/rogueweapon/sword/long/psysword/donator_truill
	name = "beflowered silver longsword"
	desc = "A longsword belonging to the Order of Saint Eora, wrapped in thorny vines that prickle the hand-that-grasps. Rosas, calendulas, and \
	matricarias decorate the blade like a silver-edged bouquet; a colorful reminder that evil can never hope to tarnish Psydonia's beauty."
	icon_state = "truill_flowerbladesil"
	sheathe_icon = "truill_flowerbladesil"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	bigboy = TRUE
	is_silver = TRUE

/obj/item/rogueweapon/sword/long/psysword/donator_truill/pickup(mob/living/user)
	. = ..()
	to_chat(user, span_warning ("The thorns prick me."))
	user.adjustBruteLoss(1)

// RhynnRhynn
/obj/item/rogueweapon/woodstaff/implement/greater/blacksteel/donator_rhynn
	base_implement_name = "celestial staff"
	name = "celestial staff"
	desc = "Celestial Staves, or Himmelsstäbe, are often awarded to Gefechtsgelehrter who have completed at least two \
	military campaigns. The possession of one marks the wielder as an individual who has not only seen the horrors of \
	war, but delivered them firsthand. This one happens to be crested with a special ornament."
	icon_state = "celestialstaff"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/rogueweapon/woodstaff/implement/greater/blacksteel/donator_rhynn/crested
	icon_state = "celestialstaffcrest"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/rogueweapon/woodstaff/implement/greater/blacksteel/donator_rhynn/winged
	icon_state = "celestialstaffeagle"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/rogueweapon/woodstaff/implement/greater/blacksteel/donator_rhynn/solar
	icon_state = "celestialstaffsun"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/rogueweapon/woodstaff/implement/greater/blacksteel/donator_rhynn/glow
	icon_state = "celestialstaffglow"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/clothing/cloak/donator_rhynn
	name = "ladylike longcloak"
	desc = "Ermine trimmed, dusted with fyritus. A siege mage's mantle is <i>traditionally</i> cermeonial, but that seldom keeps the more \
	fashion-minded from flaunting their Grenzelhoftian silks at any given opportunity."
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	boobed = FALSE
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	icon_state = "rhynncloak"
	item_state = "rhynncloak"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	allowed_sex = list(FEMALE) //Character-specific.
	color = CLOTHING_RED
	detail_tag = "_detail"
	detail_color = CLOTHING_WHITE

/obj/item/clothing/cloak/donator_rhynn/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/cloak/donator_rhynn/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/head/roguetown/decoration/broche
	name = "golden broche"
	desc = "Noble lapels for a noble coat."
	item_state = "broche"
	icon_state = "broche"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	color = null
	body_parts_covered = CHEST
	slot_flags = ITEM_SLOT_HEAD | ITEM_SLOT_CLOAK | ITEM_SLOT_MASK
	grid_width = 32
	grid_height = 32

/obj/item/clothing/suit/roguetown/armor/brigandine/light/donator_rhynn
	name = "jacketed brigandine"
	desc = "A lightweight jacket of studded brigandine, worn beneath a steel cuirass that's been custom-fitted to someone's bosom. While more \
	expensive than a siege mage's traditional vest, this Grenzelhoftian garbpiece offers much finer protection against one's own incendiary \
	magicks."
	item_state = "rhynnbrigandine"
	icon_state = "rhynnbrigandine"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	allowed_sex = list(FEMALE)
	sleeved_detail = TRUE
	nodismemsleeves = FALSE
	color = CLOTHING_WHITE
	detail_tag = "_detail"
	detail_color = CLOTHING_RED

/obj/item/clothing/suit/roguetown/armor/brigandine/light/donator_rhynn/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/brigandine/light/donator_rhynn/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

// Lamprey
/obj/item/clothing/head/roguetown/helmet/heavy/aventail/donator_lamprey
	name = "stechhelm"
	desc = "The froggemund's battle-ready brother from another mother, offering excellent protection at the cost of less-than-excellent visibility."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDESNOUT
	icon_state = "lamprey_stechhelm"

/obj/item/clothing/head/roguetown/helmet/heavy/aventail/iron/donator_lamprey
	name = "iron stechhelm"
	desc = "The froggemund's battle-ready brother from another mother, offering excellent protection at the cost of less-than-excellent visibility. This \
	particular variant happens to be wrought from iron."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDESNOUT
	icon_state = "lamprey_istechhelm"

// SquidQueen
/obj/item/clothing/suit/roguetown/armor/longcoat/donator_squidqueen_alt
	name = "frayed longcoat"
	desc = "A longcoat that has been languishing without proper care for longer than you'd dare to \
	imagine."
	icon_state = "squid_fraycoat"
	item_state = "squid_fraycoat"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	allowed_sex = list(FEMALE)
	color = null

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/donator_squidqueen_alt
	name = "frayed longcoat"
	desc = "A longcoat that has been languishing without proper care for longer than you'd dare to \
	imagine. </br>'Had I tried to be your friend, would it have made a difference?'"
	icon_state = "squid_fraycoat"
	item_state = "squid_fraycoat"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	allowed_sex = list(FEMALE)
	color = null

/obj/item/clothing/suit/roguetown/armor/longcoat/donator_squidqueen
	name = "ragged longcoat"
	desc = "A longcoat that has been languishing without proper care for longer than you'd dare to \
	imagine. It's hard to tell whether those brown splotches were born from sullied dyes or disturbed soil. </br>'The pain does not end in death; so get back up and go to work again.'"
	icon_state = "squid_grimecoat"
	item_state = "squid_grimecoat"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	allowed_sex = list(FEMALE)
	color = null

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/donator_squidqueen
	name = "ragged longcoat"
	desc = "A longcoat that has been languishing without proper care for longer than you'd dare to \
	imagine. It's hard to tell whether those brown splotches were born from sullied dyes or disturbed soil."
	icon_state = "squid_grimecoat"
	item_state = "squid_grimecoat"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	allowed_sex = list(FEMALE)
	color = null

/obj/item/clothing/cloak/tabard/donator_squidqueen_harlottoga
	name = "harlot's toga"
	desc = "Strips of fabric held together at the side with nothing but a few thorns, this entire thing could be ripped off in an \
	instant for dramatic naked wrestling, or to be a harlot. </br>It leaves literally nothing to the imagination besides one's \
	groin, exposing their abs, chest, and thighs to the world around them. </br>It might actually be a fanciful tablecloth repurposed."
	icon_state = "squidqueen_harlottoga"
	item_state = "squidqueen_harlottoga"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	flags_inv = HIDECROTCH
	allowed_sex = list(MALE)
	color = null
	custom_design = TRUE

// Hellpossum
/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/apostle
	name = "apostolic cuirass"
	desc = "The one whom repents, whom has faith. </br> They whom remain unshaken, by the darkness of the world. </br> \
	They are whom shall know true peace."
	icon_state = "apostlecuirass"
	item_state = "apostlecuirass"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/suit/roguetown/armor/plate/full/apostle
	name = "apostolic plate armor"
	desc = "Let thy blade pass upon mine flesh. </br>Let mine blood be spill't 'pon the ground. </br>\
	Let my cries touch the hearts of those I stand a'fore. </br>Let mine be the last sacrifice."
	icon_state = "apostleplate"
	item_state = "apostleplate"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/robed
	name = "\improper Knight-Apostle's raiment"
	desc = "The one whom repents, whom has faith. </br> They whom remain unshaken, by the darkness of the world. </br> \
	They are whom shall know true peace."
	icon_state = "robedcuirass"
	item_state = "robedcuirass"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	detail_tag = "_detail"
	boobed_detail = FALSE
	color = null
	detail_color = CLOTHING_WHITE

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/robed/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/robed/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/fluted/robed
	name = "\improper Knight-Apostle's heavy raiment"
	desc = "Let thy blade pass upon mine flesh. </br>Let mine blood be spill't 'pon the ground. </br>\
	Let my cries touch the hearts of those I stand a'fore. </br>Let mine be the last sacrifice."
	item_state = "robedplate"
	icon_state = "robedplate"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	detail_tag = "_detail"
	boobed_detail = FALSE
	color = null
	detail_color = CLOTHING_WHITE

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/fluted/robed/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/fluted/robed/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/plate/full/robed
	name = "\improper Knight-Apostle's heavy raiment"
	desc = "Let thy blade pass upon mine flesh. </br>Let mine blood be spill't 'pon the ground. </br>\
	Let my cries touch the hearts of those I stand a'fore. </br>Let mine be the last sacrifice."
	item_state = "robedplate"
	icon_state = "robedplate"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	detail_tag = "_detail"
	boobed_detail = FALSE
	color = null
	detail_color = CLOTHING_WHITE

/obj/item/clothing/suit/roguetown/armor/plate/full/robed/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/plate/full/robed/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate/apostle
	name = "apostolic cuirass"
	desc = "The one whom repents, whom has faith. </br> They whom remain unshaken, by the darkness of the world. </br> \
	They are whom shall know true peace."
	icon_state = "apostlecuirass"
	item_state = "apostlecuirass"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate/robed
	name = "\improper Knight-Apostle's raiment"
	desc = "The one whom repents, whom has faith. </br> They whom remain unshaken, by the darkness of the world. </br> \
	They are whom shall know true peace."
	icon_state = "robedcuirass"
	item_state = "robedcuirass"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	detail_tag = "_detail"
	boobed_detail = FALSE
	color = null
	detail_color = CLOTHING_WHITE

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate/robed/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate/robed/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate/apostle
	name = "apostolic plate armor"
	desc = "Let thy blade pass upon mine flesh. </br>Let mine blood be spill't 'pon the ground. </br>\
	Let my cries touch the hearts of those I stand a'fore. </br>Let mine be the last sacrifice."
	icon_state = "apostleplate"
	item_state = "apostleplate"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate/robed
	name = "\improper Knight-Apostle's heavy raiment"
	desc = "Let thy blade pass upon mine flesh. </br>Let mine blood be spill't 'pon the ground. </br>\
	Let my cries touch the hearts of those I stand a'fore. </br>Let mine be the last sacrifice."
	item_state = "robedplate"
	icon_state = "robedplate"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	detail_tag = "_detail"
	boobed_detail = FALSE
	color = null
	detail_color = CLOTHING_WHITE

/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate/robed/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate/robed/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/ornate/robed
	name = "\improper Knight-Apostle's heavy raiment"
	desc = "Let thy blade pass upon mine flesh. </br>Let mine blood be spill't 'pon the ground. </br>\
	Let my cries touch the hearts of those I stand a'fore. </br>Let mine be the last sacrifice."
	item_state = "robedplate"
	icon_state = "robedplate"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	detail_tag = "_detail"
	boobed_detail = FALSE
	color = null
	detail_color = CLOTHING_WHITE

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/ornate/robed/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/ornate/robed/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/head/roguetown/helmet/bascinet/apostle
	name = "\improper Knight-Apostle's heavy burgonet" //Note; rebuilding these helmets were the only way - to my knowledge - to make these custom details work.
	desc = "O' Father, hear my cry! Seat me by Your side as my death comes! </br> \
	Make of me one within Your glories as I fall! </br> \
	Let the world, through my deeds, once more see Your favor!" //A bit messy, but it works. Might be worth revisiting to properly optimize, later.
	item_state = "apostleburgeonet"
	icon_state = "apostleburgeonet"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	adjustable = CAN_CADJUST
	emote_environment = 3
	body_parts_covered = FULL_HEAD
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDESNOUT
	flags_cover = HEADCOVERSEYES | HEADCOVERSMOUTH
	block2add = FOV_BEHIND
	smeltresult = /obj/item/ingot/steel
	smelt_bar_num = 2
	stack_fovs = TRUE

/obj/item/clothing/head/roguetown/helmet/bascinet/apostle/ComponentInitialize()
	..()
	AddComponent(/datum/component/adjustable_clothing, (HEAD|EARS|HAIR), (HIDEEARS|HIDEHAIR), null, 'sound/items/visor.ogg', null, UPD_HEAD)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)

/obj/item/clothing/head/roguetown/helmet/bascinet/apostle/attackby(obj/item/W, mob/living/user, params)
	..()
	if(!(istype(W, /obj/item/natural/feather) && !detail_tag))
		return
	var/choice = tgui_input_list(user, "Choose a color.", "Wings", COLOR_MAP)
	user.visible_message(span_warning("[user] adds [W] to [src]."))
	user.transferItemToLoc(W, src, FALSE, FALSE)
	detail_color = COLOR_MAP[choice]
	detail_tag = "_detail"
	update_icon()
	if(loc == user && ishuman(user))
		var/mob/living/carbon/H = user
		H.update_inv_head()

/obj/item/clothing/head/roguetown/helmet/bascinet/apostle/aventail
	adjustable = CAN_CADJUST
	emote_environment = 3
	body_parts_covered = FULL_HEAD|NECK
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR
	block2add = FOV_RIGHT|FOV_LEFT
	max_integrity = ARMOR_INT_HELMET_HEAVY_STEEL + ARMOR_INT_HELMET_HEAVY_ADJUSTABLE_PENALTY //Froggemunds, galore!
	smeltresult = /obj/item/ingot/steel
	smelt_bar_num = 2
	armor_class = ARMOR_CLASS_HEAVY //For the worthy - or in this case, the knightly.

/obj/item/clothing/head/roguetown/helmet/bascinet/apostle/aventail/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, (HEAD|EARS|HAIR|MOUTH|NECK), (HIDEEARS|HIDEHAIR), null, 'sound/items/visor.ogg', null, UPD_HEAD)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)

/obj/item/clothing/head/roguetown/helmet/bascinet/apostle_winged
	name = "\improper Knight-Apostle's winged burgonet"
	desc = "O' Psydon, see of Your servant. For I walk only where You have bid of me to. </br> \
	Stand only within the places that You have blessed of me to. </br> \
	And sing only the hymn and word You have gifted me to."
	item_state = "wingedburgeonet"
	icon_state = "wingedburgeonet"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	adjustable = CAN_CADJUST
	emote_environment = 3
	body_parts_covered = FULL_HEAD
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDESNOUT
	flags_cover = HEADCOVERSEYES | HEADCOVERSMOUTH
	block2add = FOV_BEHIND
	smeltresult = /obj/item/ingot/steel
	smelt_bar_num = 2
	stack_fovs = TRUE

/obj/item/clothing/head/roguetown/helmet/bascinet/apostle_winged/ComponentInitialize()
	..()
	AddComponent(/datum/component/adjustable_clothing, (HEAD|EARS|HAIR), (HIDEEARS|HIDEHAIR), null, 'sound/items/visor.ogg', null, UPD_HEAD)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)

/obj/item/clothing/head/roguetown/helmet/bascinet/apostle_winged/attackby(obj/item/W, mob/living/user, params)
	..()
	if(!(istype(W, /obj/item/natural/feather) && !detail_tag))
		return
	var/choice = tgui_input_list(user, "Choose a color.", "Wings", COLOR_MAP)
	user.visible_message(span_warning("[user] adds [W] to [src]."))
	user.transferItemToLoc(W, src, FALSE, FALSE)
	detail_color = COLOR_MAP[choice]
	detail_tag = "_detail"
	update_icon()
	if(loc == user && ishuman(user))
		var/mob/living/carbon/H = user
		H.update_inv_head()

/obj/item/clothing/head/roguetown/helmet/sallet_winged
	name = "\improper Knight-Apostle's winged sallet"
	desc = "O' Lord, hear of my call. Guide me through the blackest of nights. </b> \
	Steel my heart against the temptations of the damned and wicked. </b> \
	Make of me to rest, within the warmest of places."
	item_state = "psyallet"
	icon_state = "psyallet"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	adjustable = CAN_CADJUST
	emote_environment = 3
	body_parts_covered = FULL_HEAD
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDESNOUT
	flags_cover = HEADCOVERSEYES
	body_parts_covered = HEAD|EARS|HAIR|NOSE|EYES
	block2add = FOV_BEHIND
	smeltresult = /obj/item/ingot/steel
	smelt_bar_num = 2
	stack_fovs = TRUE

/obj/item/clothing/head/roguetown/helmet/sallet_winged/ComponentInitialize()
	..()
	AddComponent(/datum/component/adjustable_clothing, (HEAD|EARS|HAIR), (HIDEEARS|HIDEHAIR), null, 'sound/items/visor.ogg', null, UPD_HEAD)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_FENCERDEXTERITY)

/obj/item/clothing/head/roguetown/helmet/sallet_winged/attackby(obj/item/W, mob/living/user, params)
	..()
	if(!(istype(W, /obj/item/natural/feather) && !detail_tag))
		return
	var/choice = tgui_input_list(user, "Choose a color.", "Wings", COLOR_MAP)
	user.visible_message(span_warning("[user] adds [W] to [src]."))
	user.transferItemToLoc(W, src, FALSE, FALSE)
	detail_color = COLOR_MAP[choice]
	detail_tag = "_detail"
	update_icon()
	if(loc == user && ishuman(user))
		var/mob/living/carbon/H = user
		H.update_inv_head()

/obj/item/clothing/head/roguetown/helmet/sallet_winged/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[get_detail_state(icon_state)][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

// RosySaturnidae
/obj/item/clothing/mask/rogue/facemask/steel/maille/birdmask
	name = "beaked mask"
	desc = "A plated steel mask made to resemble a bird's beak.<br>\
	While similar to the long masks of Pestra's faithful, this is designed to protect against far less insidious dangers. Namely, bladed weapons.<br>\
	<font color='3399FF'>'The magpie's song, a fleeting flight, guides the heart through the encroaching night.'</font>"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "birdmask"

/obj/item/clothing/mask/rogue/facemask/steel/maille/birdmask/ComponentInitialize()
	pass() // *flips the bird at you* (this isnt meant to be adjustable)

/obj/item/clothing/head/roguetown/wizhat/bighat
	name = "Eryn’s archwyzardly hat"
	desc = "In the oldest days, a magos’s mastery of the Arcyne was documented by the size of their hat. This one is comically large."
	icon_state = "bighat"
	detail_tag = "_detail"
	altdetail_tag = "_detailalt"
	dynamic_hair_suffix = "+generic"
	color = "#660fcc"
	detail_color = CLOTHING_GOLD
	altdetail_color = CLOTHING_GOLD
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	worn_offsets = list("x" = 0, "y" = 5)

/obj/item/clothing/neck/roguetown/psicross/eora/rosecollar
	name = "rosestone clasped collar"
	desc = "A simple rigid collar fashioned out of rosestone.</br>\
	<font color='FFCCFF'>'She's a giver, and a giver's even worse for folks like me...'</font>"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "rosecollar"

/obj/item/clothing/neck/roguetown/psicross/eora/rosecollar/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ODD, HERESYDESC_AASIMAR_BINDING))

// Noire
/obj/item/clothing/cloak/furcloak/woodland
	name = "woodland mantle"
	desc = "A flowing cloak that can be worn tighter or looser as the wearer deems fit. More than suitable for protection from the \
	elements, the concealment of one's identity or as a warm blanket during those cold nites."
	icon_state = "woodwalkcloak"
	item_state = "woodwalkcloak"
	boobed = FALSE
	nodismemsleeves = TRUE
	inhand_mod = TRUE
	flags_inv = HIDECROTCH|HIDEBOOB
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	color = CLOTHING_WHITE
	allowed_sex = list(MALE, FEMALE)
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	sleevetype = "shirt"
	detail_tag = "_detail"
	detail_color = 	"#365326"

/obj/item/clothing/cloak/furcloak/woodland/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/cloak/furcloak/woodland/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/cloak/furcloak/woodland/donator_noire
	name = "collared woodland mantle"
	desc = "A flowing cloak that can be worn tighter or looser as the wearer deems fit. More than suitable for protection from the \
	elements, the concealment of one's identity or as a warm blanket during those cold nites. This one has exchanged the traditional \
	scarf in favor of a broad, padded collar."
	icon_state = "noirecloak"
	item_state = "noirecloak"

/obj/item/clothing/head/roguetown/roguehood/shawlhood
	name = "shawl"
	desc = "A distant cousin to the Naledian hijab, shawls like these offer plenty of coverage for the wearer's head and neck. It's looser \
	on the head than most hoods, in order to preserve one's perception in the places where it'd count."
	item_state = "shawl"
	icon_state = "shawl"
	hidesnoutADJ = FALSE
	flags_inv = HIDEEARS|HIDEHAIR|HIDEFACIALHAIR	//Does not hide face.
	block2add = null
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	color = null

/obj/item/clothing/head/roguetown/roguehood/shawlhood/woodland
	name = "woodland shawl"
	desc = "A distant cousin to the Naledian hijab, shawls like these offer plenty of coverage for the wearer's head and neck. It's looser \
	on the head than most hoods, in order to preserve one's perception in the places where it'd count."
	color = "#365326"

/obj/item/clothing/suit/roguetown/armor/brigandine/light/woodland
	name = "woodland brigandine"
	desc = "A set of fitted brigandine armour featuring a hardened leather further reinforced with steel plates beneath, worn over a light \
	maille shirt. Its similarity to the Azurian Warden's brigandine is no accident. Rosawood's Elven Rangers had shared its design with \
	their fellows, who had adapted it further for their own needs. Armour such as this is oft worn by the Wardens that range Rosawood as well."
	item_state = "woodwalkerbrig"
	icon_state = "woodwalkerbrig"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	detail_color = "#697F5C"
	detail_tag = "_detail"

/obj/item/clothing/suit/roguetown/armor/brigandine/light/woodland/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/brigandine/light/woodland/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/woodland
	name = "woodland brigandine"
	desc = "A set of fitted brigandine armour featuring a hardened leather further reinforced with steel plates beneath, worn over a light \
	maille shirt. Its similarity to the Azurian Warden's brigandine is no accident. Rosawood's Elven Rangers had shared its design with \
	their fellows, who had adapted it further for their own needs. Armour such as this is oft worn by the Wardens that range Rosawood as well."
	item_state = "woodwalkerbrig"
	icon_state = "woodwalkerbrig"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	detail_color = "#697F5C"
	detail_tag = "_detail"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/woodland/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/woodland/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/chainmail/woodland
	name = "woodland brigandine"
	desc = "A set of fitted brigandine armour featuring a hardened leather further reinforced with steel plates beneath, worn over a light \
	maille shirt. Its similarity to the Azurian Warden's brigandine is no accident. Rosawood's Elven Rangers had shared its design with \
	their fellows, who had adapted it further for their own needs. Armour such as this is oft worn by the Wardens that range Rosawood as well."
	item_state = "woodwalkerbrig"
	icon_state = "woodwalkerbrig"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	detail_color = "#697F5C"
	detail_tag = "_detail"

/obj/item/clothing/suit/roguetown/armor/chainmail/woodland/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/chainmail/woodland/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/leather/studded/woodland
	name = "woodland brigandine"
	desc = "A set of fitted brigandine armour featuring a hardened leather further reinforced with steel plates beneath, worn over a light \
	maille shirt. Its similarity to the Azurian Warden's brigandine is no accident. Rosawood's Elven Rangers had shared its design with \
	their fellows, who had adapted it further for their own needs. Armour such as this is oft worn by the Wardens that range Rosawood as well."
	item_state = "woodwalkerbrig"
	icon_state = "woodwalkerbrig"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	detail_color = "#697F5C"
	detail_tag = "_detail"

/obj/item/clothing/suit/roguetown/armor/leather/studded/woodland/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/leather/studded/woodland/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/woodland
	name = "woodland brigandine"
	desc = "A set of fitted brigandine armour featuring a hardened leather further reinforced with steel plates beneath, worn over a light \
	maille shirt. Its similarity to the Azurian Warden's brigandine is no accident. Rosawood's Elven Rangers had shared its design with \
	their fellows, who had adapted it further for their own needs. Armour such as this is oft worn by the Wardens that range Rosawood as well."
	item_state = "woodwalkerbrig"
	icon_state = "woodwalkerbrig"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	detail_color = "#697F5C"
	detail_tag = "_detail"

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/woodland/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/woodland/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/woodland
	name = "woodland brigandine"
	desc = "A set of fitted brigandine armour featuring a hardened leather further reinforced with steel plates beneath, worn over a light \
	maille shirt. Its similarity to the Azurian Warden's brigandine is no accident. Rosawood's Elven Rangers had shared its design with \
	their fellows, who had adapted it further for their own needs. Armour such as this is oft worn by the Wardens that range Rosawood as well."
	item_state = "woodwalkerbrig"
	icon_state = "woodwalkerbrig"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	detail_color = "#697F5C"
	detail_tag = "_detail"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/woodland/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/woodland/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/suit/roguetown/armor/brigandine/light/woodland/plackart
	item_state = "woodwalkerbrigp"
	icon_state = "woodwalkerbrigp"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/woodland/plackart
	item_state = "woodwalkerbrigp"
	icon_state = "woodwalkerbrigp"

/obj/item/clothing/suit/roguetown/armor/chainmail/woodland/plackart
	item_state = "woodwalkerbrigp"
	icon_state = "woodwalkerbrigp"

/obj/item/clothing/suit/roguetown/armor/leather/studded/woodland/plackart
	item_state = "woodwalkerbrigp"
	icon_state = "woodwalkerbrigp"

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/woodland/plackart
	item_state = "woodwalkerbrigp"
	icon_state = "woodwalkerbrigp"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/woodland/plackart
	item_state = "woodwalkerbrigp"
	icon_state = "woodwalkerbrigp"

// FlyBrokenWings
/obj/item/clothing/head/roguetown/helmet/sallet/visored/flybrokenwings
	name = "decorated sallet"
	desc = "Winged in memoriam of triumphs that've molded metal into tempered, sapphiric plate. Ridged angles gift the visor a glare \
	whose intensity could only be rivaled by a templar-at-war."
	icon_state = "fly_decsallet"
	item_state = "fly_decsallet"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	worn_offsets = list("x" = 0, "y" = 2)

/obj/item/clothing/suit/roguetown/armor/brigandine/flybrokenwings
	name = "decorated brigandine"
	desc = "Sapphiric pride, meticulously cradling a darkened plackart. A particular indulgence makes itself known through the cuffs and \
	collar; silk, soft enough to swaddle one to sleep while marching."
	icon_state = "fly_decbrigandine"
	item_state = "fly_decbrigandine"
	allowed_sex = list(MALE)
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/flybrokenwings
	name = "decorated brigandine"
	desc = "Sapphiric pride, meticulously cradling a darkened plackart. A particular indulgence makes itself known through the cuffs and \
	collar; silk, soft enough to swaddle one to sleep while marching. Contrary to popular belief, the pauldrons are actually just sleeves \
	of darkened cloth."
	icon_state = "fly_decbrigandine"
	item_state = "fly_decbrigandine"
	allowed_sex = list(MALE)
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/rogueweapon/example/flybrokenwings_declance
	name = "decorated lance"
	desc = "Momentum mori."
	icon_state = "noblelance"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	bigboy = TRUE

/obj/item/rogueweapon/example/flybrokenwings_declancealt
	name = "blued decorated lance"
	desc = "Momentum mori."
	icon_state = "noblelancealt"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	bigboy = TRUE

/obj/item/caparison/flybrokenwings
	name = "decorated saiga caparison"
	desc = "Delicate cloth, golden in embroidery, for a far less delicate mammal."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	caparison_icon = 'icons/roguetown/clothing/special/donator_caparisons.dmi'
	icon_state = "decsaigacaparison"
	caparison_state = "decsaigacaparison"
	female_caparison_state = "decsaigacaparison-f"

/obj/item/clothing/barding/chain/flybrokenwings_armor
	name = "decorated plate barding"
	desc = "Alloyed plates, trimmed in gold and layered atop silk for the comfort of humenkind's second-best friend."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	barding_icon = 'icons/roguetown/clothing/special/donator_caparisons.dmi'
	icon_state = "decsaigaarmor"
	barding_state = "decsaigaarmor"
	female_barding_state = "decsaigaarmor-f"

/obj/item/rogueweapon/mace/donator_flybrokenwings_parasol
	name = "skikuldic parasol"
	desc = "A lightweight, practically made parasol using the seldom-used skikudic metal with accents of gold in its structure. Looking past the other present materials, what is also of note is the fungal-flesh, \
	carefully stretched and made into the canopy. Though its eyes do not seem to longer move."
	icon_state = "parasol_skikuldic"
	item_state = "parasol_skikuldic"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	smeltresult = /obj/item/ingot/drow
	wbalance = WBALANCE_SWIFT
	wdefense = 1
	possible_item_intents = list(/datum/intent/mace/strike/wood)
	gripped_intents = null
	special = null
	anvilrepair = /datum/skill/craft/sewing
	max_integrity = 75
	minstr = 1
	resistance_flags = FLAMMABLE
	slot_flags = null
	wlength = WLENGTH_SHORT
	w_class = WEIGHT_CLASS_SMALL
	grid_width = 32
	grid_height = 64
	dropshrink = 0.75
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	force = 6
	force_wielded = 6
	var/active_item = FALSE

/obj/item/rogueweapon/mace/donator_flybrokenwings_parasol/pickup(mob/living/user, slot)
	. = ..()
	active_item = TRUE
	ADD_TRAIT(user, TRAIT_WEATHER_PROTECTED, "[type]")

/obj/item/rogueweapon/mace/donator_flybrokenwings_parasol/dropped(mob/living/user)
	. = ..()
	if(!active_item)
		return
	active_item = FALSE
	REMOVE_TRAIT(user, TRAIT_WEATHER_PROTECTED, "[type]")

/obj/item/rogueweapon/mace/donator_flybrokenwings_parasol/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -6,"sy" = 8,"nx" = 6,"ny" = 9,"wx" = 0,"wy" = 7,"ex" = -1,"ey" = 9,"northabove" = 1,"southabove" = 1,"eastabove" = 1,"westabove" = 1,"nturn" = -50,"sturn" = 40,"wturn" = 50,"eturn" = -50,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)

/obj/item/clothing/under/roguetown/trou/artipants/donator_thistle
	name = "underdwelling artificer's trousers"
	desc = "Sturdy trousers with skikuldic buttons, fitted for a smaller-statured artificer's physique. In lieu of silks, it's common for \
	those of the Underdark to instead use crushed-up plump helmets to gift their garbs with that unique purplish hue."
	icon_state = "thistlepants"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	allowed_sex = list(FEMALE)

/obj/item/clothing/suit/roguetown/shirt/undershirt/artificer/donator_thistle
	name = "underdwelling artificer's shirt"
	desc = "Soft fabrics, interwoven to cradle both the bosom and neck. Colloquially termed as a 'turtleneck', both due to its coverage and the \
	fact that only those of shorter stature can properly wear it. It almost feels like wearing nothing at all.. <i>nothing at all!</i>"
	icon_state = "thistleturtleneck"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	allowed_sex = list(FEMALE)

/obj/item/clothing/suit/roguetown/shirt/undershirt/artificer/donator_thistle/ComponentInitialize()
	..()
	AddComponent(/datum/component/adjustable_clothing, (CHEST|VITALS), null, null, 'sound/foley/cloth_wipe (1).ogg', null, UPD_CHEST)

/obj/item/clothing/suit/roguetown/shirt/undershirt/artificer/donator_thistle/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("RMB to adjust the undershirt's coverage; it can either cover the entire torso, or be tightened up to just cover the chest.")

/obj/item/clothing/gloves/roguetown/cloth/donator_thistle
	name = "underdwelling artificer's gloves"
	desc = "Leather gloves, skikuldic cuffs, and silk padding. That last part's probably not ideal <i>(considering the fact that artificers work \
	quite a lot with incendiary materials)</i>, but the ensuing lack of callouses makes it absolutely worth it."
	icon_state = "thistlegrippers"
	item_state = "thistlegrippers"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	color = null
	allowed_sex = list(FEMALE)

/obj/item/clothing/shoes/roguetown/boots/leather/donator_thistle
	name = "underdwelling artificer's boots"
	desc = "Leather boots with thin skikuldic plates layered within the soles. Such makes it far easier to tread through mud, or - in more civilized \
	locales - stand in place for three hours straight while whittling down brass-and-bronze."
	icon_state = "thistleboots"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	allowed_sex = list(FEMALE)

/obj/item/clothing/cloak/apron/blacksmith/donator_thistle
	name = "underdwelling artificer's apron"
	desc = "A thick smock, impregnated with incendiary-snuffing powder and studded with skikuldic buckles. The only reason that the Town's blacksmiths \
	haven't killed for this apron is because they're all far too large to actually wear it."
	icon_state = "thistleapron"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	allowed_sex = list(FEMALE)

/obj/item/clothing/cloak/poncho/donator_thisle
	name = "underdwelling artificer's poncho"
	desc = "A loose garment that is usually draped across ones upper body. It's still smattered with patches of soot and mushroom-drool, though \
	the darker silks fortunately keep those stains unnoticeable to passing eyes."
	icon_state = "thistleponcho"
	item_state = "thistleponcho"
	alternate_worn_layer = TABARD_LAYER
	boobed = FALSE
	flags_inv = HIDECROTCH|HIDEBOOB
	slot_flags = ITEM_SLOT_CLOAK|ITEM_SLOT_ARMOR
	sleevetype = "poncho"
	nodismemsleeves = TRUE
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	allowed_sex = list(FEMALE)

/obj/item/storage/backpack/rogue/satchel/case
	name = "cased satchel"
	desc = "A satchel with a harder, leather-wrapped shell."
	icon_state = "case"
	item_state = "case"
	icon = 'icons/roguetown/clothing/special/donator.dmi'

/obj/item/storage/backpack/rogue/backpack/case
	name = "cased backpack"
	desc = "A heavy satchel with a harder, leather-wrapped shell. Deceptively capacious, courtesy of excess padding being removed from the inside."
	icon_state = "case"
	item_state = "case"
	icon = 'icons/roguetown/clothing/special/donator.dmi'

/obj/item/storage/backpack/rogue/backpack/case/donator_thistle
	name = "cased pack"
	desc = "A heavy satchel with a harder, leather-wrapped shell. Deceptively capacious, courtesy of excess padding being removed from the inside."
	icon_state = "case_open"
	item_state = "case"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	component_type = /datum/component/storage/concrete/roguetown/sack/bag
	max_integrity = 100
	sewrepair = TRUE
	var/tied = FALSE

/obj/item/storage/backpack/rogue/backpack/case/donator_thistle/attack_right(mob/user)
	tied = !tied
	to_chat(user, span_info("I [tied ? "buckle" : "unbuckle"] the cased pack."))
	playsound(src, 'sound/foley/equip/rummaging-01.ogg', 100)
	update_icon()
	var/datum/component/storage/STR = GetComponent(/datum/component/storage)
	if(tied)
		STR.click_gather = FALSE
		STR.allow_quick_gather = FALSE
		STR.allow_quick_empty = FALSE
	else
		STR.click_gather = TRUE
		STR.allow_quick_gather = TRUE
		STR.allow_quick_empty = TRUE

/obj/item/storage/backpack/rogue/backpack/case/donator_thistle/equipped(mob/living/carbon/human/user, slot)
	. = ..()
	if(!tied && (slot == SLOT_BACK_L || slot == SLOT_BACK_R))
		var/datum/component/storage/STR = GetComponent(/datum/component/storage)
		var/list/things = STR.contents()
		if(length(things))
			visible_message(span_warning("The unbuckled cased pack empties as it is swung around [user]'s shoulder!"))
			STR.quick_empty(user)

/obj/item/storage/backpack/rogue/backpack/case/donator_thistle/update_icon()
	. = ..()
	if(tied)
		icon_state = "case"
	else
		icon_state = "case_open"

// Naman
/obj/item/clothing/cloak/half/rider/donator_naman
	name = "rider's scarfed cloak"
	desc = "'The past is the past. All that matters is the future we make for ourselves.'"
	icon_state = "naman_cloak"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	allowed_sex = list(MALE, FEMALE) //Character-specific. Female sprites might not be form-fitting.
	detail_color = CLOTHING_RED
	detail_tag = "_detail"

/obj/item/clothing/cloak/half/rider/donator_naman/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/cloak/half/rider/donator_naman/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/storage/belt/rogue/leather/steel/tasset/donator_naman
	name = "tasseted beltpack"
	desc = "A fine leather belt that's been sleeved with many steel segments, adorned with the tassets of a fluted cuirass, and further \
	improved with a stitched-on satchel. It feels like there's a bit less room than usual."
	icon_state = "naman_tassetbuttpack"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	detail_color = CLOTHING_WHITE
	detail_tag = "_detail"

/obj/item/storage/belt/rogue/leather/steel/tasset/donator_naman/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/storage/belt/rogue/leather/steel/tasset/donator_naman/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/storage/backpack/rogue/satchel/beltpack/donator_naman
	name = "tasseted beltpack"
	desc = "A fine leather belt that's been sleeved with many steel segments, adorned with the tassets of a fluted cuirass, and further \
	improved with a stitched-on satchel."
	icon_state = "naman_tassetbuttpack"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	detail_color = CLOTHING_WHITE
	detail_tag = "_detail"

/obj/item/storage/backpack/rogue/satchel/beltpack/donator_naman/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/storage/backpack/rogue/satchel/beltpack/donator_naman/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/rogueweapon/spear/lance/donator_naman
	name = "Abendrot"
	desc = "A beautiful lance,  originally gifted to its wielder - alongside a matching sabre - upon their ascendance into knighthood. Beneath \
	the polished spearhead is a crimson clamp, hued like the dusken skies; and along it, an engraving of silvered elvish runes.. <br>'Abendrot, \
	the Crimson Sunset.'"
	icon_state = "naman_lance"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/rogueweapon/sword/sabre/donator_naman
	name = "Sieglinde"
	desc = "A beautiful sabre, originally gifted to its wielder - alongside a matching lance - upon their ascendance into knighthood. It, too, has \
	been designed to better excel at unmounted combat; namely, with a golden knuckleguard that fully defends one's hand. Along the blade's root \
	is an engraving of silvered elvish runes.. </br>'Sieglinde, the Thunderblade.'"
	icon_state = "naman_sabre"
	sheathe_icon = "naman_sabre"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

// Sanshroom
/obj/item/clothing/mask/rogue/shepherd/shadowmask/donator_sanshoom
	name = "prowler halfmask"
	icon_state = "sanshoom_prowlermask"
	desc = "For when your actions must be hidden from godly eyes."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/shadowrobe/donator_sanshoom
	name = "prowler robe"
	desc = "Crimson silk, flowing outwards like entrails from a gouged belly. It cleans up remarkably well, all things considered."
	icon_state = "sanshoom_prowlerrobe"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

/obj/item/clothing/suit/roguetown/armor/gambeson/shadowrobe/donator_sanshoom
	name = "thin prowler robe"
	desc = "Crimson silk, flowing outwards like entrails from a gouged belly. As light as it may be, it'll never unburden those shackles of sin 'pon thine wrists."
	icon_state = "sanshoom_prowlerrobe"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'

// TrueTerrydactyl
/obj/item/undies/bikini/shibari
	name = "shibari ropes"
	desc = "Strange smallclothes from stranger lands, consisting of a thin silk ropes that's decoratively wound across the body's more immodest points."
	icon = 'icons/mob/sprite_accessory/underwear.dmi'
	icon_state = "shibariropes"
	covers_breasts = TRUE
	sprite_acc = /datum/sprite_accessory/underwear/bikini/shibari

/datum/sprite_accessory/underwear/bikini/shibari
	name = "shibari ropes"
	icon_state = "female_shibari"
	preview_states = list("shibari_f_0")
	underwear_type = /obj/item/undies/bikini/shibari
	hides_breasts = TRUE

/datum/sprite_accessory/underwear/bikini/shibari/get_icon_state(obj/item/organ/organ, obj/item/bodypart/bodypart, mob/living/carbon/owner)
	if(owner.getorganslot(ORGAN_SLOT_BREASTS))
		var/obj/item/organ/breasts/breasts = owner.getorganslot(ORGAN_SLOT_BREASTS)
		var/tag = "shibari_f"
		if(breasts.breast_size == 0)
			tag = tag + "_0"
		if(breasts.breast_size == 1)
			tag = tag + "_0"
		if(breasts.breast_size == 2)
			tag = tag + "_0"
		if(breasts.breast_size == 3)
			tag = tag + "_0"
		if(breasts.breast_size == 4)
			tag = tag + "_0"
		if(breasts.breast_size == 5)
			tag = tag + "_0"
		return tag
	else
		return "shibari_f_0"

/obj/item/rogueweapon/sword/rapier/terrydactyl_fatalis
	name = "Fatalis"
	desc = "A beautiful, treasured rapier steeped in grief and anguish. When the sword is drawn from its scabbard, the blade itself begins to weep, drenched in bloody tears that cling to the blade and crossguard. The only thing that alleviates it is for someone to be brought to Necra's grasp: a victim or the wielder themself.\n\nTo draw this blade is to swear death must occur. To not fulfill this oath will assuredly lead to calamity. You can feel it, instinctually, in some deep, primal part of you. That this blade is something great, something terrible, and something incredibly beautiful.\n\n<i>”For the freedom we find in each other's arms, in one another's lips, at the cusp of death. None will stand in my, or your, way. Love me as I do you, for love is something that has to be fought for.”</i>"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "terrydactyl"

/obj/item/rogueweapon/sword/rapier/terrydactyl_fatalis/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_VERYODD, "It whispers a terrible promise: that once it is drawn, a death will follow, whether a victim's or its bearer's"))

// Kilozombie
/obj/item/rogueweapon/stoneaxe/woodcut/steel/woodcutter/chipped
	name = "chipped axe"
	desc = "An old long-handled axe which has seen an enormous amount of wear and tear. The handle is gnarled and coated in teeth-marks, and the head remains chipped in two places. There is some crimson paint on some of the steel which is in the process of flecking off."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "woodcutter_chipped"

// Flybrokenwings, Revennui
/obj/item/rogueweapon/sword/long/slagsword
	name = "dormant slag sword"
	desc = "A dark blade with a bandage-wrapped handle. One would be remiss to think a piece of slag able to slice flesh apart, but the magyks emanating from this piece hone the serrated edge. On the handle sits an encrusted, closed eye."
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	icon_state = "slagsword"
	sheathe_icon = "slagsword"
	var/unpossessed_name
	var/unpossessed_desc

/obj/item/rogueweapon/sword/long/slagsword/getonmobprop(tag)
	switch(tag)
		if("gen")
			return list("shrink" = 0.6,"sx" = -14,"sy" = -12,"nx" = 16,"ny" = -12,"wx" = -10,"wy" = -12,"ex" = 7,"ey" = -12,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 91,"wturn" = -90,"eturn" = -1,"nflip" = 1,"sflip" = 1,"wflip" = 8,"eflip" = 1,"gripx" = 20,"gripy" = 20)
		if("wielded")
			return list("shrink" = 0.6,"sx" = 8,"sy" = -6,"nx" = -5,"ny" = -1,"wx" = -10,"wy" = -1,"ex" = 10,"ey" = -1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = -180,"wturn" = -180,"eturn" = 0,"nflip" = 8,"sflip" = 8,"wflip" = 1,"eflip" = 0)
	return ..()

// Cosmetic: takes the _alt sprite, name and desc while an infernal familiar possesses the blade

/obj/item/rogueweapon/sword/long/slagsword/Initialize(mapload)
	. = ..()
	RegisterSignal(src, COMSIG_COMPONENT_ADDED, PROC_REF(on_component_added))
	RegisterSignal(src, COMSIG_COMPONENT_REMOVING, PROC_REF(on_component_removing))


/obj/item/rogueweapon/sword/long/slagsword/proc/on_component_added(datum/source, datum/component/possessed_item/possession)
	SIGNAL_HANDLER
	if(istype(possession) && istype(possession.spirit, /mob/living/carbon/human/species/familiar/infernal))
		set_sprite_state("[initial(icon_state)]_alt")
		unpossessed_name = name
		unpossessed_desc = desc
		name = "awoken slag sword"
		desc = "A dark blade with a bandage-wrapped handle. A big red eye stares from the hilt. It blinks once a dae. The malign aura coming from it is undeniable."

/obj/item/rogueweapon/sword/long/slagsword/proc/on_component_removing(datum/source, datum/component/removed)
	SIGNAL_HANDLER
	if(!istype(removed, /datum/component/possessed_item))
		return
	set_sprite_state(null)
	if(unpossessed_name)
		name = unpossessed_name
		desc = unpossessed_desc
		unpossessed_name = null
		unpossessed_desc = null

/obj/item/rogueweapon/sword/long/slagsword/proc/set_sprite_state(new_state)
	override_state = new_state
	icon_state = "[new_state || initial(icon_state)][wielded ? "1" : ""]"
	update_transform()
	if(ismob(loc))
		var/mob/holder = loc
		holder.regenerate_icons()

// Guidesa
/obj/item/rogueweapon/shield/buckler/guidesa_bonebuckler
	name = "bone buckler"
	desc = "A buckler adorned with an intricate arrangement of bones."
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	icon_state = "guidesa_bonebuckler"

/obj/item/rogueweapon/huntingknife/combat/guidesa_bonesickle
	name = "bone sickle"
	desc = "A curved knife fashioned to resemble a sickle made out of bones."
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	icon_state = "guidesa_bonesickle"
	sheathe_icon = "bonedagger"

// RezaTheDwarf
/obj/item/clothing/cloak/half/donator_rezathedwarf
	name = "Noah's glimmering cloak"
	desc = "Cloak from the infamous Redcloaks, said to have dyed their cloaks in the blood of their first kills. Even now, it pulses \
	and brightens with magical energy of wild color, perhaps of the dead souls that are rumored to be within it. If the old stories \
	are true, anyone who wears this is sure to go insane."
	icon_state = "rezacloak"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	color = CLOTHING_SCARLET
	detail_tag = "_detail"
	detail_color = CLOTHING_GOLD
	allowed_sex = list(MALE)
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/cloak/half/donator_rezathedwarf/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/cloak/half/donator_rezathedwarf/attack_right(mob/user)
	. = ..()
	update_icon()

/obj/item/clothing/cloak/half/donator_rezathedwarf/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/head/roguetown/duelhat/donator_brimmedhat
	name = "brimmed hat"
	desc = "A well-made hat, trimmed with gold and silver, plumed with a rare feather. Rumored to be copied across the world by a \
	merchant selling its likeness and using the wearer's name. Much to the original wearer's chagrin."
	icon_state = "rezahat"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	color = CLOTHING_BLACK
	detail_tag = "_detail"
	detail_color = COLOR_SILVER
	altdetail_tag = "_detailalt"
	altdetail_color = CLOTHING_PURPLE

/obj/item/clothing/head/roguetown/duelhat/donator_brimmedhat/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/head/roguetown/duelhat/donator_brimmedhat/update_icon()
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

/obj/item/rogueweapon/sword/sabre/donator_rezathedwarf
	name = "the Enclave Blade"
	desc = "A decorated saber of gold and steel, with added gems to show wealth and majesty, heavily reinforced with blacksteel to \
	keep its integrity and stopping power. Looted from the last living noble of an Astratan-blessed family. Taken after dueling the \
	founder of the house in his days as a slave. On its handle reads, originally read, \"The Chosen Have Nothing to Fear,\" but a new \
	line was added across the other side of the handle. \"Except the Conqueror.\""
	icon_state = "rezasword"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

// Mystogen
/obj/item/clothing/mask/rogue/facemask/goldmask/radiant
	name = "radiant gold mask"
	desc = "A ceremonial mask that mimics Astrata's solar might. Relics like these were once commonplace across the Holy See's plains, as \
	garments to be worn by village-acolytes during the summer solstice's many festivals. Nowadaes, they're a rare sight to see - at least, \
	beyond the hands of wandering zealots and priests."
	icon_state = "radiantgoldmask"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

/obj/item/clothing/mask/rogue/lordmask/naledi/radiant
	name = "radiant gold mask"
	desc = "A ceremonial mask that mimics Astrata's solar might. Relics like these were once commonplace across the Holy See's plains, as \
	garments to be worn by village-acolytes during the summer solstice's many festivals. Nowadaes, they're a rare sight to see - at least, \
	beyond the hands of wandering zealots and priests."
	icon_state = "radiantgoldmask"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'

// Shaseng
/obj/item/clothing/gloves/roguetown/knuckles/dominion_cestus
	name = "Dominion cestus"
	desc = "A sun-elven treasure, likely seized amid the rebellions in Raneshen. Intricately carved from dark onyxa and imbued with the strength of steel through arcyne craft."
	icon_state = "dominion_cestus"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	detail_tag = "_detail"
	detail_color = "#b32d70"

/obj/item/clothing/gloves/roguetown/knuckles/dominion_cestus/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/dominion_cestus_cycle)

/datum/component/dominion_cestus_cycle
	var/mob/living/carbon/human/wearer

	var/static/list/variants = list(
		"dominion_cestus" = "You wear the %SRC% over both arms.",
		"dominion_cestus_r" = "You wear the %SRC% over your right arm.",
		"dominion_cestus_l" = "You wear the %SRC% over your left arm.",
	)

/datum/component/dominion_cestus_cycle/Initialize()
	if(!isitem(parent))
		return COMPONENT_INCOMPATIBLE
	RegisterSignal(parent, COMSIG_ITEM_EQUIPPED, PROC_REF(on_equipped))
	RegisterSignal(parent, COMSIG_ITEM_DROPPED, PROC_REF(on_dropped))

/datum/component/dominion_cestus_cycle/Destroy()
	unregister_wearer()
	return ..()

/datum/component/dominion_cestus_cycle/proc/on_equipped(obj/item/source, mob/equipper, slot)
	SIGNAL_HANDLER
	if(!ishuman(equipper))
		return
	unregister_wearer()
	wearer = equipper
	RegisterSignal(wearer, COMSIG_MOB_MIDDLECLICKON, PROC_REF(on_middle_click_on))

/datum/component/dominion_cestus_cycle/proc/on_dropped(obj/item/source, mob/user)
	SIGNAL_HANDLER
	unregister_wearer()

/datum/component/dominion_cestus_cycle/proc/unregister_wearer()
	if(wearer)
		UnregisterSignal(wearer, COMSIG_MOB_MIDDLECLICKON)
		wearer = null

/datum/component/dominion_cestus_cycle/proc/on_middle_click_on(mob/source, atom/A)
	SIGNAL_HANDLER
	if(A != parent)
		return
	var/obj/item/gauntlet = parent
	var/current_index = variants.Find(gauntlet.icon_state)
	if(!current_index)
		current_index = 1
	else
		current_index = (current_index % length(variants)) + 1
	gauntlet.icon_state = variants[current_index]
	to_chat(source, span_info(replacetext(variants[gauntlet.icon_state], "%SRC%", gauntlet.name)))
	source.update_inv_gloves()

/obj/item/clothing/gloves/roguetown/knuckles/bronze/dominion_cestus
	name = "Dominion cestus"
	desc = "A sun-elven treasure, likely seized amid the rebellions in Raneshen. Intricately carved from dark onyxa and imbued with the strength of steel through arcyne craft."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "dominion_cestus"
	detail_tag = "_detail"
	detail_color = "#b32d70"

/obj/item/clothing/gloves/roguetown/knuckles/bronze/dominion_cestus/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/dominion_cestus_cycle)

/obj/item/clothing/gloves/roguetown/knuckles/iron/dominion_cestus
	name = "Dominion cestus"
	desc = "A sun-elven treasure, likely seized amid the rebellions in Raneshen. Intricately carved from dark onyxa and imbued with the strength of steel through arcyne craft."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "dominion_cestus"
	detail_tag = "_detail"
	detail_color = "#b32d70"

/obj/item/clothing/gloves/roguetown/knuckles/iron/dominion_cestus/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/dominion_cestus_cycle)

/obj/item/clothing/gloves/roguetown/knuckles/silver/dominion_cestus
	name = "Dominion cestus"
	desc = "A sun-elven treasure, likely seized amid the rebellions in Raneshen. Intricately carved from dark onyxa and imbued with the strength of steel through arcyne craft."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "dominion_cestus"
	detail_tag = "_detail"
	detail_color = "#b32d70"

/obj/item/clothing/gloves/roguetown/knuckles/silver/dominion_cestus/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/dominion_cestus_cycle)

/obj/item/clothing/gloves/roguetown/knuckles/blacksteel/dominion_cestus
	name = "Dominion cestus"
	desc = "A sun-elven treasure, likely seized amid the rebellions in Raneshen. Intricately carved from dark onyxa and imbued with the strength of steel through arcyne craft."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "dominion_cestus"
	detail_tag = "_detail"
	detail_color = "#b32d70"

/obj/item/clothing/gloves/roguetown/knuckles/blacksteel/dominion_cestus/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/dominion_cestus_cycle)

/obj/item/clothing/gloves/roguetown/leather/dominion_cestus
	name = "Dominion cestus"
	desc = "A sun-elven treasure, likely seized amid the rebellions in Raneshen. Intricately carved from dark onyxa and imbued with the strength of steel through arcyne craft."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "dominion_cestus"
	detail_tag = "_detail"
	detail_color = "#b32d70"

/obj/item/clothing/gloves/roguetown/leather/dominion_cestus/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/dominion_cestus_cycle)

/obj/item/clothing/gloves/roguetown/angle/dominion_cestus
	name = "Dominion cestus"
	desc = "A sun-elven treasure, likely seized amid the rebellions in Raneshen. Intricately carved from dark onyxa and imbued with the strength of steel through arcyne craft."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "dominion_cestus"
	detail_tag = "_detail"
	detail_color = "#b32d70"

/obj/item/clothing/gloves/roguetown/angle/dominion_cestus/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/dominion_cestus_cycle)

/obj/item/clothing/gloves/roguetown/chain/dominion_cestus
	name = "Dominion cestus"
	desc = "A sun-elven treasure, likely seized amid the rebellions in Raneshen. Intricately carved from dark onyxa and imbued with the strength of steel through arcyne craft."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "dominion_cestus"
	detail_tag = "_detail"
	detail_color = "#b32d70"

/obj/item/clothing/gloves/roguetown/chain/dominion_cestus/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/dominion_cestus_cycle)

/obj/item/clothing/gloves/roguetown/plate/dominion_cestus
	name = "Dominion cestus"
	desc = "A sun-elven treasure, likely seized amid the rebellions in Raneshen. Intricately carved from dark onyxa and imbued with the strength of steel through arcyne craft."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "dominion_cestus"
	detail_tag = "_detail"
	detail_color = "#b32d70"

/obj/item/clothing/gloves/roguetown/plate/dominion_cestus/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/dominion_cestus_cycle)

/obj/item/clothing/gloves/roguetown/bandages/weighted/dominion_cestus
	name = "Dominion cestus"
	desc = "A sun-elven treasure, likely seized amid the rebellions in Raneshen. Intricately carved from dark onyxa and imbued with the strength of steel through arcyne craft."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "dominion_cestus"
	detail_tag = "_detail"
	detail_color = "#b32d70"

/obj/item/clothing/gloves/roguetown/bandages/weighted/dominion_cestus/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/dominion_cestus_cycle)

/obj/item/clothing/gloves/roguetown/bandages/pugilist/dominion_cestus
	name = "Dominion cestus"
	desc = "A sun-elven treasure, likely seized amid the rebellions in Raneshen. Intricately carved from dark onyxa and imbued with the strength of steel through arcyne craft."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "dominion_cestus"
	detail_tag = "_detail"
	detail_color = "#b32d70"

/obj/item/clothing/gloves/roguetown/bandages/pugilist/dominion_cestus/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/dominion_cestus_cycle)

/obj/item/clothing/mask/rogue/facemask/steel/confessor/mrsaxyman
	name = "prototypical strange mask"
	desc = "It doesn’t seem to serve it’s purpose well anymore, Aeon’s grip slowly fraying it’s structure. The inside of it is filled with scripture in an older, defunct Otavais tongue. Sometimes, it wheezes on its own, lending credence to the whispers of heresy surrounding its invention. Wearing it, you taste copper whenever you draw breath."
	armor = null
	smeltresult = null
	block2add = null
	body_parts_covered = null

/obj/item/clothing/mask/rogue/facemask/steel/confessor/mrsaxyman/ComponentInitialize()
	return

/obj/item/clothing/mask/rogue/facemask/steel/confessor/mrsaxyman/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/clothing/mask/rogue/spectacles/inq))
		to_chat(user, span_info("These lenses won't fit in this mask."))
		return
	return ..()

// XLockwoodx
/obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/courtphysician/female/lockwood
	name = "aesthetic sanguine jacket"

/obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/courtphysician/female/lockwood/Initialize(mapload)
	. = ..()
	loadoutize()

/obj/item/clothing/head/roguetown/decoration/bluelily
	name = "tufted blue-lily"
	desc = "Quite an exotic flower, even for the Kazengun isles. Where white lilies symbolize purity, the indigo hue of these were a sign of its loss.<br>\
	Thus, across the city of Tateshira, these were commonly used by people to indicate that they were a bathworker or prostitute.<br>\
	Particularly, those with allegiance to or under the employ of <font color='5E50E9'>house Takahashi</font>, for their extensive connections to the sexual underbelly of the city."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "bluelily"

/obj/item/clothing/head/roguetown/circlet/sigholt_coronet
	name = "blacksteel coronet"
	desc = "A blacksteel coronet inlaid with holy sylver. A mark of office, or ostentation?"
	icon_state = "sigholtcoronet_0"
	item_state = "sigholtcoronet_0"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	unique_reskin = list(
		"blacksteel" = "sigholtcoronet_0",
		"gold" = "sigholtcoronet_1",
		"silver" = "sigholtcoronet_2",
	)
	current_skin = "blacksteel"

/obj/item/clothing/head/roguetown/circlet/sigholt_coronet/rmb_self(mob/user, keybind = FALSE)
	. = ..()
	if(unique_reskin && user.canUseTopic(src, BE_CLOSE, NO_DEXTERITY))
		reskin_obj(user)

/obj/item/clothing/head/roguetown/circlet/sigholt_coronet/reskin_obj(mob/M)
	if(!unique_reskin || !length(unique_reskin))
		return

	var/list/keys = unique_reskin
	var/idx = keys.Find(current_skin)
	idx = idx ? (idx % length(keys)) + 1 : 1
	var/choice = keys[idx]

	current_skin = choice
	icon_state = unique_reskin[choice]
	item_state = icon_state

	var/metal_name = choice
	to_chat(M, span_info("You adjust the [src]."))
	name = "[metal_name] coronet"
	desc = "A [metal_name] coronet inlaid with holy sylver. A mark of office, or ostentation?"

	if(ishuman(M))
		var/mob/living/carbon/human/H = M
		H.update_inv_head()
		H.update_inv_hands()

/obj/item/clothing/head/roguetown/circlet/sigholt_coronet/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Right-clicking in hand allows you to select the coronet's metal between blacksteel, gold, and silver.")

/obj/item/clothing/head/roguetown/circlet/sigholt_coronet/equipped(mob/user, slot, initial = FALSE)
	. = ..()
	if(current_skin && unique_reskin && unique_reskin[current_skin])
		icon_state = unique_reskin[current_skin]
		item_state = icon_state
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		H.update_inv_head()
		H.update_inv_hands()

/obj/item/clothing/head/roguetown/circlet/sigholt_coronet/update_icon()
	if(current_skin && unique_reskin && unique_reskin[current_skin])
		icon_state = unique_reskin[current_skin]
		item_state = icon_state
	return ..()

// ClemTheDuck
/obj/item/clothing/mask/rogue/lunarmuzzle
	name = "ceremonial lunar muzzle"
	desc = "A ceremonial mask often used by Noccite cultists, forged of blessed steel alloy with a blue hue. Shaped like a Lupian muzzle to cover the mouth, these masks remind their wearers to listen more than they speak."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "lunarmuzzle"
	item_state = "lunarmuzzle"
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	resistance_flags = FIRE_PROOF
	flags_inv = HIDEFACE|HIDESNOUT
	body_parts_covered = FACE
	block2add = FOV_DEFAULT
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HEAD|ITEM_SLOT_MOUTH
	experimental_onhip = TRUE

/obj/item/clothing/mask/rogue/lunarmuzzle/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, NECK, null, null, 'sound/foley/equip/rummaging-03.ogg', null, (UPD_HEAD|UPD_MASK))	//Standard mask

/obj/item/clothing/mask/rogue/cmuzzle
	name = "muzzle"
	desc = "A common old muzzle for aggressive individuals, keeps them from biting you, offers no protection."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "clemmuzzle"
	item_state = "clemmuzzle"
	resistance_flags = FIRE_PROOF
	flags_inv = HIDEFACE
	body_parts_covered = FACE
	block2add = FOV_DEFAULT
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HEAD|ITEM_SLOT_MOUTH
	experimental_onhip = TRUE

/obj/item/clothing/mask/cigarette/pipe/donator_eastern
	name = "ornate eastern pipe"
	desc = "\"More evil gets done in the name of righteousness than any other way.\""
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	icon_state = "easternpipeoff"
	item_state = "easternpipeoff"
	icon_on = "easternpipeon"
	icon_off = "easternpipeoff"

/obj/item/storage/belt/rogue/pouch/zigarrete/noble
	name = "ornate zigbox"
	desc = "A lacquered case of deep red trimmed in gold, its lid embossed with a rose. Snug enough for four smokes."
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	icon_state = "zigbox_noble"
	item_state = "zigbox_noble"
	component_type = /datum/component/storage/concrete/roguetown/zig_box/noble

/obj/item/storage/belt/rogue/pouch/zigarrete/noble/update_icon_state()
	var/datum/component/storage/S = GetComponent(/datum/component/storage)
	icon_state = LAZYLEN(S?.is_using) ? "zigbox_noble_open" : "zigbox_noble"
	return ..()

/obj/item/storage/belt/rogue/pouch/zigarrete/noble/update_overlays()
	. = ..()
	if(icon_state != "zigbox_noble_open")
		return
	var/slot = 0
	for(var/obj/item/clothing/mask/cigarette/rollie/R in contents)
		. += mutable_appearance(icon, "zigbox_[istype(R, /obj/item/clothing/mask/cigarette/rollie/blunt) ? "blunt" : "zig"][++slot]")

// Tamaya
/obj/item/clothing/cloak/forgefiend
	name = "robe of the metalworker's convent"
	desc = "Burdensome robes, blossoming at the shoulders as a capelet and casting downwards as a slit-dress. <br>\
	An eccentric offshoot of the traditional attire worn by the members of the metalworker's convent, sacrificing protection from sparks, errant molten metal, and spalling for the sake of showmanship.<br>\
	'There are temperatures where the fire ceases to consume. This is not the agony of burning - this is the rapture of ceaseless change.'"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "astrobe"
	icon_state = "astrobe"
	body_parts_covered = CHEST|GROIN
	slot_flags = ITEM_SLOT_CLOAK|ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	flags_inv = HIDECROTCH|HIDEBOOB
	allowed_sex = list(FEMALE)

/obj/item/clothing/head/roguetown/roguehood/forgefiend
	name = "veil of the metalworker's convent"
	desc = "A scarlet and white hood of thick, heavy fabric, made to sheathe the hair and head from the heat and metal of the forge.<br>\
	Traditionally worn by the members of the metalworker's convent, who venerate the flames of creation that Malum gifted humenity.<br>\
	'Give our flesh, so our work be done. Give our blood, so our metals be quenched. Give our minds, so our tools be shaped. To the flames we give all, so our creations might be born.'"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	item_state = "asteriahood"
	icon_state = "asteriahood"
	hidesnoutADJ = FALSE
	flags_inv = HIDEEARS|HIDEHAIR|HIDEFACIALHAIR
	block2add = null
	color = null

/obj/item/rogueweapon/example/forgefiend_wrench
	name = "forgefiend wrench"
	desc = "Created through means of alloying known only to some families of the Hammerholdian Guild of Craft, the Sun-Scorched Brass of this massive tool seems to resonate vacantly with the user - loosening and tightening with ease, when the going gets tough.<br><i>Now, in a fancy-red handlebar, for the added price of custom fitting!</i>"
	icon_state = "cynthiawrench"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	bigboy = TRUE

// No_Originality
/obj/item/clothing/cloak/raincloak/leaf
	name = "leafed shroud"
	desc = "A shoulderable tapestry of leaves, branches and mud."
	icon_state = "leaf_cloak_spring" // Meant to be the unseen base. Original sprite's used with permission from the original owner, ZoeTheOrc.
	item_state = "leaf_cloak_spring" // A little rough, but the eventual idea (if possible) is to make this automatically change
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	boobed = FALSE
	sleeved = 'icons/roguetown/clothing/special/donator_sleeves.dmi'
	sleevetype = "leaf_cloak_spring"
	hoodtype = /obj/item/clothing/head/hooded/rainhood/leaf
	var/leaf_season = FLORA_SEASON_SPRING
	var/has_leaf_overlay = TRUE

/obj/item/clothing/cloak/raincloak/leaf/proc/apply_flora_season(season)
	if(!has_leaf_overlay)
		return
	update_icon()

/obj/item/clothing/cloak/raincloak/leaf/proc/register_seasonal_flora(mapload)
	GLOB.seasonal_flora_objs |= src
	if(!mapload)
		apply_flora_season(SSseason.get_target_flora_season())

/obj/item/clothing/cloak/raincloak/leaf/proc/refresh_leaf_icon()
	icon_state = "leaf_cloak_[leaf_season]"
	sleevetype = "leaf_cloak_[leaf_season]"
	update_icon()

/obj/item/clothing/cloak/raincloak/leaf/apply_flora_season(season)
	if(leaf_season == season)
		return
	leaf_season = season
	refresh_leaf_icon()

/obj/item/clothing/cloak/raincloak/leaf/Initialize(mapload)
	. = ..()
	refresh_leaf_icon()
	register_seasonal_flora(mapload)

/obj/item/clothing/cloak/raincloak/leaf/summer
	leaf_season = FLORA_SEASON_SUMMER

/obj/item/clothing/cloak/raincloak/leaf/fall
	leaf_season = FLORA_SEASON_FALL

/obj/item/clothing/cloak/raincloak/leaf/winter
	leaf_season = FLORA_SEASON_WINTER

/obj/item/clothing/head/hooded/rainhood/leaf
	name = "leafed hood"
	desc = "Halt the heart, steady the stance. Pray they don't notice you, yet."
	icon_state = "leaf_hood_spring"
	item_state = "leaf_hood_spring"
	slot_flags = ITEM_SLOT_HEAD
	dynamic_hair_suffix = ""
	edelay_type = 1
	body_parts_covered = HEAD
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR|HIDETAIL
	block2add = FOV_BEHIND
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	var/leaf_season = FLORA_SEASON_SPRING
	var/has_leaf_overlay = TRUE

/obj/item/clothing/head/hooded/rainhood/leaf/proc/apply_flora_season(season)
	if(!has_leaf_overlay)
		return
	update_icon()

/obj/item/clothing/head/hooded/rainhood/leaf/proc/register_seasonal_flora(mapload)
	GLOB.seasonal_flora_objs |= src
	if(!mapload)
		apply_flora_season(SSseason.get_target_flora_season())

/obj/item/clothing/head/hooded/rainhood/leaf/proc/refresh_leaf_icon()
	icon_state = "leaf_hood_[leaf_season]"
	update_icon()

/obj/item/clothing/head/hooded/rainhood/leaf/apply_flora_season(season)
	if(leaf_season == season)
		return
	leaf_season = season
	refresh_leaf_icon()

/obj/item/clothing/head/hooded/rainhood/leaf/Initialize(mapload)
	. = ..()
	refresh_leaf_icon()
	register_seasonal_flora(mapload)

/obj/item/clothing/head/hooded/rainhood/leaf/summer
	leaf_season = FLORA_SEASON_SUMMER

/obj/item/clothing/head/hooded/rainhood/leaf/fall
	leaf_season = FLORA_SEASON_FALL

/obj/item/clothing/head/hooded/rainhood/leaf/winter
	leaf_season = FLORA_SEASON_WINTER

/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/heavy/decorated
	name = "decorated siegebow"
	desc = "A masterworked ballista that's been assembled with unmatched care, designed to accomodate the Naledian philosophy of 'celestial velocity'."
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	icon_state = "norgi_siegebow0"
	item_state = "norgi_siegebow"
	hasloadedsprite = TRUE

/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/decorated
	name = "decorated crossbow"
	desc = "A masterworked crossbow that's been assembled with unmatched care, designed to accomodate the Naledian philosophy of 'celestial velocity'."
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	icon_state = "norgi_crossbow0"
	item_state = "norgi_crossbow"
	hasloadedsprite = TRUE

/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/slurbow/decorated
	name = "decorated slurbow"
	desc = "A masterworked slurbow that's been assembled with unmatched care, designed to accomodate the Naledian philosophy of 'celestial velocity'."
	icon = 'icons/roguetown/weapons/special/donator32.dmi'
	icon_state = "norgi_slurbow0"
	item_state = "norgi_slurbow"

/obj/item/clothing/head/roguetown/helmet/sallet/visored/donator_norgi_burgeonet
	name = "visored burgeonet"
	desc = "A vow of steel, made to never break."
	icon_state = "visoredburgeonet"
	item_state = "visoredburgeonet"
	icon = 'icons/roguetown/clothing/special/donator.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/donator_onmob.dmi'
	anvilrepair = /datum/skill/craft/armorsmithing

/obj/item/clothing/head/roguetown/helmet/sallet/visored/donator_norgi_burgeonet/dec
	name = "decorated burgeonet"
	icon_state = "visoredburgeonetdec"
	item_state = "visoredburgeonetdec"
	anvilrepair = /datum/skill/craft/armorsmithing

// Grasshand
/obj/item/rogueweapon/example/goblinstaff
	name = "goblin warstaff"
	desc = "Hewn from a heartwood branch and topped with the skull of a giant zaw, this warstaff bares all the hallmarks \
	of craftmanship from those who tread within the Terrorbog."
	icon_state = "grasshand_gobstaff"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

// PurplePineapple
/obj/item/rogueweapon/sword/long/litepurple
	name = "swept-hilt longsword"
	desc = "A lethal, perfectly balanced weapon, the longsword is the hero of countless tales and myths \
	across Psydonia. This one has a side ring to help with parries and a knuckle bow to guard the \
	wielder's dominant hand. Notably, the guard is set for a left-handed swordsman. \
	</br></br>\
	<i>'I have seen one hundred men who would call themselves Masters, yet if you took all their skills added together, \
	you would not have the makings of three good students, let alone one Master.'</i>"
	icon_state = "litepurple_longsword"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'
	sheathe_icon = "litepurple_longsword"

// Lief
/obj/item/clothing/neck/roguetown/psicross/liefdonator
	name = "Aurum's Amulets"
	desc = "A long gold chain that was double woven for strength. At regular intervals, a gold loop just barely big enough to have something attached to it. Two of the loops had charms dangling from them. Each gold still. One in the shape of a Xylixian mask, the other in the shape of Dendor's claws."
	icon_state = "lief_amulet"
