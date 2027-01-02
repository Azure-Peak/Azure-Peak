/datum/admins/proc/admin_show_heal_panel(mob/living/M in GLOB.mob_list)
	set name = "Show Health Panel"
	set category = "Game Master.Misc"

	if(!check_rights(R_ADMIN))
		return

	show_heal_panel(M)

/client/proc/show_heal_panel(mob/M)
	holder?.show_heal_panel(M)

/datum/admins/proc/show_heal_panel(mob/living/M)
	if(!check_rights(R_ADMIN))
		return
	if(!isliving(M) || QDELETED(M))
		to_chat(usr, span_warning("That isn't a living mob."))
		return

	log_admin("[key_name(usr)] opened heal panel for [key_name(M)]")
	var/datum/heal_panel/panel = new(M)
	panel.ui_interact(usr)

/datum/heal_panel
	var/mob/living/target

/datum/heal_panel/New(mob/living/new_target)
	target = new_target
	RegisterSignal(target, COMSIG_PARENT_QDELETING, PROC_REF(on_target_deleted))

/datum/heal_panel/Destroy(force)
	if(target)
		UnregisterSignal(target, COMSIG_PARENT_QDELETING)
	target = null
	SStgui.close_uis(src)
	return ..()

/datum/heal_panel/proc/on_target_deleted(datum/source)
	SIGNAL_HANDLER
	qdel(src)

/datum/heal_panel/ui_state(mob/user)
	return ADMIN_STATE(R_ADMIN)

/datum/heal_panel/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "HealPanel", "Heal: [target.name]")
		ui.open()

/datum/heal_panel/ui_close(mob/user)
	qdel(src)

/datum/heal_panel/ui_static_data(mob/user)
	return list(
		"blood_normal" = BLOOD_VOLUME_NORMAL,
		"blood_okay" = BLOOD_VOLUME_OKAY,
		"blood_bad" = BLOOD_VOLUME_BAD,
		"blood_survive" = BLOOD_VOLUME_SURVIVE,
		"blood_max" = BLOOD_VOLUME_MAXIMUM,
	)

/datum/heal_panel/ui_data(mob/user)
	var/mob/living/carbon/human/H = ishuman(target) ? target : null
	var/list/data = list(
		"name" = target.name,
		"is_human" = !!H,
		"dead" = target.stat == DEAD,
		"health" = round(target.health, 0.1),
		"max_health" = target.maxHealth,
		"brute" = round(target.getBruteLoss(), 0.1),
		"burn" = round(target.getFireLoss(), 0.1),
		"toxin" = round(target.getToxLoss(), 0.1),
		"oxy" = round(target.getOxyLoss(), 0.1),
		"wounds" = wound_rows(),
	)
	if(H)
		data["blood_volume"] = round(H.blood_volume, 0.1)
		data["bleed_rate"] = round(H.get_bleed_rate(), 0.01)
		data["bodyparts"] = bodypart_rows(H)
	return data

/datum/heal_panel/proc/bodypart_rows(mob/living/carbon/human/H)
	var/list/rows = list()
	for(var/obj/item/bodypart/BP as anything in H.bodyparts)
		rows += list(list(
			"ref" = REF(BP),
			"name" = BP.name,
			"prosthetic" = BP.status == BODYPART_ROBOTIC,
			"brute" = round(BP.brute_dam, 0.1),
			"burn" = round(BP.burn_dam, 0.1),
			"bleed" = BP.get_bleed_rate(),
		))
	return rows

/datum/heal_panel/proc/wound_rows()
	var/list/rows = list()
	for(var/datum/wound/W as anything in target.get_wounds())
		if(!W)
			continue
		rows += list(list(
			"ref" = REF(W),
			"limb" = W.bodypart_owner?.name,
			"name" = W.name,
			"whp" = isnull(W.whp) ? null : round(W.whp, 0.1),
			"bleed" = round(W.bleed_rate, 0.01),
			"severity" = W.severity,
			"pain" = round(W.woundpain, 0.1),
			"sewn" = W.is_sewn(),
		))
	return rows

