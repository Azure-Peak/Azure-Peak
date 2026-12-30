/datum/component/notorious_combatant
	var/datum/quest/kill/notorious_bounty/quest
	var/combatant_name
	var/lieutenant = FALSE
	var/paid = FALSE
	var/engaged_ticks = 0
	var/hunter_mark_key
	var/hunter_marks_seeded = FALSE
	var/list/marked_hunters = list()
	var/death_tallied = FALSE
	var/taken_over = FALSE

/datum/component/notorious_combatant/Initialize(datum/quest/kill/notorious_bounty/_quest, _combatant_name, _lieutenant = FALSE)
	if(!isliving(parent))
		return COMPONENT_INCOMPATIBLE
	quest = _quest
	combatant_name = _combatant_name
	lieutenant = _lieutenant
	if(!lieutenant && quest.blood_marques_npc)
		parent.AddComponent(/datum/component/heretic_blood, quest.blood_marques_npc, quest.quest_giver_name)
	hunter_mark_key = "notorious_hunter_[REF(src)]"
	addtimer(CALLBACK(src, PROC_REF(bind_supplies)), CONTRACT_GEAR_MARK_DELAY)

/datum/component/notorious_combatant/proc/bind_supplies()
	var/static/list/supply_types = typecacheof(list(
		/obj/item/reagent_containers,
		/obj/item/natural/whetstone,
		/obj/item/repair_kit,
		/obj/item/needle,
	))
	var/mob/living/outlaw = parent
	for(var/obj/item/supply in outlaw.GetAllContents(/obj/item))
		if(is_type_in_typecache(supply, supply_types))
			supply.AddComponent(/datum/component/notorious_supply, outlaw)

/datum/component/notorious_combatant/proc/bind_taken_over_gear()
	var/mob/living/outlaw = parent
	if(QDELETED(outlaw))
		return
	var/datum/component/contract_spawn/contract = outlaw.GetComponent(/datum/component/contract_spawn)
	contract?.mark_gear()
	if(ishuman(outlaw))
		stow_needle(outlaw)
	bind_supplies()

/datum/component/notorious_combatant/proc/stow_needle(mob/living/carbon/human/outlaw)
	if(length(outlaw.GetAllContents(/obj/item/needle)))
		return
	var/obj/item/needle/needle = new(outlaw.drop_location())
	for(var/slot in list(SLOT_BACK_L, SLOT_BACK_R, SLOT_BELT, SLOT_CLOAK))
		var/obj/item/container = outlaw.get_item_by_slot(slot)
		if(container && SEND_SIGNAL(container, COMSIG_TRY_STORAGE_INSERT, needle, null, TRUE, TRUE))
			return
	if(!outlaw.equip_to_slot_if_possible(needle, SLOT_MOUTH, disable_warning = TRUE, bypass_equip_delay_self = TRUE))
		qdel(needle)

/datum/component/notorious_combatant/Destroy()
	stand_down()
	quest = null
	return ..()

/datum/component/notorious_combatant/RegisterWithParent()
	RegisterSignal(parent, COMSIG_LIVING_DEATH, PROC_REF(on_death))

/datum/component/notorious_combatant/UnregisterFromParent()
	UnregisterSignal(parent, COMSIG_LIVING_DEATH)

