/mob/living/carbon/human
	var/tmp/vampire_conversion_prompt_active = FALSE

/mob/living/carbon/human/proc/add_bite_animation()
	remove_overlay(SUNDER_LAYER)
	var/mutable_appearance/bite_overlay = mutable_appearance('icons/effects/clan.dmi', "bite", -SUNDER_LAYER)
	overlays_standing[SUNDER_LAYER] = bite_overlay
	apply_overlay(SUNDER_LAYER)
	addtimer(CALLBACK(src, PROC_REF(remove_bite)), 1.5 SECONDS)

/mob/living/carbon/human/proc/remove_bite()
	remove_overlay(SUNDER_LAYER)

/mob/living/proc/drinksomeblood(mob/living/carbon/victim, sublimb_grabbed)
	if(world.time <= next_move)
		return
	if(world.time < last_drinkblood_use + 2 SECONDS)
		return
	if(!istype(victim))
		to_chat(src, span_warning("I can only drink blood from living, intelligent beings!"))
		return
	if(victim.dna?.species && (NOBLOOD in victim.dna.species.species_traits))
		to_chat(src, span_warning("They have no blood."))
		return
	if(victim.blood_volume <= 0)
		to_chat(src, span_warning("Sigh. No blood left."))
		return
	if(isfamiliar(victim)) // i hate vampcode you can't just set someone's vitae to 0 to turn off the mechanic noOOoo you have to do a snowflakey ass if statement in the
		to_chat(src, span_warning("This isn't blood...?"))
		return

	var/datum/antagonist/vampire/VDrinker = mind.has_antag_datum(/datum/antagonist/vampire)
	var/datum/antagonist/vampire/VVictim = victim.mind?.has_antag_datum(/datum/antagonist/vampire)

	if(ishuman(victim))
		var/mob/living/carbon/human/human_victim = victim
		human_victim.add_bite_animation()

	last_drinkblood_use = world.time
	changeNext_move(CLICK_CD_MELEE)

	victim.blood_volume = max(victim.blood_volume - 5, 0)
	victim.handle_blood()

	playsound(loc, 'sound/misc/drink_blood.ogg', vol = 50, vary = FALSE, extrarange = -4, ignore_walls = FALSE, quiet = TRUE)

	SEND_SIGNAL(src, COMSIG_LIVING_DRINKED_LIMB_BLOOD, victim)
	victim.visible_message(span_danger("[src] drinks from [victim]'s [parse_zone(sublimb_grabbed)]!"), \
					span_userdanger("[src] drinks from my [parse_zone(sublimb_grabbed)]!"), span_hear("..."), COMBAT_MESSAGE_RANGE, src)
	to_chat(src, span_warning("I drink from [victim]'s [parse_zone(sublimb_grabbed)]."))
	log_combat(src, victim, "drank blood from ")

	var/tox_drained = min(victim.getToxLoss(), 3) // no leeches? no problem!
	if(tox_drained > 0)
		victim.adjustToxLoss(-tox_drained)
		src.adjustToxLoss(tox_drained)

	if(!VDrinker)
		if(!(HAS_TRAIT(src, TRAIT_HORDE) || HAS_TRAIT(src, TRAIT_NASTY_EATER) || HAS_TRAIT(src, TRAIT_HEMOPHAGE) || HAS_TRAIT(src, TRAIT_SANGUIVORE)))
			to_chat(src, span_warning("I'm going to puke..."))
			addtimer(CALLBACK(src, TYPE_PROC_REF(/mob/living/carbon, vomit), 0, TRUE), rand(8 SECONDS, 15 SECONDS))
		if(HAS_TRAIT(src, TRAIT_HEMOPHAGE) && ishuman(src))
			var/mob/living/carbon/human/H = src // better nutrition/hydration from carbon blood than still blood
			H.adjust_nutrition(40)
			H.adjust_hydration(40)
			if(H.reagents)
				H.reagents.add_reagent(/datum/reagent/medicine/vital_essence, 22)
			if(H.blood_volume < BLOOD_VOLUME_NORMAL)
				H.blood_volume = min(H.blood_volume+35, BLOOD_VOLUME_NORMAL)
		return

	if(VDrinker && istype(victim.wear_neck, /obj/item/clothing/neck/roguetown/psicross/silver) || HAS_TRAIT(victim, TRAIT_SILVER_BLESSED))
		to_chat(src, span_silver("SILVER! MY BANE!"))
		src.adjust_fire_stacks(5, /datum/status_effect/fire_handler/fire_stacks/sunder)
		src.Stun(5)
		src.ignite_mob()
		addtimer(CALLBACK(src, TYPE_PROC_REF(/mob/living/carbon, vomit), 0, TRUE), rand(1 SECONDS, 2 SECONDS))
		return

	if(victim.mind?.has_antag_datum(/datum/antagonist/werewolf) || (victim.stat != DEAD && victim.mind?.has_antag_datum(/datum/antagonist/zombie)))
		to_chat(src, span_danger("I'm going to puke..."))
		addtimer(CALLBACK(src, TYPE_PROC_REF(/mob/living/carbon, vomit), 0, TRUE), rand(8 SECONDS, 15 SECONDS))
		return

	// some code witchcraft for blood ingest transfer, fuck sake
	var/blood_amount = max(1, round(BLOOD_VOLUME_MAXIMUM * 0.01))
	blood_amount = min(blood_amount, victim.blood_volume)
	victim.blood_volume = max(victim.blood_volume - blood_amount, 0)
	victim.handle_blood()
	var/datum/reagents/temp = new(blood_amount)
	temp.my_atom = src
	temp.add_reagent(/datum/reagent/blood, blood_amount)
	var/datum/reagent/blood/B = temp.has_reagent(/datum/reagent/blood)
	if(B)
		B.data = victim.get_blood_data()
	temp.trans_to(src, blood_amount, TRUE, TRUE, FALSE, src, FALSE, INGEST)

	if(VVictim)
		to_chat(src, span_userdanger("<b>YOU TRY TO COMMIT DIABLERIE ON [uppertext(victim)].</b>"))

	var/blood_handle
	if(victim.stat == DEAD)
		blood_handle |= BLOOD_PREFERENCE_DEAD
	else
		blood_handle |= BLOOD_PREFERENCE_LIVING

	if(HAS_TRAIT(victim, TRAIT_CLERGY) || HAS_TRAIT(victim, TRAIT_INQUISITION))
		blood_handle |= BLOOD_PREFERENCE_HOLY
	if(HAS_TRAIT(victim, TRAIT_CLERGY) || HAS_TRAIT(victim, TRAIT_INQUISITION) || HAS_TRAIT(victim, TRAIT_NOBLE))
		blood_handle |= BLOOD_PREFERENCE_FANCY //More variety
	if(VVictim)
		blood_handle |= BLOOD_PREFERENCE_KIN
		blood_handle	&= ~BLOOD_PREFERENCE_LIVING

	clan.handle_bloodsuck(src, blood_handle)

	if(victim.bloodpool > 0)
		var/used_vitae = 150
		victim.blood_volume = max(victim.blood_volume - 45, 0) // good fucking lord vampires are hungy, 50 blood per cycle?
		if(victim.bloodpool < used_vitae)	// We assume they're left with 250 vitae or less, so we take it all
			used_vitae = victim.bloodpool
			to_chat(src, span_warning("...But alas, only leftovers..."))
		victim.adjust_bloodpool(-used_vitae)
		victim.adjust_hydration(- used_vitae * 0.1)
		if(victim.mind && !victim.clan)
			used_vitae = used_vitae * CLIENT_VITAE_MULTIPLIER
		adjust_bloodpool(used_vitae)
		adjust_hydration(used_vitae * 0.1)
	else // Successful diablerie, yes, you can become a vampire lord by sucking him dry. Intentional!
		if(VVictim)
			AdjustMasquerade(-1)
			message_admins("[ADMIN_LOOKUPFLW(src)] successfully Diablerized [ADMIN_LOOKUPFLW(victim)]")
			log_attack("[key_name(src)] successfully Diablerized [key_name(victim)].")
			to_chat(src, span_danger("I have... Consumed my kindred!"))
			if(VVictim.generation > VDrinker.generation)
				VDrinker.generation = VVictim.generation
			VDrinker.research_points += VVictim.research_spent
			victim.death()
			victim.adjustBruteLoss(-50, TRUE)
			victim.adjustFireLoss(-50, TRUE)
			to_chat(victim, span_userdanger("I have been consumed by my kindred!"))
			visible_message(span_danger("Some dark energy begins to flow from [victim] into [src]...")) //reverse of siring, teehehe
			return
		else if(victim.blood_volume < BLOOD_VOLUME_SURVIVE && victim.stat != DEAD)
			to_chat(src, span_warning("This sad sacrifice for your own pleasure affects something deep in your mind."))
			AdjustMasquerade(-1)
			victim.death()
			return

	if(!victim.clan && victim.mind && ishuman(victim) && VDrinker.generation > GENERATION_THINBLOOD && victim.blood_volume <= BLOOD_VOLUME_BAD)
		var/datum/antagonist/vampire/vdrinker = mind?.has_antag_datum(/datum/antagonist/vampire)
		if((vdrinker.max_thralls <= 0) || (isnull(vdrinker.max_thralls || VDrinker.generation <= GENERATION_THINBLOOD))) //thin bloods or low level vampires can't make thralls, in case they get past the last check by leveling up off others
			to_chat(src, span_warning("I cannot sire thralls, my blood is too weak!"))
		else
			if(vdrinker.thrall_count >= vdrinker.max_thralls) //you've hit your max
				to_chat(src, span_warning("I cannot sire any more thralls.."))
			else
				if(alert(src, "Would you like to sire a new spawn?", "THE CURSE OF ASTRATA", "MAKE IT SO", "I RESCIND") != "MAKE IT SO")
					to_chat(src, span_warning("I decide [victim] is unworthy."))
				else
					visible_message(span_danger("[src] begins channeling their energies to [victim]!"))
					if(!do_mob(src, victim, 7 SECONDS, double_progress = TRUE, can_move = FALSE))
						to_chat(src, span_warning("I was interrupted during my siring!"))
						return
					if(HAS_TRAIT_FROM(victim, TRAIT_REFUSED_VAMP_CONVERT, REF(src)))
						to_chat(src, span_warning("[victim] has already refused your offer to sire them."))
						return

					if(victim.stat == DEAD) // If you accept the prompt as a corpse, you get turned into a corpse vampire, which RR's you pretty much
						return FALSE

					if(HAS_TRAIT(victim, TRAIT_UNLYCKERABLE))
						return FALSE

					var/mob/living/carbon/human/H = victim
					if(H.vampire_conversion_prompt_active)
						to_chat(src, span_warning("[victim] still fights the curse."))
						return
					INVOKE_ASYNC(victim, TYPE_PROC_REF(/mob/living/carbon/human, vampire_conversion_prompt), src)

