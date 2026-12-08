//! The largest module, rendering all of the different forms of clothing.

/mob/proc/regenerate_clothes()
	return

/mob/living/carbon/human/regenerate_clothes()
	update_inv_wear_id()
	update_inv_gloves()
	update_inv_shoes()
	update_inv_wear_mask()
	update_inv_head()
	update_inv_belt()
	update_inv_back()
	update_inv_armor()
	update_inv_neck()
	update_inv_cloak()
	update_inv_pants()
	update_inv_shirt()
	update_inv_mouth()


/mob/living/carbon/human/update_inv_neck()
	remove_overlay(NECK_LAYER)

	if(client && hud_used && hud_used.inv_slots[SLOT_NECK])
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_NECK]
		inv.update_icon()

	if(wear_neck)
		var/mutable_appearance/neck_overlay

		if(!(SLOT_NECK in check_obscured_slots()))
			neck_overlay = wear_neck.build_worn_icon(default_layer = NECK_LAYER, default_icon_file = 'icons/roguetown/clothing/onmob/neck.dmi')
			apply_offset(neck_overlay, OFFSET_NECK, OFFSET_NECK_F)
			overlays_standing[NECK_LAYER] = neck_overlay

		update_hud_neck(wear_neck)
	rebuild_obscured_flags()
	// Snowflake check to stop species with custom body sprites of having ugly pouches appear on their sprite, unaccustomed to the shape.
	if(dna.species.custom_base_icon)
		return

	apply_overlay(NECK_LAYER)

/mob/living/carbon/human/update_inv_wear_id()
	remove_overlay(RING_LAYER)

	if(client && hud_used)
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_RING]
		inv.update_icon()

	var/mutable_appearance/id_overlay

	if(wear_ring)
		wear_ring.screen_loc = rogueui_ringr
		if(client && hud_used && hud_used.hud_shown)
			client.screen += wear_ring
		update_observer_view(wear_ring)
		id_overlay = wear_ring.build_worn_icon(default_layer = RING_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = FALSE)
		apply_offset(id_overlay, OFFSET_ID, OFFSET_ID_F)
		overlays_standing[RING_LAYER] = id_overlay

	apply_overlay(RING_LAYER)


/mob/living/carbon/human/update_inv_gloves()
	remove_overlay(GLOVES_LAYER)
	remove_overlay(GLOVESLEEVE_LAYER)

	if(client && hud_used && hud_used.inv_slots[SLOT_GLOVES])
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_GLOVES]
		inv.update_icon()

	if(!gloves && bloody_hands && !isgnoll(src) && !iswerewolf(src))
		var/hand_state = "bloodyhands"
		if(get_num_arms(FALSE) < 2)
			if(has_left_hand(FALSE))
				hand_state = "bloodyhands_left"
			else if(has_right_hand(FALSE))
				hand_state = "bloodyhands_right"

		if(dna && dna.species.sexes)
			if(!is_bulky_body())
				hand_state += "_f"

		var/tint = bloody_hands_color || BLOOD_COLOR_RED
		var/static/list/bloody_hands_cache = list()
		var/cache_key = "[hand_state]-[tint]"
		var/icon/tinted_icon = bloody_hands_cache[cache_key]
		if(!tinted_icon)
			tinted_icon = icon('icons/effects/blood.dmi', hand_state)
			tinted_icon.Blend(tint, ICON_MULTIPLY)
			bloody_hands_cache[cache_key] = fcopy_rsc(tinted_icon)
		overlays_standing[GLOVESLEEVE_LAYER] = mutable_appearance(tinted_icon, -GLOVES_LAYER)

	if(gloves)
		gloves.screen_loc = rogueui_gloves
		if(client && hud_used && hud_used.hud_shown)
			if(hud_used.inventory_shown)
				client.screen += gloves
		update_observer_view(gloves,1)
		if(dna && dna.species.sexes)
			var/racecustom
			var/mutable_appearance/gloves_overlay
			if(dna.species.custom_clothes)
				racecustom = dna.species.clothes_id
			var/armsindex = get_limbloss_index(ARM_RIGHT, ARM_LEFT)
			if(!is_bulky_body())
				gloves_overlay = gloves.build_worn_icon(default_layer = GLOVES_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = TRUE, sleeveindex = armsindex)
			else
				gloves_overlay = gloves.build_worn_icon(default_layer = GLOVES_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = FALSE, sleeveindex = armsindex, customi = racecustom)

			apply_offset(gloves_overlay, OFFSET_GLOVES, OFFSET_GLOVES_F)
			overlays_standing[GLOVES_LAYER] = gloves_overlay

			//add sleeve overlays, then offset
			var/list/sleeves = list()
			if(gloves.sleeved && armsindex > 0 && !should_hide_sleeves_for_layer(GLOVESLEEVE_LAYER))
				sleeves = get_sleeves_layer(gloves,armsindex,GLOVESLEEVE_LAYER)

			if(sleeves)
				for(var/mutable_appearance/S as anything in sleeves)
					apply_offset(S, OFFSET_GLOVES, OFFSET_GLOVES_F)
				overlays_standing[GLOVESLEEVE_LAYER] = sleeves
	rebuild_obscured_flags()
	apply_overlay(GLOVES_LAYER)
	apply_overlay(GLOVESLEEVE_LAYER)

/mob/living/carbon/human/update_inv_wrists()
	remove_overlay(WRISTS_LAYER)
	remove_overlay(WRISTSLEEVE_LAYER)

	if(client && hud_used && hud_used.inv_slots[SLOT_WRISTS])
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_WRISTS]
		inv.update_icon()

	if(wear_wrists)
		wear_wrists.screen_loc = rogueui_wrists
		if(client && hud_used && hud_used.hud_shown)
			if(hud_used.inventory_shown)
				client.screen += wear_wrists
		update_observer_view(wear_wrists,1)
		if(dna && dna.species.sexes)
			var/racecustom
			if(dna.species.custom_clothes)
				racecustom = dna.species.clothes_id
			var/armsindex = get_limbloss_index(ARM_RIGHT, ARM_LEFT)
			var/mutable_appearance/wrists_overlay
			if(!is_bulky_body())
				wrists_overlay = wear_wrists.build_worn_icon(default_layer = WRISTS_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = TRUE, sleeveindex = armsindex)
			else
				wrists_overlay = wear_wrists.build_worn_icon(default_layer = WRISTS_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = FALSE, sleeveindex = armsindex, customi = racecustom)

			apply_offset(wrists_overlay, OFFSET_WRISTS, OFFSET_WRISTS_F)
			overlays_standing[WRISTS_LAYER] = wrists_overlay

			//add sleeve overlays, then offset
			var/list/sleeves = list()
			var/wristsleevelayer = (wear_wrists.alternate_worn_layer == OVER_ARMOR_LAYER) ? OVER_GLOVES_LAYER : WRISTSLEEVE_LAYER
			if(wear_wrists.sleeved && armsindex > 0 && !should_hide_sleeves_for_layer(wristsleevelayer))
				sleeves = get_sleeves_layer(wear_wrists,armsindex,wristsleevelayer)

			if(sleeves)
				for(var/mutable_appearance/S as anything in sleeves)
					apply_offset(S, OFFSET_WRISTS, OFFSET_WRISTS_F)
				overlays_standing[WRISTSLEEVE_LAYER] = sleeves

	rebuild_obscured_flags()
	update_inv_gloves()
	apply_overlay(WRISTS_LAYER)
	apply_overlay(WRISTSLEEVE_LAYER)