/datum/component/notorious_combatant/proc/take_control(mob/dead/chosen)
	var/mob/living/carbon/human/outlaw = parent
	if(istype(chosen, /mob/dead/new_player))
		var/mob/dead/new_player/N = chosen
		N.close_spawn_windows()
	free_from_grabs_and_stuns()
	outlaw.set_cmode(FALSE)
	outlaw.key = chosen.key
	taken_over = TRUE
	addtimer(CALLBACK(src, PROC_REF(bind_taken_over_gear)), CONTRACT_GEAR_MARK_DELAY)
	record_notorious_play(outlaw.ckey)
	outlaw.stop_sound_channel(CHANNEL_LOBBYMUSIC)
	if(outlaw.client && outlaw.ai_controller)
		QDEL_NULL(outlaw.ai_controller)
	if(quest.faction?.cmode_music)
		outlaw.cmode_music = quest.faction.cmode_music
	outlaw.set_cmode(!quest.parley_active)
	if(lieutenant)
		combatant_name = outlaw.real_name
	else if(quest.blood_marques_played)
		outlaw.AddComponent(/datum/component/heretic_blood, quest.blood_marques_played, quest.quest_giver_name)
	if(isturf(outlaw.loc))
		arrival_repulse()
	// Prevent the mob from getting instaambushed
	outlaw.ambushable = FALSE
	REMOVE_TRAIT(outlaw, TRAIT_NPC_EXAMINE, list(TRAIT_GENERIC, INNATE_TRAIT))
	REMOVE_TRAIT(outlaw, TRAIT_LEECHIMMUNE, null)
	var/datum/advclass/worn_class = outlaw.get_advclass_datum()
	if(!worn_class || worn_class.tempo_capable)
		ADD_TRAIT(outlaw, TRAIT_TEMPO, TRAIT_GENERIC)
	outlaw.adjust_skillrank(/datum/skill/misc/tracking, 6, TRUE) //You should be able to hunt your hunters back!
	outlaw.adjust_skillrank(/datum/skill/misc/climbing, 4, TRUE)
	outlaw.adjust_skillrank(/datum/skill/misc/swimming, 4, TRUE)
	outlaw.adjust_skillrank(/datum/skill/misc/reading, 1, TRUE)
	// Signals to hunters that a player has taken the reins.
	outlaw.add_filter("notorious_bounty_outline", 1, list("type" = "drop_shadow", "color" = "#ffee00", "size" = 0.1))
	outlaw.update_sight()
	refresh_marks()
	if(lieutenant)
		to_chat(outlaw, span_danger("You are [combatant_name], lieutenant to [quest.boss_name]. Someone signed a contract for their head and the bounty hunters are on their way."))
	else
		to_chat(outlaw, span_danger("You are [combatant_name]. Someone signed a contract for your head and the bounty hunters are on their way."))
	to_chat(outlaw, span_danger("You can leave this ground for [NOTORIOUS_BOUNTY_FLEE_TIME / (1 SECONDS)] seconds in total before you count as having fled. [NOTORIOUS_BOUNTY_FLEE_REFILL_LINE] Fight them [DisplayTimeText(timeleft(quest.hunt_timer_id), 1)] to earn [NOTORIOUS_BOUNTY_TRIUMPH] TRIUMPH. Success or failure does not matter, only that you have fought in glorious combat."))
	to_chat(outlaw, span_boldnotice("You may kill them. Do not remove them from the round. Follow escalation rules. You may join any fight your allies have already started."))
	if(quest.parley_active)
		var/datum/action/cooldown/spell/escalate/escalate = new(outlaw)
		escalate.Grant(outlaw)
		to_chat(outlaw, span_boldnotice("Your allies will not attack the bounty hunters until either side strikes, you use ESCALATE, or [DisplayTimeText(NOTORIOUS_BOUNTY_PARLEY_TIME)] pass after you meet. Talking will not end the contract. Fight to the death!"))
	to_chat(outlaw, span_boldnotice("The bounty hunters are marked. [quest.describe_hunting_party()]"))
	var/list/allies = list()
	for(var/datum/component/notorious_combatant/other as anything in quest.get_combatants())
		if(other != src && other.combatant_name)
			allies += other.combatant_name
	if(length(allies))
		to_chat(outlaw, span_boldnotice("[english_list(allies)] fight[length(allies) == 1 ? "s" : ""] beside you."))
	to_chat(outlaw, span_notice("Nearly all Notorious or Infamous Contract target starts with a whetstone, a needle, a single alchemical vial and a waterskin. Somewhere on them. Make use of them."))
	if(length(quest.rolled_crimes))
		var/list/accusations = list()
		for(var/crime in quest.rolled_crimes)
			accusations += "- [capitalize(crime)]"
		to_chat(outlaw, "[span_boldnotice("You stand accused of:")]<br>[span_notice(jointext(accusations, "<br>"))]")

/datum/component/notorious_combatant/proc/free_from_grabs_and_stuns()
	var/mob/living/outlaw = parent
	outlaw.pulledby?.stop_pulling()
	outlaw.SetStun(0)
	outlaw.SetKnockdown(0)
	outlaw.SetParalyzed(0)
	outlaw.SetImmobilized(0)

/datum/component/notorious_combatant/proc/arrival_repulse()
	var/mob/living/outlaw = parent
	var/turf/center = get_turf(outlaw)
	if(!center)
		return
	free_from_grabs_and_stuns()
	playsound(center, 'sound/magic/repulse.ogg', 80, TRUE)
	for(var/mob/living/M in range(NOTORIOUS_BOUNTY_ARRIVAL_REPULSE_RANGE, center))
		if(M == outlaw || M.stat == DEAD || M.anchored || M.buckled || HAS_TRAIT(M, TRAIT_CONTRACT_SPAWNED))
			continue
		var/push_dir = get_dir(center, M) || pick(GLOB.alldirs)
		new /obj/effect/temp_visual/gravpush(get_turf(M), push_dir)
		M.safe_throw_at(get_edge_target_turf(center, push_dir), NOTORIOUS_BOUNTY_ARRIVAL_REPULSE_THROW, 1, outlaw, force = MOVE_FORCE_EXTREMELY_STRONG)

