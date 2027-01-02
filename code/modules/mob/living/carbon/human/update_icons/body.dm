//! Module for rendering the base naked body of a human.

/// Core function for rendering the body, based on all of our bodyparts layering together.
/mob/living/carbon/human/update_body_parts(force_redraw = FALSE)
	// TODO: These should use a cancellable signal
	var/datum/component/ooze_color_shift/color_shift = GetComponent(/datum/component/ooze_color_shift)
	if(color_shift?.shifting)
		color_shift.update_shift_colors()
		var/datum/component/amorphous_landing/landing = GetComponent(/datum/component/amorphous_landing)
		if(landing?.is_landing)
			return

	// We cache our appearance to reduce churn, building our own key based on everything we might have to rerender.
	// force_redraw allows us to skip this in cases where we have to redraw due to external circumstances.
	var/oldkey = icon_render_key
	icon_render_key = generate_icon_render_key()
	if(oldkey == icon_render_key && !force_redraw)
		return

	// TODO: Again, signal
	if(color_shift?.shifting)
		color_shift.clear_visuals()
		force_redraw = TRUE

	// Let's get started, merk the old overlay.
	remove_overlay(BODYPARTS_LAYER)

	// This causes the limb to update internal state in preparation for render, but does not render anything yet.
	for(var/obj/item/bodypart/BP as anything in bodyparts)
		BP.update_limb()

	// We may have cached this render_key's state before, so we can reload from that saved state.
	if(!force_redraw)
		if(limb_icon_cache[icon_render_key])
			load_limb_from_cache()
			return

	// Otherwise, we have to redraw.
	var/list/new_limbs = list()

	// This is the actual redraw loop, getting each limb icon and stuffing it into a list.
	for(var/obj/item/bodypart/BP as anything in bodyparts)
		if(BP.name == BODY_ZONE_CHEST)
			var/hideaux = FALSE // used to tell if we should hide boobs, basically
			if(wear_armor)
				var/obj/item/I = wear_armor
				if(I.flags_inv & HIDEBOOB)
					hideaux = TRUE
			if(wear_shirt)
				var/obj/item/I = wear_shirt
				if(I.flags_inv & HIDEBOOB)
					hideaux = TRUE
			if(cloak)
				var/obj/item/I = cloak
				if(I.flags_inv & HIDEBOOB)
					hideaux = TRUE
			new_limbs += BP.get_limb_icon(hideaux = hideaux)
		else
			new_limbs += BP.get_limb_icon()

	// TODO: This should either be a species helper, or part of limb icon code with special ooze limbs.
	if(isooze(src))
		for(var/image/limb_alpha in new_limbs)
			limb_alpha.alpha = 180

	// We use our new appearance list as our new BODYPARTS_LAYER.
	if(length(new_limbs))
		overlays_standing[BODYPARTS_LAYER] = new_limbs
		if(!color_shift?.shifting)
			limb_icon_cache[icon_render_key] = new_limbs

	apply_overlay(BODYPARTS_LAYER)
	update_damage_overlays()

// Produces a render caching key based on the human's limb state
/mob/living/carbon/human/generate_icon_render_key()
	. = list(dna.species.limbs_id)

	if(dna.species.use_skintones)
		. += "coloured"
		. += skin_tone
	else if(dna.species.fixed_mut_color)
		. += "coloured"
		. += dna.species.fixed_mut_color
	else if(dna.features["mcolor"])
		. += "coloured"
		. += dna.features["mcolor"]
	else
		. += "not_coloured"

	. += gender
	. += get_body_build()

	// TODO: This should be something the bodypart itself provides.
	for(var/obj/item/bodypart/BP as anything in bodyparts)
		. += BP.body_zone
		. += (BP.status == BODYPART_ORGANIC) ? "organic" : "robotic"
		switch(BP.use_digitigrade)
			if(FULL_DIGITIGRADE)
				. += "digitigrade_full"
			if(SQUISHED_DIGITIGRADE)
				. += "digitigrade_squashed"
		if(BP.rotted)
			. += "rotted"
		if(BP.skeletonized)
			. += "skeletonized"
		for(var/datum/bodypart_feature/feature as anything in BP.bodypart_features)
			. += feature.get_cache_key(BP)
		for(var/marking_name in BP.markings)
			. += "mark[marking_name]-[BP.markings[marking_name]]"
		for(var/marking_name in BP.aux_markings)
			. += "auxmark[marking_name]-[BP.aux_markings[marking_name]]"

	// TODO: Roll this into the above bodypart key.
	for(var/obj/item/organ/organ as anything in visible_organs)
		. += organ.get_cache_key()

	. += "[obscured_flags]"

	if(HAS_TRAIT(src, TRAIT_HUSK))
		. += "husk"

	return jointext(., "-")

