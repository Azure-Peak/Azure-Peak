/* ROLL EMOTES */
// Freeform dice, stat rolls and contests. Results show in chat as a coloured token with the
// breakdown in a hover tooltip.
//
// `/mob/proc/emote()` does not split a parameter off the key, so a typed roll like `*5d20/DC15` is
// caught earlier by `try_dice_emote()` in `/mob/proc/check_emote()`. `*dice`, `*stat` and
// `*contested` open the same prompts as their verbs.

#define DICE_SYNTAX_HELP "<b>Typing a roll</b><br>\
	After a star: <b>*d20</b>, <b>*2d6+3</b>, <b>*d20+SPD+SNEAK/DC15</b><br>\
	• <b>2d6</b>: dice and faces, up to [DICE_MAX_COUNT]d[DICE_MAX_SIDES].<br>\
	• <b>+3</b>, <b>-2</b>: a flat bonus.<br>\
	• <b>+STR +PER +INT +CON +WIL +SPD +FOR +CHA</b>: stats.<br>\
	• <b>+ATHLETICS</b>, <b>+SNEAK</b>: skills, by name or a unique start.<br>\
	• <b>/DC15</b>: difficulty to reach. <b>/NOCRIT</b>: no criticals."

/// Sanity caps on a freeform roll, so nobody throws 9999d9999 and floods the chat.
#define DICE_MAX_COUNT 24
#define DICE_MAX_SIDES 100
#define DICE_MAX_BONUS 100
#define DICE_MAX_ADDED 8
/// Most dice a freeform roll writes out one by one in its sum. Beyond this they are added up first.
#define DICE_SUM_MAX_TERMS 6

#define DICE_ROLL_COOLDOWN (2.5 SECONDS)

#define STAT_ROLL_DIE 20

/// A throw only crits if it is at most this rare, so a lone d6 or a d2 never does.
#define CRIT_MAX_ODDS STAT_ROLL_DIE

/// The higher of willpower and fortune.
#define STAT_CHARISMA "charisma"

/// The values double as the `key` of the matching stat roll emote.
GLOBAL_LIST_INIT(rollable_stats, list(
	"Strength" = STAT_STRENGTH,
	"Perception" = STAT_PERCEPTION,
	"Intelligence" = STAT_INTELLIGENCE,
	"Constitution" = STAT_CONSTITUTION,
	"Willpower" = STAT_WILLPOWER,
	"Speed" = STAT_SPEED,
	"Fortune" = STAT_FORTUNE,
	"Charisma" = STAT_CHARISMA,
))

GLOBAL_LIST_INIT(rollable_stats_by_key, list(
	STAT_STRENGTH,
	STAT_PERCEPTION,
	STAT_INTELLIGENCE,
	STAT_CONSTITUTION,
	STAT_WILLPOWER,
	STAT_SPEED,
	STAT_FORTUNE,
	STAT_CHARISMA,
))

///////////////////////////////// SHARED //////////////////////////////////

/mob/living/proc/resolve_stat_key(stat_key)
	// We compare willpower and fortune and use the highest. Not the best way to handle charisma
	// actions, may be subject to change in the future.
	if(stat_key == STAT_CHARISMA)
		return (get_stat(STAT_WILLPOWER) > get_stat(STAT_FORTUNE)) ? STAT_WILLPOWER : STAT_FORTUNE
	return stat_key

/mob/living/proc/can_roll_dice()
	if(stat)
		return FALSE
	if(world.time < next_emote)
		return FALSE
	if(HAS_TRAIT(src, TRAIT_EMOTEMUTE))
		return FALSE
	if(client && (client.prefs.muted & MUTE_IC))
		to_chat(src, span_warning("I cannot send IC messages. (muted)"))
		return FALSE
	return TRUE

/proc/stat_span(stat_key, str)
	switch(stat_key)
		if(STAT_STRENGTH)
			return span_ravox_plain(str)
		if(STAT_PERCEPTION)
			return span_dendor_plain(str)
		if(STAT_INTELLIGENCE)
			return span_noc_plain(str)
		if(STAT_WILLPOWER)
			return span_graggar_plain(str)
		if(STAT_CONSTITUTION)
			return span_malum_plain(str)
		if(STAT_SPEED)
			return span_matthios_plain(str)
		if(STAT_FORTUNE)
			return span_xylix_plain(str)
		if(STAT_CHARISMA)
			return span_baotha_plain(str)
	return span_xylix_plain(str)

/// Colours roll text by outcome: `TRUE` success (Astrata), `FALSE` failure (Zizo), `null` neutral (Xylix).
/proc/roll_outcome_span(outcome, str)
	if(isnull(outcome))
		return span_xylix_plain(str)
	return outcome ? span_astrata_plain(str) : span_zizo_plain(str)

/// `TRUE` if every die came up its highest face, `FALSE` if every die came up a 1, else `null`.
/proc/natural_crit(list/faces, sides)
	if(!length(faces) || (sides ** length(faces)) < CRIT_MAX_ODDS)
		return null
	var/highest = TRUE
	var/lowest = TRUE
	for(var/face in faces)
		if(face != sides)
			highest = FALSE
		if(face != 1)
			lowest = FALSE
	if(highest)
		return TRUE
	if(lowest)
		return FALSE
	return null

/proc/roll_label_span(outcome, crit, str)
	if(isnull(crit))
		return roll_outcome_span(outcome, str)
	return crit ? span_astrata(str) : span_zizo(str)

/// For stat rolls in chat, where it reads as a verb: "Name CRITICALLY FAILS and ...".
/proc/crit_label(crit)
	return crit ? "CRITICALLY SUCCEEDS" : "CRITICALLY FAILS"

/// For the hover tooltip.
/proc/crit_footer(crit)
	return "<br>" + roll_label_span(crit, crit, crit ? "Critical Success" : "Critical Failure")

/proc/roll_tooltip(outcome, headline, list/rows)
	var/body = jointext(rows, "<br>")
	if(headline)
		return roll_outcome_span(outcome, "<b>[headline]</b>") + "<br>" + body
	return body

/proc/roll_token(outcome, label, tooltip)
	return SPAN_TOOLTIP_DANGEROUS_HTML(tooltip, roll_outcome_span(outcome, "<b>[label]</b>"))

/**
	* A token whose tooltip draws the dice, so `tooltip` should not list them again.
	* * dice - one list of faces per throw: one throw for a plain roll, one per side in a contest.
	* * sides - faces per die, or a list with one per throw.
	* * throw_labels, throw_footers, throw_stats, throw_outcomes - optional, one per throw.
	* Labels and footers may carry markup, so anything player-chosen in them must be encoded first.
	*/
