GLOBAL_LIST_EMPTY(virtues)

/datum/virtue
	/// What the virtue's called.
	var/name
	/// A brief, in-character description of what the virtue does.
	var/desc
	/// FontAwesome icon name to display in the PreferencesMenu UI
	var/ui_fa_icon = null
	/// Description for origins, allowed to be a bit wordy.
	var/origin_desc
	/// Name for origins - used for the nation's name, not a denonym!
	var/origin_name = "Unknown"
	/// A list containing any traits we need to add to the mob.
	var/list/added_traits = list()
	/// An associative list containing any skills we want to adjust. You can also pass list objects into this in the following format: list(SKILL_TYPE, SKILL_INCREASE, SKILL_MAXIMUM) as needed.
	var/list/added_skills = list()
	/// An associative list containing any items we want to add to our stash.
	var/list/added_stashed_items = list()
	/// A list containing any extra languages we need to add to the mob.
	var/list/added_languages = list()
	/// An associative list containing any extra stats we need to add to the mob. NOTE: virtues should GENERALLY NOT add stats unless they impose serious downsides.
	var/list/added_stats = list()
	/// Whether the virtue uses racial restrictions
	var/restricted = FALSE
	/// Whether the origin lets you choose a language freely.
	var/extra_language = FALSE
	/// For use in outfits applying origins.
	var/job_origin
	/// For use in outfits applying origins.
	var/datum/virtue/last_origin
	/// A list of races restricted.
	var/list/races = list()
	/// The cost of the virtue to apply in TRIUMPH points, if any.
	var/triumph_cost = 0
	/// A custom addendum that explains what the virtue does outside of the traits / skill adjustments.
	var/custom_text
	/// If a virtue hits the soft cap we give them a 1 skill point boost
	var/softcap = FALSE
	var/list/hardcapped_skills = list()
	/// Whether a virtue should show up in regular selection
	var/unlisted = FALSE
	/// Whether the virtue is only available as a second virtue choice (so only available to virtuous / fated)
	var/virtuous_only = FALSE

	///The max amount of choices we can make. choice_costs must have a length that matches or exceeds this.
	var/max_choices = 0

	///The actual choices, should not be shorter in length than max_choices.
	var/list/extra_choices = list()

	///A dynamic list that we actually add and remove to. This is the key part that is saved / loaded.
	var/list/picked_choices = list()

	///The costs of each choice. Should match max_choices in length, "free" entries should just have a cost of 0.
	///IE list(0, 0, 3) -> 2 free choices, 3rd choice costs 3 TRI
	var/list/choice_costs = list()

	///Tooltips that will appear as a (?) next to the option, to explain what they do. Will look for matching indeces from extra_choice list.
	var/list/choice_tooltips = list()

	/// Whether we can have multiple of the same virtue. Be very aware of what exactly the virtue does / how many options it allows for this to make sense.
	var/stackable = FALSE

/datum/virtue/New()
	. = ..()
	if (triumph_cost)
		desc += " <b>Costs [triumph_cost] TRIUMPH[triumph_cost?"S":""].</b>"

	if(max_choices || length(extra_choices) || length(choice_costs) || length(choice_tooltips))
		if(max_choices > length(extra_choices))
			CRASH("[src] has fewer extra_choices than there can be max_choices! Very bad!")
		if(max_choices > length(choice_costs))
			CRASH("[src] has more max choices than there are cost entries. Very bad! We can't pay 'null' triumphs!")
		if(length(choice_tooltips) > length(extra_choices))
			CRASH("[src] has more tooltips than there are extra_choices. A deleted extra_choice entry was likely not cleaned up properly.")

/datum/virtue/proc/on_load()
	return

/datum/virtue/proc/triumph_check(mob/living/carbon/human/recipient)
	if(length(extra_choices))
		var/total_cost = 0
		for(var/i in 1 to min(length(picked_choices), length(choice_costs)))
			if(choice_costs[i] > 0)
				total_cost += choice_costs[i]
		if(total_cost)
			if(!SStriumphs.can_afford(recipient.ckey, total_cost))
				to_chat(recipient, span_notice("Not enough Triumphs for [name]. It has not been applied."))
				return FALSE
			recipient.adjust_triumphs(-total_cost)
	for(var/choice in picked_choices)
		record_featured_object_stat(FEATURED_STATS_SUBVIRTUES, choice)
	return TRUE

