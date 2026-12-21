GLOBAL_LIST_EMPTY(personal_objective_minds)

/*	Note from Carnie:
		The way datum/mind stuff works has been changed a lot.
		Minds now represent IC characters rather than following a client around constantly.

	Guidelines for using minds properly:

	-	Never mind.transfer_to(ghost). The var/current and var/original of a mind must always be of type mob/living!
		ghost.mind is however used as a reference to the ghost's corpse

	-	When creating a new mob for an existing IC character (e.g. cloning a dead guy or borging a brain of a human)
		the existing mind of the old mob should be transfered to the new mob like so:

			mind.transfer_to(new_mob)

	-	You must not assign key= or ckey= after transfer_to() since the transfer_to transfers the client for you.
		By setting key or ckey explicitly after transferring the mind with transfer_to you will cause bugs like DCing
		the player.

	-	IMPORTANT NOTE 2, if you want a player to become a ghost, use mob.ghostize() It does all the hard work for you.

	-	When creating a new mob which will be a new IC character (e.g. putting a shade in a construct or randomly selecting
		a ghost to become a xeno during an event). Simply assign the key or ckey like you've always done.

			new_mob.key = key

		The Login proc will handle making a new mind for that mobtype (including setting up stuff like mind.name). Simple!
		However if you want that mind to have any special properties like being a traitor etc you will have to do that
		yourself.

*/


/datum/mind
	/// A character's proper burial can generate divine favor only once.
	var/church_burial_favor_given = FALSE
	/// Sunblessed Anastasis can generate divine favor only once per character.
	var/church_sunblessed_favor_given = FALSE
	var/key
	/// Replaces mob/var/original_name.
	var/name
	/// Replaces name for observers name if set.
	var/ghostname
	var/mob/living/current
	var/active = 0

	var/memory

	var/datum/job/assigned_role
	var/special_role
	var/list/restricted_roles = list()
	/// Persisted advclass datum, set when a class-picker resolves. Used by systems that
	/// need to discriminate within a job's subclasses (e.g. the contract townie gate
	/// distinguishing Pilgrim/Hunter from Pilgrim/Blacksmith).
	var/datum/advclass/picked_advclass

	/// Wizard mode & "Give Spell" badmin button.
	var/list/spell_list = list()
	/// Whether this mind has arcyne momentum (persists through death)
	var/has_arcyne_momentum = FALSE

	var/list/major_aspects
	var/list/minor_aspects
	/// Mage aspect system config from subclass. Keys: "mastery", "major", "minor", "utilities". Optional: "locked_aspects", "unlocked_aspects" (lists of type paths).
	var/list/mage_aspect_config
	/// Aspect reset budget used. Major costs 2, Minor/Utility costs 1. Max 2. Resets on sleep.
	var/aspect_resets_used = 0

	var/movemovemovetext = "Move!!"
	var/takeaimtext = "Take aim!!"
	var/holdtext = "Hold!!"
	var/retreattext = "Fall back!!"
	var/chargetext = "Charge!!"
	var/bolstertext = "Hold the line!!"
	var/onfeettext = "On your feet!!"

	var/mob/living/carbon/champion = null
	var/mob/living/carbon/ward = null


	var/linglink
	var/datum/martial_art/martial_art
	var/static/default_martial_art = new/datum/martial_art
	/// Mime's vow of silence.
	var/miming = 0
	var/list/antag_datums
	/// This mind's ANTAG_HUD should have this icon_state.
	var/antag_hud_icon_state = null
	/// This mind's antag HUD.
	var/datum/atom_hud/antag/antag_hud = null
	var/damnation_type = 0
	/// Who owns the soul.	Under normal circumstances, this will point to src.
	var/datum/mind/soulOwner
	/// If false, renders the character unable to sell their soul.
	var/hasSoul = TRUE
	/// Is this person a chaplain or admin role allowed to use bibles.
	var/isholy = FALSE

	/// If this mind's master is another mob (i.e. adamantine golems).
	var/mob/living/enslaved_to
	var/datum/language_holder/language_holder
	var/unconvertable = FALSE
	var/late_joiner = FALSE

	var/last_death = 0

	/// Set by Into The Sunset command of the shuttle manipulator.
	var/force_escaped = FALSE

	/// List of learned recipe TYPES.
	var/list/learned_recipes

	var/list/special_items = list()
	var/list/special_items_metadata = list()

	var/list/areas_entered = list()

	/// Contains person, their job, and their voice color.
	var/list/known_people = list()

	/// RTD add notes button.
	var/list/notes = list()

	var/lastrecipe

	var/datum/sleep_adv/sleep_adv = null

	var/mugshot_set = FALSE

	/// Nickname used for heretic commune.
	var/heretic_nickname

	/// Variable that lets the event picker see if someones getting chosen or not.
	var/picking = FALSE

	/// The bitflag our job applied.
	var/job_bitflag = NONE

	/// List of personal objectives not tied to the antag roles.
	var/list/personal_objectives = list()

	/// Triumph discount for donators
	var/triumph_discount_remaining = 0

	/// Copy of role subprefs cached at roundstart
	var/list/job_subprefs = list()

/datum/mind/New(key)
	key = key
	soulOwner = src
	martial_art = default_martial_art
	set_assigned_role(SSjob.GetJobType(/datum/job/unassigned))
	sleep_adv = new /datum/sleep_adv(src)

/datum/mind/Destroy()
	SSticker.minds -= src
	soulOwner = null
	if(current)
		current.mind = null
		current = null
	enslaved_to = null
	picked_advclass = null
	QDEL_NULL(sleep_adv)
	if(islist(antag_datums))
		QDEL_LIST(antag_datums)
	return ..()

/proc/get_minds(role)
	. = list()
	for(var/datum/mind/M in SSticker.minds)
		var/is_role = TRUE
		if(role)
			is_role = FALSE
			if(M.special_role == role)
				is_role = TRUE
			else
				if(M.assigned_role == role)
					is_role = TRUE
		if(is_role)
			. += M

/datum/mind/proc/i_know_person(person) //they are added to ours
	if(!person)
		return
	if(person == src || person == current)
		return
	if(istype(person, /datum/mind))
		var/datum/mind/M = person
		person = M.current
	if(ishuman(person))
		var/mob/living/carbon/human/H = person
		if(!known_people[H.real_name])
			known_people[H.real_name] = list()
		known_people[H.real_name]["VCOLOR"] = H.voice_color
		var/used_title = H.get_role_title()
		var/datum/job/J = SSjob.GetJob(H.job)
		if(J && J.wanderer_examine && !(HAS_TRAIT(src, TRAIT_RESIDENT)))
			used_title = "Wanderer"
		if(!used_title)
			used_title = "unknown"
		known_people[H.real_name]["FJOB"] = used_title
		known_people[H.real_name]["FSPECIES"] = H.dna.species.name
		var/referred_gender
		switch(H.pronouns)
			if(HE_HIM)
				referred_gender = "Male"
			if(SHE_HER)
				referred_gender = "Female"
			else
				referred_gender = "Androgynous"
		known_people[H.real_name]["FGENDER"] = referred_gender
		if(H.dna && H.dna.species)
			known_people[H.real_name]["FSPECIES"] = H.dna.species.name
		known_people[H.real_name]["FAGE"] = H.age
		if(ishuman(current))
			var/mob/living/carbon/human/C = current
			var/heretic_text = H.get_heretic_symbol(C)
			if (heretic_text)
				known_people[H.real_name]["FHERESY"] = heretic_text