/mob/living/carbon/human/update_inv_shoes()
	remove_overlay(SHOES_LAYER)
	remove_overlay(SHOESLEEVE_LAYER)
	if(client && hud_used)
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_SHOES]
		inv.update_icon()

	if(shoes)
		shoes.screen_loc = rogueui_shoes					//move the item to the appropriate screen loc
		if(client && hud_used && hud_used.hud_shown)
			if(hud_used.inventory_shown)			//if the inventory is open
				client.screen += shoes					//add it to client's screen
		update_observer_view(shoes,1)
		if(dna && dna.species.sexes)
			var/footindex = get_limbloss_index(LEG_RIGHT, LEG_LEFT)
			var/racecustom
			var/mutable_appearance/shoes_overlay
			if(dna.species.custom_clothes)
				racecustom = dna.species.clothes_id
			var/obj/item/bodypart/taur/taur = get_taur_tail()
			if(taur)
				shoes_overlay = shoes.build_worn_icon(default_layer = SHOES_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = FALSE, customi = racecustom, sleeveindex = footindex)
			else if(!is_bulky_body())
				shoes_overlay = shoes.build_worn_icon(default_layer = SHOES_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = TRUE, customi = racecustom, sleeveindex = footindex, boobed_overlay = has_boobed_overlay())
			else
				shoes_overlay = shoes.build_worn_icon(default_layer = SHOES_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = FALSE, customi = racecustom, sleeveindex = footindex)

			apply_offset(shoes_overlay, OFFSET_SHOES)
			overlays_standing[SHOES_LAYER] = shoes_overlay

			//add sleeve overlays, then offset
			var/list/sleeves = list()
			if(shoes.sleeved && footindex > 0 && !should_hide_sleeves_for_layer(SHOESLEEVE_LAYER))
				sleeves = get_sleeves_layer(shoes,footindex,SHOESLEEVE_LAYER)
			if(sleeves)
				for(var/mutable_appearance/S as anything in sleeves)
					apply_offset(S, OFFSET_SHOES)

				overlays_standing[SHOESLEEVE_LAYER] = sleeves

	rebuild_obscured_flags()
	apply_overlay(SHOES_LAYER)
	apply_overlay(SHOESLEEVE_LAYER)

/mob/living/carbon/human/update_inv_head(hide_nonstandard = FALSE)
	remove_overlay(HEAD_LAYER)

	if(!get_bodypart(BODY_ZONE_HEAD)) //Decapitated
		return

	if(client && hud_used && hud_used.inv_slots[SLOT_HEAD])
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_HEAD]
		inv.update_icon()

	if(head)
		update_hud_head(head)
		overlays_standing[HEAD_LAYER] = head.build_worn_icon(default_layer = HEAD_LAYER, default_icon_file = 'icons/roguetown/clothing/onmob/head.dmi', female = FALSE)
		var/mutable_appearance/head_overlay = overlays_standing[HEAD_LAYER]
		if(head_overlay)
			remove_overlay(HEAD_LAYER)
			apply_offset(head_overlay, OFFSET_HEAD, OFFSET_HEAD_F)
			overlays_standing[HEAD_LAYER] = head_overlay
		apply_overlay(HEAD_LAYER)

	rebuild_obscured_flags()

