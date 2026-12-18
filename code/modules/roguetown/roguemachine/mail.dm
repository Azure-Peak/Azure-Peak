/obj/structure/roguemachine/mail
	name = "HERMES"
	desc = "Carrier zads have fallen severely out of fashion ever since the advent of this hydropneumatic mail system. The first letter every 5 minutes is free; thereafter, feed it coinage."
	icon = 'icons/roguetown/misc/machines.dmi'
	icon_state = "mail"
	density = FALSE
	blade_dulling = DULLING_BASH
	pixel_y = 32
	var/coin_loaded = 0
	var/inqcoins = 0
	var/inqonly = FALSE // Has the Inquisitor locked Marque-spending for lessers?
	var/keycontrol = "puritan"
	var/static/list/last_free_send = list()
	var/static/list/daily_supply_claims = list()
	var/datum/marquette_panel/marquette
	var/ournum
	var/mailtag
	var/obfuscated = FALSE
	var/accepts_parcels = TRUE

/obj/structure/roguemachine/mail/Initialize(mapload)
	. = ..()
	SSroguemachine.hermailers += src
	ournum = SSroguemachine.hermailers.len
	name = "[name] #[ournum]"
	update_icon()

/obj/structure/roguemachine/mail/Destroy()
	set_light(0)
	SSroguemachine.hermailers -= src
	QDEL_NULL(marquette)
	return ..()

/obj/structure/roguemachine/mail/proc/free_send_ready(mob/user)
	if(!user || !user.ckey)
		return FALSE
	var/last = last_free_send[user.ckey]
	if(!last)
		return TRUE
	return world.time >= last + HERMES_FREE_COOLDOWN

/obj/structure/roguemachine/mail/proc/free_send_remaining(mob/user)
	if(!user || !user.ckey)
		return 0
	var/last = last_free_send[user.ckey]
	if(!last)
		return 0
	var/remaining = (last + HERMES_FREE_COOLDOWN) - world.time
	return max(0, remaining)

/obj/structure/roguemachine/mail/proc/mark_free_send(mob/user)
	if(!user || !user.ckey)
		return
	last_free_send[user.ckey] = world.time

/obj/structure/roguemachine/mail/proc/claim_daily_supply(mob/user, trait)
	if(!user?.ckey || !HAS_TRAIT(user, trait))
		return FALSE
	var/claim_key = "[trait]|[user.ckey]"
	if(daily_supply_claims[claim_key] == GLOB.dayspassed)
		return FALSE
	daily_supply_claims[claim_key] = GLOB.dayspassed
	return TRUE

/obj/structure/roguemachine/mail/attack_hand(mob/user)
	if(SSroguemachine.hermailermaster && ishuman(user))
		var/obj/item/roguemachine/mastermail/M = SSroguemachine.hermailermaster
		var/mob/living/carbon/human/H = user
		var/list/held = M.mail_for(H.real_name)
		var/parcels_left = FALSE
		if(!accepts_parcels)
			var/list/letters = list()
			for(var/obj/item/I as anything in held)
				if(istype(I, /obj/item/paper))
					letters += I
				else
					parcels_left = TRUE
			held = letters
		var/list/missing = M.collect_missing(H.real_name)
		var/list/taken = list()
		for(var/obj/item/I as anything in held)
			taken += mail_label(I)
			I.forceMove(get_turf(H))
			H.put_in_hands(I)
		if(length(taken))
			to_chat(user, span_notice("I take [english_list(taken)] out of [src]."))
		for(var/label in missing)
			to_chat(user, span_warning("[capitalize(label)] is missing."))
		if(length(held))
			SStgui.update_uis(M)
		else if(!parcels_left && !length(missing) && (H.has_status_effect(/datum/status_effect/ugotmail) || H.has_status_effect(/datum/status_effect/ugotmail/parcel))) // we apparently got mail, but never got mail (hint: it was stolen by someone with access to the master mailer)
			to_chat(user, span_notice("I look inside the machine and find nothing, how strange."))
		H.remove_status_effect(/datum/status_effect/ugotmail)
		if(parcels_left)
			to_chat(user, span_warning("[src] holds no parcels. Mine wait at another HERMES."))
		else
			H.remove_status_effect(/datum/status_effect/ugotmail/parcel)
	if(!ishuman(user))
		return
	if(claim_daily_supply(user, TRAIT_EXPLOSIVE_SUPPLY))
		var/mob/living/carbon/human/H = user
		var/bomb_type
		var/static/list/bomb_type_list = list(/obj/item/explosive/fused/powder/stick,
		/obj/item/explosive/impact/shrapnel,
		)
		var/bonus = 0
		if(H.STALUC > 10)
			bonus = 10 * (H.STALUC - 10)
		if(prob(90 - bonus))
			bomb_type = /obj/item/explosive/fused/bottle
		else
			bomb_type = pick(bomb_type_list)
		var/obj/item/S = new bomb_type(get_turf(H))
		H.put_in_hands(S)
		if(HAS_TRAIT(H, TRAIT_BOMBER_EXPERT))	//additional random second bomb.
			bomb_type_list |= /obj/item/explosive/fused/bottle
			bomb_type = pick(bomb_type_list)
			var/obj/item/B = new bomb_type(get_turf(H))
			H.put_in_hands(B)
	if(claim_daily_supply(user, TRAIT_DRUG_SUPPLY))
		var/mob/living/carbon/human/H = user
		var/static/list/common_drug_list = list(
			/obj/item/reagent_containers/powder/spice,
			/obj/item/reagent_containers/powder/moondust,
			/obj/item/reagent_containers/powder/starsugar
		)
		var/static/list/rare_drug_list = list(
			/obj/item/reagent_containers/powder/moondust_purest,
			/obj/item/reagent_containers/powder/herozium
		)
		var/drug_type
		if(prob(20))
			drug_type = pick(rare_drug_list)
		else
			drug_type = pick(common_drug_list)
		var/obj/item/D = new drug_type(get_turf(H))
		H.put_in_hands(D)
	if(HAS_TRAIT(user, TRAIT_INQUISITION))
		if(!coin_loaded && !inqcoins)
			to_chat(user, span_notice("It needs a Marque."))
			return
		user.changeNext_move(CLICK_CD_MELEE)
		display_marquette(usr)

/obj/structure/roguemachine/mail/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Right click to access the terminal for writing letters or purchasing supplies.")
	. += span_info("Insert coins to purchase supplies or send letters.")
	. += span_info("Left click with a paper or package to send a prewritten letter for free.")
	. += span_info("You can wrap an item in paper to create a mailable package.")
	if(HAS_TRAIT(user, TRAIT_INQUISITION))
		. += span_info("The MARQUETTE can be accessed via a secret compartment fitted within the HERMES. Load a Marque to access it.")
		. += span_info("You can send arrival slips, accusation slips, fully loaded INDEXERs or confessions here.")
		. += span_info("Properly sign them. Include an INDEXER where needed. Stamp them for two additional Marques.")