/proc/roll_dice_token(outcome, label, tooltip, list/dice, sides, list/throw_labels, list/throw_outcomes, list/throw_stats, list/throw_footers, crit)
	var/outcome_class = isnull(outcome) ? "neutral" : (outcome ? "good" : "bad")
	var/list/throws = list()
	for(var/list/throw_faces in dice)
		throws += jointext(throw_faces, "-")
	// `|` is what the interface splits on, so it cannot be allowed inside a label.
	var/list/safe_labels = list()
	for(var/throw_label in throw_labels)
		safe_labels += replacetext("[throw_label]", "|", "")
	var/list/safe_footers = list()
	for(var/throw_footer in throw_footers)
		safe_footers += replacetext("[throw_footer]", "|", "")
	var/list/outcome_classes = list()
	for(var/i in 1 to length(throw_outcomes))
		var/throw_outcome = throw_outcomes[i]
		outcome_classes += isnull(throw_outcome) ? "neutral" : (throw_outcome ? "good" : "bad")
	return "<span data-component=\"RollTooltip\" data-html=\"[html_encode(tooltip)]\" data-dice=\"[html_encode(jointext(throws, "|"))]\" data-labels=\"[html_encode(jointext(safe_labels, "|"))]\" data-sides=\"[islist(sides) ? jointext(sides, "|") : sides]\" data-outcome=\"[outcome_class]\" data-outcomes=\"[jointext(outcome_classes, "|")]\" data-stats=\"[html_encode(jointext(throw_stats || list(), "|"))]\" data-footers=\"[html_encode(jointext(safe_footers, "|"))]\" class=\"tooltip\">[roll_label_span(outcome, crit, "<b>[label]</b>")]</span>"

/// `chat_message` may carry HTML. `runechat` must be plain text, since runechat is maptext.
/mob/living/proc/announce_roll(chat_message, runechat, show_name = TRUE)
	var/atom/movable/emotelocation = src
	var/mob/living/carbon/human/human = ishuman(src) ? src : null

	// A headless dullahan speaks from whichever half is doing the looking.
	if(isdullahan(src))
		var/datum/species/dullahan/dullahan = human.dna.species
		var/obj/item/organ/dullahan_vision/vision = human.getorganslot(ORGAN_SLOT_HUD)
		if(dullahan.headless && vision.viewing_head)
			emotelocation = dullahan.my_head

	var/styled_name = "<b>[emotelocation]</b>"
	if(human?.voice_color)
		var/color_to_use = human.voicecolor_override || human.voice_color
		styled_name = "<span style='color:[color_to_use];text-shadow:-1px -1px 0 #000,1px -1px 0 #000,-1px 1px 0 #000,1px 1px 0 #000;'><b>[emotelocation]</b></span>"

	// The tooltip's attributes are encoded, so no `>` turns up inside a tag.
	var/static/regex/html_tag = regex(@"<[^>]*>", "g")
	var/log_text = strip_html_simple(UNLINT(html_decode(html_tag.Replace(chat_message, ""))))
	log_message(log_text, LOG_EMOTE)
	emotelocation.visible_message(show_name ? "[styled_name] [chat_message]" : chat_message, runechat_message = runechat, log_seen = SEEN_LOG_EMOTE, log_seen_msg = log_text)

///////////////////////////////// ROLL DICE EMOTE //////////////////////////////////

/mob/living/carbon/human/verb/roll_dice()
	set name = "Roll Dice"
	set desc = "Throw dice, optionally with a stat added and against a difficulty. Typing *2d10+STR/DC15 does the same."
	set category = "Emotes.Rolling"

	if(!can_roll_dice())
		return

	var/list/parsed = tgui_dice_builder(src, "Xylix's Dice Box", allow_difficulty = TRUE)
	if(!parsed)
		return

	announce_dice_roll(parsed)
	next_emote = world.time + DICE_ROLL_COOLDOWN

/// Anything that begins like a roll is ours, right or wrong, so a typo gets the syntax help rather
/// than being spoken as a custom emote.
/mob/proc/try_dice_emote(text)
	return FALSE

/mob/living/carbon/human/try_dice_emote(text)
	var/static/regex/dice_shape = regex(@"^\s*\d*\s*d\s*\d", "i")
	if(!dice_shape.Find(text))
		return FALSE
	if(!can_roll_dice())
		return TRUE
	if(do_dice_roll(text))
		next_emote = world.time + DICE_ROLL_COOLDOWN
	return TRUE

GLOBAL_LIST_INIT(dice_stat_names, list(
	"str" = STAT_STRENGTH,
	"strength" = STAT_STRENGTH,
	"per" = STAT_PERCEPTION,
	"perception" = STAT_PERCEPTION,
	"int" = STAT_INTELLIGENCE,
	"intelligence" = STAT_INTELLIGENCE,
	"con" = STAT_CONSTITUTION,
	"constitution" = STAT_CONSTITUTION,
	"wil" = STAT_WILLPOWER,
	"will" = STAT_WILLPOWER,
	"willpower" = STAT_WILLPOWER,
	"spd" = STAT_SPEED,
	"speed" = STAT_SPEED,
	"for" = STAT_FORTUNE,
	"fortune" = STAT_FORTUNE,
	"cha" = STAT_CHARISMA,
	"charisma" = STAT_CHARISMA,
))

/// Built on first use, since the skills only exist once SSskills is up.
/proc/dice_skill_names()
	var/static/list/names
	if(!length(names))
		names = list()
		for(var/skill_type in SSskills.all_skills)
			var/datum/skill/skill = SSskills.all_skills[skill_type]
			names[replacetext(replacetext(LOWER_TEXT(skill.name), " ", ""), "&", "")] = skill_type
	return names