/datum/mind/proc/person_knows_me(person) //we are added to their lists
	if(!person)
		return
	if(person == src || person == current)
		return
	if(ishuman(person))
		var/mob/living/carbon/human/guy = person
		person = guy.mind
	if(istype(person, /datum/mind))
		var/datum/mind/M = person
		if(M.known_people)
			if(ishuman(current))
				var/mob/living/carbon/human/H = current
				if(!M.known_people[H.real_name])
					M.known_people[H.real_name] = list()
				M.known_people[H.real_name]["VCOLOR"] = H.voice_color
				var/used_title = H.get_role_title()
				var/datum/job/J = SSjob.GetJob(H.job)
				if(J && J.wanderer_examine && !(HAS_TRAIT(src, TRAIT_RESIDENT)))
					used_title = "Wanderer"
				if(!used_title)
					used_title = "unknown"
				M.known_people[H.real_name]["FJOB"] = used_title
				var/referred_gender
				switch(H.pronouns)
					if(HE_HIM)
						referred_gender = "Male"
					if(SHE_HER)
						referred_gender = "Female"
					else
						referred_gender = "Androgynous"
				M.known_people[H.real_name]["FGENDER"] = referred_gender
				M.known_people[H.real_name]["FAGE"] = H.age
				if(ishuman(M.current))
					var/mob/living/carbon/human/C = M.current
					var/heretic_text = C.get_heretic_symbol(H)
					if (heretic_text)
						M.known_people[H.real_name]["FHERESY"] = heretic_text


/datum/mind/proc/do_i_know(datum/mind/person, name)
	if(!person && !name)
		return
	if(person)
		var/mob/living/carbon/human/H = person.current
		if(!istype(H))
			return
		for(var/P in known_people)
			if(H.real_name == P)
				return TRUE
	if(name)
		for(var/P in known_people)
			if(name == P)
				return TRUE

/datum/mind/proc/become_unknown_to(person) //we are removed from mind
	if(!person)
		return
	if(person == src)
		return
	var/datum/mind/M = person
	var/mob/living/carbon/human/H = current
	if(M.known_people && istype(H))
		M.known_people -= H.real_name


/datum/mind/proc/unknow_all_people()
	known_people = list()


/datum/mind/proc/display_known_people(mob/user)
	if(!user)
		return
	if(!known_people.len)
		return
	known_people = sortList(known_people)
	var/contents = "<center>People that [name] knows:</center><BR>"
	for(var/P in known_people)
		var/fcolor = known_people[P]["VCOLOR"]
		if(!fcolor)
			continue
		var/fjob = known_people[P]["FJOB"]
		var/fgender = known_people[P]["FGENDER"]
		var/fage = known_people[P]["FAGE"]
		var/fspecies = known_people[P]["FSPECIES"]
		var/fheresy = known_people[P]["FHERESY"]
		var/link
		var/rumors
		var/mob/living/carbon/human/H
		for(var/mob/living/carbon/human/cand in GLOB.player_list)
			if(cand.real_name == P)
				H = cand
				break
		if(H)
			link = (H.flavortext || H.headshot_link || H.ooc_notes)
			rumors = (length(H.rumour_cached) || length(H.noble_gossip_cached))
			if(fjob == "unknown") // this can be 'unknown' if people are added to our known list too soon in roundstart; so we want to refresh the cache here
				known_people[P]["FJOB"] = (H.get_role_title() || "unknown")
				fjob = known_people[P]["FJOB"]
		if(fcolor && fjob)
			if (fheresy)
				contents +="<B><font color=#f1d669>[fheresy]</font></B> "
			contents += "<B>[link ? "<a style='margin: 0px; padding: 0px;' href='?src=[REF(H)];task=view_headshot;overridevisible=1'>" : ""]<font color=#[fcolor];text-shadow:0 0 10px #8d5958, 0 0 20px #8d5958, 0 0 30px #8d5958, 0 0 40px #8d5958, 0 0 50px #e60073, 0 0 60px #8d5958, 0 0 70px #8d5958;>[P]</font>[link ? "</a>" : ""]</B>[rumors ? " <a style='margin: 0px; padding: 0px;' href='?src=[REF(H)];task=view_rumours_gossip;'>?</a>" : ""]<BR>[fjob], [capitalize(fgender)], [fspecies], [fage]"
			contents += "<BR>"

	var/datum/browser/popup = new(user, "PEOPLEIKNOW", "", 260, 400)
	popup.set_content(contents)
	popup.open()


/datum/mind/proc/get_language_holder()
	if(!language_holder)
		var/datum/language_holder/L = current.get_language_holder(shadow=FALSE)
		language_holder = L.copy(src)

	return language_holder

/datum/mind/proc/set_current(mob/new_current)
	if(new_current && QDELETED(new_current))
		CRASH("Tried to set a mind's current var to a qdeleted mob, what the fuck")
	if(current)
		UnregisterSignal(src, COMSIG_QDELETING)
	current = new_current
	if(current)
		RegisterSignal(src, COMSIG_QDELETING, PROC_REF(clear_current))

/datum/mind/proc/clear_current(datum/source)
	SIGNAL_HANDLER
	set_current(null)

/datum/mind/proc/transfer_to(mob/new_character, force_key_move = 0)
	if(current)	// remove ourself from our old body's mind variable
		current.mind = null
		UnregisterSignal(current, COMSIG_MOB_DEATH)
		SStgui.on_transfer(current, new_character)

	if(!language_holder)
		var/datum/language_holder/mob_holder = new_character.get_language_holder(shadow = FALSE)
		language_holder = mob_holder.copy(src)

	if(key)
		if(new_character.key != key)					//if we're transferring into a body with a key associated which is not ours
			if(new_character.key)

				new_character.ghostize(1)						//we'll need to ghostize so that key isn't mobless.
	else
		key = new_character.key

	if(new_character.mind)								//disassociate any mind currently in our new body's mind variable
		new_character.mind.current = null

	var/datum/atom_hud/antag/hud_to_transfer = antag_hud//we need this because leave_hud() will clear this list
	var/mob/living/old_current = current
	if(current)
		current.transfer_observers_to(new_character)	//transfer anyone observing the old character to the new one
	current = new_character								//associate ourself with our new body
	new_character.mind = src							//and associate our new body with ourself
	for(var/datum/antagonist/A in antag_datums)	//Makes sure all antag datums effects are applied in the new body
		A.on_body_transfer(old_current, current)
	if(iscarbon(new_character))
		var/mob/living/carbon/C = new_character
		C.last_mind = src
	transfer_antag_huds(hud_to_transfer)				//inherit the antag HUD
	transfer_actions(new_character)
	transfer_martial_arts(new_character)
	if(old_current?.skills)
		old_current.skills.set_current(new_character)

	RegisterSignal(new_character, COMSIG_MOB_DEATH, PROC_REF(set_death_time), TRUE)
	if(active || force_key_move)

		new_character.key = key		//now transfer the key to link the client to our new body
	if(new_character.client)
		LAZYCLEARLIST(new_character.client.recent_examines)
	new_character.update_fov_angles()

	SEND_SIGNAL(src, COMSIG_MIND_TRANSFERRED, old_current)
	SEND_SIGNAL(new_character, COMSIG_MOB_MIND_TRANSFERRED_INTO, old_current)
	if(!isnull(old_current))
		SEND_SIGNAL(old_current, COMSIG_MOB_MIND_TRANSFERRED_OUT_OF, current)



