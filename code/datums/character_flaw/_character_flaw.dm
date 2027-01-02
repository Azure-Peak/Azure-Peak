GLOBAL_LIST_INIT(character_flaws_singletons, build_character_flaws())

/proc/build_character_flaws()
	. = list()

	for(var/datum/charflaw/C as anything in subtypesof(/datum/charflaw))
		if(IS_ABSTRACT(C))
			continue
		.[C] = new C()

GLOBAL_LIST_INIT(averse_factions, list(
	"Courtiers & Nobility" = (COURTIERS | NOBLEMEN),
	"Inquisition" = INQUISITION,
	"Burghers" = BURGHERS,
	"Azurian Trading Company" = ATC,
	"Retinue" = RETINUE,
	"Garrison" = GARRISON,
	"Churchmen" = CHURCHMEN,
	"Peasants" = PEASANTS,
	"Wanderers" = WANDERERS,
	"Everyone" = (COURTIERS | NOBLEMEN | INQUISITION | BURGHERS | ATC | RETINUE | GARRISON | CHURCHMEN | PEASANTS | WANDERERS | SIDEFOLK | ANTAGONIST)
))

/datum/charflaw
	abstract_type = /datum/charflaw
	var/name
	var/desc
	var/ui_fa_icon = null // FontAwesome icon to use in the pref menu, null gives a question mark
	var/ephemeral = FALSE // This flaw is currently disabled and will not process
	var/needs_extra_vice = FALSE
	/// For voyeur vice examines only. Format is "[name] is " + this + "...", leave blank to use the flaw's name.
	/// Intended for addiction types only.
	var/voyeur_descriptor
	var/list/restricted_species = list()
	var/max_choices = 0
	var/list/extra_choices = list()

/datum/charflaw/proc/get_picked_choices(mob/user)
	var/list/all_choices = user?.client?.prefs?.charflaw_choices
	return LAZYACCESS(all_choices, type)

/// Constant UI data for TGUI to display these in the prefs menu
/datum/charflaw/proc/constant_ui_data()
	var/list/data = list(
		"name" = name,
		"desc" = desc,
		"icon" = ui_fa_icon,
		"needs_extra_vice" = needs_extra_vice,
		"restricted_species" = null
	)

	var/list/restricted_species_data = list()
	for(var/datum/species/S as anything in restricted_species)
		UNTYPED_LIST_ADD(restricted_species_data, S::name)
	data["restricted_species"] = restricted_species_data

	return data

/datum/charflaw/proc/on_mob_creation(mob/user)
	return

/datum/charflaw/proc/apply_post_equipment(mob/user)
	return

/datum/charflaw/proc/flaw_on_life(mob/user)
	return

/datum/charflaw/proc/apply_body(mob/living/carbon/human/H)
	return

/mob/proc/has_flaw(flaw)
	return

/mob/living/carbon/human/has_flaw(flaw)
	if(!flaw)
		return FALSE

	for(var/datum/charflaw/cf in charflaws)
		if(istype(cf, flaw))
			return TRUE

	return FALSE

/mob/proc/get_flaw()
	return

/mob/living/carbon/human/get_flaw(flaw_type)
	if(!flaw_type)
		return charflaws.len > 0 ? charflaws[1] : null
	for(var/datum/charflaw/cf in charflaws)
		if(istype(cf, flaw_type))
			return cf
	return null

/datum/charflaw/noflaw
	name = "Flawless (No Passive TRI Gain)"
	desc = "I'm untempted by even the simplest vices. Am I riding the high of my latest TRIUMPH, or am I simply a rarity amongst rarities?"
	ui_fa_icon = "face-laugh-beam"

/datum/charflaw/randflaw
	name = "Random"
	desc = "A chance for a random flaw."
	ui_fa_icon = "dice"

/datum/charflaw/randflaw/apply_post_equipment(mob/user)
	var/mob/living/carbon/human/target = user

	var/list/cf_list = GLOB.character_flaws_singletons.Copy()
	for(var/cf_path in cf_list)
		if(cf_path == type || cf_path == /datum/charflaw/noflaw)
			cf_list -= cf_path
			continue

		var/datum/charflaw/cf = cf_list[cf_path]
		var/mob/living/carbon/human/H = user
		if(length(cf.restricted_species) && (H.dna.species.type in cf.restricted_species))
			cf_list -= cf_path
		if(cf.needs_extra_vice) // difficulty flaws require a deliberate extra vice - never resolve into one at random
			cf_list -= cf_path

	var/datum/job/mob_job = null
	if(target.mind?.assigned_role)
		mob_job = SSjob.GetJob(target.mind.assigned_role)

	if(mob_job && mob_job.vice_restrictions)
		for(var/cf_path in cf_list)
			if(cf_path in mob_job.vice_restrictions)
				cf_list -= cf_path

	var/datum/advclass/mob_advclass = target.mind?.picked_advclass
	if(!mob_advclass && target.advjob)
		mob_advclass = SSrole_class_handler.get_advclass_by_name(target.advjob)
	if(mob_advclass)
		var/list/current_vice_limits = mob_advclass.get_vice_limits(target)
		for(var/cf_path in cf_list)
			if(mob_advclass.is_vice_limited(cf_path, current_vice_limits))
				cf_list -= cf_path

	var/chosen_type = pick_n_take(cf_list)

	if(chosen_type)
		var/datum/charflaw/added_flaw = new chosen_type()
		target.charflaws.Add(added_flaw)
		added_flaw.on_mob_creation(target)
		to_chat(target, span_notice("A random vice has taken root: <b>[added_flaw.name]</b>."))
		if(added_flaw.desc)
			to_chat(target, span_info(added_flaw.desc))

	target.charflaws.Remove(src)
	QDEL_NULL(src)

