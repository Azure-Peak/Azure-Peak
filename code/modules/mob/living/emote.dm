/* EMOTE DATUMS */
/datum/emote/living
	mob_type_allowed_typecache = /mob/living
	mob_type_blacklist_typecache = list(/mob/living/brain)
	var/target_prompt


/mob/living/check_emote(message, forced) // this fixes when typed emotes (*hug, *hugs) didn't behave like using the verbs, hooray!!!
	if(!forced && copytext_char(message, 1, 2) == "*")
		var/act = LOWER_TEXT(trim(copytext_char(message, 2)))
		for(var/datum/emote/living/E in GLOB.emote_list[act])
			if(E.target_prompt)
				emote(act, intentional = TRUE, targetted = TRUE, custom_me = TRUE)
				return 1
	return ..()

/datum/emote/living/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE, animal = FALSE, quiet = FALSE)
	if(!targetted)
		return ..()
	if(!can_run_emote(user, TRUE, intentional))
		return FALSE

	var/mob/living/target
	var/list/targets = get_emote_targets(user)
	if(length(targets))
		target = tgui_input_list(user, target_prompt || "Who?", capitalize(key), targets, timeout = 15 SECONDS)
		if(!target)
			return FALSE
		if(QDELETED(user) || world.time < user.next_emote || !can_run_emote(user, TRUE, intentional)) // just 2 make sure in case of lagspikes
			return FALSE
		if(!(target in get_emote_targets(user)))
			to_chat(user, span_warning("They're no longer close enough."))
			return FALSE
		params = target.name
		adjacentaction(user, target) // before the parent, as it can change message_param
	else if(!message)
		to_chat(user, span_warning("There's no one within reach."))
		return FALSE

	return ..(user, params, type_override, intentional, FALSE, animal, quiet) // targetted = FALSE so the base proc doesn't open its own menu.

/datum/emote/living/proc/get_emote_targets(mob/user)
	. = list()
	for(var/mob/living/L in view(targetrange, user))
		if(L == user || L.rogue_sneaking || L.name == "Unknown")
			continue
		if(targetrange <= 2 && !user.Adjacent(L))
			continue
		. += L

/datum/emote/living/blush
	key = "blush"
	key_third_person = "blushes"
	message = "blushes."

/datum/emote/living/vomit
	key = "vomit"
	key_third_person = "vomits"
	message = "pukes!"
	emote_type = EMOTE_VISIBLE
	show_runechat = TRUE

/mob/living/carbon/human/verb/emote_vomit()
	set name = "Vomit"
	set category = "Emotes"
	emote("vomit", intentional = TRUE)

/datum/emote/living/vomit/run_emote(mob/user, params, type_override, intentional, targetted, animal)
	if(!iscarbon(user))
		return FALSE
	if(isconstruct(user))
		return FALSE

	var/mob/living/carbon/vomiter = user

	if(vomiter.has_stress_event(/datum/stressevent/vomitself))
		to_chat(vomiter, span_warning("I already puked once. It won't come out!"))
		return FALSE

	vomiter.vomit(20, FALSE, TRUE, 1, TRUE, FALSE, FALSE, TRUE)
	return TRUE

/datum/emote/living/pray
	key = "pray"
	key_third_person = "prays"
	message = "prays something."
	restraint_check = FALSE
	emote_type = EMOTE_VISIBLE
	// We let people pray unconcious for death-gasp style prayers in crit.
	stat_allowed = list(CONSCIOUS, UNCONSCIOUS)

/mob/living/carbon/human/verb/emote_pray()
	set name = "Pray"
	set category = "Emotes"

	emote("pray", intentional = TRUE)

//Also see how prayers work in '/code/datums/gods/_patron.dm' for how patrons hear and filter prayers based on profanity, etc.
/datum/emote/living/pray/run_emote(mob/user, params, type_override, intentional)
	if(!can_run_emote(user, TRUE, intentional))
		return FALSE
	var/mob/living/carbon/follower = user
	var/datum/patron/patron = follower.patron

	var/prayer = tgui_input_text(user, "Whisper your prayer:", "Prayer", max_length = MAX_MESSAGE_LEN, encode = FALSE)
	if(!prayer || QDELETED(follower) || !can_run_emote(follower, TRUE, intentional))
		return FALSE
	prayer = sanitize(prayer)
	if(!prayer)
		return FALSE

	// Stops prayers if you don't meet your patron's requirements to pray.
	if(!patron?.can_pray(follower))
		return
	//If your patron can hear your prayer (long enough, no bad words, etc.)
	if(!patron.hear_prayer(follower, prayer))
		return
	follower.sate_addiction(/datum/charflaw/addiction/godfearing)

	var/devout = FALSE
	if(ishuman(follower))
		var/mob/living/carbon/human/hfollower = follower
		for(var/datum/charflaw/cf in hfollower.charflaws)
			if(istype(cf, /datum/charflaw/addiction/godfearing))
				devout = TRUE
				break

	/* admin stuff - tells you the followers name, key, and what patron they follow */
	var/follower_ident = "[follower.key]/([follower.real_name]) ([devout ? "devout " : ""]follower of [patron])"
	message_admins("[follower_ident] [ADMIN_DN(follower)] [ADMIN_FLW(follower)] prays: [span_info(prayer)]")
	user.log_message("(follower of [patron]) prays: [prayer]", LOG_GAME)

	follower.whisper(prayer, sanitize=FALSE) // we already sanitized this above

	if(SEND_SIGNAL(follower, COMSIG_CARBON_PRAY, prayer) & CARBON_PRAY_CANCEL)
		return

// Suicide prayer emote granted by the Hollow virtue.
/datum/emote/living/praysuicide
	key = "praysuicide"
	key_third_person = "utters their last words"
	message = ""
	stat_allowed = list(CONSCIOUS, UNCONSCIOUS)
	show_runechat = FALSE
	emote_type = EMOTE_VISIBLE
	restraint_check = FALSE

/datum/emote/living/praysuicide/run_emote(mob/user, params, type_override, intentional)
	var/mob/living/L = user
	if(!L || !(/mob/living/carbon/human/proc/praysuicide in L.verbs)) 	// Only those granted the verb (Hollow virtue) may do this, even when typed with *.
		return FALSE
	if(!can_run_emote(L, TRUE, intentional))
		return FALSE

	var/manner = tgui_input_list(L, "How will your patron take you?", "Last Rites", list("Cancel", "Quietly", "Violently", "Smited", "Gibbed")) 	// Cancel is first, so it is on top and preselected. Closing the window also cancels.
	if(!manner || manner == "Cancel" || QDELETED(L) || L.stat == DEAD)
		return FALSE

	var/lastmsg = tgui_input_text(L, "Whisper your final words. Cancel or close this to live.", "Last Words", max_length = MAX_MESSAGE_LEN, encode = FALSE)
	if(!lastmsg || QDELETED(L) || !can_run_emote(L, TRUE, intentional))
		return FALSE

	to_chat(L, span_danger("I offer my soul to [L.patron.name]."))
	L.whisper(lastmsg)

	switch(manner)
		if("Quietly")
			L.visible_message(span_warning("[L] grows very still."))
		if("Violently")
			L.visible_message(span_warning("[L] begins to convulse violently!"))
			L.Jitter(5 SECONDS)
			shake_camera(L, 30, 1)
			L.emote("painscream", forced = TRUE)
		if("Smited")
			L.visible_message(span_warning("The air crackles around [L]!"))
			shake_camera(L, 30, 1)
		if("Gibbed")
			L.visible_message(span_warning("[L] suddenly begins contorting in extreme agony!"))
			L.Jitter(5 SECONDS)
			shake_camera(L, 30, 2)
			L.emote("superagony", forced = TRUE)
	sleep(3 SECONDS)

	if(QDELETED(L) || L.stat == DEAD)
		return FALSE
	L.suicide_log()

	switch(manner)
		if("Quietly")
			L.visible_message(span_danger("[L] quietly slumps over... Huh?"))
			L.death()
		if("Violently")
			L.add_splatter_floor(get_turf(L))
			L.visible_message(span_danger("[L]'s body breaks apart from within, and [L.p_they()] collapses, foaming at the mouth!"))
			L.death()
		if("Smited")
			new /obj/effect/temp_visual/thunderstrike_actual(get_turf(L))
			playsound(L, 'sound/magic/lightning.ogg', 100, TRUE)
			L.add_splatter_floor(get_turf(L))
			L.visible_message(span_danger("[L] is struck down by divine lightning, crumbling to dust!"))
			L.dust()
		if("Gibbed")
			L.add_splatter_floor(get_turf(L))
			L.visible_message(span_danger("[L] spontaneously explodes into bits and leftovers!"))
			L.gib()
	return TRUE