/// Returns `list("count", "sides", "bonus", "stats", "skills", "dc", "crits")`, or null after telling
/// `src` what was wrong.
/mob/living/proc/parse_dice_expression(expression)
	var/static/regex/dice_expression = regex(@"^(\d*)d(\d+)((?:[+-](?:\d+|[a-z]+))*)(?:/?(?:dc)?(\d+))?(/?nocrits?)?$", "i")
	var/static/regex/dice_modifier = regex(@"([+-])(\d+|[a-z]+)", "g")
	var/cleaned = replacetext(LOWER_TEXT(expression), " ", "")

	if(!dice_expression.Find(cleaned))
		to_chat(src, span_warning("That is not a roll I know how to make."))
		to_chat(src, span_notice(DICE_SYNTAX_HELP))
		return null

	var/count = text2num(dice_expression.group[1]) || 1
	var/sides = text2num(dice_expression.group[2])
	var/modifiers = dice_expression.group[3]
	// Null when omitted, which tells "no difficulty" from "a difficulty of zero".
	var/dc = text2num(dice_expression.group[4])
	var/crits = !dice_expression.group[5]

	var/bonus = 0
	var/list/stats = list()
	var/list/skills = list()
	// The regex is shared, and an early return below would leave the next roll starting mid-string.
	dice_modifier.next = 1
	while(dice_modifier.Find(modifiers))
		var/sign = dice_modifier.group[1] == "-" ? -1 : 1
		var/term = dice_modifier.group[2]
		var/term_value = text2num(term)
		if(!isnull(term_value))
			bonus += sign * term_value
			continue
		if(sign < 0)
			to_chat(src, span_warning("A stat or skill can be added to a roll, not taken away."))
			return null
		var/stat = GLOB.dice_stat_names[term]
		if(stat)
			if(!can_add_roll_stat(stat, stats))
				return null
			stats += stat
			continue
		var/list/skill_names = dice_skill_names()
		var/list/matches = list()
		if(skill_names[term])
			matches += skill_names[term]
		else
			for(var/skill_name in skill_names)
				if(findtext(skill_name, term) == 1)
					matches += skill_names[skill_name]
		if(length(matches) > 1)
			var/list/match_names = list()
			for(var/skill_type in matches)
				var/datum/skill/match = SSskills.all_skills[skill_type]
				match_names += match.name
			to_chat(src, span_warning("'[html_encode(term)]' could be [english_list(match_names, and_text = " or ")]."))
			return null
		if(!length(matches))
			to_chat(src, span_warning("I do not know of any stat or skill called '[html_encode(term)]'."))
			to_chat(src, span_notice(DICE_SYNTAX_HELP))
			return null
		if(matches[1] in skills)
			var/datum/skill/repeated = SSskills.all_skills[matches[1]]
			to_chat(src, span_warning("[repeated.name] is already added to that roll."))
			return null
		skills += matches[1]

	if(length(stats) + length(skills) > DICE_MAX_ADDED)
		to_chat(src, span_warning("A roll takes at most [DICE_MAX_ADDED] stats and skills."))
		return null
	if(count > DICE_MAX_COUNT)
		to_chat(src, span_warning("I cannot throw more than [DICE_MAX_COUNT] dice at once."))
		return null
	if(sides < 2 || sides > DICE_MAX_SIDES)
		to_chat(src, span_warning("A die has between 2 and [DICE_MAX_SIDES] faces."))
		return null
	if(abs(bonus) > DICE_MAX_BONUS)
		to_chat(src, span_warning("That bonus is beyond reckoning."))
		return null
	return list("count" = count, "sides" = sides, "bonus" = bonus, "stats" = stats, "skills" = skills, "dc" = dc, "crits" = crits)

/// CHA reads WIL or FOR, so it is checked by the stat actually read to keep either from counting twice.
/mob/living/proc/can_add_roll_stat(stat, list/stats)
	if(stat in stats)
		to_chat(src, span_warning("[stat_code(stat)] is already added to that roll."))
		return FALSE
	var/resolved = resolve_stat_key(stat)
	for(var/other in stats)
		if(resolve_stat_key(other) == resolved)
			to_chat(src, span_warning("[stat_code(stat)] and [stat_code(other)] would both add your [resolved]."))
			return FALSE
	return TRUE

/// Rebuilt from parsed numbers rather than echoed back, so no markup can be smuggled in.
/proc/dice_expression_string(list/parsed)
	var/dice_string = "[parsed["count"]]d[parsed["sides"]]"
	for(var/stat in parsed["stats"])
		dice_string += "+[stat_code(stat)]"
	for(var/skill_type in parsed["skills"])
		var/datum/skill/skill = SSskills.all_skills[skill_type]
		dice_string += "+[skill.name]"
	if(parsed["bonus"])
		dice_string += signed_number(parsed["bonus"])
	return dice_string

/proc/stat_code(stat_key)
	return (stat_key == STAT_SPEED) ? "SPD" : uppertext(copytext(stat_key, 1, 4))

/// Returns `list("faces", "sides", "total", "stat", "header", "terms", "trait_breakdown", "crit")`,
/// `stat` being set only when exactly one stat is added, since it colours the dice.
/mob/living/proc/throw_dice(list/parsed)
	var/count = parsed["count"]
	var/sides = parsed["sides"]
	var/bonus = parsed["bonus"]
	var/list/stats = parsed["stats"]

	// Stat rolls never come through here, so only custom dice rattle.
	playsound(src, 'sound/effects/dice_roll.ogg', 50, TRUE)
	var/list/faces = list()
	var/dice_total = 0
	for(var/i in 1 to count)
		var/face = rand(1, sides)
		faces += face
		dice_total += face

	var/header = "<b>[count]D[sides]</b>"
	var/list/modifiers = list()
	// Per stat, since a header only names its traits when there is a single one.
	var/list/breakdowns = list()
	for(var/stat in stats)
		var/stat_value = get_stat(resolve_stat_key(stat))
		var/list/stat_traits = get_roll_trait_sources(stat)
		header += "<br>" + stat_header(stat, stat_value, stat_traits)
		modifiers += stat_value
		modifiers += trait_total(stat_traits)
		var/breakdown = stat_trait_breakdown(stat_traits)
		if(breakdown)
			breakdowns += "[stat_code(stat)]: [breakdown]"
	for(var/skill_type in parsed["skills"])
		var/datum/skill/skill = SSskills.all_skills[skill_type]
		var/skill_value = get_skill_level(skill_type)
		header += "<br>[skill.name] <b>[skill_value]</b>"
		modifiers += skill_value
	if(bonus)
		header += "<br>Bonus <b>[signed_number(bonus)]</b>"
	modifiers += bonus

	// Zero terms are left out, so the sum never opens on a lone zero.
	var/total = dice_total
	var/list/terms = list()
	for(var/modifier in modifiers)
		total += modifier
		if(modifier)
			terms += modifier
	terms += (count > DICE_SUM_MAX_TERMS) ? list(dice_total) : faces

	return list(
		"faces" = faces,
		"sides" = sides,
		"total" = total,
		"stat" = (length(stats) == 1) ? stats[1] : null,
		"header" = header,
		"terms" = terms,
		"trait_breakdown" = length(breakdowns) ? jointext(breakdowns, "<br>") : null,
		"crit" = (parsed["crits"] == FALSE) ? null : natural_crit(faces, sides),
	)

/mob/living/proc/do_dice_roll(expression)
	var/list/parsed = parse_dice_expression(expression)
	if(!parsed)
		return FALSE
	announce_dice_roll(parsed)
	return TRUE

/mob/living/proc/announce_dice_roll(list/parsed)
	var/list/side = throw_dice(parsed)
	var/dc = parsed["dc"]
	var/total = side["total"]
	var/crit = side["crit"]
	var/dice_string = dice_expression_string(parsed)

	// Neutral without a difficulty. A critical decides a difficulty on its own.
	var/outcome = null
	if(!isnull(dc))
		outcome = isnull(crit) ? (total >= dc) : crit

	var/footer = roll_sum(outcome, side["terms"])
	if(!isnull(dc))
		footer += "<br>Needs [dc] or more"
	if(!isnull(crit))
		footer += crit_footer(crit)
	var/tooltip = side["trait_breakdown"] || ""

	var/verdict = ""
	var/runechat_verdict = ""
	if(!isnull(crit))
		var/crit_text = crit ? "Critical Success" : "Critical Failure"
		verdict = " — " + roll_label_span(crit, crit, "<b>[crit_text]!</b>")
		runechat_verdict = " — [LOWER_TEXT(crit_text)]"
	else if(!isnull(outcome))
		verdict = " — " + roll_outcome_span(outcome, outcome ? "<b>Success!</b>" : "<b>Failure!</b>")
		runechat_verdict = outcome ? " — success" : " — failure"

	var/list/throw_stats = side["stat"] ? list(side["stat"]) : null
	announce_roll("rolls [roll_dice_token(outcome, "[dice_string] = [total]", tooltip, list(side["faces"]), side["sides"], list(side["header"]), throw_stats = throw_stats, throw_footers = list(footer), crit = crit)][verdict]", "rolls [dice_string] for [total][runechat_verdict]")