/mob/living/carbon/human/update_inv_belt(hide_experimental = FALSE)
	remove_overlay(BELT_LAYER)
	remove_overlay(BELT_BEHIND_LAYER)

	var/list/standing_front = list()
	var/list/standing_behind = list()

	if(client && hud_used)
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_BELT]
		inv.update_icon()
		inv = hud_used.inv_slots[SLOT_BELT_R]
		inv.update_icon()
		inv = hud_used.inv_slots[SLOT_BELT_L]
		inv.update_icon()

	if(beltr)
		if(beltr.bigboy)
			beltr.screen_loc = "WEST-4:-16,SOUTH+2:-16"
		else
			beltr.screen_loc = rogueui_beltr
		if(client && hud_used && hud_used.hud_shown)
			client.screen += beltr
		update_observer_view(beltr)
		if(!(cloak && (cloak.flags_inv & HIDEBELT)))
			var/mutable_appearance/onbelt_overlay
			var/mutable_appearance/onbelt_behind
			if(beltr.experimental_onhip && !hide_experimental)
				var/list/prop
				if(beltr.force_reupdate_inhand)
					prop = beltr?.onprop?["onbelt"]
					if(!prop)
						prop = beltr.getonmobprop("onbelt")
						LAZYSET(beltr.onprop, "onbelt", prop)
				else
					prop = beltr.getonmobprop("onbelt")
				if(prop)
					onbelt_overlay = mutable_appearance(beltr.getmoboverlay("onbelt",prop,mirrored=FALSE), layer=-BELT_LAYER)
					onbelt_behind = mutable_appearance(beltr.getmoboverlay("onbelt",prop,behind=TRUE,mirrored=FALSE), layer=-BELT_BEHIND_LAYER)
					onbelt_overlay = center_image(onbelt_overlay, beltr.inhand_x_dimension, beltr.inhand_y_dimension)
					onbelt_behind = center_image(onbelt_behind, beltr.inhand_x_dimension, beltr.inhand_y_dimension)
					if(beltr.icon_y_offset)
						onbelt_behind.pixel_y += beltr.icon_y_offset
						onbelt_overlay.pixel_y += beltr.icon_y_offset
					if(beltr.icon_x_offset)
						onbelt_overlay.pixel_x += beltr.icon_x_offset
						onbelt_behind.pixel_x += beltr.icon_x_offset
					if(ishuman(src))
						var/mob/living/carbon/human/H = src
						if(H.dna && H.dna.species)
							H.apply_offset(onbelt_overlay, OFFSET_BELT, OFFSET_BELT_F)
							H.apply_offset(onbelt_behind, OFFSET_BELT, OFFSET_BELT_F)
					standing_front += onbelt_overlay
					standing_behind += onbelt_behind
			else
				onbelt_overlay = beltr.build_worn_icon(default_layer = BELT_LAYER, default_icon_file = 'icons/roguetown/clothing/onmob/belt_r.dmi')
				if(onbelt_overlay)
					apply_offset(onbelt_overlay, OFFSET_BELT, OFFSET_BELT_F)
				standing_front += onbelt_overlay

	if(beltl)
		if(beltl.bigboy)
			beltl.screen_loc = "WEST-2:-16,SOUTH+2:-16"
		else
			beltl.screen_loc = rogueui_beltl
		if(client && hud_used && hud_used.hud_shown)
			client.screen += beltl
		update_observer_view(beltl)
		if(!(cloak && (cloak.flags_inv & HIDEBELT)))
			var/mutable_appearance/onbelt_overlay
			var/mutable_appearance/onbelt_behind
			if(beltl.experimental_onhip && !hide_experimental)
				var/list/prop
				if(beltl.force_reupdate_inhand)
					prop = beltl.onprop?["onbelt"]
					if(!prop)
						prop = beltl.getonmobprop("onbelt")
						LAZYSET(beltl.onprop, "onbelt", prop)
				else
					prop = beltl.getonmobprop("onbelt")
				if(prop)
					onbelt_overlay = mutable_appearance(beltl.getmoboverlay("onbelt",prop,mirrored=TRUE), layer=-BELT_LAYER)
					onbelt_behind = mutable_appearance(beltl.getmoboverlay("onbelt",prop,behind=TRUE,mirrored=TRUE), layer=-BELT_BEHIND_LAYER)
					onbelt_overlay = center_image(onbelt_overlay, beltl.inhand_x_dimension, beltl.inhand_y_dimension)
					onbelt_behind = center_image(onbelt_behind, beltl.inhand_x_dimension, beltl.inhand_y_dimension)
					if(beltl.icon_y_offset)
						onbelt_behind.pixel_y += beltl.icon_y_offset
						onbelt_overlay.pixel_y += beltl.icon_y_offset
					if(beltl.icon_x_offset)
						onbelt_overlay.pixel_x += beltl.icon_x_offset
						onbelt_behind.pixel_x += beltl.icon_x_offset
					if(ishuman(src))
						var/mob/living/carbon/human/H = src
						if(H.dna && H.dna.species)
							H.apply_offset(onbelt_overlay, OFFSET_BELT, OFFSET_BELT_F)
							H.apply_offset(onbelt_behind, OFFSET_BELT, OFFSET_BELT_F)
					standing_front += onbelt_overlay
					standing_behind += onbelt_behind
			else
				onbelt_overlay = beltl.build_worn_icon(default_layer = BELT_LAYER, default_icon_file = 'icons/roguetown/clothing/onmob/belt_l.dmi')
				if(onbelt_overlay)
					apply_offset(onbelt_overlay, OFFSET_BELT, OFFSET_BELT_F)
				standing_front += onbelt_overlay

	if(belt)
		belt.screen_loc = rogueui_belt
		if(client && hud_used && hud_used.hud_shown)
			client.screen += belt
		update_observer_view(belt)
		if(!(cloak && (cloak.flags_inv & HIDEBELT)))
			if(dna && dna.species.sexes)
				var/racecustom
				var/mutable_appearance/mbeltoverlay
				if(dna.species.custom_clothes)
					racecustom = dna.species.clothes_id
				if(!is_bulky_body())
					mbeltoverlay = belt.build_worn_icon(default_layer = BELT_LAYER, default_icon_file = 'icons/roguetown/clothing/onmob/belts.dmi', female = TRUE, customi = racecustom, boobed_overlay = has_boobed_overlay())
				else
					mbeltoverlay = belt.build_worn_icon(default_layer = BELT_LAYER, default_icon_file = 'icons/roguetown/clothing/onmob/belts.dmi', female = FALSE, customi = racecustom)
				if(mbeltoverlay && !dna.species.custom_clothes)
					apply_offset(mbeltoverlay, OFFSET_BELT, OFFSET_BELT_F)
				standing_front += mbeltoverlay

	var/obj/item/bodypart/taur/taur_belt = get_taur_tail()
	if(taur_belt?.taur_clothing_category)
		var/obj/item/worn_belt = belt || beltr || beltl
		if(worn_belt)
			var/belt_state = findtext(worn_belt.icon_state, "black") ? "blackbelt" : "belt"
			var/mutable_appearance/taur_belt_ov = mutable_appearance('icons/roguetown/clothing/onmob/64x32/saiga_barding.dmi', "[taur_belt.taur_clothing_category]_[belt_state]", -BELT_LAYER)
			taur_belt_ov.pixel_x = taur_belt.offset_x
			standing_front += taur_belt_ov

	overlays_standing[BELT_LAYER] = standing_front
	overlays_standing[BELT_BEHIND_LAYER] = standing_behind

	rebuild_obscured_flags()
	apply_overlay(BELT_LAYER)
	apply_overlay(BELT_BEHIND_LAYER)



/mob/living/carbon/human/update_inv_wear_suit()
	rebuild_obscured_flags()
	return

/mob/living/carbon/human/update_inv_wear_mask()
	..()
	var/mutable_appearance/mask_overlay = overlays_standing[MASK_LAYER]
	if(mask_overlay)
		rebuild_obscured_flags()
		remove_overlay(MASK_LAYER)
		apply_offset(mask_overlay, OFFSET_FACEMASK, OFFSET_FACEMASK_F)
		overlays_standing[MASK_LAYER] = mask_overlay
		apply_overlay(MASK_LAYER)

