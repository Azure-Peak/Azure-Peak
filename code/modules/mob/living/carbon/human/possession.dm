/// hi did you know verbs can't have parameters even if said parameter has a default value. i hate dm
/mob/living/carbon/human/proc/release_vessel_verb()
	set name = "Release Vessel"
	set category = "RoleUnique.Displaced Soul"
	release_vessel(FALSE)

/// finds a displaced_soul corresponding to this vessel's initial inhabitant. if there is none (like if you call this on someone that's not possessed) it won't return anything
/mob/living/carbon/human/proc/get_displaced_soul()
	for(var/mob/dead/observer/eye/screye/displaced_soul/one_among_many in GLOB.displaced_souls)
		if(one_among_many.vessel == src)
			return one_among_many

///src is the vessel, currently-possessed, that we want to restore. given as a verb as a fallback for if spells or other options don't make sense
/mob/living/carbon/human/proc/release_vessel(dying = FALSE)
	if(!HAS_TRAIT(src, TRAIT_POSSESSED))
		return // just to be safe against spamclicks and thelike
	var/mob/dead/observer/eye/screye/displaced_soul/estranged_lux
	estranged_lux = get_displaced_soul()
	if(!estranged_lux) // where's your soul, sire
		return FALSE
	var/mob/living/carbon/human/original = estranged_lux.possessor // remove click intercepts because otherwise you can remotely make your recently-possessed vessel cast stuff
	for(var/mob/living/carbon/human/H in list(src, original))
		if(H.ranged_ability)
			H.ranged_ability.deactivate(H)
		var/datum/action/cooldown/active_cooldown = H.click_intercept
		if(istype(active_cooldown))
			active_cooldown.unset_click_ability(H, refund_cooldown = FALSE)
	if(!SEND_SIGNAL(src, COMSIG_MOB_POSSESS_RELEASE, estranged_lux, original, dying))			// handle things like HCT transfer
		return FALSE
	SEND_SIGNAL(original, COMSIG_MOB_POSSESS_RELEASE_OTHER, estranged_lux, src, dying)
	if(devotion)
		devotion.holder = original
		original.devotion = devotion
	devotion = estranged_lux.vessel_devotion													// swap the devotion objs back around
	patron = estranged_lux.vessel_patron														// and reset their patron
	mind.transfer_to(original) 																	// then transfer the mind back
	custom_descriptors[9] = estranged_lux.original_identity.custom_voice 						// reset the vessel's voice to the non-possessed one
	remove_mob_descriptor(get_descriptor_of_slot(MOB_DESCRIPTOR_SLOT_VOICE, mob_descriptors))
	add_mob_descriptor(estranged_lux.original_identity.descriptor_voice)
	voice_color = estranged_lux.original_identity.name_color
	estranged_lux.vessel_orig_mind.transfer_to(src)												// this should automatically set the key and thereby transfer the client - edit I WAS VERY WRONG
	key = estranged_lux.key																		// ????????
	estranged_lux.archived_skills.set_current(estranged_lux.vessel_skills ? original : src)		// for some reason this wasn't happening automatically on unpossess
	if(estranged_lux.vessel_skills)																// these are the same iff we DID NOT transfer over skills
		estranged_lux.vessel_skills.set_current(src)
	REMOVE_TRAIT(src, TRAIT_POSSESSED, null)													// we don't know what trait_source was, just clear it all
	remove_traits(list(TRAIT_UNLYCKERABLE, TRAIT_NONAMESTEAL, TRAIT_NOWW, TRAIT_UNCONVERTIBLE), TRAIT_POSSESSED) // we DO know the trait source for this though!
	QDEL_NULL(estranged_lux)																	// resets the state and clears the slate
	original.reset_perspective()																// needed for revs and such
	reset_perspective()
	original.clear_orphaned_actions()															// if remove_spells = FALSE this will be needed to prevent a familiar getting all the CM's spells for example
	remove_verb(src, /mob/living/carbon/human/proc/release_vessel_verb)							// well, you're already released. what do you want?
	// unlike possession we log AFTER the swap here so the names and ckeys are correct
	message_admins("[ADMIN_LOOKUPFLW(original)] has released possession of [ADMIN_LOOKUPFLW(src)].")
	log_game("[key_name(original)] has released possession of [key_name(src)].")
	UnregisterSignal(original, COMSIG_QDELETING)
	return TRUE

