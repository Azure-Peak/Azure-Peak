// see _DEFINES/is_helpers.dm for mob type checks

///Find the mob at the bottom of a buckle chain
/mob/proc/lowest_buckled_mob()
	. = src
	if(buckled && ismob(buckled))
		var/mob/Buckled = buckled
		. = Buckled.lowest_buckled_mob()

///Convert a PRECISE ZONE into the BODY_ZONE
/proc/check_zone(zone)
	if(!zone)
		return BODY_ZONE_CHEST
	switch(zone)
		if(BODY_ZONE_PRECISE_R_EYE)
			zone = BODY_ZONE_HEAD
		if(BODY_ZONE_PRECISE_L_EYE)
			zone = BODY_ZONE_HEAD
		if(BODY_ZONE_PRECISE_NOSE)
			zone = BODY_ZONE_HEAD
		if(BODY_ZONE_PRECISE_MOUTH)
			zone = BODY_ZONE_HEAD
		if(BODY_ZONE_PRECISE_SKULL)
			zone = BODY_ZONE_HEAD
		if(BODY_ZONE_PRECISE_EARS)
			zone = BODY_ZONE_HEAD
		if(BODY_ZONE_PRECISE_NECK)
			zone = BODY_ZONE_HEAD
		if(BODY_ZONE_PRECISE_L_HAND)
			zone = BODY_ZONE_L_ARM
		if(BODY_ZONE_PRECISE_R_HAND)
			zone = BODY_ZONE_R_ARM
		if(BODY_ZONE_PRECISE_L_FOOT)
			zone = BODY_ZONE_L_LEG
		if(BODY_ZONE_PRECISE_R_FOOT)
			zone = BODY_ZONE_R_LEG
		if(BODY_ZONE_PRECISE_GROIN)
			zone = BODY_ZONE_CHEST
		if(BODY_ZONE_PRECISE_STOMACH)
			zone = BODY_ZONE_CHEST

	return zone

///Returns a TRUE / FALSE if the zone is a FACE / HEAD coverage subzone. Used mainly by accuracy_check & bait.
/proc/check_face_subzone(zone, check_head = TRUE)
	if(!zone)
		return FALSE
	switch(zone)
		if(BODY_ZONE_PRECISE_R_EYE)
			return TRUE
		if(BODY_ZONE_PRECISE_L_EYE)
			return TRUE
		if(BODY_ZONE_PRECISE_NOSE)
			return TRUE
		if(BODY_ZONE_PRECISE_MOUTH)
			return TRUE
		if(BODY_ZONE_PRECISE_EARS)
			return TRUE
		if(BODY_ZONE_PRECISE_SKULL)
			return TRUE
		if(BODY_ZONE_HEAD)
			if(check_head)
				return TRUE
		//--Optional Neck Addition--
		//if(BODY_ZONE_PRECISE_NECK)
		//	return TRUE

	return FALSE

/proc/check_bait_subzone(zone)
	if(!zone)
		return FALSE
	if(check_face_subzone(zone))
		return BODY_ZONE_HEAD
	return zone

/proc/check_bind_subzone(zone_def)
	if(!zone_def)
		return FALSE
	if(check_face_subzone(zone_def))
		return BIND_HEAD
	switch(zone_def)
		if(BODY_ZONE_PRECISE_L_HAND, BODY_ZONE_L_ARM)
			return BIND_HAND_L
		if(BODY_ZONE_PRECISE_R_HAND, BODY_ZONE_R_ARM)
			return BIND_HAND_R
		if(BODY_ZONE_PRECISE_L_FOOT, BODY_ZONE_L_LEG)
			return BIND_FOOT_L
		if(BODY_ZONE_PRECISE_R_FOOT, BODY_ZONE_R_LEG)
			return BIND_FOOT_R
		if(BODY_ZONE_PRECISE_GROIN, BODY_ZONE_PRECISE_STOMACH, BODY_ZONE_CHEST)
			return BIND_TORSO
		if(BODY_ZONE_PRECISE_NECK)
			return BIND_NECK
	return FALSE

/proc/check_bind(bindzone, attzone)
	if(!bindzone || !attzone)
		return FALSE
	switch(bindzone)
		if(BIND_HEAD)
			return check_face_subzone(attzone, check_head = FALSE)
		if(BIND_HAND_L)
			if(attzone == BODY_ZONE_PRECISE_L_HAND)
				return TRUE
		if(BIND_HAND_R)
			if(attzone == BODY_ZONE_PRECISE_R_HAND)
				return TRUE
		if(BIND_FOOT_L)
			if(attzone == BODY_ZONE_PRECISE_L_FOOT)
				return TRUE
		if(BIND_FOOT_R)
			if(attzone == BODY_ZONE_PRECISE_R_FOOT)
				return TRUE
		if(BIND_TORSO)
			switch(attzone)
				if(BODY_ZONE_PRECISE_STOMACH, BODY_ZONE_PRECISE_GROIN)
					return TRUE
		if(BIND_NECK)
			if(attzone == BODY_ZONE_PRECISE_NECK)
				return TRUE
	return FALSE

/// Returns the targeting zone equivalent of a given bodypart. Kudos to you if you find a use for this.
/proc/bodypart_to_zone(part)
	var/obj/item/bodypart/B = part
	switch(B?.body_zone)
		if(BODY_ZONE_HEAD, BODY_ZONE_L_ARM, BODY_ZONE_R_ARM, BODY_ZONE_L_LEG, BODY_ZONE_R_LEG, BODY_ZONE_TAUR)
			return B.body_zone
	return BODY_ZONE_CHEST

/**
	* Return the zone or randomly, another valid zone
	*
	* probability controls the chance it chooses the passed in zone, or another random zone
	* defaults to 80
	*/
/proc/ran_zone(zone, probability = 80)
	if(prob(probability))
		zone = check_zone(zone)
	else
		zone = pickweight(list(BODY_ZONE_HEAD = 1, BODY_ZONE_CHEST = 1, BODY_ZONE_L_ARM = 4, BODY_ZONE_R_ARM = 4, BODY_ZONE_L_LEG = 4, BODY_ZONE_R_LEG = 4))
	return zone