/mob/living/carbon/human/update_inv_back(hide_experimental = FALSE)
	remove_overlay(BACK_LAYER)
	remove_overlay(BACK_BEHIND_LAYER)
	remove_overlay(UNDER_CLOAK_LAYER)
	var/list/overcloaks = list()
	var/list/undercloaks = list()
	var/list/backbehind = list()
	if(client && hud_used && hud_used.inv_slots[SLOT_BACK])
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_BACK]
		inv.update_icon()
		inv = hud_used.inv_slots[SLOT_BACK_R]
		inv.update_icon()
		inv = hud_used.inv_slots[SLOT_BACK_L]
		inv.update_icon()
	if(backr)
		if(backr.alternate_worn_layer == CLOAK_BEHIND_LAYER)
			update_inv_cloak()
		else
			var/mutable_appearance/back_overlay
			var/mutable_appearance/behindback_overlay
			update_hud_backr(backr)
			if(backr.experimental_onback && !hide_experimental)
				var/list/prop
				if(backr.force_reupdate_inhand)
					prop = backr.onprop?["onback"]
					if(!prop)
						prop = backr.getonmobprop("onback")
						LAZYSET(backr.onprop, "onback", prop)
				else
					prop = backr.getonmobprop("onback")
				if(prop)
					back_overlay = mutable_appearance(backr.getmoboverlay("onback",prop,mirrored=FALSE), layer=-BACK_LAYER)
					behindback_overlay = mutable_appearance(backr.getmoboverlay("onback",prop,behind=TRUE,mirrored=FALSE), layer=-BACK_BEHIND_LAYER)
					back_overlay = center_image(back_overlay, backr.inhand_x_dimension, backr.inhand_y_dimension)
					behindback_overlay = center_image(behindback_overlay, backr.inhand_x_dimension, backr.inhand_y_dimension)
					if(ishuman(src))
						var/mob/living/carbon/human/H = src
						if(H.dna && H.dna.species)
							H.apply_offset(back_overlay, OFFSET_BACK, OFFSET_BACK_F)
							H.apply_offset(behindback_overlay, OFFSET_BACK, OFFSET_BACK_F)
					overcloaks += back_overlay
					backbehind += behindback_overlay
			else
				back_overlay = backr.build_worn_icon(default_layer = BACK_LAYER, default_icon_file = 'icons/roguetown/clothing/onmob/back_r.dmi')
				apply_offset(back_overlay, OFFSET_BACK, OFFSET_BACK_F)
				if(backr.alternate_worn_layer == UNDER_CLOAK_LAYER)
					undercloaks += back_overlay
				else
					overcloaks += back_overlay

	if(backl)
		if(backl.alternate_worn_layer == CLOAK_BEHIND_LAYER)
			update_inv_cloak()
		else
			update_hud_backl(backl)
			var/mutable_appearance/back_overlay
			var/mutable_appearance/behindback_overlay
			if(backl.experimental_onback && !hide_experimental)
				var/list/prop
				if(backl.force_reupdate_inhand)
					prop = backl.onprop?["onback"]
					if(!prop)
						prop = backl.getonmobprop("onback")
						LAZYSET(backl.onprop, "onback", backl.getonmobprop("onback"))
				else
					prop = backl.getonmobprop("onback")
				if(prop)
					back_overlay = mutable_appearance(backl.getmoboverlay("onback",prop,mirrored=TRUE), layer=-BACK_LAYER)
					behindback_overlay = mutable_appearance(backl.getmoboverlay("onback",prop,behind=TRUE,mirrored=TRUE), layer=-BACK_BEHIND_LAYER)
					back_overlay = center_image(back_overlay, backl.inhand_x_dimension, backl.inhand_y_dimension)
					behindback_overlay = center_image(behindback_overlay, backl.inhand_x_dimension, backl.inhand_y_dimension)
					if(ishuman(src))
						var/mob/living/carbon/human/H = src
						if(H.dna && H.dna.species)
							H.apply_offset(back_overlay, OFFSET_BACK, OFFSET_BACK_F)
							H.apply_offset(behindback_overlay, OFFSET_BACK, OFFSET_BACK_F)
					overcloaks += back_overlay
					backbehind += behindback_overlay
			else
				back_overlay = backl.build_worn_icon(default_layer = BACK_LAYER, default_icon_file = 'icons/roguetown/clothing/onmob/back_l.dmi')
				apply_offset(back_overlay, OFFSET_BACK, OFFSET_BACK_F)
				if(backl.alternate_worn_layer == UNDER_CLOAK_LAYER)
					undercloaks += back_overlay
				else
					overcloaks += back_overlay

	if(overcloaks.len)
		overlays_standing[BACK_LAYER] = overcloaks
	if(backbehind.len)
		overlays_standing[BACK_BEHIND_LAYER] = backbehind
	if(undercloaks.len)
		overlays_standing[UNDER_CLOAK_LAYER] = undercloaks

	var/obj/item/bodypart/taur/taur_back = get_taur_tail()
	if(taur_back?.taur_clothing_category && (istype(backr, /obj/item/storage) || istype(backl, /obj/item/storage)))
		var/mutable_appearance/saddlebag_ov = mutable_appearance('icons/roguetown/clothing/onmob/64x32/saiga_barding.dmi', "[taur_back.taur_clothing_category]_bags", -BACK_LAYER)
		saddlebag_ov.pixel_x = taur_back.offset_x
		overcloaks += saddlebag_ov
		overlays_standing[BACK_LAYER] = overcloaks

	rebuild_obscured_flags()
	apply_overlay(BACK_LAYER)
	apply_overlay(BACK_BEHIND_LAYER)
	apply_overlay(UNDER_CLOAK_LAYER)

/// I essentially ported my own PR from RW to do this: https://github.com/Rotwood-Vale/Ratwood-2.0/pull/1320 here for context.
/// Builds the taur tabard heraldry overlay(s) for a worn tabard-type cloak, mirroring /obj/item/clothing/cloak/tabard's own base+pattern layering.
/// Returns null if this isn't a tabard the taur has sprites for.
/mob/living/carbon/human/proc/build_taur_tabard_overlay(obj/item/bodypart/taur/taur, obj/item/clothing/cloak/cloak)
	if(!taur?.taur_clothing_category || !istype(cloak, /obj/item/clothing/cloak/tabard))
		return null
	var/list/taur_tabard_layers = list()
	var/mutable_appearance/base_tabard_ov = mutable_appearance('icons/roguetown/clothing/onmob/64x32/saiga_barding.dmi', "[taur.taur_clothing_category]_tabard", -TABARD_LAYER)
	base_tabard_ov.pixel_x = taur.offset_x
	if(cloak.color)
		base_tabard_ov.color = cloak.color
	taur_tabard_layers += base_tabard_ov

	var/pattern_tag = cloak.get_detail_tag()
	if(pattern_tag && (pattern_tag in list("_spl", "_quad", "_box", "_dim")))
		var/mutable_appearance/pattern_ov = mutable_appearance('icons/roguetown/clothing/onmob/64x32/saiga_barding.dmi', "[taur.taur_clothing_category]_tabard[pattern_tag]", -TABARD_LAYER)
		pattern_ov.pixel_x = taur.offset_x
		pattern_ov.appearance_flags = RESET_COLOR
		if(cloak.get_detail_color())
			pattern_ov.color = cloak.get_detail_color()
		taur_tabard_layers += pattern_ov
	return taur_tabard_layers

