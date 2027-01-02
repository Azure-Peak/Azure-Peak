GLOBAL_LIST_INIT(special_traits, build_special_traits())

#define SPECIAL_TRAIT(trait_type) GLOB.special_traits[trait_type]

/proc/build_special_traits()
	. = list()
	for(var/type in typesof(/datum/special_trait))
		if(is_abstract(type))
			continue
		.[type] = new type()
	return .

/proc/print_special_text(mob/user, trait_type)
	var/datum/special_trait/special = SPECIAL_TRAIT(trait_type)
	to_chat(user, span_notice("<b>[special.name]</b>"))
	to_chat(user, special.greet_text)
	if(special.req_text)
		to_chat(user, span_boldwarning("Requirements: [special.req_text]"))

/proc/try_apply_character_post_equipment(mob/living/carbon/human/character, client/player)
	var/datum/job/job
	if(character.job)
		job = SSjob.name_occupations[character.job]
	if(!job)
		// Apply the stuff if we dont have a job for some reason
		apply_character_post_equipment(character, player)
		return
	if(length(job.advclass_cat_rolls))
		// Dont apply the stuff, let adv class handler do it later
		return
	// Apply the stuff if we have a job that has no adv classes
	apply_character_post_equipment(character, player)

/proc/apply_character_post_equipment(mob/living/carbon/human/character, client/player)
	if(!player)
		player = character.client
	apply_charflaw_equipment(character, player)
	apply_prefs_virtue(character, player)
	apply_prefs_race_bonus(character, player)
	if(!HAS_TRAIT(character, TRAIT_NO_VOICEPACK_OVERRIDE)) //Only roundstart roles that jobload in, should use this. Prevents prefloaded voicepacks overriding yours.
		apply_voicepacks(character, player)
	if(player.prefs.char_toggles & CHAR_TOGGLE_DNR)
		apply_dnr_trait(character, player, TRAIT_GENERIC)
	if(SSgamemode?.dnr_round)
		apply_dnr_trait(character, player, MERCILESS_ROUND)
	if(SSgamemode?.lastlegs_round)
		apply_lastlegs_trait(character, player, MERCILESS_ROUND)
	if(player.prefs.qsr_pref)
		apply_qsr_trait(character, player)
	character.mind.triumph_discount_remaining = donator_triumph_discount(get_donator_tier(player.ckey))
	for(var/item_name in player.prefs.gear_list)
		var/datum/loadout_item/LI = GLOB.loadout_items_by_name[item_name]
		if(!LI)
			continue
		if(LI.triumph_cost)
			// Tag triumph cost items so that it is charged properly
			character.mind.special_items["[LI.name][TRIUMPH_STASH_SUFFIX]"] = LI.path
		else
			character.mind.special_items[LI.name] = LI.path
		character.mind.special_items_metadata[LI.name] = player.prefs.gear_list[item_name]
	var/datum/job/assigned_job = SSjob.GetJob(character.mind?.assigned_role)
	if(assigned_job)
		assigned_job.clamp_stats(character)
	check_trait_incompatibilities(character)
	apply_prefs_quirk(character, player) // this needs to be after all traits are applied, so that trait incompats will work
	character.calculate_energy()
	character.calculate_stamina()
	character.energy = character.max_energy

/// Check for incompatible traits and remove one of them
/proc/check_trait_incompatibilities(mob/living/carbon/human/H)
	// Easy Dismemberment & Critical Resistance get both cancelled out
	if(HAS_TRAIT(H, TRAIT_EASYDISMEMBER) && HAS_TRAIT(H, TRAIT_CRITICAL_RESISTANCE))
		REMOVE_TRAIT(H, TRAIT_EASYDISMEMBER, null) // Doesn't care for source, they ARE getting canceled
		REMOVE_TRAIT(H, TRAIT_CRITICAL_RESISTANCE, null)
		to_chat(H, span_warning("My limbs are too frail and my body too tough... the contradiction leaves me unable to resist critical wounds."))

	if(HAS_TRAIT(H, TRAIT_HEMOPHAGE) && (HAS_TRAIT(H, TRAIT_NOHUNGER) || HAS_TRAIT(H, TRAIT_NASTY_EATER)))
		to_chat(H, "My reliance on lyfeblood cannot be severed!")
		REMOVE_TRAIT(H, TRAIT_NOHUNGER, SPECIES_TRAIT)
		REMOVE_TRAIT(H, TRAIT_NASTY_EATER, null)

	var/datum/advclass/advclass = H.get_advclass_datum()
	if(advclass?.tempo_capable && H.mind.assigned_role != "Court Agent" && H.mind.assigned_role != "Adventurer" && H.mind.assigned_role != "Towner") // (Easier to filter these out than apply the bool to every subclass)
		if(!H.mind.has_antag_datum(/datum/antagonist/skeleton) && !H.mind.has_antag_datum(/datum/antagonist/lich) && !H.mind.has_antag_datum(/datum/antagonist/vampire) && !H.mind.has_antag_datum(/datum/antagonist/vampire/lord))
			ADD_TRAIT(H, TRAIT_TEMPO, SPECIES_TRAIT)
	return TRUE

