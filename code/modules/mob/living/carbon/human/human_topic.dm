GLOBAL_VAR_INIT(year, time2text(world.realtime,"YYYY"))
GLOBAL_VAR_INIT(year_integer, text2num(year)) // = 2013???

/mob/living/carbon/human
	/// Viewer REF to the REFs of the items their latest examine of us linked.
	var/list/examine_linked_items

/mob/living/carbon/human/Topic(href, href_list)
	var/observer_privilege = isobserver(usr)

	if(href_list["task"] == "bloodpoolinfo")
		to_chat(usr, span_notice("Usable blood that yields Vitae and total blood is not the same thing. It takes some time for blood to become nourishing for us."))
		return

	if(href_list["task"] == "view_headshot")
		if(!ismob(usr))
			return
		var/mob/M = usr
		var/datum/examine_panel/mob_examine_panel = new(src, (href_list["overridevisible"] && M.mind?.do_i_know(mind)))
		mob_examine_panel.holder = src
		mob_examine_panel.viewing = usr
		mob_examine_panel.ui_interact(usr)
		return

	if(href_list["task"] == "gnoll_recall_secret")
		var/mob/living/secret_target = locate(href_list["secret_target"])
		gnoll_recall_tracked_secret(secret_target)
		return

	if(href_list["examine_item"])
		var/obj/item/item = locate(href_list["examine_item"])
		// Only what usr's latest examine linked and is still on them, so a forged or stale link can't look into bags or covered slots.
		var/list/linked = LAZYACCESS(examine_linked_items, REF(usr))
		var/on_body = istype(item) && (item.loc == src || (istype(item.loc, /obj/item/clothing/under) && item.loc.loc == src))
		if(on_body && (REF(item) in linked) && (observer_privilege || (src in view(usr))))
			usr.examinate(item)
		return

	if(href_list["inspect_limb"] && (observer_privilege || usr.canUseTopic(src, BE_CLOSE, NO_DEXTERITY)))
		var/list/msg = list()
		var/mob/user = usr
		var/checked_zone = check_zone(href_list["inspect_limb"])
		var/obj/item/bodypart/bodypart = get_bodypart(checked_zone)
		if(bodypart)
			var/list/bodypart_status = bodypart.inspect_limb(user)
			if(length(bodypart_status))
				msg += bodypart_status
			else
				msg += "<B>[capitalize(bodypart.name)]:</B>"
				msg += "[bodypart] is healthy."
		else
			msg += "<B>[capitalize(parse_zone(checked_zone))]:</B>"
			msg += "<span class='dead'>Limb is missing!</span>"
		to_chat(usr, "<span class='info'>[msg.Join("\n")]</span>")

	if(href_list["embedded_object"] && usr.canUseTopic(src, BE_CLOSE, NO_DEXTERITY))
		var/obj/item/bodypart/L = locate(href_list["embedded_limb"]) in bodyparts
		if(!L)
			return
		var/obj/item/I = locate(href_list["embedded_object"]) in L.embedded_objects
		if(!I) //no item, no limb, or item is not in limb or in the person anymore
			return
		var/time_taken = I.embedding.embedded_unsafe_removal_time*I.w_class
		if(usr == src)
			usr.visible_message("<span class='warning'>[usr] attempts to remove [I] from [usr.p_their()] [L.name].</span>","<span class='warning'>I attempt to remove [I] from my [L.name]...</span>")
		else
			usr.visible_message("<span class='warning'>[usr] attempts to remove [I] from [src]'s [L.name].</span>","<span class='warning'>I attempt to remove [I] from [src]'s [L.name]...</span>")
		if(do_after(usr, time_taken, needhand = TRUE, target = src))
			if(QDELETED(I) || QDELETED(L) || !L.remove_embedded_object(I))
				return
			var/hort = FALSE
			hort = L.receive_damage(I.embedding.embedded_unsafe_removal_pain_multiplier*I.w_class)//It hurts to rip it out, get surgery you dingus.
			usr.put_in_hands(I)
			if (hort)
				emote("pain", TRUE)
			playsound(loc, 'sound/foley/flesh_rem.ogg', 100, TRUE, -2)
			if(usr == src)
				usr.visible_message("<span class='notice'>[usr] rips [I] out of [usr.p_their()] [L.name]!</span>", "<span class='notice'>I successfully remove [I] from my [L.name].</span>")
			else
				usr.visible_message("<span class='notice'>[usr] rips [I] out of [src]'s [L.name]!</span>", "<span class='notice'>I successfully remove [I] from [src]'s [L.name].</span>")

	if(href_list["bandage"] && usr.canUseTopic(src, BE_CLOSE, NO_DEXTERITY))
		var/obj/item/bodypart/L = locate(href_list["bandaged_limb"]) in bodyparts
		if(!L)
			return

		if(!usr.Adjacent(src))
			to_chat(usr, span_warning("I need to be closer to remove that!"))
			return

		var/obj/item/I = L.bandage
		if(!I)
			return
		if(usr == src)
			usr.visible_message("<span class='warning'>[usr] starts unbandaging [usr.p_their()] [L.name].</span>","<span class='warning'>I start unbandaging [L.name]...</span>")
		else
			usr.visible_message("<span class='warning'>[usr] starts unbandaging [src]'s [L.name].</span>","<span class='warning'>I start unbandaging [src]'s [L.name]...</span>")

		var/used_time = 5 SECONDS
		var/medskill = 0

		if(ishuman(usr))
			var/mob/living/carbon/human/human_user = usr
			medskill = human_user.get_skill_level(/datum/skill/misc/medicine)
			used_time -= ((medskill * 10) + (human_user.STASPD / 2)) //With 20 SPD you can insta unbandage at max medicine.

		if(do_after(usr, used_time, needhand = TRUE, target = src))
			if(QDELETED(I) || QDELETED(L) || (L.bandage != I))
				return
			L.remove_bandage()
			usr.put_in_hands(I)

	if(href_list["item"]) //canUseTopic check for this is handled by mob/Topic()
		var/slot = text2num(href_list["item"])
		if(slot in check_obscured_slots(TRUE))
			to_chat(usr, span_warning("I can't reach that! Something is covering it."))
			return

	if(href_list["species_lore"])
		if(!dna?.species?.desc)
			return
		var/datum/browser/popup = new(usr, "species_info", "<center>Species Lore</center>", 460, 550)
		popup.set_content(dna.species.desc)
		popup.open()
		return

	if(href_list["origin_lore"])
		var/oname = (dna.species.origin || "Elsewhere")
		var/origin_desc = GLOB.origins[oname]
		var/datum/browser/popup = new(usr, "origin_info", "<center>[oname]</center>", 460, 550)
		popup.set_content(origin_desc)
		popup.open()
		return

	if(href_list["undiesthing"]) //canUseTopic check for this is handled by mob/Topic()
		if(NO_UNDERWEAR in dna.species.species_traits)
			return
		if(!get_location_accessible(src, BODY_ZONE_PRECISE_GROIN, skipundies = TRUE))
			to_chat(usr, span_warning("I can't reach that! Something is covering it."))
			return
		if(!underwear)
			return
		usr.visible_message(span_warning("[usr] starts taking off [src]'s [underwear.name]."),span_warning("I start taking off [src]'s [underwear.name]..."))
		if(do_after(usr, 50, needhand = 1, target = src))
			var/obj/item/bodypart/chest = get_bodypart(BODY_ZONE_CHEST)
			chest.remove_bodypart_feature(underwear.undies_feature)
			underwear.forceMove(get_turf(src))
			if(iscarbon(usr))
				var/mob/living/carbon/C = usr
				C.put_in_hands(underwear)
			underwear = null

	if(href_list["legwearsthing"]) //canUseTopic check for this is handled by mob/Topic()
		if(NO_UNDERWEAR in dna.species.species_traits)
			return
		if(!get_location_accessible(src, BODY_ZONE_PRECISE_GROIN, skipundies = TRUE))
			to_chat(usr, span_warning("I can't reach that! Something is covering it."))
			return
		if(!legwear_socks)
			return
		usr.visible_message(span_warning("[usr] starts taking off [src]'s [legwear_socks.name]."),span_warning("I start taking off [src]'s [legwear_socks.name]..."))
		if(do_after(usr, 50, needhand = 1, target = src))
			var/obj/item/bodypart/chest = get_bodypart(BODY_ZONE_CHEST)
			chest.remove_bodypart_feature(legwear_socks.legwears_feature)
			underwear.forceMove(get_turf(src))
			if(iscarbon(usr))
				var/mob/living/carbon/C = usr
				C.put_in_hands(underwear)
			underwear = null

	if(href_list["pockets"] && usr.canUseTopic(src, BE_CLOSE, NO_DEXTERITY)) //TODO: Make it match (or intergrate it into) strippanel so you get 'item cannot fit here' warnings if mob_can_equip fails
		var/pocket_side = href_list["pockets"]
		var/pocket_id = (pocket_side == "right" ? SLOT_R_STORE : SLOT_L_STORE)
		var/obj/item/pocket_item = (pocket_id == SLOT_R_STORE ? r_store : l_store)
		var/obj/item/place_item = usr.get_active_held_item() // Item to place in the pocket, if it's empty

		var/delay_denominator = 1
		var/pocket_delay_mult = 1 // Only scales looting
		if(pocket_item && !(pocket_item.item_flags & ABSTRACT))
			if(HAS_TRAIT(pocket_item, TRAIT_NODROP))
				to_chat(usr, "<span class='warning'>I try to empty [src]'s [pocket_side] pocket, it seems to be stuck!</span>")
			to_chat(usr, "<span class='notice'>I try to empty [src]'s [pocket_side] pocket.</span>")
			if(isliving(usr))
				var/mob/living/rummager = usr
				pocket_delay_mult = rummager.get_strip_delay_mult(src, pocket_item)
		else if(place_item && place_item.mob_can_equip(src, usr, pocket_id, 1) && !(place_item.item_flags & ABSTRACT))
			to_chat(usr, "<span class='notice'>I try to place [place_item] into [src]'s [pocket_side] pocket.</span>")
			delay_denominator = 4
		else
			return

		if(do_mob(usr, src, POCKET_STRIP_DELAY * pocket_delay_mult / delay_denominator)) //placing an item into the pocket is 4 times faster
			if(pocket_item)
				if(pocket_item == (pocket_id == SLOT_R_STORE ? r_store : l_store)) //item still in the pocket we search
					dropItemToGround(pocket_item)
			else
				if(place_item)
					if(place_item.mob_can_equip(src, usr, pocket_id, FALSE, TRUE))
						usr.temporarilyRemoveItemFromInventory(place_item, TRUE)
						equip_to_slot(place_item, pocket_id, TRUE)
					//do nothing otherwise
				//updating inv screen after handled by living/Topic()
		else
			// Display a warning if the user mocks up
			to_chat(src, "<span class='warning'>I feel your [pocket_side] pocket being fumbled with!</span>")

	if(href_list["task"] == "assess")
		if(!ishuman(usr))
			return
		if(!ishuman(src))
			return
		var/success = FALSE
		var/obscured_name = FALSE

		var/static/list/unknown_names = list(
		"Unknown",
		"Unknown Man",
		"Unknown Woman",
		)

		var/mob/living/carbon/human/H = src
		var/mob/living/carbon/human/user = usr
		var/intellectual = HAS_TRAIT(user, TRAIT_INTELLECTUAL)

		if(H.get_visible_name() in unknown_names)
			obscured_name = TRUE

		if(get_dist(user, H) <= (2 + clamp(floor(((user.STAPER - 10))),-1, 4) + intellectual))
			success = TRUE
		if(!success)
			to_chat(user, span_info("They've moved too far away!"))
			return
		user.visible_message("[user] begins assessing [src].")

		if(do_mob(user, src, ((intellectual ? 20 : 40)) - (user.STAINT - 10) - (user.STAPER - 10) - user.get_skill_level(/datum/skill/misc/reading), uninterruptible = intellectual, double_progress = (intellectual ? FALSE : TRUE)))
			var/is_guarded = HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS)	//Will scramble Stats and prevent skills from being shown
			var/is_smart = FALSE	//Maximum info (all skills, gear and stats) either Intellectual virtue or having high enough PER / INT / Reading
			var/is_stupid = FALSE	//Less than 9 INT, Intellectual virtue overrides it.
			var/is_normal = FALSE	//High amount of info -- most gear slots, combat skills. No stats.
			//If you don't get any of these, you'll still get to see 3 gear slots and shown weapon skills in Assess.
			if(intellectual || ((user.STAINT - 10) + (user.STAPER - 10) + user.get_skill_level(/datum/skill/misc/reading)) >= 10)
				is_smart = TRUE
			if(user.STAINT < 10 && !is_smart)
				is_stupid = TRUE
			if(!is_smart && !is_stupid && ((user.STAINT - 10) + (user.STAPER - 10) + user?.get_skill_level(/datum/skill/misc/reading)) >= 5)
				is_normal = TRUE
			var/list/dat = list()
			dat += "<div style='display:flex;width:100%'>"
			dat += "<span style='width:20%;text-align:center;vertical-align: text-top;box-sizing:border-box'>"
			if(intellectual && (!obscured_name || H.client?.prefs.masked_examine))
				dat += "<b>STATS:</b><br><br>"
				if(!is_guarded)
					dat +=("STR: \Roman [H.STASTR]<br>")
					dat +=("PER: \Roman [H.STAPER]<br>")
					dat +=("INT: \Roman [H.STAINT]<br>")
					dat +=("CON: \Roman [H.STACON]<br>")
					dat +=("END: \Roman [H.STAWIL]<br>")
					dat +=("SPD: \Roman [H.STASPD]<br>")
				else
					dat +=("STR: \Roman [rand(1,20)]<br>")
					dat +=("PER: \Roman [rand(1,20)]<br>")
					dat +=("INT: \Roman [rand(1,20)]<br>")
					dat +=("CON: \Roman [rand(1,20)]<br>")
					dat +=("END: \Roman [rand(1,20)]<br>")
					dat +=("SPD: \Roman [rand(1,20)]<br>")
				if(is_guarded || job == "Jester")
					dat += "Something feels off..."

			dat += "</span><span style='width:50%;text-align:center;vertical-align: text-top;box-sizing:border-box'><table style='width:100%'>"
			var/list/damtypes = list("blunt","slash","stab","piercing")
			var/list/body_parts = list(skin_armor, head, wear_mask, wear_wrists, gloves, wear_neck, cloak, wear_armor, wear_shirt, shoes, wear_pants, backr, backl, belt, s_store, glasses, ears, wear_ring)
			var/list/coverage_exposed = list(READABLE_ZONE_HEAD, READABLE_ZONE_CHEST, READABLE_ZONE_ARMS, READABLE_ZONE_L_ARM, READABLE_ZONE_R_ARM, READABLE_ZONE_LEGS, READABLE_ZONE_L_LEG, READABLE_ZONE_R_LEG, READABLE_ZONE_NOSE, READABLE_ZONE_MOUTH, READABLE_ZONE_EYES, READABLE_ZONE_NECK, READABLE_ZONE_VITALS, READABLE_ZONE_GROIN, READABLE_ZONE_HANDS, READABLE_ZONE_L_HAND, READABLE_ZONE_R_HAND, READABLE_ZONE_FEET, READABLE_ZONE_L_FOOT, READABLE_ZONE_R_FOOT)
			var/list/coverage = list()	//All of the covered areas
			var/list/blunt_max = list()	//Highest armor prot values
			var/list/slash_max = list()
			var/list/stab_max = list()
			var/list/piercing_max = list()
			for(var/part in body_parts)
				if(!part)
					continue
				if(part && istype(part, /obj/item/clothing))
					var/obj/item/clothing/C = part
					var/list/readable_coverage
					if(C.max_integrity)
						if(C.obj_integrity <= 0)
							continue
						if(C.integrity_failure)
							if(C.obj_broken)
								continue
					if(!C.armor)	//No armor -- no need to care about it
						continue
					if(C.armor)
						if(C.armor.slash == 0 && C.armor.stab == 0 && C.armor.blunt == 0 && C.armor.piercing == 0)	//No armor but there's an armor datum. Useless for Assess, so we skip it.
							continue
					if(C.body_parts_covered_dynamic)
						readable_coverage = body_parts_covered2organ_names(C.body_parts_covered_dynamic, verbose = TRUE)
					for(var/coverageflag in readable_coverage)
						for(var/type in damtypes)
							switch(type)			//We get the max armor	values for this coverage flag
								if("blunt")
									blunt_max[coverageflag] = max(C.armor.getRating(type), blunt_max[coverageflag])
								if("slash")
									slash_max[coverageflag] = max(C.armor.getRating(type), slash_max[coverageflag])
								if("stab")
									stab_max[coverageflag] = max(C.armor.getRating(type), stab_max[coverageflag])
								if("piercing")
									piercing_max[coverageflag] = max(C.armor.getRating(type), piercing_max[coverageflag])
						coverage[coverageflag] += 1
						switch(coverageflag)		//This removes covered zones from the _exposed list. The remainder, if any, will be highlighted in red as an "exposed" zone.
							if(READABLE_ZONE_L_ARM)
								coverage_exposed.Remove(READABLE_ZONE_ARMS, READABLE_ZONE_L_ARM)
							if(READABLE_ZONE_R_ARM)
								coverage_exposed.Remove(READABLE_ZONE_ARMS, READABLE_ZONE_R_ARM)	//Since individual limbs can be exposed, this is needed for the accuracy / granularity of the printout.
							if(READABLE_ZONE_L_LEG)
								coverage_exposed.Remove(READABLE_ZONE_LEGS, READABLE_ZONE_L_LEG)	//However it do be ugly.
							if(READABLE_ZONE_R_LEG)
								coverage_exposed.Remove(READABLE_ZONE_LEGS, READABLE_ZONE_R_LEG)
							if(READABLE_ZONE_L_HAND)
								coverage_exposed.Remove(READABLE_ZONE_HANDS, READABLE_ZONE_L_HAND)
							if(READABLE_ZONE_R_HAND)
								coverage_exposed.Remove(READABLE_ZONE_HANDS, READABLE_ZONE_R_HAND)
							if(READABLE_ZONE_R_FOOT)
								coverage_exposed.Remove(READABLE_ZONE_FEET, READABLE_ZONE_R_FOOT)
							if(READABLE_ZONE_L_FOOT)
								coverage_exposed.Remove(READABLE_ZONE_FEET, READABLE_ZONE_L_FOOT)
							else
								coverage_exposed.Remove(coverageflag)
			for(var/coverageflag in coverage)	//We go through the set up list and filter out redundancies. (ie Left Arm & Right Arm having identical stats to Arms)
				switch(coverageflag)
					if(READABLE_ZONE_ARMS)
						if(coverage[READABLE_ZONE_L_ARM] == coverage[READABLE_ZONE_R_ARM])
							if((blunt_max[READABLE_ZONE_L_ARM] == blunt_max[READABLE_ZONE_R_ARM]) && (slash_max[READABLE_ZONE_L_ARM] == slash_max[READABLE_ZONE_R_ARM]) && (stab_max[READABLE_ZONE_L_ARM] == stab_max[READABLE_ZONE_R_ARM]))
								coverage.Remove(READABLE_ZONE_L_ARM, READABLE_ZONE_R_ARM)
							else
								coverage.Remove(READABLE_ZONE_ARMS)
						else
							coverage.Remove(READABLE_ZONE_ARMS)
					if(READABLE_ZONE_LEGS)
						if(coverage[READABLE_ZONE_L_LEG] == coverage[READABLE_ZONE_R_LEG])
							if((blunt_max[READABLE_ZONE_L_LEG] == blunt_max[READABLE_ZONE_R_LEG]) && (slash_max[READABLE_ZONE_L_LEG] == slash_max[READABLE_ZONE_R_LEG]) && (stab_max[READABLE_ZONE_L_LEG] == stab_max[READABLE_ZONE_R_LEG]))
								coverage.Remove(READABLE_ZONE_L_LEG, READABLE_ZONE_R_LEG)
							else
								coverage.Remove(READABLE_ZONE_LEGS)
						else
							coverage.Remove(READABLE_ZONE_LEGS)
					if(READABLE_ZONE_HANDS)
						if(coverage[READABLE_ZONE_L_HAND] == coverage[READABLE_ZONE_R_HAND])
							if((blunt_max[READABLE_ZONE_L_HAND] == blunt_max[READABLE_ZONE_R_HAND]) && (slash_max[READABLE_ZONE_L_HAND] == slash_max[READABLE_ZONE_R_HAND]) && (stab_max[READABLE_ZONE_L_HAND] == stab_max[READABLE_ZONE_R_HAND]))
								coverage.Remove(READABLE_ZONE_L_HAND, READABLE_ZONE_R_HAND)
							else
								coverage.Remove(READABLE_ZONE_HANDS)
						else
							coverage.Remove(READABLE_ZONE_HANDS)
					if(READABLE_ZONE_FEET)
						if(coverage[READABLE_ZONE_L_FOOT] == coverage[READABLE_ZONE_R_FOOT])
							if((blunt_max[READABLE_ZONE_L_FOOT] == blunt_max[READABLE_ZONE_R_FOOT]) && (slash_max[READABLE_ZONE_L_FOOT] == slash_max[READABLE_ZONE_R_FOOT]) && (stab_max[READABLE_ZONE_L_FOOT] == stab_max[READABLE_ZONE_R_FOOT]))
								coverage.Remove(READABLE_ZONE_L_FOOT, READABLE_ZONE_R_FOOT)
							else
								coverage.Remove(READABLE_ZONE_FEET)
						else
							coverage.Remove(READABLE_ZONE_FEET)
			for(var/exposedzone in coverage_exposed)	//We also filter out redundancies from the exposed remainder. Mostly L / Rs if there's a combined flag that slipped through.
				switch(exposedzone)
					if(READABLE_ZONE_HANDS)
						coverage_exposed.Remove(READABLE_ZONE_L_HAND, READABLE_ZONE_R_HAND)
					if(READABLE_ZONE_ARMS)
						coverage_exposed.Remove(READABLE_ZONE_L_ARM, READABLE_ZONE_R_ARM)
					if(READABLE_ZONE_LEGS)
						coverage_exposed.Remove(READABLE_ZONE_L_LEG, READABLE_ZONE_R_LEG)
					if(READABLE_ZONE_FEET)
						coverage_exposed.Remove(READABLE_ZONE_L_FOOT, READABLE_ZONE_R_FOOT)
					if(READABLE_ZONE_HEAD)
						coverage_exposed.Remove(READABLE_ZONE_MOUTH, READABLE_ZONE_EYES, READABLE_ZONE_NOSE)

			if(!is_stupid)
				dat += "<tr><td colspan='6'><b><center>BODY:</center></b></tr><tr><td>NAME</td><td>LAYERS</td><td>BLUNT</td><td>SLASH</td><td>STAB</td><td>PIERCE</td></tr>"
			if(length(coverage))
				var/str
				if(!is_smart && !is_normal)	//We get a significantly simplified printout if we don't have the stats / trait
					coverage.Remove(READABLE_ZONE_NECK, READABLE_ZONE_MOUTH, READABLE_ZONE_EYES, READABLE_ZONE_NOSE, READABLE_ZONE_FACE, READABLE_ZONE_VITALS, READABLE_ZONE_GROIN, READABLE_ZONE_HANDS, READABLE_ZONE_FEET, READABLE_ZONE_L_FOOT, READABLE_ZONE_R_FOOT, READABLE_ZONE_L_HAND, READABLE_ZONE_R_HAND, READABLE_ZONE_L_ARM, READABLE_ZONE_R_ARM, READABLE_ZONE_L_LEG, READABLE_ZONE_R_LEG)
				if(!is_smart && is_normal)
					coverage.Remove(READABLE_ZONE_NECK, READABLE_ZONE_MOUTH, READABLE_ZONE_EYES, READABLE_ZONE_NOSE, READABLE_ZONE_FACE, READABLE_ZONE_VITALS, READABLE_ZONE_GROIN, READABLE_ZONE_HANDS, READABLE_ZONE_FEET, READABLE_ZONE_L_FOOT, READABLE_ZONE_R_FOOT, READABLE_ZONE_L_HAND, READABLE_ZONE_R_HAND)
				if(!is_stupid)
					if(is_normal || is_smart)
						if(length(coverage_exposed))
							for(var/exposed in coverage_exposed)
								str += "<tr><td><b>[exposed]</b></td><td colspan='5'> <font color = '#770404'><b>EXPOSED!</B></font><td></tr>"
					for(var/thing in coverage)
						str += "<tr><td><b>[thing]</b></td><td><b>[coverage[thing]]</b></td><td>[colorgrade_rating("", blunt_max[thing], TRUE)]</td><td>[colorgrade_rating("", slash_max[thing], TRUE)]</td><td>[colorgrade_rating("", stab_max[thing], TRUE)]</td><td>[colorgrade_rating("", piercing_max[thing], TRUE)]</td></tr>"
					dat += str
				else
					dat += "<tr><td colspan='6'><b><center>I don't know! Just hit them!</center></b></td></tr>"
			else
				dat += "<tr><td colspan='6'><b><center>They're wearing nothing.</center></b></td></tr>"
			dat += "</table></span>"

			dat += "<span style='width:30%;text-align:center;vertical-align: text-top;box-sizing:border-box'>"
			if(!is_guarded && !is_stupid && (!obscured_name || H.client?.prefs.masked_examine))	//We don't see Guarded people's skills at all.
				dat += "<b>SKILLS:</b><br><br>"
				var/list/wornstuff = list(H.backr, H.backl, H.beltl, H.beltr)
				if(!is_normal && !is_smart)	//At minimum we get to see the skills of the weapons the person is holding, if we have them.
					for(var/stuff in wornstuff)
						if(stuff)
							if(istype(stuff, /obj/item))
								var/obj/item/wornthing = stuff
								if(wornthing.associated_skill)
									var/datum/skill/SK = wornthing.associated_skill
									if(user.get_skill_level(SK) > 0)
										dat += "<font size = 4; font color = '#dddada'><b>[SK.name]</b><br></font>"
										var/skilldiff = user.get_skill_level(SK) - H.get_skill_level(SK)
										dat += "[skilldiff_report(skilldiff)] <br>"
										dat += "-----------------------<br>"
					for(var/obj/item/I in held_items)	//Also what's in their hands!
						if(!(I.item_flags & ABSTRACT))
							if(I.associated_skill)
								var/datum/skill/SK = I.associated_skill
								if(user.get_skill_level(SK) > 0)
									dat += "<font size = 4; font color = '#dddada'><b>[SK.name]</b><br></font>"
									var/skilldiff = user.get_skill_level(SK) - H.get_skill_level(SK)
									dat += "[skilldiff_report(skilldiff)] <br>"
									dat += "-----------------------<br>"
				else	//Otherwise, we get to see all of their combat skills
					for(var/S in subtypesof(/datum/skill/combat))
						var/datum/skill/combat/SK = S
						if(user.get_skill_level(S) > 0)
							dat += "<font size = 4; font color = '#dddada'><b>[SK.name]</b><br></font>"
							var/skilldiff = user.get_skill_level(S) - H.get_skill_level(S)
							dat += "[skilldiff_report(skilldiff)] <br>"
							dat += "-----------------------<br>"
					if(is_smart)	//And if we're smart enough, /all/ skills.
						for(var/S in subtypesof(/datum/skill))
							if(user.get_skill_level(S) > 0)
								if(!ispath(S, /datum/skill/combat))	//We already did these.
									var/datum/skill/SL = S
									dat += "<font size = 4; font color = '#dddada'><b>[SL.name]</b><br></font>"
									var/skilldiff = user.get_skill_level(S) - H.get_skill_level(S)
									dat += "[skilldiff_report(skilldiff)] <br>"
									dat += "-----------------------<br>"
								else
									continue
			dat += "</span>"
			dat += "</div>"
			var/datum/browser/popup = new(user, "assess", ntitle = "[src] Assesment", nwidth = 1000, nheight = 600)
			popup.set_content(dat.Join())
			popup.open(FALSE)
		else
			user.visible_message("[user] fails to assess [src]!")
		return

	if(href_list["task"] == "view_rumours_gossip")
		if(!ismob(usr))
			return
		var/msg = ""
		if(length(rumour_cached))
			msg += "<b>You recall what you heard around Town about [src]...</b><br>[rumour_cached]"
		if(((HAS_TRAIT(usr, TRAIT_NOBLE)) || observer_privilege) && length(noble_gossip_cached))
			if(msg)
				msg += "<br><br>"
			msg += "<b>You recall what the other Blue-bloods hushed about [src]...</b><br>[noble_gossip_cached]"
		if(msg)
			to_chat(usr, "<span class='info'>[msg]</span>")
		else	//Edge-case of there being ONLY noble gossip, but we aren't a noble.
			to_chat(usr, "<span class='info'>Any tales of intrigue of this one are reserved to the nobility...</span>")
		return

	// Dreamwalker and Vampire remote Secret links.
	if(href_list["task"] == "view_remote_secret")
		if(!ismob(usr))
			return
		var/secret_type = href_list["secret_type"]
		if(!(secret_type in list("dreamwalker", "vampire")))
			return
		var/secret = get_secret_for(usr, secret_type)
		if(!secret)
			to_chat(usr, span_info("You recall nothing secret about this one."))
			return
		var/secret_intro
		switch(secret_type)
			if("dreamwalker")
				secret_intro = "The mark pulls a buried truth from [src]'s dreaming mind..."
			if("vampire")
				secret_intro = "Your supernatural presence draws a hidden truth from [src]..."
		var/parsed_secret = parsemarkdown_basic(html_encode(secret), hyperlink = TRUE)
		to_chat(usr, "<span class='info'><b>[secret_intro]</b><br>[parsed_secret]</span>")
		return

	if(href_list["task"] == "view_secrets")
		if(!ismob(usr))
			return
		var/list/known_secrets = get_examine_secrets_for(usr)
		if(!length(known_secrets))
			to_chat(usr, span_info("You recall nothing secret about this one."))
			return
		var/static/list/secret_labels = list(
			"assassin" = "Assassin (Targeted)",
			"bandit" = "Bandit",
			"dreamwalker" = "Dreamwalker (Marked)",
			"gnoll" = "Gnoll",
			"hag" = "Hag",
			"lich" = "Lich",
			"maniac" = "Maniac",
			"peasant_rebel" = "Rebel",
			"vampire" = "Vampire",
			"werewolf" = "Werewolf",
			"wretch" = "Wretch",
		)
		var/secret_recall_msg = ""
		var/has_secret = FALSE
		var/generic_intro_added = FALSE

		if(isobserver(usr) || usr.client?.holder)
			secret_recall_msg = "<b>You recall the secrets recorded about [src]...</b><br>"
		for(var/secret_type in known_secrets)
			var/secret = known_secrets[secret_type]
			if(!secret)
				continue
			var/secret_label = secret_labels[secret_type]
			if(!secret_label)
				secret_label = "[secret_type]"
			if(has_secret)
				secret_recall_msg += "<br><br>"
			var/parsed_secret = parsemarkdown_basic(html_encode(secret), hyperlink = TRUE)
			var/secret_intro
			if(!(isobserver(usr) || usr.client?.holder))
				switch(secret_type)
					if("assassin")
						secret_intro = "You recall what the profane dagger whispered about [src]..."
					if("dreamwalker")
						secret_intro = "The mark pulls a buried truth from [src]'s dreaming mind..."
					if("gnoll")
						secret_intro = "You recall what the pack knows about [src]..."
					if("hag")
						secret_intro = "The roots whisper what they know about [src]..."
					if("vampire")
						secret_intro = "Your supernatural presence draws a hidden truth from [src]..."
			if(secret_intro)
				secret_recall_msg += "<b>[secret_intro]</b><br>[parsed_secret]"
			else
				if(isobserver(usr) || usr.client?.holder)
					secret_recall_msg += "<b>[secret_label]:</b><br>[parsed_secret]"
				else
					if(!generic_intro_added)
						secret_recall_msg += "<b>You recall what you know about [src]...</b><br>"
						generic_intro_added = TRUE
					secret_recall_msg += "[parsed_secret]"
			has_secret = TRUE
		if(!has_secret)
			to_chat(usr, span_info("You recall nothing secret about this one."))
			return
		to_chat(usr, "<span class='info'>[secret_recall_msg]</span>")
		return

	if(href_list["task"] == "view_fam_headshot")
		if(!ismob(usr))
			return
		var/datum/examine_panel/familiar/mob_examine_panel = new(src)
		mob_examine_panel.holder = src
		mob_examine_panel.viewing = usr
		mob_examine_panel.ui_interact(usr)
		return

	return ..() //end of this massive fucking chain. TODO: make the hud chain not spooky. - Yeah, great job doing that. - I made it worse sorry guys.