/mob/living/carbon/human/update_inv_cloak()
	remove_overlay(CLOAK_LAYER)
	remove_overlay(CLOAK_BEHIND_LAYER)
	remove_overlay(TABARD_LAYER)
	remove_overlay(UNDER_ARMOR_CACHE_INDEX)

	var/obj/item/bodypart/taur/taur = get_taur_tail()
	var/icon/c_mask = taur?.clip_mask

	if(client && hud_used)
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_CLOAK]
		inv.update_icon()

	var/list/cloaklays = list()

	if(cloak)
		cloak.screen_loc = rogueui_cloak					//move the item to the appropriate screen loc
		if(client && hud_used && hud_used.hud_shown)
			if(hud_used.inventory_shown)			//if the inventory is open
				client.screen += cloak					//add it to client's screen
		update_observer_view(cloak,1)
		if(dna && dna.species.sexes)
			var/racecustom
			var/mutable_appearance/cloak_overlay
			if(dna.species.custom_clothes)
				racecustom = dna.species.clothes_id
			if(!is_bulky_body())
				cloak_overlay = cloak.build_worn_icon(default_layer = CLOAK_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = TRUE, customi = racecustom, sleeveindex = 4, boobed_overlay = has_boobed_overlay(), clip_mask = c_mask)
			else
				cloak_overlay = cloak.build_worn_icon(default_layer = CLOAK_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = FALSE, customi = racecustom, sleeveindex = 4, clip_mask = c_mask)

			apply_offset(cloak_overlay, OFFSET_CLOAK, OFFSET_CLOAK_F)
			if(cloak.alternate_worn_layer == TABARD_LAYER)
				var/list/taur_tabard_layers = build_taur_tabard_overlay(taur, cloak)
				overlays_standing[TABARD_LAYER] = taur_tabard_layers ? (list(cloak_overlay) + taur_tabard_layers) : cloak_overlay
			if(cloak.alternate_worn_layer == CLOAK_BEHIND_LAYER)
				overlays_standing[CLOAK_BEHIND_LAYER] = cloak_overlay
			if(cloak.alternate_worn_layer == UNDER_ARMOR_LAYER)
				var/list/taur_tabard_layers = build_taur_tabard_overlay(taur, cloak)
				if(taur_tabard_layers)
					overlays_standing[UNDER_ARMOR_CACHE_INDEX] = list(cloak_overlay) + taur_tabard_layers
				else
					cloaklays += cloak_overlay
			else if(!cloak.alternate_worn_layer)
				cloaklays += cloak_overlay

			//add sleeve overlays, then offset
			var/list/cloaksleeves = list()
			if(cloak.sleeved)
				var/sleevelayer = CLOAK_LAYER
				if(cloak.alternate_worn_layer == UNDER_ARMOR_LAYER)
					sleevelayer = cloak.sleevetype ? UNDER_ARMORSLEEVE_LAYER : UNDER_ARMOR_LAYER
				cloaksleeves = get_sleeves_layer(cloak,0,sleevelayer)

			if(length(cloaksleeves))
				for(var/mutable_appearance/S as anything in cloaksleeves)
					apply_offset(S, OFFSET_CLOAK, OFFSET_CLOAK_F)
					cloaklays += S
	if(backr && backr.alternate_worn_layer == CLOAK_BEHIND_LAYER)
		update_hud_backr(backr)
		if(dna && dna.species.sexes)
			var/racecustom
			var/mutable_appearance/cloak_overlay
			if(dna.species.custom_clothes)
				racecustom = dna.species.clothes_id
			if(!is_bulky_body())
				cloak_overlay = backr.build_worn_icon(default_layer = CLOAK_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = TRUE, customi = racecustom, boobed_overlay = has_boobed_overlay(), clip_mask = c_mask)
			else
				cloak_overlay = backr.build_worn_icon(default_layer = CLOAK_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = FALSE, customi = racecustom, clip_mask = c_mask)

			apply_offset(cloak_overlay, OFFSET_CLOAK, OFFSET_CLOAK_F)
			if(backr.alternate_worn_layer == TABARD_LAYER)
				var/list/taur_tabard_layers = build_taur_tabard_overlay(taur, backr)
				overlays_standing[TABARD_LAYER] = taur_tabard_layers ? (list(cloak_overlay) + taur_tabard_layers) : cloak_overlay
			if(backr.alternate_worn_layer == CLOAK_BEHIND_LAYER)
				overlays_standing[CLOAK_BEHIND_LAYER] = cloak_overlay
			if(!backr.alternate_worn_layer)
				cloaklays += cloak_overlay

			//add sleeve overlays, then offset
			var/list/cloaksleeves = list()
			if(backr.sleeved)
				cloaksleeves = get_sleeves_layer(backr,0,CLOAK_LAYER)

			if(length(cloaksleeves))
				for(var/mutable_appearance/S as anything in cloaksleeves)
					apply_offset(S, OFFSET_CLOAK, OFFSET_CLOAK_F)
					cloaklays += S

	overlays_standing[CLOAK_LAYER] = cloaklays
	rebuild_obscured_flags()
	apply_overlay(TABARD_LAYER)
	apply_overlay(CLOAK_BEHIND_LAYER)
	apply_overlay(UNDER_ARMOR_CACHE_INDEX)
	apply_overlay(CLOAK_LAYER)

/mob/living/carbon/human/update_inv_shirt()
	remove_overlay(SHIRT_LAYER)
	remove_overlay(SHIRTSLEEVE_LAYER)

	var/obj/item/bodypart/taur/taur = get_taur_tail()
	var/icon/c_mask = taur?.clip_mask

	if(client && hud_used)
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_SHIRT]
		inv.update_icon()

	if(wear_shirt)
		wear_shirt.screen_loc = rogueui_shirt					//move the item to the appropriate screen loc
		if(client && hud_used && hud_used.hud_shown)
			if(hud_used.inventory_shown)			//if the inventory is open
				client.screen += wear_shirt					//add it to client's screen
		update_observer_view(wear_shirt,1)
		if(dna && dna.species.sexes)
			var/mutable_appearance/shirt_overlay
			var/armsindex = get_limbloss_index(ARM_RIGHT, ARM_LEFT)
			var/racecustom
			if(dna.species.custom_clothes)
				racecustom = dna.species.clothes_id
			if(!is_bulky_body())
				shirt_overlay = wear_shirt.build_worn_icon(default_layer = SHIRT_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = TRUE, customi = racecustom, sleeveindex = armsindex, boobed_overlay = has_boobed_overlay(), clip_mask = c_mask)
			else
				shirt_overlay = wear_shirt.build_worn_icon(default_layer = SHIRT_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = FALSE, customi = racecustom, sleeveindex = armsindex, clip_mask = c_mask)

			apply_offset(shirt_overlay, OFFSET_SHIRT, OFFSET_SHIRT_F)
			overlays_standing[SHIRT_LAYER] = shirt_overlay

			//add sleeve overlays, then offset
			var/list/sleeves = list()
			if(wear_shirt.sleeved && armsindex > 0 && !should_hide_sleeves_for_layer(SHIRTSLEEVE_LAYER))
				sleeves = get_sleeves_layer(wear_shirt,armsindex,SHIRTSLEEVE_LAYER)

			if(sleeves)
				for(var/mutable_appearance/S as anything in sleeves)
					apply_offset(S, OFFSET_SHIRT, OFFSET_SHIRT_F)
				overlays_standing[SHIRTSLEEVE_LAYER] = sleeves

	rebuild_obscured_flags()

	apply_overlay(SHIRT_LAYER)
	apply_overlay(SHIRTSLEEVE_LAYER)

/mob/living/carbon/human/update_inv_armor()
	// Snowflake check to stop species with custom body sprites of losing their armor when it's handled by the skin armor they wear.
	if(dna.species.custom_base_icon)
		return
	remove_overlay(ARMOR_LAYER)
	remove_overlay(ARMORSLEEVE_LAYER)

	var/obj/item/bodypart/taur/taur = get_taur_tail()
	var/icon/c_mask = taur?.clip_mask

	if(client && hud_used)
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_ARMOR]
		inv.update_icon()

	if(wear_armor)
		wear_armor.screen_loc = rogueui_armor					//move the item to the appropriate screen loc
		if(client && hud_used && hud_used.hud_shown)
			if(hud_used.inventory_shown)			//if the inventory is open
				client.screen += wear_armor					//add it to client's screen
		update_observer_view(wear_armor,1)
		if(dna && dna.species.sexes)
			var/racecustom
			var/armsindex = get_limbloss_index(ARM_RIGHT, ARM_LEFT)
			var/mutable_appearance/armor_overlay
			if(dna.species.custom_clothes)
				racecustom = dna.species.clothes_id
			if(!is_bulky_body())
				armor_overlay = wear_armor.build_worn_icon(default_layer = ARMOR_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = TRUE, customi = racecustom, sleeveindex = armsindex, boobed_overlay = has_boobed_overlay(), clip_mask = c_mask)
			else
				armor_overlay = wear_armor.build_worn_icon(default_layer = ARMOR_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = FALSE, customi = racecustom, sleeveindex = armsindex, clip_mask = c_mask)

			apply_offset(armor_overlay, OFFSET_ARMOR, OFFSET_ARMOR_F)
			overlays_standing[ARMOR_LAYER] = armor_overlay

			//add sleeve overlays, then offset
			var/list/sleeves = list()
			if(wear_armor.sleeved && armsindex > 0 && !should_hide_sleeves_for_layer(ARMORSLEEVE_LAYER))
				sleeves = get_sleeves_layer(wear_armor,armsindex,ARMORSLEEVE_LAYER)

			//cosmetics stored in the armor's aesthetic storage need their sleeves drawn too
			var/obj/item/clothing/suit/roguetown/armor/worn_armor = wear_armor
			if(armsindex > 0 && istype(worn_armor) && worn_armor.attachment_component)
				var/datum/component/storage/concrete/roguetown/armor_storage = worn_armor.GetComponent(worn_armor.attachment_component)
				if(armor_storage)
					for(var/obj/item/stored as anything in armor_storage.item_to_grid_coordinates)
						if(!stored.sleeved || (stored.item_flags & NOT_SHOW_IN_STORAGE) || should_hide_sleeves_for_layer(ARMORSLEEVE_LAYER))
							continue
						var/list/stored_sleeves = get_sleeves_layer(stored, armsindex, ARMORSLEEVE_LAYER)
						if(length(stored_sleeves))
							sleeves += stored_sleeves

			if(sleeves)
				for(var/mutable_appearance/S as anything in sleeves)
					apply_offset(S, OFFSET_ARMOR, OFFSET_ARMOR_F)
				overlays_standing[ARMORSLEEVE_LAYER] = sleeves

	rebuild_obscured_flags()
	apply_overlay(ARMOR_LAYER)
	apply_overlay(ARMORSLEEVE_LAYER)

