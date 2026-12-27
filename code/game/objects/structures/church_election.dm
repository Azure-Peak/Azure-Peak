GLOBAL_DATUM_INIT(church_election, /datum/church_election, new)

#define VICAR_ELECTION_DURATION (15 MINUTES)

/datum/church_election
	var/list/candidates = list()
	var/election_ends
	var/list/votes = list()
	var/datum/mind/vicar
	var/mob/living/carbon/human/vicar_body
	var/list/granted_verbs = list()
	var/list/granted_spells = list()
	var/list/election_history = list()
	var/list/current_election
	var/list/candidate_records = list()

/datum/church_election/proc/living_bishop()
	for(var/mob/living/carbon/human/bishop in GLOB.human_list)
		if(bishop.job == "Bishop" && bishop.mind && bishop.stat != DEAD && !QDELETED(bishop))
			return bishop
	return null

/datum/church_election/proc/eligible(mob/user)
	// Only core church roles may stand for Vicar or vote.
	return ishuman(user) && user.mind && user.stat != DEAD && (user.job in list("Templar", "Acolyte", "Martyr"))

/datum/church_election/proc/is_vicar(mob/user)
	return eligible(user) && vicar && user == vicar_body && user.mind == vicar && vicar.current == user && !living_bishop()

/datum/church_election/proc/start(mob/living/carbon/human/user)
	update_state()
	if(!eligible(user) || living_bishop() || vicar || (user.mind in candidates))
		to_chat(user, span_warning("You cannot become Vicar now."))
		return FALSE
	var/starting_election = !length(candidates)
	candidates += user.mind
	if(starting_election)
		current_election = list(
			"started" = max(0, world.time - SSticker.round_start_time),
			"status" = "In progress",
			"candidates" = list(),
		)
		election_history += list(current_election)
		candidate_records = list()
		election_ends = world.time + VICAR_ELECTION_DURATION
		votes = list()
		START_PROCESSING(SSobj, src)
		for(var/mob/living/carbon/human/church_member in GLOB.human_list)
			if(church_member.client && eligible(church_member))
				to_chat(church_member, span_honeyyellow("The bishop is absent. An election for the Vicar has begun. Vote at the church altar within 15 minutes."))
				GLOB.church_devotion.play_church_chime(church_member)
	var/list/candidate_record = list("name" = user.real_name, "votes" = 0, "withdrawn" = FALSE)
	var/list/recorded_candidates = current_election["candidates"]
	recorded_candidates += list(candidate_record)
	candidate_records[user.mind] = candidate_record
	return TRUE

/datum/church_election/proc/cast_vote(mob/user, datum/mind/choice)
	update_state()
	if(!length(candidates) || !eligible(user) || !(choice in candidates))
		to_chat(user, span_warning("You cannot vote in this election."))
		return FALSE
	votes[user.mind] = choice
	update_recorded_votes()
	to_chat(user, span_notice("Your vote has been recorded."))
	return TRUE

/datum/church_election/proc/update_recorded_votes()
	for(var/datum/mind/candidate as anything in candidates)
		var/list/candidate_record = candidate_records[candidate]
		if(!candidate_record)
			continue
		var/candidate_votes = 0
		for(var/datum/mind/voter as anything in votes)
			if(votes[voter] == candidate)
				candidate_votes++
		candidate_record["votes"] = candidate_votes

/datum/church_election/process()
	update_state()
	if(length(candidates) || vicar)
		return
	STOP_PROCESSING(SSobj, src)

/datum/church_election/proc/update_state()
	// A living Bishop cancels an election and supersedes any appointed Vicar.
	if(living_bishop())
		if(length(candidates))
			cancel_election()
		if(vicar)
			remove_vicar()
		return
	for(var/datum/mind/candidate as anything in candidates.Copy())
		if(QDELETED(candidate) || !eligible(candidate.current))
			var/list/candidate_record = candidate_records[candidate]
			if(candidate_record)
				candidate_record["withdrawn"] = TRUE
			candidates -= candidate
			for(var/datum/mind/voter as anything in votes.Copy())
				if(votes[voter] == candidate)
					votes -= voter
	if(election_ends && !length(candidates))
		cancel_election()
	if(vicar && (!eligible(vicar.current) || vicar.current != vicar_body || vicar_body.mind != vicar))
		remove_vicar()
	if(length(candidates) && world.time >= election_ends)
		finish_election()