///Would this zone be above the neck
/proc/above_neck(zone)
	switch(zone)
		if(BODY_ZONE_HEAD, BODY_ZONE_PRECISE_MOUTH, BODY_ZONE_PRECISE_R_EYE, BODY_ZONE_PRECISE_L_EYE)
			return TRUE
	return FALSE
/**
	* Convert random parts of a passed in message to stars
	*
	* * n - the string to convert
	* * pr - probability any given character survives unstarred (spaces always survive)
	*
	* This proc is dangerously laggy, avoid it or die
	*/
/proc/stars(n, pr = 25)
	var/phrase = UNLINT(html_decode(n))
	if(!length(phrase) || pr >= 100)
		return n

	var/leng = length(phrase)
	var/kept = 0
	var/char = ""
	. = ""
	for(var/i = 1, i <= leng, i += length(char))
		if(kept >= MAX_BROADCAST_LEN)
			. += "..." //signals missing text
			break
		char = phrase[i]
		. += (char == " " || prob(pr)) ? char : "*"
		kept++

	return sanitize(.)
/**
	* Mangles a phrase as though the speaker were drunk, stunned or otherwise not in control of their mouth
	*
	* * phrase - the message to mangle
	* * text_modification_file - the file we pull text modifications from
	* * common_prob - the chance that any given character in the message will be replaced with a common character
	* * uncommon_prob - the chance that any given character in the message will be replaced with an uncommon character
	* * replacement_prob - the chance that any given character will be entirely replaced with a new string / will have a string appended onto it
	* * doubletext_prob - the chance that any given character will be doubled, or even tripled
	*
	* text_modification_file can also carry a `word_bans` table (whole word, any case -> replacement
	* text), swapped in before the per-character mangling runs, so the replacement itself can still
	* get mangled further
	*/