/mob/living/carbon/human/update_inv_pants()
	remove_overlay(PANTS_LAYER)
	remove_overlay(LEGSLEEVE_LAYER)

	var/obj/item/bodypart/taur/taur = get_taur_tail()
	var/icon/c_mask = taur?.clip_mask

	if(client && hud_used)
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_PANTS]
		inv.update_icon()

	if(wear_pants)
		wear_pants.screen_loc = rogueui_pants					//move the item to the appropriate screen loc
		if(client && hud_used && hud_used.hud_shown)
			if(hud_used.inventory_shown)			//if the inventory is open
				client.screen += wear_pants					//add it to client's screen
		update_observer_view(wear_pants,1)
		if(dna && dna.species.sexes)
			var/racecustom
			var/legsindex = get_limbloss_index(LEG_RIGHT, LEG_LEFT)
			var/mutable_appearance/pants_overlay

			if(dna.species.custom_clothes)
				racecustom = dna.species.clothes_id
			if(!is_bulky_body())
				pants_overlay = wear_pants.build_worn_icon(default_layer = PANTS_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = TRUE, customi = racecustom, sleeveindex = legsindex, boobed_overlay = has_boobed_overlay(), clip_mask = c_mask)
			else
				pants_overlay = wear_pants.build_worn_icon(default_layer = PANTS_LAYER, default_icon_file = 'icons/mob/clothing/feet.dmi', female = FALSE, customi = racecustom, sleeveindex = legsindex, clip_mask = c_mask)

			apply_offset(pants_overlay, OFFSET_PANTS, OFFSET_PANTS_F)
			overlays_standing[PANTS_LAYER] = pants_overlay

			//add sleeve overlays, then offset
			var/list/sleeves = list()
			var/femw = (!is_bulky_body()) ? "_f" : ""
			if(wear_pants.sleeved && legsindex > 0 && wear_pants.adjustable != CADJUSTED && !should_hide_sleeves_for_layer(LEGSLEEVE_LAYER))
				sleeves = get_sleeves_layer(wear_pants,legsindex,LEGSLEEVE_LAYER)
			if(wear_pants.adjustable == CADJUSTED)
				var/mutable_appearance/overleg = mutable_appearance(wear_pants.mob_overlay_icon, "[wear_pants.icon_state][femw][racecustom ? "_[racecustom]" : ""]", -LEGSLEEVE_LAYER)
				sleeves += overleg
			if(sleeves)
				for(var/mutable_appearance/S as anything in sleeves)
					apply_offset(S, OFFSET_PANTS, OFFSET_PANTS_F)
				overlays_standing[LEGSLEEVE_LAYER] = sleeves

	rebuild_obscured_flags()
	apply_overlay(PANTS_LAYER)
	apply_overlay(LEGSLEEVE_LAYER)

/mob/living/carbon/human/update_inv_mouth()
	remove_overlay(MOUTH_LAYER)

	if(!isdullahan(src) && !get_bodypart(BODY_ZONE_HEAD)) //Decapitated
		return

	if(client && hud_used && hud_used.inv_slots[SLOT_MOUTH])
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_MOUTH]
		inv.update_icon()

	if(mouth)
		if(!(SLOT_MOUTH in check_obscured_slots()))
			overlays_standing[MOUTH_LAYER] = mouth.build_worn_icon(default_layer = MOUTH_LAYER, default_icon_file = 'icons/roguetown/clothing/onmob/mouth_items.dmi')
		update_hud_mouth(mouth)

	apply_overlay(MOUTH_LAYER)
	var/mutable_appearance/mouth_overlay = overlays_standing[MOUTH_LAYER]
	if(mouth_overlay)
		remove_overlay(MOUTH_LAYER)
		apply_offset(mouth_overlay, OFFSET_MOUTH, OFFSET_MOUTH_F)
		overlays_standing[MOUTH_LAYER] = mouth_overlay
		apply_overlay(MOUTH_LAYER)

	rebuild_obscured_flags()

/mob/living/carbon/human/proc/update_inv_armor_special()
	remove_overlay(ARMOR_LAYER)

	if(!skin_armor)
		return

	if(!skin_armor.icon_state)
		return

	var/armor_icon_state = skin_armor.icon_state
	if(!(src.mobility_flags & MOBILITY_STAND))
		armor_icon_state = "[skin_armor.icon_state]_down"

	var/mutable_appearance/armor_overlay = mutable_appearance(skin_armor.icon, armor_icon_state, layer = ARMOR_LAYER)

	overlays_standing[ARMOR_LAYER] = armor_overlay

	add_overlay(armor_overlay)

//endrogue


/mob/living/carbon/human/update_inv_legcuffed()
	remove_overlay(LEGCUFF_LAYER)
	clear_alert("legcuffed")
	if(legcuffed)
		overlays_standing[LEGCUFF_LAYER] = mutable_appearance('icons/roguetown/mob/bodies/cuffed.dmi', "[legcuffed.icon_state]down", -LEGCUFF_LAYER)
		apply_overlay(LEGCUFF_LAYER)
		throw_alert("legcuffed", /atom/movable/screen/alert/restrained/legcuffed, new_master = src.legcuffed)

/proc/wear_dismembered_version(t_color, icon, layer, sleeveindex, type)
	var/index = "[t_color][sleeveindex]"
	var/icon/clothing_icon = GLOB.dismembered_clothing_icons[index]
	if(!clothing_icon)	//Create standing/laying icons if they don't exist
		generate_dismembered_clothing(index,t_color,icon,sleeveindex, type)
	return mutable_appearance(GLOB.dismembered_clothing_icons[index], layer = -layer)