/obj/structure/roguemachine/mail/attack_right(mob/user)
	. = ..()
	if(.)
		return
	if(!coin_loaded && !free_send_ready(user))
		var/wait_ds = free_send_remaining(user)
		var/mins = round(wait_ds / 600) + 1
		to_chat(user, span_warning("No free letter ready ([mins] minute\s to refresh) and no coin loaded."))
		return
	if(inqcoins)
		to_chat(user, span_warning("The machine doesn't respond."))
		return
	ui_interact(user)

/obj/structure/roguemachine/mail/ui_state(mob/user)
	return GLOB.human_adjacent_state

/obj/structure/roguemachine/mail/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "Hermes", "HERMES")
		ui.open()

/obj/structure/roguemachine/mail/ui_static_data(mob/user)
	var/list/data = list()
	data["paper_cost"] = 1
	data["quill_cost"] = 5
	data["letter_cost"] = 1
	return data

/obj/structure/roguemachine/mail/ui_data(mob/user)
	var/list/data = list()
	data["balance"] = coin_loaded
	data["free_send_ready"] = free_send_ready(user) ? TRUE : FALSE
	data["free_send_remaining_ds"] = free_send_remaining(user)
	data["real_name"] = user.real_name
	data["pen_name"] = mail_pen_name(user)
	return data

/// Describes what is being mailed. Call before delivery, as delivering a letter to a ghost deletes it.
/// Returns list("package" = bool, "content" = archive html, "summary" = top level item names for the log lines)
/proc/mail_item_record(obj/item/I)
	var/list/record = list("package" = FALSE, "content" = null, "summary" = "")
	if(istype(I, /obj/item/smallDelivery))
		var/obj/item/smallDelivery/D = I
		var/list/papers = list()
		var/list/top_names = list()
		var/contents_html = package_contents_html(D, D.note, papers, top_names)
		var/note_html = (D.note?.info && length(trim(D.note.info))) ? "<hr><b>Wrapping note</b><br>[D.note.info]" : ""
		var/papers_html = ""
		for(var/obj/item/paper/P as anything in papers)
			papers_html += "<hr><b>[html_encode(P.name)]</b><br>[P.info || "<i>blank</i>"]"
		record["package"] = TRUE
		record["summary"] = top_names.Join(", ") || "empty"
		record["content"] = "<b>[html_encode(D.name)]</b><br>[contents_html][note_html][papers_html]"
	else if(istype(I, /obj/item/paper))
		var/obj/item/paper/P = I
		record["content"] = P.info
	return record

/// Walks a container once, returning a nested html list of its contents with type paths. Papers found at any depth are
/// added to papers, and top level item names to top_names. The package's own note is skipped as it is logged separately.
/proc/package_contents_html(atom/container, obj/item/skip, list/papers, list/top_names, depth = 0)
	var/list/rows = list()
	for(var/obj/item/I in container.contents)
		if(I == skip)
			continue
		if(length(rows) >= 30)
			rows += "<li>...</li>"
			break
		if(!depth)
			top_names += I.name
		if(istype(I, /obj/item/paper))
			papers += I
		var/row = "<li>[html_encode(I.name)] <small>[I.type]</small>"
		if(length(I.contents) && depth < 3)
			row += package_contents_html(I, null, papers, top_names, depth + 1)
		rows += "[row]</li>"
	if(!length(rows))
		return depth ? "" : "<i>Empty</i>"
	return "<ul style='margin:2px 0;padding-left:18px'>[rows.Join()]</ul>"

/// Logs a sent letter or package to the game log, the admins and the letter archive. machine is where it was posted from, if any.
/proc/log_mail_send(mob/user, recipient_name, list/record, ghost_send = FALSE, obj/machine, recipient_desc, signed_as)
	if(!user)
		return
	var/is_package = record?["package"]
	var/what = ghost_send ? "posted GHOST mail (delayed)" : (is_package ? "sent a PACKAGE" : "sent mail")
	if(!recipient_desc)
		recipient_desc = mail_recipient_desc(recipient_name)
	var/via = machine ? " via [machine.name]" : ""
	var/contents_note = is_package ? " containing: [record["summary"]]" : ""
	var/signed = signed_as ? ", signed [mail_signature_desc(user, signed_as)]" : ""
	var/sender_desc = key_name(user)
	user.log_message("[what][via] to [recipient_desc][signed][contents_note]", LOG_GAME)
	var/link = archive_letter(recipient_desc, record?["content"], "[sender_desc][signed]", is_package)
	message_admins("[html_encode(sender_desc)] [what][via] to [html_encode(recipient_desc)][html_encode(signed)][html_encode(contents_note)][link]")
	return link

/proc/mail_pen_name(mob/user)
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		return H.pen_name
	if(isobserver(user))
		var/mob/dead/observer/G = user
		return G.pen_name
	return null

/proc/mail_signature(mob/user, choice)
	switch(choice)
		if(MAIL_SIGN_REAL)
			return user.real_name
		if(MAIL_SIGN_PEN)
			return mail_pen_name(user)
		if(MAIL_SIGN_ANON)
			return MAILER_ANONYMOUS
	return null

/proc/mail_signature_desc(mob/user, signed_as)
	if(!signed_as || signed_as == MAILER_ANONYMOUS)
		return "anonymously"
	if(signed_as == user.real_name)
		return "with their real name"
	return "under the pen name '[signed_as]'"

/proc/mail_signature_prompt(mob/user)
	var/list/choices = list("Real name: [user.real_name]" = MAIL_SIGN_REAL)
	var/pen = mail_pen_name(user)
	if(pen)
		choices["Pen name: [pen]"] = MAIL_SIGN_PEN
	choices["Anonymous"] = MAIL_SIGN_ANON
	var/picked = tgui_input_list(user, "Who is this from?", "ROGUETOWN", null|choices)
	if(!picked)
		return null
	return mail_signature(user, choices[picked])