/datum/emote/living/meditate
	key = "meditate"
	key_third_person = "meditates"
	message = "meditates."
	restraint_check = FALSE
	emote_type = EMOTE_VISIBLE

/mob/living/carbon/human/verb/emote_meditate()
	set name = "Meditate"
	set category = "Emotes"

	emote("meditate", intentional = TRUE)

/datum/emote/living/meditate/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	to_chat(user, span_green("You focus inwards..."))
	for(var/cycle in 1 to 3)
		if(!do_after(user, 10 SECONDS))
			return
		SEND_SIGNAL(user, COMSIG_MOB_MEDITATED)
	if(HAS_TRAIT(user, TRAIT_IRONMAN))
		var/mob/living/U = user
		var/percent = U.max_energy * 0.3
		user.add_stress(/datum/stressevent/meditation_ironman)
		user.energy_add(percent)
		playsound(user, 'sound/misc/machineyes.ogg', 25)
	else if(HAS_TRAIT(user, TRAIT_UNDIVIDED))
		user.add_stress(/datum/stressevent/meditation_undivided)
		playsound(user, 'sound/magic/undivided_bless.ogg', 20)
	else
		user.add_stress(/datum/stressevent/meditation)

/datum/emote/living/bow
	key = "bow"
	key_third_person = "bows"
	message = "bows."
	message_param = "bows to %t."
	restraint_check = TRUE
	emote_type = EMOTE_VISIBLE
	targetrange = 4
	target_prompt = "Who do you want to bow to?"

// A curtsy behaves exactly like a bow, only the words differ.
/datum/emote/living/bow/curtsy
	key = "curtsy"
	key_third_person = "curtsies"
	message = "curtsies."
	message_param = "curtsies to %t."
	target_prompt = "Who do you want to curtsy to?"

/datum/emote/living/bow/adjacentaction(mob/user, mob/target)
	. = ..()
	if(!ishuman(target))
		return
	var/mob/living/carbon/human/H = target
	if(H.stat == CONSCIOUS && HAS_TRAIT(H, TRAIT_NOBLE))
		H.add_stress(/datum/stressevent/noble_bowed_to)

/mob/living/carbon/human/verb/emote_bow()
	set name = "Bow"
	set category = "Emotes"

	emote("bow", intentional = TRUE, targetted = TRUE)

/mob/living/carbon/human/verb/emote_curtsy()
	set name = "Curtsy"
	set category = "Emotes"

	emote("curtsy", intentional = TRUE, targetted = TRUE)

/datum/emote/living/burp
	key = "burp"
	key_third_person = "burps"
	message = "burps."
	message_muffled = "makes a muffled noise."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_burp()
	set name = "Burp"
	set category = "Emotes.Noises"

	emote("burp", intentional = TRUE)

/datum/emote/living/choke
	key = "choke"
	key_third_person = "chokes"
	message = "chokes!"
	emote_type = EMOTE_AUDIBLE
	ignore_silent = TRUE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_choke()
	set name = "Choke"
	set category = "Emotes.Noises"

	emote("choke", intentional = TRUE)

/datum/emote/living/cross
	key = "crossarms"
	key_third_person = "crossesarms"
	message = "crosses their arms."
	restraint_check = TRUE
	emote_type = EMOTE_VISIBLE

/mob/living/carbon/human/verb/emote_crossarms()
	set name = "Cross Arms"
	set category = "Emotes"

	emote("crossarms", intentional = TRUE)

/datum/emote/living/collapse
	key = "collapse"
	key_third_person = "collapses"
	message = "collapses."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/datum/emote/living/collapse/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(. && isliving(user))
		var/mob/living/L = user
		L.Unconscious(40)

/datum/emote/living/whisper
	key = "whisper"
	key_third_person = "whispers"
	message = "whispers."
	message_mime = "appears to whisper."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/datum/emote/living/aggro
	key = "aggro"
	key_third_person = "aggro"
	message = ""
	nomsg = TRUE
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/datum/emote/living/cough
	key = "cough"
	key_third_person = "coughs"
	message = "coughs."
	message_muffled = "makes a muffled noise."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_cough()
	set name = "Cough"
	set category = "Emotes.Noises"

	emote("cough", intentional = TRUE)

/datum/emote/living/clearthroat
	key = "clearthroat"
	key_third_person = "clearsthroat"
	message = "clears their throat."
	message_muffled = "makes a muffled noise."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_clearthroat()
	set name = "Clear Throat"
	set category = "Emotes.Noises"

	emote("clearthroat", intentional = TRUE)

/datum/emote/living/dance
	key = "dance"
	key_third_person = "dances"
	message = "dances."
	restraint_check = TRUE
	emote_type = EMOTE_VISIBLE

/mob/living/carbon/human/verb/emote_dance()
	set name = "Dance"
	set category = "Emotes"

	emote("dance", intentional = TRUE)

/datum/emote/living/deathgasp
	key = ""
	key_third_person = ""
	message = "gasps out their last breath."
	message_simple =	"falls limp."
	stat_allowed = UNCONSCIOUS

/datum/emote/living/deathgasp/run_emote(mob/user, params, type_override, intentional)
	var/mob/living/simple_animal/S = user
	if(istype(S) && S.deathmessage)
		message_simple = S.deathmessage
	. = ..()
	message_simple = initial(message_simple)
	if(. && user.deathsound)
		if(isliving(user))
			var/mob/living/L = user
			if(!L.can_speak_vocal() || L.oxyloss >= 50)
				return //stop the sound if oxyloss too high/cant speak
		playsound(user, user.deathsound, 200, TRUE, TRUE)

/datum/emote/living/drool
	key = "drool"
	key_third_person = "drools"
	message = "drools."
	emote_type = EMOTE_VISIBLE

/mob/living/carbon/human/verb/emote_drool()
	set name = "Drool"
	set category = "Emotes"

	emote("drool", intentional = TRUE)

/datum/emote/living/faint
	key = "faint"
	key_third_person = "faints"
	message = "faints."
	emote_type = EMOTE_VISIBLE

/mob/living/carbon/human/verb/emote_faint()
	set name = "Faint"
	set category = "Emotes"

	emote("faint", intentional = TRUE)

