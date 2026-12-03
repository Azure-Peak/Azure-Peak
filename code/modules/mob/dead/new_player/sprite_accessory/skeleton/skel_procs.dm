/mob/living/carbon/human/proc/select_skeleton_features(with_body = FALSE, list/questions = list(), name_role)
	var/datum/skeleton_features/features = new(src, with_body, name_role)
	var/list/defaults = list()
	var/list/validators = list()
	features.add_questions(questions, defaults, validators)
	var/list/answers = tgui_input_choices(src, "Choose your features.", "Skeleton", questions, null, defaults, validators)
	if(!answers || QDELETED(src))
		return null
	features.apply(src, answers)
	return answers

/datum/skeleton_features
	var/with_body
	var/name_role
	var/has_head
	var/list/valid_skulls = list("Human" = null)
	var/list/valid_tails = list("none" = "none")
	var/static/list/body_types = list("Masculine" = MALE, "Feminine" = FEMALE)
	var/list/current
	var/current_name

/datum/skeleton_features/New(mob/living/carbon/human/H, with_body = FALSE, name_role)
	src.with_body = with_body
	src.name_role = name_role
	current_name = H.real_name
	for(var/skull_path in subtypesof(/datum/sprite_accessory/snout/skeleton))
		var/datum/sprite_accessory/skull = new skull_path()
		valid_skulls[skull.name] = skull_path

	for(var/tail_path in subtypesof(/datum/sprite_accessory/tail/skeleton))
		var/datum/sprite_accessory/tail/T = new tail_path()
		valid_tails[T.name] = tail_path

	current = list(
		"Pronouns" = H.pronouns,
		"Body Type" = (H.gender == FEMALE) ? "Feminine" : "Masculine",
		"Skull" = "Human",
		"Tail" = "none",
	)
	var/obj/item/bodypart/head/head = H.get_bodypart(BODY_ZONE_HEAD)
	has_head = !!head
	var/datum/bodypart_feature/accessory/current_skull = head ? (locate(/datum/bodypart_feature/accessory) in head.bodypart_features) : null
	for(var/skull_name in valid_skulls)
		if(current_skull && valid_skulls[skull_name] == current_skull.accessory_type)
			current["Skull"] = skull_name
	var/obj/item/organ/tail/tail_organ = H.getorganslot(ORGAN_SLOT_TAIL)
	for(var/tail_name in valid_tails)
		if(tail_organ && valid_tails[tail_name] == tail_organ.accessory_type)
			current["Tail"] = tail_name

/datum/skeleton_features/proc/add_questions(list/questions, list/defaults, list/validators)
	if(name_role)
		questions.Insert(1, "Name")
		questions["Name"] = MAX_NAME_LEN
		defaults["Name"] = current_name
		validators["Name"] = CALLBACK(src, PROC_REF(name_error))
	if(with_body)
		questions["Pronouns"] = GLOB.pronouns_list
		questions["Body Type"] = body_types
	if(has_head)
		questions["Skull"] = valid_skulls
	questions["Tail"] = valid_tails
	for(var/question in current)
		defaults[question] = current[question]

/datum/skeleton_features/proc/name_error(new_name)
	if(new_name == current_name)
		return null
	return chosen_name_error(new_name)

/datum/skeleton_features/proc/apply(mob/living/carbon/human/H, list/answers)
	if(!answers || QDELETED(H))
		return
	var/new_name = UNLINT(html_decode(answers["Name"]))
	if(name_role && new_name && new_name != current_name)
		var/old_name = H.real_name
		H.begin_rename()
		H.real_name = reject_bad_name(new_name)
		H.register_chosen_name(old_name, name_role)
	if(with_body && ("Body Type" in answers))
		H.pronouns = answers["Pronouns"]
		H.gender = body_types[answers["Body Type"]]

	var/obj/item/bodypart/head/head = H.get_bodypart(BODY_ZONE_HEAD)
	if(head && answers["Skull"] && answers["Skull"] != current["Skull"])
		for(var/datum/bodypart_feature/accessory/old_acc in head.bodypart_features)
			head.remove_bodypart_feature(old_acc)
			break

		if(answers["Skull"] != "Human")
			var/datum/bodypart_feature/accessory/new_acc = new()
			new_acc.set_accessory_type(valid_skulls[answers["Skull"]], "#FFFFFF", H)
			var/datum/sprite_accessory/SA = SPRITE_ACCESSORY(new_acc.accessory_type)
			if(SA)
				new_acc.accessory_colors = SA.get_default_colors(color_key_source_list_from_carbon(H))
			head.add_bodypart_feature(new_acc)

	if(("Tail" in answers) && answers["Tail"] != current["Tail"])
		var/obj/item/organ/tail/tail_organ = H.getorganslot(ORGAN_SLOT_TAIL)
		if(answers["Tail"] == "none")
			if(tail_organ)
				tail_organ.Remove(H)
				qdel(tail_organ)
		else
			if(!tail_organ)
				tail_organ = new /obj/item/organ/tail/anthro()
				tail_organ.Insert(H, TRUE, FALSE)
			tail_organ.accessory_type = valid_tails[answers["Tail"]]
			var/datum/sprite_accessory/tail/tail_type = SPRITE_ACCESSORY(tail_organ.accessory_type)
			tail_organ.accessory_colors = tail_type.get_default_colors(color_key_source_list_from_carbon(H))

	if(with_body)
		H.regenerate_icons()
	else
		H.update_hair()
		H.update_body()
		H.update_body_parts()