/proc/slur_phrase(phrase, text_modification_file, common_prob = 25, uncommon_prob = 10, replacement_prob = 5, doubletext_prob = 0)
	// Regex for characters we won't apply any slurring to
	var/static/regex/no_slur = regex(@{"[ "'()[\]{}.!?,:;_`~-]"})
	// Compiled per-word, keyed by the word itself so repeat callers (ie every cultslur) don't recompile
	var/static/list/word_ban_regex_cache = list()

	var/decoded = UNLINT(html_decode(phrase))
	if(!length(decoded))
		return phrase
	phrase = decoded

	var/list/speech_changes = strings(text_modification_file, "replacements")
	var/list/common_replacements = speech_changes["characters"]["common"]
	var/list/uncommon_replacements = speech_changes["characters"]["uncommon"]
	var/list/string_replacements = speech_changes["string_replacements"]
	var/list/string_additions = speech_changes["string_additions"]
	var/list/word_bans = speech_changes["word_bans"]
	var/replacements_len = length(string_replacements)
	var/additions_len = length(string_additions)

	for(var/word in word_bans)
		var/regex/word_regex = word_ban_regex_cache[word]
		if(!word_regex)
			word_regex = regex("\\b[REGEX_QUOTE(word)]\\b", "ig")
			word_ban_regex_cache[word] = word_regex
		phrase = word_regex.Replace(phrase, word_bans[word])

	// If the last character we processed was a replacement, don't do another replacement right after it
	var/replacement_dupe_check = FALSE
	var/position_in_word = 0
	var/leng = length(phrase)
	var/original_char = ""
	. = ""
	for(var/i = 1, i <= leng, i += length(original_char))
		original_char = phrase[i]
		var/modified_char = original_char
		var/lower_char = LOWER_TEXT(original_char)
		position_in_word = (original_char == " ") ? 0 : (position_in_word + 1)
		var/allow_slurring = (position_in_word > 1) && !no_slur.Find(original_char)

		if(prob(common_prob) && (lower_char in common_replacements))
			var/to_replace = common_replacements[lower_char]
			modified_char = islist(to_replace) ? pick(to_replace) : to_replace
			replacement_dupe_check = FALSE

		else if(prob(uncommon_prob) && (original_char in uncommon_replacements))
			var/to_replace = uncommon_replacements[original_char]
			modified_char = islist(to_replace) ? pick(to_replace) : to_replace
			replacement_dupe_check = FALSE

		else if(allow_slurring) // Don't do replacements on the first character, or punctuation
			if(!replacement_dupe_check && prob(replacement_prob) && (replacements_len || additions_len))
				if(replacements_len && additions_len)
					// Calculate the probability of grabbing a replacement vs an addition
					if(prob(replacements_len / (replacements_len + additions_len) * 100))
						modified_char = pick(string_replacements)
					else
						modified_char += pick(string_additions)
				else if(replacements_len)
					modified_char = pick(string_replacements)
				else
					modified_char += pick(string_additions)
				replacement_dupe_check = TRUE

			else if(prob(doubletext_prob))
				modified_char += "[modified_char][prob(50) ? "" : modified_char]"
				replacement_dupe_check = FALSE

		else
			// If we don't allow replacements we don't want the next character to be a replacement either
			// This makes some more coherent speech by disallowing structures like "Y'''e"
			replacement_dupe_check = TRUE

		. += modified_char

	return sanitize(.)

/**
	* Makes you speak like you're drunk
	*/
/proc/slur(n)
	return slur_phrase(n, "slurring_drunk_text.json", common_prob = 33, uncommon_prob = 5, replacement_prob = 5, doubletext_prob = 10)

/// Makes you talk like you got cult stunned, which is slurring but with some dark messages
// Except up, its Psyphied so this is what you get from being sundered instead, thank you whoever left this, I will cook.
/proc/cultslur(n)
	return slur_phrase(n, "slurring_cult_text.json", common_prob = 50, uncommon_prob = 0, replacement_prob = 33, doubletext_prob = 0)

/**
	* Adds stuttering to the message passed in
	*
	* * n - the message to stutter
	* * stutter_prob - the probability of adding a stutter to any word
	* * four_char_chance - the chance of a four character stutter
	* * three_char_chance - the chance of a three character stutter
	* * two_char_chance - the chance of a two character stutter
	*/
/proc/stutter(n, stutter_prob = 75, four_char_chance = 10, three_char_chance = 20, two_char_chance = 90)
	// Regex to apply generically to stuttered words
	// * 1st capture group is any leading invalid characters (can be empty)
	// * 2nd capture group is either a digraph (th, qu, ch) or a consonant
	// * 3rd capture group is the rest of the word (can be empty)
	var/static/regex/stutter_regex = regex(@{"^([\s"'()[\]{}.!?,:;_`~-]*\b)([^aeoiuh\d]h|qu|[^\d])(.*)"}, "i")

	var/phrase = UNLINT(html_decode(n))
	if(!length(phrase))
		return n

	var/list/new_words = list()
	for(var/word in splittext(phrase, " "))
		if(prob(stutter_prob) && stutter_regex.Find(word))
			new_words += "[stutter_regex.group[1]][stutter_char(stutter_regex.group[2], four_char_chance, three_char_chance, two_char_chance)][stutter_regex.group[3]]"
		else
			new_words += word

	return sanitize(jointext(new_words, " "))

/proc/stutter_char(some_char, four_char_chance = 10, three_char_chance = 20, two_char_chance = 90)
	if(prob(four_char_chance))
		return "[some_char]-[some_char]-[some_char]-[some_char]"
	if(prob(three_char_chance))
		return "[some_char]-[some_char]-[some_char]"
	if(prob(two_char_chance))
		return "[some_char]-[some_char]"

	return some_char

///Convert a message to derpy speak
/proc/derpspeech(message, stuttering)
	message = replacetext_char(message, " am ", " ")
	message = replacetext_char(message, " is ", " ")
	message = replacetext_char(message, " are ", " ")
	message = replacetext_char(message, "you", "u")
	message = replacetext_char(message, "help", "halp")
	message = replacetext_char(message, "grief", "grife")
	message = replacetext_char(message, "space", "spess")
	message = replacetext_char(message, "carp", "crap")
	message = replacetext_char(message, "reason", "raisin")
	if(prob(50))
		message = uppertext(message)
		message += "[stutter_char(pick("!", "!!", "!!!"))]"
	if(!stuttering && prob(15))
		message = stutter(message)
	return message

/// Forces the user to speak with only the 1000 most common (English-language) words.
/// Other words will be replaced with filler or scrambled.
/proc/simplespeech(message)
	var/static/list/common_words = world.file2list("strings/1000_most_common.txt")

	if(message)
		var/list/message_split = splittext(message, " ")
		var/list/new_message = list()

		for(var/word in message_split)
			word = UNLINT(html_decode(word))

			// Find all leading and trailing special characters - we'll re-add them to the word later.
			// This should cover quotes, formatting, and just about any other characters.
			var/first_letter = findtext(word, regex("\[a-zA-Z\]+"))
			var/last_letter = findtext(word, regex("\[^a-zA-Z\]+"), first_letter) - 1

			var/suffix = html_encode(copytext(word, last_letter + 1))
			var/prefix = html_encode(copytext(word, 1, first_letter))

			word = copytext(word, first_letter, last_letter + 1)

			// Common words or words of three or fewer characters don't need replacing.
			if((LOWER_TEXT(word) in common_words) || length(word) <= 3)
				new_message += prefix + html_encode(word) + suffix
			else
				var/chance = rand(0, 99)
				// 25% chance to add a filler word as the character stumbles over the word
				if(chance < 30 && message_split.len > 2)
					new_message += pick("uh...", "um...")
					// 1/6 chance of giving up on the sentence entirely
					if (chance < 5)
						break
					else if (chance < 10) // 1/6 chance of skipping the word after stumbling
						continue
					// 2/3 chance of proceeding to the word (still scrambling it)

				var/list/charlist = splittext(word, "")
				// Functions like shuffle_inplace but does not touch the first or last characters.
				// Should allow most words to still be understood (with context) while communicating the idea of struggling with them.
				// In time, we might refine this somewhat to make words generally more pronounceable...
				for (var/i = 2; i<charlist.len-1; ++i)
					charlist.Swap(i,rand(i,charlist.len-1))

				// If we reach this point, 50% chance of stammering a little
				if (chance < 55)
					new_message += prefix + html_encode(charlist[1]) + "-" + html_encode(jointext(charlist,"")) + suffix
				else
					new_message += prefix + html_encode(jointext(charlist,"")) + suffix

		message = jointext(new_message, " ")

	return trim(message)

/**
	* Turn text into complete gibberish!
	*
	* text is the inputted message, replace_characters will cause original letters to be replaced and chance are the odds that a character gets modified.
	*/
/proc/Gibberish(text, replace_characters = FALSE, chance = 50)
	. = ""
	for(var/i in 1 to length_char(text))
		var/letter = text[i]
		if(prob(chance))
			if(replace_characters)
				letter = ""
			for(var/j in 1 to rand(0, 2))
				letter += pick("#","@","*","&","%","$","/", "<", ">", ";","*","*","*","*","*","*","*")
		. += letter


/**
	* Convert a message into leet non gaijin speak
	*
	* The difference with stutter is that this proc can stutter more than 1 letter
	*
	* The issue here is that anything that does not have a space is treated as one word (in many instances). For instance, "LOOKING," is a word, including the comma.
	*
	* It's fairly easy to fix if dealing with single letters but not so much with compounds of letters./N
	*/
/proc/ninjaspeak(n) //NINJACODE
	var/te = UNLINT(html_decode(n))
	var/t = ""
	n = length_char(n)
	var/p = 1
	while(p <= n)
		var/n_letter
		var/n_mod = rand(1,4)
		if(p+n_mod>n+1)
			n_letter = copytext_char(te, p, n+1)
		else
			n_letter = copytext_char(te, p, p+n_mod)
		if (prob(50))
			if (prob(30))
				n_letter = text("[n_letter]-[n_letter]-[n_letter]")
			else
				n_letter = text("[n_letter]-[n_letter]")
		else
			n_letter = text("[n_letter]")
		t = text("[t][n_letter]")
		p=p+n_mod
	return copytext_char(sanitize(t),1,MAX_MESSAGE_LEN)

///Shake the camera of the person viewing the mob SO REAL!
/proc/shake_camera(mob/M, duration, strength=1)
	if(!M || !M.client || !M.client.prefs || duration < 1)
		return
	if(!M.client.prefs.shake)
		return
	var/client/C = M.client
	var/oldx = C.pixel_x
	var/oldy = C.pixel_y
	var/max = strength*world.icon_size
	var/min = -(strength*world.icon_size)

	for(var/i in 0 to duration-1)
		if (i == 0)
			animate(C, pixel_x=rand(min,max), pixel_y=rand(min,max), time=1)
		else
			animate(pixel_x=rand(min,max), pixel_y=rand(min,max), time=1)
	animate(pixel_x=oldx, pixel_y=oldy, time=1)


///Find if the message has the real name of any user mob in the mob_list
/proc/findname(msg)
	if(!istext(msg))
		msg = "[msg]"
	for(var/i in GLOB.mob_list)
		var/mob/M = i
		if(M.real_name == msg)
			return M
	return 0

///Find the first name of a mob from the real name with regex
/mob/proc/first_name()
	var/static/regex/firstname = new("^\[^\\s-\]+") //First word before whitespace or "-"
	firstname.Find(real_name)
	return firstname.match


/**
	* change a mob's act-intent.
	*
	* Input the intent as a string such as "help" or use "right"/"left
	*/
/mob/verb/a_intent_change(input as text)
	set name = "a-intent"
	set hidden = 1

	if(!possible_a_intents || !possible_a_intents.len)
		return

	if(input in possible_a_intents)
		a_intent = input
	else
		var/current_intent = possible_a_intents.Find(a_intent)

		if(!current_intent)
			// Failsafe. Just in case some badmin was playing with VV.
			current_intent = 1

		if(input == INTENT_HOTKEY_RIGHT)
			current_intent += 1
		if(input == INTENT_HOTKEY_LEFT)
			current_intent -= 1

		// Handle looping
		if(current_intent < 1)
			current_intent = possible_a_intents.len
		if(current_intent > possible_a_intents.len)
			current_intent = 1

		a_intent = possible_a_intents[current_intent]

	if(hud_used && hud_used.action_intent)
		hud_used.action_intent.icon_state = "[a_intent]"

/mob/proc/examine_intent(numb, offhand = FALSE)
	var/datum/intent/to_examine
	if(offhand)
		if(numb)
			if(numb > possible_offhand_intents.len)
				return
			else
				to_examine = possible_offhand_intents[numb]
	else
		if(numb)
			if(numb > possible_a_intents.len)
				return
			else
				to_examine = possible_a_intents[numb]
	if(to_examine)
		to_examine.examine(src)

/mob/verb/rog_intent_change(numb as num,offhand as num)
	set name = "intent-change"
	set hidden = 1
	if(atkswinging)
		stop_attack()
	if(offhand)
		if(numb)
			if(numb > possible_offhand_intents.len)
				return
			else
				if(active_hand_index == 1)
					r_index = numb
				else
					l_index = numb
				o_intent = possible_offhand_intents[numb]
		else
			if(active_hand_index == 1)
				r_index = numb
			else
				l_index = numb
			o_intent = null
		if(o_intent)
			o_intent.afterchange()
	else
		if(numb)
			if(numb > possible_a_intents.len)
				return
			else
				var/obj/item/held_item = get_active_held_item()
				if(held_item)
					var/saved_index = UNWIELDED_INTENT
					if(held_item.altgripped)
						switch(held_item.current_alt_grip_index)
							if(1)
								saved_index = ALTGRIP_ONE_INTENT
							if(2)
								saved_index = ALTGRIP_TWO_INTENT
							if(3)	// If we ever get more altgrips per weapon than.. three.. somehow, this should be expanded.
								saved_index = ALTGRIP_THREE_INTENT
					else if(held_item.wielded)
						saved_index = WIELDED_INTENT
					held_item.saved_intents[saved_index] = numb
				else
					if(active_hand_index == 1)
						l_ua_index = numb
					else
						r_ua_index = numb
				if(active_hand_index == 1)
					l_index = numb
				else
					r_index = numb
				a_intent = possible_a_intents[numb]
		else
			if(active_hand_index == 1)
				l_ua_index = numb
				l_index = numb
			else
				r_ua_index = numb
				r_index = numb
			a_intent = null
		if(a_intent)
			a_intent.afterchange()
		used_intent = a_intent
	if(hud_used?.action_intent)
		hud_used.action_intent.switch_intent(r_index,l_index,oactive)

/mob/proc/apply_intent_customizations(datum/intent/intent)
	return

/mob/proc/update_a_intents()
	if(QDELETED(src))
		return
	stop_attack()
	QDEL_LIST(possible_a_intents)
	QDEL_LIST(possible_offhand_intents)
	var/list/intents = list()
	var/obj/item/Masteritem = get_active_held_item()
	if(Masteritem)
		intents = Masteritem.possible_item_intents
		if(Masteritem.wielded)
			intents = Masteritem.gripped_intents
		if(Masteritem.altgripped)
			intents = Masteritem.get_altgrip_intents()
	else
		if(active_hand_index == 1)
			l_index = l_ua_index
		else
			r_index = r_ua_index
		intents = base_intents.Copy()
	for(var/defintent in intents)
		if(Masteritem)
			possible_a_intents += new defintent(src, Masteritem)
		else
			possible_a_intents += new defintent(src)
	for(var/datum/intent/intent as anything in possible_a_intents)
		apply_intent_customizations(intent)
	Masteritem = get_inactive_held_item()
	if(Masteritem)
		intents = Masteritem.possible_item_intents
		if(Masteritem.wielded)
			intents = Masteritem.gripped_intents
		if(Masteritem.altgripped)
			intents = Masteritem.get_altgrip_intents()
	else
		if(active_hand_index == 1)
			r_index = r_ua_index
		else
			l_index = l_ua_index
		intents = base_intents.Copy()
	for(var/defintent in intents)
		if(Masteritem)
			possible_offhand_intents += new defintent(src, Masteritem)
		else
			possible_offhand_intents += new defintent(src)
	for(var/datum/intent/intent as anything in possible_offhand_intents)
		apply_intent_customizations(intent)
	if(hud_used?.action_intent)
		if(active_hand_index == 1)
			hud_used.action_intent.update_icon(possible_a_intents,possible_offhand_intents,oactive)
		else
			hud_used.action_intent.update_icon(possible_offhand_intents,possible_a_intents,oactive)
	var/obj/item/active_item = get_active_held_item()
	if(active_item)
		var/intent_index = 1
		if(active_item.wielded && active_item.saved_intents[WIELDED_INTENT] > 0)
			intent_index = active_item.saved_intents[WIELDED_INTENT]
		switch(active_item.current_alt_grip_index)
			if(1)
				intent_index = active_item.saved_intents[ALTGRIP_ONE_INTENT]
			if(2)
				intent_index = active_item.saved_intents[ALTGRIP_TWO_INTENT]
			if(3)
				intent_index = active_item.saved_intents[ALTGRIP_THREE_INTENT]
		if(!active_item.wielded && !active_item.current_alt_grip_index)
			if(active_item.saved_intents[UNWIELDED_INTENT] > 0)
				intent_index = active_item.saved_intents[UNWIELDED_INTENT]
		if(active_hand_index == 1)
			l_index = intent_index
		else
			r_index = intent_index
	if(active_hand_index == 1)
		if(l_index > possible_a_intents.len)
			l_index = 1
		if(r_index > possible_offhand_intents.len)
			r_index = 1
		rog_intent_change(l_index)
		rog_intent_change(r_index, 1)
	else
		if(r_index > possible_a_intents.len)
			r_index = 1
		if(l_index > possible_offhand_intents.len)
			l_index = 1
		rog_intent_change(r_index)
		rog_intent_change(l_index, 1)

/mob/proc/cycle_mmb_intent()
	if(!possible_mmb_intents?.len)
		return
	var/next_qintent
	switch(mmb_intent?.type)
		if(null)			next_qintent = QINTENT_BITE
		if(INTENT_BITE)	next_qintent = QINTENT_JUMP
		if(INTENT_JUMP)	next_qintent = QINTENT_KICK
		if(INTENT_KICK)	next_qintent = QINTENT_SPECIAL
		if(INTENT_SPECIAL) next_qintent = null
		else				next_qintent = QINTENT_BITE
	mmb_intent_change(next_qintent)

/mob/verb/mmb_intent_change(input as text)
	set name = "mmb-change"
	set hidden = 1
	if(!hud_used)
		return
	if(atkswinging)
		stop_attack()
	if(!input)
		qdel(mmb_intent)
		mmb_intent = null
	if(input != QINTENT_SPELL)
		if(ranged_ability)
			ranged_ability.deactivate()
		// Also clear new-style cooldown spells set on click_intercept
		var/datum/action/cooldown/active_cooldown = click_intercept
		if(istype(active_cooldown))
			active_cooldown.unset_click_ability(src, refund_cooldown = TRUE)
	switch(input)
		if(QINTENT_KICK)
			if(mmb_intent?.type == INTENT_KICK)
				qdel(mmb_intent)
				input = null
				mmb_intent = null
			else
				qdel(mmb_intent)
				mmb_intent = new INTENT_KICK(src)
		if(QINTENT_SPECIAL)
			if(mmb_intent?.type == INTENT_SPECIAL)
				qdel(mmb_intent)
				input = null
				mmb_intent = null
			else
				qdel(mmb_intent)
				mmb_intent = new INTENT_SPECIAL(src)
		if(QINTENT_BITE)
			if(mmb_intent?.type == INTENT_BITE)
				qdel(mmb_intent)
				input = null
				mmb_intent = null
			else
				qdel(mmb_intent)
				mmb_intent = new INTENT_BITE(src)
		if(QINTENT_JUMP)
			if(mmb_intent?.type == INTENT_JUMP)
				qdel(mmb_intent)
				input = null
				mmb_intent = null
			else
				qdel(mmb_intent)
				mmb_intent = new INTENT_JUMP(src)
		if(QINTENT_GIVE)
			if(mmb_intent?.type == INTENT_GIVE)
				qdel(mmb_intent)
				input = null
				mmb_intent = null
			else
				qdel(mmb_intent)
				mmb_intent = new INTENT_GIVE(src)
		if(QINTENT_SPELL)
			if(mmb_intent)
				qdel(mmb_intent)

			mmb_intent = new INTENT_SPELL(src)
			mmb_intent.chargedrain = ranged_ability.chargedrain
			mmb_intent.chargetime = ranged_ability.get_chargetime()
			mmb_intent.warnie = ranged_ability.warnie
			mmb_intent.charge_invocation = ranged_ability.charge_invocation
			mmb_intent.no_early_release = ranged_ability.no_early_release
			mmb_intent.movement_interrupt = ranged_ability.movement_interrupt
			mmb_intent.charging_slowdown = ranged_ability.charging_slowdown
			mmb_intent.chargedloop = ranged_ability.chargedloop
			mmb_intent.glow_intensity = ranged_ability.glow_intensity
			mmb_intent.glow_color = ranged_ability.glow_color
			mmb_intent.mob_charge_effect = ranged_ability.mob_charge_effect
			mmb_intent.update_chargeloop()

	if(hud_used)
		hud_used.quad_intents?.switch_intent(input)
		hud_used.give_intent?.switch_intent(input)

/mob/verb/def_intent_change(input as num)
	set name = "def-change"
	set hidden = 1

	if(input == d_intent)
		return
	d_intent = input
	playsound_local(src, 'sound/misc/click.ogg', 100)
	if(hud_used)
		if(hud_used.def_intent)
			hud_used.def_intent.update_icon()
	update_inv_hands()


#define CMODE_SHAKE_ANIMATION "cmode_shake"

/mob/verb/toggle_cmode()
	set name = "cmode-change"
	set hidden = 1

	if(SSticker.current_state >= GAME_STATE_FINISHED)
		return

	if(!isliving(src))
		return
	var/mob/living/L = src
	var/client/client = L.client
	L.dualwield_attack_count = 0
	if(L.IsSleeping() || L.surrendering)
		if(cmode)
			playsound_local(src, 'sound/misc/comboff.ogg', 100)
			SSdroning.play_area_sound(get_area(src), client)
			cmode = FALSE
			if(client)
				animate(client, tag = CMODE_SHAKE_ANIMATION)
		if(hud_used)
			if(hud_used.cmode_button)
				hud_used.cmode_button.update_icon()
		return
	if(cmode)
		playsound_local(src, 'sound/misc/comboff.ogg', 100)
		SSdroning.play_area_sound(get_area(src), client)
		cmode = FALSE
		if(client)
			animate(client, tag = CMODE_SHAKE_ANIMATION)
	else
		cmode = TRUE
		playsound_local(src, 'sound/misc/combon.ogg', 100)
		if(length(L.cmode_music_override))
			SSdroning.play_combat_music(L.cmode_music_override, client)
		else if(L.cmode_music)
			SSdroning.play_combat_music(L.cmode_music, client)
		if(client && (HAS_TRAIT(src, TRAIT_PSYCHOSIS) || HAS_TRAIT(src, TRAIT_SCREENSHAKE)))
			animate(client, pixel_y = 1, time = 1, loop = -1, flags = ANIMATION_RELATIVE, tag = CMODE_SHAKE_ANIMATION)
			animate(pixel_y = -1, time = 1, flags = ANIMATION_RELATIVE)
			if(HAS_TRAIT(src, TRAIT_PSYCHOSIS) && !HAS_TRAIT(src, TRAIT_SCREENSHAKE))
				spawn(4 SECONDS)
					if(cmode && client)
						animate(client, tag = CMODE_SHAKE_ANIMATION)
	if(hud_used)
		if(hud_used.cmode_button)
			hud_used.cmode_button.update_icon()
	on_cmode()

#undef CMODE_SHAKE_ANIMATION

/mob/proc/on_cmode()
	return

/mob
	var/last_aimhchange = 0
	var/aimheight = 11
	var/cmode_music = list('sound/music/cmode/towner/combat_towner.ogg') //This should minimize the lag it creates by picking from multiple ones

/mob/proc/cmode_change(input) // change cmode music, and shift into it immediately if we're already in cmode.
	cmode_music = input
	toggle_cmode()
	toggle_cmode()

/mob/proc/aimheight_change(input)
	var/old_zone = zone_selected
	if(isnum(input))
		aimheight = input
	if(input == "up")
		aimheight = min(aimheight+1, 19)
	if(input == "down")
		aimheight = max(aimheight-1, 1)

	switch(aimheight)
		if(19)
			zone_selected = BODY_ZONE_HEAD
		if(18)
			zone_selected = BODY_ZONE_PRECISE_SKULL
		if(17)
			zone_selected = BODY_ZONE_PRECISE_EARS
		if(16)
			zone_selected = BODY_ZONE_PRECISE_R_EYE
		if(15)
			zone_selected = BODY_ZONE_PRECISE_L_EYE
		if(14)
			zone_selected = BODY_ZONE_PRECISE_NOSE
		if(13)
			zone_selected = BODY_ZONE_PRECISE_MOUTH
		if(12)
			zone_selected = BODY_ZONE_PRECISE_NECK
		if(11)
			zone_selected = BODY_ZONE_CHEST
		if(10)
			zone_selected = BODY_ZONE_PRECISE_STOMACH
		if(9)
			zone_selected = BODY_ZONE_PRECISE_GROIN
		if(8)
			zone_selected = BODY_ZONE_R_ARM
		if(7)
			zone_selected = BODY_ZONE_L_ARM
		if(6)
			zone_selected = BODY_ZONE_PRECISE_R_HAND
		if(5)
			zone_selected = BODY_ZONE_PRECISE_L_HAND
		if(4)
			zone_selected = BODY_ZONE_R_LEG
		if(3)
			zone_selected = BODY_ZONE_L_LEG
		if(2)
			zone_selected = BODY_ZONE_PRECISE_R_FOOT
		if(1)
			zone_selected = BODY_ZONE_PRECISE_L_FOOT

	if(zone_selected != old_zone)
		playsound_local(src, 'sound/misc/click.ogg', 50, TRUE)
		if(hud_used)
			if(hud_used.zone_select)
				hud_used.zone_select.update_selection()

/mob/proc/select_organ_slot(choice)
	organ_slot_selected = choice

// Must stay the exact inverse of aimheight_change()'s table. Any drift and clicking a zone
// on the HUD then scrolling the aim wheel jumps to a different limb than the one shown.
/mob/proc/select_zone(choice)
	zone_selected = choice
	switch(choice)
		if(BODY_ZONE_HEAD)
			aimheight = 19
		if(BODY_ZONE_PRECISE_SKULL)
			aimheight = 18
		if(BODY_ZONE_PRECISE_EARS)
			aimheight = 17
		if(BODY_ZONE_PRECISE_R_EYE)
			aimheight = 16
		if(BODY_ZONE_PRECISE_L_EYE)
			aimheight = 15
		if(BODY_ZONE_PRECISE_NOSE)
			aimheight = 14
		if(BODY_ZONE_PRECISE_MOUTH)
			aimheight = 13
		if(BODY_ZONE_PRECISE_NECK)
			aimheight = 12
		if(BODY_ZONE_CHEST)
			aimheight = 11
		if(BODY_ZONE_PRECISE_STOMACH)
			aimheight = 10
		if(BODY_ZONE_PRECISE_GROIN)
			aimheight = 9
		if(BODY_ZONE_R_ARM)
			aimheight = 8
		if(BODY_ZONE_L_ARM)
			aimheight = 7
		if(BODY_ZONE_PRECISE_R_HAND)
			aimheight = 6
		if(BODY_ZONE_PRECISE_L_HAND)
			aimheight = 5
		if(BODY_ZONE_R_LEG)
			aimheight = 4
		if(BODY_ZONE_L_LEG)
			aimheight = 3
		if(BODY_ZONE_PRECISE_R_FOOT)
			aimheight = 2
		if(BODY_ZONE_PRECISE_L_FOOT)
			aimheight = 1

///Checks if passed through item is blind
/proc/is_blind(A)
	if(ismob(A))
		var/mob/B = A
		if(HAS_TRAIT(B, TRAIT_BLIND))
			return TRUE
		return B.eye_blind
	return FALSE

///TRUE if the mob's sight is obscured enough to sense footsteps - fully blind (see [is_blind]) or has the clouding Blindness vice.
/proc/vision_obscured(mob/M)
	return is_blind(M) || M.has_flaw(/datum/charflaw/noeyeall)

///Is the mob hallucinating?
/mob/proc/hallucinating()
	return FALSE


// moved out of admins.dm because things other than admin procs were calling this.
/**
	* Is this mob special to the gamemode?
	*
	* returns 1 for special characters and 2 for heroes of gamemode
	*
	*/
/proc/is_special_character(mob/M)
	if(!SSticker.HasRoundStarted())
		return FALSE
	if(!istype(M))
		return FALSE
	if(M.mind && M.mind.special_role)//If they have a mind and special role, they are some type of traitor or antagonist.
		return TRUE
	if(M.mind && LAZYLEN(M.mind.antag_datums)) //they have an antag datum!
		return TRUE
	return FALSE


/mob/proc/reagent_check(datum/reagent/R) // utilized in the species code
	return 1


/**
	* Fancy notifications for ghosts
	*
	* The kitchen sink of notification procs
	*
	* Arguments:
	* * message
	* * ghost_sound sound to play
	* * enter_link Href link to enter the ghost role being notified for
	* * source The source of the notification
	* * alert_overlay The alert overlay to show in the alert message
	* * action What action to take upon the ghost interacting with the notification, defaults to NOTIFY_JUMP
	* * flashwindow Flash the byond client window
	* * ignore_key	Ignore keys if they're in the GLOB.poll_ignore list
	* * header The header of the notifiaction
	* * notify_suiciders If it should notify suiciders (who do not qualify for many ghost roles)
	* * notify_volume How loud the sound should be to spook the user
	*/
/proc/notify_ghosts(message, ghost_sound = null, enter_link = null, atom/source = null, mutable_appearance/alert_overlay = null, action = NOTIFY_JUMP, flashwindow = TRUE, ignore_mapload = TRUE, ignore_key, header = null, notify_suiciders = TRUE, notify_volume = 100) //Easy notification of ghosts.
	if(ignore_mapload && SSatoms.initialized != INITIALIZATION_INNEW_REGULAR)	//don't notify for objects created during a map load
		return
	for(var/mob/dead/observer/O in GLOB.player_list)
		if(isscryeye(O))
			continue
		if(!notify_suiciders && (O in GLOB.suicided_mob_list))
			continue
		if (ignore_key && (O.ckey in GLOB.poll_ignore[ignore_key]))
			continue
		var/orbit_link
		if (source && action == NOTIFY_ORBIT)
			orbit_link = " <a href='?src=[REF(O)];follow=[REF(source)]'>(Orbit)</a>"
		to_chat(O, span_ghostalert("[message][(enter_link) ? " [enter_link]" : ""][orbit_link]"))
		if(ghost_sound)
			SEND_SOUND(O, sound(ghost_sound, volume = notify_volume))
		if(flashwindow)
			window_flash(O.client)
		if(source)
			var/atom/movable/screen/alert/notify_action/A = O.throw_alert("[REF(source)]_notify_action", /atom/movable/screen/alert/notify_action)
			if(A)
				A.icon = 'icons/mob/roguehud.dmi'
				if (header)
					A.name = header
				A.desc = message
				A.action = action
				A.target = source
				if(!alert_overlay)
					alert_overlay = new(source)
				alert_overlay.layer = FLOAT_LAYER
				alert_overlay.plane = FLOAT_PLANE
				A.add_overlay(alert_overlay)

/**
	* Heal a robotic body part on a mob
	*/
/proc/item_heal_robotic(mob/living/carbon/human/H, mob/user, brute_heal, burn_heal)
	var/obj/item/bodypart/affecting = H.get_bodypart(check_zone(user.zone_selected))
	if(affecting && affecting.status == BODYPART_ROBOTIC)
		var/dam //changes repair text based on how much brute/burn was supplied
		if(brute_heal > burn_heal)
			dam = 1
		else
			dam = 0
		if((brute_heal > 0 && affecting.brute_dam > 0) || (burn_heal > 0 && affecting.burn_dam > 0))
			if(affecting.heal_damage(brute_heal, burn_heal, 0, BODYPART_ROBOTIC))
				H.update_damage_overlays()
			user.visible_message(span_notice("[user] has fixed some of the [dam ? "dents on" : "burnt wires in"] [H]'s [affecting.name]."), \
			span_notice("I fix some of the [dam ? "dents on" : "burnt wires in"] [H == user ? "your" : "[H]'s"] [affecting.name]."))
			return 1 //successful heal
		else
			to_chat(user, span_warning("[affecting] is already in good condition!"))

///Is the passed in mob an admin ghost
/proc/IsAdminGhost(mob/user)
	if(!user)		//Are they a mob? Auto interface updates call this with a null src
		return
	if(!user.client) // Do they have a client?
		return
	if(!isobserver(user)) // Are they a ghost?
		return
	if(!check_rights_for(user.client, R_ADMIN)) // Are they allowed?
		return
	if(!user.client.AI_Interact) // Do they have it enabled?
		return
	return TRUE

/**
	* Offer control of the passed in mob to dead player
	*
	* Automatic logging and uses pollCandidatesForMob, how convenient
	*/
/proc/offer_control(mob/M)
	to_chat(M, "Control of your mob has been offered to dead players.")
	if(usr)
		log_admin("[key_name(usr)] has offered control of ([key_name(M)]) to ghosts.")
		message_admins("[key_name_admin(usr)] has offered control of ([ADMIN_LOOKUPFLW(M)]) to ghosts")
	var/poll_message = "Do you want to play as [M.real_name]?"
	if(M.mind && M.mind.assigned_role)
		poll_message = "[poll_message] Job:[M.mind.assigned_role]."
	if(M.mind && M.mind.special_role)
		poll_message = "[poll_message] Status:[M.mind.special_role]."
	else if(M.mind)
		var/datum/antagonist/A = M.mind.has_antag_datum(/datum/antagonist/)
		if(A)
			poll_message = "[poll_message] Status:[A.name]."
	var/list/mob/candidates = pollCandidatesForMob(poll_message, ROLE_PAI, null, FALSE, 100, M)

	if(LAZYLEN(candidates))
		var/mob/C = pick(candidates)
		to_chat(M, "Your mob has been taken over by a ghost!")
		message_admins("[key_name_admin(C)] has taken control of ([ADMIN_LOOKUPFLW(M)])")
		M.ghostize(0,drawskip=TRUE)
		M.key = C.key
		if(!QDELETED(C))
			qdel(C)
		return TRUE
	else
		to_chat(M, "There were no ghosts willing to take control.")
		message_admins("No ghosts were willing to take control of [ADMIN_LOOKUPFLW(M)])")
		return FALSE

///Is the mob a flying mob
/mob/proc/is_flying(mob/M = src)
	if(M.movement_type & FLYING)
		return 1
	else
		return 0

///Clicks a random nearby mob with the source from this mob
/mob/proc/click_random_mob()
	var/list/nearby_mobs = list()
	for(var/mob/living/L in range(1, src))
		if(L!=src)
			nearby_mobs |= L
	if(nearby_mobs.len)
		var/mob/living/T = pick(nearby_mobs)
		ClickOn(T)

/// Logs a message in a mob's individual log, and in the global logs as well if log_globally is true
/mob/log_message(message, message_type, color=null, log_globally = TRUE)
	if(!LAZYLEN(message))
		stack_trace("Empty message")
		return

	// Cannot use the list as a map if the key is a number, so we stringify it (thank you BYOND)
	// Use string interpolation instead of num2text to avoid scientific notation for large numbers.
	// num2text(1048576) produces "1.04858e+06" which text2num() parses as 1048580,
	// causing LOG_NPC_SAY (1<<20 = 1048576) to be stored incorrectly and match against wrong filters.
	var/smessage_type = "[message_type]"

	if(client)
		if(!islist(client.player_details.logging[smessage_type]))
			client.player_details.logging[smessage_type] = list()

	if(!islist(logging[smessage_type]))
		logging[smessage_type] = list()

	var/colored_message = message
	if(color)
		if(color[1] == "#")
			colored_message = "<font color=[color]>[message]</font>"
		else
			colored_message = "<font color='[color]'>[message]</font>"

	//Removed sorting by message type, now sorts by timestamp regardless of message type
	var/list/timestamped_message = list("\[[time_stamp(format = "YYYY-MM-DD hh:mm:ss")]\] [key_name(src)] [loc_name(src)] (LOG #[LAZYLEN(logging[smessage_type])])" = colored_message)

	logging[smessage_type] += timestamped_message

	if(client)
		client.player_details.logging[smessage_type] += timestamped_message

	..()

///Can the mob hear
/mob/proc/can_hear()
	. = TRUE

/**
	* Examine text for traits shared by multiple types.
	*
	* I wish examine was less copypasted. (oranges say, be the change you want to see buddy)
	*/
/mob/proc/common_trait_examine()

/**
	* Get the list of keywords for policy config
	*
	* This gets the type, mind assigned roles and antag datums as a list, these are later used
	* to send the user relevant headadmin policy config
	*/
/mob/proc/get_policy_keywords()
	. = list()
	. += "[type]"
	if(mind)
		. += mind.assigned_role
		. += mind.special_role //In case there's something special leftover, try to avoid
		for(var/datum/antagonist/A as anything in mind.antag_datums)
			. += "[A.type]"

///Can the mob see reagents inside of containers?
/mob/proc/can_see_reagents()
	return stat == DEAD || has_unlimited_silicon_privilege //Dead guys and silicons can always see reagents

/mob/proc/can_identify_reagents(atom/A)
	if(can_see_reagents())
		return TRUE
	return Adjacent(A) && (get_skill_level(/datum/skill/craft/alchemy) >= SKILL_LEVEL_APPRENTICE || HAS_TRAIT(src, TRAIT_CICERONE))

/mob/proc/get_role_title()
	var/used_title
	var/datum/migrant_role/migrant = migrant_type ? MIGRANT_ROLE(migrant_type) : null
	if(migrant?.job_type == /datum/job/roguetown/migrant)
		used_title = migrant.name
		if(migrant.advjob_examine && advjob)
			used_title = advjob
	else if(job)
		var/datum/job/J = SSjob.GetJob(job)
		if(!J)
			return "unknown"
		used_title =	J.display_title || J.title
		if(J.f_title && (titles_pref == TITLES_F))
			used_title = J.f_title
		if(J.advjob_examine && !override_advclass_examine)
			used_title = advjob
	return used_title

///Is the passed in mob a ghost with admin powers, doesn't check for AI interact like isAdminGhost() used to
/proc/isAdminObserver(mob/user)
	if(!user) //Are they a mob? Auto interface updates call this with a null src
		return
	if(!user.client) // Do they have a client?
		return
	if(!isobserver(user)) // Are they a ghost?
		return
	if(!check_rights_for(user.client, R_ADMIN)) // Are they allowed?
		return
	return TRUE

///Returns TRUE/FALSE on whether the mob is an Admin Ghost AI.
///This requires this snowflake check because AI interact gives the access to the mob's client, rather
///than the mob like everyone else, and we keep it that way so they can't accidentally give someone Admin AI access.
/proc/isAdminGhostAI(mob/user)
	if(!isAdminObserver(user))
		return FALSE
	if(!HAS_TRAIT_FROM(user.client, TRAIT_AI_ACCESS, ADMIN_TRAIT)) // Do they have it enabled?
		return FALSE
	return TRUE
