
/mob/living/carbon/human/proc/get_missing_organs()
	var/list/missing_organs = list()
	var/datum/species/species = dna?.species
	if(!species)
		return missing_organs
	var/list/expected_organs = species.organs.Copy()
	for(var/slot in dna.organ_dna)
		var/datum/organ_dna/organ_dna = dna.organ_dna[slot]
		if(organ_dna)
			expected_organs[slot] = organ_dna.can_create_organ() ? organ_dna.organ_type : null
	var/list/detached_head_slots = list()
	var/datum/species/dullahan/dullahan = species
	if(istype(dullahan) && dullahan.headless && !QDELETED(dullahan.my_head))
		for(var/obj/item/organ/organ in dullahan.my_head.contents)
			detached_head_slots[organ.slot] = TRUE
	for(var/slot in expected_organs)
		if(getorganslot(slot) || detached_head_slots[slot] || !species.is_organ_slot_allowed(src, slot))
			continue
		var/obj/item/organ/organ_type = expected_organs[slot]
		if(organ_type)
			missing_organs += initial(organ_type.name)
	return missing_organs

/mob/living/carbon/human/proc/get_livestock_brand()
	if(!livestock_brand)
		livestock_brand = new(real_name)
	livestock_brand.max_herds = HAS_TRAIT(src, TRAIT_HERDSMAN) ? LIVESTOCK_BRAND_MAX_HERDS_HERDSMAN : LIVESTOCK_BRAND_MAX_HERDS
	return livestock_brand

/mob/living/carbon/human/proc/change_name(new_name)
	new_name = reject_bad_name(new_name, max_length = MAX_NAME_LEN)
	if(!new_name)
		return FALSE
	update_known_name(new_name)
	real_name = new_name
	SStreasury?.rename_account(src, new_name)
	return TRUE

/mob/living/carbon/human/proc/update_known_name(new_name)
	for(var/mob/living/carbon/human/H in GLOB.player_list)
		var/datum/mind/M = H.mind
		if(M && (real_name in M.known_people))
			M.known_people[new_name] = M.known_people[real_name]
			M.known_people.Remove(real_name)

/mob/living/carbon/human/restrained(ignore_grab = TRUE)
	. = ((wear_armor && wear_armor.breakouttime) || ..())

/mob/living/carbon/human/check_language_hear(language)
	if(!language)
		return
	if(wear_neck)
		if(istype(wear_neck, /obj/item/clothing/neck/roguetown/talkstone))
			return TRUE
	if(!has_language(language))
		if(has_flaw(/datum/charflaw/addiction/factionalist) || has_flaw(/datum/charflaw/paranoid))
			add_stress(/datum/stressevent/paratalk)


/mob/living/carbon/human/canBeHandcuffed()
	if(get_num_arms(FALSE) >= 2)
		return TRUE
	else
		return FALSE

//gets assignment from ID or ID inside PDA or PDA itself
//Useful when player do something with computers
/mob/living/carbon/human/proc/get_assignment(if_no_id = "No id", if_no_job = "No job", hand_first = TRUE)
	return if_no_job

//gets name from ID or ID inside PDA or PDA itself
//Useful when player do something with computers
/mob/living/carbon/human/proc/get_authentification_name(if_no_id = "Unknown")
	return if_no_id

//repurposed proc. Now it combines get_id_name() and get_face_name() to determine a mob's name variable. Made into a separate proc as it'll be useful elsewhere
/mob/living/carbon/human/get_visible_name()
	var/face_name = get_face_name("")
	var/id_name = get_id_name("")
	if(name_override)
		return name_override
	if(face_name)
		if(id_name && (id_name != face_name))
			return "Unknown [(gender == FEMALE) ? "Woman" : "Man"]"
		return face_name
	if(id_name)
		return id_name
	if(HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS) && !show_descriptors)
		return "Unknown"
	var/list/d_list = get_mob_descriptors()
	var/trait_desc = "[capitalize(build_coalesce_description_nofluff(d_list, src, list(MOB_DESCRIPTOR_SLOT_TRAIT), "%DESC1%"))]"
	var/stature_desc = "[capitalize(build_coalesce_description_nofluff(d_list, src, list(MOB_DESCRIPTOR_SLOT_STATURE), "%DESC1%"))]"
	var/descriptor_name = "[trait_desc] [stature_desc]"
	if(descriptor_name != " ")
		return descriptor_name
	return "Unknown"