/proc/show_parchment(mob/user, body, window = "parchment")
	if(!user?.client)
		return FALSE
	user << browse_rsc('html/book.png')
	var/dat = {"<!DOCTYPE HTML PUBLIC \"-//W3C//DTD HTML 4.01 Transitional//EN\" \"http://www.w3.org/TR/html4/loose.dtd\">
		<html><head><meta http-equiv=\"Content-Type\" content=\"text/html; charset=UTF-8\"><style type=\"text/css\">
		body { background-image:url('book.png');background-repeat: repeat; }</style></head><body scroll=yes>"}
	dat += body
	dat += "</body></html>"
	user << browse(dat, "window=[window];size=500x400;can_close=1;can_minimize=0;can_maximize=0;can_resize=1;titlebar=1;border=0")
	return TRUE

/datum/letter_record
	var/recipient
	var/content
	var/sender_key
	var/is_package = FALSE

/datum/letter_record/New(to_whom, body, posted_by, package = FALSE)
	. = ..()
	is_package = package
	recipient = to_whom
	content = body
	sender_key = posted_by

/datum/letter_record/proc/show_letter(mob/user)
	var/header = "[is_package ? "<b>PACKAGE</b> to " : "Letter to "]<b>[html_encode(recipient)]</b><br>From [html_encode(sender_key)]"
	return show_parchment(user, "<div style='font-style:normal;font-family:Verdana,Arial,sans-serif;font-size:13px;color:#1a1208'>[header]<hr>[content]</div>", "letterlog")

/proc/archive_letter(recipient, content, sender_key, package = FALSE)
	if(!content)
		return ""
	SSroguemachine.letter_archive += new /datum/letter_record(recipient, content, sender_key, package)
	return " <a href='?_src_=holder;[HrefToken(TRUE)];read_letter=[length(SSroguemachine.letter_archive)]'>\[[package ? "View Contents" : "Read Letter"]\]</a>"

/proc/find_mail_box(destination)
	if(!destination || !findtext(destination, "#"))
		return null
	var/wanted = text2num(copytext(destination, findtext(destination, "#") + 1))
	for(var/obj/structure/roguemachine/mail/X in SSroguemachine.hermailers)
		if(X.ournum == wanted)
			return X
	return null

/proc/find_mail_human(destination)
	if(!destination)
		return null
	for(var/mob/living/carbon/human/H in GLOB.human_list)
		if(H.real_name == destination)
			return H
	var/plain = strip_diacritics(destination)
	for(var/mob/living/carbon/human/H in GLOB.human_list)
		if(strip_diacritics(H.real_name) == plain)
			return H
	return null

/proc/find_mail_ghost(destination)
	if(!destination)
		return null
	for(var/mob/dead/observer/G in GLOB.dead_mob_list)
		if(G.ckey && G.real_name == destination)
			return G
	var/plain = strip_diacritics(destination)
	for(var/mob/dead/observer/G in GLOB.dead_mob_list)
		if(G.ckey && strip_diacritics(G.real_name) == plain)
			return G
	return null

/// Who actually receives mail addressed to destination, as ckey/character for logging. Mirrors the routing in deliver_mail.
/proc/mail_recipient_desc(destination)
	if(!destination)
		return "*null*"
	if(findtext(destination, "#"))
		var/obj/structure/roguemachine/mail/box = find_mail_box(destination)
		return box ? "[destination] ([box.name])" : "[destination] (no such HERMES)"
	var/mob/recipient = find_mail_human(destination)
	if(!recipient || recipient.stat == DEAD)
		recipient = find_mail_ghost(destination) || recipient
	return recipient ? key_name(recipient) : "[destination] (no such recipient)"

/proc/mail_fail_msg(destination)
	return findtext(destination, "#") ? "Cannot send it. Bad number?" : "There's no one by that name to receive it."

/proc/mail_exists(destination)
	if(!destination)
		return FALSE
	if(findtext(destination, "#"))
		return find_mail_box(destination) ? TRUE : FALSE
	return (find_mail_human(destination) || find_mail_ghost(destination)) ? TRUE : FALSE

/proc/stamp_mail(obj/item/I, destination, sender)
	I.mailer = sender
	I.mailedto = destination
	I.update_icon()

/// Signs a letter, or a package's paper, for a named sender. Call before mail_item_record so the log includes it.
/proc/sign_mail(obj/item/I, sender)
	if(sender && sender != MAILER_ANONYMOUS)
		sign_mail_paper(I, sender)

#define MAIL_SIGNATURE_TAIL 150

/// Appends the sender as a signature to a letter, or to the wrapping note of a package.
/proc/sign_mail_paper(obj/item/I, sender)
	var/obj/item/paper/P
	if(istype(I, /obj/item/paper))
		P = I
	else if(istype(I, /obj/item/smallDelivery))
		var/obj/item/smallDelivery/D = I
		P = D.note
	if(!P)
		return
	// Skip if the sender already signed the end of the letter themselves
	if(findtext_char(copytext_char(P.info, -MAIL_SIGNATURE_TAIL), sender))
		return
	P.info += "<br><font face=\"[FOUNTAIN_PEN_FONT]\" color=#14103f>[sender]</font>"

/// sender_log identifies the sender (ckey and character) for the logs, as sender is only the anonymous stamp.
/proc/deliver_mail(obj/item/I, destination, sender, sender_log)
	if(QDELETED(I) || !destination)
		return FALSE
	destination = sanitize_mail_destination(destination)
	if(!destination)
		return FALSE
	if(findtext(destination, "#"))
		var/obj/structure/roguemachine/mail/box = find_mail_box(destination)
		if(!box)
			return FALSE
		if(!box.accepts_parcels && !istype(I, /obj/item/paper))
			return FALSE
		stamp_mail(I, destination, sender)
		I.forceMove(box.loc)
		box.say("New mail!")
		playsound(box, 'sound/misc/hiss.ogg', 100, FALSE, -1)
		return TRUE
	var/mob/living/carbon/human/H = find_mail_human(destination)
	if(H)
		destination = H.real_name // stamp the real name, as retrieving mail compares names exactly
	if(I.type == /obj/item/paper && (!H || H.stat == DEAD))
		var/mob/dead/observer/G = find_mail_ghost(destination)
		if(G)
			destination = G.real_name
			var/obj/item/paper/P = I
			deliver_ghost(G, sender, destination, P.info, sender_log)
			qdel(I)
			return TRUE
	var/obj/item/roguemachine/mastermail/master = SSroguemachine.hermailermaster
	if(!master)
		return FALSE
	stamp_mail(I, destination, sender)
	master.receive_mail(I)
	var/noun = istype(I, /obj/item/paper) ? "letter" : "parcel"
	send_ooc_note(sender == MAILER_ANONYMOUS ? "A new [noun] has arrived for you." : "New [noun] from <b>[sender]</b>.", name = destination)
	if(H)
		H.apply_status_effect(mail_alert_effect(I))
		H.playsound_local(H, 'sound/misc/mail.ogg', 100, FALSE, -1)
	return TRUE

/proc/sanitize_mail_sender(sender)
	return sanitize(sender) || MAILER_ANONYMOUS

/// Accepts a HERMES box number ("#12") or a valid character name. Returns canonical text or null.
/proc/sanitize_mail_destination(destination)
	if(!istext(destination))
		return null
	destination = trim(destination)
	if(!length(destination))
		return null
	if(copytext(destination, 1, 2) == "#")
		var/static/regex/box_regex = regex(@"^#[0-9]{1,5}$")
		if(!box_regex.Find(destination))
			return null
		var/box_number = text2num(copytext(destination, 2))
		if(box_number <= 0)
			return null
		return "#[box_number]"
	return reject_bad_name(destination, max_length = MAX_HERMES_NAME_LEN)

/// sender is the optional signature; blank means the letter goes out anonymous.
/proc/build_sanitized_letter(mob/user, recipient, content, sender)
	var/obj/item/paper/P = new
	var/parsed_content = write_langs(parsemarkdown(html_encode(content), user), user)
	P.info += "<font face=\"[FOUNTAIN_PEN_FONT]\" color=#14103f>[parsed_content]</font>"
	P.mailer = sanitize_mail_sender(sender)
	P.mailedto = sanitize_mail_destination(recipient)
	P.reload_fields()
	P.update_icon()
	return P

/obj/structure/roguemachine/mail/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	if(..())
		return TRUE
	var/mob/user = usr
	switch(action)
		if("buy_paper")
			if(coin_loaded >= 1)
				coin_loaded -= 1
				var/obj/item/paper/papier = new(get_turf(src))
				user.put_in_hands(papier)
				playsound(src, 'sound/misc/hiss.ogg', 100, FALSE, -1)
				if(coin_loaded <= 0)
					update_icon()
			return TRUE
		if("buy_quill")
			if(coin_loaded >= 5)
				coin_loaded -= 5
				var/obj/item/natural/feather/quill = new(get_turf(src))
				user.put_in_hands(quill)
				playsound(src, 'sound/misc/hiss.ogg', 100, FALSE, -1)
				if(coin_loaded <= 0)
					update_icon()
			return TRUE
		if("send_letter")
			var/is_free = free_send_ready(user)
			if(!is_free && coin_loaded < 1)
				to_chat(user, span_warning("No free letter ready and no coin loaded. Wait the cooldown or insert a coin."))
				return TRUE
			if(!params["recipient"])
				return TRUE
			var/content = params["content"]
			if(length(content) > 2000)
				to_chat(user, span_warning("Letter too long."))
				return TRUE
			var/signed_as = mail_signature(user, params["signature"])
			if(!signed_as)
				to_chat(user, span_warning("I have no such name to sign with."))
				return TRUE
			var/obj/item/paper/P = build_sanitized_letter(user, params["recipient"], content, signed_as)
			var/send2place = P.mailedto
			if(!mail_exists(send2place))
				to_chat(user, span_warning(mail_fail_msg("[params["recipient"]]")))
				qdel(P)
				return TRUE
			sign_mail(P, P.mailer)
			var/list/record = mail_item_record(P)
			if(!deliver_mail(P, send2place, P.mailer, key_name(user)))
				to_chat(user, span_warning("The master of mails has perished?"))
				qdel(P)
				return TRUE
			log_mail_send(user, send2place, record, machine = src, signed_as = signed_as)
			visible_message(span_warning("[user] sends something."))
			playsound(loc, 'sound/misc/disposalflush.ogg', 100, FALSE, -1)
			if(is_free)
				mark_free_send(user)
				to_chat(user, span_notice("Your free letter has been sent. Another may be sent in [HERMES_FREE_COOLDOWN / 600] minute\s."))
			else
				SStreasury.mint(SStreasury.discretionary_fund, 1, "Mail Income", null, LEDGER_CROWN_REV_MAIL)
				record_round_statistic(STATS_TAXES_COLLECTED, 1)
				coin_loaded -= 1
				if(coin_loaded <= 0)
					update_icon()
			return TRUE
		if("refund")
			if(coin_loaded > 0)
				budget2change(coin_loaded, user)
				playsound(src, 'sound/misc/coininsert.ogg', 100, FALSE, -1)
				coin_loaded = 0
				update_icon()
			return TRUE

#define INDEXER_MISTAKE_MAX 60 // maximum false positive chance roll for heresy. a reduced value is used for the antag checks. used to be 80
#define INDEXER_MISTAKE_MIN 20 // minimum false positive chance roll for heresy. a reduced value is used for the antag checks. used to be 1

/obj/structure/roguemachine/mail/attackby(obj/item/P, mob/user, params)
	if(istype(P, /obj/item/parcel/towner_caravan))
		var/obj/item/parcel/towner_caravan/box = P
		box.post_to_owner(src, user)
		return
	if(HAS_TRAIT(user, TRAIT_INQUISITION))
		if(istype(P, /obj/item/roguekey))
			var/obj/item/roguekey/K = P
			if(K.lockid == keycontrol) // Inquisitor's Key
				playsound(loc, 'sound/misc/beep.ogg', 100, FALSE, -1)
				for(var/obj/structure/roguemachine/mail/everyhermes in SSroguemachine.hermailers)
					everyhermes.inqlock()
				to_chat(user, span_warning("I [inqonly ? "enable" : "disable"] the Puritan's Lock."))
				return display_marquette(user)
			to_chat(user, span_warning("Wrong key."))
			return
		if(istype(P, /obj/item/storage/keyring))
			var/obj/item/storage/keyring/K = P
			if(!K.contents.len)
				return
			var/list/keysy = K.contents.Copy()
			for(var/obj/item/roguekey/KE in keysy)
				if(KE.lockid == keycontrol)
					playsound(loc, 'sound/misc/beep.ogg', 100, FALSE, -1)
					for(var/obj/structure/roguemachine/mail/everyhermes in SSroguemachine.hermailers)
						everyhermes.inqlock()
					to_chat(user, span_warning("I [inqonly ? "enable" : "disable"] the Puritan's Lock."))
					return display_marquette(user)

	if(istype(P, /obj/item/inqarticles/bmirror))
		if((HAS_TRAIT(user, TRAIT_INQUISITION) || HAS_TRAIT(user, TRAIT_PURITAN)))
			var/obj/item/inqarticles/bmirror/I = P
			if(I.broken && !I.bloody)
				visible_message(span_warning("[user] sends something."))
				budget2change(2, user, "MARQUE")
				qdel(I)
				record_round_statistic(STATS_MARQUES_MADE, 2)
				playsound(loc, 'sound/misc/otavanlament.ogg', 100, FALSE, -1)
				playsound(loc, 'sound/misc/disposalflush.ogg', 100, FALSE, -1)
			else
				if(!I.broken)
					to_chat(user, (span_warning("It isn't broken.")))
				if(I.broken)
					to_chat(user, (span_warning("Clean it first.")))

	if(istype(P, /obj/item/inqarticles/litany))
		if((HAS_TRAIT(user, TRAIT_INQUISITION) || HAS_TRAIT(user, TRAIT_PURITAN)))
			var/obj/item/inqarticles/litany/I = P
			visible_message(span_warning("[user] sends something."))
			budget2change(6, user, "MARQUE") //Orthodoxist-centric. The number represents how much marques are restored to the Marquette upon refunding it.
			qdel(I) //Design idea's that it costs 3/4ths of an Orthodoxist's free marque payout (8, in this case), and allows them to bless one weapon of their choosing.
			record_round_statistic(STATS_MARQUES_MADE, 6) //It deletes itself after use, but can alternatively be saved to be refunded if an Absolver arrives later.
			playsound(loc, 'sound/misc/otavanlament.ogg', 100, FALSE, -1)
			playsound(loc, 'sound/misc/disposalflush.ogg', 100, FALSE, -1)

	if(istype(P, /obj/item/paper/inqslip/confession))
		if((HAS_TRAIT(user, TRAIT_INQUISITION) || HAS_TRAIT(user, TRAIT_PURITAN)))
			var/obj/item/paper/inqslip/confession/I = P
			if(I.signee && I.signed)
				var/no
				var/accused
				var/stopfarming
				var/bonuses = 4
				var/cursedblood
				var/indexed
				var/selfreport
				var/correct
				if(HAS_TRAIT(I.signee, TRAIT_INQUISITION))
					selfreport = TRUE
				if(HAS_TRAIT(I.signee, TRAIT_CABAL) || HAS_TRAIT(I.signee, TRAIT_HORDE) || HAS_TRAIT(I.signee, TRAIT_DEPRAVED) || HAS_TRAIT(I.signee, TRAIT_FREEMAN))
					correct = TRUE
				if(I.signee.name in GLOB.excommunicated_players)
					correct = TRUE
				if(I.paired)
					if(HAS_TRAIT(I.paired.subject, TRAIT_INQUISITION))
						selfreport = TRUE
						indexed = TRUE
					if(I.paired.subject && I.paired.full && !selfreport)
						if(I.paired.cursedblood)
							if(HAS_TRAIT(I.paired.subject.mind, TRAIT_CBLOOD))
								stopfarming = TRUE
							else
								ADD_TRAIT(I.paired.subject.mind, TRAIT_CBLOOD, "mail")
								cursedblood = TRUE
								if(GLOB.cursedsamples.len)
									GLOB.cursedsamples += ", [I.paired.subject.mind]"
								else
									GLOB.cursedsamples += "[I.paired.subject.mind]"
						if(GLOB.indexed)
							if(HAS_TRAIT(I.paired.subject.mind, TRAIT_INDEXED))
								indexed = TRUE
							if(!indexed)
								ADD_TRAIT(I.paired.subject.mind, TRAIT_INDEXED, "mail")
								if(GLOB.indexed.len)
									GLOB.indexed += ", [I.signee]"
								else
									GLOB.indexed += "[I.signee]"
				if(GLOB.accused && !selfreport)
					if(HAS_TRAIT(I.signee.mind, TRAIT_ACCUSED))
						accused = TRUE
				if(GLOB.confessors && !selfreport)
					if(HAS_TRAIT(I.signee.mind, TRAIT_CONFESSED))
						no = TRUE
					if(!no)
						ADD_TRAIT(I.signee.mind, TRAIT_CONFESSED, "mail")
						if(GLOB.confessors.len)
							GLOB.confessors += ", [I.signee]"
						else
							GLOB.confessors += "[I.signee]"
				if(no | selfreport)
					if(I.paired)
						qdel(I.paired)
					qdel(I)
					visible_message(span_warning("[user] sends something."))
					playsound(loc, 'sound/misc/disposalflush.ogg', 100, FALSE, -1)
					if(no)
						to_chat(user, span_notice("They've already confessed."))
					else if(stopfarming)
						to_chat(user, span_notice("We already have a sample of their accursed blood."))
					if(selfreport)
						to_chat(user, span_notice("Why was that confession signed by an inquisition member? What?"))
					if(indexed)
						visible_message(span_warning("[user] receives something."))
						var/obj/item/inqarticles/indexer/replacement = new /obj/item/inqarticles/indexer/
						user.put_in_hands(replacement)
					return
				else
					if(!correct)
						if(cursedblood)
							bonuses = bonuses + bonuses * I.paired.cursedblood
							if(I.waxed)
								bonuses += 4
							budget2change(bonuses, user, "MARQUE")
							record_round_statistic(STATS_MARQUES_MADE, bonuses)
						if(I.paired && !indexed && !correct && !cursedblood)
							if(I.waxed)
								bonuses += 4
						budget2change(bonuses, user, "MARQUE")
						record_round_statistic(STATS_MARQUES_MADE, bonuses)
					else
						if(I.paired && !indexed && !cursedblood)
							I.marquevalue += bonuses
						if(cursedblood)
							bonuses = bonuses + bonuses * I.paired.cursedblood
							I.marquevalue += bonuses
						if(accused)
							I.marquevalue -= 4
						budget2change(I.marquevalue, user, "MARQUE")
						record_round_statistic(STATS_MARQUES_MADE, I.marquevalue)
					if(I.paired)
						qdel(I.paired)
					qdel(I)
					visible_message(span_warning("[user] sends something."))
					playsound(loc, 'sound/misc/otavanlament.ogg', 100, FALSE, -1)
					playsound(loc, 'sound/misc/disposalflush.ogg', 100, FALSE, -1)
			return

	if(istype(P, /obj/item/inqarticles/indexer))
		if((HAS_TRAIT(user, TRAIT_INQUISITION) || HAS_TRAIT(user, TRAIT_PURITAN)))
			to_chat(user, span_warning("It needs to be paired with a slip or confession."))
			return

	if(istype(P, /obj/item/paper/inqslip/arrival))
		if((HAS_TRAIT(user, TRAIT_INQUISITION) || HAS_TRAIT(user, TRAIT_PURITAN)))
			var/obj/item/paper/inqslip/arrival/I = P
			if(I.signee && I.signed)
				message_admins("INQ ARRIVAL: [user.real_name] ([user.ckey]) has just arrived as a [user.job], earning [I.marquevalue] Marques.")
				log_game("INQ ARRIVAL: [user.real_name] ([user.ckey]) has just arrived as a [user.job], earning [I.marquevalue] Marques.")
				budget2change(I.marquevalue, user, "MARQUE")
				record_round_statistic(STATS_MARQUES_MADE, I.marquevalue)
				qdel(I)
				visible_message(span_warning("[user] sends something."))
				playsound(loc, 'sound/misc/otavasent.ogg', 100, FALSE, -1)
				playsound(loc, 'sound/misc/disposalflush.ogg', 100, FALSE, -1)
			return

	if(istype(P, /obj/item/paper/inqslip/accusation))
		if(HAS_TRAIT(user, TRAIT_INQUISITION) || HAS_TRAIT(user, TRAIT_PURITAN))
			var/obj/item/paper/inqslip/accusation/I = P
			var/has_signature = !!I.signee
			var/has_indexer = I.paired && I.paired.full && I.paired.subject
			if(has_signature || has_indexer)
				var/no
				var/specialno
				var/stopfarming
				var/indexed
				var/bonuses = 0
				var/correct
				var/cursedblood
				var/selfreport

				if(has_signature && has_indexer)
					bonuses = 4

				if(has_indexer)
					if(HAS_TRAIT(I.paired.subject, TRAIT_INQUISITION))
						selfreport = TRUE
					var/mistake = rand(INDEXER_MISTAKE_MIN,INDEXER_MISTAKE_MAX) // clamped down false positive chance
					var/patron_type = 0
					var/second_fp_chance = TRUE
					if(I.paired.subject.patron?.type in ALL_DIVINE_PATRONS)
						patron_type = 1
					else if(I.paired.subject.patron?.type in ALL_INHUMEN_PATRONS)
						patron_type = 2
					else if(I.paired.subject.patron?.type in OLD_GOD_PATRON)
						patron_type = 3
					var/actualmistake = mistake
					if(!HAS_TRAIT(I.paired.subject, TRAIT_ASCENDENT_MIRACLED))
						actualmistake /= 2 // if you've never been ascendentmiracled you're less likely to get false-flagged
					if(prob(actualmistake)) // decent chance of fucking up and calling someone a heretic anyway
						patron_type = 2
						second_fp_chance = FALSE // don't double-dip the false positive
					if(patron_type == 2)
						correct = TRUE
					if(I.paired.subject.name in GLOB.excommunicated_players)
						correct = TRUE
					if(GLOB.indexed && !selfreport)
						if(HAS_TRAIT(I.paired.subject.mind, TRAIT_INDEXED))
							indexed = TRUE
						if(!indexed && !selfreport)
							ADD_TRAIT(I.paired.subject.mind, TRAIT_INDEXED, "mail")
							if(GLOB.indexed.len)
								GLOB.indexed += ", [I.paired.subject]"
							else
								GLOB.indexed += "[I.paired.subject]"
					var/is_vamp = FALSE
					if(I.paired.cursedblood)
						if(HAS_TRAIT(I.paired.subject.mind, TRAIT_CBLOOD))
							stopfarming = TRUE
						if(!stopfarming)
							cursedblood = TRUE
							ADD_TRAIT(I.paired.subject.mind, TRAIT_CBLOOD, "mail")
							if(GLOB.cursedsamples.len)
								GLOB.cursedsamples += ", [I.paired.subject.mind]"
							else
								GLOB.cursedsamples += "[I.paired.subject.mind]"
					else if (second_fp_chance && prob(mistake/((HAS_TRAIT(I.paired.subject, TRAIT_VAMP_BITTEN) || I.paired.subject.has_flaw(/datum/charflaw/sullied)) ? 2 : 4)))
						if(HAS_TRAIT(I.paired.subject.mind, TRAIT_CBLOOD))
							stopfarming = TRUE
						if(!stopfarming)
							cursedblood = TRUE
							ADD_TRAIT(I.paired.subject.mind, TRAIT_CBLOOD, "mail")
							if(GLOB.cursedsamples.len)
								GLOB.cursedsamples += ", [I.paired.subject.mind]"
							else
								GLOB.cursedsamples += "[I.paired.subject.mind]"
							is_vamp = TRUE

					if(GLOB.accused && !selfreport)
						if(HAS_TRAIT(I.paired.subject.mind, TRAIT_ACCUSED))
							no = TRUE
						if(!no)
							ADD_TRAIT(I.paired.subject.mind, TRAIT_ACCUSED, "mail")
							if(GLOB.accused.len)
								GLOB.accused += ", [I.paired.subject]"
							else
								GLOB.accused += "[I.paired.subject]"

					if(GLOB.confessors && !selfreport)
						if(HAS_TRAIT(I.paired.subject.mind, TRAIT_CONFESSED))
							no = TRUE
							specialno = TRUE

					if(cursedblood)
						bonuses = bonuses + bonuses * I.paired.cursedblood
						if(I.waxed)
							bonuses += 4
						budget2change(bonuses, user, "MARQUE")
						record_round_statistic(STATS_MARQUES_MADE, bonuses)

					if(no || selfreport || stopfarming)
						qdel(I.paired)
						qdel(I)
						visible_message(span_warning("[user] sends something."))
						playsound(loc, 'sound/misc/disposalflush.ogg', 100, FALSE, -1)
						if(!cursedblood)
							visible_message(span_warning("[user] receives something."))
							var/obj/item/inqarticles/indexer/replacement = new /obj/item/inqarticles/indexer/
							user.put_in_hands(replacement)
							if(specialno)
								to_chat(user, span_notice("They've confessed."))
							else if(selfreport)
								to_chat(user, span_notice("Why are we accusing our own? What have we come to?"))
							else if(stopfarming)
								to_chat(user, span_notice("We've already collected a sample of their accursed blood."))
							else
								to_chat(user, span_notice("They've already been accused."))
						return

					if(!indexed && !correct && !cursedblood)
						I.marquevalue += bonuses
						budget2change(I.marquevalue, user, "MARQUE")
						record_round_statistic(STATS_MARQUES_MADE, I.marquevalue)

					if(correct && !indexed)
						I.marquevalue += bonuses
						budget2change(I.marquevalue, user, "MARQUE")
						record_round_statistic(STATS_MARQUES_MADE, I.marquevalue)

					var/obj/item/paper/inquisition_report/R = new
					var/id = generate_inquisition_id()
					R.report_id = id
					R.name = "haemological report (#[id])"
					R.fill_report(I.paired.subject, user, mistake, patron_type, is_vamp)
					user.put_in_hands(R)

					qdel(I.paired)
					qdel(I)
					visible_message(span_warning("[user] sends something."))
					visible_message(span_warning("[user] receives a mysterious piece of parchment, after a few minutes..."))
					playsound(loc, 'sound/misc/otavanlament.ogg', 100, FALSE, -1)
					playsound(loc, 'sound/misc/disposalflush.ogg', 100, FALSE, -1)
					return

			else
				if(I.paired && !I.paired.full)
					to_chat(user, span_warning("[I.paired] needs to be full of the accused's blood."))
				else
					to_chat(user, span_warning("[I] requires either a signature, or an INDEXER with their blood."))
				return

	if(istype(P, /obj/item/paper) || istype(P, /obj/item/smallDelivery))
		if(inqcoins)
			to_chat(user, span_warning("The machine doesn't respond."))
			return
		if(!accepts_parcels && !istype(P, /obj/item/paper))
			to_chat(user, span_warning("[src] takes no parcels."))
			return
		if(alert(user, "Send Mail?",,"YES","NO") == "YES")
			var/send2place = sanitize_mail_destination(input(user, "Where to? (Person or #number)", "ROGUETOWN", null))
			if(!send2place)
				return
			if(!mail_exists(send2place))
				to_chat(user, span_warning(mail_fail_msg(send2place)))
				return
			var/obj/structure/roguemachine/mail/target_box = find_mail_box(send2place)
			if(target_box && !target_box.accepts_parcels && !istype(P, /obj/item/paper))
				to_chat(user, span_warning("[target_box] takes no parcels."))
				return
			var/sentfrom = mail_signature_prompt(user)
			if(!sentfrom)
				return
			sign_mail(P, sentfrom)
			var/list/record = mail_item_record(P)
			if(!deliver_mail(P, send2place, sentfrom, key_name(user)))
				to_chat(user, span_warning("The master of mails has perished?"))
				return
			if(!findtext(send2place, "#"))
				playsound(src.loc, 'sound/misc/hiss.ogg', 100, FALSE, -1)
			log_mail_send(user, send2place, record, machine = src, signed_as = sentfrom)
			visible_message(span_warning("[user] sends something."))
			playsound(loc, 'sound/misc/disposalflush.ogg', 100, FALSE, -1)
			return

	if(istype(P, /obj/item/roguecoin/aalloy))
		return

	if(istype(P, /obj/item/roguecoin/inqcoin))
		if(HAS_TRAIT(user, TRAIT_INQUISITION))
			if(coin_loaded && !inqcoins)
				return
			var/obj/item/roguecoin/M = P
			coin_loaded = TRUE
			inqcoins += M.quantity
			update_icon()
			qdel(M)
			playsound(src, 'sound/misc/coininsert.ogg', 100, FALSE, -1)
			return display_marquette(usr)
		else
			return

	if(istype(P, /obj/item/roguecoin))
		var/obj/item/roguecoin/C = P
		var/coin_value = C.get_real_price()
		if(coin_value <= 0)
			return
		coin_loaded += coin_value
		qdel(C)
		playsound(src, 'sound/misc/coininsert.ogg', 100, FALSE, -1)
		update_icon()
		ui_interact(user)
		return
	..()

#undef MAIL_SIGNATURE_TAIL
#undef INDEXER_MISTAKE_MAX
#undef INDEXER_MISTAKE_MIN

/obj/structure/roguemachine/mail/r
	pixel_y = 0
	pixel_x = 32

/obj/structure/roguemachine/mail/l
	pixel_y = 0
	pixel_x = -32

/obj/structure/roguemachine/mail/update_icon()
	cut_overlays()
	if(coin_loaded)
		if(inqcoins > 0)
			add_overlay(mutable_appearance(icon, "[icon_state]-i"))
			set_light(1, 1, 1, l_color = "#ffffff")
		else
			add_overlay(mutable_appearance(icon, "[icon_state]-f"))
			set_light(1, 1, 1, l_color = "#1b7bf1")
	else
		add_overlay(mutable_appearance(icon, "[icon_state]-s"))
		set_light(1, 1, 1, l_color = "#ff0d0d")

/obj/structure/roguemachine/mail/bad
	desc = "Carrier zads have fallen severely out of fashion ever since the advent of this hydropneumatic mail system. This one is too narrow for parcels: it only takes letters."
	icon_state = "mail_receiver"
	accepts_parcels = FALSE

/obj/structure/roguemachine/mail/bad/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("This HERMES only sends and receives letters. Parcels addressed to you must be collected at another one.")

/obj/structure/roguemachine/mail/examine(mob/user)
	. = ..()
	. += "<a href='?src=[REF(src)];directory=1'>Directory:</a> [mailtag]"

/obj/structure/roguemachine/mail/proc/view_directory(mob/user)
	var/dat
	for(var/obj/structure/roguemachine/mail/X in SSroguemachine.hermailers)
		if(X.obfuscated)
			continue
		if(X.mailtag)
			dat += "#[X.ournum] [X.mailtag]<br>"
		else
			dat += "#[X.ournum] [capitalize(get_area_name(X))]<br>"

	var/datum/browser/popup = new(user, "hermes_directory", "<center>HERMES DIRECTORY</center>", 387, 420)
	popup.set_content(dat)
	popup.open(FALSE)

/obj/item/roguemachine/mastermail
	name = "MASTER OF MAILS"
	icon = 'icons/roguetown/misc/machines.dmi'
	icon_state = "mailspecial"
	pixel_y = 32
	max_integrity = 0
	density = FALSE
	blade_dulling = DULLING_BASH
	anchored = TRUE
	w_class = WEIGHT_CLASS_GIGANTIC
	var/new_mail
	var/list/arrivals = list()

/obj/item/roguemachine/mastermail/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("All mail sent through the HERMES is stored here until collected. Opening it will allow one to intercept letters.")
	. += span_info("Food inside here does not spoil, but it starts spoiling again once taken out.")
	. += span_info("Any letters removed and read can be re-sealed by clicking this machine with them, which will put them back.")
	. += span_info("If this is done before the recipient tries to withdraw the mail, they will never know.")

/obj/item/roguemachine/mastermail/update_icon()
	cut_overlays()
	if(new_mail)
		icon_state = "mailspecial-get"
	else
		icon_state = "mailspecial"
	set_light(1, 1, 1, l_color = "#ff0d0d")

/obj/item/roguemachine/mastermail/attack_hand(mob/user)
	if(new_mail)
		new_mail = FALSE
		update_icon()
	ui_interact(user)
	return TRUE

/obj/item/roguemachine/mastermail/proc/receive_mail(obj/item/I, notify = TRUE)
	I.forceMove(src)
	if(notify)
		record_arrival(I)
		new_mail = TRUE
		update_icon()
	SStgui.update_uis(src)

/obj/item/roguemachine/mastermail/Entered(atom/movable/arrived, atom/old_loc)
	. = ..()
	for(var/obj/item/reagent_containers/food/snacks/S as anything in arrived.GetAllContents(/obj/item/reagent_containers/food/snacks))
		if(S.datum_flags & SSobj.processing_flag)
			STOP_PROCESSING(SSobj, S)
			S.rot_paused = TRUE

/obj/item/roguemachine/mastermail/Exited(atom/movable/gone, atom/newLoc)
	. = ..()
	if(QDELETED(gone))
		return
	for(var/obj/item/reagent_containers/food/snacks/S as anything in gone.GetAllContents(/obj/item/reagent_containers/food/snacks))
		if(S.rot_paused)
			S.rot_paused = FALSE
			START_PROCESSING(SSobj, S)

/obj/item/roguemachine/mastermail/proc/record_arrival(obj/item/I)
	if(!I.mailedto)
		return
	var/list/recorded = arrivals[I.mailedto]
	if(!recorded)
		recorded = list()
		arrivals[I.mailedto] = recorded
	recorded[WEAKREF(I)] = mail_label(I)

/obj/item/roguemachine/mastermail/proc/collect_missing(name)
	. = list()
	var/list/recorded = arrivals[name]
	if(!recorded)
		return
	arrivals -= name
	for(var/datum/weakref/ref as anything in recorded)
		var/obj/item/I = ref.resolve()
		if(!I || I.loc != src)
			. += recorded[ref]

/obj/item/roguemachine/mastermail/proc/mail_for(name)
	. = list()
	for(var/obj/item/I in contents)
		if(I.mailedto == name)
			. += I

/proc/mail_alert_effect(obj/item/I)
	return istype(I, /obj/item/paper) ? /datum/status_effect/ugotmail : /datum/status_effect/ugotmail/parcel

/proc/mail_label(obj/item/I)
	var/label = istype(I, /obj/item/paper) ? "a letter" : "\a [I.name]"
	if(I.mailer && I.mailer != MAILER_ANONYMOUS)
		label += " from [I.mailer]"
	return label

/obj/item/roguemachine/mastermail/attack_ghost(mob/dead/observer/user)
	if(..())
		return TRUE
	ui_interact(user)
	return TRUE

/obj/item/roguemachine/mastermail/ui_state(mob/user)
	if(isobserver(user))
		return GLOB.observer_state
	return GLOB.human_adjacent_state

/obj/item/roguemachine/mastermail/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "MasterOfMails", name)
		ui.open()