/// Renders an armor tier as colored dots.
/// label: display name (e.g. "SLASH", "BLUNT")
/// tier: the DBLOCK or DR tier value (0-5)
/// max_tier: maximum dots to show (4 for DBLOCK, 5 for DR)
/proc/colorgrade_rating(label, tier, elaborate = FALSE, max_tier = 4)
	if(isnull(tier))
		tier = 0
	var/color
	switch(tier)
		if(0)
			color = "#808080"
		if(1)
			color = "#c0a739"
		if(2)
			color = "#e3e63c"
		if(3)
			color = "#1a9c00"
		if(4)
			color = "#339dff"
		if(5)
			color = "#c757af"
		else
			return "[label] (Invalid tier [tier]! Contact coders.)"
	// Build dot display
	var/dots = ""
	for(var/i in 1 to max_tier)
		if(i <= tier)
			dots += "<font color='[color]'>&#9679;</font>"
		else
			dots += "<font color='#404040'>&#9675;</font>"
	return "<font color='[color]'>[label]</font> [dots]"

/proc/skilldiff_report(input)
	input = clamp(round(input, 1), -SKILL_LEVEL_LEGENDARY, SKILL_LEVEL_LEGENDARY)
	switch (input)
		if(-6)
			return "<font color = '#ff4ad2'>I know nothing. They -- everything</font>"
		if(-5)
			return "<font color = '#eb0000'><i>I stand no chance against them</i></font>"
		if(-4)
			return "<font color = '#c53c3c'><i>I am inferior</i></font>"
		if(-3)
			return "<font color = '#db8484'><i>I am notably worse</i></font>"
		if(-2)
			return "<font color = '#e4a1a1'><i>I am worse</i></font>"
		if(-1)
			return "<font color = '#f8d3d3'><i>I am slightly worse</i></font>"
		if(0)
			return "We are equal"
		if(1)
			return "<font color = '#3f6343'>I am slightly better</font>"
		if(2)
			return "<font color = '#49944f'>I am better</font>"
		if(3)
			return "<font color = '#44db51'>I am notably better</font>"
		if(4)
			return"<font color = '#62b4be'>I am superior</font>"
		if(5)
			return "<font color = '#2bdcfc'>They have no chance in this field</font>"
		if(6)
			return "<font color = '#ff4ad2'>They know nothing. A whelp</font>"
