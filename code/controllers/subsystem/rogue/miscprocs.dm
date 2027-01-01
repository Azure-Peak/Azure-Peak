// Multiplier to standardize values per second to how long a prayer loop takes
#define PRAYER_DEVOTION_TIME_MULT 3
// Amount of devotion before holy skill is factored in per prayer loop
#define PRAYER_DEVOTION_BASE 0.5 * PRAYER_DEVOTION_TIME_MULT
// Amount of devotion per holy skill level per prayer loop
#define PRAYER_DEVOTION_SKILL 1 * PRAYER_DEVOTION_TIME_MULT

// Cleric Holder Datums
/datum/devotion
	/// Mob that owns this datum
	var/mob/living/carbon/human/holder
	/// Patron this holder is for
	var/datum/patron/patron
	/// Current devotion we are holding
	var/devotion = 0
	/// Maximum devotion we can hold at once
	var/max_devotion = CLERIC_REQ_1
	/// Current progression (experience)
	var/progression = 0
	/// Maximum progression (experience) we can achieve
	var/max_progression = CLERIC_REQ_4
	/// Current spell tier, basically
	var/level = CLERIC_T0
	/// Last spell tier, to prevent duplicating miracles
	var/last_level = null
	/// How much devotion is gained per process call
	var/passive_devotion_gain = 0
	/// How much progression is gained per process call
	var/passive_progression_gain = 0
	/// How much % devotion is gained per prayer cycle
	var/prayer_effectiveness = 1
	/// Spells we have granted thus far
	var/list/granted_spells
	/// Whether or not we can progress devotion spells
	var/able_to_progress = TRUE
	/// Whether the prompt is active
	var/path_choice_prompt = FALSE
	/// Granted by a NPC - a reminder to recreate the HUD and button when a player take over
	var/npc_granted = FALSE

/datum/devotion/New(mob/living/carbon/human/holder, datum/patron/patron)
	. = ..()
	src.holder = holder
	holder?.devotion = src
	src.patron = patron
	holder?.hud_used?.initialize_bloodpool()
	holder?.hud_used?.bloodpool.set_fill_color("#3C41A4")
	if (patron.type == /datum/patron/inhumen/zizo || patron.type == /datum/patron/divine/necra)
		ADD_TRAIT(holder, TRAIT_DEATHSIGHT, "devotion")

/datum/devotion/Destroy(force)
	. = ..()
	if (patron.type == /datum/patron/inhumen/zizo || patron.type == /datum/patron/divine/necra)
		REMOVE_TRAIT(holder, TRAIT_DEATHSIGHT, "devotion")

	if(length(patron.traits_tier))
		for(var/trait in patron.traits_tier)
			var/required_tier = patron.traits_tier[trait]
			if(required_tier <= level)
				REMOVE_TRAIT(holder, trait, ROUNDSTART_TRAIT)
	holder?.hud_used?.shutdown_bloodpool()
	holder?.devotion = null
	holder = null
	patron = null
	granted_spells = null
	STOP_PROCESSING(SSobj, src)

/datum/devotion/process()
	if(!passive_devotion_gain && !passive_progression_gain)
		return PROCESS_KILL
	var/devotion_multiplier = 1
	if(holder?.mind)
		devotion_multiplier += (holder.get_skill_level(/datum/skill/magic/holy) / SKILL_LEVEL_LEGENDARY)
	var/devotion_gain = passive_devotion_gain
	if(GLOB.tod == "day" && istype(patron, /datum/patron/divine) && GLOB.church_devotion.has_undivided_upgrade("sunlight_1"))
		devotion_gain += 0.3
	if(GLOB.church_devotion.has_fragmented_upgrade(holder?.patron, "faith_2"))
		devotion_gain += 0.3
	update_devotion((devotion_gain * devotion_multiplier), (passive_progression_gain * devotion_multiplier), silent = TRUE)

/datum/devotion/proc/check_devotion(obj/effect/proc_holder/spell/spell)
	if(devotion - spell.devotion_cost < 0)
		return FALSE
	return TRUE