/proc/apply_voicepacks(mob/living/carbon/human/character, client/player)
	if(player.prefs.voice_pack == VOICE_PACK_CUSTOM)
		var/datum/species/species = character.dna.species
		var/list/custom_lines = player.prefs.custom_voice_lines
		var/datum/voicepack/default_pack_f = species.soundpack_f || species.soundpack_m
		species.soundpack_m = new /datum/voicepack/custom(custom_lines, species.soundpack_m)
		species.soundpack_f = new /datum/voicepack/custom(custom_lines, default_pack_f)
		return

	if(player.prefs.voice_pack != "Default")
		var/datum/voicepack/VP = GLOB.voice_packs[GLOB.voice_packs_list[player.prefs.voice_pack]]
		character.dna.species.soundpack_m = VP
		character.dna.species.soundpack_f = VP


/proc/apply_prefs_virtue(mob/living/carbon/human/character, client/player)
	if (!player)
		player = character.client
	if (!player)
		return
	if (!player.prefs)
		return

	var/virtuous = FALSE
	var/species = character.dna.species

	if(player.prefs.statpack.virtuous)
		virtuous = TRUE

	var/datum/virtue/virtue_type = player.prefs.virtue
	var/datum/virtue/virtuetwo_type = player.prefs.virtuetwo
	var/datum/virtue/origin_type = player.prefs.virtue_origin
	var/language_type = player.prefs.extra_language
	if(virtue_type)
		if(virtue_check(virtue_type, species))
			apply_virtue(character, virtue_type, VIRTUE_SOURCE_CHOSEN)
		else
			to_chat(character, "Incorrect Virtue parameters! It will not be applied.")
	if(virtuetwo_type && virtuous)
		if(virtue_check(virtuetwo_type, species))
			apply_virtue(character, virtuetwo_type, VIRTUE_SOURCE_CHOSEN)
		else
			to_chat(character, "Incorrect Second Virtue parameters! It will not be applied.")
	if(origin_type)
		if((language_type && language_type != "None"))
			character.grant_language(language_type)
		if(origin_type.job_origin == TRUE)
			player.prefs.virtue_origin = origin_type.last_origin
		else
			if(origin_check(origin_type, species))
				apply_virtue(character, origin_type, VIRTUE_SOURCE_CHOSEN)
			else
				to_chat(character, "Incorrect Origin parameters! Resetting to default.")
				origin_type = new character.dna.species.origin_default
				apply_virtue(character, origin_type, VIRTUE_SOURCE_RACE)

/// Virtuous/fated alone, or two vices: lesser. Virtuous/fated AND two vices: lesser and greater. Neither: no quirks
/proc/get_quirk_slots(datum/preferences/prefs)
	. = 0
	if(prefs.statpack.virtuous)
		.++
	var/flaws = 0
	for(var/datum/charflaw/cf as anything in prefs.charflaws) // difficulty flaws don't count as each other's extra vice
		if(!cf::needs_extra_vice)
			flaws++
	if(flaws >= 2)
		.++

