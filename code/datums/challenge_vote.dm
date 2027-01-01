/datum/challenge_vote
	var/voter_label
	var/list/votes = list()
	var/list/invited = list()
	var/deadline
	var/vote_timer
	var/finished = FALSE
	var/passed = FALSE

/datum/challenge_vote/New()
	deadline = world.time + CHALLENGE_VOTE_TIME
	vote_timer = addtimer(CALLBACK(src, PROC_REF(finish)), CHALLENGE_VOTE_TIME, TIMER_STOPPABLE)
	for(var/mob/living/player as anything in get_voters())
		invite(player)

/datum/challenge_vote/Destroy()
	deltimer(vote_timer)
	SStgui.close_uis(src)
	for(var/datum/weakref/player_ref as anything in invited)
		var/mob/living/player = player_ref.resolve()
		player?.clear_alert(CHALLENGE_VOTE_ALERT)
	invited.Cut()
	return ..()

/datum/challenge_vote/proc/get_voters()
	return list()

/datum/challenge_vote/proc/can_summon()
	return FALSE

/datum/challenge_vote/proc/hold(mob/living/starter)
	INVOKE_ASYNC(src, TYPE_PROC_REF(/datum, ui_interact), starter)
	UNTIL(finished)
	. = passed
	qdel(src)

/datum/challenge_vote/proc/invite(mob/living/player)
	if(finished)
		return
	var/datum/weakref/player_ref = WEAKREF(player)
	if(player_ref in invited)
		return
	invited += player_ref
	var/atom/movable/screen/alert/challenge_vote/vote_alert = player.throw_alert(CHALLENGE_VOTE_ALERT, /atom/movable/screen/alert/challenge_vote)
	if(!vote_alert)
		return
	vote_alert.vote = src
	SEND_SOUND(player, sound('sound/misc/updatebook.ogg'))
	window_flash(player.client)
	to_chat(player, span_userdanger("A vote has been called to summon a GREATER CHALLENGE (PVP)! <a href='byond://?src=[REF(vote_alert)];vote=1'>\[Vote\]</a>"))

/datum/challenge_vote/proc/count_votes(choice)
	. = 0
	for(var/mob/living/player as anything in get_voters())
		if(votes[player.ckey] == choice)
			.++

/datum/challenge_vote/proc/cast_vote(mob/living/voter, choice)
	if(finished || !(choice in list(CHALLENGE_VOTE_YES, CHALLENGE_VOTE_NO, CHALLENGE_VOTE_ABSTAIN)))
		return FALSE
	var/list/players = get_voters()
	if(!(voter in players))
		return FALSE
	votes[voter.ckey] = choice
	for(var/mob/living/player as anything in players)
		if(!votes[player.ckey])
			SStgui.update_uis(src)
			return TRUE
	finish()
	return TRUE

/datum/challenge_vote/proc/finish()
	if(finished)
		return
	finished = TRUE
	if(!can_summon())
		return
	var/yes = count_votes(CHALLENGE_VOTE_YES)
	var/no = count_votes(CHALLENGE_VOTE_NO)
	passed = yes > no
	var/result = span_danger("The vote for a greater challenge [passed ? "passes" : "fails"]. Yes: [yes]. No: [no]. Abstain: [count_votes(CHALLENGE_VOTE_ABSTAIN)].")
	for(var/mob/living/player as anything in get_voters())
		to_chat(player, result)

/datum/challenge_vote/ui_state(mob/user)
	return GLOB.tgui_always_state

/datum/challenge_vote/ui_interact(mob/user, datum/tgui/ui)
	if(finished)
		return
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "ChallengeVote")
		ui.open()

/datum/challenge_vote/ui_data(mob/user)
	return list(
		"voter_label" = voter_label,
		"yes" = count_votes(CHALLENGE_VOTE_YES),
		"no" = count_votes(CHALLENGE_VOTE_NO),
		"abstain" = count_votes(CHALLENGE_VOTE_ABSTAIN),
		"my_vote" = votes[user.ckey],
		"seconds_left" = max(round((deadline - world.time) / (1 SECONDS)), 0),
	)

/datum/challenge_vote/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	if(action == "vote")
		return cast_vote(ui.user, params["choice"])

/atom/movable/screen/alert/challenge_vote
	name = "Greater Challenge (PVP)"
	desc = "Click to vote."
	icon_state = "call_to_slaughter"
	var/datum/challenge_vote/vote

/atom/movable/screen/alert/challenge_vote/Destroy()
	vote = null
	return ..()

/atom/movable/screen/alert/challenge_vote/Click(location, control, params)
	..()
	var/list/modifiers = params2list(params)
	if(LAZYACCESS(modifiers, SHIFT_CLICKED))
		return
	open_vote(usr)

/atom/movable/screen/alert/challenge_vote/Topic(href, href_list)
	if(href_list["vote"])
		open_vote(usr)

/atom/movable/screen/alert/challenge_vote/proc/open_vote(mob/user)
	if(!user?.client || user != mob_viewer)
		return
	vote?.ui_interact(user)