/datum/charflaw/badsight
	name = "Bad Eyesight"
	desc = "I need spectacles to see normally from my years spent reading books."
	ui_fa_icon = "glasses"
	max_choices = 1
	extra_choices = list(
		"Spectacles" = /obj/item/clothing/mask/rogue/spectacles,
		"Thin Spectacles" = /obj/item/clothing/mask/rogue/spectacles/thin,
		"Fancy Spectacles" = /obj/item/clothing/mask/rogue/spectacles/fancy,
		"Fancy Tinted Spectacles" = /obj/item/clothing/mask/rogue/spectacles/fancy/dark,
		"Silver Monocle" = /obj/item/clothing/mask/rogue/spectacles/monocle,
		"Smokey Onyxa Spectacles" = /obj/item/clothing/mask/rogue/spectacles/sglasses,
	)

/datum/charflaw/badsight/flaw_on_life(mob/user)
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/H = user
	if(H.wear_mask || H.head)
		if(isclothing(H.wear_mask) || isclothing(H.head))
			if(istype(H.wear_mask, /obj/item/clothing/mask/rogue/spectacles))
				var/obj/item/I = H.wear_mask
				if(!I.obj_broken)
					return
			if(istype(H.head, /obj/item/clothing/mask/rogue/spectacles))
				var/obj/item/G = H.head
				if(!G.obj_broken)
					return
			// Naledi masks let us see properly if they have inlaid spectacles and if the mask is not broken
			if(istype(H.wear_mask, /obj/item/clothing/mask/rogue/lordmask/naledi))
				var/obj/item/clothing/mask/rogue/lordmask/naledi/M = H.wear_mask
				if(M.has_inlaid_spectacles && !M.obj_broken)
					return
			if(istype(H.head, /obj/item/clothing/mask/rogue/lordmask/naledi))
				var/obj/item/clothing/mask/rogue/lordmask/naledi/M = H.head
				if(M.has_inlaid_spectacles && !M.obj_broken)
					return
	H.blur_eyes(2)
	H.apply_status_effect(/datum/status_effect/debuff/badvision)

/datum/status_effect/debuff/badvision
	id = "badvision"
	alert_type = null
	effectedstats = list(STATKEY_PER = -20, STATKEY_SPD = -5)
	duration = 10 SECONDS

/datum/charflaw/badsight/on_mob_creation(mob/user)
	..()
	if(!ishuman(user))
		return
	// we don't seem to have a mind when on_mob_creation fires, so set up a timer to check when we probably will
	addtimer(CALLBACK(src, PROC_REF(apply_reading_skill), user), 5 SECONDS)

/datum/charflaw/badsight/proc/apply_reading_skill(mob/living/carbon/human/H)
	H.adjust_skillrank(/datum/skill/misc/reading, 1, TRUE)

/datum/charflaw/badsight/apply_post_equipment(mob/user)
	..()
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/H = user
	var/glasses_type = /obj/item/clothing/mask/rogue/spectacles
	var/list/picked = get_picked_choices(user)
	if(length(picked))
		glasses_type = extra_choices[picked[1]] || glasses_type
	if(!H.wear_mask)
		H.equip_to_slot_or_del(new glasses_type(H), SLOT_WEAR_MASK)
	else
		H.put_in_hands(new glasses_type(H))

/datum/charflaw/proc/get_nearby_humans(mob/user, range)
	. = list()
	for(var/mob/M in get_hearers_in_view(range, user, RECURSIVE_CONTENTS_CLIENT_MOBS))
		if(M == user)
			continue
		if(M.stat)
			continue
		var/mob/living/carbon/human/H = M
		if(istype(H) && H.dna.species)
			. += H
		var/obj/shapeshift_holder/S = locate(/obj/shapeshift_holder) in M
		if(S && ishuman(S.stored))
			H = S.stored
			if(H != user && H.dna.species)
				. += H

/datum/charflaw/finicky
	name = "Finicky"
	desc = "I don't like crowds. I don't like being alone, neither. There's a middle, isn't there?"
	ui_fa_icon = "triangle-exclamation"
	var/interval = 1 MINUTES
	var/is_active = FALSE
	var/next_check = 0

/datum/charflaw/finicky/flaw_on_life(mob/user)
	if(!user)
		return
	if(is_active)
		if(world.time > next_check)
			next_check = world.time + interval
			var/cnt = length(get_nearby_humans(user, 6))
			var/mob/living/carbon/P = user
			if(cnt > 3)
				P.add_stress(/datum/stressevent/crowd)
			else if(cnt == 0)
				P.add_stress(/datum/stressevent/nocrowd)
			else
				next_check = world.time + (interval * 6)	//we procced it successfully, so the delay is longer

/datum/charflaw/finicky/apply_post_equipment(mob/user)
	if(user.mind)
		is_active = TRUE

/datum/charflaw/lonely
	name = "Lonely"
	desc = "I just don't like being alone."
	ui_fa_icon = "square-person-confined"
	var/interval = 1 MINUTES
	var/severity_interval = 5 MINUTES
	var/stacks = 0
	var/is_active = FALSE
	var/next_check = 0
	var/next_severity = 0

/datum/charflaw/lonely/flaw_on_life(mob/user)
	if(!user)
		return
	if(is_active && user.stat == CONSCIOUS)
		if(world.time > next_check)
			next_check = world.time + interval
			var/mob/living/carbon/P = user
			if(length(get_nearby_humans(user, 7)) <= 0)
				handle_stacks(P)
			else
				reset_stacks(P)

/datum/charflaw/lonely/apply_post_equipment(mob/user)
	if(user.mind)
		is_active = TRUE

