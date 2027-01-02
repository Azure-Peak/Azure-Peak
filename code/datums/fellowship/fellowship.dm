/datum/fellowship
	var/name
	var/faction_tag
	var/datum/weakref/leader
	var/list/members = list()
	// pending_invites[/datum/weakref of invitee] = /datum/fellowship_invite
	var/list/pending_invites = list()
	var/list/active_contracts = list()
	var/payout_mode = FELLOWSHIP_PAYOUT_SPLIT
	var/created_time

/datum/fellowship/New(mob/living/founder, chosen_name)
	if(!istype(founder) || !chosen_name)
		CRASH("Fellowship created without founder or name")
	name = sanitize(chosen_name)
	faction_tag = "[FELLOWSHIP_FACTION_PREFIX][ckey(chosen_name)]"
	leader = WEAKREF(founder)
	created_time = world.time
	GLOB.fellowships += src
	add_member(founder)

/datum/fellowship/Destroy()
	for(var/datum/weakref/W in members)
		var/mob/living/M = W.resolve()
		if(M)
			strip_fellowship_from(M)
	members.Cut()
	for(var/datum/weakref/invitee_ref as anything in pending_invites)
		clear_invitee_list(invitee_ref)
	pending_invites.Cut()
	leader = null
	active_contracts.Cut()
	GLOB.fellowships -= src
	return ..()

/datum/fellowship/proc/get_leader()
	var/mob/living/M = leader?.resolve()
	if(QDELETED(M))
		return null
	return M

/datum/fellowship/proc/get_members()
	var/list/resolved = list()
	for(var/datum/weakref/W as anything in members)
		var/mob/living/M = W.resolve()
		if(QDELETED(M))
			members -= W
			continue
		resolved += M
	return resolved

/datum/fellowship/proc/is_leader(mob/living/user)
	return user && get_leader() == user

/datum/fellowship/proc/find_member_ref(mob/living/user)
	if(!user)
		return null
	for(var/datum/weakref/W as anything in members)
		if(W.resolve() == user)
			return W
	return null

/datum/fellowship/proc/has_member(mob/living/user)
	return !!find_member_ref(user)

/datum/fellowship/proc/add_member(mob/living/user)
	if(!istype(user) || QDELETED(user) || HAS_TRAIT(user, TRAIT_CONJURED_SUMMON))
		return FALSE
	if(has_member(user))
		return FALSE
	var/list/living = get_members()
	if(length(living) >= FELLOWSHIP_MAX_MEMBERS)
		return FALSE
	if(user.current_fellowship && user.current_fellowship != src)
		return FALSE
	var/notorious_block = notorious_join_block_reason(src, user)
	if(notorious_block)
		to_chat(user, span_warning(notorious_block))
		return FALSE
	members += WEAKREF(user)
	user.current_fellowship = src
	user.faction |= faction_tag
	for(var/mob/living/minion as anything in user.summoned_minions)
		minion.faction |= faction_tag
	user.request_attack_relay()
	RegisterSignal(user, COMSIG_PARENT_QDELETING, PROC_REF(on_member_qdel), override = TRUE)
	RegisterSignal(user, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(on_member_attacked), override = TRUE)
	remove_pending_invite(WEAKREF(user))
	to_chat(user, span_notice("You have joined the fellowship '[name]'."))
	notify_members("[user.get_unmasked_name()] has joined the fellowship.", exclude = user)
	push_updates()
	return TRUE

/datum/fellowship/proc/remove_member(mob/living/user, reason = FELLOWSHIP_REASON_LEFT)
	if(!user)
		return FALSE
	var/datum/weakref/W = find_member_ref(user)
	if(!W)
		return FALSE
	if(reason == FELLOWSHIP_REASON_LEFT)
		var/datum/merc_contract/contract = get_merc_contract(user)
		if(contract?.fellowship_ref?.resolve() == src)
			to_chat(user, span_warning("You are under contract with [contract.hirer_name] and cannot leave."))
			return FALSE
	members -= W
	strip_fellowship_from(user)
	switch(reason)
		if(FELLOWSHIP_REASON_KICKED)
			to_chat(user, span_warning("You have been removed from the fellowship '[name]'."))
			notify_members("[user.get_unmasked_name()] has been removed from the fellowship.")
		if(FELLOWSHIP_REASON_DESTROYED)
			notify_members("[user.get_unmasked_name()] is no longer among the fellowship.")
		else
			to_chat(user, span_notice("You have left the fellowship '[name]'."))
			notify_members("[user.get_unmasked_name()] has left the fellowship.")
	if(!check_auto_disband())
		push_updates()
	return TRUE

