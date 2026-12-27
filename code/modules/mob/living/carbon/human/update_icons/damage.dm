//! Module for rendering damage overlays like bloody and such.

/mob/living/carbon/human/update_damage_overlays()
	START_PROCESSING(SSdamoverlays,src)

/mob/living/carbon/human/proc/update_damage_overlays_real()
	if(dna.species)
		if(dna.species.update_damage_overlays(src))
			return
	remove_overlay(DAMAGE_LAYER)
	remove_overlay(LEG_DAMAGE_LAYER)
	remove_overlay(ARM_DAMAGE_LAYER)

	var/limb_icon = dna.species.dam_icon
	var/hidechest = FALSE
	var/list/limb_overlaysa = list()
	var/list/limb_overlaysb = list()
	var/list/limb_overlaysc = list()

	if(!is_bulky_body())
		limb_icon = dna.species.dam_icon_f

		if(gender == MALE)
			hidechest = TRUE

		var/obj/item/bodypart/CH = get_bodypart(BODY_ZONE_CHEST)
		if(CH && !hidechest)
			if(wear_armor)
				var/obj/item/I = wear_armor
				if(I.flags_inv & HIDEBOOB)
					hidechest = TRUE
			if(wear_shirt)
				var/obj/item/I = wear_shirt
				if(I.flags_inv & HIDEBOOB)
					hidechest = TRUE
			if(cloak)
				var/obj/item/I = cloak
				if(I.flags_inv & HIDEBOOB)
					hidechest = TRUE

	for(var/obj/item/bodypart/BP as anything in bodyparts)
		var/list/damage_overlays = list()
		var/list/legdam_overlays = list()
		var/list/armdam_overlays = list()
		if(BP.body_zone == BODY_ZONE_HEAD)
			rebuild_obscured_flags()
		var/bleed_checker = FALSE
		var/list/wound_overlays
		if(!BP.skeletonized)
			if(BP.brutestate)
				var/mutable_appearance/damage_overlay = mutable_appearance(limb_icon, "[BP.body_zone]_[BP.brutestate]0", -DAMAGE_LAYER)
				damage_overlay.color = dna.species.blood_color
				damage_overlays += damage_overlay
				var/mutable_appearance/legdam_overlay = mutable_appearance(limb_icon, "legdam_[BP.body_zone]_[BP.brutestate]0", -LEG_DAMAGE_LAYER)
				legdam_overlay.color = dna.species.blood_color
				legdam_overlays += legdam_overlay
				var/mutable_appearance/armdam_overlay = mutable_appearance(limb_icon, "armdam_[BP.body_zone]_[BP.brutestate]0", -ARM_DAMAGE_LAYER)
				armdam_overlay.color = dna.species.blood_color
				armdam_overlays += armdam_overlay
			if(BP.burnstate)
				var/mutable_appearance/damage_overlay = mutable_appearance(limb_icon, "[BP.body_zone]_0[BP.burnstate]", -DAMAGE_LAYER)
				damage_overlays += damage_overlay
				var/mutable_appearance/legdam_overlay = mutable_appearance(limb_icon, "legdam_[BP.body_zone]_0[BP.burnstate]", -LEG_DAMAGE_LAYER)
				legdam_overlays += legdam_overlay
				var/mutable_appearance/armdam_overlay = mutable_appearance(limb_icon, "armdam_[BP.body_zone]_0[BP.burnstate]", -ARM_DAMAGE_LAYER)
				armdam_overlays += armdam_overlay
			if(BP.get_bleed_rate())
				bleed_checker = TRUE
				if(BP.bandage)
					var/mutable_appearance/damage_overlay = mutable_appearance(limb_icon, "[BP.body_zone]_b", -DAMAGE_LAYER)
					damage_overlay.color = BP.bandage.color
					damage_overlays += damage_overlay
					var/mutable_appearance/legdam_overlay = mutable_appearance(limb_icon, "legdam_[BP.body_zone]_b", -LEG_DAMAGE_LAYER)
					legdam_overlay.color = BP.bandage.color
					legdam_overlays += legdam_overlay
					var/mutable_appearance/armdam_overlay = mutable_appearance(limb_icon, "armdam_[BP.body_zone]_b", -ARM_DAMAGE_LAYER)
					armdam_overlay.color = BP.bandage.color
					armdam_overlays += armdam_overlay
			wound_overlays = list()
			for(var/datum/wound/wound as anything in BP.wounds)
				if(!wound.mob_overlay)
					continue
				wound_overlays |= wound.mob_overlay
			for(var/wound_overlay in wound_overlays)
				var/mutable_appearance/damage_overlay = mutable_appearance(limb_icon, "[BP.body_zone]_[wound_overlay]", -DAMAGE_LAYER)
				damage_overlays += damage_overlay
				var/mutable_appearance/legdam_overlay = mutable_appearance(limb_icon, "legdam_[BP.body_zone]_[wound_overlay]", -LEG_DAMAGE_LAYER)
				legdam_overlays += legdam_overlay
				var/mutable_appearance/armdam_overlay = mutable_appearance(limb_icon, "armdam_[BP.body_zone]_[wound_overlay]", -ARM_DAMAGE_LAYER)
				armdam_overlays += armdam_overlay
		if(!bleed_checker && BP.bandage)
			var/mutable_appearance/damage_overlay = mutable_appearance(limb_icon, "[BP.body_zone]_b", -DAMAGE_LAYER)
			damage_overlay.color = BP.bandage.color
			damage_overlays += damage_overlay
			var/mutable_appearance/legdam_overlay = mutable_appearance(limb_icon, "legdam_[BP.body_zone]_b", -LEG_DAMAGE_LAYER)
			legdam_overlay.color = BP.bandage.color
			legdam_overlays += legdam_overlay
			var/mutable_appearance/armdam_overlay = mutable_appearance(limb_icon, "armdam_[BP.body_zone]_b", -ARM_DAMAGE_LAYER)
			armdam_overlay.color = BP.bandage.color
			armdam_overlays += armdam_overlay
		if(BP.aux_zone && !((BP.body_zone == BODY_ZONE_CHEST) && hidechest))
			if(!BP.skeletonized)
				if(BP.brutestate)
					var/mutable_appearance/damage_overlay = mutable_appearance(limb_icon, "[BP.aux_zone]_[BP.brutestate]0", -DAMAGE_LAYER)
					damage_overlays += damage_overlay
					var/mutable_appearance/legdam_overlay = mutable_appearance(limb_icon, "legdam_[BP.aux_zone]_[BP.brutestate]0", -LEG_DAMAGE_LAYER)
					legdam_overlays += legdam_overlay
					var/mutable_appearance/armdam_overlay = mutable_appearance(limb_icon, "armdam_[BP.aux_zone]_[BP.brutestate]0", -ARM_DAMAGE_LAYER)
					armdam_overlays += armdam_overlay
				if(BP.burnstate)
					var/mutable_appearance/damage_overlay = mutable_appearance(limb_icon, "[BP.aux_zone]_0[BP.burnstate]", -DAMAGE_LAYER)
					damage_overlays += damage_overlay
					var/mutable_appearance/legdam_overlay = mutable_appearance(limb_icon, "legdam_[BP.aux_zone]_0[BP.burnstate]", -LEG_DAMAGE_LAYER)
					legdam_overlays += legdam_overlay
					var/mutable_appearance/armdam_overlay = mutable_appearance(limb_icon, "armdam_[BP.aux_zone]_0[BP.burnstate]", -ARM_DAMAGE_LAYER)
					armdam_overlays += armdam_overlay
				if(bleed_checker)
					if(BP.bandage)
						var/mutable_appearance/damage_overlay = mutable_appearance(limb_icon, "[BP.aux_zone]_b", -DAMAGE_LAYER)
						damage_overlay.color = BP.bandage.color
						damage_overlays += damage_overlay
						var/mutable_appearance/legdam_overlay = mutable_appearance(limb_icon, "legdam_[BP.aux_zone]_b", -LEG_DAMAGE_LAYER)
						legdam_overlay.color = BP.bandage.color
						legdam_overlays += legdam_overlay
						var/mutable_appearance/armdam_overlay = mutable_appearance(limb_icon, "armdam_[BP.aux_zone]_b", -ARM_DAMAGE_LAYER)
						armdam_overlay.color = BP.bandage.color
						armdam_overlays += armdam_overlay
				//We got the wound overlays before, it's all good
				for(var/wound_overlay in wound_overlays)
					var/mutable_appearance/damage_overlay = mutable_appearance(limb_icon, "[BP.aux_zone]_[wound_overlay]", -DAMAGE_LAYER)
					damage_overlays += damage_overlay
					var/mutable_appearance/legdam_overlay = mutable_appearance(limb_icon, "legdam_[BP.aux_zone]_[wound_overlay]", -LEG_DAMAGE_LAYER)
					legdam_overlays += legdam_overlay
					var/mutable_appearance/armdam_overlay = mutable_appearance(limb_icon, "armdam_[BP.aux_zone]_[wound_overlay]", -ARM_DAMAGE_LAYER)
					armdam_overlays += armdam_overlay
			if(!bleed_checker && BP.bandage)
				var/mutable_appearance/damage_overlay = mutable_appearance(limb_icon, "[BP.aux_zone]_b", -DAMAGE_LAYER)
				damage_overlay.color = BP.bandage.color
				damage_overlays += damage_overlay
				var/mutable_appearance/legdam_overlay = mutable_appearance(limb_icon, "legdam_[BP.aux_zone]_b", -LEG_DAMAGE_LAYER)
				legdam_overlay.color = BP.bandage.color
				legdam_overlays += legdam_overlay
				var/mutable_appearance/armdam_overlay = mutable_appearance(limb_icon, "armdam_[BP.aux_zone]_b", -ARM_DAMAGE_LAYER)
				armdam_overlay.color = BP.bandage.color
				armdam_overlays += armdam_overlay

		if(BP.body_zone == BODY_ZONE_CHEST)
			var/datum/wound/gutwound = BP.has_wound(/datum/wound/slash/disembowel)
			if(gutwound && !gutwound.is_sewn())
				armdam_overlays += mutable_appearance('icons/effects/blood.dmi', "guts", -ARM_DAMAGE_LAYER)

		var/used_offset = BP.offset
		if(!is_bulky_offset())
			used_offset = BP.offset_f

		for(var/mutable_appearance/M in damage_overlays)
			if(!icon_exists(M.icon, M.icon_state))
				continue
			apply_offset(M, used_offset)
			limb_overlaysa += M
		for(var/mutable_appearance/M in legdam_overlays)
			if(!icon_exists(M.icon, M.icon_state))
				continue
			apply_offset(M, used_offset)
			limb_overlaysb += M
		for(var/mutable_appearance/M in armdam_overlays)
			if(!icon_exists(M.icon, M.icon_state))
				continue
			apply_offset(M, used_offset)
			limb_overlaysc += M

	overlays_standing[DAMAGE_LAYER] = limb_overlaysa
	overlays_standing[LEG_DAMAGE_LAYER] = limb_overlaysb
	overlays_standing[ARM_DAMAGE_LAYER] = limb_overlaysc

	apply_overlay(DAMAGE_LAYER)
	apply_overlay(LEG_DAMAGE_LAYER)
	apply_overlay(ARM_DAMAGE_LAYER)