/datum/emote/living/faint/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(. && iscarbon(user))
		var/mob/living/carbon/L = user
		if(L.get_complex_pain() > (L.STAWIL * 9))
			L.setDir(2)
			L.SetUnconscious(200)
		else
			L.Knockdown(10)

/datum/emote/living/faint/playdead // the funni
	key = "playdead"
	key_third_person = "dies"
	message = "gasps out their last breath."

/mob/living/carbon/human/verb/emote_playdead()
	set name = "Play Dead"
	set category = "Emotes"

	emote("playdead", intentional = TRUE)

/datum/emote/living/faint/playdead/get_sound(mob/living/user) // we borrow the voice pack's deathgasp sound here
	key = "deathgasp"
	. = ..()
	key = initial(key)

/datum/emote/living/faint/playdead/run_emote(mob/user, params, type_override, intentional)
	. = ..() // the faint itself
	if(. && isliving(user))
		var/mob/living/L = user
		L.set_resting(TRUE, TRUE) // stay down until you choose to get up else this can be goofy

/datum/emote/living/frown
	key = "frown"
	key_third_person = "frowns"
	message = "frowns."
	emote_type = EMOTE_VISIBLE

/mob/living/carbon/human/verb/emote_frown()
	set name = "Frown"
	set category = "Emotes"

	emote("frown", intentional = TRUE)

/datum/emote/living/gag
	key = "gag"
	key_third_person = "gags"
	message = "gags."
	emote_type = EMOTE_AUDIBLE
	ignore_silent = TRUE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_gag()
	set name = "Gag"
	set category = "Emotes.Noises"

	emote("gag", intentional = TRUE)

/datum/emote/living/gasp
	key = "gasp"
	key_third_person = "gasps"
	message = "gasps!"
	message_muffled = "makes a muffled noise."
	emote_type = EMOTE_AUDIBLE
	stat_allowed = UNCONSCIOUS
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_gasp()
	set name = "Gasp"
	set category = "Emotes.Noises"

	emote("gasp", intentional = TRUE)

/datum/emote/living/breathgasp
	key = "breathgasp"
	key_third_person = "breathgasps"
	message = "gasps for air!"
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/datum/emote/living/giggle
	key = "giggle"
	key_third_person = "giggles"
	message = "giggles."
	message_mime = "giggles silently!"
	message_muffled = "makes a muffled giggle."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE
	needs_emotion = TRUE

/datum/emote/living/giggle/run_emote(mob/living/user, params, type_override, intentional)
	. = ..()
	if(.)
		// Apply Xylix buff to those with the trait who hear the giggling
		// Only apply if the hearer is not the one laughing
		for(var/mob/living/carbon/human/H in hearers(7, user))
			if(H == user || !H.client)
				continue
			if(HAS_TRAIT(H, TRAIT_XYLIX) && !H.has_status_effect(/datum/status_effect/buff/xylix_joy))
				H.apply_status_effect(/datum/status_effect/buff/xylix_joy)
				to_chat(H, span_info("The giggling brings a smile to my face, and fortune to my steps!"))

/mob/living/carbon/human/verb/emote_giggle()
	set name = "Giggle"
	set category = "Emotes.Noises"

	emote("giggle", intentional = TRUE)

/datum/emote/living/chuckle
	key = "chuckle"
	key_third_person = "chuckles"
	message = "chuckles."
	message_muffled = "makes a muffled chuckle."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE
	needs_emotion = TRUE

/datum/emote/living/chuckle/run_emote(mob/living/user, params, type_override, intentional)
	. = ..()
	if(.)
		// Apply Xylix buff to those with the trait who hear the chuckling
		// Only apply if the hearer is not the one chuckling
		for(var/mob/living/carbon/human/H in hearers(7, user))
			if(H == user || !H.client)
				continue
			if(HAS_TRAIT(H, TRAIT_XYLIX) && !H.has_status_effect(/datum/status_effect/buff/xylix_joy))
				H.apply_status_effect(/datum/status_effect/buff/xylix_joy)
				to_chat(H, span_info("The chuckling brings a smile to my face, and fortune to my steps!"))

/mob/living/carbon/human/verb/emote_chuckle()
	set name = "Chuckle"
	set category = "Emotes.Noises"

	emote("chuckle", intentional = TRUE)

/datum/emote/living/glare
	key = "glare"
	key_third_person = "glares"
	message = "glares."
	message_param = "glares at %t."
	emote_type = EMOTE_VISIBLE

/mob/living/carbon/human/verb/emote_glare()
	set name = "Glare"
	set category = "Emotes"

	emote("glare", intentional = TRUE)

/datum/emote/living/grin
	key = "grin"
	key_third_person = "grins"
	message = "grins."
	emote_type = EMOTE_VISIBLE
/mob/living/carbon/human/verb/emote_grin()
	set name = "Grin"
	set category = "Emotes"

	emote("grin", intentional = TRUE)

/datum/emote/living/groan
	key = "groan"
	key_third_person = "groans"
	message = "groans."
	message_muffled = "makes a muffled groan."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE
	needs_emotion = TRUE

// Attack blip played randomly.
/datum/emote/living/attack
	key = "attack"
	key_third_person = "attacks"
	message = ""
	nomsg = TRUE
	message_muffled = "makes a muffled groan."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_groan()
	set name = "Groan"
	set category = "Emotes.Noises"

	emote("groan", intentional = TRUE)

/datum/emote/living/grimace
	key = "grimace"
	key_third_person = "grimaces"
	message = "grimaces."
	emote_type = EMOTE_VISIBLE
/mob/living/carbon/human/verb/emote_grimace()
	set name = "Grimace"
	set category = "Emotes"

	emote("grimace", intentional = TRUE)

/datum/emote/living/jump
	key = "jump"
	key_third_person = "jumps"
	message = "jumps!"
	restraint_check = TRUE

/datum/emote/living/leap
	key = "leap"
	key_third_person = "leaps"
	message = "leaps!"
	restraint_check = TRUE
	only_forced_audio = TRUE

/datum/emote/living/kiss
	key = "kiss"
	key_third_person = "kisses"
	message = "blows a kiss."
	message_param = "kisses %t."
	emote_type = EMOTE_VISIBLE
	use_params_for_runechat = TRUE
	target_prompt = "Who do you want to kiss?"

/mob/living/carbon/human/verb/emote_kiss()
	set name = "Kiss"
	set category = "Emotes"

	emote("kiss", intentional = TRUE, targetted = TRUE)