/datum/emote/living/roll_dice_emote
	key = "dice"
	mob_type_allowed_typecache = /mob/living/carbon/human

/datum/emote/living/roll_dice_emote/run_emote(mob/user, params, type_override, intentional = FALSE)
	. = ..()
	if(!.)
		return
	var/mob/living/carbon/human/human = user
	human.roll_dice()

/datum/dice_builder_prompt
	var/title
	var/allow_difficulty
	/// In the shape `parse_dice_expression()` returns.
	var/list/result
	var/closed = FALSE
	var/datum/ui_state/state

/datum/dice_builder_prompt/New(mob/user, title, allow_difficulty, ui_state)
	src.title = title
	src.allow_difficulty = allow_difficulty
	src.state = ui_state

/datum/dice_builder_prompt/Destroy(force, ...)
	SStgui.close_uis(src)
	state = null
	return ..()

/datum/dice_builder_prompt/proc/wait()
	while(!closed && !QDELETED(src))
		stoplag(1)

/datum/dice_builder_prompt/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "DiceBuilder")
		ui.open()

/datum/dice_builder_prompt/ui_close(mob/user)
	. = ..()
	closed = TRUE

/datum/dice_builder_prompt/ui_state(mob/user)
	return state

/datum/dice_builder_prompt/ui_static_data(mob/user)
	var/list/stats = list()
	for(var/stat_name in GLOB.rollable_stats)
		stats += list(list("name" = stat_name, "key" = GLOB.rollable_stats[stat_name], "code" = stat_code(GLOB.rollable_stats[stat_name])))
	var/list/skills = list()
	for(var/skill_type in SSskills.all_skills)
		var/datum/skill/skill = SSskills.all_skills[skill_type]
		skills += list(list("name" = skill.name, "path" = "[skill_type]"))
	return list(
		"title" = title,
		"allowDifficulty" = allow_difficulty,
		"stats" = stats,
		"skills" = skills,
		"maxCount" = DICE_MAX_COUNT,
		"maxSides" = DICE_MAX_SIDES,
		"maxBonus" = DICE_MAX_BONUS,
		"maxAdded" = DICE_MAX_ADDED,
	)

/datum/dice_builder_prompt/ui_act(action, list/params)
	. = ..()
	if(.)
		return
	switch(action)
		if("roll")
			var/count = text2num(params["count"])
			var/sides = text2num(params["sides"])
			var/bonus = text2num(params["bonus"])
			var/dc = allow_difficulty ? text2num(params["dc"]) : null
			if(isnull(count) || isnull(sides) || isnull(bonus))
				return
			if(round(count) != count || round(sides) != sides || round(bonus) != bonus || (!isnull(dc) && round(dc) != dc))
				return
			if(count < 1 || count > DICE_MAX_COUNT || sides < 2 || sides > DICE_MAX_SIDES || abs(bonus) > DICE_MAX_BONUS)
				return
			var/mob/living/roller = usr
			if(!istype(roller))
				return
			var/list/stats = list()
			for(var/stat in islist(params["stats"]) ? params["stats"] : list())
				if(!(stat in GLOB.rollable_stats_by_key) || !roller.can_add_roll_stat(stat, stats))
					return
				stats += stat
			var/list/skills = list()
			for(var/skill_path in islist(params["skills"]) ? params["skills"] : list())
				var/skill = text2path(skill_path)
				if(!SSskills.all_skills[skill] || (skill in skills))
					return
				skills += skill
			if(length(stats) + length(skills) > DICE_MAX_ADDED)
				return
			// Anything but an outright no leaves criticals on.
			var/crits = !(params["crits"] in list(0, "0", "false"))
			result = list("count" = count, "sides" = sides, "bonus" = bonus, "stats" = stats, "skills" = skills, "dc" = dc, "crits" = crits)
			closed = TRUE
			SStgui.close_uis(src)
			return TRUE
		if("cancel")
			closed = TRUE
			SStgui.close_uis(src)
			return TRUE

/proc/tgui_dice_builder(mob/user, title = "Roll Dice", allow_difficulty = TRUE)
	if(isnull(user?.client))
		return null
	var/datum/dice_builder_prompt/prompt = new(user, title, allow_difficulty, GLOB.tgui_always_state)
	prompt.ui_interact(user)
	prompt.wait()
	if(prompt)
		. = prompt.result
		qdel(prompt)

///////////////////////////////// STAT ROLL //////////////////////////////////

/datum/emote/living/stat_roll
	var/delay = 2.5 SECONDS
	var/list/attempt_message_list
	var/list/success_message_list
	var/list/failure_message_list
	var/list/crit_success_message_list
	var/list/crit_failure_message_list

	/// Trait to difficulty class change. -1 lowers the difficulty, adding a point to the roll.
	var/list/modifiers_list = list()

/datum/emote/living/stat_roll/proc/get_trait_sources(mob/living/rolling)
	var/list/sources = list()
	for(var/trait_key in modifiers_list)
		if(HAS_TRAIT(rolling, trait_key))
			// Lowering the difficulty raises the roll.
			sources[trait_key] = -modifiers_list[trait_key]
	return sources

/mob/living/proc/get_roll_trait_sources(stat_key)
	for(var/datum/emote/living/stat_roll/roller in GLOB.emote_list[stat_key])
		return roller.get_trait_sources(src)
	return list()