/datum/virtue/proc/apply_to_human(mob/living/carbon/human/recipient)
	return

/// Job restrictions that depend on more than the job's virtue_restrictions list. Returns the reason shown to the player, or null.
/datum/virtue/proc/restricts_job(datum/job/job, datum/preferences/prefs)
	return null

/datum/virtue/proc/handle_traits(mob/living/carbon/human/recipient)
	if (!LAZYLEN(added_traits))
		return
	for(var/trait in added_traits)
		ADD_TRAIT(recipient, trait, TRAIT_VIRTUE)

/datum/virtue/proc/handle_skills(mob/living/carbon/human/recipient)
	if (!recipient?.mind || !LAZYLEN(added_skills))
		return

	for (var/entry in added_skills)
		var/datum/skill/S
		var/inc
		var/max = null

		if (islist(entry))
			S	= entry[1]
			inc = entry[2]
			max = entry[3]
		else
			S	= entry
			inc = added_skills[entry]

		if (!S || !inc)
			continue

		var/current = recipient.get_skill_level(S)
		var/increase_amount = 0
		var/virtue_limit = 6
		if (max)
			virtue_limit = min(max, 6)

		if (current < virtue_limit)
			var/space_left = virtue_limit - current
			increase_amount = min(inc, space_left)

		if (increase_amount == 0 && softcap && current < 6 && !(S in hardcapped_skills))
			increase_amount = 1

		if (increase_amount == 0)

			to_chat(recipient, span_notice("My Virtue cannot influence my skill with [LOWER_TEXT(S.name)] any further."))
		else
			recipient.adjust_skillrank(S.type, increase_amount, TRUE)

			if (increase_amount == 1 && max && current >= max)
				to_chat(recipient, span_notice("My Virtue can only minorly influence my skill with [LOWER_TEXT(S.name)]."))

/datum/virtue/proc/handle_stashed_items(mob/living/carbon/human/recipient)
	if (!recipient.mind || !LAZYLEN(added_stashed_items))
		return
	for(var/stashed_item in added_stashed_items)
		recipient.mind?.special_items[stashed_item] = added_stashed_items[stashed_item]

/datum/virtue/proc/handle_added_languages(mob/living/carbon/human/recipient)
	if (!LAZYLEN(added_languages))
		return

	for (var/language in added_languages)
		recipient.grant_language(language)

/datum/virtue/proc/handle_stats(mob/living/carbon/human/recipient)
	if (!LAZYLEN(added_stats))
		return

	for (var/stat in added_stats)
		var/value = added_stats[stat]
		recipient.change_stat(stat, value)

/datum/virtue/proc/check_triumphs(mob/living/carbon/human/recipient)
	if (!triumph_cost)
		return TRUE

	if (!recipient.mind)
		return FALSE

	if (!SStriumphs.can_afford(recipient.ckey, triumph_cost))
		to_chat(recipient, span_notice("Not enough Triumphs for [name]. It has not been applied."))
		return FALSE

	recipient.adjust_triumphs(-triumph_cost, FALSE)
	return TRUE

/proc/apply_virtue(mob/living/carbon/human/recipient, datum/virtue/virtue_type, source = VIRTUE_SOURCE_OTHER)
	var/triumphs_before = recipient.get_triumphs()
	if (!virtue_type.check_triumphs(recipient))
		return
	var/mob/living/carbon/human/tracked = ishuman(recipient) ? recipient : null
	var/list/snapshot = tracked?.snapshot_build()
	virtue_type.apply_to_human(recipient)
	virtue_type.handle_traits(recipient)
	virtue_type.handle_skills(recipient)
	virtue_type.handle_stashed_items(recipient)
	virtue_type.handle_added_languages(recipient)
	virtue_type.handle_stats(recipient)
	var/list/skills_gained = tracked?.record_build_changes(BUILD_SOURCE_VIRTUES, snapshot)
	if(tracked && !istype(virtue_type, /datum/virtue/none))
		LAZYADD(tracked.virtue_records, new /datum/virtue_record(virtue_type, source, skills_gained, triumphs_before - recipient.get_triumphs()))
	if(HAS_TRAIT(recipient, TRAIT_RESIDENT))
		if(SStreasury.has_account(recipient))
			SStreasury.generate_money_account(20, recipient)
		else
			SStreasury.create_bank_account(recipient, 20)
	if(virtue_type.unlisted)
		return
	if(istype(virtue_type, /datum/virtue/origin))
		record_featured_object_stat(FEATURED_STATS_ORIGINS, virtue_type.name)
	else
		var/stacked = FALSE
		if(istype(recipient.client?.prefs?.virtue, recipient.client?.prefs?.virtuetwo))
			stacked = TRUE
		record_featured_object_stat(FEATURED_STATS_VIRTUES, (stacked ? "[virtue_type.name] (Stacked)" : virtue_type.name), stacked ? 0.5 : 1)