/obj/item/roguemachine/mastermail/ui_data(mob/user)
	var/list/held = list()
	for(var/obj/item/I in contents)
		held += list(list(
			"ref" = REF(I),
			"name" = I.name,
			"recipient" = I.mailedto,
			"sender" = I.mailer,
		))
	return list(
		"mail" = held,
		"can_take" = isliving(user),
	)

/obj/item/roguemachine/mastermail/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(. || action != "take")
		return
	var/obj/item/I = locate(params["ref"]) in contents
	var/mob/living/user = usr
	if(!I || !istype(user))
		return
	user.log_message("took [I.name] addressed to [I.mailedto || "no one"] from [I.mailer || "no sender"] out of [src]", LOG_GAME)
	I.forceMove(get_turf(user))
	user.put_in_hands(I)
	return TRUE

/obj/item/roguemachine/mastermail/Initialize(mapload)
	. = ..()
	SSroguemachine.hermailermaster = src
	update_icon()

/obj/item/roguemachine/mastermail/attackby(obj/item/P, mob/user, params)
	if(istype(P, /obj/item/paper))
		var/obj/item/paper/PA = P
		if(!PA.mailer && !PA.mailedto && PA.cached_mailer && PA.cached_mailedto)
			PA.mailer = PA.cached_mailer
			PA.mailedto = PA.cached_mailedto
			PA.cached_mailer = null
			PA.cached_mailedto = null
			PA.update_icon()
			to_chat(user, span_warning("I carefully re-seal the letter and place it back in the machine, no one will know."))
	if(!P.mailer || !P.mailedto)
		return ..()
	var/alert_effect = mail_alert_effect(P)
	for(var/mob/living/carbon/human/H in GLOB.human_list)
		if(H.real_name == P.mailedto && !H.has_status_effect(alert_effect)) // quietly readd the status if they tried to check their mail while the letter was being spied on
			H.apply_status_effect(alert_effect)
	if(user.transferItemToLoc(P, src))
		receive_mail(P, FALSE)