/datum/emote/living/stat_roll/run_emote(mob/user, params, type_override, intentional = FALSE)
	. = ..()
	if(!.)
		return

	var/mob/living/living = user
	// Set before the sleep, or the roll can be spammed during it.
	living.next_emote = world.time + delay
	sleep(delay)

	// A shorthand subtype such as `*cha` has its shorthand as `key`.
	var/stat_key = GLOB.dice_stat_names[key] || key
	var/rolled_stat = living.resolve_stat_key(stat_key)

	// 5% per stat point, matching `/mob/living/proc/stat_roll()`: 10 is an even chance.
	var/stat_value = living.get_stat(rolled_stat)
	var/list/trait_sources = get_trait_sources(living)
	var/trait_effect = trait_total(trait_sources)
	var/die = rand(1, STAT_ROLL_DIE)
	var/total = die + stat_value + trait_effect
	var/crit = natural_crit(list(die), STAT_ROLL_DIE)
	var/success = isnull(crit) ? (total > STAT_ROLL_DIE) : crit

	var/header = stat_header(rolled_stat, stat_value, trait_sources)
	var/footer = roll_sum(success, list(stat_value, trait_effect, die)) + "<br>Needs over [STAT_ROLL_DIE]"
	if(!isnull(crit))
		footer += crit_footer(crit)
	// Several traits only show as a total under the stat, so name them here.
	var/tooltip = stat_trait_breakdown(trait_sources) || ""
	var/verdict = !isnull(crit) ? crit_label(crit) : (success ? "succeeds" : "fails")
	var/token = roll_dice_token(success, verdict, tooltip, list(list(die)), STAT_ROLL_DIE, list(header), throw_stats = list(stat_key), throw_footers = list(footer), crit = crit)
	var/list/flavour_list = success ? success_message_list : failure_message_list
	if(!isnull(crit))
		flavour_list = (crit ? crit_success_message_list : crit_failure_message_list) || flavour_list
	var/flavour = replace_pronoun(user, pick(flavour_list))

	living.announce_roll("[token] and [flavour]", show_runechat ? "[verdict] and [flavour]" : null)

/datum/emote/living/stat_roll/select_message_type(mob/user, msg, intentional)
	return pick(attempt_message_list)

/mob/living/carbon/human/verb/emote_stat_roll()
	set name = "Roll Stat"
	set desc = "Roll one of your stats with traits taken into account."
	set category = "Emotes.Rolling"

	if(!can_roll_dice())
		return

	new /datum/roll_chat_prompt(src, "Which stat will you roll?", GLOB.rollable_stats, CALLBACK(src, PROC_REF(on_stat_roll_choice)), 1 MINUTES)

/mob/living/carbon/human/proc/on_stat_roll_choice(choice)
	if(can_roll_dice())
		emote(GLOB.rollable_stats[choice], intentional = TRUE)

/datum/emote/living/stat_pick_emote
	key = "stat"
	mob_type_allowed_typecache = /mob/living/carbon/human

/datum/emote/living/stat_pick_emote/run_emote(mob/user, params, type_override, intentional = FALSE)
	. = ..()
	if(!.)
		return
	var/mob/living/carbon/human/human = user
	human.emote_stat_roll()

/datum/emote/living/stat_roll/strength
	key = STAT_STRENGTH
	key_third_person = "str"
	modifiers_list = list(
		TRAIT_BIGGUY = -1,
		TRAIT_STRENGTH_UNCAPPED = -1,
		TRAIT_STRONG_GRABBER = -1,
		TRAIT_CURSE_GRAGGAR = 2,
		TRAIT_CURSE_RAVOX = 2,
	)

	attempt_message_list = list(
		"tests their strength...",
		"puts their back into it...",
		"begins to flex...",
	)

	success_message_list = list(
		"is brimming with power!",
		"is strong as blacksteel!",
		"shows off their muscle!",
	)

	failure_message_list = list(
		"is a little wet noodle...",
		"would lose in an arm wrestling match against a rous...",
		"ate too many psybuns...",
	)

	crit_success_message_list = list(
		"makes Ravox proud!",
	)

	crit_failure_message_list = list(
		"is limp like a pintle!",
	)

/// Preserved so `*str`/`*strength` keep a dedicated command-panel verb, same as every other stat roll.
/mob/living/carbon/human/verb/emote_strength_roll()
	set name = "Roll Strength"
	set category = "Emotes"

	emote(STAT_STRENGTH, intentional = TRUE)

/datum/emote/living/stat_roll/perception
	key = STAT_PERCEPTION
	key_third_person = "per"
	modifiers_list = list(
		TRAIT_KEENEARS = -1,
		TRAIT_COMBAT_AWARE = -1,
		TRAIT_PERFECT_TRACKER = -1,
		TRAIT_DEAF = 1,
		TRAIT_NEARSIGHT = 1,
		TRAIT_CYCLOPS_LEFT = 1,
		TRAIT_CYCLOPS_RIGHT = 1,
		TRAIT_BLIND = 2,
		TRAIT_CURSE_DENDOR = 2,
	)

	attempt_message_list = list(
		"takes a good, long look...",
		"focuses in...",
		"squints...",
	)

	success_message_list = list(
		"has eyes like a zad!",
		"sees what others don't!",
		"doesn't need spectacles!",
	)

	failure_message_list = list(
		"is totally oblivious...",
		"has cataracts in their eyes...",
		"is blind...",
	)

	crit_success_message_list = list(
		"sees through Dendor's thickest brush!",
	)

	crit_failure_message_list = list(
		"is lost in the fog!",
	)

/mob/living/carbon/human/verb/emote_perception_roll()
	set name = "Roll Perception"
	set category = "Emotes"

	emote(STAT_PERCEPTION, intentional = TRUE)

/datum/emote/living/stat_roll/intelligence
	key = STAT_INTELLIGENCE
	key_third_person = "int"
	modifiers_list = list(
		TRAIT_INTELLECTUAL = -1,
		TRAIT_ARCYNE = -1,
		TRAIT_SENTINELOFWITS = -1,
		TRAIT_DUMB = 1,
		TRAIT_SIMPLESPEECH = 1,
		TRAIT_CURSE_ZIZO = 2,
		TRAIT_CURSE_NOC = 2,
	)

	attempt_message_list = list(
		"thinks hard...",
		"furrows their brows...",
		"rubs their chin...",
	)

	success_message_list = list(
		"is a genius!",
		"has a mind sharp as a whip!",
		"knows what they're doing!",
	)

	failure_message_list = list(
		"is as dumb as a rock...",
		"has an empty head...",
		"couldn't put 2 and 2 together...",
	)

	crit_success_message_list = list(
		"knows Noc's deepest secret!",
	)

	crit_failure_message_list = list(
		"is the village eejit!",
	)

/mob/living/carbon/human/verb/emote_intelligence_roll()
	set name = "Roll Intelligence"
	set category = "Emotes"

	emote(STAT_INTELLIGENCE, intentional = TRUE)

/datum/emote/living/stat_roll/constitution
	key = STAT_CONSTITUTION
	key_third_person = "con"
	modifiers_list = list(
		TRAIT_NOPAIN = -1,
		TRAIT_NOPAINSTUN = -1,
		TRAIT_CRITICAL_RESISTANCE = -1,
		TRAIT_BLOOD_RESISTANCE = -1,
		TRAIT_CRITICAL_WEAKNESS = 1,
		TRAIT_CURSE_NECRA = 2,
		TRAIT_CURSE_MALUM = 2,
	)

	attempt_message_list = list(
		"tests their toughness...",
		"braces for impact...",
		"prepares to endure...",
	)

	success_message_list = list(
		"doesn't even flinch!",
		"is solid as an oak!",
		"is one tough nut to crack!",
	)

	failure_message_list = list(
		"has paper skin...",
		"would be torn to shreds by a light breeze...",
		"has a glass jaw...",
	)

	crit_success_message_list = list(
		"is truly robust!",
	)

	crit_failure_message_list = list(
		"instantly loses!",
	)