/datum/emote/living/kiss/adjacentaction(mob/user, mob/target)
	. = ..()
	message_param = initial(message_param) // re
	if(!user || !target)
		return
	if(ishuman(user) && ishuman(target))
		var/mob/living/carbon/human/H = user
		if(H.zone_selected == BODY_ZONE_PRECISE_MOUTH)
			var/obj/item/clothing/mask/cigarette/user_cig = H.get_item_by_slot(SLOT_MOUTH)
			var/obj/item/clothing/mask/cigarette/target_cig = target.get_item_by_slot(SLOT_MOUTH)
			if(istype(user_cig) && istype(target_cig))
				if(user_cig.lit && !target_cig.lit)
					target_cig.light(span_notice("[H] smoothly lights [target]'s [target_cig.name] with [H.p_their()] own during the kiss."))
				else if(!user_cig.lit && target_cig.lit)
					user_cig.light(span_notice("[H] smoothly lights [H.p_their()] [user_cig.name] from [target]'s own during the kiss."))
		var/do_change
		if(target.loc == user.loc)
			do_change = TRUE
		if(!do_change)
			if(H.pulling == target)
				do_change = TRUE
		if(do_change)
			if(H.zone_selected == BODY_ZONE_PRECISE_MOUTH)
				message_param = "kisses %t deeply."
			else if(H.zone_selected == BODY_ZONE_PRECISE_EARS)
				message_param = "kisses %t on the ear."
				if(!HAS_TRAIT(target, TRAIT_DECEIVING_MEEKNESS) && !HAS_TRAIT(target, TRAIT_NOMOOD))
					var/mob/living/carbon/human/E = target
					if(iself(E) || ishalfelf(E) || isdarkelf(E) || issunelf(E))
						if(!E.cmode)
							to_chat(target, span_love("It tickles..."))
							E.emote("eflick", intentional = TRUE)
			else if(H.zone_selected == BODY_ZONE_PRECISE_R_EYE || H.zone_selected == BODY_ZONE_PRECISE_L_EYE)
				message_param = "kisses %t on the brow."
			else if(H.zone_selected == BODY_ZONE_PRECISE_SKULL)
				message_param = "kisses %t on the forehead."
			else if(H.zone_selected == BODY_ZONE_HEAD)
				message_param = "kisses %t on the cheek."
			else
				message_param = "kisses %t on \the [parse_zone(H.zone_selected)]."
		if(HAS_TRAIT(target, TRAIT_CAUSTIC) && get_location_accessible(user, BODY_ZONE_PRECISE_MOUTH) && get_location_accessible(target, H.zone_selected))
			if(user.show_redflash())
				user.flash_fullscreen("redflash1")
			to_chat(user, span_smallred("Ouch..."))
		if(HAS_TRAIT(user, TRAIT_CAUSTIC) && get_location_accessible(target, H.zone_selected))
			if(target.show_redflash())
				target.flash_fullscreen("redflash1")
			to_chat(target, span_smallred("Ouch...")) // note that this doesn't deal real pain to prevent people from. like. spamming kisses to paincrit? as funny as that would be
	playsound(target.loc, pick('sound/vo/kiss (1).ogg','sound/vo/kiss (2).ogg'), 100, FALSE, -1)
	if(user.mind)
		record_round_statistic(STATS_KISSES_MADE)

/datum/emote/living/lick
	key = "lick"
	key_third_person = "licks"
	message = "licks their lips."
	message_param = "licks %t."
	emote_type = EMOTE_VISIBLE
	use_params_for_runechat = TRUE
	target_prompt = "Who do you want to lick?"

/mob/living/carbon/human/verb/emote_lick()
	set name = "Lick"
	set category = "Emotes"
	emote("lick", intentional = TRUE, targetted = TRUE)

/datum/emote/living/lick/adjacentaction(mob/user, mob/target)
	. = ..()
	message_param = initial(message_param)
	if(!user || !target)
		return
	if(ishuman(user) && ishuman(target))
		var/mob/living/carbon/human/J = user
		var/do_change
		if(target.loc == user.loc)
			do_change = TRUE
		if(!do_change)
			if(J.pulling == target)
				do_change = TRUE
		if(do_change)
			if(J.zone_selected == BODY_ZONE_PRECISE_MOUTH)
				message_param = "licks %t lips."
			else if(J.zone_selected == BODY_ZONE_PRECISE_EARS)
				message_param = "licks the ear of %t."
				if(!HAS_TRAIT(target, TRAIT_DECEIVING_MEEKNESS) && !HAS_TRAIT(target, TRAIT_NOMOOD))
					var/mob/living/carbon/human/O = target
					if(iself(O) || ishalfelf(O) || isdarkelf(O) || issunelf(O))
						if(!O.cmode)
							to_chat(target, span_love("It tickles..."))
							O.emote("eflick", intentional = TRUE)
			else if(J.zone_selected == BODY_ZONE_PRECISE_GROIN)
				message_param = "licks %t between the legs."
				to_chat(target, span_love("That feels nice..."))
			else if(J.zone_selected == BODY_ZONE_HEAD)
				message_param = "licks %t on the cheek."
			else
				message_param = "licks %t on the [parse_zone(J.zone_selected)]."
		if(HAS_TRAIT(target, TRAIT_CAUSTIC) && get_location_accessible(user, BODY_ZONE_PRECISE_MOUTH) && get_location_accessible(target, J.zone_selected))
			if(user.show_redflash())
				user.flash_fullscreen("redflash1")
			to_chat(user, span_smallred("Ouch..."))
		if(HAS_TRAIT(user, TRAIT_CAUSTIC) && get_location_accessible(target, J.zone_selected))
			if(target.show_redflash())
				target.flash_fullscreen("redflash1")
			to_chat(target, span_smallred("Ouch..."))
	playsound(target.loc, pick("sound/vo/lick.ogg"), 100, FALSE, -1)

/datum/emote/living/spit
	key = "spit"
	key_third_person = "spits"
	message = "spits on the ground."
	message_param = "spits on %t."
	emote_type = EMOTE_VISIBLE
	target_prompt = "Who do you want to spit on?"

/mob/living/carbon/human/verb/emote_spit()
	set name = "Spit"
	set category = "Emotes"

	emote("spit", intentional = TRUE, targetted = TRUE)


/datum/emote/living/spit/run_emote(mob/user, params, type_override, intentional)
	message_param = initial(message_param) // reset
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		if(H.mouth)
			if(H.mouth.spitoutmouth)
				H.visible_message(span_warning("[H] spits out [H.mouth]."))
				H.dropItemToGround(H.mouth, silent = FALSE)
			return
	..()

/datum/emote/living/spit/adjacentaction(mob/user, mob/target)
	. = ..()
	if(!user || !target)
		return
	if(user.gender == MALE)
		playsound(target.loc, pick('sound/vo/male/gen/spit.ogg'), 100, FALSE, -1)
	else
		playsound(target.loc, pick('sound/vo/female/gen/spit.ogg'), 100, FALSE, -1)


/datum/emote/living/hug
	key = "hug"
	key_third_person = "hugs"
	message = ""
	message_param = "hugs %t."
	emote_type = EMOTE_VISIBLE
	restraint_check = TRUE
	target_prompt = "Who do you want to hug?"

/mob/living/carbon/human/verb/emote_hug()
	set name = "Hug"
	set category = "Emotes"

	emote("hug", intentional = TRUE, targetted = TRUE)

/datum/emote/living/hug/adjacentaction(mob/user, mob/target)
	. = ..()
	if(!user || !target)
		return
	if(ishuman(target))
		playsound(target.loc, pick('sound/vo/hug.ogg'), 100, FALSE, -1)
		if(HAS_TRAIT(target, TRAIT_CAUSTIC) && (get_location_accessible(user, BODY_ZONE_CHEST) || get_location_accessible(user, BODY_ZONE_L_ARM) || get_location_accessible(user, BODY_ZONE_R_ARM)) && (get_location_accessible(target, BODY_ZONE_CHEST) || get_location_accessible(target, BODY_ZONE_L_ARM) || get_location_accessible(target, BODY_ZONE_R_ARM))) // basically if you both leave chest/arms uncovered. owie
			if(user.show_redflash())
				user.flash_fullscreen("redflash1")
			to_chat(user, span_smallred("Ouch..."))
		if(HAS_TRAIT(user, TRAIT_CAUSTIC) && (get_location_accessible(user, BODY_ZONE_CHEST) || get_location_accessible(user, BODY_ZONE_L_ARM) || get_location_accessible(user, BODY_ZONE_R_ARM)) && (get_location_accessible(target, BODY_ZONE_CHEST) || get_location_accessible(target, BODY_ZONE_L_ARM) || get_location_accessible(target, BODY_ZONE_R_ARM)))
			if(target.show_redflash())
				target.flash_fullscreen("redflash1")
			to_chat(target, span_smallred("Ouch...")) // note that this doesn't deal real pain to prevent people from. like. spamming hugs to paincrit?
		if(user.mind)
			record_round_statistic(STATS_HUGS_MADE)
			SEND_SIGNAL(user, COMSIG_MOB_HUGGED, target)