//Returns "Unknown" if facially disfigured and real_name if not. Useful for setting name when Fluacided or when updating a human's name variable
/mob/living/carbon/human/proc/get_face_name(if_no_face="Unknown")
	if( wear_mask && (wear_mask.flags_inv&HIDEFACE) )	//Wearing a mask which hides our face, use id-name if possible
		return if_no_face
	if( head && (head.flags_inv&HIDEFACE) )
		return if_no_face		//Likewise for hats
	if( wear_neck && (wear_neck.flags_inv&HIDEFACE) )
		return if_no_face		//Likewise for hats
	if( istype(src, /mob/living/carbon/human/species/skeleton)) //SPOOKY BONES
		return real_name
	var/obj/item/bodypart/O = get_bodypart(BODY_ZONE_HEAD)
	if( !O || (HAS_TRAIT(src, TRAIT_DISFIGURED)) || !real_name || (O.skeletonized && !HAS_TRAIT(src, TRAIT_FACELESS_KNOWN) && !mind?.has_antag_datum(/datum/antagonist/lich)))	//disfigured. use id-name if possible
		return if_no_face
	var/datum/component/hag_name/ID = GetComponent(/datum/component/hag_name)
	if(ID)
		return ID.identity.name
	return real_name

/// Checks whether a viewer belongs to a Secret audience.
/// Identity only; remote relationships are checked separately.
/mob/living/carbon/human/proc/is_secret_audience(mob/viewer, secret_type)
	if(!ishuman(viewer) || !viewer.mind)
		return FALSE

	var/mob/living/carbon/human/H = viewer

	switch(secret_type)
		if("assassin")
			return H.mind.has_antag_datum(/datum/antagonist/assassin)
		if("bandit")
			return H.mind.has_antag_datum(/datum/antagonist/bandit) || H.mind.special_role == "Bandit" || H.mind.assigned_role == "Bandit" || H.job == "Bandit"
		if("dreamwalker")
			return H.mind.has_antag_datum(/datum/antagonist/dreamwalker)
		if("gnoll")
			return H.mind.has_antag_datum(/datum/antagonist/gnoll)
		if("hag")
			return istype(H.mind?.picked_advclass, /datum/advclass/hag)
		if("lich")
			return H.mind.has_antag_datum(/datum/antagonist/lich)
		if("maniac")
			return H.mind.special_role == "Maniac" || H.mind.assigned_role == "Maniac" || H.mind.assigned_role == "Lunatic" || H.job == "Maniac" || H.job == "Lunatic"
		if("peasant_rebel")
			return H.mind.has_antag_datum(/datum/antagonist/prebel)
		if("vampire")
			return H.mind.has_antag_datum(/datum/antagonist/vampire) || istype(H.mind?.picked_advclass, /datum/advclass/wretch/licker)
		if("werewolf")
			return H.mind.has_antag_datum(/datum/antagonist/werewolf)
		if("wretch")
			return H.mind.has_antag_datum(/datum/antagonist/wretch) || H.mind.assigned_role == "Wretch" || H.job == "Wretch" || H.mind.has_antag_datum(/datum/antagonist/gnoll)
	return FALSE

/// Checks remote Secret access.
/mob/living/carbon/human/proc/can_access_secret_remotely(mob/viewer, secret_type)
	if(!secrets?[secret_type] || !is_secret_audience(viewer, secret_type))
		return FALSE

	var/mob/living/carbon/human/H = viewer

	switch(secret_type)
		if("assassin")
			return has_flaw(/datum/charflaw/targeted)
		if("dreamwalker")
			if(H.remembers_secret_target(src, secret_type))
				return TRUE
			var/datum/component/dreamwalker_mark/mark_component = viewer.GetComponent(/datum/component/dreamwalker_mark)
			return mark_component?.marked_target == src
		if("gnoll")
			return has_flaw(/datum/charflaw/hunted)
		if("hag")
			return HAS_TRAIT(src, TRAIT_FEYTOUCHED)
		if("vampire")
			if(H.remembers_secret_target(src, secret_type))
				return TRUE
			var/datum/status_effect/awestruck/awe_effect = has_status_effect(/datum/status_effect/awestruck)
			return awe_effect?.awe_user == viewer
	return FALSE

/// Returns an authorized remote Secret.
/mob/living/carbon/human/proc/get_secret_for(mob/viewer, secret_type)
	if(!can_access_secret_remotely(viewer, secret_type))
		return null

	return secrets?[secret_type]