/datum/church_election/proc/cancel_election()
	if(current_election)
		current_election["status"] = "Cancelled"
		current_election["ended"] = max(0, world.time - SSticker.round_start_time)
		current_election = null
	candidate_records = list()
	candidates = list()
	election_ends = null
	votes = list()
	for(var/mob/living/carbon/human/church_member in GLOB.human_list)
		if(church_member.client && eligible(church_member))
			to_chat(church_member, span_honeyyellow("The Vicar election has been cancelled."))

/datum/church_election/proc/finish_election()
	if(!length(candidates) || world.time < election_ends)
		return

	var/list/leaders = list()
	var/highest_votes = -1
	for(var/datum/mind/candidate as anything in candidates)
		var/candidate_votes = 0
		for(var/datum/mind/voter as anything in votes)
			if(votes[voter] == candidate)
				candidate_votes++

		if(candidate_votes > highest_votes)
			highest_votes = candidate_votes
			leaders = list(candidate)
		else if(candidate_votes == highest_votes)
			leaders += candidate

	var/datum/mind/winner = pick(leaders)
	if(current_election)
		var/list/winner_record = candidate_records[winner]
		current_election["status"] = "Completed"
		current_election["winner"] = winner_record["name"]
		current_election["tie"] = length(leaders) > 1
		current_election["ended"] = max(0, world.time - SSticker.round_start_time)
		current_election = null
	candidate_records = list()
	candidates.Cut()
	election_ends = null
	votes.Cut()
	appoint_vicar(winner)

/datum/church_election/proc/appoint_vicar(datum/mind/winner)
	vicar = winner
	vicar_body = winner.current
	var/static/list/vicar_verbs = list(
		/mob/living/carbon/human/proc/coronate_lord,
		/mob/living/carbon/human/proc/churchannouncement,
		/mob/living/carbon/human/proc/churchexcommunicate,
		/mob/living/carbon/human/proc/churchpriestcurse,
		/mob/living/carbon/human/proc/churcheapostasy,
		/mob/living/carbon/human/proc/completesermon,
	)

	//Sanity check. Makes sure the Vicar doesn't lose any extra verbs that they shouldn't.
	granted_verbs.Cut()
	for(var/verb_path in vicar_verbs)
		if(!(verb_path in vicar_body.verbs))
			granted_verbs += verb_path

	add_verb(vicar_body, granted_verbs)
	GLOB.church_devotion.grant_shepherd_verb(vicar_body)

	granted_spells.Cut()
	for(var/spell_type in list(/obj/effect/proc_holder/spell/self/convertrole/templar/vicar, /obj/effect/proc_holder/spell/self/convertrole/monk/vicar))
		var/obj/effect/proc_holder/spell/spell = new spell_type
		winner.AddSpell(spell)
		if(!QDELETED(spell) && (spell in winner.spell_list))
			granted_spells += spell


	priority_announce(
		"By the grace and providence of the Ten, [vicar_body.real_name] has been appointed as Vicar to oversee the affairs of the Church in the Bishop's absence. May they serve dutifully as a guiding hand to the faithful and uphold the teachings of the Holy See.",
		"The Church Announces",
		'sound/misc/bell.ogg',
	)

/datum/church_election/proc/remove_vicar()
	if(vicar_body && !QDELETED(vicar_body))
		remove_verb(vicar_body, granted_verbs)
		to_chat(vicar_body, span_honeyyellow("Your authority as Vicar has ended."))
	if(vicar && !QDELETED(vicar))
		for(var/obj/effect/proc_holder/spell/spell as anything in granted_spells)
			if(!QDELETED(spell) && (spell in vicar.spell_list))
				vicar.RemoveSpell(spell)
	vicar = null
	vicar_body = null
	granted_verbs = list()
	granted_spells = list()

/proc/has_church_head_authority(mob/user)
	return user && (user.job == "Bishop" || GLOB.church_election.is_vicar(user))

/proc/check_church_verb_authority(mob/user, verb_path)
	if(!(verb_path in user.verbs) || (GLOB.church_election.vicar_body == user && !GLOB.church_election.is_vicar(user)))
		to_chat(user, span_warning("You no longer have authority to do this."))
		return FALSE
	return TRUE

#undef VICAR_ELECTION_DURATION
