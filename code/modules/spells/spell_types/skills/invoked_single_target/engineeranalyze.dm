/obj/effect/proc_holder/spell/invoked/engineeranalyze
	name = "Analyze"
	desc = "Examine a structure's details."
	overlay_state = "goggles"
	releasedrain = 1
	chargedrain = 0
	chargetime = 0
	range = 2
	warnie = "sydwarning"
	movement_interrupt = FALSE
	sound = 'sound/magic/diagnose.ogg'
	action_icon = 'icons/mob/actions/engineer_skills.dmi'
	overlay_icon = 'icons/mob/actions/engineer_skills.dmi'
	invocation_type = "none"
	associated_skill = /datum/skill/magic/arcane
	antimagic_allowed = TRUE
	recharge_time = 2 SECONDS //very stupidly simple spell
	miracle = FALSE
	devotion_cost = 0 //come on, this is very basic

/obj/effect/proc_holder/spell/invoked/engineeranalyze/cast(list/targets, mob/living/user)
	var/healthpercent
	//see the health of a structure, hopefully to be used for repairs or tracking down connected redstone structures
	if(isstructure(targets[1]))
		var/obj/structure/analyzedstructure = targets[1]
		var/list/examination = list("<span class='info'>[EXAMINE_SEPARATOR]")
		examination += "☼ ANALYZING: [capitalize(analyzedstructure.name)] "
		if (length(analyzedstructure.desc) > 1)
			examination += "☼ Description: [capitalize(analyzedstructure.desc)] "
		if (analyzedstructure.max_integrity == 0)
			examination += "☼ Integrity: INDESTRUCTIBLE"
		else
			healthpercent = (analyzedstructure.obj_integrity/analyzedstructure.max_integrity) * 100
			examination += "☼ Integrity: [healthpercent]% ([analyzedstructure.obj_integrity]/[analyzedstructure.max_integrity]) "
		if(analyzedstructure.redstone_structure)
			if(analyzedstructure.redstone_attached.len > 0)
				examination += "☼ ATTACHED STRUCTURES "
				for(var/obj/structure/attachedstructures in analyzedstructure.redstone_attached)
					examination += "	- [attachedstructures.name] "
			else
				examination += "☼ NO ATTACHED STRUCTURES"
		examination += "[EXAMINE_SEPARATOR]</span>"
		to_chat(user, examination.Join("\n"))
		return examination

	//see the health of a wall, I hope this can be used for repair options in the future
	if(isturf(targets[1]) && istype(targets[1], /turf/closed/wall/))
		var/turf/closed/wall/analyzeturf = targets[1]
		var/list/examination = list("<span class='info'>[EXAMINE_SEPARATOR]")
		examination += "☼ ANALYZING: [capitalize(analyzeturf.name)] "
		if (length(analyzeturf.desc) > 1)
			examination += "☼ Description: [capitalize(analyzeturf.desc)] "
		if (analyzeturf.max_integrity == 0)
			examination += "☼ Integrity: INDESTRUCTIBLE"
		else
			healthpercent = (analyzeturf.turf_integrity/analyzeturf.max_integrity) * 100
			examination += "☼ Integrity: [healthpercent]% ([analyzeturf.turf_integrity]/[analyzeturf.max_integrity]) "
		examination += "[EXAMINE_SEPARATOR]</span>"
		to_chat(user, examination.Join("\n"))
		return examination
	//engineers can check constructs for injuries
	var/advanced = FALSE
	if (user.get_skill_level(/datum/skill/craft/engineering) >= 4) //a good engineer can perform a more thorough check
		advanced = TRUE
	if(ishuman(targets[1]) && (is_species(targets[1], /datum/species/construct)||is_species(targets[1], /datum/species/construct/metal)))
		var/mob/living/carbon/human/human_target = targets[1]
		human_target.check_for_injuries(user, advanced)
		return TRUE
	else if(ishuman(targets[1])) //the target is a non-construct human, let's check if they have any prosthetics
		var/mob/living/carbon/human/nonconstruct_target = targets[1]
		var/robotic = FALSE
		for(var/obj/item/bodypart/BP in nonconstruct_target.bodyparts)
			if(!BP || QDELETED(BP))
				continue
			if(BP.status == BODYPART_ROBOTIC)
				robotic = TRUE
				var/list/examination = list("<span class='info'>[EXAMINE_SEPARATOR]")
				examination += "☼ ANALYZING: [BP.name] "
				examination += "☼ Description: [BP.desc] "
				examination += BP.check_for_injuries(user, advanced)
				examination += "[EXAMINE_SEPARATOR]</span>"
				to_chat(user, examination.Join("\n"))
		return robotic
	revert_cast()
	return FALSE
