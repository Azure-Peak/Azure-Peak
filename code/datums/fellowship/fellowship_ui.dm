/datum/fellowship_ui
	var/mob/living/holder

/datum/fellowship_ui/New(mob/living/user)
	if(!istype(user))
		CRASH("Fellowship UI created without a user")
	holder = user

/datum/fellowship_ui/Destroy(force)
	if(holder && GLOB.fellowship_uis_by_mob[holder] == src)
		GLOB.fellowship_uis_by_mob -= holder
	holder = null
	return ..()

/datum/fellowship_ui/ui_state(mob/user)
	return GLOB.always_state

/datum/fellowship_ui/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "FellowshipPanel")
		GLOB.fellowship_uis_by_mob[user] = src
		ui.open()

/datum/fellowship_ui/ui_close()
	QDEL_NULL(src)

/datum/fellowship_ui/proc/refresh()
	var/datum/tgui/ui = SStgui.get_open_ui(holder, src)
	if(ui)
		ui.send_full_update()

/datum/fellowship_ui/ui_data(mob/user)
	var/datum/fellowship/F = holder.current_fellowship
	return list(
		"server_time" = world.time,
		"payout_mode" = F?.payout_mode,
		"payout_locked" = !!(F && get_fellowship_merc_contract(F)),
		"debug_local" = !!holder.client?.is_localhost(),
	)

/datum/fellowship_ui/ui_static_data(mob/user)
	var/list/data = list()
	data["user_name"] = holder.real_name
	data["max_members"] = FELLOWSHIP_MAX_MEMBERS
	data["invite_expiry_ds"] = FELLOWSHIP_INVITE_EXPIRY
	data["arrival_scan_range"] = QUEST_ARRIVAL_SCAN_RANGE
	var/datum/fellowship/F = holder.current_fellowship
	if(!F)
		data["in_fellowship"] = FALSE
		data["pending_invites"] = get_pending_invites_for(holder)
		return data
	F.prune_invites()
	var/list/living = F.get_members()
	var/mob/living/lead = F.get_leader()
	data["in_fellowship"] = TRUE
	data["fellowship_name"] = F.name
	data["is_leader"] = (lead == holder)
	data["leader_name"] = lead ? lead.real_name : null
	data["leader_present"] = !!lead
	var/list/member_data = list()
	for(var/mob/living/M in living)
		member_data += list(list(
			"name" = M.real_name,
			"is_leader" = (M == lead),
			"is_self" = (M == holder),
		))
	data["members"] = member_data
	data["total_summons"] = F.count_summons()
	var/list/invite_data = list()
	for(var/datum/weakref/invitee_ref as anything in F.pending_invites)
		var/datum/fellowship_invite/entry = F.pending_invites[invitee_ref]
		invite_data += list(list(
			"name" = entry.invitee_seen_as,
			"expires_at" = entry.expires_at,
			"ref" = REF(invitee_ref),
		))
	data["outgoing_invites"] = invite_data
	return data

/datum/fellowship_ui/proc/get_pending_invites_for(mob/living/user)
	var/list/invites = list()
	var/datum/weakref/user_ref = WEAKREF(user)
	for(var/datum/weakref/W as anything in user.incoming_fellowship_invites)
		var/datum/fellowship/F = W.resolve()
		if(QDELETED(F) || !(user_ref in F.pending_invites))
			user.incoming_fellowship_invites -= W
			continue
		var/datum/fellowship_invite/entry = F.pending_invites[user_ref]
		if(entry.expires_at < world.time)
			F.remove_pending_invite(user_ref)
			continue
		invites += list(list(
			"fellowship_name" = F.name,
			"leader_name" = entry.inviter_seen_as,
			"member_count" = length(F.get_members()),
			"max_members" = FELLOWSHIP_MAX_MEMBERS,
			"expires_at" = entry.expires_at,
			"ref" = REF(F),
		))
	return invites

/datum/fellowship_ui/ui_act(action, list/params)
	. = ..()
	if(.)
		return
	switch(action)
		if("create")
			return handle_create(params)
		if("leave")
			return handle_leave()
		if("disband")
			return handle_disband()
		if("invite")
			return handle_invite()
		if("kick")
			return handle_kick(params)
		if("rescind")
			return handle_rescind(params)
		if("accept_invite")
			return handle_accept(params)
		if("payout_mode")
			return handle_payout_mode()
		if("debug_invite")
			return handle_debug_invite()

/datum/fellowship_ui/proc/handle_create(list/params)
	if(holder.current_fellowship)
		return TRUE
	var/raw = params["name"]
	if(!raw)
		raw = tgui_input_text(holder, "Name your fellowship:", "Fellowship", max_length = FELLOWSHIP_NAME_MAX_LEN)
	if(!raw)
		return TRUE
	var/candidate = trim(raw)
	if(length(candidate) < FELLOWSHIP_NAME_MIN_LEN)
		to_chat(holder, span_warning("That name is too short."))
		return TRUE
	if(length(candidate) > FELLOWSHIP_NAME_MAX_LEN)
		to_chat(holder, span_warning("That name is too long."))
		return TRUE
	if(!fellowship_name_available(candidate))
		to_chat(holder, span_warning("That fellowship name is already taken or invalid."))
		return TRUE
	new /datum/fellowship(holder, candidate)
	to_chat(holder, span_notice("You have founded the fellowship '[candidate]'."))
	return TRUE