/datum/charflaw/lonely/proc/handle_stacks(mob/living/L)
	if(world.time > next_severity)
		stacks++
		next_severity = world.time + severity_interval
		switch(stacks)
			if(1)
				L.add_stress(/datum/stressevent/lonely_one)
			if(2)
				L.add_stress(/datum/stressevent/lonely_two)
			if(3)
				L.add_stress(/datum/stressevent/lonely_three)
			if(4)
				L.add_stress(/datum/stressevent/lonely_max)

/datum/charflaw/lonely/proc/reset_stacks(mob/living/L)
	if(stacks >= 2)
		to_chat(L, span_info("Oh thank [L.patron?.name]! A person!"))
	if(stacks > 1)
		L.remove_stress_list(list(/datum/stressevent/lonely_one, /datum/stressevent/lonely_two, /datum/stressevent/lonely_three, /datum/stressevent/lonely_max))
	stacks = 0

/datum/charflaw/clingy
	name = "Clingy"
	desc = "I like being close to people. Real close."
	ui_fa_icon = "user-group"
	var/next_check = 0
	var/interval = 1 MINUTES
	var/is_active = FALSE

/datum/charflaw/clingy/flaw_on_life(mob/user)
	if(!user)
		return
	if(is_active)
		if(world.time > next_check)
			next_check = world.time + interval
			var/cnt = 0
			var/distfound = FALSE
			for(var/mob/living/carbon/human/L in get_nearby_humans(user, 7)) // the distance check won't work if you're shapeshifted without some extra logic
				var/obj/shapeshift_holder/S = locate(/obj/shapeshift_holder) in L
				if(S && S.shape && S.stored)
					if(get_dist(S.shape, user) <= 1)
						distfound = TRUE
						user.remove_stress(/datum/stressevent/nopeople)
						break
					cnt++
				else
					var/dist = get_dist(L, user)
					if(dist <= 1)
						distfound = TRUE
						user.remove_stress(/datum/stressevent/nopeople)
						break
					if(L.dna.species)
						cnt++
				if(cnt >= 2)
					user.remove_stress(/datum/stressevent/nopeople)
					break
			var/mob/living/carbon/P = user
			if(cnt < 1 && !distfound)
				P.add_stress(/datum/stressevent/nopeople)
			else
				next_check = world.time + (interval * 6) //we procced it successfully, so the delay is longer

/datum/charflaw/clingy/apply_post_equipment(mob/user)
	if(user.mind)
		is_active = TRUE


/datum/charflaw/noeyer
	name = "Cyclops (R)"
	desc = "I lost my right eye long ago."
	ui_fa_icon = "eye-low-vision-flip"

/datum/charflaw/noeyer/on_mob_creation(mob/user)
	..()
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/H = user
	if(!H.wear_mask)
		H.equip_to_slot_or_del(new /obj/item/clothing/mask/rogue/eyepatch(H), SLOT_WEAR_MASK)
	apply_body(H)

/datum/charflaw/noeyer/apply_body(mob/living/carbon/human/H)
	var/obj/item/bodypart/head/head = H.get_bodypart(BODY_ZONE_HEAD)
	head?.add_wound(/datum/wound/facial/eyes/right/permanent)
	H.update_fov_angles()

/datum/charflaw/noeyel
	name = "Cyclops (L)"
	desc = "I lost my left eye long ago."
	ui_fa_icon = "eye-low-vision"

/datum/charflaw/noeyel/on_mob_creation(mob/user)
	..()
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/H = user
	if(!H.wear_mask)
		H.equip_to_slot_or_del(new /obj/item/clothing/mask/rogue/eyepatch/left(H), SLOT_WEAR_MASK)
	apply_body(H)

/datum/charflaw/noeyel/apply_body(mob/living/carbon/human/H)
	var/obj/item/bodypart/head/head = H.get_bodypart(BODY_ZONE_HEAD)
	head?.add_wound(/datum/wound/facial/eyes/left/permanent)
	H.update_fov_angles()

/datum/charflaw/noeyeall
	name = "Blindness"
	desc = "I lost both of my eyes long ago."
	ui_fa_icon = "eye-slash"

/datum/charflaw/noeyeall/on_mob_creation(mob/user)
	..()
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/H = user
	if(!H.wear_mask)
		H.equip_to_slot_or_del(new /obj/item/clothing/mask/rogue/blindfold(H), SLOT_WEAR_MASK)
	apply_body(H)

/datum/charflaw/noeyeall/apply_body(mob/living/carbon/human/H)
	H.overlay_fullscreen("blind_flaw", /atom/movable/screen/fullscreen/impaired, 2)
	ADD_TRAIT(H, TRAIT_NITEVISION, TRAIT_GENERIC)
	H.update_sight()

/datum/charflaw/colorblind
	name = "Colorblind"
	desc = "I was cursed with flawed eyesight from birth, and can't discern things others can. Incompatible with Night-eyed virtue."
	ui_fa_icon = "palette"

/datum/charflaw/colorblind/on_mob_creation(mob/user)
	..()
	apply_body(user)

/datum/charflaw/colorblind/apply_body(mob/living/carbon/human/H)
	H.add_client_colour(/datum/client_colour/monochrome)

/datum/charflaw/armor_break
	name = "Loose Straps"
	desc = "My armor never seems to fit quite right. It has a nasty habit of exploding off my body when under inordinate stress."
	ui_fa_icon = "shield-halved"
	needs_extra_vice = TRUE

/datum/charflaw/armor_break/on_mob_creation(mob/user)
	..()
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		ADD_TRAIT(H, TRAIT_ARMOR_BREAK, TRAIT_GENERIC)

/datum/charflaw/hunted
	name = "Hunted"
	desc = "Something in my past has made me a target. I'm always looking over my shoulder.	\
	\nTHIS IS A DIFFICULT FLAW, Gnolls DO-NOT NEED to ESCALATE against you if you have this vice. To reiterate: please expect \
	random attacks and-or potential round removal, even if not permanent."
	ui_fa_icon = "tooth"
	needs_extra_vice = TRUE
	var/logged = FALSE

