//IMPORTANT: Multiple animate() calls do not stack well, so try to do them all at once if you can.
/mob/living/carbon/update_transform(forcepixel, animate_offsets = FALSE)
	var/matrix/new_transform = matrix(transform)
	var/posture_changed = lying != lying_prev && rotate_on_lying
	var/animate_posture = posture_changed && (!lying || !lying_prev)
	if(posture_changed)
		if(dna?.species?.custom_rotation_icon)
			var/mob/living/carbon/human/human = src
			if(mobility_flags & MOBILITY_STAND)
				icon_state = dna.species.custom_base_icon
			else
				icon_state = "[dna.species.custom_base_icon]_down"
			human.update_inv_armor_special()
			animate_posture = FALSE
		else
			new_transform.TurnTo(lying_prev, lying)

	var/size_changed = resize != RESIZE_DEFAULT_SIZE
	if(size_changed)
		new_transform.Scale(resize)
		resize = RESIZE_DEFAULT_SIZE

	var/target_x = pixel_x
	var/target_y = pixel_y
	if(!is_shifted)
		target_x = get_standard_pixel_x_offset(lying)
		if(posture_changed || size_changed || !(movement_type & FLOATING))
			target_y = get_standard_pixel_y_offset(lying)

	if(animate_posture && lying)
		animate(src, transform = new_transform, pixel_x = target_x, pixel_y = target_y, time = 0.2 SECONDS, easing = SINE_EASING, tag = "posture")
	else if(animate_posture)
		var/rise_angle = lying_prev > 180 ? lying_prev - 360 : lying_prev
		var/matrix/first_pose = matrix(new_transform)
		first_pose.Turn(rise_angle * 2 / 3)
		var/matrix/second_pose = matrix(new_transform)
		second_pose.Turn(rise_angle / 3)
		// Match the height to the rotation so the sprite settles as it stands.
		var/height_delta = pixel_y - target_y
		var/first_y = target_y + round(height_delta * (1 - cos(60)))
		var/second_y = target_y + round(height_delta * (1 - cos(30)))
		animate(src, transform = first_pose, pixel_x = target_x, pixel_y = first_y, time = 0.1 SECONDS, easing = SINE_EASING | EASE_IN, tag = "posture")
		animate(transform = second_pose, pixel_y = second_y, time = 0.1 SECONDS)
		animate(transform = new_transform, pixel_y = target_y, time = 0.1 SECONDS, easing = SINE_EASING | EASE_OUT)
	else if(posture_changed || size_changed)
		animate(src, tag = "posture")
		transform = new_transform
		pixel_x = target_x
		pixel_y = target_y
	else if(pixel_x != target_x || pixel_y != target_y)
		if(animate_offsets && !(movement_type & FLOATING))
			animate(src, pixel_x = target_x, pixel_y = target_y, time = 0.2 SECONDS, easing = SINE_EASING | EASE_OUT, flags = ANIMATION_PARALLEL, tag = "posture")
		else
			pixel_x = target_x
			pixel_y = target_y

	if(posture_changed)
		lying_prev = lying
	if(posture_changed || size_changed)
		setMovetype(movement_type & ~FLOATING)
		update_vision_cone()

/mob/living
	var/list/overlays_standing[TOTAL_LAYERS]

/mob/living/proc/apply_overlay(cache_index)
	if((. = overlays_standing[cache_index]))
		add_overlay(.)
	if(client)
		update_vision_cone()

/mob/living/proc/remove_overlay(cache_index)
	var/I = overlays_standing[cache_index]
	if(I)
		cut_overlay(I)
		overlays_standing[cache_index] = null
	if(client)
		update_vision_cone()

/mob/living/carbon/regenerate_icons()
	if(notransform)
		return 1
	update_inv_hands()
	update_inv_handcuffed()
	update_inv_legcuffed()