/proc/apply_prefs_quirk(mob/living/carbon/human/character, client/player)
	if (!player)
		player = character.client
	if (!player)
		return
	if (!player.prefs)
		return

	var/slots = get_quirk_slots(player.prefs)
	var/datum/quirk/lesser = player.prefs.quirklesser
	var/datum/quirk/greater = player.prefs.quirkgreater

	if(slots && lesser)
		if(quirk_check(lesser, player.prefs))
			apply_quirk(character, lesser)
		else
			to_chat(character, "Incorrect Lesser Quirk parameters! It will not be applied.")
	if((slots >= 2) && greater)
		if(quirk_check(greater, player.prefs))
			apply_quirk(character, greater)
		else
			to_chat(character, "Incorrect Greater Quirk parameters! It will not be applied.")

/proc/origin_check(datum/virtue/V, datum/species/species)
	if(!species || !V)
		return
	if(V)
		if(!istype(V,/datum/virtue/origin))
			return FALSE
		if(V.restricted == TRUE)
			if((species.type in V.races))
				return FALSE
		if(istype(V,/datum/virtue/origin/racial))
			if(!(species.type in V.races))
				return FALSE
		return TRUE
	return FALSE

/proc/apply_prefs_race_bonus(mob/living/carbon/human/character, client/player)
	if (!player)
		player = character.client
	if (!player)
		return
	if (!player.prefs)
		return
	if (!player.prefs.race_bonus || player.prefs.race_bonus == "None")
		return
	if(!length(character.dna.species.custom_selection))
		return
	var/bonus = player.prefs.race_bonus
	if(!(bonus in character.dna.species.custom_selection))
		return
	var/full_bonus
	full_bonus = character.dna.species.custom_selection[bonus]
	if(!full_bonus)
		return
	if(islist(full_bonus))
		var/list/bonuslist = full_bonus
		for(var/B in bonuslist)
			process_race_bonus_option(character, B, bonuslist)
	else
		process_race_bonus_option(character, full_bonus)

/proc/process_race_bonus_option(mob/living/carbon/human/character, bonus, list/parentlist)
	if(ispath(bonus))	//The bonus is a real path
		if(ispath(bonus, /datum/virtue))
			var/datum/virtue/v = bonus
			apply_virtue(character, new v, VIRTUE_SOURCE_RACE)
	if(bonus in MOBSTATS)
		var/statchange = 1
		if(parentlist)
			statchange = parentlist[bonus]
		character.change_stat(bonus, statchange)
	if(bonus in GLOB.roguetraits)
		ADD_TRAIT(character, bonus, SPECIES_TRAIT)

/proc/virtue_check(datum/virtue/V, datum/species/species)
	if(V)
		if(V.restricted)
			if((species.type in V.races))
				return FALSE
		if(V.type in species.restricted_virtues)
			return FALSE
		return TRUE
	return FALSE

/proc/quirk_check(datum/quirk/quirk, datum/preferences/prefs)
	if(quirk)
		if(LAZYLEN(quirk.restricted_species) && (prefs.pref_species.type in quirk.restricted_species))
			return FALSE
		if(LAZYLEN(quirk.restricted_virtues))
			if(prefs.virtue && (prefs.virtue.type in quirk.restricted_virtues))
				return FALSE
			if(prefs.statpack.virtuous && prefs.virtuetwo && (prefs.virtuetwo.type in quirk.restricted_virtues))
				return FALSE
		if(LAZYLEN(quirk.allowed_species) && !(prefs.pref_species.type in quirk.allowed_species))
			if(LAZYLEN(quirk.allowed_virtues) && ((prefs.virtue.type in quirk.allowed_virtues) || (prefs.statpack.virtuous && (prefs.virtuetwo.type in quirk.allowed_virtues))))
				return TRUE
			if(LAZYLEN(quirk.allowed_quirks) && ((prefs.quirklesser.type in quirk.allowed_quirks) || ((get_quirk_slots(prefs) == 2) && (prefs.quirkgreater.type in quirk.allowed_quirks))))
				return TRUE
			return FALSE
		return TRUE
	return FALSE

/proc/apply_charflaw_equipment(mob/living/carbon/human/character, client/player)
	var/has_extra_vice = FALSE
	var/needs_extra_vice = FALSE
	for(var/datum/charflaw/cf in character.charflaws) // difficulty flaws don't count as each other's extra vice
		if(cf.needs_extra_vice)
			needs_extra_vice = TRUE
		else
			has_extra_vice = TRUE
	for(var/datum/charflaw/cf in character.charflaws)
		cf.apply_post_equipment(character)
		record_featured_object_stat(FEATURED_STATS_VICES, cf.name)
	if(needs_extra_vice && !has_extra_vice)
		var/datum/charflaw/randflaw/rf = new()
		character.charflaws.Add(rf)
		rf.apply_post_equipment(character)

