/mob/living/carbon/human/proc/select_skeleton_features(with_body = FALSE, list/questions = list(), name_role)
	var/list/valid_skulls = list("Human" = null)
	for(var/skull_path in subtypesof(/datum/sprite_accessory/snout/skeleton))
		var/datum/sprite_accessory/skull = new skull_path()
		valid_skulls[skull.name] = skull_path

	var/list/valid_tails = list("none" = "none")
	for(var/tail_path in subtypesof(/datum/sprite_accessory/tail/skeleton))
		var/datum/sprite_accessory/tail/T = new tail_path()
		valid_tails[T.name] = tail_path

	var/list/body_types = list("Masculine" = MALE, "Feminine" = FEMALE)

	var/list/current = list(
		"Pronouns" = pronouns,
		"Body Type" = (gender == FEMALE) ? "Feminine" : "Masculine",
		"Skull" = "Human",
		"Tail" = "none",
	)
	var/obj/item/bodypart/head/head = get_bodypart(BODY_ZONE_HEAD)
	var/datum/bodypart_feature/accessory/current_skull = head ? (locate(/datum/bodypart_feature/accessory) in head.bodypart_features) : null
	for(var/skull_name in valid_skulls)
		if(current_skull && valid_skulls[skull_name] == current_skull.accessory_type)
			current["Skull"] = skull_name
	var/obj/item/organ/tail/tail_organ = getorganslot(ORGAN_SLOT_TAIL)
	for(var/tail_name in valid_tails)
		if(tail_organ && valid_tails[tail_name] == tail_organ.accessory_type)
			current["Tail"] = tail_name

	var/list/validators
	if(name_role)
		questions.Insert(1, "Name")
		questions["Name"] = MAX_NAME_LEN
		validators = list("Name" = CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(chosen_name_error)))
	if(with_body)
		questions["Pronouns"] = GLOB.pronouns_list
		questions["Body Type"] = body_types
	if(head)
		questions["Skull"] = valid_skulls
	questions["Tail"] = valid_tails

	var/list/answers = tgui_input_choices(src, "Choose your features.", "Skeleton", questions, null, current, validators)
	if(!answers || QDELETED(src))
		return null

	if(name_role)
		var/old_name = real_name
		begin_rename()
		real_name = reject_bad_name(html_decode(answers["Name"]))
		register_chosen_name(old_name, name_role)
	if(with_body)
		pronouns = answers["Pronouns"]
		gender = body_types[answers["Body Type"]]

	head = get_bodypart(BODY_ZONE_HEAD)
	if(head && answers["Skull"] && answers["Skull"] != current["Skull"])
		for(var/datum/bodypart_feature/accessory/old_acc in head.bodypart_features)
			head.remove_bodypart_feature(old_acc)
			break

		if(answers["Skull"] != "Human")
			var/datum/bodypart_feature/accessory/new_acc = new()
			new_acc.set_accessory_type(valid_skulls[answers["Skull"]], "#FFFFFF", src)
			var/datum/sprite_accessory/SA = SPRITE_ACCESSORY(new_acc.accessory_type)
			if(SA)
				new_acc.accessory_colors = SA.get_default_colors(color_key_source_list_from_carbon(src))
			head.add_bodypart_feature(new_acc)

	if(answers["Tail"] != current["Tail"])
		tail_organ = getorganslot(ORGAN_SLOT_TAIL)
		if(answers["Tail"] == "none")
			if(tail_organ)
				tail_organ.Remove(src)
				qdel(tail_organ)
		else
			if(!tail_organ)
				tail_organ = new /obj/item/organ/tail/anthro()
				tail_organ.Insert(src, TRUE, FALSE)
			tail_organ.accessory_type = valid_tails[answers["Tail"]]
			var/datum/sprite_accessory/tail/tail_type = SPRITE_ACCESSORY(tail_organ.accessory_type)
			tail_organ.accessory_colors = tail_type.get_default_colors(color_key_source_list_from_carbon(src))

	if(with_body)
		regenerate_icons()
	else
		update_hair()
		update_body()
		update_body_parts()
	return answers