/*
/proc/get_inhand_sprite(/obj/item/I, layer)
	var/index = "[I.icon_state]"
	var/icon/inhand_icon = GLOB.inhand_icons[index]
	if(!inhand_icon)	//Create standing/laying icons if they don't exist
		generate_inhand_icon(I)
	return mutable_appearance(GLOB.inhand_icons[index], layer = -layer)

/proc/generate_inhand_icon(/obj/item/I)

	if(sleevetype)
		var/icon/dismembered		= icon("icon"=icon, "icon_state"=t_color)
		var/icon/r_mask				= icon("icon"='icons/roguetown/clothing/onmob/helpers/dismemberment.dmi', "icon_state"="r_[sleevetype]")
		var/icon/l_mask				= icon("icon"='icons/roguetown/clothing/onmob/helpers/dismemberment.dmi', "icon_state"="l_[sleevetype]")
		switch(sleeveindex)
			if(1)
				dismembered.Blend(r_mask, ICON_MULTIPLY)
				dismembered.Blend(l_mask, ICON_MULTIPLY)
			if(2)
				dismembered.Blend(l_mask, ICON_MULTIPLY)
			if(3)
				dismembered.Blend(r_mask, ICON_MULTIPLY)
		dismembered			= fcopy_rsc(dismembered)

		GLOB.dismembered_clothing_icons[index] = dismembered*/

/mob/living/carbon/update_inv_hands(hide_experimental = FALSE)
	remove_overlay(HANDS_LAYER)
	remove_overlay(HANDS_BEHIND_LAYER)
	if (handcuffed)
		drop_all_held_items()
		return

	var/list/hands = list()
	var/list/behindhands = list()

	for(var/obj/item/I in held_items)
		if(client && hud_used && hud_used.hud_version != HUD_STYLE_NOHUD)
			if(I.bigboy)
				if(I.wielded)
					I.screen_loc = "WEST-4:16,SOUTH+7:-16"
				else
					if(get_held_index_of_item(I) == 1)
						I.screen_loc = "WEST-4:0,SOUTH+7:-16"
					else
						I.screen_loc = "WEST-3:0,SOUTH+7:-16"
			else
				if(I.wielded)
					I.screen_loc = "WEST-3:0,SOUTH+7"
				else
					I.screen_loc = ui_hand_position(get_held_index_of_item(I))
			client.screen += I
			if(observers && observers.len)
				for(var/M in observers)
					var/mob/dead/observe = M
					if(observe.client && observe.client.eye == src)
						observe.client.screen += I
					else
						observers -= observe
						if(!observers.len)
							observers = null
							break

		if(I.inhand_spinning)
			continue

		var/list/built = build_inhand_overlays(I, hide_experimental)
		if(built[INHAND_FRONT])
			hands += built[INHAND_FRONT]
		if(built[INHAND_BEHIND])
			behindhands += built[INHAND_BEHIND]

	update_inv_cloak() //cloak held items

	overlays_standing[HANDS_BEHIND_LAYER] = behindhands
	overlays_standing[HANDS_LAYER] = hands
	apply_overlay(HANDS_BEHIND_LAYER)
	apply_overlay(HANDS_LAYER)

/mob/living/carbon/proc/build_inhand_overlays(obj/item/I, hide_experimental = FALSE)
	. = list(null, null)
	var/mutable_appearance/inhand_overlay
	var/mutable_appearance/behindhand_overlay
	if(I.experimental_inhand && !hide_experimental)
		var/list/resolved = I.onmob_prop()
		var/used_prop = resolved[ONMOB_TAG]
		var/list/prop = resolved[ONMOB_PROP]
		if(I.force_reupdate_inhand)
			if(I.onprop?[used_prop])
				prop = I.onprop[used_prop]
			else
				LAZYSET(I.onprop, used_prop, prop)
		if(!prop)
			return
		var/flipsprite = FALSE
		if(!(get_held_index_of_item(I) % 2 == 0)) //righthand
			flipsprite = TRUE
		inhand_overlay = mutable_appearance(I.getmoboverlay(used_prop,prop,mirrored=flipsprite), layer=-HANDS_LAYER)
		behindhand_overlay = mutable_appearance(I.getmoboverlay(used_prop,prop,behind=TRUE,mirrored=flipsprite), layer=-HANDS_BEHIND_LAYER)

		inhand_overlay = center_image(inhand_overlay, I.inhand_x_dimension, I.inhand_y_dimension)
		behindhand_overlay = center_image(behindhand_overlay, I.inhand_x_dimension, I.inhand_y_dimension)
		if(I.icon_y_offset)
			behindhand_overlay.pixel_y += I.icon_y_offset
			inhand_overlay.pixel_y += I.icon_y_offset
		if(I.icon_x_offset)
			behindhand_overlay.pixel_x += I.icon_x_offset
			inhand_overlay.pixel_x += I.icon_x_offset
		if(ishuman(src))
			var/mob/living/carbon/human/H = src
			if(H.dna && H.dna.species)
				H.apply_offset(inhand_overlay, OFFSET_HANDS, OFFSET_HANDS_F)
				H.apply_offset(behindhand_overlay, OFFSET_HANDS, OFFSET_HANDS_F)
	else
		var/icon_file = I.lefthand_file
		if(get_held_index_of_item(I) % 2 == 0)
			icon_file = I.righthand_file
		inhand_overlay = I.build_worn_icon(default_layer = HANDS_LAYER, default_icon_file = icon_file, isinhands = TRUE)
		if(ishuman(src))
			var/mob/living/carbon/human/H = src
			if(H.dna && H.dna.species.sexes)
				H.apply_offset(inhand_overlay, OFFSET_HANDS, OFFSET_HANDS_F)

	.[INHAND_FRONT] = inhand_overlay
	.[INHAND_BEHIND] = behindhand_overlay