/datum/fellowship/proc/strip_fellowship_from(mob/living/user)
	if(!user)
		return
	UnregisterSignal(user, list(COMSIG_PARENT_QDELETING, COMSIG_ATOM_WAS_ATTACKED))
	user.release_attack_relay()
	user.faction -= faction_tag
	for(var/mob/living/minion as anything in user.summoned_minions)
		minion.faction -= faction_tag
	if(user.current_fellowship == src)
		user.current_fellowship = null

/datum/fellowship/proc/on_member_qdel(mob/living/source)
	SIGNAL_HANDLER
	var/datum/weakref/W = find_member_ref(source)
	if(W)
		members -= W
	if(source.current_fellowship == src)
		source.current_fellowship = null
	source.faction -= faction_tag
	if(!check_auto_disband())
		push_updates()

/datum/fellowship/proc/on_member_attacked(mob/living/member, atom/attacker, damage)
	SIGNAL_HANDLER
	if(!isliving(attacker))
		return
	for(var/mob/living/summoner in get_members())
		if(!length(summoner.summoned_minions))
			continue
		for(var/mob/living/summon in summoner.summoned_minions)
			if(QDELETED(summon) || summon.stat == DEAD || summon == attacker)
				continue
			if(summon.faction_check_mob(attacker))
				continue
			var/datum/component/ai_aggro_system/aggro = summon.GetComponent(/datum/component/ai_aggro_system)
			if(!aggro)
				continue
			aggro.add_threat_to_mob_capped(attacker, 12, 12)

/datum/fellowship/proc/count_summons()
	var/count = 0
	for(var/mob/living/M in get_members())
		for(var/mob/living/S in M.summoned_minions)
			if(!QDELETED(S))
				count++
	return count

/datum/fellowship/proc/check_auto_disband()
	var/list/living = get_members()
	if(!length(living) || !get_leader())
		disband(reason = "auto")
		return TRUE
	return FALSE

/datum/fellowship/proc/disband(reason = "leader")
	if(reason == "leader")
		var/datum/merc_contract/contract = get_fellowship_merc_contract(src)
		if(contract)
			var/mob/living/leader_mob = get_leader()
			if(leader_mob)
				to_chat(leader_mob, span_warning("You cannot disband the fellowship while [contract.merc_name] is under contract."))
			return FALSE
	notify_members("The fellowship '[name]' has been disbanded.")
	var/list/affected = get_members()
	for(var/datum/weakref/invitee_ref as anything in pending_invites)
		var/mob/target = invitee_ref.resolve()
		if(target)
			affected |= target
	qdel(src)
	for(var/mob/M in affected)
		refresh_fellowship_ui_for(M)

/datum/fellowship/proc/notify_members(message, mob/living/exclude)
	for(var/mob/living/M in get_members())
		if(M == exclude)
			continue
		to_chat(M, span_notice("[message]"))

/datum/fellowship/proc/invite(mob/living/inviter, mob/living/target)
	if(!is_leader(inviter))
		to_chat(inviter, span_warning("Only the fellowship leader can invite others."))
		return FALSE
	if(!istype(target) || QDELETED(target) || HAS_TRAIT(target, TRAIT_CONJURED_SUMMON))
		to_chat(inviter, span_warning("That target cannot be invited."))
		return FALSE
	if(target == inviter)
		return FALSE
	var/invitee_seen_as = target.get_visible_name()
	if(has_member(target))
		to_chat(inviter, span_warning("[invitee_seen_as] is already in the fellowship."))
		return FALSE
	if(target.current_fellowship)
		to_chat(inviter, span_warning("[invitee_seen_as] is already in a fellowship."))
		return FALSE
	if(length(get_members()) >= FELLOWSHIP_MAX_MEMBERS)
		to_chat(inviter, span_warning("The fellowship is full."))
		return FALSE
	var/inviter_seen_as = inviter.get_visible_name()
	pending_invites[WEAKREF(target)] = new /datum/fellowship_invite(world.time + FELLOWSHIP_INVITE_EXPIRY, invitee_seen_as, inviter_seen_as)
	target.incoming_fellowship_invites |= WEAKREF(src)
	var/href = "<a href='?src=[REF(src)];accept_invite=1'>\[Accept\]</a>"
	to_chat(target, span_notice("[inviter_seen_as] has invited you to join the fellowship '[name]'. [href]"))
	to_chat(inviter, span_notice("You have invited [invitee_seen_as] to the fellowship."))
	push_updates()
	refresh_fellowship_ui_for(target)
	return TRUE