/datum/mind/proc/attune_aspect(datum/magic_aspect/aspect, variant, choice_spell)
	if(!aspect)
		return FALSE
	var/max_majors = LAZYLEN(mage_aspect_config) ? mage_aspect_config["major"] : MAX_MAJOR_ASPECTS
	var/max_minors = LAZYLEN(mage_aspect_config) ? mage_aspect_config["minor"] : MAX_MINOR_ASPECTS
	var/has_mastery = LAZYLEN(mage_aspect_config) ? mage_aspect_config["mastery"] : FALSE
	switch(aspect.aspect_type)
		if(ASPECT_MAJOR)
			if(LAZYLEN(major_aspects) >= max_majors)
				if(current)
					to_chat(current, span_warning("I cannot attune to another major aspect."))
				return FALSE
			LAZYADD(major_aspects, aspect)
		if(ASPECT_MINOR)
			if(LAZYLEN(minor_aspects) >= max_minors)
				if(current)
					to_chat(current, span_warning("I cannot attune to another minor aspect."))
				return FALSE
			LAZYADD(minor_aspects, aspect)
	// Auto-resolve the choice spell if none was passed: prefer one the player already has, else first in list.
	if(!choice_spell && length(aspect.choice_spells))
		for(var/candidate in aspect.choice_spells)
			if(has_spell(candidate))
				choice_spell = candidate
				break
		if(!choice_spell)
			choice_spell = aspect.choice_spells[1]
	aspect.grant_ordered(src, choice_spell)
	// Apply variant swaps — explicit variant takes priority, mastery config gets "mastery" by default
	if(variant)
		aspect.apply_variant(src, variant)
	else if(has_mastery)
		aspect.apply_variant(src, "mastery")
	ensure_mage_basics()
	return TRUE

/datum/mind/proc/remove_aspect(datum/magic_aspect/aspect, list/skip_spells)
	if(!aspect)
		return FALSE
	aspect.revoke_spells(src, skip_spells)
	switch(aspect.aspect_type)
		if(ASPECT_MAJOR)
			LAZYREMOVE(major_aspects, aspect)
		if(ASPECT_MINOR)
			LAZYREMOVE(minor_aspects, aspect)
	return TRUE

/datum/mind/proc/remove_all_aspects()
	for(var/datum/magic_aspect/aspect in major_aspects)
		remove_aspect(aspect)
	for(var/datum/magic_aspect/aspect in minor_aspects)
		remove_aspect(aspect)

/datum/mind/proc/has_aspect(aspect_type_path)
	for(var/datum/magic_aspect/aspect in major_aspects)
		if(aspect.type == aspect_type_path)
			return TRUE
	for(var/datum/magic_aspect/aspect in minor_aspects)
		if(aspect.type == aspect_type_path)
			return TRUE
	return FALSE

/datum/mind/proc/get_aspect_color()
	if(LAZYLEN(major_aspects))
		var/datum/magic_aspect/first = major_aspects[1]
		return first.school_color
	return GLOW_COLOR_ARCANE

/datum/mind/proc/get_aspect_reset_remaining()
	return ASPECT_RESET_BUDGET - aspect_resets_used

/datum/mind/proc/can_reset_aspect(datum/magic_aspect/aspect)
	if(!aspect)
		return FALSE
	var/cost = (aspect.aspect_type == ASPECT_MAJOR) ? ASPECT_RESET_COST_MAJOR : ASPECT_RESET_COST_MINOR
	return get_aspect_reset_remaining() >= cost

/datum/mind/proc/spend_aspect_reset(datum/magic_aspect/aspect)
	if(!aspect)
		return FALSE
	var/cost = (aspect.aspect_type == ASPECT_MAJOR) ? ASPECT_RESET_COST_MAJOR : ASPECT_RESET_COST_MINOR
	if(get_aspect_reset_remaining() < cost)
		return FALSE
	aspect_resets_used += cost
	return TRUE

/datum/mind/proc/can_reset_utility()
	return get_aspect_reset_remaining() >= ASPECT_RESET_COST_UTILITY

/datum/mind/proc/spend_utility_reset()
	if(!can_reset_utility())
		return FALSE
	aspect_resets_used += ASPECT_RESET_COST_UTILITY
	return TRUE

/datum/mind/proc/can_reset_choice()
	return get_aspect_reset_remaining() >= ASPECT_RESET_COST_CHOICE

/datum/mind/proc/spend_choice_reset()
	if(!can_reset_choice())
		return FALSE
	aspect_resets_used += ASPECT_RESET_COST_CHOICE
	return TRUE

/// Swap a live aspect's choice spell, reinserting the new pick at the old one's slot in the action bar.
/datum/mind/proc/swap_choice_spell(datum/magic_aspect/aspect, new_choice)
	if(!aspect || !new_choice || !(new_choice in aspect.choice_spells))
		return FALSE
	if(aspect.chosen_spell == new_choice)
		return FALSE
	var/old_path = aspect.resolve_variant_spell(aspect.chosen_spell)
	var/new_path = aspect.resolve_variant_spell(new_choice)
	var/insert_index
	if(aspect.chosen_spell)
		var/datum/existing = get_spell(old_path, specific = TRUE)
		if(existing)
			insert_index = spell_list.Find(existing)
			RemoveSpell(existing)
	aspect.chosen_spell = new_choice
	if(has_spell(new_path, specific = TRUE))
		aspect.claim_utility_spell(src, new_path)
		rebuild_action_order()
		return TRUE
	var/datum/action/cooldown/spell/new_spell = new new_path
	aspect.mark_aspect_spell(new_spell)
	if(new_path != new_choice)
		new_spell.desc = "[new_spell.desc]\n<b>Variant:</b> [capitalize(aspect.applied_variant)]"
	if(insert_index && insert_index <= length(spell_list) + 1)
		spell_list.Insert(insert_index, new_spell)
		new_spell.Grant(current)
	else
		AddSpell(new_spell)
	rebuild_action_order()
	return TRUE

/datum/mind/proc/set_death_time()
	last_death = world.time

/datum/mind/proc/store_memory(new_text)
	var/newlength = length(memory) + length(new_text)
	if (newlength > MAX_MESSAGE_LEN * 100)
		memory = copytext(memory, -newlength-MAX_MESSAGE_LEN * 100)
	memory += "[new_text]<BR>"

/datum/mind/proc/wipe_memory()
	memory = null