/mob/living/carbon/proc/start_spin(obj/item/I, speed = 4)
	if(QDELETED(I) || I.inhand_spinning || !(I in held_items))
		return
	var/mirrored = !(get_held_index_of_item(I) % 2 == 0)
	var/list/built = build_inhand_overlays(I)
	var/index = I.inhand_index(dir, mirrored)
	var/mutable_appearance/spin_appearance = built[index]
	if(!spin_appearance)
		spin_appearance = built[INHAND_FRONT] || built[INHAND_BEHIND]
	if(!spin_appearance)
		return

	I.inhand_spinning = TRUE
	update_inv_hands()

	var/list/grip = I.grip_offset(dir, mirrored)
	spin_appearance.layer = layer + (index == INHAND_FRONT ? 0.1 : -0.1)

	var/atom/movable/flick_visual/spin = flick_overlay_view(spin_appearance, speed + 2)
	if(spin)
		spin.vis_flags |= VIS_INHERIT_PLANE
		spin.dir = dir
		spin.SpinAnimationAround(grip[1], grip[2], speed, 1)
		I.spin_visual = spin

	addtimer(CALLBACK(I, TYPE_PROC_REF(/obj/item, end_spin)), speed)

/obj/item/proc/end_spin()
	if(!inhand_spinning)
		return
	inhand_spinning = FALSE
	qdel(spin_visual)
	spin_visual = null

	var/mob/living/carbon/holder = loc
	if(istype(holder))
		holder.update_inv_hands()

/mob/living/carbon/update_warning(datum/intent/I)
	remove_overlay(HALO_LAYER) //yoink
	if(I)
		if(client?.charging)
			var/mutable_appearance/warn_overlay = mutable_appearance('icons/effects/effects.dmi', I.warnie, -HALO_LAYER)
			warn_overlay.pixel_y = 16
//			if(I.warnoffset)
//				warn_overlay.pixel_y = I.warnoffset
//			else
//				switch(aimheight)
//					if(2)
//						warn_overlay.pixel_y = 16
//					if(1)
//						warn_overlay.pixel_y = 0
//					if(0)
//						warn_overlay.pixel_y = -8
			overlays_standing[HALO_LAYER] = warn_overlay

	apply_overlay(HALO_LAYER)

/mob/living/carbon/update_damage_overlays()
	remove_overlay(DAMAGE_LAYER)

	var/mutable_appearance/damage_overlay = mutable_appearance('icons/mob/dam_mob.dmi', "blank", -DAMAGE_LAYER)
	overlays_standing[DAMAGE_LAYER] = damage_overlay

	for(var/obj/item/bodypart/BP as anything in bodyparts)
		if(!BP.dmg_overlay_type)
			continue
		if(BP.brutestate)
			damage_overlay.add_overlay("[BP.dmg_overlay_type]_[BP.body_zone]_[BP.brutestate]0")
		if(BP.burnstate)
			damage_overlay.add_overlay("[BP.dmg_overlay_type]_[BP.body_zone]_0[BP.burnstate]")

	apply_overlay(DAMAGE_LAYER)