/datum/component/notorious_combatant/proc/hunt_tick()
	var/mob/living/outlaw = parent
	if(!outlaw.client)
		return
	if(outlaw.stat == DEAD)
		release_dead()
	refresh_marks()
	if(outlaw.stat == DEAD || !outlaw.client)
		return
	quest.whisper_hunter_location(outlaw)
	if(outlaw.client.inactivity >= NOTORIOUS_BOUNTY_HUNT_TICK)
		return
	if(!quest.parley_active && quest.hunter_in_range(outlaw))
		engaged_ticks++

/datum/action/cooldown/spell/escalate
	name = "ESCALATE"
	desc = "No more stallin! ATTACK THEM!!!"
	button_icon_state = "bcry"
	click_to_activate = FALSE
	charge_required = FALSE
	check_flags = AB_CHECK_CONSCIOUS
	primary_resource_type = SPELL_COST_NONE
	spell_requirements = SPELL_CASTABLE_WHILE_MOUNTED
	spell_flags = SPELL_IGNORE_SPELLBLOCK
	associated_skill = null
	associated_stat = null
	sound = null
	has_visual_effects = FALSE
	hide_charge_effect = TRUE

/datum/action/cooldown/spell/escalate/create_button()
	var/atom/movable/screen/movable/action_button/button = ..()
	var/atom/movable/screen/arc_maptext_holder/label = new(button)
	label.maptext = MAPTEXT("ESCALATE")
	label.maptext_x = 0
	label.color = GLOW_COLOR_FIRE
	button.vis_contents += label
	return button

/datum/action/cooldown/spell/escalate/cast(atom/cast_on)
	. = ..()
	var/datum/component/notorious_combatant/combatant = owner.GetComponent(/datum/component/notorious_combatant)
	if(!combatant?.quest?.parley_active)
		return FALSE
	combatant.quest.end_parley(owner)
	return TRUE

/datum/component/notorious_combatant/proc/on_death(datum/source, gibbed)
	SIGNAL_HANDLER
	if(!death_tallied)
		death_tallied = TRUE
		if(lieutenant)
			record_round_statistic(taken_over ? STATS_KILLED_NOTORIOUS_LIEUTENANT_PC : STATS_KILLED_NOTORIOUS_LIEUTENANT_NPC)
		else
			record_round_statistic(taken_over ? STATS_KILLED_NOTORIOUS_OUTLAW_PC : STATS_KILLED_NOTORIOUS_OUTLAW_NPC)
	var/mob/living/outlaw = parent
	if(QDELETED(outlaw) || !outlaw.client)
		return
	if(gibbed)
		INVOKE_ASYNC(src, PROC_REF(release_dead))
		return
	to_chat(outlaw, span_userdanger("Your lyfe and notoriety end here. Your spirit drifts away..."))
	INVOKE_ASYNC(src, PROC_REF(pay_out))
	addtimer(CALLBACK(src, PROC_REF(release_dead)), NOTORIOUS_BOUNTY_DEATH_RELEASE)

/datum/component/notorious_combatant/proc/release()
	var/mob/living/outlaw = parent
	if(outlaw.stat == DEAD || !outlaw.client)
		return
	if(!pay_out())
		if(!quest.hunt_engaged)
			to_chat(outlaw, span_warning("The bounty hunters never came for you."))
		to_chat(outlaw, span_warning("The bounty has lapsed. You escape to safety."))
	stand_down()
	outlaw.ghostize(FALSE)
	ADD_TRAIT(outlaw, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)

/datum/component/notorious_combatant/proc/release_dead()
	var/mob/living/outlaw = parent
	if(QDELETED(outlaw) || !outlaw.client || outlaw.stat != DEAD)
		return
	pay_out()
	UnregisterSignal(outlaw, COMSIG_LIVING_DEATH)
	stand_down()
	to_chat(outlaw, span_warning("Your spirit slips free. Watch the last of the battle, or move to Necra's embrace and dream of a new lyfe."))
	if(!paid)
		var/turf/outlaw_turf = get_turf(outlaw)
		message_admins("[key_name_admin(outlaw)] died in notorious bounty '[combatant_name]' at [ADMIN_COORDJMP(outlaw_turf)] ([quest.region]) without earning TRIUMPH and was released.")
	outlaw.ghostize(FALSE)
	ADD_TRAIT(outlaw, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)