/datum/heal_panel/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	var/mob/user = ui.user
	switch(action)
		if("full_heal")
			target.fully_heal(admin_revive = TRUE)
			message_admins("[key_name_admin(user)] fully healed [key_name_admin(target)].")
			target.log_message("was fully healed by [key_name(user)] via the heal panel", LOG_ADMIN)
			return TRUE
		if("revive")
			target.revive(full_heal = FALSE, admin_revive = TRUE)
			message_admins("[key_name_admin(user)] revived [key_name_admin(target)].")
			target.log_message("was revived by [key_name(user)] via the heal panel", LOG_ADMIN)
			return TRUE
		if("modify_organs")
			if(iscarbon(target))
				user.client?.manipulate_organs(target)
			return TRUE
		if("adjust_blood")
			var/amount = text2num(params["amount"])
			if(!ishuman(target) || isnull(amount))
				return FALSE
			set_blood(user, target.blood_volume + amount)
			return TRUE
		if("set_blood")
			var/amount = text2num(params["value"])
			if(!ishuman(target) || isnull(amount))
				return FALSE
			set_blood(user, amount)
			return TRUE
		if("set_damage")
			return set_damage(user, params["damage_type"], text2num(params["value"]))
		if("set_limb_damage")
			var/obj/item/bodypart/BP = find_bodypart(params["bodypart"])
			if(!BP)
				return FALSE
			return set_limb_damage(user, BP, params["damage_type"], text2num(params["value"]))
		if("heal_limb")
			var/obj/item/bodypart/BP = find_bodypart(params["bodypart"])
			if(!BP)
				return FALSE
			target.log_message("had [BP.name] healed from [BP.brute_dam] brute and [BP.burn_dam] burn by [key_name(user)] via the heal panel", LOG_ADMIN)
			BP.brute_dam = 0
			BP.burn_dam = 0
			BP.update_limb()
			message_admins("[key_name_admin(user)] healed [BP.name] on [key_name_admin(target)].")
			return TRUE
		if("add_wound")
			var/obj/item/bodypart/BP = find_bodypart(params["bodypart"])
			if(!BP)
				return FALSE
			add_wound(user, BP)
			return TRUE
		if("remove_limb")
			var/obj/item/bodypart/BP = find_bodypart(params["bodypart"])
			if(!BP)
				return FALSE
			remove_limb(user, BP)
			return TRUE
		if("remove_wound")
			var/datum/wound/W = locate(params["wound"])
			if(!istype(W) || !(W in target.get_wounds()))
				return FALSE
			var/obj/item/bodypart/BP = W.bodypart_owner
			if(!BP)
				return FALSE
			BP.remove_wound(W)
			message_admins("[key_name_admin(user)] removed wound [W.name] from [key_name_admin(target)].")
			target.log_message("had a [W.name] wound removed from [BP.name] by [key_name(user)] via the heal panel", LOG_ADMIN)
			return TRUE

/datum/heal_panel/proc/find_bodypart(ref)
	var/mob/living/carbon/human/H = ishuman(target) ? target : null
	if(!H)
		return
	var/obj/item/bodypart/BP = locate(ref)
	if(!istype(BP) || !(BP in H.bodyparts))
		return
	return BP

/datum/heal_panel/proc/set_blood(mob/user, amount)
	var/old = target.blood_volume
	target.blood_volume = clamp(amount, 0, BLOOD_VOLUME_MAXIMUM)
	message_admins("[key_name_admin(user)] set [key_name_admin(target)]'s blood volume to [target.blood_volume].")
	target.log_message("had blood volume changed from [old] to [target.blood_volume] by [key_name(user)] via the heal panel", LOG_ADMIN)

/datum/heal_panel/proc/set_damage(mob/user, damage_type, value)
	if(isnull(value))
		return FALSE
	value = max(0, value)
	var/old_value
	switch(damage_type)
		if("brute")
			if(ishuman(target))
				return FALSE
			old_value = target.getBruteLoss()
			target.adjustBruteLoss(value - old_value)
		if("burn")
			if(ishuman(target))
				return FALSE
			old_value = target.getFireLoss()
			target.adjustFireLoss(value - old_value)
		if("toxin")
			old_value = target.getToxLoss()
			target.setToxLoss(value)
		if("oxy")
			old_value = target.getOxyLoss()
			target.setOxyLoss(value)
		else
			return FALSE
	message_admins("[key_name_admin(user)] set [damage_type] damage to [value] on [key_name_admin(target)].")
	target.log_message("had [damage_type] damage set from [old_value] to [value] by [key_name(user)] via the heal panel", LOG_ADMIN)
	return TRUE

/datum/heal_panel/proc/set_limb_damage(mob/user, obj/item/bodypart/BP, damage_type, value)
	if(isnull(value))
		return FALSE
	value = max(0, value)
	var/old_value
	switch(damage_type)
		if("brute")
			old_value = BP.brute_dam
			BP.brute_dam = value
		if("burn")
			old_value = BP.burn_dam
			BP.burn_dam = value
		else
			return FALSE
	BP.update_limb()
	message_admins("[key_name_admin(user)] set [BP.name] [damage_type] damage to [value] on [key_name_admin(target)].")
	target.log_message("had [BP.name] [damage_type] damage set from [old_value] to [value] by [key_name(user)] via the heal panel", LOG_ADMIN)
	return TRUE