/mob/living/carbon/update_inv_wear_mask()
	remove_overlay(MASK_LAYER)

	if(!get_bodypart(BODY_ZONE_HEAD)) //Decapitated
		return

	if(client && hud_used && hud_used.inv_slots[SLOT_WEAR_MASK])
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_WEAR_MASK]
		inv.update_icon()

	if(wear_mask)
		if(!(SLOT_WEAR_MASK in check_obscured_slots()))
			overlays_standing[MASK_LAYER] = wear_mask.build_worn_icon(default_layer = MASK_LAYER, default_icon_file = 'icons/mob/clothing/mask.dmi')
		update_hud_wear_mask(wear_mask)

	apply_overlay(MASK_LAYER)

/mob/living/carbon/update_inv_neck()
	remove_overlay(NECK_LAYER)

	if(client && hud_used && hud_used.inv_slots[SLOT_NECK])
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_NECK]
		inv.update_icon()

	if(wear_neck)
		if(!(SLOT_NECK in check_obscured_slots()))
			overlays_standing[NECK_LAYER] = wear_neck.build_worn_icon(default_layer = NECK_LAYER, default_icon_file = 'icons/roguetown/clothing/neck.dmi')
		update_hud_neck(wear_neck)

	apply_overlay(NECK_LAYER)

/mob/living/carbon/update_inv_back()
	remove_overlay(BACK_LAYER)

	if(client && hud_used && hud_used.inv_slots[SLOT_BACK])
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_BACK]
		inv.update_icon()

	if(back)
		overlays_standing[BACK_LAYER] = back.build_worn_icon(default_layer = BACK_LAYER, default_icon_file = 'icons/mob/clothing/back.dmi')
		update_hud_back(back)

	apply_overlay(BACK_LAYER)

/mob/living/carbon/update_inv_head(hide_nonstandard = FALSE)
	remove_overlay(HEAD_LAYER)

	if(!get_bodypart(BODY_ZONE_HEAD)) //Decapitated
		return

	if(client && hud_used && hud_used.inv_slots[SLOT_HEAD])
		var/atom/movable/screen/inventory/inv = hud_used.inv_slots[SLOT_HEAD]
		inv.update_icon()

	if(head)
		if(hide_nonstandard && (head.worn_x_dimension != 32 || head.worn_y_dimension != 32))
			update_hud_head(head)
			return
		overlays_standing[HEAD_LAYER] = head.build_worn_icon(default_layer = HEAD_LAYER, default_icon_file = 'icons/roguetown/clothing/onmob/head.dmi')
		update_hud_head(head)

	apply_overlay(HEAD_LAYER)


/mob/living/carbon/update_inv_handcuffed()
	remove_overlay(HANDCUFF_LAYER)
	if(handcuffed)
		var/mutable_appearance/inhand_overlay = mutable_appearance('icons/roguetown/mob/bodies/cuffed.dmi', "[handcuffed.icon_state]up", -HANDCUFF_LAYER)
		if(ishuman(src))
			var/mob/living/carbon/human/H = src
			if(H.dna && H.dna.species.sexes)
				H.apply_offset(inhand_overlay, OFFSET_HANDS, OFFSET_HANDS_F)

		overlays_standing[HANDCUFF_LAYER] = inhand_overlay
		apply_overlay(HANDCUFF_LAYER)


//mob HUD updates for items in our inventory

/mob/living/carbon/proc/update_hud_hand_slot(held_index)
	if(!held_index || !hud_used || !hud_used.hand_slots)
		return
	var/atom/movable/screen/inventory/hand/H = hud_used.hand_slots["[held_index]"]
	if(H)
		H.update_hand_vis()

//update whether handcuffs appears on our hud.
/mob/living/carbon/proc/update_hud_handcuffed()
	if(hud_used)
		for(var/hand in hud_used.hand_slots)
			var/atom/movable/screen/inventory/hand/H = hud_used.hand_slots[hand]
			if(H)
				H.update_hand_vis()