/mob/living/carbon/human/proc/vampire_conversion_prompt(mob/living/carbon/sire)
	if(!mind || QDELETED(src))
		return

	if(vampire_conversion_prompt_active)
		return
	vampire_conversion_prompt_active = TRUE

	var/datum/antagonist/vampire/VDrinker = sire?.mind?.has_antag_datum(/datum/antagonist/vampire)
	if(!istype(VDrinker))
		vampire_conversion_prompt_active = FALSE
		return

	var/datum/mind/original_mind = mind
	if(stat != DEAD)
		apply_status_effect(/datum/status_effect/incapacitating/stun, VAMP_CONVERT_TIMEOUT)
		apply_status_effect(/datum/status_effect/incapacitating/knockdown, VAMP_CONVERT_TIMEOUT)

	var/vampire_choice = tgui_alert(
		src,
		"Would you like to rise as a lycker spawn?", //we don't mortally wound you, the vampyre does.
		"THE CURSE OF ASTRATA",
		list("MAKE IT SO", "I RESCIND"),
		VAMP_CONVERT_TIMEOUT
	)
	remove_status_effect(/datum/status_effect/incapacitating/stun)
	remove_status_effect(/datum/status_effect/incapacitating/knockdown)

	if(QDELETED(src) || !mind)
		vampire_conversion_prompt_active = FALSE
		return

	if(QDELETED(sire) || !sire?.mind)
		vampire_conversion_prompt_active = FALSE
		return

	VDrinker = sire.mind.has_antag_datum(/datum/antagonist/vampire)
	if(!istype(VDrinker))
		vampire_conversion_prompt_active = FALSE
		return

	if(vampire_choice != "MAKE IT SO")
		if(!vampire_choice)
			vampire_conversion_prompt_active = FALSE
			return

		if(HAS_TRAIT_FROM(src, TRAIT_REFUSED_VAMP_CONVERT, REF(sire)))
			to_chat(sire, span_danger("Your victim resists the curse once more."))
			vampire_conversion_prompt_active = FALSE
			return

		to_chat(
			sire,
			span_danger("The curse fails to take hold of [src], yet you still manage to squeeze the last drop of vitae out of them.")
		)
		sire.adjust_bloodpool(VITAE_PER_UNIQUE_CONVERSION_REJECT)
		ADD_TRAIT(src, TRAIT_REFUSED_VAMP_CONVERT, REF(sire))
		vampire_conversion_prompt_active = FALSE
		return

	if(stat == DEAD)
		revive(full_heal = TRUE)
	else
		heal_overall_damage(INFINITY, INFINITY)

	stat = CONSCIOUS

	remove_status_effect(/datum/status_effect/debuff/rotted_zombie)
	mind?.remove_antag_datum(/datum/antagonist/zombie)

	if(client)
		remove_verb(client, GLOB.ghost_verbs)
		client.init_verbs()

	visible_message(span_danger("Some dark energy begins to flow from [sire] into [src]..."))
	visible_message(span_red("[src] takes on a deathly paleness..."))

	original_mind?.transfer_to(src, TRUE)

	var/datum/antagonist/vampire/new_antag = new /datum/antagonist/vampire(
		incoming_clan = sire.clan,
		forced_clan = TRUE,
		generation = max(VDrinker.generation - 1, GENERATION_THINBLOOD)
	)

	mind?.add_antag_datum(new_antag)
	VDrinker.thrall_count++
	adjust_bloodpool(VAMP_CONVERT_BLOOD_GAIN)
	apply_status_effect(/datum/status_effect/incapacitating/stun, VAMP_CONVERT_POST_STUN)

	vampire_conversion_prompt_active = FALSE

	//rid the vamp reagents
	src.reagents.remove_reagent(/datum/reagent/vampsolution, 30) //remove all of our vamp bite reagents
	remove_status_effect(/datum/status_effect/debuff/vampbite) //status effect itself too

	Unconscious(20 SECONDS)
	sleep(10 SECONDS)
	to_chat(src, span_narsie("Death is not the end..."))
	visible_message(span_warning("[src] convulses on the floor momentarily..."))
	src.Jitter(15) //Convulse a bit.
	sleep(15 SECONDS)
	src.flash_fullscreen("redflash3")
	to_chat(src, span_cult("I arise anew, through death into a second lyfe, as an unnatural craving for blood and unbreakable enthrallment to another's will floods my mynd and senses."))
	to_chat(src, span_hypnophrase("My will is <b>[sire.clan.clan_leader]'s</b> command."))
	visible_message(span_red("[src]'s' eyes light up with an eerie crimson glow..."))
	return