/obj/item/roguemachine/mastermail/Destroy()
	set_light(0)
	SSroguemachine.hermailers -= src
	var/turf/T = get_turf(src)
	for(var/obj/item/I in contents)
		I.forceMove(T)
	return ..()


/*
	INQUISITION INTERACTIONS - START
*/

/obj/structure/roguemachine/mail/proc/inqlock()
	inqonly = !inqonly

/obj/structure/roguemachine/mail/proc/display_marquette(mob/user)
	if(!inqcoins)
		return
	if(!marquette)
		marquette = new(src)
	marquette.ui_interact(user)

/obj/structure/roguemachine/mail/Topic(href, href_list)
	..()
	if(!usr.canUseTopic(src, BE_CLOSE))
		return
	if(href_list["directory"])
		view_directory(usr)

/// The MARQUETTE gets its own tgui datum since the HERMES itself already hosts the letter UI.
/datum/marquette_panel
	var/obj/structure/roguemachine/mail/host

/datum/marquette_panel/New(obj/structure/roguemachine/mail/host)
	src.host = host

/datum/marquette_panel/Destroy()
	SStgui.close_uis(src)
	host = null
	return ..()

/datum/marquette_panel/ui_host(mob/user)
	return host

/datum/marquette_panel/ui_state(mob/user)
	return GLOB.human_adjacent_state