// Datum antag mind procs
/datum/mind/proc/add_antag_datum(datum_type_or_instance, team, admin_panel)
	if(!datum_type_or_instance)
		return
	var/datum/antagonist/A
	if(!ispath(datum_type_or_instance))
		A = datum_type_or_instance
		if(!istype(A))
			return
	else
		A = new datum_type_or_instance()
	//Choose snowflake variation if antagonist handles it
	var/datum/antagonist/S = A.specialization(src)
	if(S && S != A)
		qdel(A)
		A = S
	if(!A.can_be_owned(src))
		qdel(A)
		return
	A.owner = src
	LAZYADD(antag_datums, A)
	A.create_team(team)
	var/datum/team/antag_team = A.get_team()
	if(antag_team)
		antag_team.add_member(src)
	if(admin_panel) //Admin panelled has special behaviour with zombie
		A.on_gain(TRUE)
	else
		A.on_gain()
	if(A.overrides_forlorne_vice)
		var/datum/charflaw/forlorne/forlorne_vice = current?.get_flaw(/datum/charflaw/forlorne)
		forlorne_vice?.antag_override(current)
	log_game("[key_name(src)] has gained antag datum [A.name]([A.type])")
	var/client/picked_client = current?.client
	picked_client?.mob?.mind.picking = FALSE
	return A

/datum/mind/proc/remove_antag_datum(datum_type)
	if(!datum_type)
		return
	var/datum/antagonist/A = has_antag_datum(datum_type)
	if(A)
		A.on_removal()
		return TRUE


/datum/mind/proc/remove_all_antag_datums() //For the Lazy amongst us.
	for(var/a in antag_datums)
		var/datum/antagonist/A = a
		A.on_removal()

/datum/mind/proc/has_antag_datum(datum_type, check_subtypes = TRUE)
	if(!datum_type)
		return
	. = FALSE
	for(var/a in antag_datums)
		var/datum/antagonist/A = a
		if(check_subtypes && istype(A, datum_type))
			return A
		else
			if(istype(A))
				if(A.type == datum_type)
					return A


/datum/mind/proc/has_spellmiracle_block_antag()
	for(var/antag_type in SPELLMIRACLE_BLOCK_ANTAGS)
		if(has_antag_datum(antag_type))
			return TRUE
	return FALSE

/datum/mind/proc/remove_traitor()
	remove_antag_datum(/datum/antagonist/traitor)


/datum/mind/proc/remove_all_antag() //For the Lazy amongst us.
	remove_traitor()

/datum/mind/proc/equip_traitor(employer = "The Syndicate", silent = FALSE, datum/antagonist/uplink_owner)
	return


//Link a new mobs mind to the creator of said mob. They will join any team they are currently on, and will only switch teams when their creator does.

/datum/mind/proc/enslave_mind_to_creator(mob/living/creator)
	enslaved_to = creator

	current.faction |= creator.faction
	creator.faction |= current.faction

	if(creator.mind.special_role)
		message_admins("[ADMIN_LOOKUPFLW(current)] has been created by [ADMIN_LOOKUPFLW(creator)], an antagonist.")
		to_chat(current, span_danger("Despite my creators current allegiances, my true master remains [creator.real_name]. If their loyalties change, so do yours. This will never change unless my creator's body is destroyed."))

/datum/mind/proc/show_memory(mob/recipient, window=1)
	if(!recipient)
		recipient = current
	var/output = "<B>[current.real_name]'s Memories:</B><br>"
	output += memory

	if(personal_objectives.len)
		output += "<B>Personal Objectives:</B>"
		var/personal_count = 1
		for(var/datum/objective/objective in personal_objectives)
			output += "<br><B>Personal Goal #[personal_count]</B>: [objective.explanation_text][objective.completed ? " (COMPLETED)" : ""]"
			personal_count++
		output += "<br>"

	var/list/all_objectives = list()
	for(var/datum/antagonist/A in antag_datums)
		output += A.antag_memory
		all_objectives |= A.objectives

	if(all_objectives.len)
		output += "<B>Objectives:</B>"
		var/antag_obj_count = 1
		for(var/datum/objective/objective in all_objectives)
			output += "<br><B>[objective.flavor] #[antag_obj_count]</B>: [objective.explanation_text][objective.completed ? " (COMPLETED)" : ""]"
			antag_obj_count++

	if(window)
		recipient << browse(output,"window=memory")
	else if(all_objectives.len || memory || personal_objectives.len)
		to_chat(recipient, "<i>[output]</i>")

// Graggar culling event - tells people where the other is.
/datum/mind/proc/recall_culling(mob/recipient, window=1)
	var/output = "<B>[recipient.real_name]'s Rival:</B><br>"
	for(var/datum/culling_duel/D in GLOB.graggar_cullings)
		var/mob/living/carbon/human/challenger = D.challenger.resolve()
		var/mob/living/carbon/human/target = D.target.resolve()
		var/obj/item/organ/heart/target_heart = D.target_heart.resolve()
		var/obj/item/organ/heart/challenger_heart = D.challenger_heart.resolve()
		var/target_heart_location
		var/challenger_heart_location

		if(target_heart)
			target_heart_location = target_heart.owner ? target_heart.owner.prepare_deathsight_message() : LOWER_TEXT(get_area_name(target_heart))

		if(challenger_heart)
			challenger_heart_location = challenger_heart.owner ? challenger_heart.owner.prepare_deathsight_message() : LOWER_TEXT(get_area_name(challenger_heart))

		if(recipient == challenger)
			if(target)
				if(target_heart && target_heart.owner && target_heart.owner != target) // Rival is not gone but their heart is in someone else
					output += "<br>[target.real_name], the [target.job]"
					output += "<br>Your rival's heart beats in [target_heart.owner.real_name]'s chest in [target_heart_location]"
					output += "<br>Retrieve and consume it to claim victory! Graggar will not forgive failure."
				else
					output += "<br>[target.real_name], the [target.job]"
					output += "<br>Eat your rival's heart before they eat YOURS! Graggar will not forgive failure."
			else if(target_heart)
				if(target_heart.owner && target_heart.owner != recipient)
					output += "<br>Rival's Heart"
					output += "<br>It's currently inside [target_heart.owner.real_name]'s chest in [target_heart_location]"
					output += "<br>Your rival's heart beats in another's chest. Retrieve and consume it to claim victory!"
				else
					output += "<br>Rival's Heart"
					output += "<br>It's somewhere in the [target_heart_location]"
					output += "<br>Your rival's heart is exposed bare! Consume it to claim victory!"
			else
				continue

		else if(recipient == target)
			if(challenger)
				if(challenger_heart && challenger_heart.owner && challenger_heart.owner != challenger) // Rival is not gone but their heart is in someone else
					output += "<br>[challenger.real_name], the [challenger.job]"
					output += "<br>Your rival's heart beats in [challenger_heart.owner.real_name]'s chest in [challenger_heart_location]"
					output += "<br>Retrieve and consume it to claim victory! Graggar will not forgive failure."
				else
					output += "<br>[challenger.real_name], the [challenger.job]"
					output += "<br>Eat your rival's heart before he eat YOURS! Graggar will not forgive failure."
			else if(challenger_heart)
				if(challenger_heart.owner && challenger_heart.owner != recipient)
					output += "<br>Rival's Heart"
					output += "<br>It's currently inside [challenger_heart.owner.real_name]'s chest in [challenger_heart_location]"
					output += "<br>Your rival's heart beats in another's chest. Retrieve and consume it to claim victory!"
				else
					output += "<br>Rival's Heart"
					output += "<br>It's somewhere in the [challenger_heart_location]"
					output += "<br>Your rival's heart is exposed bare! Consume it to claim victory!"
			else
				continue

	if(window)
		recipient << browse(output,"window=memory")

