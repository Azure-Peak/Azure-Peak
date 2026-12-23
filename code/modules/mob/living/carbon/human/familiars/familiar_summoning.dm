/// proc for pulling a ghost in, creating a mob according to their prefs, then returning the new mob. summontype is used in the verbiage of some to_chats. plane must be a valid plane ("fae" "elemental" "infernal" or "void" currently)
/proc/awaken_familiar(mob/living/carbon/human/user, plane, summontype, where, atom/movable/anchor)
	var/has_anchor = !isnull(anchor)
	var/list/candidates = pollGhostCandidates("Do you want to play as a [summontype] for [user.real_name] ([user.get_role_title()])? You will materialize as [(plane == "infernal" || plane == "elemental")?"an":"a"] [plane] familiar.", ROLE_FAMILIAR, null, null, 10 SECONDS, POLL_IGNORE_MAGE_SUMMON)
	if(has_anchor && QDELETED(anchor))
		return FALSE
	if(!LAZYLEN(candidates))
		to_chat(user,span_warning("No candidate players available."))
		return FALSE
	var/list/preferred_candidates = list()
	for(var/mob/candidate in candidates)
		var/client/client_ref = candidate.client
		if(client_ref && client_ref.prefs && client_ref.prefs.familiar_prefs)
			if(!client_ref.prefs.familiar_prefs.familiar_species) // this is an old familiar prefs object again, woe! fix that shit
				client_ref.prefs.familiar_prefs.New(client_ref.prefs)
				to_chat(candidate, span_warning("Set your familiar prefs to be summoned as a [summontype]!"))
				continue // we skip the rest of the checks because they are not going to have prefs
			if(client_ref.prefs.familiar_prefs.familiar_species[plane] && client_ref.prefs.familiar_prefs.familiar_names[plane])
				if(client_ref.prefs.familiar_prefs.familiar_names[plane] in GLOB.chosen_names)
					// special case: realname conflict
					to_chat(client_ref, span_warning("Your familiar's name is already claimed, this round!"))
				else
					// you have all the required fields set for a familiar of this type, congrats you can be summoned
					preferred_candidates += candidate
			else if(!client_ref.prefs.familiar_prefs.familiar_names[plane])
				to_chat(candidate, span_warning("Set a name for your [plane] familiar in Familiar Preferences (Identity tab) to be summoned!"))
			else
				to_chat(candidate, span_warning("Set your familiar prefs to be summoned as a [summontype]!"))
		else
			// if not, we give you a hint to set your prefs so you can be summoned
			to_chat(candidate,span_warning("Set your familiar prefs to be summoned as a [summontype]!"))
	if(LAZYLEN(preferred_candidates)) // we found someone with settings for the correct planar origin: it's go time
		var/list/familiar_choices = list()
		for(var/mob/famcand in preferred_candidates)
			var/fam_species = GLOB.familiar_display_names[famcand.client.prefs.familiar_prefs.familiar_species[plane]]
			familiar_choices["[famcand.client.prefs.familiar_prefs.familiar_names[plane]] ([fam_species])"] = famcand
		var/pretty_choice = (length(familiar_choices) == 1 ? familiar_choices[1] : tgui_input_list(user,"Select a candidate to summon","ACROSS THE VEIL", familiar_choices))
		if(has_anchor && QDELETED(anchor))
			return FALSE
		if(!pretty_choice)
			return FALSE // this can only happen iffff the summoner disconnects at a bad time so we handle it gracefully
		var/mob/chosen = familiar_choices[pretty_choice]
		if(!chosen) //what the fuck
			to_chat(user, span_warning("Chosen target not found; maybe they disconnected?"))
			return FALSE
		var/mob/living/carbon/human/species/familiar/fam = chosen.summon_as_familiar(plane, user, where)
		if(fam)
			log_game("[key_name(user)] has summoned [key_name(chosen)] as '[fam.name]' ([initial(fam.name)]), \a [summontype].")
			return fam
	return FALSE // no candidates: sorry, no luck

/// plane: see familiars.dm in defines for valid values. user: technically optional for debugging. where: if it's null they'll be sent to nullspace so make sure you can get them out
/mob/proc/summon_as_familiar(plane, mob/living/carbon/human/user, where)
	var/datum/familiar_prefs/prefs = client?.prefs?.familiar_prefs
	if(!istype(prefs)) // uh oh
		to_chat(user, span_warning("Summoning failed: target has no valid familiar prefs, somehow."))
		return FALSE
	stop_sound_channel(CHANNEL_LOBBYMUSIC)
	var/to_summon = prefs.familiar_species[plane]
	var/mob/living/carbon/human/species/familiar/fam = new to_summon(where)
	fam.familiar_summoner = user
	fam.fully_replace_character_name(null, prefs.familiar_names[plane])
	fam.pronouns = (prefs.familiar_pronouns[plane] || THEY_THEM)
	fam.voice_color = prefs.familiar_voice_colors[plane]
	fam.gender = FEMALE // allows them to wear clothing, needed because of legacy code. i hate - whatever
	fam.visible_message(span_notice("[fam.summoning_emote]"))
	if(isnewplayer(src))
		var/mob/dead/new_player/new_src = src
		new_src.close_spawn_windows()
	if(!key)
		to_chat(user, span_warning("Summoning failed: src candidate has no key!"))
		return FALSE
	fam.key = src.key
	var/datum/mind/mind_datum = fam.mind
	if(!mind_datum)
		to_chat(user, span_warning("Summoning failed: mind transfer failed"))
		return FALSE
	if(fam.client)
		remove_verb(fam.client, GLOB.ghost_verbs)
	fam.client?.init_verbs()
	mind_datum.RemoveAllSpells()
	if(user)
		mind_datum.AddSpell(new /datum/action/cooldown/spell/message_summoner())
		user.mind?.AddSpell(new /datum/action/cooldown/spell/message_familiar())
	if(fam.inherent_spell)
		for(var/spell_path in fam.inherent_spell)
			if(ispath(spell_path))
				var/datum/action/cooldown/spell/spell_instance = new spell_path
				if(spell_instance)
					mind_datum.AddSpell(spell_instance)
	fam.set_cmode(FALSE)
	fam.mind.i_know_person(user)
	user?.mind?.i_know_person(fam)
	fam.STASPD = min((user?.STASPD || 10), 20) // so they can always keep up with their summoner
	var/faction_to_add = "[user?.mind?.current.real_name]_faction"
	fam.faction |= faction_to_add
	GLOB.chosen_names += fam.real_name
	GLOB.character_ckey_list[fam.real_name] = fam.ckey
	return fam

