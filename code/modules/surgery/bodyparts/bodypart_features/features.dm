/datum/bodypart_feature/hair
	var/hair_color = "#FFFFFF"
	var/natural_gradient = /datum/hair_gradient/none
	var/natural_color = "#FFFFFF"
	var/hair_dye_gradient = /datum/hair_gradient/none
	var/hair_dye_color = "#FFFFFF"
	var/list/colormasks
	/// Pixels cut out of the base hairstyle, as direction -> 256 character mask.
	var/list/erasemasks
	/// Incremented by the customizer entry whenever custom masks change.
	var/custom_mask_version = 0
	/// Cached composed custom hair overlay for the current `colormasks` list.
	var/icon/custom_overlay_icon
	/// Cached content fingerprint of `colormasks`, see get_custom_mask_hash().
	var/custom_mask_hash
	/// Version of custom masks the cached derivatives were built from.
	var/custom_overlay_key = -1
	/// Fallback reference check in case future code mutates masks without bumping a version.
	var/list/custom_overlay_ref
	/// Same reference check for `erasemasks`.
	var/list/custom_erase_ref
	/// Cached content fingerprint of `erasemasks`, see getEraseMaskHash().
	var/erase_mask_hash
	/// Base hair icons with the erased pixels already cut out, keyed by source.
	var/list/erased_icon_cache

/datum/bodypart_feature/hair/copy_feature()
	var/datum/bodypart_feature/hair/copy = ..()
	copy.hair_color = hair_color
	copy.natural_gradient = natural_gradient
	copy.natural_color = natural_color
	copy.hair_dye_gradient = hair_dye_gradient
	copy.hair_dye_color = hair_dye_color
	copy.colormasks = colormasks?.Copy()
	copy.erasemasks = erasemasks?.Copy()
	return copy

/datum/bodypart_feature/hair/bodypart_icon(mutable_appearance/standing)
	if(!getEraseMaskHash())
		return
	var/cache_key = "base|[accessory_type]|[accessory_colors]|[standing.icon_state]|[standing.pixel_x]|[standing.pixel_y]"
	var/icon/erased_icon = getErasedIcon(standing.icon, standing.icon_state, standing.pixel_x, standing.pixel_y, cache_key)
	if(!erased_icon)
		return
	standing.icon = erased_icon
	standing.icon_state = null

/datum/bodypart_feature/hair/bodypart_overlays(mutable_appearance/standing)
	add_gradient_overlay(standing, natural_gradient, natural_color)
	add_gradient_overlay(standing, hair_dye_gradient, hair_dye_color)

/// Check for obscure flags.
/datum/bodypart_feature/hair/proc/custom_pixels_covered(obj/item/bodypart/bodypart)
	var/mob/living/carbon/human/human = bodypart?.owner
	if(!istype(human))
		return FALSE
	if(human.head && occludes_hair(human.head))
		return TRUE
	if(human.wear_mask && occludes_hair(human.wear_mask))
		return TRUE
	return FALSE

/datum/bodypart_feature/hair/proc/occludes_hair(obj/item/clothing/worn)
	if(worn.body_parts_covered_dynamic & (HEAD|FACE))
		return TRUE
	if(worn.flags_inv & HAIR_OCCLUDING_FLAGS)
		return TRUE
	return FALSE

/datum/bodypart_feature/hair/proc/get_custom_hair_pixel_layer(obj/item/bodypart/bodypart)
	if(custom_pixels_covered(bodypart))
		return CUSTOM_HAIR_COVERED_LAYER
	var/mob/living/carbon/human/human = bodypart?.owner
	if(!istype(human))
		return CUSTOM_HAIR_LAYER
	var/obj/item/organ/snout/snout = human.getorganslot(ORGAN_SLOT_SNOUT)
	var/datum/sprite_accessory/snout/accessory = snout?.accessory_type ? SPRITE_ACCESSORY(snout.accessory_type) : null
	if(accessory?.draws_over_hair)
		return CUSTOM_HAIR_ABOVE_SNOUT_LAYER
	return CUSTOM_HAIR_LAYER

/datum/bodypart_feature/hair/extra_bodypart_overlays(obj/item/bodypart/bodypart)
	var/icon/custom_icon = get_custom_overlay_icon()
	if(!custom_icon)
		return
	return list(mutable_appearance(custom_icon, layer = -get_custom_hair_pixel_layer(bodypart)))