/datum/mind/Topic(href, href_list)
	if(!check_rights(R_ADMIN))
		return

	var/self_antagging = usr == current

	if(href_list["add_antag"])
		add_antag_wrapper(text2path(href_list["add_antag"]),usr)
	if(href_list["remove_antag"])
		var/datum/antagonist/A = locate(href_list["remove_antag"]) in antag_datums
		if(!istype(A))
			to_chat(usr,span_warning("Invalid antagonist ref to be removed."))
			return
		A.admin_remove(usr)

	if (href_list["role_edit"])
		var/new_role = input(usr, "Select new role", "Assigned role", assigned_role) as null|anything in sortList(get_all_jobs())
		if (!new_role)
			return
		message_admins(span_danger("[key_name_admin(usr)] changed the assigned role of [key_name_admin(src)] from [assigned_role] to [new_role]."))
		if(current)
			current.log_message("had their assigned role changed from [assigned_role] to [new_role] by [key_name(usr)]", LOG_ADMIN)
		else
			log_admin("[key_name(usr)] changed the assigned role of [key_name(src)] from [assigned_role] to [new_role].")
		assigned_role = new_role

	else if (href_list["memory_edit"])
		var/new_memo = copytext(sanitize(input(usr, "Write new memory", "Memory", memory) as null|message),1,MAX_MESSAGE_LEN)
		if (isnull(new_memo))
			return
		message_admins(span_danger("[key_name_admin(usr)] edited the memory of [key_name_admin(src)]."))
		if(current)
			current.log_message("had their memory edited by [key_name(usr)]: [new_memo]", LOG_ADMIN)
		else
			log_admin("[key_name(usr)] edited the memory of [key_name(src)]: [new_memo]")
		memory = new_memo

	else if (href_list["obj_edit"] || href_list["obj_add"])
		var/objective_pos //Edited objectives need to keep same order in antag objective list
		var/def_value
		var/datum/antagonist/target_antag
		var/datum/objective/old_objective //The old objective we're replacing/editing
		var/datum/objective/new_objective //New objective we're be adding

		if(href_list["obj_edit"])
			for(var/datum/antagonist/A in antag_datums)
				old_objective = locate(href_list["obj_edit"]) in A.objectives
				if(old_objective)
					target_antag = A
					objective_pos = A.objectives.Find(old_objective)
					break
			if(!old_objective)
				to_chat(usr,"Invalid objective.")
				return
		else
			if(href_list["target_antag"])
				var/datum/antagonist/X = locate(href_list["target_antag"]) in antag_datums
				if(X)
					target_antag = X
			if(!target_antag)
				switch(antag_datums.len)
					if(0)
						target_antag = add_antag_datum(/datum/antagonist/custom)
					if(1)
						target_antag = antag_datums[1]
					else
						var/datum/antagonist/target = input(usr, "Which antagonist gets the objective:", "Antagonist", "(new custom antag)") as null|anything in sortList(antag_datums) + "(new custom antag)"
						if (QDELETED(target))
							return
						else if(target == "(new custom antag)")
							target_antag = add_antag_datum(/datum/antagonist/custom)
						else
							target_antag = target

		if(!GLOB.admin_objective_list)
			generate_admin_objective_list()

		if(old_objective)
			if(old_objective.name in GLOB.admin_objective_list)
				def_value = old_objective.name

		var/selected_type = input(usr, "Select objective type:", "Objective type", def_value) as null|anything in GLOB.admin_objective_list
		selected_type = GLOB.admin_objective_list[selected_type]
		if (!selected_type)
			return

		if(!old_objective)
			//Add new one
			new_objective = new selected_type
			new_objective.owner = src
			new_objective.admin_edit(usr)
			target_antag.objectives += new_objective
			message_admins("[key_name_admin(usr)] added a new objective for [current]: [new_objective.explanation_text]")
			log_admin("[key_name(usr)] added a new objective for [current]: [new_objective.explanation_text]")
		else
			if(old_objective.type == selected_type)
				//Edit the old
				old_objective.admin_edit(usr)
				new_objective = old_objective
			else
				//Replace the old
				new_objective = new selected_type
				new_objective.owner = src
				new_objective.admin_edit(usr)
				target_antag.objectives -= old_objective
				target_antag.objectives.Insert(objective_pos, new_objective)
			message_admins("[key_name_admin(usr)] edited [current]'s objective to [new_objective.explanation_text]")
			log_admin("[key_name(usr)] edited [current]'s objective to [new_objective.explanation_text]")

	else if (href_list["obj_delete"])
		var/datum/objective/objective
		for(var/datum/antagonist/A in antag_datums)
			objective = locate(href_list["obj_delete"]) in A.objectives
			if(istype(objective))
				A.objectives -= objective
				break
		if(!objective)
			to_chat(usr,"Invalid objective.")
			return
		//qdel(objective) Needs cleaning objective destroys
		message_admins("[key_name_admin(usr)] removed an objective for [current]: [objective.explanation_text]")
		log_admin("[key_name(usr)] removed an objective for [current]: [objective.explanation_text]")

	else if(href_list["obj_completed"])
		var/datum/objective/objective
		for(var/datum/antagonist/A in antag_datums)
			objective = locate(href_list["obj_completed"]) in A.objectives
			if(istype(objective))
				objective = objective
				break
		if(!objective)
			to_chat(usr,"Invalid objective.")
			return
		objective.completed = !objective.completed
		log_admin("[key_name(usr)] toggled the win state for [current]'s objective: [objective.explanation_text]")
	else if (href_list["common"])
		switch(href_list["common"])
			if("undress")
				message_admins(span_danger("[key_name_admin(usr)] undressed [key_name_admin(src)]."))
				if(current)
					current.log_message("had all their items dropped by [key_name(usr)]", LOG_ADMIN)
				else
					log_admin("[key_name(usr)] undressed [key_name(src)].")
				for(var/obj/item/W in current)
					current.dropItemToGround(W, TRUE) //The 1 forces all items to drop, since this is an admin undress.
	else if (href_list["obj_announce"])
		announce_objectives()

	//Something in here might have changed my mob
	if(self_antagging && (!usr || !usr.client) && current.client)
		usr = current
	traitor_panel()


/// Gets only antagonist objectives
/datum/mind/proc/get_antag_objectives()
	var/list/antag_objectives = list()
	for(var/datum/antagonist/antag_datum_ref in antag_datums)
		antag_objectives |= antag_datum_ref.objectives
	return antag_objectives

/// Gets only personal objectives
/datum/mind/proc/get_personal_objectives()
	return personal_objectives?.Copy() || list()

/// Gets all objectives (both types)
/datum/mind/proc/get_all_objectives()
	return get_personal_objectives() + get_antag_objectives()