/datum/emote/living/holdbreath
	key = "hold"
	key_third_person = "holds"
	message = null

/mob/living/carbon/human/verb/emote_hold()
	set name = "Hold Breath"
	set category = "Emotes"
	emote("hold", intentional = TRUE)

/datum/emote/living/holdbreath/can_run_emote(mob/living/user, status_check = TRUE, intentional)
	. = ..()
	if(!.)
		return FALSE
	return TRUE

/datum/emote/living/holdbreath/run_emote(mob/user, params, type_override, intentional)
	if(!ishuman(user))
		return FALSE

	var/mob/living/carbon/human/H = user
	var/is_holding = HAS_TRAIT(H, TRAIT_HOLDBREATH)

	if(is_holding)
		REMOVE_TRAIT(H, TRAIT_HOLDBREATH, "[type]")
		H.visible_message(
			span_notice("[H] stops holding [H.p_their()] breath."),
			span_notice("You stop holding your breath.")
		)
	else
		ADD_TRAIT(H, TRAIT_HOLDBREATH, "[type]")
		H.visible_message(
			span_notice("[H] begins to hold [H.p_their()] breath."),
			span_notice("You begin to hold your breath.")
		)

	return TRUE


/datum/emote/living/slap
	key = "slap"
	key_third_person = "slaps"
	message = ""
	message_param = "slaps %t in the face."
	emote_type = EMOTE_VISIBLE
	restraint_check = TRUE
	target_prompt = "Who do you want to slap?"


/mob/living/carbon/human/verb/emote_slap()
	set name = "Slap"
	set category = "Emotes"

	emote("slap", intentional = TRUE, targetted = TRUE)

/datum/emote/living/slap/adjacentaction(mob/user, mob/target)
	. = ..()
	message_param = initial(message_param)
	if(!user || !target)
		return
	if(ishuman(user))
		var/mob/living/carbon/human/U = user
		if(U.zone_selected == BODY_ZONE_PRECISE_GROIN)
			message_param = "slaps %t's ass!"
		else if(U.zone_selected == BODY_ZONE_PRECISE_SKULL)
			message_param = "slaps %t's head!"
		else if(U.zone_selected == BODY_ZONE_PRECISE_L_HAND || U.zone_selected == BODY_ZONE_PRECISE_R_HAND)
			message_param = "slaps %t's hand!"
	if(ishuman(target))
		var/mob/living/carbon/human/H = target
		H.flash_fullscreen("redflash3")
		H.AdjustSleeping(-50)
		if(HAS_TRAIT(target, TRAIT_CAUSTIC) && get_location_accessible(user, BODY_ZONE_PRECISE_L_HAND))
			if(user.show_redflash())
				user.flash_fullscreen("redflash1")
			to_chat(user, span_smallred("Ouch..."))
		playsound(target.loc, 'sound/foley/slap.ogg', 100, TRUE, -1)

/datum/emote/living/pinch
	key = "pinch"
	key_third_person = "pinches"
	message = ""
	message_param = "pinches %t."
	emote_type = EMOTE_VISIBLE
	restraint_check = TRUE
	target_prompt = "Who do you want to pinch?"

/datum/emote/living/pinch/adjacentaction(mob/user, mob/target)
	. = ..()
	if(!user || !target)
		return
	if(ishuman(target))
		var/mob/living/carbon/human/H = target
		H.flash_fullscreen("redflash1")
	if(HAS_TRAIT(target, TRAIT_CAUSTIC))
		if(user.show_redflash())
			user.flash_fullscreen("redflash1")
		to_chat(user, span_smallred("Ouch..."))

/mob/living/carbon/human/verb/emote_pinch()
	set name = "Pinch"
	set category = "Emotes"

	emote("pinch", intentional = TRUE, targetted = TRUE)

/datum/emote/living/laugh/run_emote(mob/user, params, type_override, intentional, targetted)
	. = ..()
	if(. && user.mind)
		record_round_statistic(STATS_LAUGHS_MADE)

/datum/emote/living/laugh
	key = "laugh"
	key_third_person = "laughs"
	message = "laughs."
	message_mime = "laughs silently!"
	message_muffled = "makes a muffled laugh."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE
	needs_emotion = TRUE

/datum/emote/living/laugh/can_run_emote(mob/living/user, status_check = TRUE , intentional)
	. = ..()
	if(. && iscarbon(user))
		var/mob/living/carbon/C = user
		return !C.silent

/datum/emote/living/laugh/run_emote(mob/living/user, params, type_override, intentional)
	. = ..()
	if(.)
		// Apply Xylix buff to those with the trait who hear the laughter
		// Only apply if the hearer is not the one laughing
		for(var/mob/living/carbon/human/H in hearers(7, user))
			if(H == user || !H.client)
				continue
			if(HAS_TRAIT(H, TRAIT_XYLIX) && !H.has_status_effect(/datum/status_effect/buff/xylix_joy))
				H.apply_status_effect(/datum/status_effect/buff/xylix_joy)
				to_chat(H, span_info("The laughter brings a smile to my face, and fortune to my steps!"))

/mob/living/carbon/human/verb/emote_laugh()
	set name = "Laugh"
	set category = "Emotes.Noises"

	emote("laugh", intentional = TRUE)

/datum/emote/living/look
	key = "look"
	key_third_person = "looks"
	message = "stares blankly."
	message_param = "looks at %t."

/datum/emote/living/nod
	key = "nod"
	key_third_person = "nods"
	message = "nods."
	message_param = "nods at %t."
	emote_type = EMOTE_VISIBLE
/mob/living/carbon/human/verb/emote_nod()
	set name = "Nod"
	set category = "Emotes"

	emote("nod", intentional = TRUE)

/datum/emote/living/point
	key = "point"
	key_third_person = "points"
	message = "points."
	message_param = "points at %t."
	restraint_check = TRUE

/datum/emote/living/point/run_emote(mob/user, params, type_override, intentional)
	message_param = initial(message_param) // reset
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		if(H.get_num_arms() == 0)
			if(H.get_num_legs() != 0)
				message_param = "tries to point at %t with a leg, <span class='danger'>falling down</span> in the process!"
				H.Paralyze(20)
			else
				message_param = "<span class='danger'>bumps [user.p_their()] head on the ground</span> trying to motion towards %t."
				H.adjustOrganLoss(ORGAN_SLOT_BRAIN, 5)
	..()

/datum/emote/living/pout
	key = "pout"
	key_third_person = "pouts"
	message = "pouts."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/datum/emote/living/scream
	key = "scream"
	key_third_person = "screams"
	message = "screams!"
	message_mime = "acts out a scream!"
	message_muffled = "makes a muffled noise in attempt to scream!"
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE
	needs_emotion = TRUE