/datum/fellowship/proc/rescind_invite(mob/living/user, datum/weakref/invitee_ref)
	if(!is_leader(user))
		return FALSE
	var/datum/fellowship_invite/entry = pending_invites[invitee_ref]
	if(!entry)
		return FALSE
	remove_pending_invite(invitee_ref)
	to_chat(user, span_notice("You have rescinded the invitation for [entry.invitee_seen_as]."))
	push_updates()
	return TRUE

/datum/fellowship/proc/remove_pending_invite(datum/weakref/invitee_ref)
	if(!invitee_ref || !(invitee_ref in pending_invites))
		return
	pending_invites -= invitee_ref
	clear_invitee_list(invitee_ref)

/datum/fellowship/proc/clear_invitee_list(datum/weakref/invitee_ref)
	var/mob/living/target = invitee_ref.resolve()
	if(target)
		target.incoming_fellowship_invites -= weak_reference
		refresh_fellowship_ui_for(target)

/datum/fellowship/proc/prune_invites()
	var/changed = FALSE
	for(var/datum/weakref/invitee_ref as anything in pending_invites)
		var/datum/fellowship_invite/entry = pending_invites[invitee_ref]
		if(entry.expires_at < world.time)
			remove_pending_invite(invitee_ref)
			changed = TRUE
	if(changed)
		push_updates()
	return changed

/datum/fellowship/proc/accept_invite(mob/living/user)
	if(!istype(user))
		return FALSE
	prune_invites()
	if(!(WEAKREF(user) in pending_invites))
		to_chat(user, span_warning("That invitation has expired or was rescinded."))
		return FALSE
	if(!add_member(user))
		return FALSE
	introduce_member(user)
	return TRUE

// So that you don't have to shift click before you can scry / message / mindlink each other
/datum/fellowship/proc/introduce_member(mob/living/user)
	if(!user.mind)
		return
	for(var/mob/living/M as anything in get_members())
		if(M == user || !M.mind)
			continue
		user.mind.i_know_person(M)
		M.mind.i_know_person(user)

/datum/fellowship/proc/kick(mob/living/kicker, mob/living/target)
	if(!is_leader(kicker))
		return FALSE
	if(target == kicker)
		return FALSE
	if(!has_member(target))
		return FALSE
	var/datum/merc_contract/contract = get_merc_contract(target)
	if(contract?.fellowship_ref?.resolve() == src)
		to_chat(kicker, span_warning("[target.real_name] is under contract and cannot be removed."))
		return FALSE
	return remove_member(target, reason = FELLOWSHIP_REASON_KICKED)

/datum/fellowship/proc/push_updates()
	for(var/datum/weakref/W as anything in members)
		var/mob/M = W.resolve()
		if(M)
			refresh_fellowship_ui_for(M)
	for(var/datum/weakref/invitee_ref as anything in pending_invites)
		var/mob/target = invitee_ref.resolve()
		if(target)
			refresh_fellowship_ui_for(target)

/datum/fellowship/Topic(href, href_list)
	if(href_list["accept_invite"])
		var/mob/living/user = usr
		if(!istype(user))
			return
		accept_invite(user)
		return
	return ..()

/datum/fellowship_invite
	var/expires_at
	var/invitee_seen_as
	var/inviter_seen_as

/datum/fellowship_invite/New(expires_at, invitee_seen_as, inviter_seen_as)
	src.expires_at = expires_at
	src.invitee_seen_as = invitee_seen_as
	src.inviter_seen_as = inviter_seen_as