/// Announces only antagonist objectives
/datum/mind/proc/announce_antagonist_objectives()
	var/obj_count = 1
	for(var/datum/antagonist/antag_datum_ref in antag_datums)
		if(length(antag_datum_ref.objectives))
			to_chat(current, span_notice("Your [antag_datum_ref.name] objectives:"))
			for(var/datum/objective/O in antag_datum_ref.objectives)
				O.update_explanation_text()
				to_chat(current, "<B>[O.flavor] #[obj_count]</B>: [O.explanation_text]")
				obj_count++

/// Announces only personal objectives
/datum/mind/proc/announce_personal_objectives()
	if(length(personal_objectives))
		var/personal_count = 1
		for(var/datum/objective/O in personal_objectives)
			O.update_explanation_text()
			to_chat(current, "<B>Personal Goal #[personal_count]</B>: [O.explanation_text]")
			personal_count++

/// Announce all objectives (both types)
/datum/mind/proc/announce_objectives()
	announce_personal_objectives()
	announce_antagonist_objectives()

/datum/mind/proc/make_Traitor()
	if(!(has_antag_datum(/datum/antagonist/traitor)))
		add_antag_datum(/datum/antagonist/traitor)


/datum/mind/proc/AddSpell(datum/spell_or_action, mob/living/user)
	if(!spell_or_action)
		return

	// New action-based spell system
	if(istype(spell_or_action, /datum/action/cooldown/spell))
		var/datum/action/cooldown/spell/new_spell = spell_or_action

		// check exclusivity
		for(var/datum/action/cooldown/spell/S in spell_list)
			if(S.exclusive_group && S.exclusive_group == new_spell.exclusive_group)
				if(S != new_spell)
					qdel(new_spell)
				return // already have one of this group

		for(var/datum/action/cooldown/spell/present in spell_list)
			if(present.name == new_spell.name && present.type == new_spell.type)
				if(present != new_spell)
					qdel(new_spell)
				return
		spell_list += new_spell
		new_spell.Grant(current)
		if(bump_trailing_spells())
			rebuild_action_order()
		if(length(spell_list) == 1 && current)
			addtimer(CALLBACK(src, PROC_REF(show_spell_tip)), 3 SECONDS)
		return

	// Old proc_holder spell system
	var/obj/effect/proc_holder/spell/S = spell_or_action
	for(var/obj/effect/proc_holder/spell/present_spell in spell_list)
		if(present_spell.name == S.name && present_spell.type == S.type)
			if(present_spell != S)
				qdel(S)
			return
	spell_list += S
	S.action.Grant(current)
	if(bump_trailing_spells())
		rebuild_action_order()
	if(user)
		S.on_gain(user)
	if(length(spell_list) == 1 && current)
		addtimer(CALLBACK(src, PROC_REF(show_spell_tip)), 3 SECONDS)

/// Ensure arcyne ward and prestidigitation are present.
/// Arcyne Ward is skipped if a dragonhide/crystalhide variant is already present (those replace it).
/datum/mind/proc/ensure_mage_basics()
	if(!current || !HAS_TRAIT(current, TRAIT_ARCYNE))
		return

	// Arcyne Ward - only granted to classes whose aspect config explicitly enables it
	var/allow_ward = mage_aspect_config && mage_aspect_config["ward"]
	if(allow_ward)
		var/datum/action/cooldown/spell/conjure_arcyne_ward/base_ward
		var/datum/action/cooldown/spell/conjure_arcyne_ward/variant_ward
		for(var/datum/action/cooldown/spell/conjure_arcyne_ward/ward in spell_list)
			if(ward.type == /datum/action/cooldown/spell/conjure_arcyne_ward)
				base_ward = ward
			else
				variant_ward = ward
		if(variant_ward)
			if(base_ward)
				RemoveSpell(base_ward)
		else if(base_ward)
			var/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/active_ward = base_ward.conjured_ward
			if(active_ward)
				base_ward.conjured_ward = null
				active_ward.linked_spell = null
			RemoveSpell(base_ward)
			var/datum/action/cooldown/spell/conjure_arcyne_ward/new_ward_spell = new /datum/action/cooldown/spell/conjure_arcyne_ward
			AddSpell(new_ward_spell)
			if(active_ward && !QDELETED(active_ward))
				new_ward_spell.conjured_ward = active_ward
				active_ward.linked_spell = new_ward_spell
				new_ward_spell.regen_action?.build_all_button_icons()
		else
			AddSpell(new /datum/action/cooldown/spell/conjure_arcyne_ward)
	else
		// Strip any base arcyne ward the mage no longer qualifies for (e.g. attuned a major aspect)
		for(var/datum/action/cooldown/spell/conjure_arcyne_ward/ward in spell_list)
			if(ward.type != /datum/action/cooldown/spell/conjure_arcyne_ward)
				continue
			if(ward.conjured_ward && !QDELETED(ward.conjured_ward))
				qdel(ward.conjured_ward)
			RemoveSpell(ward)

	if(!get_spell(/datum/action/cooldown/spell/touch/prestidigitation))
		AddSpell(new /datum/action/cooldown/spell/touch/prestidigitation)

	rebuild_action_order()


/datum/mind/proc/show_spell_tip()
	if(current)
		to_chat(current, span_nicegreen("Tip: Ctrl-Click any spell button to enter rearrangement mode. Your bar will glow green, spells cannot be cast and you can drag one button onto another to swap them in place. Ctrl-Click again to lock in and re-enable casting. Hotkeys are bound left to right (Alt 1 to Alt 9 default), matching the numbers shown on the buttons. Shift-click a spell to learn more about it."))

/datum/mind/proc/setup_mage_aspects(list/config, grant_attunement = TRUE)
	mage_aspect_config = config
	if(grant_attunement && current)
		ADD_TRAIT(current, TRAIT_LEYLINE_ATTUNEMENT, TRAIT_GENERIC)
	ensure_mage_basics()
	check_learnspell()

/datum/mind/proc/get_spell_point_cost(spell_path)
	if(!ispath(spell_path, /datum/action/cooldown/spell))
		return 0
	var/datum/action/cooldown/spell/S = spell_path
	return initial(S.point_cost)

/datum/mind/proc/is_utility_learned(spell_path)
	for(var/datum/action/cooldown/spell/S in spell_list)
		if(S.type == spell_path && S.utility_learned)
			return TRUE
	return FALSE

/datum/mind/proc/get_utility_points_spent(list/exclude_path_strs)
	var/total = 0
	for(var/path in GLOB.utility_spells)
		if(exclude_path_strs && ("[path]" in exclude_path_strs))
			continue
		if(!is_utility_learned(path))
			continue
		total += get_spell_point_cost(path)
	return total

/datum/mind/proc/has_remaining_aspect_picks()
	if(!LAZYLEN(mage_aspect_config))
		return FALSE
	var/list/config = mage_aspect_config
	if(LAZYLEN(major_aspects) < (config["major"] || 0))
		return TRUE
	if(LAZYLEN(minor_aspects) < (config["minor"] || 0))
		return TRUE
	var/max_util = config["utilities"] || 0
	return (max_util > 0) && (get_utility_points_spent() < max_util)