/// Derives cache from bodyparts_covered.
/datum/bodypart_feature/hair/get_cache_key(obj/item/bodypart/bodypart)
	. = "[accessory_type]-[accessory_colors]-[natural_gradient]-[natural_color]-[hair_dye_gradient]-[hair_dye_color]"
	var/mask_hash = get_custom_mask_hash()
	var/erase_hash = getEraseMaskHash()
	if(!mask_hash && !erase_hash)
		return .
	return "[.]-[mask_hash]-[erase_hash]-[get_custom_hair_pixel_layer(bodypart)]"

/// Drops the cached mask derivatives when they no longer describe the current mask data.
/datum/bodypart_feature/hair/proc/validate_custom_cache()
	if(custom_overlay_key == custom_mask_version && custom_overlay_ref == colormasks && custom_erase_ref == erasemasks)
		return
	custom_overlay_icon = null
	custom_mask_hash = null
	erase_mask_hash = null
	erased_icon_cache = null
	custom_overlay_key = custom_mask_version
	custom_overlay_ref = colormasks
	custom_erase_ref = erasemasks

/// Fingerprint of the painted pixels. The limb icon cache this feeds is shared by every mob on the
/// server, so the key has to describe the actual mask content: an edit counter collides between any
/// two characters that painted the same number of times on the same style and colour.
/datum/bodypart_feature/hair/proc/get_custom_mask_hash()
	if(!length(colormasks))
		return null
	validate_custom_cache()
	if(!custom_mask_hash)
		custom_mask_hash = md5(json_encode(colormasks))
	return custom_mask_hash

/datum/bodypart_feature/hair/proc/getEraseMaskHash()
	if(!length(erasemasks))
		return null
	validate_custom_cache()
	if(!erase_mask_hash)
		erase_mask_hash = md5(json_encode(erasemasks))
	return erase_mask_hash

/datum/bodypart_feature/hair/proc/getErasedIcon(icon/source_icon, source_state, shift_x, shift_y, cache_key)
	if(!source_icon || !length(erasemasks))
		return source_icon
	validate_custom_cache()
	if(!erased_icon_cache)
		erased_icon_cache = list()
	var/icon/erased_icon = erased_icon_cache[cache_key]
	if(!erased_icon)
		erased_icon = hairmaskEraseIcon(source_icon, source_state, erasemasks, shift_x, shift_y)
		erased_icon_cache[cache_key] = erased_icon
	return erased_icon

/datum/bodypart_feature/hair/proc/get_custom_overlay_icon()
	if(!length(colormasks))
		return null
	validate_custom_cache()
	if(custom_overlay_icon)
		return custom_overlay_icon
	var/list/custom_masks = hairmask_layers(colormasks)
	if(!custom_masks)
		return null
	var/static/icon/blank_overlay_icon
	if(!blank_overlay_icon)
		blank_overlay_icon = icon('icons/effects/effects.dmi', "nothing")
	if(!blank_overlay_icon)
		return null
	var/icon/custom_icon = icon(blank_overlay_icon)
	if(!custom_icon)
		return null
	for(var/preview_dir in GLOB.hair_preview_dirs)
		var/icon/partial = icon(blank_overlay_icon)
		if(!partial)
			continue
		for(var/color in custom_masks)
			var/mask = hairmask_get(custom_masks[color], preview_dir)
			if(mask)
				hairmask_drawbits(partial, mask, color)
		custom_icon.Insert(partial, dir = preview_dir)
	custom_overlay_icon = custom_icon
	return custom_icon