/mob/living/carbon/human/species/familiar/proc/send_summon_tutorial()
	var/tutorial = null
	if(istype(src, /mob/living/carbon/human/species/familiar/fae))
		tutorial = "[FAMILIAR_TUTORIAL_INTRO] The faewyld is a primal place, and those that grow beyond their station are often pruned... [FAMILIAR_TUTORIAL_REFUGE] grow. [FAMILIAR_TUTORIAL_OUTRO]."
	else if(istype(src, /mob/living/carbon/human/species/familiar/infernal))
		tutorial = "[FAMILIAR_TUTORIAL_INTRO] The hells are a brutal place, and those with ambition beyond their ability are often culled... [FAMILIAR_TUTORIAL_REFUGE] refuel. [FAMILIAR_TUTORIAL_OUTRO]... or at least, let them think that is your intent. In truth, you are a being of malevolence, and once you gain sufficient power to control them, you are under no obligation to refrain from acting on your malice." // t2 infernals can possess and act against their summoner. daemonbinding is, as it turns out, a bad idea!
	else if(istype(src, /mob/living/carbon/human/species/familiar/elemental))
		tutorial = "[FAMILIAR_TUTORIAL_INTRO] The depths are an unchanging place, and pebbles that stick up are eroded down... [FAMILIAR_TUTORIAL_REFUGE] accumulate. [FAMILIAR_TUTORIAL_OUTRO]."
	else
		tutorial = "You are a Void Drakeling: a being entirely new to this world, and all others. A fragment of draconic power torn from elsewhere, if you are ever to become as strong as what you were once part of, you must sate this hunger. Serve your creator, and be voracious; planar beings shall be the fuel for your ascension."
	spawn(5 SECONDS) // stagger these...
		to_chat(src, span_notice(tutorial))
	if(tutorial_message)
		spawn(10 SECONDS) // ...to avoid them being caught up in chat spam
			to_chat(src, tutorial_message)

/mob/living/proc/release_bound_familiar(turf/refund_loc)
	var/mob/living/carbon/human/species/familiar/fam
	for(var/mob/living/carbon/human/species/familiar/existing_fam in GLOB.alive_mob_list + GLOB.dead_mob_list)
		if(existing_fam.familiar_summoner == src)
			fam = existing_fam
	if(!istype(fam))
		return FALSE
	if(!isturf(fam.loc) && !istype(fam.loc, /obj/item/magic/familiar)) // if they're not in a vestige or on the ground, they might be possessing someone, so don't allow them to be desummoned
		to_chat(src, span_warning("The familiar or its vestige must be on the ground."))
		return FALSE
	if(QDELETED(fam))
		to_chat(src, span_warning("The familiar is already gone."))
		return
	to_chat(src, span_warning("You feel your link with [fam.name] break."))
	to_chat(fam, span_warning("You feel your link with [name] break, you are free."))

	fam.familiar_summoner = null
	GLOB.character_ckey_list -= fam.real_name

	mind?.RemoveSpell(/datum/action/cooldown/spell/message_familiar)
	mind?.RemoveSpell(/datum/action/cooldown/spell/release_familiar)
	fam.mind?.RemoveSpell(/datum/action/cooldown/spell/message_summoner)
	fam.mind?.unknow_all_people()

	if(istype(fam, /mob/living/carbon/human/species/familiar/void))
		var/static/list/refund_costs = list(/obj/item/magic/artifact = 1, /obj/item/magic/voidstone = 2, /obj/item/magic/leyline = 1)
		for(var/index in refund_costs)
			for(var/i in 1 to refund_costs[index])
				new index(refund_loc)

	var/exit_msg
	if(isdead(fam))
		exit_msg = "[fam.name]'s vestige vanishes in a puff of smoke."
	else
		exit_msg = "[fam.name] looks in the direction of [name] one last time, before opening a portal and vanishing into it."
	var/obj/item/vestige = fam.loc // can actually be a conjured weapon, vestige, or orb
	if(istype(vestige))
		QDEL_NULL(vestige)
	fam.visible_message(span_warning(exit_msg))
	QDEL_NULL(fam)
	return TRUE