/datum/devotion/proc/update_devotion(dev_amt, prog_amt, silent = FALSE)
	devotion = clamp(devotion + dev_amt, 0, max_devotion)
	holder?.hud_used?.bloodpool?.name = "Devotion: [devotion]"
	holder?.hud_used?.bloodpool?.desc = "Devotion: [devotion]/[max_devotion]"
	if(devotion <= 0)
		holder?.hud_used?.bloodpool?.set_value(0, 1 SECONDS)
	else
		holder?.hud_used?.bloodpool?.set_value((100 / (max_devotion / devotion)) / 100, 1 SECONDS)
	//Max devotion limit
	if((devotion >= max_devotion) && !silent)
		to_chat(holder, span_warning("I have reached the limit of my devotion..."))
	if(!prog_amt) // no point in the rest if it's just an expenditure
		return TRUE
	if(!able_to_progress)
		return TRUE
	progression = clamp(progression + prog_amt, 0, max_progression)
	switch(level)
		if(CLERIC_T0)
			if(progression >= CLERIC_REQ_1)
				level = CLERIC_T1
		if(CLERIC_T1)
			if(progression >= CLERIC_REQ_2)
				level = CLERIC_T2
		if(CLERIC_T2)
			if(progression >= CLERIC_REQ_3)
				level = CLERIC_T3
		if(CLERIC_T3)
			if(progression >= CLERIC_REQ_4)
				level = CLERIC_T4
	if(!holder?.mind)
		return FALSE
	if(level != last_level)
		try_add_spells(silent = silent)
		last_level = level
	return TRUE

/datum/devotion/proc/try_add_spells(silent = FALSE)
	if(!holder || !holder.mind)
		return

	if(patron)
		if(istype(patron, /datum/patron/divine/abyssor) && level >= CLERIC_T1)
			if(HAS_TRAIT(holder, TRAIT_INK_AFFINITY))
				var/datum/patron/divine/abyssor/A = patron
				grant_paint_miracles(A, silent)
				lock_down_progression()
			else if(!path_choice_prompt)
				path_choice_prompt = TRUE
				handle_abyssor_paths(silent)
		else
			if(length(patron.miracles))
				for(var/spell_type in patron.miracles)
					var/required_tier = patron.miracles[spell_type]
					if(required_tier <= level)
						if(holder.mind.has_spell(spell_type))
							continue
						var/obj/effect/proc_holder/spell/newspell = new spell_type
						if(!silent)
							to_chat(holder, span_boldnotice("I have unlocked a new spell: [newspell]"))
						holder.mind.AddSpell(newspell, holder)
						LAZYADD(granted_spells, newspell)

		if(length(patron.traits_tier))
			for(var/trait in patron.traits_tier)
				var/required_tier = patron.traits_tier[trait]
				if(required_tier <= level)
					if(!silent)
						to_chat(holder, span_boldnotice("I have unlocked a new trait: [trait]"))
					ADD_TRAIT(holder, trait, ROUNDSTART_TRAIT)

GLOBAL_LIST_EMPTY(miracle_tiers)

/proc/get_miracle_tier(miracle_type)
	if(!length(GLOB.miracle_tiers))
		for(var/patron_key in GLOB.patronlist)
			var/datum/patron/patron = GLOB.patronlist[patron_key]
			if(!islist(patron.miracles))
				continue
			for(var/mtype in patron.miracles)
				var/tier = patron.miracles[mtype]
				if(isnull(GLOB.miracle_tiers[mtype]) || tier < GLOB.miracle_tiers[mtype])
					GLOB.miracle_tiers[mtype] = tier
	return GLOB.miracle_tiers[miracle_type]