///src is the possessing mob, vessel is the mob to be possessed. role-agnostic and can be called on non-hags safely, have fun. set remove_spells to FALSE if you want the possessor to have access to the possessee's spells. set vessel_skills to TRUE if you want the vessel's skills to be used instead of the possessor's
/mob/living/carbon/human/proc/possess_vessel(mob/living/carbon/human/vessel, trait_source = TRAIT_GENERIC, remove_spells = TRUE, vessel_skills = FALSE)
	if(!vessel || QDELING(vessel) || HAS_TRAIT(vessel, TRAIT_POSSESSED) || vessel.ai_controller || !vessel.key || !vessel.mind?.active) // we want to make EXTRA sure nobody does anything stupid, here
		return FALSE
	var/datum/mind/vessel_orig_mind = vessel.mind // save this reference early incase make_observer fucks with it
	vessel.mind.current = null // don't do anything funky while we execute
	// if an ability is activated before the mind transfer, it'll be "phantom activated" after the transfer. this means it will appear activated, and clicking it will deactivate it, but the click intercept is still on the old mob. that's bad, so we manually deactivate it here
	for(var/mob/living/carbon/human/H in list(src, vessel))
		if(H.ranged_ability)
			H.ranged_ability.deactivate(H)
		var/datum/action/cooldown/active_cooldown = H.click_intercept
		if(istype(active_cooldown))
			active_cooldown.unset_click_ability(H, refund_cooldown = FALSE)
	// before ANYTHING else we need to clear the mob's spells so the hag won't have access to them. they'll get re-added when the hag
	// goes back to their original body and the vessel's original mind transfers back in
	if(remove_spells)
		for(var/X in vessel.mind.spell_list)
			// New action-based spells ARE actions — grant them directly
			if(istype(X, /datum/action/cooldown/spell))
				var/datum/action/cooldown/spell/action_spell = X
				action_spell.Remove(vessel)
			// Old proc_holder spells have a separate action wrapper
			else if(istype(X, /obj/effect/proc_holder/spell))
				var/obj/effect/proc_holder/spell/S = X
				S.action?.Remove(vessel)

	// log 2 admins here before we do the actual possession so the names and keys are correct
	message_admins("[ADMIN_LOOKUPFLW(src)] has possessed [ADMIN_LOOKUPFLW(vessel)].")
	log_game("[key_name(src)] has possessed [key_name(vessel)].")

	// ok so here's how this works. first, we ghostize the vessel and force them to orbit their old body.
	// we store a copy of the things that change (voice color and descriptor) using the namesteal datum, then transfer over the hag's.
	// we also move the hag curio tracker to the vessel, and add all the hag spells, then transfer the hag player into the vessel
	// when the ghost mob talks, the hag hears it as a psychic message, but nobody else can. they also can't move around or stop orbiting
	// when the hag relinquishes control, we remove the hag spells, transfer the hag curio tracker back, reset the name and voice colors
	// then transfer the hag back into the original mob, then move the ghostmob back into the vessel. i sincerely hope nothing breaks in that.
	// update 2026-08-25: how very glib. things did, in fact, break in that.
	var/mob/dead/observer/eye/screye/displaced_soul/dsoul = vessel.make_observer(/mob/dead/observer/eye/screye/displaced_soul, FALSE)
	if(!dsoul)
		return FALSE
	dsoul.vessel_devotion = vessel.devotion
	dsoul.vessel_patron = vessel.patron
	vessel.patron = src.patron
	if(devotion)					// this is nigh-useless for the case of hags specifically. however, given that this is a generic proc...
		devotion.holder = vessel
		vessel.devotion = devotion
		devotion = null
	dsoul.ManualFollow(vessel)
	dsoul.vessel = vessel
	dsoul.archived_skills = vessel_skills ? skills : vessel.skills	// if vessel_skills is false: possessor's skills → vessel.skills, vessel.skills → archived_skills
	dsoul.vessel_skills = vessel_skills ? vessel.skills : FALSE		// else: possessor's skills → archived_skills, vessel skills → vessel skills (after mind transfer tries to undo that)
	var/datum/skill_holder/vskills = vessel.skills
	dsoul.vessel_orig_mind = vessel_orig_mind
	dsoul.possessor = src
	dsoul.original_identity = vessel.make_hag_identity() // this is safe to use for more than just hags; it's just a datum primarily used to store identity for hag stuff. also this initializes the mob's custom_descriptors if they aren't already, which prevents a runtime a few lines down
	dsoul.key = vessel.key
	// we've already archived the original identity, so it's safe to make destructive changes here. something something yuri
	vessel.voice_color = voice_color
	vessel.remove_mob_descriptor(vessel.get_descriptor_of_slot(MOB_DESCRIPTOR_SLOT_VOICE, vessel.mob_descriptors))
	vessel.custom_descriptors[9] = custom_descriptors[9] // this is the voice. i hate that custom descriptor code uses magic numbers
	vessel.add_mob_descriptor(get_descriptor_of_slot(MOB_DESCRIPTOR_SLOT_VOICE, mob_descriptors))
	mind.transfer_to(vessel)
	if(vessel_skills)
		vskills.set_current(vessel)
	vessel.reset_perspective() // needed for revs and such
	ADD_TRAIT(vessel, TRAIT_POSSESSED, trait_source)
	vessel.add_traits(list(TRAIT_UNLYCKERABLE, TRAIT_NONAMESTEAL, TRAIT_NOWW, TRAIT_UNCONVERTIBLE), TRAIT_POSSESSED) // in general, conversion-type abilities affect the MIND, so we don't want them to be applied while you're possessed; we do need a universal trait here though!
	SEND_SIGNAL(vessel, COMSIG_MOB_POSSESS, dsoul, src)
	SEND_SIGNAL(src, COMSIG_MOB_POSSESS_OTHER, dsoul, vessel)
	add_verb(vessel, /mob/living/carbon/human/proc/release_vessel_verb) // failsafe: if a possession method doesn't add a revert method, they'll have a verb for it
	add_verb(dsoul, /mob/dead/observer/eye/screye/displaced_soul/proc/resist_possession) // failsafe: if a possessor is badfaithing/afk, or in certain ic circumstances, you can resist. what that does depends on the possession source
	vessel.RegisterSignal(src, COMSIG_QDELETING, PROC_REF(release_vessel_verb)) // in case something stupid happens
	return dsoul

/// removes all actions not belonging to a spell in the mind's spell list. good way to 'reset' actionlists after mind transfers
/mob/proc/clear_orphaned_actions()
	if(!mind || !length(mind.spell_list))
		return
	outer:
		for(var/datum/action/X in actions)
			for(var/spell in mind.spell_list)
				if(istype(spell, /datum/action/cooldown/spell))
					if(spell == X)
						continue outer
				else if(istype(spell, /obj/effect/proc_holder/spell))
					var/obj/effect/proc_holder/spell/S = spell
					if(X == S.action)
						continue outer
			X.Remove(src)

// both an escape hatch if the possessor is acting in bad faith, and an intended ic mechanic for certain types of possession. what it does depends on the possession source, so make sure to hook into COMSIG_DEAD_RESIST for your possession mechanic!
/mob/dead/observer/eye/screye/displaced_soul/proc/resist_possession()
	set name = "Resist Possession"
	set category = "RoleUnique.Displaced Soul"

	SEND_SIGNAL(src, COMSIG_DEAD_RESIST)