/datum/heal_panel/proc/add_wound(mob/user, obj/item/bodypart/BP)
	var/static/list/wound_types = list(
		"Fracture" = /datum/wound/fracture,
		"Slash" = /datum/wound/slash,
		"Puncture" = /datum/wound/puncture,
		"Bruise" = /datum/wound/bruise,
		"Artery" = /datum/wound/artery,
		"Integrity" = /datum/wound/integrity,
		"Bite" = /datum/wound/bite,
		"Dislocation" = /datum/wound/dislocation,
	)
	var/wound_choice = tgui_input_list(user, "Select wound type:", "Add Wound", wound_types)
	if(!wound_choice || QDELETED(src) || QDELETED(BP))
		return
	var/wound_path = wound_types[wound_choice]
	switch(wound_choice)
		if("Fracture")
			if(BP.body_zone == BODY_ZONE_HEAD)
				wound_path = /datum/wound/fracture/head
			else if(BP.body_zone == BODY_ZONE_CHEST)
				wound_path = /datum/wound/fracture/chest
		if("Artery")
			if(BP.body_zone == BODY_ZONE_HEAD)
				wound_path = /datum/wound/artery/neck
			else if(BP.body_zone == BODY_ZONE_CHEST)
				wound_path = /datum/wound/artery/chest
		if("Integrity")
			if(BP.body_zone == BODY_ZONE_HEAD)
				wound_path = /datum/wound/integrity/neck
			else if(BP.body_zone == BODY_ZONE_CHEST)
				wound_path = /datum/wound/integrity/chest
		if("Dislocation")
			if(BP.body_zone == BODY_ZONE_HEAD)
				wound_path = /datum/wound/dislocation/neck

	var/datum/wound/base_wound = wound_path
	var/base_name = initial(base_wound.name)
	var/list/wound_subtypes = list()
	for(var/datum/wound/subtype as anything in subtypesof(wound_path))
		var/subtype_name = initial(subtype.name)
		if(subtype_name && subtype_name != base_name)
			wound_subtypes[subtype_name] = subtype
	if(length(wound_subtypes))
		var/subtype_choice = tgui_input_list(user, "Select wound severity:", "Wound Tier", wound_subtypes)
		if(!subtype_choice || QDELETED(src) || QDELETED(BP))
			return
		wound_path = wound_subtypes[subtype_choice]

	BP.add_wound(wound_path)
	var/datum/wound/applied_wound = wound_path
	var/wound_display_name = initial(applied_wound.name)
	message_admins("[key_name_admin(user)] added [wound_display_name] wound to [BP.name] on [key_name_admin(target)].")
	target.log_message("had a [wound_display_name] wound ([wound_path]) added to [BP.name] by [key_name(user)] via the heal panel", LOG_ADMIN)

/datum/heal_panel/proc/remove_limb(mob/user, obj/item/bodypart/BP)
	if(BP.body_zone == BODY_ZONE_CHEST)
		var/confirm = tgui_alert(user, "Removing the chest will gib [target.name], leaving behind all body parts except the chest. Continue?", "Gib Mob", list("Yes", "Cancel"))
		if(confirm != "Yes" || QDELETED(src) || QDELETED(BP))
			return
		message_admins("[key_name_admin(user)] gibbed [key_name_admin(target)] by removing the chest.")
		target.log_message("was gibbed by [key_name(user)] removing their chest via the heal panel", LOG_ADMIN)
		target.gib(no_brain = FALSE, no_organs = FALSE, no_bodyparts = FALSE)
		return

	var/removal_type = tgui_alert(user, "How to remove [BP.name]?", "Remove Bodypart", list("Chop", "Safely Amputate", "Cancel"))
	if(QDELETED(src) || QDELETED(BP))
		return
	switch(removal_type)
		if("Chop")
			if(BP.body_zone == BODY_ZONE_HEAD)
				BP.drop_limb()
			else
				BP.dismember(skip_checks = TRUE)
			message_admins("[key_name_admin(user)] chopped off [BP.name] from [key_name_admin(target)].")
			target.log_message("had [BP.name] chopped off by [key_name(user)] via the heal panel", LOG_ADMIN)
		if("Safely Amputate")
			BP.drop_limb()
			message_admins("[key_name_admin(user)] safely amputated [BP.name] from [key_name_admin(target)].")
			target.log_message("had [BP.name] safely amputated by [key_name(user)] via the heal panel", LOG_ADMIN)