//The main proc that distributes all the needed devotion tweaks to the given class.
//cleric_tier		- The cleric tier that the holder will get spells of immediately.
//passive_gain		- Passive devotion gain, if any, will begin processing this datum.
//devotion_limit	- The CLERIC_REQ max_devotion and max_progression will be set to. Devotee overrides this with its own value!
//start_maxed		- Whether this class starts out with all devotion maxed. Mostly used by Acolytes & Priests to spawn with everything.
/datum/devotion/proc/grant_miracles(mob/living/carbon/human/H, cleric_tier = CLERIC_T0, passive_gain = 0, devotion_limit, start_maxed = FALSE)
	if(!H || !H.mind || !patron)
		return
	level = cleric_tier
	if(devotion_limit) //Upper devotion limit - Limits gain to that tier's miracles. Mostly used by Templars / Paladins.
		max_devotion = devotion_limit
		max_progression = devotion_limit
	if(passive_gain)
		passive_devotion_gain = passive_gain
		passive_progression_gain = passive_gain
		START_PROCESSING(SSobj, src)
	if(start_maxed)		//Mainly for Acolytes & Bishops
		max_devotion = CLERIC_REQ_4
		devotion = max_devotion
		update_devotion(max_devotion, CLERIC_REQ_4, silent = TRUE)
	else
		update_devotion(50, 50, silent = TRUE)
	add_verb(H, list(/mob/living/carbon/human/proc/devotionreport, /mob/living/carbon/human/proc/clericpray))

// Debug verb
/mob/living/carbon/human/proc/devotionchange()
	set name = "(DEBUG)Change Devotion"
	set category = "Admin.Special"

	if(!devotion)
		return FALSE

	var/changeamt = input(src, "My devotion is [devotion.devotion]. How much to change?", "How much to change?") as null|num
	if(!changeamt)
		return FALSE
	devotion.update_devotion(changeamt)
	return TRUE

/mob/living/carbon/human/proc/devotionreport()
	set name = "Check Devotion"
	set category = "RoleUnique.Cleric"

	if(!devotion)
		return FALSE

	to_chat(src,"My devotion is [devotion.devotion].")
	return TRUE

/mob/living/carbon/human/proc/clericpray()
	set name = "Give Prayer"
	set category = "RoleUnique.Cleric"

	if(!devotion)
		return FALSE

	var/prayersesh = 0
	visible_message("[src] kneels their head in prayer to the Gods.", "I kneel my head in prayer to [istype(devotion.patron, /datum/patron/divine/undivided) ? "the Ten" : devotion.patron.name].")
	for(var/i in 1 to 50)
		if(devotion.devotion >= devotion.max_devotion)
			to_chat(src, span_warning("I have reached the limit of my devotion..."))
			break
		if(!do_after(src, 30))
			break
		// Values standardized for 3 seconds.
		var/devotion_multiplier = PRAYER_DEVOTION_BASE
		if(mind)
			devotion_multiplier += (get_skill_level(/datum/skill/magic/holy) * PRAYER_DEVOTION_TIME_MULT)
		var/prayer_effectiveness = round(devotion.prayer_effectiveness * devotion_multiplier, 0.1)
		devotion.update_devotion(prayer_effectiveness, prayer_effectiveness)
		prayersesh += prayer_effectiveness
	visible_message("[src] concludes their prayer.", "I conclude my prayer.")
	to_chat(src, "<font color='purple'>I gained [prayersesh] devotion!</font>")
	return TRUE

/mob/living/carbon/human/proc/toggle_nitesight()
	set name = "Toggle Nightvision"
	set category = "RoleUnique.Virtue"

	if(!get_client_color(/datum/client_colour/monochrome))
		add_client_colour(/datum/client_colour/monochrome)
		ADD_TRAIT(src, TRAIT_NITEVISION, "monochrome_sight")
		visible_message(span_warning("[src]'s pupils sharpen into slits..."),
			span_warning("My pupils sharpen into slits..."))
	else
		remove_client_colour(/datum/client_colour/monochrome)
		REMOVE_TRAIT(src, TRAIT_NITEVISION, "monochrome_sight")
		visible_message(span_warning("[src]'s pupils dilate back to normal."),
			span_warning("My pupils dilate back to normal."))

/mob/living/carbon/human/proc/togglecombatawareness()
	set name = "Toggle Combat Awareness"
	set category = "RoleUnique.Virtue"

	if(HAS_TRAIT(src, TRAIT_COMBAT_AWARE))
		REMOVE_TRAIT(src, TRAIT_COMBAT_AWARE, TRAIT_VIRTUE)
	else
		ADD_TRAIT(src, TRAIT_COMBAT_AWARE, TRAIT_VIRTUE)
	to_chat(src, "I will see [HAS_TRAIT(src, TRAIT_COMBAT_AWARE) ? "more" : "less"] combat information now.")