/datum/charflaw/hunted/flaw_on_life(mob/user)
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/H = user
	if(logged == FALSE)
		if(H.name) // If you don't check this, the log entry wont have a name as flaw_on_life is checked at least once before the name is set.
			log_hunted("[H.ckey] playing as [H.name] had the hunted flaw by vice.")
			logged = TRUE

/datum/charflaw/hunted/apply_post_equipment(mob/user)
	..()
	if(!ishuman(user))
		return

/datum/charflaw/targeted
	name = "Targeted"
	desc = "Someone, somewhere, has offered up my name to the Bloodsworn of Graggar. \
	Assassins may seek my skin-and-soul to steal-and-bind." + span_artery("\nHaving this vice will add you to a list of targets hunted by a powerful \
	class. If they are successful in killing you, you may be round-removed for a time, though you will be recoverable if the assassin is slain and \
	their dagger is broken.") + span_danger("\nAssassins DO-NOT NEED to ESCALATE against you if you have this vice. To reiterate: please expect \
	random attacks and-or potential round removal, even if not permanent. You are still granted ERP protection.")
	ui_fa_icon = "crosshairs"
	needs_extra_vice = TRUE
	var/logged = FALSE

/datum/charflaw/targeted/flaw_on_life(mob/user)
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/H = user
	if(logged == FALSE)
		if(H.name) // If you don't check this, the log entry wont have a name as flaw_on_life is checked at least once before the name is set.
			log_hunted("[H.ckey] playing as [H.name] had the targeted flaw by vice.") // we log this in the same place as hunted because making a separate log for it would be silly
			logged = TRUE

/datum/charflaw/targeted/apply_post_equipment(mob/user)
	..()
	if(!ishuman(user))
		return

/datum/charflaw/unintelligible
	name = "Unintelligible"
	desc = "I cannot speak the common tongue!"
	ui_fa_icon = "language"

/datum/charflaw/unintelligible/on_mob_creation(mob/user)
	var/mob/living/carbon/human/recipient = user
	addtimer(CALLBACK(src, PROC_REF(unintelligible_apply), recipient), 5 SECONDS)

/datum/charflaw/unintelligible/proc/unintelligible_apply(mob/living/carbon/human/user)
	if(user.advsetup)
		addtimer(CALLBACK(src, PROC_REF(unintelligible_apply), user), 5 SECONDS)
		return
	user.remove_language(/datum/language/common)
	user.adjust_skillrank(/datum/skill/misc/reading, -6, TRUE)

/datum/charflaw/greedy
	name = "Greedy"
	desc = "I can't get enough of mammons, I need more and more! I've also become good at knowing how much things are worth"
	ui_fa_icon = "sack-dollar"
	var/last_checked_mammons = 0
	var/required_mammons = 0
	var/next_mammon_increase = 0
	var/last_passed_check = 0
	var/first_tick = FALSE
	var/extra_increment_value = 0
	var/satisfied = FALSE

/datum/charflaw/greedy/on_mob_creation(mob/user)
	next_mammon_increase = world.time + rand(15 MINUTES, 25 MINUTES)
	last_passed_check = world.time
	ADD_TRAIT(user, TRAIT_SEEPRICES_SHITTY, "[type]")

/datum/charflaw/greedy/flaw_on_life(mob/user)
	if(!first_tick)
		determine_starting_mammons(user)
		first_tick = TRUE
		return
	if(world.time >= next_mammon_increase)
		mammon_increase(user)
	mammon_check(user)

/datum/charflaw/greedy/proc/determine_starting_mammons(mob/living/carbon/human/user)
	var/starting_mammons = get_mammons_in_atom(user)
	required_mammons = round(starting_mammons * 0.7)
	extra_increment_value = round(starting_mammons * 0.15)

/datum/charflaw/greedy/proc/mammon_increase(mob/living/carbon/human/user)
	if(last_passed_check + (50 MINUTES) < world.time) //If we spend a REALLY long time without being able to satisfy, then pity downgrade
		required_mammons -= rand(10, 20)
		to_chat(user, span_blue("Maybe a little less mammons is enough..."))
	else
		required_mammons += rand(25, 35) + extra_increment_value
	required_mammons = min(required_mammons, 250) //Cap at 250 coins maximum
	next_mammon_increase = world.time + rand(35 MINUTES, 40 MINUTES)
	var/current_mammons = get_mammons_in_atom(user)
	if(current_mammons >= required_mammons)
		to_chat(user, span_blue("I'm quite happy with the amount of mammons I have..."))
	else
		to_chat(user, span_boldwarning("I need more mammons, what I have is not enough..."))

	last_checked_mammons = current_mammons

/datum/charflaw/greedy/proc/mammon_check(mob/living/carbon/human/user)
	var/new_mammon_amount = get_mammons_in_atom(user)
	var/ascending = (new_mammon_amount > last_checked_mammons)

	var/do_update_msg = TRUE
	if(new_mammon_amount >= required_mammons)
		// Feel better
		last_passed_check = world.time
		if(!satisfied)
			satisfied = TRUE
			if(user.has_stress_event(/datum/stressevent/vice))
				to_chat(user, span_blue("[new_mammon_amount] mammons... That's more like it.."))
				if(!has_other_unsated_vice(user))
					user.remove_stress(/datum/stressevent/vice)
			user.remove_status_effect(/datum/status_effect/debuff/addiction)
		do_update_msg = FALSE
	else
		// Feel bad
		satisfied = FALSE
		user.add_stress(/datum/stressevent/vice)
		user.apply_status_effect(/datum/status_effect/debuff/addiction)

	if(new_mammon_amount == last_checked_mammons)
		do_update_msg = FALSE

	if(do_update_msg)
		if(ascending)
			to_chat(user, span_warning("Only [new_mammon_amount] mammons.. I need more..."))
		else
			to_chat(user, span_boldwarning("No! My precious mammons..."))

	last_checked_mammons = new_mammon_amount