/mob/living/carbon/human/verb/emote_scream()
	set name = "Scream"
	set category = "Emotes.Noises"

	emote("scream", intentional = TRUE)

/datum/emote/living/scream/can_run_emote(mob/living/user, status_check = TRUE , intentional)
	. = ..()
	if(. && iscarbon(user))
		var/mob/living/carbon/C = user
		if(intentional)
			if(!C.stamina_add(10))
				to_chat(C, span_warning("I try to scream but my voice fails me."))
				. = FALSE

/datum/emote/living/scream/run_emote(mob/user, params, type_override, intentional, targetted)
	. = ..()
	if(. && user.mind)
		record_featured_stat(FEATURED_STATS_SCREAMERS, user)

/datum/emote/living/scream/painscream
	key = "painscream"
	message = "screams in pain!"
	emote_type = EMOTE_AUDIBLE
	only_forced_audio = TRUE
	show_runechat = FALSE
	needs_emotion = TRUE

/datum/emote/living/scream/painscream/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(.)
		user.shoutbubble()
		for(var/mob/living/carbon/human/L in viewers(7,user))
			if(L == user)
				L.sate_addiction(/datum/charflaw/addiction/masochist)
				continue
			if(L.has_flaw(/datum/charflaw/addiction/sadist))
				if(get_dist(L, user) <= 2 && L != user)
					L.sate_addiction(/datum/charflaw/addiction/sadist)

/datum/emote/living/scream/strain
	key = "strain"
	message = "strains themself!"
	emote_type = EMOTE_AUDIBLE
	only_forced_audio = TRUE
	show_runechat = FALSE

/datum/emote/living/scream/agony
	key = "agony"
	message = "screams in agony!"
	emote_type = EMOTE_AUDIBLE
	only_forced_audio = TRUE
	show_runechat = FALSE
	needs_emotion = TRUE

/datum/emote/living/scream/agony/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(.)
		user.shoutbubble()
		for(var/mob/living/carbon/human/L in viewers(7,user))
			if(L == user)
				L.sate_addiction(/datum/charflaw/addiction/masochist)
				continue
			if(get_dist(L, user) <= 2 && L != user)
				L.sate_addiction(/datum/charflaw/addiction/sadist)

/datum/emote/living/scream/superagony
	key = "superagony"
	message = "screams in ungodly agony!"
	emote_type = EMOTE_AUDIBLE
	only_forced_audio = TRUE
	show_runechat = FALSE
	needs_emotion = TRUE

/datum/emote/living/scream/superagony/run_emote(mob/user, pfarams, type_override, intentional)
	. = ..()
	if(.)
		user.shoutbubble()
		for(var/mob/living/carbon/human/L in viewers(7,user))
			if(L == user)
				L.sate_addiction(/datum/charflaw/addiction/masochist)
				continue
			if(get_dist(L, user) <= 2 && L != user)
				L.sate_addiction(/datum/charflaw/addiction/sadist)

/datum/emote/living/scream/firescream
	key = "firescream"
	nomsg = TRUE
	emote_type = EMOTE_AUDIBLE
	only_forced_audio = TRUE
	show_runechat = FALSE
	needs_emotion = TRUE

/datum/emote/living/scream/firescream/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(.)
		user.shoutbubble()
		for(var/mob/living/carbon/human/L in viewers(7,user))
			if(L == user)
				L.sate_addiction(/datum/charflaw/addiction/masochist)
				continue
			if(get_dist(L, user) <= 2 && L != user)
				L.sate_addiction(/datum/charflaw/addiction/sadist)

/datum/emote/living/aggro
	key = "aggro"
	emote_type = EMOTE_AUDIBLE
	nomsg = TRUE
	only_forced_audio = TRUE
	show_runechat = FALSE

/datum/emote/living/idle
	key = "idle"
	emote_type = EMOTE_AUDIBLE
	nomsg = TRUE
	only_forced_audio = TRUE
	show_runechat = FALSE

/datum/emote/living/death
	key = "death"
	emote_type = EMOTE_AUDIBLE
	nomsg = TRUE
	only_forced_audio = TRUE
	stat_allowed = UNCONSCIOUS
	mob_type_ignore_stat_typecache = list(/mob/living)
	show_runechat = FALSE

/datum/emote/living/pain
	key = "pain"
	emote_type = EMOTE_AUDIBLE
	nomsg = TRUE
	only_forced_audio = TRUE
	show_runechat = FALSE
	needs_emotion = TRUE

/datum/emote/living/drown
	key = "drown"
	emote_type = EMOTE_AUDIBLE
	nomsg = TRUE
	only_forced_audio = TRUE
	ignore_silent = TRUE
	show_runechat = FALSE

/datum/emote/living/paincrit
	key = "paincrit"
	emote_type = EMOTE_AUDIBLE
	nomsg = TRUE
	only_forced_audio = TRUE
	show_runechat = FALSE
	needs_emotion = TRUE

/datum/emote/living/paincrit/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(.)
		for(var/mob/living/carbon/human/L in viewers(4,user))//Theoretically less lag, also you need to hear someone whimper so why not have to be close to them
			if(L == user)
				if(L.has_flaw(/datum/charflaw/addiction/masochist))
					L.sate_addiction(/datum/charflaw/addiction/masochist)
				continue
			if(L.has_flaw(/datum/charflaw/addiction/sadist))
				L.sate_addiction(/datum/charflaw/addiction/sadist)

/datum/emote/living/embed
	key = "embed"
	emote_type = EMOTE_AUDIBLE
	nomsg = TRUE
	only_forced_audio = TRUE
	show_runechat = FALSE
	needs_emotion = TRUE

/datum/emote/living/painmoan
	key = "painmoan"
	emote_type = EMOTE_AUDIBLE
	nomsg = TRUE
	only_forced_audio = TRUE
	show_runechat = FALSE
	needs_emotion = TRUE

/datum/emote/living/groin
	key = "groin"
	emote_type = EMOTE_AUDIBLE
	nomsg = TRUE
	only_forced_audio = TRUE
	show_runechat = FALSE
	needs_emotion = TRUE

/datum/emote/living/fatigue
	key = "fatigue"
	emote_type = EMOTE_AUDIBLE
	nomsg = TRUE
	only_forced_audio = TRUE
	show_runechat = FALSE

/datum/emote/living/jump
	key = "jump"
	emote_type = EMOTE_AUDIBLE
	nomsg = TRUE
	only_forced_audio = TRUE
	show_runechat = FALSE

/datum/emote/living/haltyell
	key = "haltyell"
	message = "shouts a halt!"
	emote_type = EMOTE_AUDIBLE
	only_forced_audio = TRUE
	show_runechat = FALSE

/datum/emote/living/rage
	key = "rage"
	message = "screams in rage!"
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_rage()
	set name = "Rage"
	set category = "Emotes.Noises"

	emote("rage", intentional = TRUE)

/datum/emote/living/attnwhistle
	key = "attnwhistle"
	message = "whistles for attention!"
	message_muffled = "makes a muffled noise."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_attnwhistle()
	set name = "Attnwhistle"
	set category = "Emotes.Noises"

	emote("attnwhistle", intentional = TRUE)

/datum/emote/living/choke
	key = "choke"
	key_third_person = "chokes"
	message = "chokes!"
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/datum/emote/living/scowl
	key = "scowl"
	key_third_person = "scowls"
	message = "scowls."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/datum/emote/living/shakehead
	key = "shakehead"
	key_third_person = "shakeshead"
	message = "shakes their head."
	emote_type = EMOTE_VISIBLE

