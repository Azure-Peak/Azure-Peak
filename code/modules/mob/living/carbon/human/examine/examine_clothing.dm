/mob/living/carbon/human/proc/generate_clothing_examine(m1, m2, m3, is_smart, is_stupid, is_normal, guarded, mob/living/user)
	. = list()

	var/obscured = check_obscured_slots()

	if(wear_shirt && !(SLOT_SHIRT in obscured))
		var/str = "[m3] [wear_shirt.generate_tooltip(wear_shirt.get_examine_string(user))]. "
		str += "[wear_shirt.integrity_check(is_smart, guarded)]"
		if(is_stupid)
			str = "[m3] some kind of shirt!"
		UNTYPED_LIST_ADD(., list("id" = "wear_shirt", "text" = str))

	if(wear_pants && !(SLOT_PANTS in obscured))
		var/accessory_msg
		if(istype(wear_pants, /obj/item/clothing/under))
			var/obj/item/clothing/under/U = wear_pants
			if(U.attached_accessory)
				accessory_msg += " with [icon2html(U.attached_accessory, user)] \a [U.attached_accessory]"
		var/str = "[m3] [wear_pants.generate_tooltip(wear_pants.get_examine_string(user))][accessory_msg]. "
		str += wear_pants.integrity_check(is_smart, guarded)
		if(is_stupid)
			str = "[m3] a pair of some pants! "
		UNTYPED_LIST_ADD(., list("id" = "wear_pants", "text" = str))

	if(head && !(SLOT_HEAD in obscured))
		var/str = "[m3] [head.generate_tooltip(head.get_examine_string(user))] on [m2] head. "
		str += head.integrity_check(is_smart)
		if(is_stupid)
			if(istype(head,/obj/item/clothing/head/roguetown/helmet))
				str = "[m3] some kinda helmet!"
			else
				str = "[m3] some kinda hat!"
		UNTYPED_LIST_ADD(., list("id" = "head", "text" = str))

	if(wear_armor && !(SLOT_ARMOR in obscured))
		var/str = "[m3] [wear_armor.generate_tooltip(wear_armor.get_examine_string(user))]. "
		str += wear_armor.integrity_check(is_smart, guarded)
		if (is_stupid)
			if(istype(wear_armor, /obj/item/clothing/suit/roguetown/armor))
				var/obj/item/clothing/suit/roguetown/armor/examined_armor = wear_armor
				switch(examined_armor.armor_class)
					if(ARMOR_CLASS_LIGHT)
						str = "[m3] some flimsy leathers!"
					if(ARMOR_CLASS_MEDIUM)
						if(!HAS_TRAIT(user, TRAIT_MEDIUMARMOR))
							str = "[m3] some metal and leather!"
					if(ARMOR_CLASS_HEAVY)
						if(!HAS_TRAIT(user, TRAIT_HEAVYARMOR))
							str = "[m3] some heavy metal stuff!"
		UNTYPED_LIST_ADD(., list("id" = "wear_armor", "text" = str))
		if(s_store && !(SLOT_S_STORE in obscured))
			if(is_normal || is_smart)
				UNTYPED_LIST_ADD(., list("id" = "s_store", "text" = "[m1] carrying [get_item_examine_label(s_store, user)] on [m2] [wear_armor.name]."))

	if(cloak && !(SLOT_CLOAK in obscured))
		var/str
		if(istype(cloak, /obj/item/clothing))
			var/obj/item/clothing/CL = cloak
			str = "[m3] [CL.generate_tooltip(CL.get_examine_string(user))] on [m2] shoulders. "
		else
			str = "[m3] [cloak.get_examine_string(user)] on [m2] shoulders. "
		str += cloak.integrity_check(is_smart, guarded)
		if (is_stupid)
			if(!istype(cloak, /obj/item/clothing/cloak/tabard/stabard) && user.get_skill_level(/datum/skill/misc/reading) == 0)
				str = "[m3] some kinda clothy thing on [m2] shoulders!"
		UNTYPED_LIST_ADD(., list("id" = "cloak", "text" = str))

	if(backr && !(SLOT_BACK_R in obscured))
		var/str = "[m3] [get_item_examine_label(backr, user)] on [m2] back. "
		str += backr.integrity_check(is_smart, guarded)
		UNTYPED_LIST_ADD(., list("id" = "backr", "text" = str))

	if(backl && !(SLOT_BACK_L in obscured))
		var/str = "[m3] [get_item_examine_label(backl, user)] on [m2] back. "
		str += backl.integrity_check(is_smart, guarded)
		UNTYPED_LIST_ADD(., list("id" = "backl", "text" = str))

	var/i = 0
	for(var/obj/item/I in held_items)
		i++
		if(!(I.item_flags & ABSTRACT) && !(I.item_flags & INHANDS_INVISIBLE))
			var/str = "[m1] holding [get_item_examine_label(I, user)] in [m2] [get_held_index_name(get_held_index_of_item(I))]. "
			str += I.integrity_check(is_smart, guarded)
			UNTYPED_LIST_ADD(., list("id" = "held[i]", "text" = str))

	var/datum/component/forensics/FR = GetComponent(/datum/component/forensics)
	if(gloves && !(SLOT_GLOVES in obscured))
		var/str = "[m3] [gloves.generate_tooltip(gloves.get_examine_string(user))] on [m2] hands. "
		str += gloves.integrity_check(is_smart, guarded)
		if(is_stupid)
			str = "[m3] a pair of gloves of some kind!"
		UNTYPED_LIST_ADD(., list("id" = "gloves", "text" = str))

	else if(FR && length(FR.blood_DNA))
		var/hand_number = get_num_arms(FALSE)
		var/str = ""
		if(hand_number)
			if(is_stupid)
				str = "[m3] got weird hands! They don't look right!"
			else
				str = "[m3][hand_number > 1 ? "" : " a"] <span class='bloody'>blood-stained</span> hand[hand_number > 1 ? "s" : ""]!"
		UNTYPED_LIST_ADD(., list("id" = "forensics", "text" = str))

	if(belt && !(SLOT_BELT in obscured))
		var/str = "[m3] [get_item_examine_label(belt, user)] about [m2] waist. "
		str += belt.integrity_check(is_smart, guarded)
		UNTYPED_LIST_ADD(., list("id" = "belt", "text" = str))

	if(beltr && !(SLOT_BELT_R in obscured))
		var/str = "[m3] [get_item_examine_label(beltr, user)] on [m2] belt. "
		str += beltr.integrity_check(is_smart, guarded)
		UNTYPED_LIST_ADD(., list("id" = "beltr", "text" = str))

	if(beltl && !(SLOT_BELT_L in obscured))
		var/str = "[m3] [get_item_examine_label(beltl, user)] on [m2] belt. "
		str += beltl.integrity_check(is_smart)
		UNTYPED_LIST_ADD(., list("id" = "beltl", "text" = str))

	if(shoes && !(SLOT_SHOES in obscured))
		var/str = "[m3] [shoes.generate_tooltip(shoes.get_examine_string(user))] on [m2] feet. "
		str += shoes.integrity_check(is_smart, guarded)
		if(is_stupid)
			str = "[m3] some shoes on [m2] feet!"
		UNTYPED_LIST_ADD(., list("id" = "shoes", "text" = str))

	if(wear_mask && !(SLOT_WEAR_MASK in obscured))
		var/str = "[m3] [wear_mask.generate_tooltip(wear_mask.get_examine_string(user))] on [m2] face. "
		str += wear_mask.integrity_check(is_smart, guarded)
		if(is_stupid)
			str = "[m3] some kinda thing on [m2] face!"
		UNTYPED_LIST_ADD(., list("id" = "wear_mask", "text" = str))

	if(mouth && !(SLOT_MOUTH in obscured))
		var/str
		if(istype(mouth, /obj/item/clothing))
			var/obj/item/clothing/CM = mouth
			str = "[m3] [CM.generate_tooltip(CM.get_examine_string(user))] in [m2] mouth. "
		else
			str = "[m3] [get_item_examine_label(mouth, user)] in [m2] mouth. "
		str += mouth.integrity_check(is_smart, guarded)
		if(is_stupid)
			str = "[m3] some kinda thing on [m2] mouth!"
		UNTYPED_LIST_ADD(., list("id" = "mouth", "text" = str))

	if(wear_neck && !(SLOT_NECK in obscured))
		var/str = "[m3] [wear_neck.generate_tooltip(wear_neck.get_examine_string(user))] around [m2] neck. "
		str += wear_neck.integrity_check(is_smart, guarded)
		if (is_stupid)
			str = "[m3] something on [m2] neck!"
		UNTYPED_LIST_ADD(., list("id" = "wear_neck", "text" = str))

	if(!(SLOT_GLASSES in obscured))
		var/str
		if(glasses)
			str = "[m3] [get_item_examine_label(glasses, user)] covering [m2] eyes."
		else if(eye_color == BLOODCULT_EYE)
			str = span_warning("<B>[m2] eyes are glowing an unnatural red!</B>")
		UNTYPED_LIST_ADD(., list("id" = "glasses", "text" = str))

	if(ears && !(SLOT_HEAD in obscured))
		UNTYPED_LIST_ADD(., list("id" = "ears", "text" = "[m3] [get_item_examine_label(ears, user)] on [m2] ears."))

	if(wear_ring && !(SLOT_RING in obscured))
		var/str = "[m3] [wear_ring.generate_tooltip(wear_ring.get_examine_string(user))] on [m2] hands. "
		if(is_smart && istype(wear_ring, /obj/item/clothing/ring/active))
			var/obj/item/clothing/ring/active/AR = wear_ring
			if(AR.cooldowny)
				if(world.time < AR.cooldowny + AR.cdtime)
					str += span_warning("It cannot activate again, yet.")
				else
					str += span_warning("It is ready to use.")
		if(is_stupid)
			str = "[m3] some sort of ring!"
		UNTYPED_LIST_ADD(., list("id" = "wear_ring", "text" = str))

	if(wear_wrists && !(SLOT_WRISTS in obscured))
		var/str = "[m3] [wear_wrists.generate_tooltip(wear_wrists.get_examine_string(user))] on [m2] wrists."
		str += wear_wrists.integrity_check(is_smart, guarded)
		if (is_stupid)
			str = "[m3] something on [m2] wrists!"
		UNTYPED_LIST_ADD(., list("id" = "wear_wrists", "text" = str))

	if(istype(skin_armor, /obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward))
		var/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/ward = skin_armor
		var/str = "[m3] <font color='[ward.ward_color]'>[ward.generate_tooltip(ward.get_examine_string(user))] shimmering around [user == src ? "me" : p_them()].</font>"
		str += ward.integrity_check(is_smart, guarded)
		if (is_stupid)
			str = "[m3] some weird shiny thing!"
		UNTYPED_LIST_ADD(., list("id" = "ward", "text" = str))

	if(handcuffed)
		var/str
		if(user == src)
			str = "<span class='warning'>[m1] tied up with \a [handcuffed]!</span>"
		else
			str = "<A href='?src=[REF(src)];item=[SLOT_HANDCUFFED]'><span class='warning'>[m1] tied up with \a [handcuffed]!</span></A>"
		UNTYPED_LIST_ADD(., list("id" = "handcuffed", "text" = str))

	if(legcuffed)
		UNTYPED_LIST_ADD(., list("id" = "legcuffed", "text" = "<A href='?src=[REF(src)];item=[SLOT_LEGCUFFED]'><span class='warning'>[m3] \a [legcuffed] around [m2] legs!</span></A>"))

	. = "<span data-component=\"HumanClothingExamine\" data-clothes=\"[html_encode(json_encode(.))]\" data-old=\"[user.client?.prefs?.old_human_examine]\">&nbsp;</span>"

/mob/living/proc/get_item_examine_label(obj/item/I, mob/living/user)
	var/examine_highlight_status = I.get_examine_highlight_status()
	var/item_examine_string = I.get_examine_string(user)
	if(examine_highlight_status)
		var/severity = examine_highlight_status[1]
		var/heresy_examine_tooltip = I.get_examine_highlight_description(examine_highlight_status) + "<br>" + I.get_examine_highlight_explanation(severity)
		item_examine_string = SPAN_TOOLTIP_DANGEROUS_HTML(heresy_examine_tooltip, I.get_examine_highlight_labeled_string(severity, item_examine_string))
	return item_examine_string