/datum/fellowship_ui/proc/handle_debug_invite()
	var/datum/fellowship/F = holder.current_fellowship
	if(!F || !F.is_leader(holder) || !holder.client?.is_localhost())
		return TRUE
	var/list/candidates = list()
	for(var/mob/living/carbon/human/H in GLOB.human_list)
		if(H == holder || H.stat == DEAD || H.current_fellowship)
			continue
		candidates["[H.real_name] ([H.ckey || "npc"])"] = H
	if(!length(candidates))
		to_chat(holder, span_warning("No one is available to force in."))
		return TRUE
	var/choice = tgui_input_list(holder, "Force whom into the fellowship?", "Fellowship (debug)", candidates)
	var/mob/living/target = candidates[choice]
	if(!target)
		return TRUE
	F.add_member(target)
	return TRUE

/datum/fellowship_ui/proc/handle_payout_mode()
	var/datum/fellowship/F = holder.current_fellowship
	if(!F || !F.is_leader(holder))
		return TRUE
	if(get_fellowship_merc_contract(F))
		to_chat(holder, span_warning("Rewards must be split while a sellsword is under contract."))
		return TRUE
	F.payout_mode = (F.payout_mode == FELLOWSHIP_PAYOUT_SPLIT) ? FELLOWSHIP_PAYOUT_LEADER : FELLOWSHIP_PAYOUT_SPLIT
	if(F.payout_mode == FELLOWSHIP_PAYOUT_SPLIT)
		F.notify_members("Contract rewards will now be split evenly among fellowship members.")
	else
		F.notify_members("Contract rewards will now go to whoever turns the contract in.")
	for(var/mob/living/M in F.get_members())
		if(M != holder)
			refresh_fellowship_ui_for(M)
	return TRUE

/datum/fellowship_ui/proc/handle_leave()
	var/datum/fellowship/F = holder.current_fellowship
	if(!F)
		return TRUE
	if(F.is_leader(holder))
		F.disband()
		return TRUE
	F.remove_member(holder, reason = FELLOWSHIP_REASON_LEFT)
	return TRUE

/datum/fellowship_ui/proc/handle_disband()
	var/datum/fellowship/F = holder.current_fellowship
	if(!F)
		return TRUE
	if(!F.is_leader(holder))
		return TRUE
	F.disband()
	return TRUE

/datum/fellowship_ui/proc/handle_invite()
	var/datum/fellowship/F = holder.current_fellowship
	if(!F || !F.is_leader(holder))
		return TRUE
	var/list/living = F.get_members()
	if(length(living) >= FELLOWSHIP_MAX_MEMBERS)
		to_chat(holder, span_warning("The fellowship is full."))
		return TRUE
	var/list/candidates = list()
	for(var/mob/living/carbon/human/H in view(7, holder))
		if(H == holder)
			continue
		if(H.current_fellowship || HAS_TRAIT(H, TRAIT_CONJURED_SUMMON))
			continue
		if(F.has_member(H))
			continue
		if(H.rogue_sneaking || (H.name == "Unknown"))
			continue
		var/display = H.get_visible_name()
		var/label = display
		var/suffix = 2
		while(label in candidates)
			label = "[display] ([suffix])"
			suffix++
		candidates[label] = H
	if(!length(candidates))
		to_chat(holder, span_warning("There is no one nearby you can invite."))
		return TRUE
	var/choice = tgui_input_list(holder, "Invite whom to the fellowship?", "Fellowship", candidates)
	if(!choice)
		return TRUE
	var/mob/living/target = candidates[choice]
	if(!target)
		return TRUE
	F.invite(holder, target)
	return TRUE

/datum/fellowship_ui/proc/handle_kick(list/params)
	var/datum/fellowship/F = holder.current_fellowship
	if(!F || !F.is_leader(holder))
		return TRUE
	var/target_name = params["name"]
	if(!target_name)
		return TRUE
	for(var/mob/living/M in F.get_members())
		if(M.real_name == target_name)
			F.kick(holder, M)
			return TRUE
	return TRUE

/datum/fellowship_ui/proc/handle_rescind(list/params)
	var/datum/fellowship/F = holder.current_fellowship
	if(!F || !F.is_leader(holder))
		return TRUE
	var/ref = params["ref"]
	if(!ref)
		return TRUE
	var/datum/weakref/invitee_ref = locate(ref) in F.pending_invites
	if(!invitee_ref)
		return TRUE
	F.rescind_invite(holder, invitee_ref)
	return TRUE

/datum/fellowship_ui/proc/handle_accept(list/params)
	if(holder.current_fellowship)
		return TRUE
	var/ref = params["ref"]
	if(!ref)
		return TRUE
	var/datum/fellowship/F = locate(ref) in GLOB.fellowships
	if(!F)
		return TRUE
	F.accept_invite(holder)
	return TRUE