/datum/charflaw/greedy/proc/has_other_unsated_vice(mob/living/carbon/human/user)
	for(var/datum/charflaw/cf in user.charflaws)
		if(cf == src || !istype(cf, /datum/charflaw/addiction))
			continue
		var/datum/charflaw/addiction/other = cf
		if(!other.sated)
			return TRUE
	return FALSE

/datum/charflaw/narcoleptic
	name = "Narcoleptic"
	desc = "I get drowsy during the day and tend to fall asleep suddenly, but I can sleep easier if I want to, and moon dust can help me stay awake."
	ui_fa_icon = "bed"
	var/last_unconsciousness = 0
	var/next_sleep = 0
	var/concious_timer = (10 MINUTES)
	var/do_sleep = FALSE
	var/pain_pity_charges = 3
	var/drugged_up = FALSE

/datum/charflaw/narcoleptic/on_mob_creation(mob/user)
	ADD_TRAIT(user, TRAIT_FASTSLEEP, "[type]")
	reset_timer()

/datum/charflaw/narcoleptic/proc/reset_timer()
	do_sleep = FALSE
	last_unconsciousness = world.time
	concious_timer = rand(7 MINUTES, 15 MINUTES)
	pain_pity_charges = rand(2,4)

/datum/charflaw/narcoleptic/flaw_on_life(mob/living/carbon/human/user)
	if(user.stat != CONSCIOUS)
		reset_timer()
		return
	if(do_sleep)
		if(next_sleep <= world.time)
			var/pain = user.get_complex_pain()
			if(pain >= 40 && pain_pity_charges > 0)
				pain_pity_charges--
				concious_timer = rand(1 MINUTES, 2 MINUTES)
				to_chat(user, span_warning("The pain keeps me awake..."))
			else
				if(prob(40) || drugged_up)
					drugged_up = FALSE
					concious_timer = rand(4 MINUTES, 6 MINUTES)
					to_chat(user, span_info("The feeling has passed."))
				else
					concious_timer = rand(7 MINUTES, 15 MINUTES)
					to_chat(user, span_boldwarning("I can't keep my eyes open any longer..."))
					SEND_SIGNAL(user, COMSIG_MOB_SLEEP)
					user.Sleeping(rand(30 SECONDS, 50 SECONDS))
					user.visible_message(span_warning("[user] suddenly collapses!"))
			do_sleep = FALSE
			last_unconsciousness = world.time
	else
		// Been conscious for ~10 minutes (whatever is the conscious timer)
		if(last_unconsciousness + concious_timer < world.time)
			do_sleep = TRUE
			user.emote("yawn", forced = TRUE)
			next_sleep = world.time + rand(7 SECONDS, 11 SECONDS)
			if(drugged_up)
				to_chat(user, span_blue("The drugs keep me awake, for now..."))
			else
				to_chat(user, span_blue("I'm getting drowsy..."))

/proc/narcolepsy_drug_up(mob/living/living)
	var/datum/charflaw/narcoleptic/narco = living.get_flaw()
	if (!istype(narco, /datum/charflaw/narcoleptic))
		return
	narco.drugged_up = TRUE

/proc/get_mammons_in_atom(atom/movable/movable)
	var/static/list/coins_types = typecacheof(/obj/item/roguecoin)
	var/mammons = 0
	if(coins_types[movable.type])
		var/obj/item/roguecoin/coin = movable
		mammons += coin.quantity * coin.sellprice
	for(var/atom/movable/content in movable.contents)
		mammons += get_mammons_in_atom(content)
	return mammons

/datum/charflaw/sleepless
	name = "Sleepless"
	desc = "I do not sleep. I cannot sleep. Only potent alchemical creations can grant me any rest."
	ui_fa_icon = "face-tired"
	var/drugged_up = FALSE
	var/dream_prob = 1000

/datum/charflaw/sleepless/on_mob_creation(mob/user)
	ADD_TRAIT(user, TRAIT_NOSLEEP, TRAIT_GENERIC)

/proc/sleepless_drug_up(mob/living/living)
	var/datum/charflaw/sleepless/sleeper = living.get_flaw(/datum/charflaw/sleepless)
	if (!istype(sleeper, /datum/charflaw/sleepless))
		return
	sleeper.drugged_up = TRUE

/datum/charflaw/mute
	name = "Mute"
	desc = "I was born without the ability to speak."
	ui_fa_icon = "comment-slash"

/datum/charflaw/mute/on_mob_creation(mob/user)
	ADD_TRAIT(user, TRAIT_PERMAMUTE, TRAIT_GENERIC)

/datum/charflaw/critweakness
	name = "Critical Weakness"
	desc = "My body is as fragile as an eggshell. A critical strike is like to end me then and there."
	ui_fa_icon = "heart-circle-exclamation"

/datum/charflaw/critweakness/on_mob_creation(mob/user)
	ADD_TRAIT(user, TRAIT_CRITICAL_WEAKNESS, TRAIT_GENERIC)

/datum/charflaw/silverweakness
	name = "Silver Weakness"
	desc = "Silver is the greatest threat to my lyfe. Blows from silver weapons will set me alight, inhibit my ability to regenerate, and - if blessed - can outright destroy my vessel. However small items like cutlery and smaller objects will not harm me if i don't hold it for too long."
	ui_fa_icon = "cross"
	needs_extra_vice = TRUE

/datum/charflaw/silverweakness/on_mob_creation(mob/user)
	ADD_TRAIT(user, TRAIT_SILVER_WEAK, TRAIT_GENERIC)

