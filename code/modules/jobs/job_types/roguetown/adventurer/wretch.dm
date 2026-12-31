// Wretch, soft antagonists. Giving them 9 points as stat (matching mercs) on average since they're a driving antagonist on AP or assistant antagonist.
/datum/job/roguetown/wretch
	title = "Wretch"
	flag = WRETCH
	department_flag = ANTAGONIST
	faction = "Station"
	total_positions = 0
	spawn_positions = 0

	tutorial = "Somewhere in your lyfe, you fell to the wrong side of civilization. Hounded by the consequences of your actions, you spend your daes prowling the roads for easy marks and loose purses, scraping to get by."
	outfit = null
	outfit_female = null
	display_order = JDO_WRETCH
	show_in_credits = FALSE
	min_pq = 10
	max_pq = null

	obfuscated_job = TRUE
	class_categories = TRUE

	advclass_cat_rolls = list(CTAG_WRETCH = 20)
	PQ_boost_divider = 10
	round_contrib_points = 2

	announce_latejoin = FALSE
	wanderer_examine = TRUE
	advjob_examine = TRUE
	always_show_on_latechoices = TRUE
	job_reopens_slots_on_death = FALSE
	same_job_respawn_delay = 1 MINUTES
	virtue_restrictions = list(/datum/virtue/utility/zchurch_keyholder) //all wretch classes automatically get this ///
	job_traits = list(TRAIT_STEELHEARTED, TRAIT_OUTLAW, TRAIT_HERESIARCH, TRAIT_SELF_SUSTENANCE, TRAIT_ZURCH)
	job_subclasses = list(
		/datum/advclass/wretch/licker,
		/datum/advclass/wretch/deserter_knight,
		/datum/advclass/wretch/deserter,
		/datum/advclass/wretch/berserker,
		/datum/advclass/wretch/roguemage,
		/datum/advclass/wretch/necromancer,
		/datum/advclass/wretch/heretic,
		/datum/advclass/wretch/heretic/spy,
		/datum/advclass/wretch/outlaw,
		/datum/advclass/wretch/poacher,
		/datum/advclass/wretch/plaguebearer,
		/datum/advclass/wretch/mistwalker,
		/datum/advclass/wretch/pyromaniac,
		/datum/advclass/wretch/vigilante,
		/datum/advclass/wretch/munitioneer,
		/datum/advclass/wretch/pariah,
		/datum/advclass/wretch/profane_champion,
		/datum/advclass/wretch/heretic_spellblade,
		/datum/advclass/wretch/ancient_spellblade,
		/datum/advclass/wretch/ancient_deathknight,
		/datum/advclass/wretch/slasher,
		/datum/advclass/wretch/maestro,
		/datum/advclass/wretch/freeblade
	)
	has_subprefs = TRUE
	subpref_types = list(
		/datum/job_subpref/choice/subclass,
		/datum/job_subpref/choice/bounty_poster/wretch,
		/datum/job_subpref/choice/bounty_severity/wretch,
		/datum/job_subpref/text/bounty_crime,
	)

/datum/job_subpref/choice/bounty_poster/wretch
	note = "Set your Wretch-specific bounty here. If a global bounty is set, this will override it. Any fields set here will not prompt you at roundstart."

/datum/job_subpref/choice/bounty_severity/wretch/get_choices(datum/job/job)
	return get_bounty_choices(GLOB.wretch_severities)

/datum/job/roguetown/wretch/special_job_check(mob/dead/new_player/player)
	if(is_storyteller_soft_antag_blocked())
		return FALSE
	return ..()

/datum/job/roguetown/wretch/special_check_latejoin(client/C)
	if(is_storyteller_soft_antag_blocked())
		return FALSE
	return ..()

/datum/job/roguetown/wretch/after_spawn(mob/living/L, mob/M, latejoin = TRUE)
	..()
	if(L)
		var/mob/living/carbon/human/H = L
		// Assign wretch antagonist datum so wretches appear in antag list
		if(H.mind && !H.mind.has_antag_datum(/datum/antagonist/wretch))
			var/datum/antagonist/new_antag = new /datum/antagonist/wretch()
			H.mind.add_antag_datum(new_antag)

/datum/job/roguetown/wretch/on_round_removal(mob/M)
	// Respawn delay applies immediately
	if(same_job_respawn_delay && M.ckey)
		GLOB.job_respawn_delays[M.ckey] = world.time + same_job_respawn_delay
	// Delayed slot reopen after 1 hour — subclass always reopens, global slot only if garrison criteria met
	addtimer(CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(wretch_delayed_slot_reopen), M.advjob), 1 HOURS)

/datum/advclass/wretch/post_equip(mob/living/carbon/human/H)
	. = ..()
	var/obj/item/goldleech/leech = new(H)
	for(var/slot in list(SLOT_BACK_L, SLOT_BACK_R, SLOT_BELT))
		var/obj/item/container = H.get_item_by_slot(slot)
		if(container && SEND_SIGNAL(container, COMSIG_TRY_STORAGE_INSERT, leech, null, TRUE, TRUE))
			return
	qdel(leech)
	H.mind?.special_items["Goldleech"] = /obj/item/goldleech

/proc/wretch_select_bounty(mob/living/carbon/human/H)
	var/datum/wanted_bounty/bounty = new /datum/wanted_bounty/wretch(H)
	bounty.ask(H)