/datum/component/notorious_combatant/proc/flee()
	var/mob/living/outlaw = parent
	paid = TRUE
	to_chat(outlaw, span_userdanger("You have fled the fight. You earn no TRIUMPH."))
	stand_down()
	outlaw.ghostize(FALSE)
	qdel(outlaw)

//TODO(flavor): Boss outlasted the hunt and is paid. Should land as a win.
/datum/component/notorious_combatant/proc/pay_out()
	var/mob/living/outlaw = parent
	if(paid || engaged_ticks < NOTORIOUS_BOUNTY_ENGAGED_TICKS)
		return FALSE
	if(QDELETED(outlaw) || !outlaw.client)
		return FALSE
	paid = TRUE
	var/turf/outlaw_turf = get_turf(outlaw)
	var/fell = outlaw.stat == DEAD
	var/outcome
	if(fell)
		outcome = "fought and died in"
		to_chat(outlaw, span_danger("<b>You fought them and fell in glorious battle. You earn [NOTORIOUS_BOUNTY_TRIUMPH] TRIUMPH.</b>"))
	else if(quest.complete)
		outcome = "slipped away after losing"
		to_chat(outlaw, span_danger("<b>The [quest.quarry_noun]s are dead, but you slip away and earn [NOTORIOUS_BOUNTY_TRIUMPH] TRIUMPH.</b>"))
	else if(quest.party_wiped)
		outcome = "wiped the hunting party in"
		to_chat(outlaw, span_danger("<b>You are victorious, the bounty hunters are dead or maimed. You escape to safety and earn [NOTORIOUS_BOUNTY_TRIUMPH] TRIUMPH.</b>"))
	else if(quest.party_fled)
		outcome = "saw the hunting party flee in"
		to_chat(outlaw, span_danger("<b>The bounty hunters have fled. You escape to safety and earn [NOTORIOUS_BOUNTY_TRIUMPH] TRIUMPH.</b>"))
	else
		outcome = "outlasted"
		to_chat(outlaw, span_danger("<b>The bounty hunters fail to end you in time. You escape to safety and earn [NOTORIOUS_BOUNTY_TRIUMPH] TRIUMPH.</b>"))
	outlaw.adjust_triumphs(NOTORIOUS_BOUNTY_TRIUMPH, TRUE, fell ? "notorious bounty: fought and died" : "notorious bounty: survived the bounty hunters")
	message_admins("[key_name_admin(outlaw)] [outcome] notorious bounty '[combatant_name]' at [ADMIN_COORDJMP(outlaw_turf)] ([quest.region]).")
	return TRUE

/datum/component/notorious_combatant/proc/refresh_marks()
	var/mob/living/outlaw = parent
	if(!outlaw.client || quest.complete || quest.failed)
		clear_marks()
		return
	var/list/party = quest.get_hunting_party()
	var/list/kept = list()
	for(var/datum/weakref/W as anything in marked_hunters)
		var/mob/living/M = W.resolve()
		if(QDELETED(M))
			continue
		if(M in party)
			kept += W
			continue
		M.remove_alt_appearance(hunter_mark_key)
	marked_hunters = kept
	for(var/mob/living/M as anything in party)
		if(LAZYACCESS(M.alternate_appearances, hunter_mark_key))
			continue
		var/image/mark = image('icons/mob/hud.dmi', M, "fugitive_hunter")
		mark.appearance_flags = RESET_COLOR|RESET_TRANSFORM
		M.add_alt_appearance(/datum/atom_hud/alternate_appearance/basic/onePerson, hunter_mark_key, mark, outlaw)
		marked_hunters += WEAKREF(M)
		if(hunter_marks_seeded)
			to_chat(outlaw, span_boldnotice("[M.real_name] has joined the bounty hunters."))
	hunter_marks_seeded = TRUE

/datum/component/notorious_combatant/proc/clear_marks()
	for(var/datum/weakref/W as anything in marked_hunters)
		var/mob/living/M = W.resolve()
		if(!QDELETED(M))
			M.remove_alt_appearance(hunter_mark_key)
	marked_hunters.Cut()

/datum/component/notorious_combatant/proc/stand_down()
	clear_marks()
	var/mob/living/outlaw = parent
	outlaw?.remove_filter("notorious_bounty_outline")