/datum/charflaw/leprosy
	name = "Leper (+3 TRI)"
	desc = "I am cursed with leprosy! Too poor to afford treatment, my skin now lays violated by lesions, my extremities are numb, and my presence disturbs even the most stalwart men."
	ui_fa_icon = "head-side-mask"

/datum/charflaw/leprosy/apply_post_equipment(mob/user)
	var/mob/living/carbon/human/H = user
	to_chat(user, "I am afflicted. I am outcast and weak. I am a pox on this world.")
	ADD_TRAIT(user, TRAIT_LEPROSY, TRAIT_GENERIC)
	H.change_stat(STATKEY_STR, -1)
	H.change_stat(STATKEY_INT, -1)
	H.change_stat(STATKEY_PER, -1)
	H.change_stat(STATKEY_CON, -1)
	H.change_stat(STATKEY_WIL, -1)
	H.change_stat(STATKEY_SPD, -1)
	H.change_stat(STATKEY_LCK, -1)
	H.adjust_triumphs(3)

/datum/charflaw/mind_broken
	name = "Asundered Mind (+3 TRI)"
	desc = "My mind is asundered, wether it was by own means or an unfortunate accident. Nothing seems real to me... \
	\nWARNING: HALLUCINATIONS MAY JUMPSCARE YOU, AND PREVENT YOU FROM TELLING APART REALITY AND IMAGINATION. \
	FURTHERMORE, THIS DOES NOT EXEMPT YOU FROM ANY RULES SET BY THE SERVER. ESCALATION STILL APPLIES."
	ui_fa_icon = "ghost"

/datum/charflaw/mind_broken/apply_post_equipment(mob/living/carbon/human/insane_fool)
	insane_fool.hallucination = INFINITY
	ADD_TRAIT(insane_fool, TRAIT_PSYCHOSIS, TRAIT_GENERIC)
	insane_fool.adjust_triumphs(3)
	if(insane_fool.patron?.type == /datum/patron/divine/abyssor)
		insane_fool.grant_language(/datum/language/abyssal)

/datum/charflaw/indebted
	name = "Indebted"
	desc = "Whether by divorce, gambling debts, or wages due, I must pay a sum from my meister every dae. Not doing this will bring about great stress and potentially a bounty."
	ui_fa_icon = "comments-dollar"
	var/minimum = 30
	var/relative = 0.2
	var/interval = 30 MINUTES
	var/next_alimony
	var/is_active = FALSE
	var/bounty_added = FALSE

/datum/charflaw/indebted/apply_post_equipment(mob/living/carbon/human/alimony)
	addtimer(CALLBACK(src, PROC_REF(setup_self), alimony), 5 SECONDS)

/datum/charflaw/indebted/proc/setup_self(mob/living/carbon/human/user)
	if(!user?.mind)
		return
	if(!SStreasury.has_account(user))
		SStreasury.create_bank_account(user, minimum)
	is_active = TRUE
	next_alimony = world.time + interval

/datum/charflaw/indebted/flaw_on_life(mob/user)
	. = ..()
	if(!is_active)
		return
	if(world.time <= next_alimony)
		return
	// Undeath cancels mortal obligations. A vampiric servant has no meister account to speak of
	// and the repeated fine attempts spam error notes every life tick.
	if(user?.mind?.has_antag_datum(/datum/antagonist/vampire) || user?.mind?.has_antag_datum(/datum/antagonist/vampire/lord))
		is_active = FALSE
		return
	calculate_childsupport(user)

/datum/charflaw/indebted/proc/calculate_childsupport(mob/deadbeat)
	// Always reschedule first, regardless of outcome, so a broke debtor doesn't re-enter every
	// life tick and spam.
	next_alimony = world.time + interval
	// Bypass give_money_account's fine path - Indebted is a personal debt to an NPC creditor, not
	// a Crown fine, so the per-day fine cap and rate cap added for Steward abuse don't apply.
	var/datum/fund/account = SStreasury.get_account(deadbeat)
	var/bankamt = account ? account.balance : 0
	var/alimony = minimum
	if(bankamt > minimum)
		if((bankamt * relative) > minimum)
			alimony = round(bankamt * relative)
		if(SStreasury.burn(account, alimony, "Debts"))
			send_ooc_note("<b>MEISTER:</b> [alimony]m was taken in debts owed.", name = deadbeat.real_name)
	else
		if(bankamt > 0 && SStreasury.burn(account, bankamt, "Defaulted Debts"))
			send_ooc_note("<b>MEISTER:</b> [format_mammon(bankamt)]m was taken in defaulted debts.", name = deadbeat.real_name)
		deadbeat.add_stress(/datum/stressevent/debt)
		if(!bounty_added)
			if(ishuman(deadbeat))
				var/mob/living/carbon/human/H = deadbeat
				var/list/d_list = H.get_mob_descriptors()
				var/height = build_coalesce_description_nofluff(d_list, H, list(MOB_DESCRIPTOR_SLOT_HEIGHT), "%DESC1%")
				var/body = build_coalesce_description_nofluff(d_list, H, list(MOB_DESCRIPTOR_SLOT_BODY), "%DESC1%")
				var/voice = build_coalesce_description_nofluff(d_list, H, list(MOB_DESCRIPTOR_SLOT_VOICE), "%DESC1%")
				add_bounty(H.real_name, H.dna.species, H.gender, height, body, voice, rand(100, 200), "Failure to pay outstanding debts.", "The Justiciary of Azuria")
			bounty_added = TRUE

/datum/charflaw/averse
	name = "Averse"
	desc = "I hate being around a particular kind of group."
	ui_fa_icon = "person-circle-xmark"
	var/chosen_group
	var/paid_triumphs = FALSE
	var/is_active = FALSE
	var/check_interval = 15 SECONDS
	var/active_since
	var/next_check = 0
	var/check_range = 5

