/datum/job
	//The name of the job , used for preferences, bans and more. Make sure you know what you're doing before changing this.
	var/title = "NOPE"
	// Display title - If empty, uses the proper title instead
	var/display_title
	// Display only title for feminine character
	var/f_title

	//Job access. The use of minimal_access or access is determined by a config setting: config.jobs_have_minimal_access
	var/list/minimal_access = list()		//Useful for servers which prefer to only have access given to the places a job absolutely needs (Larger server population)
	var/list/access = list()				//Useful for servers which either have fewer players, so each person needs to fill more than one role, or servers which like to give more access, so players can't hide forever in their super secure departments (I'm looking at you, chemistry!)

	//Determines who can demote this position
	var/department_head = list()

	//Tells the given channels that the given mob is the new department head. See communications.dm for valid channels.
	var/list/head_announce = null

	//Bitflags for the job
	var/flag = NONE //Deprecated
	var/department_flag = NONE // affects tgui class selection sorting!
	var/auto_deadmin_role_flags = NONE

	//Players will be allowed to spawn in as jobs that are set to "Station"
	var/faction = "None"

	//How many players can be this job
	var/total_positions = 0

	//How many players can spawn in as this job
	var/spawn_positions = 0

	//How many players have this job
	var/current_positions = 0

	/// Admin-manual slot override set via Manage Job Slots for storyteller-capped roles.
	var/admin_slot_override = FALSE

	//Whether this job clears a slot when you get a rename prompt.
	var/antag_job = FALSE
	var/storyteller_antag_flags = STORYTELLER_ANTAG_NONE
	var/storyteller_midround_antag_flags = STORYTELLER_ANTAG_NONE

	//Supervisors, who this person answers to directly
	var/supervisors = ""

	//Sellection screen color
	var/selection_color = "#dbdce3"
	var/class_categories = FALSE


	//If this is set to 1, a text is printed to the player when jobs are assigned, telling him that he should let admins know that he has to disconnect.
	var/req_admin_notify

	//If you have the use_age_restriction_for_jobs config option enabled and the database set up, this option will add a requirement for players to be at least minimal_player_age days old. (meaning they first signed in at least that many days before.)
	var/minimal_player_age = 0

	var/outfit = null
	var/visuals_only_outfit = null //Handles outfits specifically for cases where you may need to prevent sensitive items from spawning. (e.g Crowns)
	var/outfit_female = null

	var/exp_requirements = 0

	var/exp_type = ""
	var/exp_type_department = ""

	//The amount of good boy points playing this role will earn you towards a higher chance to roll antagonist next round
	//can be overridden by antag_rep.txt config
	var/antag_rep = 10

	// WARNING: Only affects jobs within the same department_flag!
	var/display_order = JOB_DISPLAY_ORDER_DEFAULT

	//allowed sex/race for picking
	var/list/allowed_sexes = list(MALE, FEMALE)
	var/list/forbidden_races
	var/list/allowed_patrons
	var/list/allowed_ages = ALL_AGES_LIST

	/// Innate skill levels unlocked at roundstart. Format is list(/datum/skill/foo = SKILL_EXP_NOVICE) with exp as an integer or as per code/_DEFINES/skills.dm
	var/list/skills

	var/list/spells

	var/job_greet_text = TRUE
	var/tutorial = null

	var/whitelist_req = FALSE

	var/bypass_jobban = FALSE

	var/list/peopleiknow = list()
	var/list/peopleknowme = list()

	var/plevel_req = 0
	var/min_pq = 0
	var/max_pq = 0
	var/round_contrib_points = 0 //Each 10 contributor points counts as 1 PQ, up to 10 PQ.

	var/show_in_credits = TRUE
	var/announce_latejoin = TRUE
	var/give_bank_account = FALSE
	var/noble_income = FALSE //Passive income every day from noble estate
	var/noble_rank = NOBLE_RANK_NONE
	var/estate_pay_rank = NOBLE_RANK_NONE
	var/political_faction

	var/can_random = TRUE

	//is the job required for game progression
	var/required = FALSE

	/// Some jobs have unique combat mode music, because why not?
	var/cmode_music

	/// This job is a "wanderer" on examine
	var/wanderer_examine = FALSE

	/// This job uses adventurer classes on examine
	var/advjob_examine = FALSE

	/// This job always shows on latechoices
	var/always_show_on_latechoices = FALSE

	/// Cooldown for joining as this job again, if it was your last job
	var/same_job_respawn_delay = FALSE

	/// This job re-opens slots if someone dies as it
	var/job_reopens_slots_on_death = FALSE

	/// This job is immune to species-based swapped gender locks
	var/immune_to_genderswap = FALSE

	/// Jobs that are obfuscated on actor screen
	var/obfuscated_job = FALSE

	///Jobs that are hidden from actor screen
	var/hidden_job = FALSE

	///Jobs that change their advclass examine as the user levels up.
	var/adaptive_name = FALSE


/*
	How this works, its CTAG_DEFINE = amount_to_attempt_to_role
	EX: advclass_cat_rolls = list(CTAG_PILGRIM = 5, CTAG_ADVENTURER = 5)
	You will still need to contact the subsystem though
*/
	var/list/advclass_cat_rolls

/*
	How this works, they get one extra roll on every category per PQ amount
*/
	var/PQ_boost_divider = 0

	var/list/virtue_restrictions
	var/list/quirk_restrictions
	var/list/vice_restrictions

	///The job's stats
	var/list/job_stats

	///The job's traits, best used SEPARATELY from subclass traits for your own sanity.
	var/list/job_traits

	var/datum/species/preview_species

	///The job's subclasses, if any. Overrides job_stats if present.
	var/list/job_subclasses

	///The job's stat UPPER ceilings, clamped after statpacks and job stats are applied.
	var/list/stat_ceilings

	///Whether this class can be clicked on for details.
	var/class_setup_examine = TRUE

	/// Whether this job is intended to give quests
	var/is_quest_giver = FALSE

	/// How many quests this job can take at once
	var/max_active_quests = 2

	var/townie_contract_gate_exempt = FALSE

	///
	var/quest_claim_barred = FALSE
	var/quest_claim_towner_allowed = FALSE
	var/quest_claim_lowpop_allowed = FALSE
	var/quest_claim_solo_allowed = FALSE

	///Whether this class has additional preferences specific to it, like bounties for wretch. Make sure to also put handling for it in the job's /Topic! See wretch.dm for an example. Note that this is true-by-default because the default handler handles advclass selection
	var/has_subprefs = TRUE

	/// Default state of the subprefs; for most roles, this will just be the subclass selection.
	var/list/default_subprefs = list("favorite_advclass" = null)