/*
Does everything in relation to building the /mutable_appearance used in the mob's overlays list
covers:
	inhands and any other form of worn item
	centering large appearances
	layering appearances on custom layers
	building appearances from custom icon files

By Remie Richards (yes I'm taking credit because this just removed 90% of the copypaste in update_icons())

state: A string to use as the state, this is FAR too complex to solve in this proc thanks to shitty old code
so it's specified as an argument instead.

default_layer: The layer to draw this on if no other layer is specified

default_icon_file: The icon file to draw states from if no other icon file is specified

isinhands: If true then alternate_worn_icon is skipped so that default_icon_file is used,
in this situation default_icon_file is expected to match either the lefthand_ or righthand_ file var

femalueuniform: A value matching a uniform item's fitted var, if this is anything but NO_FEMALE_UNIFORM, we
generate/load female uniform sprites matching all previously decided variables


*/
/obj/item/proc/build_worn_icon(default_layer = 0, default_icon_file = null, isinhands = FALSE, femaleuniform = NO_FEMALE_UNIFORM, override_state = null, female = FALSE, customi = null, sleeveindex, boobed_overlay = FALSE, icon/clip_mask = null)
	var/t_state
	var/sleevejazz = sleevetype
	if(override_state)
		t_state = override_state
	else
		if(isinhands && item_state)
			t_state = item_state
		else
			if(female)
				t_state = icon_state + "_f"
				if(sleevejazz)
					sleevejazz += "_f"
			else
				t_state = icon_state
	if(customi)
		t_state += "_[customi]"
		if(sleevejazz)
			sleevejazz += "_[customi]"
	var/t_icon = mob_overlay_icon

	if(!t_icon)
		t_icon = default_icon_file

	//Find a valid icon file from variables+arguments
	var/file2use
	if(!isinhands && mob_overlay_icon)
		file2use = mob_overlay_icon
	if(!file2use)
		file2use = default_icon_file

	//Find a valid layer from variables+arguments
	var/layer2use
	if(alternate_worn_layer)
		layer2use = alternate_worn_layer
	if(!layer2use)
		layer2use = default_layer

	if(r_sleeve_status == SLEEVE_TORN || r_sleeve_status == SLEEVE_ROLLED)
		if(sleeveindex == 4 || sleeveindex == 2)
			sleeveindex -= 1
	if(l_sleeve_status == SLEEVE_TORN || l_sleeve_status == SLEEVE_ROLLED)
		if(sleeveindex == 4 || sleeveindex == 3)
			sleeveindex -= 2

	var/mutable_appearance/standing
	if(sleeved && sleevejazz && sleeveindex < 4) //cut out sleeves from north/south sprites
		if(!nodismemsleeves)
			standing = wear_dismembered_version(t_state,file2use,layer2use,sleeveindex,sleevejazz)
		else
			sleeveindex = 4
	if(!standing)
		standing = mutable_appearance(file2use, t_state, -layer2use)

	//Get the overlays for this item when it's being worn
	//eg: ammo counters, primed grenade flashes, etc.
	var/list/worn_overlays = worn_overlays(isinhands, file2use)
	if(worn_overlays && worn_overlays.len)
//		for(var/mutable_appearance/MA in worn_overlays)
//			MA.blend_mode = BLEND_MULTIPLY
		standing.overlays.Add(worn_overlays)
	if(!isinhands && boobed_overlay && boobed)
		var/mutable_appearance/boob_overlay = mutable_appearance(file2use, "[t_state]_boob", -layer2use)
		standing.overlays.Add(boob_overlay)

	var/detail_state = get_detail_state(t_state)

	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon(file2use, "[detail_state][get_detail_tag()]"), -layer2use)
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		standing.overlays.Add(pic)
		if(!isinhands && boobed_overlay && boobed_detail && boobed)
			pic = mutable_appearance(icon(file2use, "[detail_state]_boob[get_detail_tag()]"), -layer2use)
			pic.appearance_flags = RESET_COLOR
			if(get_detail_color())
				pic.color = get_detail_color()
			standing.overlays.Add(pic)

	if(get_altdetail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon(file2use, "[detail_state][get_altdetail_tag()]"), -layer2use)
		pic.appearance_flags = RESET_COLOR
		if(get_altdetail_color())
			pic.color = get_altdetail_color()
		standing.overlays.Add(pic)
		if(!isinhands && boobed_overlay && boobed_detail && boobed)
			pic = mutable_appearance(icon(file2use, "[detail_state]_boob[get_altdetail_tag()]"), -layer2use)
			pic.appearance_flags = RESET_COLOR
			if(get_altdetail_color())
				pic.color = get_altdetail_color()
			standing.overlays.Add(pic)

	var/datum/component/decal/blood/item_blood = GetComponent(/datum/component/decal/blood)
	if(!isinhands && (HAS_BLOOD_DNA(src) || item_blood))
		var/index = "[t_state][sleeveindex]"
		var/mob/living/carbon/human/wearer = loc
		var/blood_color = item_blood?.blood_color || (ishuman(wearer) ? wearer.get_blood_color() : "#C80000")
		var/static/list/bloody_onmob = list()
		var/cache_key = "[index][(boobed_overlay) ? "_boob" : ""]-[blood_color]"
		var/icon/clothing_icon = bloody_onmob[cache_key]
		if(!clothing_icon)
			if(sleeved && sleeveindex < 4) //cut out sleeves from north/south sprites
				clothing_icon = icon(GLOB.dismembered_clothing_icons[index])
			else
				clothing_icon = icon(file2use, t_state)
			if(boobed_overlay && boobed)
				clothing_icon.Blend(icon(file2use, "[t_state]_boob"), ICON_OVERLAY)
			clothing_icon.Blend("#fff", ICON_ADD)			//fills the icon_state with white (except where it's transparent)
			clothing_icon.Blend(icon(bloody_icon, bloody_icon_state), ICON_MULTIPLY) //adds blood and the remaining white areas become transparant
			clothing_icon.Blend(blood_color, ICON_MULTIPLY) //tint the white blood mask to the source colour
			bloody_onmob[cache_key] = fcopy_rsc(clothing_icon)
		var/mutable_appearance/pic = mutable_appearance(clothing_icon, -layer2use)
		standing.overlays.Add(pic)

	standing = center_image(standing, isinhands ? inhand_x_dimension : worn_x_dimension, isinhands ? inhand_y_dimension : worn_y_dimension)

	if(worn_offsets)
		standing.pixel_x += worn_offsets["x"]
		standing.pixel_y += worn_offsets["y"]

	//Handle held offsets
	var/mob/M = loc
	if(istype(M))
		var/list/L = get_held_offsets()
		if(L)
			standing.pixel_x += L["x"] //+= because of center()ing
			standing.pixel_y += L["y"]

	standing.alpha = alpha
	standing.color = color

	if(istype(clip_mask)) //For taur bodies/tails clipping off parts of uniforms and suits.
		standing.filters += filter(type = "alpha", icon = clip_mask)

	return standing