/datum/charflaw/averse/flaw_on_life(mob/user)
	if(is_active && world.time > next_check)
		next_check = world.time + check_interval
		if(user.has_stress_event(/datum/stressevent/averse))
			return
		var/count = 0
		for(var/mob/living/L in get_hearers_in_LOS(check_range, user, RECURSIVE_CONTENTS_CLIENT_MOBS))
			if(check_aversion(user, L))
				count++
				if(count >= 2)
					user.add_stress(/datum/stressevent/averse)
					break
				if(paid_triumphs)
					triumph_refund(user)


/datum/charflaw/averse/proc/check_aversion(mob/user, mob/target)
	if(target == user || target.stat == DEAD)
		return FALSE

	if(!ishuman(target))
		return FALSE

	var/datum/job/J = SSjob.GetJob(target.job)
	if(!J || !J.department_flag)
		return FALSE

	if(!chosen_group)
		return FALSE

	if(chosen_group & J.department_flag)
		return TRUE

	return FALSE

/datum/charflaw/averse/proc/triumph_refund(mob/user)
	var/time_since = world.time - active_since
	var/refund = 0
	switch(time_since)
		if(1 to 30 MINUTES)
			refund = 3
		if(31 MINUTES to 60 MINUTES)
			refund = 2
		if(61 MINUTES to 90 MINUTES)
			refund = 1
		if(91 to 9999 MINUTES)
			refund = 0
	if(refund)
		to_chat(user, span_info("Refunding Triumphs due to vice."))
		user.adjust_triumphs(refund)
	paid_triumphs = FALSE

/datum/charflaw/averse/proc/set_jobflag(faction)
	if(!faction)
		CRASH("Invalid set_jobflag called from Averse charflaw.")
	if(faction in GLOB.averse_factions)
		chosen_group = GLOB.averse_factions[faction]
	else
		CRASH("Invalid set_jobflag called from Averse charflaw using the faction:[faction].")

/datum/charflaw/averse/proc/check_for_candidates(mob/user)
	if(!user || QDELETED(user) || !user.mind)
		return

	var/averse_found = FALSE
	for(var/mob/living/player in GLOB.player_list)
		if(player == user)
			continue
		if(!ishuman(player))
			continue

		var/datum/job/J = SSjob.GetJob(player.job)
		if(!J || !J.department_flag)
			continue
		if(!chosen_group)
			return FALSE

		if(chosen_group & J.department_flag)
			averse_found = TRUE
			break
	if(!averse_found)
		var/list/options = list("Pick a Random Aversion", "Keep Current (-3 TRI)")
		var/choice = tgui_input_list(user, "There are no viable candidates for your Aversion. What do you do?", "AVERSION ALERT", options)
		if(choice == "Keep Current (-3 TRI)" || !choice)
			user.adjust_triumphs(-3)
			paid_triumphs = TRUE
		else if(choice == "Pick a Random Aversion")
			var/new_aversion
			var/max_attempts = 10
			for(var/i = 1 to max_attempts)
				new_aversion = pick(GLOB.averse_factions)
				if(new_aversion != chosen_group)
					to_chat(user, span_info("New Aversion selected: [new_aversion]"))
					set_jobflag(new_aversion)
					break


/datum/charflaw/averse/apply_post_equipment(mob/user)
	if(user.mind)
		if(user.client.prefs?.averse_chosen_faction)
			set_jobflag(user.client.prefs?.averse_chosen_faction)
			is_active = TRUE
			active_since = world.time
	if(is_active && user && !QDELETED(user))
		addtimer(CALLBACK(src, PROC_REF(check_for_candidates), user), 5 SECONDS)

/datum/charflaw/wanted
	name = "Wanted (+2 TRI)"
	desc = "I am a known criminal; my name is found on the EXCIDIUM. My crime may have been a misdeed worthy of a fine, or a great offense against the powers at play. Only Adventurers, Pilgrims (Migrants), Traders, Vagabonds and Lunatics may pick this vice."
	ui_fa_icon = "handcuffs"
	needs_extra_vice = TRUE

/datum/charflaw/wanted/on_mob_creation(mob/user)
	. = ..()
	user.adjust_triumphs(2)
	ADD_TRAIT(user, TRAIT_OUTLAW, "[type]")

/datum/charflaw/wanted/apply_post_equipment(mob/user)
	..()
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/H = user
	addtimer(CALLBACK(src, PROC_REF(apply_bounty_when_ready), H), 5 SECONDS)

/datum/charflaw/wanted/proc/apply_bounty_when_ready(mob/living/carbon/human/H)
	if(H.advsetup)
		addtimer(CALLBACK(src, PROC_REF(apply_bounty_when_ready), H), 5 SECONDS)
		return
	wretch_select_bounty(H)

/datum/charflaw/forlorne
	name = "Forlorne (+1 TRI)"
	desc = "I am alone and lost. I must pray to the Gods to find back home. \
	\nNO HEALS WILL BE GIVEN OUT FOR UNLUCKY SPAWNS. USE AT YOUR OWN PERIL."
	ui_fa_icon = "map-location-dot"
	needs_extra_vice = TRUE
	var/turf/origin_turf
	var/turf/forlorne_turf
	var/triumph_given = FALSE

/datum/charflaw/forlorne/apply_post_equipment(mob/user)
	. = ..()
	user.adjust_triumphs(1)
	triumph_given = TRUE
	send_away(user)
	if(!forlorne_turf)
		return
	ADD_TRAIT(user, TRAIT_NO_AMBUSH, "forlorne")
	addtimer(CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(___TraitRemove), user, TRAIT_NO_AMBUSH, "forlorne"), 30 SECONDS)
	to_chat(user, span_userdanger("I am lost..."))
	to_chat(user, span_warning("No heals will be given out for unlucky spawns."))