/// Returns an assoc list with all intermediate wretch scaling values for admin display.
/// If override_player_count is provided (e.g. from readied player count at roundstart), use that instead of the live joined list.
/proc/calculate_wretch_scaling(override_player_count)
	var/list/result = list()
	var/player_count = override_player_count || length(GLOB.joined_player_list)
	result["player_count"] = player_count
	var/cap = SSgamemode.current_storyteller?.wretch_slot_cap
	if(!SSgamemode.allow_vote && !isnull(SSgamemode.admin_slots["Wretch"]))
		cap = max(0, SSgamemode.admin_slots["Wretch"])
	if(isnull(cap))
		cap = 10
	result["cap"] = cap

	// Combat population (garrison + holy warriors + half-weight acolytes) - used for tier 2 and the readout.
	var/garrison_count = SSgamemode.garrison
	var/holy_count = SSgamemode.holy_warrior
	var/acolyte_count = SSgamemode.half_combatant
	var/combat_count = garrison_count + holy_count + FLOOR(acolyte_count * 0.5, 1)
	result["garrison"] = garrison_count
	result["holy_warrior"] = holy_count
	result["acolyte"] = acolyte_count
	result["combat_total"] = combat_count

	if(is_storyteller_soft_antag_blocked())
		result["tier1_slots"] = 0
		result["major_antag_active"] = FALSE
		result["tier2_extra"] = 0
		result["final_slots"] = 0
		return result

	// Check for major round antagonists (lich, vampire lord, any bandits) — they lock tier 2.
	var/major_antag_active = FALSE
	for(var/datum/antagonist/antag as anything in GLOB.antagonists)
		if(QDELETED(antag) || QDELETED(antag.owner))
			continue
		if(istype(antag, /datum/antagonist/lich) || istype(antag, /datum/antagonist/vampire/lord) || istype(antag, /datum/antagonist/bandit))
			major_antag_active = TRUE
			break
	result["major_antag_active"] = major_antag_active

	// Admin disabled soft scaling: wretches are fixed at the admin's chosen number (the cap), no pop scaling.
	if(!SSgamemode.allow_vote && !SSgamemode.soft_scaling)
		result["tier1_slots"] = cap
		result["tier2_extra"] = 0
		result["final_slots"] = cap
		return result

	// Tier 1: base 5, +1 per 10 players above 40, clamped to cap. (Unchanged preset scaling.)
	var/slots = 5
	if(player_count > 40)
		slots += floor((player_count - 40) / 10)
	slots = min(slots, cap)
	result["tier1_slots"] = slots

	// Tier 2: Garrison-gated expansion above 10, bounded by the cap.
	var/tier2_max = 0
	if(slots >= 10 && cap > 10 && !major_antag_active)
		tier2_max = min(max(0, combat_count - 10), 5, cap - slots)
		slots += tier2_max
	result["tier2_extra"] = tier2_max
	result["final_slots"] = max(0, min(slots, cap))

	return result

/proc/update_wretch_slots(override_player_count)
	var/datum/job/wretch_job = SSjob.GetJob("Wretch")
	if(!wretch_job)
		return
	if(wretch_job.admin_slot_override)
		return
	// Admin fine-tuning (the Wretch slot as a scaling cap) is handled inside calculate_wretch_scaling().
	var/list/scaling = calculate_wretch_scaling(override_player_count)
	var/slots = max(0, scaling["final_slots"])
	// Never reduce below current occupancy
	wretch_job.total_positions = max(wretch_job.current_positions, slots)
	wretch_job.spawn_positions = max(wretch_job.current_positions, slots)

/// Called after 1 hour delay when a wretch leaves the round.
/// Always reopens the subclass slot. Only reopens the global slot if garrison criteria make sense.
/proc/wretch_delayed_slot_reopen(advclass_name)
	// Always reopen the subclass slot
	if(advclass_name)
		var/datum/advclass/target_class = SSrole_class_handler.get_advclass_by_name(advclass_name)
		if(target_class)
			SSrole_class_handler.adjust_class_amount(target_class, -1)

	var/datum/job/wretch_job = SSjob.GetJob("Wretch")
	if(!wretch_job)
		return
	wretch_job.current_positions = max(0, wretch_job.current_positions - 1)
	update_scaling_slots()

/// Returns an assoc list with intermediate adventurer scaling values for admin display.
/// If override_player_count is provided (e.g. from readied player count at roundstart), use that instead of the live joined list.
/proc/calculate_adventurer_scaling(override_player_count)
	var/list/result = list()
	var/player_count = override_player_count || length(GLOB.joined_player_list)
	result["player_count"] = player_count

	// Adventurer slots absorb the wretch headroom each pantheon forfeits below the original 15-slot ceiling.
	var/cap = SSgamemode.current_storyteller?.wretch_slot_cap
	if(isnull(cap))
		cap = 10
	var/wretch_offset = max(0, 15 - cap)
	result["wretch_offset"] = wretch_offset

	var/slots = 20 + wretch_offset
	if(player_count > 70)
		slots += floor((player_count - 70) / 10) * 2
	slots = min(slots, 40 + wretch_offset)
	result["final_slots"] = slots

	return result

/proc/update_adventurer_slots(override_player_count)
	var/datum/job/adventurer_job = SSjob.GetJob("Adventurer")
	if(!adventurer_job)
		return
	var/list/scaling = calculate_adventurer_scaling(override_player_count)
	var/slots = scaling["final_slots"]
	// Never reduce below current value, so admin-opened slots aren't overwritten.
	adventurer_job.total_positions = max(adventurer_job.total_positions, slots)
	adventurer_job.spawn_positions = max(adventurer_job.spawn_positions, slots)

/// Convenience proc to update both wretch and adventurer scaling in one call.
/proc/update_scaling_slots(override_player_count)
	update_wretch_slots(override_player_count)
	update_adventurer_slots(override_player_count)