//update whether our head item appears on our hud.
/mob/living/carbon/proc/update_hud_head(obj/item/I)
	return

//update whether our mask item appears on our hud.
/mob/living/carbon/proc/update_hud_wear_mask(obj/item/I)
	return

//update whether our neck item appears on our hud.
/mob/living/carbon/proc/update_hud_neck(obj/item/I)
	return

//update whether our back item appears on our hud.
/mob/living/carbon/proc/update_hud_back(obj/item/I)
	return

//update whether our back item appears on our hud.
/mob/living/carbon/proc/update_hud_backl(obj/item/I)
	return

//update whether our back item appears on our hud.
/mob/living/carbon/proc/update_hud_backr(obj/item/I)
	return

//update whether our back item appears on our hud.
/mob/living/carbon/proc/update_hud_beltl(obj/item/I)
	return

//update whether our back item appears on our hud.
/mob/living/carbon/proc/update_hud_beltr(obj/item/I)
	return

//update whether our back item appears on our hud.
/mob/living/carbon/proc/update_hud_mouth(obj/item/I)
	return

//update whether our back item appears on our hud.
/mob/living/carbon/proc/update_hud_cloak(obj/item/I)
	return

//update whether our back item appears on our hud.
/mob/living/carbon/proc/update_hud_shirt(obj/item/I)
	return

//update whether our back item appears on our hud.
/mob/living/carbon/proc/update_hud_armor(obj/item/I)
	return

//update whether our back item appears on our hud.
/mob/living/carbon/proc/update_hud_pants(obj/item/I)
	return

//Overlays for the worn overlay so you can overlay while you overlay
//eg: ammo counters, primed grenade flashing, etc.
//"icon_file" is used automatically for inhands etc. to make sure it gets the right inhand file
/obj/item/proc/worn_overlays(isinhands = FALSE, icon_file)
	. = list()


/mob/living/carbon/update_body()
	update_body_parts()

/mob/living/carbon/proc/update_body_parts()
	var/oldkey = icon_render_key
	icon_render_key = generate_icon_render_key()
	if(oldkey == icon_render_key)
		return

	remove_overlay(BODYPARTS_LAYER)

	if(limb_icon_cache[icon_render_key])
		load_limb_from_cache()
		return

	var/list/new_limbs = list()
	for(var/obj/item/bodypart/BP as anything in bodyparts)
		BP.update_limb()
		new_limbs += BP.get_limb_icon()

	if(length(new_limbs))
		overlays_standing[BODYPARTS_LAYER] = new_limbs
		limb_icon_cache[icon_render_key] = new_limbs

	apply_overlay(BODYPARTS_LAYER)
	update_damage_overlays()



/////////////////////
// Limb Icon Cache //
/////////////////////
/*
	Called from update_body_parts() these procs handle the limb icon cache.
	the limb icon cache adds an icon_render_key to a human mob, it represents:
	- skin_tone (if applicable)
	- gender
	- limbs (stores as the limb name and whether it is removed/fine, organic/robotic)
	These procs only store limbs as to increase the number of matching icon_render_keys
	This cache exists because drawing 6/7 icons for humans constantly is quite a waste
	See RemieRichards on irc.rizon.net #coderbus
*/

//produces a key based on the mob's limbs

/mob/living/carbon/proc/generate_icon_render_key()
	. = list()
	for(var/obj/item/bodypart/BP as anything in bodyparts)
		. += BP.body_zone
		switch(BP.use_digitigrade)
			if(FULL_DIGITIGRADE)
				. += "digitigrade_full"
			if(SQUISHED_DIGITIGRADE)
				. += "digitigrade_squashed"
		. += (BP.status == BODYPART_ORGANIC) ? "organic" : "robotic"

	if(HAS_TRAIT(src, TRAIT_HUSK))
		. += "husk"
	return jointext(., "-")


//change the mob's icon to the one matching its key
/mob/living/carbon/proc/load_limb_from_cache()
	if(limb_icon_cache[icon_render_key])
		remove_overlay(BODYPARTS_LAYER)
		overlays_standing[BODYPARTS_LAYER] = limb_icon_cache[icon_render_key]
		apply_overlay(BODYPARTS_LAYER)
	update_damage_overlays()