/mob/living/carbon/human/verb/emote_shakehead()
	set name = "Shake Head"
	set category = "Emotes"

	emote("shakehead", intentional = TRUE)


/datum/emote/living/shiver
	key = "shiver"
	key_third_person = "shiver"
	message = "shivers."
	emote_type = EMOTE_VISIBLE

/mob/living/carbon/human/verb/emote_shiver()
	set name = "Shiver"
	set category = "Emotes"

	emote("shiver", intentional = TRUE)


/datum/emote/living/sigh
	key = "sigh"
	key_third_person = "sighs"
	message = "sighs."
	message_muffled = "makes a muffled sigh."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_sigh()
	set name = "Sigh"
	set category = "Emotes.Noises"

	emote("sigh", intentional = TRUE)

/datum/emote/living/sigh/run_emote(mob/user, params, type_override, intentional, targetted)
	. = ..()
	if(. && user.mind)
		record_featured_stat(FEATURED_STATS_EMOS, user)

/datum/emote/living/whistle
	key = "whistle"
	key_third_person = "whistles"
	message = "whistles."
	message_muffled = "makes a muffled noise."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_whistle()
	set name = "Whistle"
	set category = "Emotes.Noises"

	emote("whistle", intentional = TRUE)

/datum/emote/living/hmm
	key = "hmm"
	key_third_person = "hmms"
	message = "hmms."
	message_muffled = "makes a muffled hmm."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_hmm()
	set name = "Hmm"
	set category = "Emotes.Noises"

	emote("hmm", intentional = TRUE)

/datum/emote/living/huh
	key = "huh"
	key_third_person = "huhs"
	message_muffled = "makes a muffled noise."
	emote_type = EMOTE_AUDIBLE
	nomsg = TRUE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_huh()
	set name = "Huh"
	set category = "Emotes.Noises"

	emote("huh", intentional = TRUE)

/datum/emote/living/hum
	key = "hum"
	key_third_person = "hums"
	message = "hums."
	emote_type = EMOTE_AUDIBLE
	message_muffled = "makes a muffled hum."
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_hum()
	set name = "Hum"
	set category = "Emotes.Noises"

	emote("hum", intentional = TRUE)

/datum/emote/living/smile
	key = "smile"
	key_third_person = "smiles"
	message = "smiles."
	emote_type = EMOTE_VISIBLE
/mob/living/carbon/human/verb/emote_smile()
	set name = "Smile"
	set category = "Emotes"

	emote("smile", intentional = TRUE)

/datum/emote/living/sneeze
	key = "sneeze"
	key_third_person = "sneezes"
	message = "sneezes."
	message_muffled = "makes a muffled sneeze."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/datum/emote/living/hmph
	key = "hmph"
	key_third_person = "hmphs"
	message = "hmphs."
	message_muffled = "makes a muffled sneeze."
	emote_type = EMOTE_AUDIBLE
	show_runechat = TRUE

/datum/emote/living/pleased
	key = "pleased"
	key_third_person = "pleased"
	message = "makes a pleased sound."
	message_muffled = "makes a muffled sneeze."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/datum/emote/living/shh
	key = "shh"
	key_third_person = "shhs"
	message = "shooshes."
	message_muffled = "makes a muffled shh."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_shh()
	set name = "Shh"
	set category = "Emotes.Noises"

	emote("shh", intentional = TRUE)

/datum/emote/living/smug
	key = "smug"
	key_third_person = "smugs"
	message = "grins smugly."

/datum/emote/living/sniff
	key = "sniff"
	key_third_person = "sniffs"
	message = "sniffs."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_sniff()
	set name = "Sniff"
	set category = "Emotes.Noises"

	emote("sniff", intentional = TRUE)

/datum/emote/living/snore
	key = "snore"
	key_third_person = "snores"
	message = "snores."
	message_mime = "sleeps soundly."
	emote_type = EMOTE_AUDIBLE
	stat_allowed = UNCONSCIOUS
	snd_range = -4
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_snore()
	set name = "Snore"
	set category = "Emotes.Noises"
	emote("snore", intentional = TRUE)

/datum/emote/living/stare
	key = "stare"
	key_third_person = "stares"
	message = "stares."
	message_param = "stares at %t."

/datum/emote/living/strech
	key = "stretch"
	key_third_person = "stretches"
	message = "stretches their arms."

/datum/emote/living/sulk
	key = "sulk"
	key_third_person = "sulks"
	message = "sulks down sadly."

/datum/emote/living/sulk/run_emote(mob/user, params, type_override, intentional, targetted)
	. = ..()
	if(. && user.mind)
		record_featured_stat(FEATURED_STATS_EMOS, user)

/datum/emote/living/sway
	key = "sway"
	key_third_person = "sways"
	message = "sways around dizzily."

/datum/emote/living/tremble
	key = "tremble"
	key_third_person = "trembles"
	message = "trembles in fear!"

/datum/emote/living/twitch
	key = "twitch"
	key_third_person = "twitches"
	message = "twitches violently."

/datum/emote/living/twitch_s
	key = "twitch_s"
	message = "twitches."
	stat_allowed = UNCONSCIOUS
	mob_type_ignore_stat_typecache = list(/mob/living/carbon/human)

/datum/emote/living/warcry
	key = "warcry"
	key_third_person = "warcrys"
	message = "lets out an inspiring battle cry!"
	emote_type = EMOTE_AUDIBLE
	message_muffled = "makes a muffled shout!"
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_warcry()
	set name = "Warcry"
	set category = "Emotes.Noises"

	emote("warcry", intentional = TRUE)

/datum/emote/living/warcry/run_emote(mob/user, params, type_override, intentional, targetted)
	. = ..()
	if(.)
		user.shoutbubble()
		if(user.mind)
			record_round_statistic(STATS_WARCRIES)

/datum/emote/living/wave
	key = "wave"
	key_third_person = "waves"
	message = "waves."

/datum/emote/living/whimper
	key = "whimper"
	key_third_person = "whimpers"
	message = "whimpers."
	message_mime = "appears hurt."
	message_muffled = "makes a muffled whimper."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE
	needs_emotion = TRUE

/mob/living/carbon/human/verb/emote_whimper()
	set name = "Whimper"
	set category = "Emotes.Noises"

	emote("whimper", intentional = TRUE)

/datum/emote/living/wsmile
	key = "wsmile"
	key_third_person = "wsmiles"
	message = "smiles weakly."

/datum/emote/living/yawn
	key = "yawn"
	key_third_person = "yawns"
	message = "yawns."
	message_muffled = "makes a muffled yawn."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_yawn()
	set name = "Yawn"
	set category = "Emotes.Noises"

	emote("yawn", intentional = TRUE)

/datum/emote/living/custom
	key = "me"
	key_third_person = "custom"
	show_runechat = TRUE
#ifdef MATURESERVER
	message_param = "%t"
#endif
	//mute_time = 1 - RATWOOD CHANGE, I don't want spammers.
/datum/emote/living/custom/can_run_emote(mob/user, status_check, intentional)
	. = ..() && intentional

/datum/emote/living/custom/proc/check_invalid(mob/user, input)
	. = TRUE
	if(copytext(input,1,5) == "says")
		to_chat(user, span_danger("Invalid emote."))
	else if(copytext(input,1,9) == "exclaims")
		to_chat(user, span_danger("Invalid emote."))
	else if(copytext(input,1,6) == "yells")
		to_chat(user, span_danger("Invalid emote."))
	else if(copytext(input,1,5) == "asks")
		to_chat(user, span_danger("Invalid emote."))
	else
		. = FALSE