/proc/apply_dnr_trait(mob/living/carbon/human/character, client/player, source = TRAIT_GENERIC)
	ADD_TRAIT(player.mob, TRAIT_DNR, source)

/proc/apply_lastlegs_trait(mob/living/carbon/human/character, client/player, source = TRAIT_GENERIC)
	ADD_TRAIT(player.mob, TRAIT_LASTLEGS, source)

/proc/apply_qsr_trait(mob/living/carbon/human/character, client/player)
	ADD_TRAIT(player.mob, TRAIT_QUICKSILVERRESISTANT, TRAIT_GENERIC)

/proc/apply_special_trait_if_able(mob/living/carbon/human/character, client/player, trait_type)
	if(!charactet_eligible_for_trait(character, player, trait_type))
		log_game("SPECIALS: Failed to apply [trait_type] for [key_name(character)]")
		return FALSE
	log_game("SPECIALS: Applied [trait_type] for [key_name(character)] ([character.get_role_title()])")
	apply_special_trait(character, trait_type)
	return TRUE

/// Applies random special trait IF the client has specials enabled in prefs
/proc/apply_random_special_trait(mob/living/carbon/human/character, client/player)
	if(!player)
		player = character.client
	if(!player)
		return
	var/special_type = get_random_special_for_char(character, player)
	if(!special_type) // Ineligible for all of them, somehow
		return
	apply_special_trait(character, special_type)

/proc/charactet_eligible_for_trait(mob/living/carbon/human/character, client/player, trait_type)
	var/datum/special_trait/special = SPECIAL_TRAIT(trait_type)
	var/datum/job/job
	if(character.job)
		job = SSjob.name_occupations[character.job]
	if(!isnull(special.allowed_jobs))
		if(!job)
			return FALSE
		if(!(job.type in special.allowed_jobs))
			return FALSE
	if(!isnull(special.restricted_jobs) && job && (job.type in special.restricted_jobs))
		return FALSE
	if(!isnull(special.allowed_races) && !(character.dna.species.type in special.allowed_races))
		return FALSE
	if(!isnull(special.allowed_migrants))
		if(!character.migrant_type)
			return FALSE
		if(!(character.migrant_type in special.allowed_migrants))
			return FALSE
	if(!isnull(special.restricted_migrants) && character.migrant_type && (character.migrant_type in special.restricted_migrants))
		return FALSE
	if(!isnull(special.restricted_races) && (character.dna.species.type in special.restricted_races))
		return FALSE
	if(!isnull(special.allowed_sexes) && !(character.gender in special.allowed_sexes))
		return FALSE
	if(!isnull(special.allowed_ages) && !(character.age in special.allowed_ages))
		return FALSE
	if(!isnull(special.allowed_patrons) && !(character.patron.type in special.allowed_patrons))
		return FALSE
	if(!isnull(special.restricted_traits))
		var/has_trait
		for(var/trait in special.restricted_traits)
			if(HAS_TRAIT(character, trait))
				has_trait = TRUE
				break
		if(has_trait)
			return FALSE
	if(!special.can_apply(character))
		return FALSE
	return TRUE

/proc/get_random_special_for_char(mob/living/carbon/human/character, client/player)
	var/list/eligible_weight = list()
	for(var/trait_type in GLOB.special_traits)
		var/datum/special_trait/special = SPECIAL_TRAIT(trait_type)
		if(!charactet_eligible_for_trait(character, player, trait_type))
			continue
		eligible_weight[trait_type] = special.weight

	if(!length(eligible_weight))
		return null

	return pickweight(eligible_weight)

/proc/apply_special_trait(mob/living/carbon/human/character, trait_type, silent)
	var/datum/special_trait/special = SPECIAL_TRAIT(trait_type)
	special.on_apply(character, silent)
	if(!silent && special.greet_text)
		to_chat(character, special.greet_text)