/// Returns all remotely accessible Secrets, or all stored Secrets for admins and observers.
/mob/living/carbon/human/proc/get_secrets_for(mob/viewer)
	if(!viewer)
		return null
	if(isobserver(viewer) || viewer.client?.holder)
		return secrets

	var/static/list/remote_secret_types = list(
		"assassin",
		"dreamwalker",
		"gnoll",
		"hag",
		"vampire",
	)

	var/list/allowed_secrets = list()

	for(var/secret_type in remote_secret_types)
		if(can_access_secret_remotely(viewer, secret_type))
			allowed_secrets[secret_type] = secrets[secret_type]
	return length(allowed_secrets) ? allowed_secrets : null

/// Checks physical Examine Secret access.
/mob/living/carbon/human/proc/can_access_secret_on_examine(mob/viewer, secret_type)
	if(!secrets?[secret_type])
		return FALSE
	if(secret_type == "assassin" || secret_type == "dreamwalker")
		return can_access_secret_remotely(viewer, secret_type)
	return is_secret_audience(viewer, secret_type)

/// Returns all Secrets available through physical Examine.
/mob/living/carbon/human/proc/get_examine_secrets_for(mob/viewer)
	if(!viewer || !length(secrets))
		return null
	if(isobserver(viewer) || viewer.client?.holder)
		return secrets

	var/static/list/examine_secret_types = list(
		"assassin",
		"bandit",
		"dreamwalker",
		"gnoll",
		"hag",
		"lich",
		"maniac",
		"peasant_rebel",
		"vampire",
		"werewolf",
		"wretch",
	)

	var/list/allowed_secrets = list()

	for(var/secret_type in examine_secret_types)
		if(can_access_secret_on_examine(viewer, secret_type))
			allowed_secrets[secret_type] = secrets[secret_type]
	return length(allowed_secrets) ? allowed_secrets : null

/// Remembers a Secret learned through a temporary mechanic.
/mob/living/carbon/human/proc/remember_secret_target(mob/living/carbon/human/target, secret_type)
	if(!target?.secrets?[secret_type])
		return

	var/list/remembered_targets = remembered_secret_targets[secret_type]
	if(!islist(remembered_targets))
		remembered_targets = list()
		remembered_secret_targets[secret_type] = remembered_targets

	remembered_targets |= target

/mob/living/carbon/human/proc/remembers_secret_target(mob/living/carbon/human/target, secret_type)
	var/list/remembered_targets = remembered_secret_targets?[secret_type]
	return islist(remembered_targets) && (target in remembered_targets)

//gets name from ID or PDA itself, ID inside PDA doesn't matter
//Useful when player is being seen by other mobs
/mob/living/carbon/human/proc/get_id_name(if_no_id = "Unknown")
	. = if_no_id	//to prevent null-names making the mob unclickable
	return

/mob/living/carbon/human/IsAdvancedToolUser()
	return TRUE//Humans can use guns and such

/mob/living/carbon/human/reagent_check(datum/reagent/R)
	return dna.species.handle_chemicals(R,src)
	// if it returns 0, it will run the usual on_mob_life for that reagent. otherwise, it will stop after running handle_chemicals for the species.


/mob/living/carbon/human/can_track(mob/living/user)
	if(istype(head, /obj/item/clothing/head))
		var/obj/item/clothing/head/hat = head
		if(hat.blockTracking)
			return 0

	return ..()

/mob/living/carbon/human/can_use_guns(obj/item/G)
	. = ..()
	if(G.trigger_guard == TRIGGER_GUARD_NORMAL)
		if(HAS_TRAIT(src, TRAIT_CHUNKYFINGERS) || HAS_TRAIT(src, TRAIT_GNARLYDIGITS))
			to_chat(src, span_warning("My meaty finger is much too large for the trigger guard!"))
			return FALSE
	if(HAS_TRAIT(src, TRAIT_PACIFISM))
		to_chat(src, span_warning("I can't bring myself to use a ranged weapon!"))
		return FALSE

/mob/living/carbon/human/get_policy_keywords()
	. = ..()
	. += "[dna.species.type]"

/mob/living/carbon/human/can_see_reagents()
	. = ..()
	if(.) //No need to run through all of this if it's already true.
		return
	if(isclothing(glasses) && (glasses.clothing_flags & SCAN_REAGENTS))
		return TRUE
	if(isclothing(head) && (head.clothing_flags & SCAN_REAGENTS))
		return TRUE
	if(isclothing(wear_mask) && (wear_mask.clothing_flags & SCAN_REAGENTS))
		return TRUE