/mob/living/carbon/human/proc/should_hide_sleeves_for_layer(layer)
	// Check if any higher-layer clothing covers arms without having sleeve overlays
	// This prevents lower-layer sleeve overlays from clipping through
	switch(layer)
		if(GLOVESLEEVE_LAYER)
			if(wear_armor && (wear_armor.body_parts_covered & ARMS) && !wear_armor.sleeved)
				return TRUE
			if(wear_shirt && (wear_shirt.body_parts_covered & ARMS) && !wear_shirt.sleeved)
				return TRUE
			if(wear_wrists && (wear_wrists.body_parts_covered & ARMS) && !wear_wrists.sleeved)
				return TRUE
		if(ARMORSLEEVE_LAYER)
			if(wear_armor && (wear_armor.body_parts_covered & ARMS) && !wear_armor.sleeved)
				return TRUE
			if(wear_shirt && (wear_shirt.body_parts_covered & ARMS) && !wear_shirt.sleeved)
				return TRUE
		if(WRISTSLEEVE_LAYER)
			if(wear_armor && (wear_armor.body_parts_covered & ARMS) && !wear_armor.sleeved)
				return TRUE
			if(wear_shirt && (wear_shirt.body_parts_covered & ARMS) && !wear_shirt.sleeved)
				return TRUE
		if(SHIRTSLEEVE_LAYER)
			if(wear_armor && (wear_armor.body_parts_covered & ARMS) && !wear_armor.sleeved)
				return TRUE
		if(SHOESLEEVE_LAYER, LEGSLEEVE_LAYER)
			if(wear_pants && (wear_pants.body_parts_covered & LEGS) && !wear_pants.sleeved)
				return TRUE
	return FALSE

/mob/living/carbon/proc/get_sleeves_layer(obj/item/I,sleeveindex,layer2use)
	if(!I)
		return
	var/list/sleeves = list()

	if(I.r_sleeve_status == SLEEVE_TORN || I.r_sleeve_status == SLEEVE_ROLLED)
		if(sleeveindex == 4 || sleeveindex == 2)
			sleeveindex -= 1
	if(I.l_sleeve_status == SLEEVE_TORN || I.l_sleeve_status == SLEEVE_ROLLED)
		if(sleeveindex == 4 || sleeveindex == 3)
			sleeveindex -= 2

	var/racecustom
	if(dna.species.custom_clothes)
		racecustom = dna.species.clothes_id
	var/index = "[I.icon_state][(!is_bulky_body()) ? "_f" : ""][racecustom ? "_[racecustom]" : ""]"
	var/static/list/bloody_r = list()
	var/static/list/bloody_l = list()
	if(I.nodismemsleeves && sleeveindex) //armor pauldrons that show up above arms but don't get dismembered
		sleeveindex = 4

	var/datum/component/decal/blood/item_blood = I.GetComponent(/datum/component/decal/blood)
	var/has_blood = HAS_BLOOD_DNA(I) || item_blood
	var/blood_color = item_blood?.blood_color || get_blood_color() || "#C80000"

	var/leftused = FALSE
	var/rightused = FALSE
	if(I.inhand_mod) //cloak holding icons
		for(var/obj/item/H in held_items)
			var/rightorleft
			rightorleft = get_held_index_of_item(H) % 2
			if(rightorleft == 0)
				rightused = TRUE
			else
				leftused = TRUE

	if(sleeveindex == 2 || sleeveindex == 4 || !sleeveindex)
		var/used = "r_[index]"
		if(!sleeveindex)
			if(rightused)
				used = "xr_[index]"
		var/mutable_appearance/r_sleeve = mutable_appearance(I.sleeved, used, layer=-layer2use)
		r_sleeve.color = I.color
		r_sleeve.alpha = I.alpha
		sleeves += r_sleeve

		if(I.get_detail_tag() && I.sleeved_detail)
			var/mutable_appearance/pic = mutable_appearance(icon(I.sleeved, "[used][I.get_detail_tag()]"), layer=-layer2use)
//			pic.appearance_flags = RESET_COLOR
			if(I.get_detail_color())
				pic.color = I.get_detail_color()
			sleeves += pic

		if(has_blood)
			var/cache_key = "[used]-[blood_color]"
			var/icon/blood_overlay = bloody_r[cache_key]
			if(!blood_overlay)
				blood_overlay = icon(I.sleeved, used)
				blood_overlay.Blend("#fff", ICON_ADD)			//fills the icon_state with white (except where it's transparent)
				blood_overlay.Blend(icon(I.bloody_icon, I.bloody_icon_state), ICON_MULTIPLY) //adds blood and the remaining white areas become transparant
				blood_overlay.Blend(blood_color, ICON_MULTIPLY) //tint the white blood mask to the source colour
				bloody_r[cache_key] = fcopy_rsc(blood_overlay)
			var/mutable_appearance/pic = mutable_appearance(blood_overlay, layer=-layer2use)
			sleeves += pic

	if(sleeveindex == 3 || sleeveindex == 4 || !sleeveindex)
		var/used = "l_[index]"
		if(!sleeveindex)
			if(leftused)
				used = "xl_[index]"
		var/mutable_appearance/l_sleeve = mutable_appearance(I.sleeved, used, layer=-layer2use)
		l_sleeve.color = I.color
		l_sleeve.alpha = I.alpha
		sleeves += l_sleeve

		if(I.get_detail_tag() && I.sleeved_detail)
			var/mutable_appearance/pic = mutable_appearance(icon(I.sleeved, "[used][I.get_detail_tag()]"), layer=-layer2use)
//			pic.appearance_flags = RESET_COLOR
			if(I.get_detail_color())
				pic.color = I.get_detail_color()
			sleeves += pic

		if(has_blood)
			var/cache_key = "[used]-[blood_color]"
			var/icon/blood_overlay = bloody_l[cache_key]
			if(!blood_overlay)
				blood_overlay = icon(I.sleeved, used)
				blood_overlay.Blend("#fff", ICON_ADD)			//fills the icon_state with white (except where it's transparent)
				blood_overlay.Blend(icon(I.bloody_icon, I.bloody_icon_state), ICON_MULTIPLY) //adds blood and the remaining white areas become transparant
				blood_overlay.Blend(blood_color, ICON_MULTIPLY) //tint the white blood mask to the source colour
				bloody_l[cache_key] = fcopy_rsc(blood_overlay)
			var/mutable_appearance/pic = mutable_appearance(blood_overlay, layer=-layer2use)
			sleeves += pic

	return sleeves


/obj/item/proc/get_held_offsets()
	var/list/L
	if(ismob(loc))
		var/mob/M = loc
		L = M.get_item_offsets_for_index(M.get_held_index_of_item(src))
	return L


//Can't think of a better way to do this, sadly
/mob/proc/get_item_offsets_for_index(i)
	switch(i)
		if(3) //odd = left hands
			return list("x" = 0, "y" = 16)
		if(4) //even = right hands
			return list("x" = 0, "y" = 16)
		else //No offsets or Unwritten number of hands
			return list("x" = 0, "y" = 0)//Handle held offsets

/mob/living/carbon/proc/get_limbloss_index(limbr, limbl)
	var/jazz = 1
	for(var/obj/item/bodypart/affecting as anything in bodyparts)
		if(affecting.body_part == limbr)
			jazz += 1
		if(affecting.body_part == limbl)
			jazz += 2
	return jazz