/mob/living/carbon/human/verb/emote_constitution_roll()
	set name = "Roll Constitution"
	set category = "Emotes"

	emote(STAT_CONSTITUTION, intentional = TRUE)

/datum/emote/living/stat_roll/willpower
	key = STAT_WILLPOWER
	key_third_person = "wil"
	modifiers_list = list(
		TRAIT_FEARLESS = -1,
		TRAIT_PSYDONITE = -1,
		TRAIT_STEELHEARTED = -1,
		TRAIT_EORAN_CALM = -1,
		TRAIT_PSYCHOSIS = 1,
		TRAIT_CURSE_GRAGGAR = 2,
	)

	attempt_message_list = list(
		"tests their willpower...",
		"gathers their courage...",
		"prepares to use their determination...",
	)

	success_message_list = list(
		"proves mighty!",
		"never gives up!",
		"persists through anything!",
	)

	failure_message_list = list(
		"is a weak willed chicken...",
		"gives up trying...",
		"faints when they get a splinter...",
	)

	crit_success_message_list = list(
		"ENDURES!!",
	)

	crit_failure_message_list = list(
		"folds like wet parchment!",
	)

/mob/living/carbon/human/verb/emote_willpower_roll()
	set name = "Roll Willpower"
	set category = "Emotes"

	emote(STAT_WILLPOWER, intentional = TRUE)

/datum/emote/living/stat_roll/speed
	key = STAT_SPEED
	key_third_person = "spd"
	modifiers_list = list(
		TRAIT_LEAPER = -1,
		TRAIT_LIGHT_STEP = -1,
		TRAIT_IGNORESLOWDOWN = -1,
		TRAIT_DODGEEXPERT = -1,
		TRAIT_ARMOR_NOSPDCAP = -1,
		TRAIT_CLUMSY = 1,
		TRAIT_PARALYSIS_L_LEG = 1,
		TRAIT_PARALYSIS_R_LEG = 1,
		TRAIT_NORUN = 2,
		TRAIT_CURSE_MATTHIOS = 2,
	)

	attempt_message_list = list(
		"prepares their moves...",
		"starts to get limber...",
		"tries to get speedy...",
	)

	success_message_list = list(
		"is in perfect control!",
		"is as agile as a cabbit!",
		"is very flexible!",
	)

	failure_message_list = list(
		"has two left feet...",
		"trips over themselves...",
		"is slower than a leech...",
	)

	crit_success_message_list = list(
		"steals a zenny off Matthios!",
	)

	crit_failure_message_list = list(
		"is slow like the jester!",
	)

/mob/living/carbon/human/verb/emote_speed_roll()
	set name = "Roll Speed"
	set category = "Emotes"

	emote(STAT_SPEED, intentional = TRUE)

/datum/emote/living/stat_roll/fortune
	key = STAT_FORTUNE
	key_third_person = "for"
	modifiers_list = list(
		TRAIT_XYLIX_DEVOTEE = -1,
		TRAIT_CURSE_XYLIX = 2,
	)

	attempt_message_list = list(
		"tries their fortune...",
		"takes a chance...",
		"prepares to gamble...",
	)

	success_message_list = list(
		"could make an arrow turn around and climb back into the bow!",
		"has a cabbit's paw in their pocket!",
		"persists through pure luck!",
	)

	failure_message_list = list(
		"realizes the game was rigged from the start...",
		"gets dealt a bad hand...",
		"has the odds stacked against them...",
	)

	crit_success_message_list = list(
		"pleases Xylix!",
	)

	crit_failure_message_list = list(
		"offends Xylix!",
	)

/mob/living/carbon/human/verb/emote_fortune_roll()
	set name = "Roll Fortune"
	set category = "Emotes"

	emote(STAT_FORTUNE, intentional = TRUE)

/datum/emote/living/stat_roll/charisma
	key = STAT_CHARISMA
	key_third_person = "chr"
	modifiers_list = list(
		TRAIT_BEAUTIFUL = -1,
		TRAIT_BEAUTIFUL_UNCANNY = -1,
		TRAIT_EMPATH = -1,
		TRAIT_GOODLOVER = -1,
		TRAIT_INSPIRING_MUSICIAN = -1,
		TRAIT_CICERONE = -1,
		TRAIT_NOBLE = -1,
		TRAIT_EORAN_SERENE = -1,
		TRAIT_UNSEEMLY = 1,
		TRAIT_ANNOYINGVOICE = 1,
		TRAIT_MISSING_NOSE = 1,
		TRAIT_DISFIGURED = 2,
		TRAIT_LEPROSY = 2,
		TRAIT_CURSE_BAOTHA = 2,
	)

	attempt_message_list = list(
		"tries to maintain their composure...",
		"attempts to appear impressive...",
		"starts contemplating their next move...",
	)

	success_message_list = list(
		"is brimming with self-confidence!",
		"has a true poker face!",
		"is the first crack in the sheer face of god, from them it will spread!",
	)

	failure_message_list = list(
		"is brimming with self-doubt...",
		"can't quite sell it...",
		"is holding it together with string and prayer...",
	)

	crit_success_message_list = list(
		"could woo Baotha!",
	)

	crit_failure_message_list = list(
		"makes everything worse by their pure existence.",
	)

/datum/emote/living/stat_roll/charisma/short
	key = "cha"
	key_third_person = "char"

/mob/living/carbon/human/verb/emote_charisma_roll()
	set name = "Roll Charisma"
	set category = "Emotes"

	emote(STAT_CHARISMA, intentional = TRUE)

///////////////////////////////// CONTESTED ROLL //////////////////////////////////

/// Chat links in place of a window, like ghost role polls. Fires `callback` once with the option
/// clicked, or null for Decline, and lapses silently after `timeout`.
/datum/roll_chat_prompt
	var/id
	var/mob/user
	var/list/options
	var/decline
	var/answered = FALSE
	var/datum/callback/callback

/datum/roll_chat_prompt/New(mob/user, question, list/options, datum/callback/callback, timeout = 2 MINUTES, decline = FALSE)
	src.user = user
	src.options = options
	src.callback = callback
	src.decline = decline
	id = "[++GLOB.roll_chat_prompts.next_id]"
	GLOB.roll_chat_prompts.open[id] = src
	// Everyone the callback names goes with the prompt, so it never keeps a deleted mob around.
	var/list/involved = list(user, callback.object) + callback.arguments
	for(var/datum/thing in involved)
		RegisterSignal(thing, COMSIG_PARENT_QDELETING, PROC_REF(on_involved_deleted), override = TRUE)
	var/link_base = "byond://?src=[REF(GLOB.roll_chat_prompts)];prompt=[id]"
	var/list/stat_links = list()
	var/list/other_links = list()
	for(var/option in options)
		var/link = "<a href='[link_base];choose=[url_encode(option)]' class='roll-choice'>[stat_span(options[option], "<b>[option]</b>")]</a>"
		if(options[option] in GLOB.rollable_stats_by_key)
			stat_links += link
		else
			other_links += link
	if(decline)
		other_links += "<a href='[link_base];decline=1' class='roll-choice'>[roll_outcome_span(FALSE, "<b>Decline</b>")]</a>"
	var/body = "[span_notice(question)]" + roll_link_grid(stat_links, 4)
	if(length(other_links))
		body += "<div style='border-top:1px solid #555;margin:4px 0'></div>" + roll_link_grid(other_links, length(other_links))
	to_chat(user, boxed_message("<div style='text-align:center'>[body]</div>"))
	addtimer(CALLBACK(src, PROC_REF(lapse)), timeout)