/datum/bodypart_feature/hair/proc/add_gradient_overlay(mutable_appearance/standing, gradient_type, gradient_color)
	if(gradient_type == /datum/hair_gradient/none || isnull(gradient_type))
		return
	var/datum/sprite_accessory/accessory = SPRITE_ACCESSORY(accessory_type)
	if(!accessory?.icon || !accessory.icon_state)
		return
	var/datum/hair_gradient/gradient = HAIR_GRADIENT(gradient_type)
	if(!gradient?.icon || !gradient.icon_state)
		return
	var/static/list/blended_gradient_cache = list()
	var/cache_key = "[gradient_type]|[accessory.icon]|[accessory.icon_state]"
	var/icon/blended_gradient = blended_gradient_cache[cache_key]
	if(!blended_gradient)
		var/icon/gradient_icon = icon(gradient.icon, gradient.icon_state)
		var/icon/hair_icon = icon(accessory.icon, accessory.icon_state)
		if(!gradient_icon || !hair_icon)
			return
		gradient_icon.Blend(hair_icon, ICON_ADD)
		blended_gradient = gradient_icon
		blended_gradient_cache[cache_key] = blended_gradient
		trim_cache(blended_gradient_cache, HAIR_GRADIENT_ICON_CACHE_LEN)
	if(getEraseMaskHash())
		var/erased_key = "gradient|[cache_key]|[standing.pixel_x]|[standing.pixel_y]"
		blended_gradient = getErasedIcon(blended_gradient, gradient.icon_state, standing.pixel_x, standing.pixel_y, erased_key) || blended_gradient
	var/mutable_appearance/gradient_appear = mutable_appearance(blended_gradient)
	gradient_appear.color = sanitize_hexcolor(gradient_color, 6, TRUE, "#FFFFFF")
	standing.overlays += gradient_appear

/datum/bodypart_feature/hair/head
	name = "Hair"
	feature_slot = BODYPART_FEATURE_HAIR
	body_zone = BODY_ZONE_HEAD

/datum/bodypart_feature/hair/facial
	name = "Facial Hair"
	feature_slot = BODYPART_FEATURE_FACIAL_HAIR
	body_zone = BODY_ZONE_HEAD

/datum/bodypart_feature/face_detail
	name = "Face Detail"
	feature_slot = BODYPART_FEATURE_FACE_DETAIL
	body_zone = BODY_ZONE_HEAD

/datum/bodypart_feature/accessory
	name = "Accessory"
	feature_slot = BODYPART_FEATURE_ACCESSORY
	body_zone = BODY_ZONE_HEAD

/datum/bodypart_feature/crest
	name = "Crest"
	feature_slot = BODYPART_FEATURE_CREST
	body_zone = BODY_ZONE_HEAD

/datum/bodypart_feature/underwear
	name = "Underwear"
	feature_slot = BODYPART_FEATURE_UNDERWEAR
	body_zone = BODY_ZONE_CHEST
	var/obj/item/undies/underwear_item

/datum/bodypart_feature/underwear/set_accessory_type(new_accessory_type, colors, mob/living/carbon/owner)
	accessory_type = new_accessory_type
	var/datum/sprite_accessory/underwear/accessory = SPRITE_ACCESSORY(accessory_type)
	if(!isnull(colors))
		accessory_colors = colors
	else
		accessory_colors = accessory.get_default_colors(color_key_source_list_from_carbon(owner))
	accessory_colors = accessory.validate_color_keys_for_owner(owner, colors)
	underwear_item = new accessory.underwear_type(owner)
	if(owner.underwear)
		qdel(owner.underwear)
	owner.underwear = underwear_item
	underwear_item.undies_feature = src
	underwear_item.color = accessory_colors

/datum/bodypart_feature/legwear
	name = "Legwear"
	feature_slot = BODYPART_FEATURE_LEGWEAR
	body_zone = BODY_ZONE_CHEST
	var/obj/item/legwears/legwear_item

/datum/bodypart_feature/legwear/set_accessory_type(new_accessory_type, colors, mob/living/carbon/owner)
	accessory_type = new_accessory_type
	var/datum/sprite_accessory/legwear/accessory = SPRITE_ACCESSORY(accessory_type)
	if(!isnull(colors))
		accessory_colors = colors
	else
		accessory_colors = accessory.get_default_colors(color_key_source_list_from_carbon(owner))
	accessory_colors = accessory.validate_color_keys_for_owner(owner, colors)
	legwear_item = new accessory.legwear_type(owner)
	if(owner.legwear_socks)
		qdel(owner.legwear_socks)
	owner.legwear_socks = legwear_item
	legwear_item.legwears_feature = src
	legwear_item.color = accessory_colors

/datum/bodypart_feature/pubes
	name = "Pubic Hair"
	feature_slot = BODYPART_FEATURE_PUBES
	body_zone = BODY_ZONE_CHEST

/datum/bodypart_feature/pits
	name = "Armpit Hair"
	feature_slot = BODYPART_FEATURE_PITS
	body_zone = BODY_ZONE_CHEST