/datum/marquette_panel/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "Marquette", "MARQUETTE")
		ui.open()

/datum/marquette_panel/ui_static_data(mob/user)
	var/list/categories = list()
	var/list/contents = list()
	for(var/path in GLOB.inqsupplies)
		var/datum/inqports/PA = GLOB.inqsupplies[path]
		if(!PA.name)
			continue
		categories |= PA.category
		var/list/lines = list()
		if(PA.content_desc)
			lines += PA.content_desc
		else if(PA.contains)
			for(var/atom/item_path as anything in PA.contains)
				lines += "[PA.contains[item_path]]x [capitalize(initial(item_path.name))]"
		else
			var/atom/item_path = PA.item_type
			lines += capitalize(initial(item_path.name))
		contents["[path]"] = lines
	return list("categories" = categories, "contents" = contents)

/// Items keep their declaration order from inqshop.dm.
/datum/marquette_panel/ui_data(mob/user)
	var/list/items_data = list()
	for(var/path in GLOB.inqsupplies)
		var/datum/inqports/PA = GLOB.inqsupplies[path]
		if(!PA.name)
			continue
		if(istype(PA, /datum/inqports/equipment/garrote) && !HAS_TRAIT(user, TRAIT_BLACKBAGGER))
			continue
		items_data += list(list(
			"ref" = "[PA.type]",
			"name" = PA.name,
			"category" = PA.category,
			"cost" = PA.marquescost,
			"remaining" = PA.remaining,
			"maximum" = PA.maximum,
		))
	return list(
		"marques" = host.inqcoins,
		"locked" = host.inqonly,
		"is_puritan" = HAS_TRAIT(user, TRAIT_PURITAN),
		"items" = items_data,
	)