/// An answered prompt is left to finish its callback, which may still be waiting on the dice box.
/datum/roll_chat_prompt/proc/lapse()
	if(!answered)
		qdel(src)

/datum/roll_chat_prompt/proc/on_involved_deleted(datum/source)
	SIGNAL_HANDLER
	qdel(src)

/proc/roll_link_grid(list/links, columns)
	var/list/cells = list()
	for(var/i in 1 to length(links))
		var/divider = ((i - 1) % columns) ? "border-left:1px solid #555;" : ""
		cells += "<div style='[divider]padding:0 4px'>[links[i]]</div>"
	return "<div style='display:grid;grid-template-columns:repeat([columns],1fr)'>[jointext(cells, "")]</div>"

/datum/roll_chat_prompt/Destroy(force, ...)
	GLOB.roll_chat_prompts.open -= id
	user = null
	options = null
	QDEL_NULL(callback)
	return ..()

/datum/roll_chat_prompt/proc/answer(mob/answerer, list/href_list)
	if(answered || answerer != user)
		return
	var/choice = href_list["choose"]
	if(choice ? !(choice in options) : !(decline && href_list["decline"]))
		return
	answered = TRUE
	// Run in place rather than async, so the prompt stays open while the callback waits on the dice box.
	callback.Invoke(choice)
	qdel(src)

/// Every prompt's links point here, so a link that outlives its prompt can't reach whatever reuses its ref.
GLOBAL_DATUM_INIT(roll_chat_prompts, /datum/roll_chat_prompts, new)

/datum/roll_chat_prompts
	var/next_id = 0
	var/list/open = list()

/datum/roll_chat_prompts/Topic(href, list/href_list)
	var/datum/roll_chat_prompt/prompt = open[href_list["prompt"]]
	if(!prompt)
		to_chat(usr, span_warning("That choice has lapsed."))
		return
	prompt.answer(usr, href_list)

/mob/living/carbon/human/verb/contested_roll()
	set name = "Contested Roll"
	set desc = "Pit one of your stats against another's."
	set category = "Emotes.Rolling"

	if(!can_roll_dice() || contest_pending())
		return

	var/list/nearby = list()
	for(var/mob/living/carbon/human/opponent in range(src, 2))
		if(opponent == src || opponent.stat || !opponent.client)
			continue
		nearby |= opponent

	if(!length(nearby))
		to_chat(src, span_warning("There is nobody nearby to challenge!"))
		return

	var/mob/living/carbon/human/defender = length(nearby) == 1 ? nearby[1] : tgui_input_list(src, "Who will you challenge?", "Xylix's Dice Box", nearby)
	// Said out loud here so the challenger learns why, and rechecked silently once they pick.
	if(!defender)
		return
	if(defender.cmode)
		to_chat(src, span_warning("[defender] is too tense for games."))
		return
	if(!hand_games_check(src, defender) || contest_pending())
		return

	var/datum/roll_chat_prompt/stake_prompt = new(src, "Challenging [defender]! Which stat will you stake?", contest_options(), CALLBACK(src, PROC_REF(on_contest_stake_choice), defender), 1 MINUTES)
	contest_prompt = WEAKREF(stake_prompt)

/// One contest at a time, from the challenge until it resolves. Its prompts stay open while their callbacks wait.
/mob/living/carbon/human/proc/contest_pending()
	if(!contest_prompt?.resolve())
		return FALSE
	to_chat(src, span_warning("I already have a contest underway."))
	return TRUE

/mob/living/carbon/human/proc/on_contest_stake_choice(mob/living/carbon/human/defender, challenger_choice)
	if(!can_roll_dice())
		to_chat(src, span_warning("The contest with [defender] falls through."))
		return
	var/challenger_pick = contest_pick(challenger_choice)
	if(!challenger_pick)
		return
	if(!hand_games_check(src, defender))
		to_chat(src, span_warning("The contest with [defender] falls through."))
		return

	var/challenger_label = contest_pick_label(challenger_pick)

	// A stat is "their STR", dice are just "2D6+CHA".
	var/custom = islist(challenger_pick)
	to_chat(src, span_notice("I challenge [defender] with [custom ? "" : "my "][challenger_label]. Awaiting their defense."))
	// Neutral, since the outcome colour belongs to the result.
	announce_roll("challenges [defender] with [custom ? "" : "[p_their()] "][stat_span(challenger_label, challenger_label)]!", "challenges [defender] with [custom ? "" : "[p_their()] "][challenger_label]")

	var/datum/roll_chat_prompt/defense_prompt = new(
		defender,
		"[src] challenges me with [custom ? "" : "[p_their()] "][challenger_label].",
		contest_options(),
		CALLBACK(src, PROC_REF(on_contested_roll_response), defender, challenger_pick),
		decline = TRUE,
	)
	contest_prompt = WEAKREF(defense_prompt)

/mob/living/carbon/human/var/datum/weakref/contest_prompt

/proc/contest_options()
	var/list/options = GLOB.rollable_stats.Copy()
	options["Custom Roll"] = "custom"
	return options

/// A stat key, or parsed dice for Custom Roll. Null if they back out.
/mob/living/proc/contest_pick(choice)
	var/stake = contest_options()[choice]
	if(stake != "custom")
		return stake
	return tgui_dice_builder(src, "Xylix's Dice Box", allow_difficulty = FALSE)

/proc/contest_pick_label(pick)
	return islist(pick) ? dice_expression_string(pick) : pick


/datum/emote/living/contested_roll_emote
	key = "contested"
	key_third_person = "contest"
	mob_type_allowed_typecache = /mob/living/carbon/human

/datum/emote/living/contested_roll_emote/short
	key = "cont"
	key_third_person = ""

/datum/emote/living/contested_roll_emote/run_emote(mob/user, params, type_override, intentional = FALSE)
	. = ..()
	if(!.)
		return
	var/mob/living/carbon/human/human = user
	human.contested_roll()

