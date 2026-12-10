///T2 Enchantments
/datum/magic_item/superior/nightvision
	name = "night vision"
	description = "It has a sigil of Noc's eye."
	glow_color = "#B0C4DE"
	var/active_item = FALSE

/datum/magic_item/superior/nightvision/on_equip(obj/item/i, mob/living/user, slot)
	. = ..()
	if(slot == ITEM_SLOT_HANDS)
		return
	if(active_item)
		return
	else
		ADD_TRAIT(user, TRAIT_DARKVISION, "[type]")
		active_item = TRUE
		to_chat(user, span_notice("I can see much better!"))


/datum/magic_item/superior/nightvision/on_drop(obj/item/i, mob/living/user)
	if(active_item)
		REMOVE_TRAIT(user, TRAIT_DARKVISION, "[type]")
		active_item = FALSE
		to_chat(user, span_notice("I feel mundane once more"))

/datum/magic_item/superior/featherstep
	name = "feather step"
	description = "It feels as light as a feather"
	glow_color = "#66CDAA"
	var/active_item = FALSE

/datum/magic_item/superior/featherstep/on_equip(obj/item/i, mob/living/user, slot)
	. = ..()
	if(slot == ITEM_SLOT_HANDS)
		return
	if(active_item)
		return
	else
		active_item = TRUE
		ADD_TRAIT(user, TRAIT_LIGHT_STEP, "[type]")
		user.change_stat(STATKEY_SPD, 1, "featherstep_enchant")
		to_chat(user, span_notice("I feel much more nimble!"))

/datum/magic_item/superior/featherstep/on_drop(obj/item/i, mob/living/user)
	if(active_item)
		active_item = FALSE
		REMOVE_TRAIT(user, TRAIT_LIGHT_STEP, "[type]")
		user.change_stat(STATKEY_SPD, 0, "featherstep_enchant")
		to_chat(user, span_notice("I feel mundane once more"))

/datum/magic_item/superior/steadyfooting
	name = "steady footing"
	description = "It feels unusually solid, firm rather."
	glow_color = "#555555"
	var/active_item = FALSE

/datum/magic_item/superior/steadyfooting/on_equip(obj/item/i, mob/living/user, slot)
	. = ..()
	if(slot == ITEM_SLOT_HANDS)
		return
	if(active_item)
		return
	else
		active_item = TRUE
		ADD_TRAIT(user, TRAIT_STEADY_FOOTING, "[type]")
		user.change_stat(STATKEY_CON, 1, "steadyfoot_enchant")
		to_chat(user, span_notice("I feel grounded, as if the floor under my foot was completly leveled."))

/datum/magic_item/superior/steadyfooting/on_drop(obj/item/i, mob/living/user)
	if(active_item)
		active_item = FALSE
		REMOVE_TRAIT(user, TRAIT_STEADY_FOOTING, "[type]")
		user.change_stat(STATKEY_CON, 0, "steadyfoot_enchant")
		to_chat(user, span_notice("I feel mundane once more"))

/datum/magic_item/superior/climbing
	name = "spider's movement"
	description = "It bristles with ends like fine hairs."
	glow_color = "#2E8B57"
	var/active_item = FALSE
	var/masterclimber = FALSE
	var/legendaryclimber = FALSE

/datum/magic_item/superior/climbing/on_equip(obj/item/i, mob/living/user, slot)
	. = ..()
	if(user.get_skill_level(/datum/skill/misc/climbing)== 6)
		to_chat(user, span_notice("I'm too skilled to use this"))
		return
	if(slot == ITEM_SLOT_HANDS)
		return
	if(active_item)
		return
	else
		active_item = TRUE
		if(user.get_skill_level(/datum/skill/misc/climbing)== 5)
			masterclimber = TRUE
			user.adjust_skillrank(/datum/skill/misc/climbing, 1, TRUE)
		else
			user.adjust_skillrank(/datum/skill/misc/climbing, 2, TRUE)
		to_chat(user, span_notice("I feel almost spiderlike!"))

/datum/magic_item/superior/climbing/on_drop(obj/item/i, mob/living/user)
	. = ..()
	if(active_item)
		active_item = FALSE
		if(masterclimber)
			user.adjust_skillrank(/datum/skill/misc/climbing, -1, TRUE)
		else
			user.adjust_skillrank(/datum/skill/misc/climbing, -2, TRUE)
		to_chat(user, span_notice("I feel mundane once more"))