///Returns the client's subprefs list for this job, initializing it if it does not exist. Will be null if the client or prefs are null.
/datum/job/proc/get_roleprefs(client/C)
	if(!C)
		return
	var/datum/preferences/prefs = C.prefs
	if(!prefs)
		return
	if(!prefs.job_subprefs || !islist(prefs.job_subprefs))
		prefs.job_subprefs = list()
	if(!prefs.job_subprefs[title])
		prefs.job_subprefs[title] = default_subprefs.Copy()
	return prefs.job_subprefs[title]

/datum/job/proc/update_subprefs_window(mob/user)
	if(!advclass_cat_rolls)
		return
	var/client/C = usr.client
	if(!C || !C.prefs)
		return
	var/list/roleprefs = get_roleprefs(C)
	var/datum/advclass/favorite = roleprefs["favorite_advclass"]
	var/favorite_name = favorite ? favorite::name : "Choose"
	var/HTML = {"
		<i>You can choose a favorite subclass here. You'll automatically select this subclass on roundstart if possible.</i><br/><br/>
		<b>Selected class:</b> <a href="?src=[REF(src)];class=1">[favorite_name]</a>
		<center><a href="?src=[REF(src)];subprefsexit=1">EXIT</a>\t\t<a href="?src=[REF(src)];subprefsreset=1">RESET</a></center>
	"}
	// the fact that the window width/height will be different each time is the main reason this isn't all done in a parent proc on /datum/job
	var/datum/browser/popup = new(user, "[JOB_SUBPREFS_WINDOW_ID]", "<div align='center'>[title] Preferences</div>", 500, 250)
	popup.set_content(HTML)
	popup.open(FALSE)
	if(winexists(usr, "[JOB_SUBPREFS_WINDOW_ID]"))
		winset(usr, "[JOB_SUBPREFS_WINDOW_ID]", "focus=true")

/proc/is_quest_claim_barred(mob/user, towner_posting = FALSE)
	if(!user?.mind)
		return FALSE
	var/datum/job/J = user.job ? SSjob.GetJob(user.job) : null
	if(!J?.quest_claim_barred)
		return FALSE
	if(J.quest_claim_solo_allowed)
		return FALSE
	if(J.quest_claim_lowpop_allowed && quest_claim_lowpop_active())
		return FALSE
	if(J.quest_claim_towner_allowed && towner_posting)
		return FALSE
	return TRUE

/proc/has_quest_claim_solo_allowance(mob/user)
	if(!user?.mind)
		return FALSE
	var/datum/job/J = user.job ? SSjob.GetJob(user.job) : null
	return J?.quest_claim_barred && J.quest_claim_solo_allowed

/proc/quest_claim_uses_solo_allowance(mob/user, towner_posting = FALSE)
	if(!user?.mind)
		return FALSE
	var/datum/job/J = user.job ? SSjob.GetJob(user.job) : null
	if(!J?.quest_claim_barred || !J.quest_claim_solo_allowed)
		return FALSE
	if(quest_claim_lowpop_active())
		return FALSE
	return !(J.quest_claim_towner_allowed && towner_posting)

/proc/is_quest_solo_limited(mob/user, towner_posting = FALSE)
	return quest_claim_uses_solo_allowance(user, towner_posting) && !SSquestpool.is_solo_sign_ready(user)

/proc/quest_solo_limit_reason(mob/user)
	var/still_open = "Towner postings are still open to you, or you can hire yourself out."
	var/remaining = SSquestpool.solo_sign_cooldown_remaining(user)
	if(remaining > 0)
		return "You can sign one contract on your own every [QUEST_SOLO_SIGN_COOLDOWN / (1 MINUTES)] minutes. You can sign another in [CEILING(remaining / (1 MINUTES), 1)]m. [still_open]"
	return "You already hold a contract you signed on your own. Finish it before signing another. [still_open]"

/proc/quest_claim_lowpop_active()
	return SSeconomy.get_effective_player_count() < QUEST_MERC_LEDGER_POP_THRESHOLD

/proc/is_quest_claim_lowpop_lifted(mob/user)
	if(!user?.mind)
		return FALSE
	var/datum/job/J = user.job ? SSjob.GetJob(user.job) : null
	return J?.quest_claim_barred && J.quest_claim_lowpop_allowed && quest_claim_lowpop_active()

/proc/quest_claim_barred_reason(mob/user)
	var/datum/job/J = user?.job ? SSjob.GetJob(user.job) : null
	if(J?.quest_claim_towner_allowed)
		return "By statute, the Guild's mercenaries may not take any contracts on their own save for towner postings when there are plenty of people seeking employment. Hire yourself out instead."
	return "Your job prevents you from signing contracts."

/proc/is_townie_contract_gate_exempt(mob/user)
	if(!user?.mind)
		return FALSE
	var/datum/job/J = user.job ? SSjob.GetJob(user.job) : null
	if(J?.townie_contract_gate_exempt)
		return TRUE
	var/datum/advclass/AC = user.mind.picked_advclass
	if(!QDELETED(AC) && AC.townie_contract_gate_exempt)
		return TRUE
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		var/datum/migrant_role/role = MIGRANT_ROLE(H.migrant_type)
		if(role?.townie_contract_gate_exempt)
			return TRUE
	return FALSE


/datum/job/proc/special_job_check(mob/dead/new_player/player)
	return TRUE

/// Names of the virtues in prefs that bar the character from this job
/datum/job/proc/get_restricted_virtue_names(datum/preferences/prefs)
	. = list()
	for(var/datum/virtue/V in list(prefs.virtue, prefs.virtuetwo, prefs.virtue_origin))
		if(V.type in virtue_restrictions)
			. += V.name
			continue
		var/reason = V.restricts_job(src, prefs)
		if(reason)
			. += "[V.name] ([reason])"

/datum/job/proc/get_restricted_vice_names(datum/preferences/prefs)
	. = list()
	for(var/cf_type in prefs.charflaws)
		if(cf_type in vice_restrictions)
			var/datum/charflaw/cf = GLOB.character_flaws_singletons[cf_type]
			. += cf.name

/datum/job/proc/get_restricted_quirk_names(datum/preferences/prefs)
	. = list()
	for(var/datum/quirk/quirk in list(prefs.quirklesser, prefs.quirkgreater))
		if(quirk.type in quirk_restrictions)
			. += quirk.name

/datum/job/proc/get_virtue_vice_restrictions(datum/preferences/prefs)
	. = list()
	if(!prefs)
		return
	var/list/virtues = get_restricted_virtue_names(prefs)
	if(length(virtues))
		. += "Virtue: [english_list(virtues)]"
	var/list/vices = get_restricted_vice_names(prefs)
	if(length(vices))
		. += "Vice: [english_list(vices)]"
	var/list/quirks = get_restricted_quirk_names(prefs) | get_quirk_job_lock_names(prefs)
	if(length(quirks))
		. += "Quirk: [english_list(quirks)]"
	var/list/subclass_restrictions = get_subclass_restriction_names(prefs.parent)
	if(length(subclass_restrictions))
		. += "Subclasses: [english_list(subclass_restrictions)]"

/datum/job/proc/get_allowed_patron_names()
	. = list()
	for(var/patron_type in allowed_patrons)
		var/datum/patron/patron = GLOB.patronlist[patron_type]
		if(patron)
			. += patron.name

/datum/job/proc/get_unavailable_details(unavailable, datum/preferences/prefs)
	switch(unavailable)
		if(JOB_UNAVAILABLE_PATRON)
			return "Patron: [english_list(get_allowed_patron_names(), and_text = " or ")]"
		if(JOB_UNAVAILABLE_VIRTUESVICE)
			return jointext(get_virtue_vice_restrictions(prefs), "; ")

/datum/job/proc/uses_storyteller_slot_caps()
	return title in list("Wretch", "Gnoll", "Assassin")

/datum/job/proc/get_used_title(mob/player)
	var/titles = player.titles_pref
	var/used_name = display_title || title
	if((titles == TITLES_F) && f_title)
		used_name = f_title
	return used_name

/client/proc/job_greet(datum/job/greeting_job)
	if(mob.job == greeting_job.title)
		greeting_job.greet(mob)

/datum/job/proc/greet(mob/player)
	if(player?.mind?.assigned_role != title)
		return
	if(!job_greet_text)
		return
	var/used_title = get_used_title(player)
	to_chat(player, span_notice("You are the <b>[used_title]</b>"))
	if(tutorial)
		to_chat(player, span_notice("*-----------------*"))
		to_chat(player, span_notice(tutorial))

//Only override this proc
//H is usually a human unless an /equip override transformed it
/datum/job/proc/after_spawn(mob/living/H, mob/M, latejoin = FALSE)
	SHOULD_CALL_PARENT(TRUE)
	SEND_GLOBAL_SIGNAL(COMSIG_GLOB_JOB_AFTER_SPAWN, src)
	//do actions on H but send messages to M as the key may not have been transferred_yet
	if(job_traits)
		for(var/trait in job_traits)
			ADD_TRAIT(H, trait, JOB_TRAIT)

	if(!ishuman(H))
		return

	GLOB.church_devotion?.update_sacred_grounds_member(H)

	if(spells && H.mind)
		for(var/S in spells)
			H.mind.AddSpell(new S)

	if(length(job_stats))
		var/mob/living/carbon/human/tracked = H
		var/list/snapshot = tracked.snapshot_build()
		for(var/stat in job_stats)
			H.change_stat(stat, job_stats[stat])
		tracked.record_build_changes(BUILD_SOURCE_JOB, snapshot)

	for(var/X in peopleknowme)
		for(var/datum/mind/MF in get_minds(X))
			if(isnull(H.mind?.special_role) && (MF?.special_role in list(ROLE_VAMPIRE, ROLE_NBEAST, ROLE_BANDIT, ROLE_LICH, ROLE_WRETCH, ROLE_UNBOUND_DEATHKNIGHT)))
				continue
			H.mind.person_knows_me(MF)
	for(var/X in peopleiknow)
		for(var/datum/mind/MF in get_minds(X))
			if(isnull(H.mind?.special_role) && (MF?.special_role in list(ROLE_VAMPIRE, ROLE_NBEAST, ROLE_BANDIT, ROLE_LICH, ROLE_WRETCH, ROLE_UNBOUND_DEATHKNIGHT)))
				continue
			H.mind.i_know_person(MF)
	if(give_bank_account)
		for(var/mob/living/carbon/human/MF in GLOB.player_list)
			if(HAS_TRAIT(MF, TRAIT_WELLKNOWN)) // we have to do this to handle resident virtue and well-known quirk
				H.mind.person_knows_me(MF)
				H.mind.i_know_person(MF)

	// Ready up bonus
	if(SSjob.claim_readyup_bonus(M?.ckey || H.ckey, H.islatejoin))
		H.adjust_triumphs(1)
		H.apply_status_effect(/datum/status_effect/buff/mealbuff)
		H.hydration = HYDRATION_LEVEL_FULL
		H.nutrition = NUTRITION_LEVEL_FULL

		if(H.mind)
			H.mind?.special_items["Pouch of Coins"] = /obj/item/storage/belt/rogue/pouch/coins/readyuppouch
			set_readyup_repair_kit(H)

		to_chat(M, span_notice("Rising early, you made sure to pack a pouch of coins in your stash and eat a hearty breakfast before starting your day. A true TRIUMPH!"))

	if(HAS_TRAIT(H, TRAIT_NOHUNGER))
		H.hydration = 1000

	if(H.islatejoin && announce_latejoin)
		var/used_title = display_title || title
		if((H.titles_pref == TITLES_F) && f_title)
			used_title = f_title
		scom_announce("[H.real_name] the [used_title] arrives to Azure Peak.")

	if(give_bank_account)
		if(give_bank_account > TRUE)
			SStreasury.create_bank_account(H, give_bank_account)
		else
			SStreasury.create_bank_account(H)

		if(noble_rank || noble_income)
			SSeconomy.register_estate(H, noble_rank, noble_income, TRUE, M?.client, estate_pay_rank)

	if(ishuman(H))
		var/mob/living/carbon/human/human = H
		if(political_faction)
			human.political_faction = political_faction
		var/datum/political_faction/faction = GLOB.political_factions[human.political_faction]
		if(faction && faction.id != POLITICAL_FACTION_NEUTRAL && !HAS_TRAIT(human, TRAIT_OUTLAW))
			record_featured_object_stat(FEATURED_STATS_POLITICAL_FACTIONS, faction.name)

	if(show_in_credits && H.ckey && isnull(SScrediticons.processing[H.ckey]))
		SScrediticons.processing[H.ckey] = FALSE

	if(cmode_music)
		H.cmode_music = cmode_music

	if (!hidden_job)
		var/mob_name = H.real_name
		var/mob_rank
		if (obfuscated_job)
			mob_rank = "Adventurer"
		else
			mob_rank = H.mind.assigned_role
		GLOB.actors_list[H.mobid] = list("name" = mob_name, "rank" = mob_rank)

	if(islist(advclass_cat_rolls))
		hugboxify_for_class_selection(H)

	log_admin("[H.key]/([H.real_name]) has joined as [H.mind.assigned_role].")

/// Sets the ready-up repair kit stash entry based on the mob's current armor traits.
/// Safe to call multiple times — later calls overwrite earlier ones, so loadout-based armor picks can re-run this to upgrade the kit after choose_loadout finishes.
/datum/job/proc/set_readyup_repair_kit(mob/living/carbon/human/H)
	if(!H?.mind)
		return
	if(HAS_TRAIT(H, TRAIT_MEDIUMARMOR) || HAS_TRAIT(H, TRAIT_HEAVYARMOR))
		H.mind.special_items -= "Fabric Patch (Repair kit)"
		H.mind.special_items["Metal Scrap (Repair kit)"] = /obj/item/repair_kit/metal/bad
	else
		H.mind.special_items["Fabric Patch (Repair kit)"] = /obj/item/repair_kit/bad

/datum/job/proc/refresh_readyup_repair_kit(mob/living/carbon/human/H)
	// Late joiners skip the readyup bonus entirely, so only refresh the kit when one was actually granted.
	if(H?.mind && (H.mind.special_items["Fabric Patch (Repair kit)"] || H.mind.special_items["Metal Scrap (Repair kit)"]))
		set_readyup_repair_kit(H)

/// Called when a player permanently leaves the round (via returntolobby). Handles slot reopening and respawn delays.
/datum/job/proc/on_round_removal(mob/M)
	if(job_reopens_slots_on_death)
		current_positions = max(0, current_positions - 1)
	if(same_job_respawn_delay && M.ckey)
		GLOB.job_respawn_delays[M.ckey] = world.time + same_job_respawn_delay

/client/verb/set_mugshot()
	set category = "OOC"
	set name = "Set Credits Mugshot"
	set hidden = FALSE
	if(mob && ishuman(mob) && mob.mind)
		var/mob/living/carbon/human/H = mob
		if(!H.mind.mugshot_set)
			to_chat(src, "Updating mugshot...")
			H.mind.mugshot_set = TRUE
			H.add_credit(TRUE)
			to_chat(src, "Mugshot updated.")
		else
			to_chat(src, "Mugshots are resource intensive. You are limited to one per character.")

/mob/living/carbon/human/proc/add_credit(generate_for_adv_class = FALSE) //Evil code to get the proper image for adv classes after they spawn in.
	if(!mind || !client || HAS_TRAIT(src, TRAIT_CONTRACT_SPAWNED))
		return
	var/thename = "[real_name]"
	var/datum/job/J = SSjob.GetJob(mind.assigned_role)
	var/used_title = get_role_title()

	var/client/C = client
	var/datum/preferences/P = C.prefs
	var/icon/I
	if(generate_for_adv_class)
		I = get_flat_human_icon(null, J, P, DUMMY_HUMAN_SLOT_CREDITS, list(SOUTH), human_gear_override = src)
	else if (P)
		I = get_flat_human_icon(null, J, P, DUMMY_HUMAN_SLOT_CREDITS, list(SOUTH))
	if(I)
		var/icon/female_s = icon("icon"='icons/mob/clothing/under/masking_helpers.dmi', "icon_state"="credits")
		I.Blend(female_s, ICON_MULTIPLY)
		I.Scale(96,96)
		GLOB.credits_icons[thename] = list()
		GLOB.credits_icons[thename]["title"] = used_title
		GLOB.credits_icons[thename]["icon"] = I
		GLOB.credits_icons[thename]["vc"] = voice_color

/datum/job/proc/announce(mob/living/carbon/human/H)

/datum/job/proc/override_latejoin_spawn(mob/living/carbon/human/H)		//Return TRUE to force latejoining to not automatically place the person in latejoin shuttle/whatever.
	return FALSE

//Used for a special check of whether to allow a client to latejoin as this job.
/datum/job/proc/special_check_latejoin(client/C)
	return TRUE

/datum/job/proc/GetAntagRep()
	. = CONFIG_GET(keyed_list/antag_rep)[LOWER_TEXT(title)]
	if(. == null)
		return antag_rep

//Proc that returns the final outfit we should equip on someone, can be overriden for special behavior
/datum/job/proc/get_outfit(mob/living/carbon/human/wearer, visualsOnly = FALSE, announce = TRUE, latejoin = FALSE, preference_source = null)
	return outfit

//Don't override this unless the job transforms into a non-human (Silicons do this for example)
/datum/job/proc/equip(mob/living/carbon/human/H, visualsOnly = FALSE, announce = TRUE, latejoin = FALSE, datum/outfit/outfit_override = null, client/preference_source)
	if(!H)
		return FALSE
	//Equip the rest of the gear
	H.dna.species.before_equip_job(src, H, visualsOnly)
	if(!outfit_override && visualsOnly && visuals_only_outfit)
		outfit_override = visuals_only_outfit
	if(should_wear_femme_clothes(H))
		if(outfit_override || outfit_female)
			H.equipOutfit(outfit_override ? outfit_override : outfit_female, visualsOnly)
		else
			var/final_outfit = get_outfit(H, visualsOnly, announce, latejoin, preference_source)
			if(final_outfit)
				H.equipOutfit(final_outfit, visualsOnly)
	else
		if(outfit_override || outfit)
			H.equipOutfit(outfit_override ? outfit_override : outfit, visualsOnly)

	H.dna.species.after_equip_job(src, H, visualsOnly)

	if(!visualsOnly && announce)
		announce(H)

/datum/job/proc/get_access()
	if(!config)	//Needed for robots.
		return src.minimal_access.Copy()

	. = list()

	if(CONFIG_GET(flag/jobs_have_minimal_access))
		. = src.minimal_access.Copy()
	else
		. = src.access.Copy()

	if(CONFIG_GET(flag/everyone_has_maint_access)) //Config has global maint access set
		. |= list(ACCESS_MAINT_TUNNELS)

//If the configuration option is set to require players to be logged as old enough to play certain jobs, then this proc checks that they are, otherwise it just returns 1
/datum/job/proc/player_old_enough(client/C)
	if(available_in_days(C) == 0)
		return TRUE	//Available in 0 days = available right now = player is old enough to play.
	return FALSE


/datum/job/proc/below_min_pq(player_ckey)
	if(isnull(min_pq) || get_playerquality(player_ckey) >= min_pq)
		return FALSE
	var/client/player_client = GLOB.directory[player_ckey]
	return !player_client?.testing_bypass(TESTING_BYPASS_PQ)

/datum/job/proc/available_in_days(client/C)
	if(!C)
		return 0
	if(!CONFIG_GET(flag/use_age_restriction_for_jobs))
		return 0
	if(!SSdbcore.Connect())
		return 0 //Without a database connection we can't get a player's age so we'll assume they're old enough for all jobs
	if(!isnum(minimal_player_age))
		return 0

	return max(0, minimal_player_age - C.player_age)

//Unused as of now
/datum/job/proc/config_check()
	return TRUE

/datum/outfit/job
	name = "Standard Gear"

	var/jobtype = null

/datum/outfit/job/post_equip(mob/living/carbon/human/H, visualsOnly = FALSE)
	if(visualsOnly)
		return

	var/datum/job/J = SSjob.GetJobType(jobtype)
	if(!J)
		J = SSjob.GetJob(H.job)

	// --- FOG HIJACK START ---
	// Basically fog protection on spawn
	if(SSevent_scheduler.fog_scheduled)
		H.apply_status_effect(/datum/status_effect/buff/fog_grace)

		// Pity Lantern Logic
		var/lantern_prob = 10
		var/mob_rank = H.job
		if(SSevent_scheduler.fog_active)
			lantern_prob = (mob_rank in GLOB.antagonist_positions) ? 50 : 15
		else
			lantern_prob = (mob_rank in GLOB.antagonist_positions) ? 25 : 8
		if(prob(lantern_prob))
			new /obj/item/lantern/fog_repelling(H.loc)
	// --- FOG HIJACK END ---

//Warden and regular officers add this result to their get_access()
/datum/job/proc/check_config_for_sec_maint()
	if(CONFIG_GET(flag/security_has_maint_access))
		return list(ACCESS_MAINT_TUNNELS)
	return list()

/datum/job/proc/clamp_stats(mob/living/carbon/human/H)
	var/list/statcl
	if(length(stat_ceilings))
		statcl = stat_ceilings
	var/datum/advclass/advclass = H.get_advclass_datum()
	if(advclass && length(advclass.adv_stat_ceiling))
		statcl = advclass.adv_stat_ceiling

	if(length(statcl))
		var/list/snapshot = H.snapshot_build()
		for(var/stat in statcl)
			if(statcl[stat] < H.get_true_stat(stat))
				H.change_stat(stat, (statcl[stat] - H.get_true_stat(stat)))
				to_chat(H, "Your [stat] was reduced to \Roman[statcl[stat]] due to class limits.")
		H.record_build_changes(BUILD_SOURCE_JOB, snapshot)

// LETHALSTONE EDIT: Helper functions for pronoun-based clothing selection
/proc/should_wear_masc_clothes(mob/living/carbon/human/H)
	if(!H.mind)
		return (H.pronouns == HE_HIM || H.pronouns == THEY_THEM || H.pronouns == IT_ITS)
	else
		return (H.clothes_pref == CLOTHES_M)

/proc/should_wear_femme_clothes(mob/living/carbon/human/H)
	if(!H.mind)
		return (H.pronouns == SHE_HER)
	else
		return (H.clothes_pref == CLOTHES_F)
// LETHALSTONE EDIT END

/datum/job/proc/get_informed_title(mob/mob)
	if(mob.gender == FEMALE && f_title)
		return f_title

	return display_title || title

/datum/job/proc/get_preview_data()
	var/list/stats = list()
	for(var/stat in job_stats)
		stats += list(list("name" = capitalize(stat), "value" = job_stats[stat]))
	var/list/ceilings = list()
	for(var/stat in stat_ceilings)
		ceilings += list(list("name" = capitalize(stat), "value" = stat_ceilings[stat]))
	var/list/traits = list()
	for(var/trait in job_traits)
		traits += list(list("name" = trait, "desc" = GLOB.roguetraits[trait]))
	if(preview_species)
		var/datum/species/species = new preview_species
		for(var/trait in species.inherent_traits)
			if(trait in GLOB.roguetraits)
				traits += list(list("name" = trait, "desc" = GLOB.roguetraits[trait]))
		qdel(species)
	return list(
		"title" = title,
		"tutorial" = tutorial,
		"stats" = stats,
		"stat_ceilings" = ceilings,
		"traits" = traits,
	)

/datum/job/proc/open_class_preview(mob/user)
	if(!class_setup_examine)
		to_chat(user, span_danger("[title] does not allow examining it!"))
		return
	var/list/classes = list()
	for(var/datum/advclass/subclass_type as anything in job_subclasses)
		var/datum/advclass/subclass = SSrole_class_handler.get_advclass_by_name(initial(subclass_type.name))
		if(subclass)
			classes += subclass
	var/datum/class_preview/preview = new(title, classes, src)
	preview.open(user)

/datum/job/proc/show_explain(mob/user)
	if(!class_setup_examine)
		to_chat(user, span_danger("[title] does not allow examining it!"))
		return
	var/list/dat = list()
	var/show_job_traits = TRUE
	var/sclass_count = 0
	if(length(job_subclasses) && length(job_stats))
		CRASH("[REF(src)] has definitions for both class and subclass stats. Likely not intended, and they will stack!")
	if(length(job_subclasses))
		dat += "This class has the following subclasses: "
		for(var/sclass in job_subclasses)
			sclass_count++
			var/datum/advclass/adv = sclass
			var/datum/advclass/adv_ref = SSrole_class_handler.get_advclass_by_name(initial(adv.name))
			dat += "<details><summary><b><font color ='#ece9e9'>[adv_ref.name]</font></b></summary>"
			dat += "<table align='center'; width='100%'; height='100%';border: 1px solid white;border-collapse: collapse>"
			dat += "<tr style='vertical-align:top'>"
			dat += "<td width = 70%><i><font color ='#ece9e9'>[adv_ref.tutorial]</font></i></td>"
			dat += "<td width = 30%; style='text-align:right'>"
			if(length(adv_ref.subclass_stats))
				dat += "<font color ='#7a4d0a'>Stat Bonuses:</font><font color ='#d4b164'>"
				for(var/stat in adv_ref.subclass_stats)
					dat += "<br>[capitalize(stat)]: <b>[adv_ref.subclass_stats[stat] < 0 ? "<font color = '#cf2a2a'>" : "<font color = '#91cf68'>"]\Roman[adv_ref.subclass_stats[stat]]</font></b>"
			dat += "<br></td></tr></table></font>"
			if(length(adv_ref.adv_stat_ceiling))
				dat += "["<font color = '#cf2a2a'><b>This subclass has the following stat limits: "]</b></font><br>"
				dat += " | "
				for(var/stat in adv_ref.adv_stat_ceiling)
					dat += "["[capitalize(stat)]: <b>\Roman[adv_ref.adv_stat_ceiling[stat]]</b>"] | "
				dat += "<i><br>Regardless of your statpacks or race choice, you will not be able to exceed these stats on spawn.</i></font>"
			if(LAZYLEN(adv_ref.subclass_mage_aspects))
				var/list/aspect_cfg = adv_ref.subclass_mage_aspects
				dat += "<font color = '#a3a7e0'><b>Mage Aspects:</b><br>"
				if(aspect_cfg["mastery"])
					dat += "Mastery: <b>Unlocked</b><br>"
				if(aspect_cfg["major"] > 0)
					dat += "Major Aspects: <b>[aspect_cfg["major"]]</b><br>"
				if(aspect_cfg["minor"] > 0)
					dat += "Minor Aspects: <b>[aspect_cfg["minor"]]</b><br>"
				if(aspect_cfg["utilities"] > 0)
					dat += "Utility Slots: <b>[aspect_cfg["utilities"]]</b><br>"
				if(LAZYLEN(aspect_cfg["locked_aspects"]))
					dat += "Innate: "
					var/list/locked = aspect_cfg["locked_aspects"]
					for(var/aspect_path in locked)
						var/datum/magic_aspect/A = aspect_path
						dat += "<b>[initial(A.name)]</b> "
					dat += "<br>"
				if(LAZYLEN(aspect_cfg["unlocked_aspects"]))
					dat += "Unlocked: "
					var/list/unlocked = aspect_cfg["unlocked_aspects"]
					for(var/aspect_path in unlocked)
						var/datum/magic_aspect/A = aspect_path
						dat += "<b>[initial(A.name)]</b> "
					dat += "<br>"
				if(islist(aspect_cfg["variants"]))
					var/list/overrides = aspect_cfg["variants"]
					for(var/aspect_path in overrides)
						var/datum/magic_aspect/A = aspect_path
						dat += "Tradition: <b>[capitalize(overrides[aspect_path])] [initial(A.name)]</b><br>"
				dat += "</font>"
			if(length(adv_ref.subclass_languages))
				dat += "<details><summary><i>Known Languages</i></summary>"
				for(var/i in 1 to length(adv_ref.subclass_languages))
					var/datum/language/lang = adv_ref.subclass_languages[i]
					dat += "<i>[initial(lang.name)][i == length(adv_ref.subclass_languages) ? "" : ", "]</i>"
				dat += "</details>"
			dat += "<table align='center'; width='100%'; height='100%';border: 1px solid white;border-collapse: collapse>"
			dat += "<tr style='vertical-align:top'>"
			dat += "<td width = 50%>"	//Table for SubClass Traits | Class Skills
			if(length(adv_ref.traits_applied) || (!length(adv_ref.traits_applied) && length(job_traits)))
				var/list/traitlist
				if(length(adv_ref.traits_applied))
					traitlist = adv_ref.traits_applied
					dat += "<font color ='#7a4d0a'><b>Sub</b>class Traits:</font> "
				else if(!length(adv_ref.traits_applied) && length(job_traits))
					traitlist = job_traits
					show_job_traits = FALSE
					dat += "<font color ='#7a4d0a'><b>Class</b> Traits:</font> "
				for(var/trait in traitlist)
					dat += "<details><summary><i><font color ='#ccbb82'>[trait]</font></i></summary>"
					dat += "<i><font color = '#a3ffe0'>[GLOB.roguetraits[trait]]</font></i></details>"
				dat += "</font>"
				dat += "<br>"
			if(length(adv_ref.subclass_stashed_items))
				dat += "<br><font color ='#7a4d0a'>Stashed Items:</font><font color ='#d4b164'>"
				for(var/stashed_item in adv_ref.subclass_stashed_items)
					dat += "<br> - <i>[stashed_item]</i>"
				dat += "</font>"
			if(length(adv_ref.subclass_virtues))
				dat += "<br><font color ='#7a4d0a'>Subclass Virtues:</font><font color ='#d4b164'>"
				for(var/virtue_type in adv_ref.subclass_virtues)
					var/datum/virtue/virtue = virtue_type
					dat += "<br> - <i>[initial(virtue.name)]</i>"
				dat += "</font>"
			dat += "</td>"	//Trait Table end
			if(length(adv_ref.subclass_skills))
				dat += "<td width = 50%; style='text-align:right'>"
				var/list/notable_skills = list()
				for(var/sk in adv_ref.subclass_skills)
					if(adv_ref.subclass_skills[sk] >= SKILL_LEVEL_JOURNEYMAN)
						notable_skills[sk] = adv_ref.subclass_skills[sk]
					else if(ispath(sk, /datum/skill/combat))
						notable_skills[sk] = adv_ref.subclass_skills[sk]
				if(!length(notable_skills))	//Nothing above Jman AND no Combat skills.
					dat += "<i>This subclass has no notable skills.</i>"
				else
					notable_skills = sortTim(notable_skills,/proc/cmp_numeric_dsc, TRUE)
					var/max_skills = 5	//We don't want to print out /all/ of them, as it messes up the formatting.
					dat += "<font color ='#7a4d0a'>Notable Skills: </font>"
					for(var/sk in notable_skills)
						if(max_skills > 0)
							var/datum/skill/skill = sk
							dat += "<font color ='#d4b164'><br>[initial(skill.name)] — [SSskills.level_names[notable_skills[sk]]]</font>"
							max_skills--
					LAZYCLEARLIST(notable_skills)
			dat += "</td></tr></table>"//Skill table end
			if(length(adv_ref.subclass_choices))
				dat += "<details><summary><i>Choices</i></summary>"
				for(var/datum/class_choice/choice as anything in adv_ref.subclass_choices)
					dat += choice.get_preview_string()
				dat += "</details>"
			if(adv_ref.extra_context)
				dat += "<font color ='#a06c1e'>[adv_ref.extra_context]"
				dat += "<br></font>"

			if(istype(adv_ref.age_mod))
				dat += adv_ref.age_mod.get_preview_string()

			dat += "</details>"
	dat += "<hr>"
	if(length(job_stats))
		dat += "Starting Stats:<font color ='#d4b164'>"
		for(var/stat in job_stats)
			dat += "<br>[capitalize(stat)]: <b>[job_stats[stat] < 0 ? "<font color = '#cf2a2a'>" : "<font color = '#91cf68'>"]\Roman[job_stats[stat]]</font></b>"
		dat += "</font>"	//Ends the stats colors
		if(length(stat_ceilings))
			dat += "["<br><font color = '#cf2a2a'><b>This class has the following stat limits:</b> "]<br>"
			dat += " | "
			for(var/stat in stat_ceilings)
				dat += "["[capitalize(stat)]: <b>\Roman[stat_ceilings[stat]]</b>"] | "
			dat += "<br><i>Regardless of your statpacks or race choice, you will not be able to exceed these stats on spawn.</i></font>"
			dat += "</font>"	//Ends the stat limit colors
	if(length(job_traits) && (show_job_traits || sclass_count > 1))
		dat += "<b>Class</b></font> Traits: "
		for(var/trait in job_traits)
			dat += "<details><summary><i><font color ='#ccbb82'>[trait]</font></i></summary>"
			dat += "<i><font color = '#a3ffe0'>[GLOB.roguetraits[trait]]</font></i></details>"
		dat += "</font>"
	dat += "<br><i>This information is not all-encompassing. Many classes have other quirks and skills that define them.</i>"
	if(istype(src,/datum/job/roguetown/jester))
		LAZYCLEARLIST(dat)
		dat = list("<font color = '#d151ab'><center>Come one, come all, where Psydon Lies! <br>Let Xylix roll the dice, <br>unto our untimely demise! <br>Ahahaha!</center>")
		dat += "<center><b><font size = 4>STR: ???</b><br>"
		dat += "<b>WIL: ???</b><br>"
		dat += "<b>CON: ???</b><br>"
		dat += "<b>PER: ???</b><br>"
		dat += "<b>INT: ???</b><br>"
		dat += "<b>FOR: ???</b><br></center></font>"
	var/height = 550
	if(sclass_count >= 10)
		height = 925
	var/datum/browser/popup = new(user, "classhelp", "<div style='text-align: center'>[title]</div>", nwidth = 475, nheight = height)
	popup.set_content(dat.Join())
	popup.open(FALSE)
	if(winexists(user, "classhelp"))
		winset(user, "classhelp", "focus=true")

/datum/job/Topic(href, list/href_list)
	if(href_list["explainjob"])
		show_explain(usr)
	if(href_list["jobsubclassinfo"])
		var/list/dat = list()
		for(var/adv in job_subclasses)
			var/datum/advclass/advpath = adv
			var/datum/advclass/subclass = SSrole_class_handler.get_advclass_by_name(initial(advpath.name))
			if(subclass.maximum_possible_slots != -1)
				dat += "[subclass.name] — <b>"
				if(subclass.total_slots_occupied >= subclass.maximum_possible_slots)
					dat += "FULL!"
				else
					dat += "[subclass.total_slots_occupied] / [subclass.maximum_possible_slots]"
				dat += "</b><br>"
		var/datum/browser/popup = new(usr, "subclassslots", "<div style='text-align: center'>[title]</div>", nwidth = 200, nheight = 300)
		popup.set_content(dat.Join())
		popup.open(FALSE)
		if(winexists(usr, "subclassslots"))
			winset(usr, "subclassslots", "focus=true")
	if(href_list["jobadvincomp"])
		if(!usr)
			return
		if(!isdead(usr))
			return
		var/mob/dead/D = usr
		var/client/player = D.client
		var/list/dat = list()
		for(var/adv in job_subclasses)
			var/advdat = ""
			var/datum/advclass/subclasspath = adv
			var/datum/advclass/subclass = SSrole_class_handler.get_advclass_by_name(initial(subclasspath.name))
			if(!subclass)
				continue
			var/list/restriction_names = subclass.get_prefs_restriction_names(player)
			if(length(restriction_names))
				for(var/restriction_name in restriction_names)
					advdat += "[restriction_name]<br>"
				dat += "<font color = '#e4e1e1'><b>[subclass::name]</b></font><br>"
				dat += advdat
		var/datum/browser/popup = new(usr, "subclassslots", "<div style='text-align: center'>Subclass Incompatibilities</div>", nwidth = 200, nheight = 300)
		popup.set_content(dat.Join())
		popup.open(FALSE)
		if(winexists(usr, "subclassslots"))
			winset(usr, "subclassslots", "focus=true")
	if(href_list["subprefs"]) // display the html for the actual input box here
		update_subprefs_window(usr)
	if(href_list["subprefsexit"])
		usr << browse(null, "window=[JOB_SUBPREFS_WINDOW_ID]") // close subprefs window
	if(!advclass_cat_rolls)
		return
	var/client/C = usr.client
	if(!C)
		return
	var/datum/preferences/prefs = C.prefs
	if(!prefs)
		return
	if(!prefs.job_subprefs || !islist(prefs.job_subprefs))
		prefs.job_subprefs = list()
	if(!prefs.job_subprefs[title])
		prefs.job_subprefs[title] = default_subprefs.Copy()
	var/list/roleprefs = prefs.job_subprefs[title]

	if(href_list["class"])
		var/list/class_sel = list()
		for(var/ctag in advclass_cat_rolls)
			var/list/subsystem_ctag_list = SSrole_class_handler.sorted_class_categories[ctag]
			for(var/datum/advclass/advdatum in subsystem_ctag_list)
				class_sel[advdatum.name] = advdatum.type
		var/input = class_sel[tgui_input_list(usr, "What path do your talents follow?", "Subclass Select", class_sel)]
		if(input)
			roleprefs["favorite_advclass"] = input
		update_subprefs_window(usr)
	if(href_list["subprefsreset"])
		prefs.job_subprefs[title] = default_subprefs.Copy()
		update_subprefs_window(usr)
	. = ..()

/datum/job/proc/has_limited_subclasses()
	if(length(job_subclasses) <= 0)
		return FALSE
	for(var/adv in job_subclasses)
		var/datum/advclass/subclass = adv
		if(initial(subclass.maximum_possible_slots) != -1)
			return TRUE
	return FALSE

/datum/job/proc/prefs_subclass_compatibility(client/player)
	if(!player)
		return FALSE
	if(!player.prefs)
		return FALSE
	if(!length(job_subclasses))
		return FALSE
	for(var/adv in job_subclasses)
		var/datum/advclass/subclasspath = adv
		var/datum/advclass/subclass = SSrole_class_handler.get_advclass_by_name(initial(subclasspath.name))
		if(!subclass)
			continue
		if(length(subclass.get_prefs_restriction_names(player)))
			return TRUE

/datum/job/proc/prefs_all_subclasses_restricted(client/player)
	return length(get_subclass_restriction_names(player)) > 0

/datum/job/proc/get_subclass_restriction_names(client/player)
	. = list()
	if(!player?.prefs)
		return
	for(var/datum/advclass/subclasspath as anything in job_subclasses)
		var/datum/advclass/subclass = SSrole_class_handler.get_advclass_by_name(initial(subclasspath.name))
		if(!subclass)
			continue
		var/list/names = subclass.get_prefs_restriction_names(player)
		if(!length(names))
			return list()
		. |= names

/// Whether a quirk's allowed_jobs excludes this job. Separate from the job's own quirk_restrictions.
/datum/job/proc/is_quirk_job_locked(datum/quirk/quirk)
	if(!quirk || !LAZYLEN(quirk.allowed_jobs))
		return FALSE
	return !(title in quirk.allowed_jobs)

/// Names of the quirks in these prefs whose allowed_jobs exclude this job. Only quirks that would actually be applied (have a slot) count.
/datum/job/proc/get_quirk_job_lock_names(datum/preferences/prefs)
	. = list()
	if(!prefs)
		return
	var/slots = get_quirk_slots(prefs)
	if(slots >= 1 && is_quirk_job_locked(prefs.quirklesser))
		. += prefs.quirklesser.name
	if(slots >= 2 && is_quirk_job_locked(prefs.quirkgreater))
		. += prefs.quirkgreater.name

/// Dynamic UI data for TGUI to display these in the prefs menu
/datum/job/ui_data(mob/user)
	var/list/data = ..()

	data["title"] = title
	data["spawn_positions"] = spawn_positions

	return data

/// Constant UI data for TGUI to display these in the prefs menu
/datum/job/proc/constant_ui_data()
	return list(
		"titles" = list(
			TITLES_M = display_title || title,
			TITLES_F = f_title || display_title || title,
		),
		"department_flag" = department_flag,
		"display_order" = display_order,
		"class_setup_examine" = class_setup_examine,
		"tutorial" = tutorial,
		"round_contrib_points" = round_contrib_points,
		"has_subprefs" = has_subprefs,
	)


// INSTRUCTIONS FOR DOWNSTREAM: put this in your modular folder
// /datum/job/constant_ui_data()
// 	var/list/data = ..()
// 	data["titles"][TITLES_N] = n_title || display_title || title
// 	return data