/datum/virtue/none
	name = "None"
	desc = "Without virtue."
	ui_fa_icon = "ban"
	stackable = TRUE

/datum/virtue_record
	var/virtue_type
	var/name
	var/source
	var/list/picked_choices
	var/list/skills_gained
	var/triumphs_spent = 0

/datum/virtue_record/New(datum/virtue/virtue, source, list/skills_gained, triumphs_spent)
	virtue_type = virtue.type
	name = virtue.name
	src.source = source
	if(LAZYLEN(virtue.picked_choices))
		picked_choices = virtue.picked_choices.Copy()
	if(LAZYLEN(skills_gained))
		src.skills_gained = skills_gained
	src.triumphs_spent = max(0, triumphs_spent)

/// Dynamic UI data for TGUI to display these in the prefs menu
/datum/virtue/ui_data(mob/user)
	var/list/data = ..()

	data["name"] = name
	data["max_choices"] = max_choices

	var/amount_picked = LAZYLEN(picked_choices)

	var/tricost = 0
	if(LAZYLEN(extra_choices))
		for(var/i in 1 to amount_picked)
			tricost += choice_costs[i]
	data["tricost"] = tricost

	var/next_cost = 0
	if(amount_picked < max_choices)
		next_cost = choice_costs[(amount_picked + 1)]
	data["next_cost"] = next_cost

	var/list/picked_choices_data = list()
	for(var/i in 1 to LAZYLEN(picked_choices))
		var/choice = picked_choices[i]
		UNTYPED_LIST_ADD(picked_choices_data, list(
			"index" = i,
			"choice" = "[choice]",
			"tooltip" = LAZYACCESS(choice_tooltips, choice)
		))
	data["picked_choices"] = picked_choices_data

	return data

/// Constant UI data for TGUI to display these in the prefs menu
/datum/virtue/proc/constant_ui_data()
	var/list/data = list(
		"name" = name,
		"desc" = desc,
		"icon" = ui_fa_icon,
		"softcap" = softcap,
		"is_origin" = istype(src, /datum/virtue/origin),
		"origin_desc" = origin_desc,
		"custom_text" = custom_text,
		"stackable" = stackable,
		"added_skills" = null,
		"added_traits" = null,
		"added_stashed_items" = null,
		"added_languages" = null,
	)

	var/list/added_skills_data = list()
	for(var/list/L in added_skills)
		var/name
		if(ispath(L[1],/datum/skill))
			var/datum/skill/S = L[1]
			name = initial(S.name)
		UNTYPED_LIST_ADD(added_skills_data, list(
			"name" = name,
			"level" = L[2],
			"max_level" = SSskills.level_names_plain[L[3]],
			"hardcap" = (L[1] in hardcapped_skills),
		))
	data["added_skills"] = added_skills_data

	var/list/added_traits_data = list()
	for(var/TR in added_traits)
		UNTYPED_LIST_ADD(added_traits_data, list(
			"name" = TR,
			"desc" = GLOB.roguetraits[TR],
		))
	data["added_traits"] = added_traits_data

	var/list/added_stashed_items_data = list()
	for(var/I in added_stashed_items)
		UNTYPED_LIST_ADD(added_stashed_items_data, I)
	data["added_stashed_items"] = added_stashed_items_data

	var/list/added_languages_data = list()
	for(var/L in added_languages)
		var/datum/language/lang = L
		UNTYPED_LIST_ADD(added_languages_data, initial(lang.name))
	data["added_languages"] = added_languages_data

	return data