/// Helper proc.
/// Subrendering calls:
/// - species.handle_body
/// - update_body_parts(redraw)
/mob/living/carbon/human/update_body(redraw = FALSE)
	dna.species.handle_body(src)
	..()

/mob/living/carbon/human/proc/update_zone_select_gender()
	if(hud_used?.zone_select)
		hud_used.zone_select.update_icon()

/mob/living/carbon/human/load_limb_from_cache()
	..()
	rebuild_obscured_flags()


/// The body build this character is rendering on (a BODY_BUILD_* value), or null if their species offers no
/// builds and is drawn on its own limbs_icon_m/limbs_icon_f. Falls back to the species' default build whenever
/// features["body_build"] is missing or names a build this species doesn't offer, so mobs that never went
/// through character creation — NPCs, spawned humans, old savefiles — render on their species' native shape.
/mob/living/carbon/proc/get_body_build()
	var/datum/species/S = dna?.species
	if(!S || !length(S.allowed_body_builds))
		return null
	var/build = dna.features?["body_build"]
	if(S.is_body_build_valid(build, gender))
		return build
	return S.get_default_body_build(gender)

/// Pixel nudge for a body marking on the given zone, from this character's build. Zero when the build lists no
/// entry for that zone, or when the character is on no build at all.
/mob/living/carbon/proc/get_marking_offset(zone)
	var/datum/body_build/build = GLOB.body_builds[get_body_build()]
	return build ? (build.marking_offsets?[zone] || 0) : 0

/// Whether worn clothing should use its bulky (masculine) cut rather than its slim (feminine) one. The build
/// decides it outright where a species offers builds — that's what separates the two silhouettes, and it's why
/// a slim male wears the feminine cut exactly as elves always have. Species without builds fall back to
/// use_f/use_m, which force one cut species-wide, and otherwise to plain gender.
/mob/living/carbon/proc/is_bulky_body()
	var/datum/body_build/build = GLOB.body_builds[get_body_build()]
	if(build)
		return build.bulky_cut
	if(!dna?.species)
		return (gender == MALE)
	if(dna.species.use_f)
		return FALSE
	if(dna.species.use_m)
		return TRUE
	return (gender == MALE)

/// Whether OFFSET_X (rather than OFFSET_X_F) should be used for pixel adjustments on worn clothing, held items,
/// and body accessories (hair, horns, etc). This is a different question from is_bulky_body(): the offset keys
/// track the body's own proportions, so they follow gender and never use_f/use_m — a male elf reads the
/// masculine keys despite wearing feminine-cut clothes. The bulky build is the one exception, since its female
/// body is pixel-identical to its male one and so shares the masculine keys.
/mob/living/carbon/proc/is_bulky_offset()
	var/datum/body_build/build = GLOB.body_builds[get_body_build()]
	if(build?.bulky_cut)
		return TRUE
	return (gender == MALE)

/// The offset table to read OFFSET_X/OFFSET_X_F pixel adjustments from. Offsets belong to the silhouette being
/// drawn rather than to the species, so a character on a build reads that build's shared table and lines up
/// with everyone else wearing the same body. Only species offering no builds fall back to their own
/// offset_features.
/// Shifts `appearance` by this character's pixel offset for one slot, reading the offset table once. Picks
/// between the masculine and feminine key to match the body being drawn (see is_bulky_offset); pass a single
/// key when the caller has already resolved which one applies. A no-op when the table has no entry for it.
/mob/living/carbon/human/proc/apply_offset(mutable_appearance/appearance, masc_key, fem_key)
	var/key = masc_key
	if(fem_key && !is_bulky_offset())
		key = fem_key
	var/list/offset = get_offset_features()[key]
	if(!offset)
		return
	appearance.pixel_x += offset[1]
	appearance.pixel_y += offset[2]

/mob/living/carbon/human/proc/get_offset_features()
	var/datum/body_build/build = GLOB.body_builds[get_body_build()]
	return build ? build.offset_features : dna.species.offset_features

/mob/living/carbon/proc/has_boobed_overlay()
	var/obj/item/organ/breasts/boobs = getorganslot(ORGAN_SLOT_BREASTS)
	if(!boobs)
		return FALSE
	if(boobs.breast_size == 0)
		return FALSE
	return TRUE