/datum/magic_item/superior/lockpicking
	name = "lockpicking"
	description = "It looks like it fits just right"
	glow_color = "#483D8B"
	var/active_item = FALSE

/datum/magic_item/superior/lockpicking/on_equip(obj/item/i, mob/living/user, slot)
	. = ..()
	if(user.get_skill_level(/datum/skill/misc/lockpicking) == 6)
		to_chat(user, span_notice("I'm too skilled to use this"))
		return
	if(slot == ITEM_SLOT_HANDS)
		return
	if(active_item)
		return
	else
		active_item = TRUE
		user.adjust_skillrank(/datum/skill/misc/lockpicking, 1, TRUE)
		to_chat(user, span_notice("I feel more dextrous!"))

/datum/magic_item/superior/lockpicking/on_drop(obj/item/i, mob/living/user)
	. = ..()
	if(active_item)
		active_item = FALSE
		user.adjust_skillrank(/datum/skill/misc/lockpicking, -1, TRUE)
		to_chat(user, span_notice("I feel mundane once more"))

/datum/magic_item/superior/smithing
	name = "smithing"
	description = "It's warm with forge flame."
	glow_color = "#B87333"

/datum/magic_item/superior/smithing/on_apply(obj/item/i)
	.=..()
	var/obj/item/rogueweapon/hammer/hammer = i
	hammer.quality = hammer.quality *2

/datum/magic_item/superior/acrobat
	name = "acrobat"
	description = "It seems almost weightless."
	glow_color = "#708090"
	var/active_item = FALSE

/datum/magic_item/superior/acrobat/on_equip(obj/item/i, mob/living/user, slot)
	. = ..()
	if(slot == ITEM_SLOT_HANDS)
		return
	if(active_item)
		return
	else
		active_item = TRUE
		ADD_TRAIT(user, TRAIT_LEAPER, "[type]")
		ADD_TRAIT(user, TRAIT_NOFALLDAMAGE1, "[type]")
		to_chat(user, span_notice("I feel ligther!"))

/datum/magic_item/superior/acrobat/on_drop(obj/item/i, mob/living/user)
	if(active_item)
		active_item = FALSE
		REMOVE_TRAIT(user, TRAIT_LEAPER, "[type]")
		REMOVE_TRAIT(user, TRAIT_NOFALLDAMAGE1, "[type]")
		to_chat(user, span_notice("I feel mundane once more"))

/datum/magic_item/superior/mending
	name = "mending"
	description = "It seems to be always new. (Right click on it to activate the repairing effect.)"
	glow_color = "#901070"

/datum/magic_item/superior/mending/attack_right(obj/item/I, mob/living/user)
	to_chat(user, span_notice("I grip [I] lightly, it begins to mend itself."))
	if(I.obj_integrity >= I.max_integrity)
		to_chat(user, span_info("[I] appears to be in perfect condition."))
	else if(do_after(user, 8 SECONDS, target = I))
		wash_atom(I, CLEAN_WEAK)

		var/repair_percent = 0.40 * I.max_integrity

		I.obj_integrity = min(I.obj_integrity + repair_percent, I.max_integrity)

		user.visible_message(span_info("[I] glows in a faint mending light."))
		playsound(I, 'sound/magic/mending.ogg', 35, TRUE, -2)

		if(I.obj_integrity >= I.max_integrity)
			if(I.obj_broken)
				I.obj_fix()
			if(I.body_parts_covered_dynamic != I.body_parts_covered)
				I.repair_coverage()
			to_chat(user, span_info("[I]'s shorn layers mend together, completely."))

	. = ..()

/datum/magic_item/superior/greed
	name = "greed"
	description = "Its surface shimmers with an almost imperceptible golden hue."
	glow_color = "#d0d060"
	var/active_item = FALSE

/datum/magic_item/superior/greed/on_equip(obj/item/i, mob/living/user, slot)
	. = ..()
	if(slot == ITEM_SLOT_HANDS)
		return
	if(active_item)
		return
	else
		active_item = TRUE
		ADD_TRAIT(user, TRAIT_SEEPRICES, "[type]")
		to_chat(user, span_notice("I can almost see the value in everything..."))

/datum/magic_item/superior/greed/on_drop(obj/item/i, mob/living/user)
	if(active_item)
		active_item = FALSE
		REMOVE_TRAIT(user, TRAIT_SEEPRICES, "[type]")
		to_chat(user, span_notice("I feel mundane once more"))