/// `src` is the challenger.
/mob/living/carbon/human/proc/on_contested_roll_response(mob/living/carbon/human/defender, challenger_pick, response)
	if(!response)
		to_chat(src, span_warning("[defender] declines the contest."))
		return
	if(!hand_games_check(src, defender))
		to_chat(src, span_warning("The contest with [defender] falls through."))
		return

	var/defender_pick = defender.contest_pick(response)
	if(!defender_pick || !hand_games_check(src, defender))
		to_chat(src, span_warning("[defender] declines the contest."))
		return

	var/defender_label = contest_pick_label(defender_pick)
	var/defender_custom = islist(defender_pick)
	defender.announce_roll("retorts with [defender_custom ? "" : "[defender.p_their()] "][stat_span(defender_label, defender_label)]!", "retorts with [defender_custom ? "" : "[defender.p_their()] "][defender_label]")

	resolve_contested_roll(defender, challenger_pick, defender_pick)
	next_emote = world.time + DICE_ROLL_COOLDOWN
	defender.next_emote = world.time + DICE_ROLL_COOLDOWN

/proc/contest_side_header(mob/living/who, stat_key, stat_value, list/trait_sources)
	return "<b>[html_encode("[who]")]</b><br>" + stat_header(stat_key, stat_value, trait_sources)

/// One line, so a single trait is named and several show as a total that `stat_trait_breakdown()`
/// names elsewhere.
/proc/stat_header(stat_key, stat_value, list/trait_sources)
	var/header = "[stat_span(stat_key, "<b>[uppertext(stat_key)]</b>")] <b>[stat_value]</b>"
	if(length(trait_sources) == 1)
		var/trait_key = trait_sources[1]
		header += "<br>[trait_key] <b>[signed_number(trait_sources[trait_key])]</b>"
	else if(length(trait_sources) > 1)
		header += "<br>Traits <b>[signed_number(trait_total(trait_sources))]</b>"
	return header

/proc/trait_total(list/trait_sources)
	. = 0
	for(var/trait_key in trait_sources)
		. += trait_sources[trait_key]

/// Null when the header already named its one trait.
/proc/stat_trait_breakdown(list/trait_sources)
	if(length(trait_sources) < 2)
		return null
	var/list/entries = list()
	for(var/trait_key in trait_sources)
		entries += "[trait_key] <b>[signed_number(trait_sources[trait_key])]</b>"
	return jointext(entries, ", ")

/// `13 + 1 + 8 = 22`. Zero terms after the first are left out and negative ones are taken away.
/proc/roll_sum(outcome, list/terms)
	var/total = 0
	var/sum = ""
	var/added = FALSE
	for(var/i in 1 to length(terms))
		var/term = terms[i]
		total += term
		if(i == 1)
			sum = "[term]"
		else if(term)
			sum += " [term > 0 ? "+" : "-"] [abs(term)]"
			added = TRUE
	if(!added)
		return roll_outcome_span(outcome, "<b>[total]</b>")
	return "[sum] = " + roll_outcome_span(outcome, "<b>[total]</b>")

/proc/signed_number(number)
	return "[number >= 0 ? "+" : "-"][abs(number)]"

/// `pick` is a stat key or parsed dice. Returns the same shape as `throw_dice()`.
/mob/living/proc/contest_throw(pick)
	if(islist(pick))
		var/list/dice_side = throw_dice(pick)
		dice_side["header"] = "<b>[html_encode("[src]")]</b><br>" + dice_side["header"]
		return dice_side

	var/stat_value = get_stat(resolve_stat_key(pick))
	var/list/trait_sources = get_roll_trait_sources(pick)
	var/trait_effect = trait_total(trait_sources)
	var/die = rand(1, STAT_ROLL_DIE)
	var/list/faces = list(die)
	return list(
		"faces" = faces,
		"sides" = STAT_ROLL_DIE,
		"total" = stat_value + trait_effect + die,
		"stat" = pick,
		"header" = contest_side_header(src, pick, stat_value, trait_sources),
		"terms" = list(stat_value, trait_effect, die),
		"trait_breakdown" = stat_trait_breakdown(trait_sources),
		"crit" = natural_crit(faces, STAT_ROLL_DIE),
	)

/proc/contest_crit_rank(crit)
	if(isnull(crit))
		return 0
	return crit ? 1 : -1

/proc/contest_crit_footer(list/side)
	if(isnull(side["crit"]))
		return ""
	return crit_footer(side["crit"])

/mob/living/proc/resolve_contested_roll(mob/living/defender, challenger_pick, defender_pick)
	var/list/challenger_side = contest_throw(challenger_pick)
	var/list/defender_side = defender.contest_throw(defender_pick)
	var/challenger_total = challenger_side["total"]
	var/defender_total = defender_side["total"]

	// null for a draw.
	var/result = null
	var/verdict = "Neither prevails!"
	// A critical outranks any total. Only when both sides rank alike do the totals decide.
	var/challenger_rank = contest_crit_rank(challenger_side["crit"])
	var/defender_rank = contest_crit_rank(defender_side["crit"])
	var/crit = null
	if(challenger_rank != defender_rank)
		result = (challenger_rank > defender_rank)
		crit = (max(challenger_rank, defender_rank) > 0)
	else if(challenger_total != defender_total)
		result = (challenger_total > defender_total)
	if(!isnull(result))
		var/mob/living/winner = result ? src : defender
		verdict = "[winner] [isnull(crit) ? "" : "critically "]prevails!"

	var/list/trait_rows = list()
	if(challenger_side["trait_breakdown"])
		trait_rows += "<b>[html_encode("[src]")]</b> [challenger_side["trait_breakdown"]]"
	if(defender_side["trait_breakdown"])
		trait_rows += "<b>[html_encode("[defender]")]</b> [defender_side["trait_breakdown"]]"
	var/tooltip = roll_tooltip(result, null, trait_rows)
	var/challenger_outcome = result
	var/defender_outcome = isnull(result) ? null : !result
	var/list/throw_labels = list(challenger_side["header"], defender_side["header"])
	var/list/throw_footers = list(
		roll_sum(challenger_outcome, challenger_side["terms"]) + contest_crit_footer(challenger_side),
		roll_sum(defender_outcome, defender_side["terms"]) + contest_crit_footer(defender_side),
	)
	var/list/throw_sides = list(challenger_side["sides"], defender_side["sides"])
	var/token = roll_dice_token(result, html_encode(verdict), tooltip, list(challenger_side["faces"], defender_side["faces"]), throw_sides, throw_labels, list(challenger_outcome, defender_outcome), list(challenger_side["stat"] || "", defender_side["stat"] || ""), throw_footers, crit)
	announce_roll(token, verdict, show_name = FALSE)

#undef DICE_SYNTAX_HELP
#undef DICE_MAX_COUNT
#undef DICE_MAX_SIDES
#undef DICE_MAX_BONUS
#undef DICE_MAX_ADDED
#undef DICE_SUM_MAX_TERMS
#undef DICE_ROLL_COOLDOWN
#undef STAT_ROLL_DIE
#undef CRIT_MAX_ODDS
#undef STAT_CHARISMA