/datum/mind/proc/check_learnspell()
	// Aspect config system — LearnSpell only appears until the first binding.
	// After that, the spellbook handles edit mode.
	if(LAZYLEN(mage_aspect_config))
		if(!has_remaining_aspect_picks())
			RemoveSpell(/datum/action/cooldown/spell/learnspell)
			rebuild_action_order()
			return
		if(!has_spell(/datum/action/cooldown/spell/learnspell))
			AddSpell(new /datum/action/cooldown/spell/learnspell())
		rebuild_action_order()
		return

	// Arcyne casters without aspects still need learnspell to open the aspect picker
	if(current)
		if(HAS_TRAIT(current, TRAIT_ARCYNE) && !LAZYLEN(major_aspects))
			if(!has_spell(/datum/action/cooldown/spell/learnspell))
				AddSpell(new /datum/action/cooldown/spell/learnspell())
			rebuild_action_order()
			return

	return

/datum/mind/proc/has_spell(spell_type, specific = FALSE)
	// Extract type from instance if passed one
	if(istype(spell_type, /obj/effect/proc_holder))
		var/obj/instanced_spell = spell_type
		spell_type = instanced_spell.type
	else if(istype(spell_type, /datum/action/cooldown/spell))
		var/datum/action/cooldown/spell/instanced_spell = spell_type
		spell_type = instanced_spell.type

	for(var/datum/spell as anything in spell_list)
		if(specific && spell.type == spell_type)
			return TRUE
		else if(!specific && istype(spell, spell_type))
			return TRUE
	return FALSE

/datum/mind/proc/get_spell(spell_type, specific = FALSE)
	var/spell_path = spell_type
	if(istype(spell_type, /obj/effect/proc_holder))
		var/obj/effect/proc_holder/instanced_spell = spell_type
		spell_path = instanced_spell.type
	else if(istype(spell_type, /datum/action/cooldown/spell))
		var/datum/action/cooldown/spell/instanced_spell = spell_type
		spell_path = instanced_spell.type

	for(var/datum/spell as anything in spell_list)
		if(specific && spell.type == spell_path)
			return spell
		else if(!specific && istype(spell, spell_path))
			return spell
	return FALSE

/datum/mind/proc/owns_soul()
	return soulOwner == src

//To remove a specific spell from a mind
/datum/mind/proc/RemoveSpell(datum/spell)
	if(!spell)
		return FALSE

	// Handle type paths directly — match by type in spell_list
	if(ispath(spell))
		for(var/datum/S in spell_list)
			if(S.type == spell)
				spell_list -= S
				qdel(S)
				return TRUE
		return FALSE

	// Handle new action-based spells
	if(istype(spell, /datum/action/cooldown/spell))
		var/datum/action/cooldown/spell/action_spell = spell
		for(var/datum/action/cooldown/spell/S in spell_list)
			if(S.name == action_spell.name && S.type == action_spell.type)
				spell_list -= S
				qdel(S)
				return TRUE
		// Also try matching by type path (when passed a typepath-instantiated reference)
		for(var/datum/action/cooldown/spell/S in spell_list)
			if(S.type == action_spell.type)
				spell_list -= S
				qdel(S)
				return TRUE
		return FALSE

	// Handle old proc_holder spells
	var/obj/effect/proc_holder/spell/proc_spell = spell
	for(var/X in spell_list)
		if(!istype(X, /obj/effect/proc_holder/spell))
			continue
		var/obj/effect/proc_holder/spell/S = X
		if(S.name == proc_spell.name && S.type == proc_spell.type)
			spell_list -= S
			qdel(S)
			return TRUE
	return FALSE

/datum/mind/proc/RemoveAllSpells()
	for(var/datum/S in spell_list)
		RemoveSpell(S)
	for(var/datum/SP in current.actions)
		RemoveSpell(SP)

/// Keep prestidigitation and learnspell at the end of the spell list when new spells are granted.
/datum/mind/proc/bump_trailing_spells()
	var/static/list/trailing_types = list(
		/datum/action/cooldown/spell/touch/prestidigitation,
		/datum/action/cooldown/spell/learnspell,
	)
	var/list/trailing = list()
	for(var/path in trailing_types)
		for(var/datum/S in spell_list)
			if(S.type == path)
				trailing += S
	if(!length(trailing))
		return FALSE
	var/offset = length(spell_list) - length(trailing)
	var/already_ordered = TRUE
	for(var/i in 1 to length(trailing))
		if(spell_list[offset + i] != trailing[i])
			already_ordered = FALSE
			break
	if(already_ordered)
		return FALSE
	spell_list -= trailing
	spell_list += trailing
	return TRUE

/datum/mind/proc/rebuild_action_order()
	if(!current)
		return
	var/list/ordered_spell_actions = list()
	for(var/datum/entry in spell_list)
		var/datum/action/entry_action
		if(istype(entry, /datum/action/cooldown/spell))
			entry_action = entry
		else if(istype(entry, /obj/effect/proc_holder/spell))
			var/obj/effect/proc_holder/spell/P = entry
			entry_action = P.action
		if(!entry_action || !(entry_action in current.actions))
			continue
		ordered_spell_actions += entry_action
	var/list/result = list()
	var/next_spell = 1
	for(var/datum/action/A in current.actions)
		if(A in ordered_spell_actions)
			if(next_spell <= length(ordered_spell_actions))
				result += ordered_spell_actions[next_spell]
				next_spell++
		else
			result += A
	while(next_spell <= length(ordered_spell_actions))
		result += ordered_spell_actions[next_spell]
		next_spell++
	current.actions = result
	current.update_action_buttons()

/datum/mind/proc/refresh_spell_buttons()
	if(!current?.client)
		return
	current.update_mob_action_buttons(ALL, TRUE)
	current.update_action_buttons()

/datum/mind/proc/spell_list_entry_for_action(datum/action/A)
	if(A in spell_list)
		return A
	for(var/obj/effect/proc_holder/spell/P in spell_list)
		if(P.action == A)
			return P
	return null

/// Adopt the visible action-bar order as the canonical spell_list order, so entering
/// rearrangement mode can't snap a drifted bar to a stale order on the first swap.
/datum/mind/proc/sync_spell_list_to_actions()
	if(!current)
		return
	var/list/new_order = list()
	for(var/datum/action/A in current.actions)
		var/datum/entry = spell_list_entry_for_action(A)
		if(entry && !(entry in new_order))
			new_order += entry
	for(var/datum/entry in spell_list)
		if(!(entry in new_order))
			new_order += entry
	spell_list = new_order

/datum/mind/proc/swap_spell_order(datum/action/a, datum/action/b)
	if(!a || !b || a == b)
		return FALSE
	var/datum/entry_a = spell_list_entry_for_action(a)
	var/datum/entry_b = spell_list_entry_for_action(b)
	if(!entry_a || !entry_b)
		return FALSE
	spell_list.Swap(spell_list.Find(entry_a), spell_list.Find(entry_b))
	rebuild_action_order()
	return TRUE

/datum/mind/proc/transfer_martial_arts(mob/living/new_character)
	if(!ishuman(new_character))
		return
	if(martial_art)
		if(martial_art.base) //Is the martial art temporary?
			martial_art.remove(new_character)
		else
			martial_art.teach(new_character)

/datum/mind/proc/transfer_actions(mob/living/new_character)
	if(current && current.actions)
		for(var/datum/action/A in current.actions)
			A.Grant(new_character)
	transfer_mindbound_actions(new_character)