/// Called before the outfit is equipped so nothing dropped during equipping is left behind at the original spawn.
/datum/charflaw/forlorne/proc/send_away(mob/user)
	if(forlorne_turf)
		return
	var/list/spots = list()
	for(var/obj/effect/landmark/forlorne/L as anything in GLOB.forlorne_landmarks)
		if(isturf(L.loc))
			spots += L.loc
	if(!length(spots))
		return
	origin_turf = get_turf(user)
	forlorne_turf = pick(spots)
	user.forceMove(forlorne_turf)
	new /obj/item/flashlight/flare/light/forlorne(forlorne_turf)

/// Becoming certain antagonists cancels this vice: the triumph is refunded and, if they haven't moved yet, they go back to where they would have spawned.
/datum/charflaw/forlorne/proc/antag_override(mob/living/carbon/human/user)
	if(triumph_given)
		user.adjust_triumphs(-1)
		triumph_given = FALSE
	if(forlorne_turf && origin_turf && get_turf(user) == forlorne_turf)
		user.forceMove(origin_turf)
	user.charflaws -= src
	qdel(src)

/datum/charflaw/dnr
	name = "Last Legs"
	desc = "My lux is worn. I am not truly unrevivable, not yet; but the next shall be my last."
	ui_fa_icon = "skull"
	needs_extra_vice = TRUE

/datum/charflaw/dnr/on_mob_creation(mob/user)
	. = ..()
	ADD_TRAIT(user, TRAIT_LASTLEGS, "[type]")

/datum/charflaw/agoraphobe
	name = "Agoraphobic"
	desc = "I long for the shelter of walls and roofs. The open sky fills me with unease."
	ui_fa_icon = "house-chimney"
	needs_extra_vice = TRUE

/datum/charflaw/agoraphobe/flaw_on_life(mob/user)
	var/mob/living/carbon/human/H = user
	var/area/A = get_area(H)
	if(A?.outdoors)
		H.add_stress(/datum/stressevent/agoraphobia)
	else
		H.remove_stress(/datum/stressevent/agoraphobia)

/datum/charflaw/claustrophobe
	name = "Claustrophobic"
	desc = "Walls and roofs close in around me. I only breathe easy under the open sky."
	ui_fa_icon = "door-closed"
	needs_extra_vice = TRUE

/datum/charflaw/claustrophobe/flaw_on_life(mob/user)
	var/mob/living/carbon/human/H = user
	var/area/A = get_area(H)
	if(A && !A.outdoors)
		H.add_stress(/datum/stressevent/claustrophobia)
	else
		H.remove_stress(/datum/stressevent/claustrophobia)

/datum/charflaw/skyfear
	abstract_type = /datum/charflaw/skyfear
	needs_extra_vice = TRUE
	///time of day that brings on the stress
	var/tod
	///stress event applied under that sky
	var/stress

/datum/charflaw/skyfear/flaw_on_life(mob/user)
	var/mob/living/carbon/human/H = user
	var/turf/T = get_turf(H)
	if(GLOB.tod == tod && T?.can_see_sky())
		H.add_stress(stress)
	else
		H.remove_stress(stress)

/datum/charflaw/skyfear/sun
	name = "Heliophobic"
	desc = "The light of the sun fills me with dread. I keep to shade and shelter by day."
	ui_fa_icon = "sun"
	tod = "day"
	stress = /datum/stressevent/heliophobia

/datum/charflaw/skyfear/moon
	name = "Selenophobic"
	desc = "The light of the moon fills me with dread. I keep to shade and shelter by night."
	ui_fa_icon = "moon"
	tod = "night"
	stress = /datum/stressevent/selenophobia

/datum/charflaw/sullied
	name = "Sullied Blood"
	desc = "Something lingers in my blood that the Inquisition's instruments are quick to mistake for a curse."
	ui_fa_icon = "vial"
	needs_extra_vice = TRUE

/datum/charflaw/hemophage
	name = "Hemophage"
	desc = "By some foul curse, blood is the only thing that can sustain me. Normal sources of nutrition and hydration will make me ill. <br>\
	<small>Any element of a virtue that modifies eating will be canceled out by Hemophage.</small>"
	ui_fa_icon = "droplet"
	needs_extra_vice = FALSE
	restricted_species = list(/datum/species/construct/metal)

/datum/charflaw/hemophage/on_mob_creation(mob/user)
	. = ..()
	ADD_TRAIT(user, TRAIT_HEMOPHAGE, "[type]")

/datum/charflaw/nistean
	name = "Nistean"
	desc = "For religious or digestive reasons, I've sworn off meat. Abyssor's gifts, however, are fair game."
	ui_fa_icon = "fish-fins"
	needs_extra_vice = TRUE

/datum/charflaw/nistean/on_mob_creation(mob/user)
	. = ..()
	ADD_TRAIT(user, TRAIT_NISTEAN, "[type]")

/datum/charflaw/vegan
	name = "Végétal"
	desc = "For religious or digestive reasons, I've sworn off meat, dairy, and everything else that comes from animals."
	ui_fa_icon = "seedling"
	needs_extra_vice = TRUE

/datum/charflaw/vegan/on_mob_creation(mob/user)
	. = ..()
	ADD_TRAIT(user, TRAIT_VEGAN, "[type]")

/datum/charflaw/tainted
	name = "Tainted"
	desc = "My lux bears some manner of curse; it cannot be safely transplanted. You will be unable to donate lux to revive others."
	restricted_species = list(/datum/species/tieberian, /datum/species/construct/metal)
	ui_fa_icon = "circle-half-stroke"
	needs_extra_vice = TRUE

/datum/charflaw/tainted/on_mob_creation(mob/user)
	. = ..()
	ADD_TRAIT(user, TRAIT_TAINTEDLUX, "[type]")