/datum/marquette_panel/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	if(..())
		return TRUE
	var/mob/user = usr
	if(!HAS_TRAIT(user, TRAIT_INQUISITION))
		return TRUE
	switch(action)
		if("eject")
			if(host.inqcoins <= 0)
				return TRUE
			host.coin_loaded = FALSE
			host.update_icon()
			budget2change(host.inqcoins, user, "MARQUE")
			host.inqcoins = 0
			ui.close()
			return TRUE
		if("toggle_lock")
			if(!HAS_TRAIT(user, TRAIT_PURITAN))
				return TRUE
			playsound(host.loc, 'sound/misc/beep.ogg', 100, FALSE, -1)
			for(var/obj/structure/roguemachine/mail/everyhermes in SSroguemachine.hermailers)
				everyhermes.inqlock()
			return TRUE
		if("buy")
			var/datum/inqports/PA = GLOB.inqsupplies[text2path(params["ref"])]
			if(!PA || host.inqcoins < PA.marquescost || (PA.maximum && !PA.remaining))
				return TRUE
			if(host.inqonly && !HAS_TRAIT(user, TRAIT_PURITAN))
				return TRUE
			var/area/A = GLOB.areas_by_type[/area/rogue/indoors/inq/import]
			if(!A)
				return TRUE
			var/list/turfs = list()
			for(var/turf/T in A)
				turfs += T
			host.inqcoins -= PA.marquescost
			if(PA.maximum)
				PA.remaining--
			host.visible_message(span_warning("[user] sends something."))
			playsound(host.loc, 'sound/misc/disposalflush.ogg', 100, FALSE, -1)
			var/turf/T = pick(turfs)
			playsound(T, 'sound/misc/disposalflush.ogg', 100, FALSE, -1)
			var/atom/delivery = new PA.item_type(T)
			for(var/item_path in PA.contains)
				for(var/i in 1 to PA.contains[item_path])
					new item_path(delivery)
			if(!host.inqcoins)
				host.coin_loaded = FALSE
				host.update_icon()
				ui.close()
			return TRUE

/*
	INQUISITION INTERACTIONS - END
*/