/mob/living/carbon/human/get_punch_dmg()
	var/damage = UNARMED_DAMAGE_DEFAULT

	if(HAS_TRAIT(src, TRAIT_CIVILIZEDBARBARIAN))
		damage += UNARMED_DAMAGE_CIVILBARB

	var/used_str = STASTR
	if(domhand)
		used_str = get_str_arms(used_hand)

	if(used_str >= 11)
		var/strmod
		if(used_str > STRENGTH_SOFTCAP && !HAS_TRAIT(src, TRAIT_STRENGTH_UNCAPPED))
			strmod = ((STRENGTH_SOFTCAP - 10) * STRENGTH_MULT)
			strmod += ((used_str - STRENGTH_SOFTCAP) * STRENGTH_CAPPEDMULT)
		else
			strmod = ((used_str - 10) * STRENGTH_MULT)
		damage = damage + (damage * strmod)
	else if(used_str <= 9)
		damage = max(damage - (damage * ((10 - used_str) * 0.1)), 1)

	var/obj/G = get_item_by_slot(SLOT_GLOVES)
	if(istype(G, /obj/item/clothing/gloves/roguetown))
		var/obj/item/clothing/gloves/roguetown/GL = G
		damage += GL.unarmed_bonus

	if(mind)
		if(mind.has_antag_datum(/datum/antagonist/werewolf))
			return 50

	damage += dna.species.punch_damage
	return damage

/mob/living/carbon/human/is_floor_hazard_immune()
	. = ..()
	if(dna?.species?.is_floor_hazard_immune(src))
		return TRUE


/mob/living/carbon/human/proc/do_invisibility(timeinvis)
	animate(src, alpha = 0, time = 0 SECONDS, easing = EASE_IN)
	src.mob_timers[MT_INVISIBILITY] = world.time + timeinvis
	addtimer(CALLBACK(src, TYPE_PROC_REF(/mob/living/carbon/human, update_sneak_invis), TRUE), timeinvis)
	addtimer(CALLBACK(src, TYPE_PROC_REF(/atom/movable, visible_message), span_warning("[src] fades back into view."), span_notice("You become visible again.")), timeinvis)

/mob/living/carbon/human/proc/create_walk_to(duration, mob/living/walk_to)
	ADD_TRAIT(src, TRAIT_MOVEMENT_BLOCKED, TRAIT_VAMPIRE)
	walk_to_target = walk_to
	walk_to_duration = duration
	walk_to_steps_taken = 0
	walk_to_last_pos = get_turf(src)
	walk_to_cached_path = null

	// Start the walking process
	walk_to_caster()
	addtimer(CALLBACK(src, PROC_REF(remove_walk_to_trait)), 10 SECONDS)

/mob/living/carbon/human/proc/walk_to_caster()
	if(!walk_to_target || walk_to_steps_taken >= walk_to_duration)
		remove_walk_to_trait()
		return

	if(can_frenzy_move())
		var/turf/current_pos = get_turf(src)
		var/turf/target_pos = get_turf(walk_to_target)

		// Only regenerate path if we've moved to a different position or don't have a cached path
		if(!walk_to_cached_path || walk_to_last_pos != current_pos)
			walk_to_cached_path = get_path_to(src, target_pos, TYPE_PROC_REF(/turf, Heuristic_cardinal_3d), 33, 250, 1)
			walk_to_last_pos = current_pos

		var/moved = FALSE

		if(length(walk_to_cached_path))
			walk(src, 0) // Stop any existing walk
			set_glide_size(DELAY_TO_GLIDE_SIZE(total_multiplicative_slowdown()))
			step_to(src, walk_to_cached_path[1], 0)
			face_atom(walk_to_target)

			walk_to_cached_path.Cut(1, 2)
			moved = TRUE
		else
			walk_towards(src, walk_to_target, 0, total_multiplicative_slowdown())
			moved = TRUE

		if(moved)
			walk_to_steps_taken++

	addtimer(CALLBACK(src, PROC_REF(walk_to_caster)), total_multiplicative_slowdown())

/mob/living/carbon/human/proc/remove_walk_to_trait()
	REMOVE_TRAIT(src, TRAIT_MOVEMENT_BLOCKED, TRAIT_VAMPIRE)
	walk(src, 0) // Stop any walking
	walk_to_target = null
	walk_to_duration = 0
	walk_to_steps_taken = 0
	walk_to_last_pos = null
	walk_to_cached_path = null