/datum/mind/proc/transfer_mindbound_actions(mob/living/new_character)
	for(var/X in spell_list)
		// New action-based spells ARE actions — grant them directly
		if(istype(X, /datum/action/cooldown/spell))
			var/datum/action/cooldown/spell/action_spell = X
			action_spell.Grant(new_character)
		// Old proc_holder spells have a separate action wrapper
		else if(istype(X, /obj/effect/proc_holder/spell))
			var/obj/effect/proc_holder/spell/S = X
			S.action?.Grant(new_character)

/datum/mind/proc/disrupt_spells(delay, list/exceptions = New())
	for(var/X in spell_list)
		// New action-based spells use cooldown system
		if(istype(X, /datum/action/cooldown/spell))
			var/datum/action/cooldown/spell/action_spell = X
			var/dominated = FALSE
			for(var/type in exceptions)
				if(istype(action_spell, type))
					dominated = TRUE
					break
			if(dominated)
				continue
			action_spell.StartCooldownSelf(delay)
		// Old proc_holder spells use charge_counter recharge system
		else if(istype(X, /obj/effect/proc_holder/spell))
			var/obj/effect/proc_holder/spell/S = X
			var/dominated = FALSE
			for(var/type in exceptions)
				if(istype(S, type))
					dominated = TRUE
					break
			if(dominated)
				continue
			S.charge_counter = delay
			S.action?.build_all_button_icons()
			INVOKE_ASYNC(S, TYPE_PROC_REF(/obj/effect/proc_holder/spell, start_recharge))

/datum/mind/proc/get_ghost(even_if_they_cant_reenter, ghosts_with_clients)
	for(var/mob/dead/observer/G in (ghosts_with_clients ? GLOB.player_list : GLOB.dead_mob_list))
		if(G.mind == src)
			if(G.can_reenter_corpse || even_if_they_cant_reenter)
				return G
			break

/datum/mind/proc/grab_ghost(force)
	var/mob/dead/observer/G = get_ghost(even_if_they_cant_reenter = force)
	. = G
	if(G)
		G.reenter_corpse()


/datum/mind/proc/has_objective(objective_type)
	for(var/datum/antagonist/A in antag_datums)
		for(var/O in A.objectives)
			if(istype(O,objective_type))
				return TRUE

/// Setter for the assigned_role job datum.sync_mind()
/datum/mind/proc/set_assigned_role(datum/job/new_role)
	if(!istype(new_role))
		new_role = ispath(new_role) ? SSjob.GetJobType(new_role) : SSjob.GetJob(new_role)
	if(assigned_role == new_role)
		return assigned_role
	. = assigned_role
	assigned_role = new_role

/mob/proc/sync_mind()
	mind_initialize()	//updates the mind (or creates and initializes one if one doesn't exist)
	mind.active = 1		//indicates that the mind is currently synced with a client

/datum/mind/proc/has_martialart(string)
	if(martial_art && martial_art.id == string)
		return martial_art
	return FALSE

/mob/dead/new_player/sync_mind()
	return

/mob/dead/observer/sync_mind()
	return

//Initialisation procs
/mob/proc/mind_initialize()
	if(mind)
		mind.key = key

	else
		mind = new /datum/mind(key)
		SSticker.minds += mind
	if(!mind.name)
		mind.name = real_name
	mind.current = src
	AddComponent(/datum/component/area_ambience)

/mob/living/carbon/mind_initialize()
	..()
	last_mind = mind

//HUMAN
/mob/living/carbon/human/mind_initialize()
	..()
	if(!mind.assigned_role)
		mind.assigned_role = "Unassigned" //default

//AI
/mob/living/silicon/ai/mind_initialize()
	..()
	mind.assigned_role = "AI"

//BORG
/mob/living/silicon/robot/mind_initialize()
	..()
	mind.assigned_role = "Cyborg"

//PAI
/mob/living/silicon/pai/mind_initialize()
	..()
	mind.assigned_role = ROLE_PAI
	mind.special_role = ""

/datum/mind/proc/add_sleep_experience(skill, amt, silent = FALSE, show_xp = TRUE)
	sleep_adv.add_sleep_experience(skill, amt, silent, show_xp)

/datum/mind/proc/add_personal_objective(datum/objective/O)
	if(!istype(O))
		return FALSE
	personal_objectives += O
	O.owner = src
	return TRUE

/datum/mind/proc/remove_personal_objective(datum/objective/O)
	personal_objectives -= O
	qdel(O)

/datum/mind/proc/clear_personal_objectives()
	for(var/O in personal_objectives)
		qdel(O)
	personal_objectives.Cut()

/proc/handle_special_items_retrieval(mob/user, atom/host_object)
	if(user.mind && isliving(user))
		if(user.mind.special_items && user.mind.special_items.len)
			var/item = tgui_input_list(user, "What will I take?", "STASH", null|user.mind.special_items)
			if(item)
				if(user.Adjacent(host_object))
					if(user.mind.special_items[item])
						// Don't charge for non-triumph derived item of the same name
						var/base_name = item
						var/datum/loadout_item/LI
						if(copytext(item, -length(TRIUMPH_STASH_SUFFIX)) == TRIUMPH_STASH_SUFFIX)
							base_name = copytext(item, 1, length(item) - length(TRIUMPH_STASH_SUFFIX) + 1)
							LI = GLOB.loadout_items_by_name[base_name]
						if(LI?.triumph_cost)
							var/discounted_cost = max(0, LI.triumph_cost - user.mind.triumph_discount_remaining)
							if(discounted_cost > 0 && !SStriumphs.can_afford(user.ckey, discounted_cost))
								to_chat(user, span_warning("I can't afford [item] — I'd need [discounted_cost] more triumph."))
								return
							user.mind.triumph_discount_remaining = max(0, user.mind.triumph_discount_remaining - LI.triumph_cost)
							if(discounted_cost > 0)
								user.adjust_triumphs(-discounted_cost)
						var/path2item = user.mind.special_items[item]
						user.mind.special_items -= item
						var/obj/item/I = new path2item(user.loc)
						user.put_in_hands(I)
						if(!LI?.triumph_cost)
							I.special_item = TRUE
							I.smeltresult = /obj/item/natural/ash
							I.salvage_result = /obj/item/natural/ash
						var/list/metadata = user.mind.special_items_metadata[base_name]
						if(islist(metadata))
							if(metadata["color"])
								I.add_atom_colour(metadata["color"], FIXED_COLOUR_PRIORITY)
							if(metadata["detail_color"] && I.detail_tag)
								I.detail_color = metadata["detail_color"]
							if(metadata["altdetail_color"] && I.altdetail_tag)
								I.altdetail_color = metadata["altdetail_color"]
							if(metadata["custom_name_parsed"])
								I.name = metadata["custom_name_parsed"] // this is sanitized when we apply the markdown procesor
							else if(metadata["custom_name"])
								I.name = sanitize(metadata["custom_name"])
							if(metadata["custom_desc_parsed"])
								I.desc = metadata["custom_desc_parsed"] // this is sanitized when we apply the markdown procesor
							else if(metadata["custom_desc"])
								I.desc = html_encode(metadata["custom_desc"])
							I.update_icon()
