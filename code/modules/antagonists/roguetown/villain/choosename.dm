/mob/living/carbon/human/proc/choose_name_popup(input)
	if(QDELETED(src))
		return
	var/old_name = real_name
	if(!stat)
		begin_rename()
		var/begin_time = world.time
		var/new_name = input(src, "What should your [input] name be?", "MASK")
		if(world.time > begin_time + 180 SECONDS)
			to_chat(src, "<font color='red'>You waited too long.</font>")
			return
		var/error = chosen_name_error(new_name)
		if(error)
			to_chat(src, "<font color='red'>[error]</font>")
			return
		real_name = reject_bad_name(new_name)
	register_chosen_name(old_name, input)

/mob/living/carbon/human/proc/begin_rename()
	if(job)
		var/datum/job/j = SSjob.GetJob(job)
		if(!j.antag_job)
			j.current_positions--
	mob_timers["mirrortime"] = world.time

/proc/chosen_name_error(new_name)
	var/clean_name = reject_bad_name(new_name)
	if(!clean_name)
		return "Invalid name. Your name should be at least 2 and at most [MAX_NAME_LEN] characters long. It may only contain the characters A-Z, a-z, -, ', . and ,."
	if(clean_name in GLOB.chosen_names)
		return "The name is taken."

/proc/chosen_name_change_error(current_name, new_name)
	if(new_name == current_name)
		return null
	return chosen_name_error(new_name)

/mob/living/carbon/human/proc/apply_chosen_name(new_name, name_role)
	var/old_name = real_name
	begin_rename()
	if(new_name && new_name != old_name)
		real_name = reject_bad_name(new_name)
	register_chosen_name(old_name, name_role)

/mob/living/carbon/human/proc/register_chosen_name(old_name, input)
	GLOB.chosen_names -= old_name
	GLOB.chosen_names += real_name
	if(mind.special_role == "Lich")
		mind.current.faction += "[real_name]_faction"

	mind.name = real_name
	var/fakekey = ckey
	if(ckey in GLOB.anonymize)
		fakekey = get_fake_key(ckey)
	GLOB.character_list[mobid] = "[fakekey] was [real_name] ([input])<BR>"
	if(GLOB.character_ckey_list[old_name])
		GLOB.character_ckey_list -= old_name
	GLOB.character_ckey_list[real_name] = ckey
	log_character("[ckey] - [real_name] - [input]")
	log_manifest(ckey,mind,src,latejoin = TRUE)
	for(var/datum/antagonist/A as anything in mind.antag_datums)
		A.after_name_change()