/datum/emote/living/custom/run_emote(mob/user, params, type_override = null, intentional = FALSE)
	if(!can_run_emote(user, TRUE, intentional))
		return FALSE
	if(is_banned_from(user.ckey, "Emote"))
		to_chat(user, span_boldwarning("I cannot send custom emotes (banned)."))
		return FALSE
	else if(QDELETED(user))
		return FALSE
	else if(user.client && user.client.prefs.muted & MUTE_IC)
		to_chat(user, span_boldwarning("I cannot send IC messages (muted)."))
		return FALSE
	else if(!params)
		var/custom_emote = copytext(sanitize(tgui_input_text(user, "What does your character do?", "Emote", max_length = MAX_MESSAGE_LEN, encode = FALSE)), 1, MAX_MESSAGE_LEN)
		if(custom_emote && !check_invalid(user, custom_emote))
/*			var/type = input(user, "Is this a visible or hearable emote?") as null|anything in list("Visible", "Hearable")
			switch(type)
				if("Visible")
					emote_type = EMOTE_VISIBLE
				if("Hearable")
					emote_type = EMOTE_AUDIBLE
				else
					alert(user, "Unable to use this emote, must be either hearable or visible.")
					return*/
			message = custom_emote
			emote_type = EMOTE_VISIBLE
	else
		message = params
		if(type_override)
			emote_type = type_override
	. = ..()
	message = null
	emote_type = EMOTE_VISIBLE

/datum/emote/living/custom/replace_pronoun(mob/user, message)
	return message

/datum/emote/living/help
	key = "help"

/datum/emote/living/help/run_emote(mob/user, params, type_override, intentional)
/*	var/list/keys = list()
	var/list/message = list("Available emotes, you can use them with say \"*emote\": ")

	for(var/key in GLOB.emote_list)
		for(var/datum/emote/P in GLOB.emote_list[key])
			if(P.key in keys)
				continue
			if(P.can_run_emote(user, status_check = FALSE , intentional = TRUE))
				keys += P.key

	keys = sortList(keys)

	for(var/emote in keys)
		if(LAZYLEN(message) > 1)
			message += ", [emote]"
		else
			message += "[emote]"

	message += "."

	message = jointext(message, "")

	to_chat(user, message)*/

/datum/emote/beep
	key = "beep"
	key_third_person = "beeps"
	message = "beeps."
	message_param = "beeps at %t."
	sound = 'sound/blank.ogg'
	mob_type_allowed_typecache = list(/mob/living/brain, /mob/living/silicon)
/*
/datum/emote/living/circle
	key = "circle"
	key_third_person = "circles"
	restraint_check = TRUE

/datum/emote/living/circle/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	var/obj/item/circlegame/N = new(user)
	if(user.put_in_hands(N))
		to_chat(user, span_notice("I make a circle with your hand."))
	else
		qdel(N)
		to_chat(user, span_warning("I don't have any free hands to make a circle with."))

/datum/emote/living/slap
	key = "slap"
	key_third_person = "slaps"
	restraint_check = TRUE

/datum/emote/living/slap/run_emote(mob/user, params, type_override, intentional)
	. = ..()
	if(!.)
		return
	var/obj/item/slapper/N = new(user)
	if(user.put_in_hands(N))
		to_chat(user, span_notice("I ready your slapping hand."))
	else
		to_chat(user, span_warning("You're incapable of slapping in your current state."))
*/

/datum/emote/living/shake
	key = "shake"
	key_third_person = "shakes"
	message = "shakes their head."
	emote_type = EMOTE_VISIBLE

/mob/living/carbon/human/verb/emote_shake()
	set name = "Shake Head"
	set category = "Emotes"

	emote("shake", intentional = TRUE)

/datum/emote/living/squint
	key = "squint"
	key_third_person = "squints"
	message = "squints their eyes."
	emote_type = EMOTE_VISIBLE

/mob/living/carbon/human/verb/emote_squint()
	set name = "Squint"
	set category = "Emotes"

	emote("squint", intentional = TRUE)

/datum/emote/living/snap
	key = "snap"
	key_third_person = "finger snaps!"
	message = "finger snaps!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_snap()
	set name = "Snap"
	set category = "Emotes.Noises"

	emote("snap", intentional = TRUE)

/datum/emote/living/blink
	key = "blink"
	key_third_person = "blinks."
	message = "blinks."
	emote_type = EMOTE_VISIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_blink()
	set name = "Blink"
	set category = "Emotes.Noises"

	emote("blink", intentional = TRUE)

/datum/emote/living/stomp
	key = "stomp"
	key_third_person = "stomps!"
	message = "stomps!"
	emote_type = EMOTE_VISIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_stomp()
	set name = "Stomp"
	set category = "Emotes.Noises"

	emote("stomp", intentional = TRUE)

/datum/emote/living/snap2
	key = "snap2"
	key_third_person = "finger snaps twice!"
	message = "finger snaps twice!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_snap2()
	set name = "Snap2"
	set category = "Emotes.Noises"

	emote("snap2", intentional = TRUE)

/datum/emote/living/snap3
	key = "snap3"
	key_third_person = "finger snaps thrice!"
	message = "finger snaps thrice!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_snap3()
	set name = "Snap3"
	set category = "Emotes.Noises"

	emote("snap3", intentional = TRUE)

/datum/emote/living/fsalute
	key = "fsalute"
	key_third_person = "salutes their faith."
	message = "salutes their faith."
	emote_type = EMOTE_AUDIBLE
	show_runechat = TRUE

/datum/emote/living/fsalute/run_emote(mob/living/user, params, type_override, intentional, targetted, animal)
	. = ..()
	if(. && !isnull(user.patron))
		user.play_overhead_indicator('icons/mob/overhead_effects.dmi', "stress", 15, MUTATIONS_LAYER, private = user.patron.type, soundin = 'sound/magic/holyshield.ogg', y_offset = 32)

/mob/living/carbon/human/verb/emote_fsalute()
	set name = "Faith Salute"
	set category = "Emotes"

	emote("fsalute", intentional =	TRUE)

/datum/emote/living/ffsalute
	key = "ffsalute"
	key_third_person = "salutes their faith."
	message = "salutes their faith."
	emote_type = EMOTE_AUDIBLE
	show_runechat = TRUE

/datum/emote/living/ffsalute/run_emote(mob/living/user, params, type_override, intentional, targetted, animal)
	if(HAS_TRAIT(user, TRAIT_XYLIX))
		. = ..()

/mob/living/carbon/human/proc/emote_ffsalute()
	set name = "Fake Faith Salute"
	set category = "Emotes"

	emote("ffsalute", intentional =	TRUE)

/datum/emote/living/wwhistle
	key = "wwhistle"
	key_third_person = "whistles!"
	message = "whistles appreciatively!"
	message_muffled = "makes a muffled noise."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_wwhistle()
	set name = "Wolf Whistle"
	set category = "Emotes.Noises"

	emote("wwhistle", intentional =	TRUE)

/datum/emote/living/iwhistle
	key = "iwhistle"
	key_third_person = "whistles."
	message = "lets out an impressed whistle."
	message_muffled = "makes a muffled noise."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE

/mob/living/carbon/human/verb/emote_iwhistle()
	set name = "Impressed Whistle"
	set category = "Emotes.Noises"

	emote("iwhistle", intentional =	TRUE)