/mob/living/carbon/human/proc/praysuicide()
	set name = "Suicidal Prayer"
	set category = "RoleUnique.Virtue"
	emote("praysuicide", intentional = TRUE)

/mob/living/carbon/human/proc/toggle_descriptors()
	set name = "Toggle Anonimity"
	set category = "RoleUnique.Virtue"

	show_descriptors = !show_descriptors
	to_chat(src, "My identifying features are [show_descriptors ? "no longer " : ""]obscured.")
	if(show_descriptors)
		voicecolor_override = null
	else
		voicecolor_override = "#A0A0A0"

/mob/living/carbon/human/proc/toggle_guarded()
	set name = "Toggle Guarded"
	set category = "RoleUnique.Virtue"

	if(HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
		REMOVE_TRAIT(src, TRAIT_DECEIVING_MEEKNESS, TRAIT_VIRTUE)
	else
		ADD_TRAIT(src, TRAIT_DECEIVING_MEEKNESS, TRAIT_VIRTUE)
	to_chat(src, "I have [HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS) ? "raised" : "lowered"] my guard around others.")

/mob/living/carbon/human/proc/toggle_dual_wielder()
	set name = "Toggle Dual Wielder"
	set category = "RoleUnique.Virtue"

	if(dualwield_processing)
		to_chat(src, span_notice("I must finish my attack first."))
		return

	if(!HAS_TRAIT_FROM(src, TRAIT_DUALWIELDER, TRAIT_VIRTUE))
		ADD_TRAIT(src, TRAIT_DUALWIELDER, TRAIT_VIRTUE)
		to_chat(src, span_notice("I resume dual wielding."))
		return

	REMOVE_TRAIT(src, TRAIT_DUALWIELDER, TRAIT_VIRTUE)
	if(HAS_TRAIT(src, TRAIT_DUALWIELDER))
		to_chat(src, span_notice("My other training still lets me dual wield."))
		return

	dualwield_attack_count = 0
	dualwield_finisher = FALSE
	dualwield_resets_in = 0
	to_chat(src, span_notice("I stop dual wielding."))

/mob/living/carbon/human/proc/toggle_light_steps()
	set name = "Toggle Light Steps"
	set category = "RoleUnique.Virtue"

	if(HAS_TRAIT_FROM(src, TRAIT_LIGHT_STEP, TRAIT_VIRTUE))
		REMOVE_TRAIT(src, TRAIT_LIGHT_STEP, TRAIT_VIRTUE)
	else
		ADD_TRAIT(src, TRAIT_LIGHT_STEP, TRAIT_VIRTUE)
	update_move_intent_slowdown()
	to_chat(src, "I [HAS_TRAIT_FROM(src, TRAIT_LIGHT_STEP, TRAIT_VIRTUE) ? "begin" : "stop"] stepping lightly.")

/mob/living/carbon/human/proc/toggle_keenears()
	set name = "Toggle Keen Ears"
	set category = "RoleUnique.Virtue"

	if(HAS_TRAIT(src, TRAIT_KEENEARS))
		REMOVE_TRAIT(src, TRAIT_KEENEARS, TRAIT_VIRTUE)
	else
		ADD_TRAIT(src, TRAIT_KEENEARS, TRAIT_VIRTUE)
	to_chat(src, span_info("I [HAS_TRAIT(src, TRAIT_KEENEARS) ? "focus in on" : "tune out"] quiet noises."))


// Not actually a virtue, but kept in the category for convenience. Miner-role only. Component handles all of the messaging and logic, this is just a wrapper, basically.
/mob/living/carbon/human/proc/toggle_oresight()
	set name = "Toggle (Ore Sight)"
	set category = "RoleUnique.Virtue"

	var/datum/component/ore_sight/COS = GetComponent(/datum/component/ore_sight)
	if(COS)
		COS.toggle()

/mob/living/carbon/human/proc/range_oresight()
	set name = "Change Range (Ore Sight)"
	set category = "RoleUnique.Virtue"

	var/datum/component/ore_sight/COS = GetComponent(/datum/component/ore_sight)
	if(COS)
		COS.change_range()

/datum/devotion/proc/handle_abyssor_paths(silent = FALSE)
	if(!holder || !patron)
		return

	var/datum/patron/divine/abyssor/A = patron
	var/choice

	// If they already have ink affinity, automatically assign them to the Painter path without asking
	if(HAS_TRAIT(holder, TRAIT_INK_AFFINITY))
		choice = "Path of the Painter (support)"
		if(!silent)
			to_chat(holder, span_boldnotice("Your innate ink affinity draws you onto the Path of the Painter."))
	else
		choice = input(holder, "Choose your studies under the Deepfather:", "Call Of The Deep") as null|anything in list("Path of the Dreamer (offense)", "Path of the Painter (support)")
		if(!choice)
			choice = "Path of the Dreamer (offense)"

	switch(choice)
		if("Path of the Painter (support)")
			grant_paint_miracles(A, silent)
			lock_down_progression()
			ADD_TRAIT(holder, TRAIT_INK_AFFINITY, ROUNDSTART_TRAIT)
		if("Path of the Dreamer (offense)")
			if(!silent)
				to_chat(holder, span_boldnotice("You have chosen the Path of the Dreamer. Your mind sinks under the waves."))
			// Heretics picking path of the dreamer do not get paint affinity, as they might end up fighting church members.
			if(!HAS_TRAIT(holder, TRAIT_HERESIARCH))
				ADD_TRAIT(holder, TRAIT_INK_AFFINITY, ROUNDSTART_TRAIT)
			allocate_standard_miracles(silent)
			lock_down_progression()

/datum/devotion/proc/allocate_standard_miracles(silent = FALSE)
	if(!patron || !holder?.mind)
		return
	if(length(patron.miracles))
		for(var/spell_type in patron.miracles)
			var/required_tier = patron.miracles[spell_type]
			if(required_tier <= level)
				if(holder.mind.has_spell(spell_type))
					continue
				var/obj/effect/proc_holder/spell/newspell = new spell_type
				if(!silent)
					to_chat(holder, span_boldnotice("I have unlocked a new spell: [newspell]"))
				holder.mind.AddSpell(newspell, holder)
				LAZYADD(granted_spells, newspell)

/datum/devotion/proc/lock_down_progression()
	able_to_progress = FALSE

/datum/devotion/proc/grant_paint_miracles(datum/patron/divine/abyssor/A, silent = FALSE)
	if(!length(A.paint_miracles))
		return
	for(var/spell_type in A.paint_miracles)
		var/required_tier = A.paint_miracles[spell_type]
		if(required_tier <= level)
			if(holder.mind.has_spell(spell_type))
				continue
			var/obj/effect/proc_holder/spell/new_paint_spell = new spell_type
			if(!silent)
				to_chat(holder, span_boldnotice("You have unlocked a paint miracle: [new_paint_spell]"))
			holder.mind.AddSpell(new_paint_spell, holder)
			LAZYADD(granted_spells, new_paint_spell)

/**
 * Formats a skill or patron check text string with custom status prefixing.
 *
 * Output format: "[Check Name: Success/Failure] Content"
 *
 * * check_name - The display name of the check (e.g., "Abyssor", "Medical", "Half-Light").
 * * success - Whether the check succeeded (TRUE = greentext "Success", FALSE = redtext "Failure").
 * * content - The body text/flavor text to display inside the notice span.
 */
/proc/skill_check_text(check_name, success = TRUE, content = "")
	var/status_text = success ? "Success" : "Failure"
	var/bracket_text = "\[[check_name]: [status_text]\]"
	var/prefix = success ? span_greentext(bracket_text) : span_redtext(bracket_text)
	return "[prefix] [span_notice(content)]"

#undef PRAYER_DEVOTION_TIME_MULT
#undef PRAYER_DEVOTION_BASE
#undef PRAYER_DEVOTION_SKILL
