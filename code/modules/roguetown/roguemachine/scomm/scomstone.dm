//SCOMSTONE					SCOMSTONE

/obj/item/scomstone
	name = "scomstone"
	icon_state = "ring_scom"
	desc = "A heavy ring made of metal. There is a gem embedded in the center - dim, but alive."
	gripped_intents = null
	dropshrink = 0.6
	possible_item_intents = list(INTENT_GENERIC)
	force = 10
	throwforce = 10
	slot_flags = ITEM_SLOT_MOUTH|ITEM_SLOT_HIP|ITEM_SLOT_NECK|ITEM_SLOT_RING
	obj_flags = null
	icon = 'icons/roguetown/items/misc.dmi'
	w_class = WEIGHT_CLASS_SMALL
	experimental_inhand = TRUE
	muteinmouth = TRUE
	var/cooldown = 60 SECONDS
	var/on_cooldown = FALSE
	var/cooldown_end_time
	var/listening = TRUE
	var/speaking = TRUE
	var/messagereceivedsound = 'sound/misc/scom.ogg'
	var/scomstone_number
	var/hearrange = 1 // change to 0 if you want your special scomstone to be only hearable by wearer
	drop_sound = 'sound/foley/coinphy (1).ogg'
	grid_width = 32
	grid_height = 32

/obj/item/scomstone/proc/get_cooldown_text()
	var/time_left = max(0, cooldown_end_time - world.time)

	var/total_seconds = round(time_left / 10)
	var/minutes = FLOOR(total_seconds / 60, 1)
	var/seconds = total_seconds % 60

	if(minutes)
		return "[minutes] minute[minutes == 1 ? "" : "s"] and [seconds] second[seconds == 1 ? "" : "s"]"

	return "[seconds] second[seconds == 1 ? "" : "s"]"

/obj/item/scomstone/get_mechanics_examine(mob/user)
	. = ..()
	if(istype(src, /obj/item/scomstone/church))
		. += span_info("Rings of Communion can only send messages within town areas.")
		. += span_info("Right-click the ring to send a message to other Rings of Communion. Middle-click it to mute or unmute it.")
		return
	. += span_info("Most SCOMSTONEs function as handheld SCOMs. The only exception are HOUNDSTONES, which have access to an exclusive SCOMline for the Keep's royalty and guards.")
	// . += span_info("SCOMSTONEs, like their immobile forefathers, have a unique number attached to them. If someone knows this number, they can directly open a private SCOMline with the SCOMSTONE-in-question.") // commented until readdition
	. += span_info("Right-click a SCOMSTONE or CROWNSTONE to prepare a message. This message will be heard through every SCOM in the kingdom-and-abroad, but comes with a minor cooldown.")
	. += span_info("Middle-click a SCOMSTONE to mute or unmute it.")
	. += span_info("Activate a CROWNSTONE in your hand to swap between the general SCOMline and the royal SCOMline. The latter is denoted by crimson lettering, and is exclusively heard by those with either a HOUNDSTONE or retuned SCOM.")

/obj/item/scomstone/attack_right(mob/living/carbon/human/user)
	if(on_cooldown)
		to_chat(user, span_warning("The gemstone inside still radiates heat from its last transmission. It will cool in [get_cooldown_text()]."))
		playsound(loc, 'sound/misc/machineno.ogg', 100, FALSE, -1)
		return
	user.changeNext_move(CLICK_CD_INTENTCAP)
	visible_message(span_notice ("[user] presses [user.p_their()] [src.name] against [user.p_their()] mouth."))
	var/input_text = input(user, "Enter your message:", "Message")
	if(!input_text)
		return
	var/usedcolor = user.voice_color
	if(user.voicecolor_override)
		usedcolor = user.voicecolor_override
	user.whisper(input_text)
	if(length(input_text) > 100) //When these people talk too much, put that shit in slow motion, yeah
		input_text = "<small>[input_text]</small>"
	for(var/obj/structure/roguemachine/scomm/S in SSroguemachine.scomm_machines)
		S.repeat_message(input_text, src, usedcolor)
	for(var/obj/item/scomstone/S in SSroguemachine.scomm_machines)
		S.repeat_message(input_text, src, usedcolor)
	for(var/obj/item/listenstone/S in SSroguemachine.scomm_machines) //make the listenstone hear scomstone
		S.repeat_message(input_text, src, usedcolor)
	SSroguemachine.crown?.repeat_message(input_text, src, usedcolor)
	on_cooldown = TRUE
	cooldown_end_time = world.time + cooldown
	addtimer(CALLBACK(src, PROC_REF(reset_cooldown), user), cooldown)

/obj/item/scomstone/proc/reset_cooldown(mob/living/carbon/human/user)
	to_chat(user, span_notice("[src] is ready for use again."))
	playsound(loc, 'sound/misc/machineyes.ogg', 100, FALSE, -1)
	on_cooldown = FALSE

/obj/item/scomstone/MiddleClick(mob/user)
	if(.)
		return
	user.changeNext_move(CLICK_CD_INTENTCAP)
	playsound(loc, 'sound/misc/beep.ogg', 100, FALSE, -1)
	listening = !listening
	speaking = !speaking
	to_chat(user, span_info("I [speaking ? "unmute" : "mute"] the scomstone."))
	update_icon()

/obj/item/scomstone/Destroy()
	SSroguemachine.scomm_machines -= src
	lose_hearing_sensitivity()
	return ..()

/obj/item/scomstone/Initialize(mapload)
	. = ..()
	become_hearing_sensitive()
	update_icon()
	SSroguemachine.scomm_machines += src
	scomstone_number = SSroguemachine.scomm_machines.len

/obj/item/scomstone/examine(mob/user)
	. = ..()
	if(scomstone_number)
		. += "Its designation is #[scomstone_number]."

/obj/item/scomstone/proc/repeat_message(message, atom/A, tcolor, message_language)
	if(!ismob(loc))
		return
	if(tcolor)
		voicecolor_override = tcolor
	if(speaking && message)
		playsound(loc, messagereceivedsound, 100, TRUE, -1)
		say(message, language = message_language)
	voicecolor_override = null


/obj/item/scomstone/say(message, bubble_type, list/spans = list(), sanitize = TRUE, datum/language/language = null, ignore_spam = FALSE, forced = null)
	if(!can_speak())
		return
	if(message == "" || !message)
		return
	spans |= speech_span
	if(!language)
		language = get_default_language()
	if(istype(loc, /obj/item))
		var/obj/item/I = loc
		I.send_speech(message, hearrange, I, , spans, message_language=language)
	else
		send_speech(message, hearrange, src, , spans, message_language=language)

/obj/item/scomstone/bad
	name = "serfstone"
	desc = "A rusty shoddily-made metal ring. The gem embedded within is barely holding on."
	icon_state = "ring_serfscom"
	listening = FALSE

/obj/item/scomstone/bad/attack_right(mob/user)
	return

// garrison scoms/listenstones

/obj/item/scomstone/garrison
	name = "crownstone"
	icon_state = "ring_crownscom"
	desc = "A lavish golden ring with the mark of the Crown. Heavy and garish. The gem embedded flickering in excitement."
	var/garrisonline = TRUE
	messagereceivedsound = 'sound/misc/garrisonscom.ogg'
	hearrange = 0
	sellprice = 100

/obj/item/scomstone/garrison/hand
	name = "handpin"
	desc = "A unique crownstone, perfect for long days and short lives, both honor and burden."
	icon = 'icons/roguetown/clothing/special/hand.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/hand.dmi'
	icon_state = "handpin"

/obj/item/scomstone/garrison/equipped(mob/living/user, slot)
	. = ..()
	if(slot == SLOT_RING)
		ADD_TRAIT(user, TRAIT_GARRISON_ITEM, "[ref(src)]")

/obj/item/scomstone/garrison/dropped(mob/living/user)
	..()
	REMOVE_TRAIT(user, TRAIT_GARRISON_ITEM, "[ref(src)]")

/obj/item/scomstone/garrison/attack_right(mob/living/carbon/human/user)
	user.changeNext_move(CLICK_CD_INTENTCAP)
	if(on_cooldown)
		to_chat(user, span_warning("The gemstone inside still radiates heat from its last transmission. It will cool in [get_cooldown_text()]."))
		playsound(loc, 'sound/misc/machineno.ogg', 100, FALSE, -1)
		return
	if(!get_location_accessible(user, BODY_ZONE_PRECISE_MOUTH, grabs = TRUE))
		to_chat(user, span_warning("My mouth is covered!"))
		return
	visible_message(span_notice ("[user] presses [user.p_their()] [src.name] against [user.p_their()] mouth."))
	var/input_text = input(user, "Enter your message:", "Message")
	if(!input_text)
		return
	var/usedcolor = user.voice_color
	if(user.voicecolor_override)
		usedcolor = user.voicecolor_override
	user.whisper(input_text)
	if(length(input_text) > 100) //When these people talk too much, put that shit in slow motion, yeah
		input_text = "<small>[input_text]</small>"
	playsound(loc, 'sound/misc/garrisonscom.ogg', 100, FALSE, -1)
	if(garrisonline)
		input_text = "<big><span style='color: [GARRISON_SCOM_COLOR]'>[input_text]</span></big>" //Prettying up for Garrison line
		for(var/obj/item/scomstone/bad/garrison/S in SSroguemachine.scomm_machines)
			S.repeat_message(input_text, src, usedcolor)
		for(var/obj/item/scomstone/garrison/S in SSroguemachine.scomm_machines)
			S.repeat_message(input_text, src, usedcolor)
		for(var/obj/structure/roguemachine/scomm/S in SSroguemachine.scomm_machines)
			if(S.garrisonline)
				S.repeat_message(input_text, src, usedcolor)
		SSroguemachine.crown?.repeat_message(input_text, src, usedcolor)
		on_cooldown = TRUE
		cooldown_end_time = world.time + cooldown
		addtimer(CALLBACK(src, PROC_REF(reset_cooldown)), cooldown)
		return
	for(var/obj/structure/roguemachine/scomm/S in SSroguemachine.scomm_machines)
		S.repeat_message(input_text, src, usedcolor)
	for(var/obj/item/scomstone/S in SSroguemachine.scomm_machines)
		S.repeat_message(input_text, src, usedcolor)
	for(var/obj/item/listenstone/S in SSroguemachine.scomm_machines)
		S.repeat_message(input_text, src, usedcolor)
	SSroguemachine.crown?.repeat_message(input_text, src, usedcolor)
	on_cooldown = TRUE

	cooldown_end_time = world.time + cooldown
	addtimer(CALLBACK(src, PROC_REF(reset_cooldown)), cooldown)

/obj/item/scomstone/garrison/attack_self(mob/living/user)
	if(.)
		return
	user.changeNext_move(CLICK_CD_INTENTCAP)
	playsound(loc, 'sound/misc/beep.ogg', 100, FALSE, -1)
	garrisonline = !garrisonline
	to_chat(user, span_info("I [garrisonline ? "connect to the garrison SCOMline" : "connect to the general SCOMline"]"))
	update_icon()

/obj/item/scomstone/garrison/update_icon()
	icon_state = "[initial(icon_state)][garrisonline ? "_on" : ""]"

/obj/item/scomstone/bad/garrison
	name = "houndstone"
	desc = "A basic metal ring. It has a well-cut, dismal gem embedded - bearing the mark of the Crown."
	icon_state = "ring_houndscom"
	listening = FALSE
	messagereceivedsound = 'sound/misc/garrisonscom.ogg'
	hearrange = 0

/obj/item/scomstone/bad/garrison/equipped(mob/living/user, slot)
	. = ..()
	if(slot == SLOT_RING)
		ADD_TRAIT(user, TRAIT_GARRISON_ITEM, "[ref(src)]")

/obj/item/scomstone/bad/garrison/dropped(mob/living/user)
	..()
	REMOVE_TRAIT(user, TRAIT_GARRISON_ITEM, "[ref(src)]")

/obj/item/scomstone/church
	name = "ring of communion"
	icon_state = "ring_ruby" //Placeholder sprite. Currently not used anywhere else.
	desc = "A lavish golden ring bearing sigils of the ten engraved upon the signet. The red gemstone embedded in the center glows faintly."
	cooldown = 3 MINUTES
	hearrange = 0
	sellprice = 50
	var/mob/ring_holder

/obj/item/scomstone/church/equipped(mob/user, slot, initial = FALSE)
	. = ..()
	if(loc != user)
		stop_tracking_holder()
		return
	if(ring_holder == user)
		return
	stop_tracking_holder()
	ring_holder = user
	RegisterSignal(ring_holder, COMSIG_MOVABLE_MOVED, PROC_REF(on_holder_moved))

/obj/item/scomstone/church/dropped(mob/user, silent = FALSE)
	stop_tracking_holder()
	return ..()

/obj/item/scomstone/church/Moved(atom/oldloc, direction, forced = FALSE)
	. = ..()
	if(ring_holder && loc != ring_holder)
		stop_tracking_holder()

/obj/item/scomstone/church/Destroy()
	stop_tracking_holder()
	return ..()

/obj/item/scomstone/church/proc/stop_tracking_holder()
	if(ring_holder)
		UnregisterSignal(ring_holder, COMSIG_MOVABLE_MOVED)
		ring_holder = null

/obj/item/scomstone/church/proc/on_holder_moved(mob/source, atom/oldloc)
	SIGNAL_HANDLER
	var/area/old_area = get_area(oldloc)
	var/area/new_area = get_area(source)
	if(is_type_in_typecache(old_area, GLOB.roguetown_areas_typecache) && !is_type_in_typecache(new_area, GLOB.roguetown_areas_typecache))
		to_chat(source, span_warning("[src] fizzles. It's conneciton is weak; and it can no longer transmit messages until you return to the city."))

/obj/item/scomstone/church/proc/can_transmit_in_town(mob/user)
	var/area/user_area = get_area(user)
	var/area/ring_area = get_area(src)
	if(is_type_in_typecache(user_area, GLOB.roguetown_areas_typecache) && is_type_in_typecache(ring_area, GLOB.roguetown_areas_typecache))
		return TRUE
	to_chat(user, span_warning("The ring buzzes weakly. It can only transmit messages within town areas."))
	return FALSE

/obj/item/scomstone/church/attack_right(mob/living/carbon/human/user)
	if(!can_transmit_in_town(user))
		return
	if(on_cooldown)
		to_chat(user, span_warning("The gemstone inside still radiates heat from its last transmission. It will cool in [get_cooldown_text()]."))
		playsound(loc, 'sound/misc/machineno.ogg', 100, FALSE, -1)
		return
	user.changeNext_move(CLICK_CD_INTENTCAP)
	visible_message(span_notice("[user] presses [user.p_their()] [src.name] against [user.p_their()] mouth."))
	var/input_text = input(user, "Enter your message:", "Message") as text|null
	if(!input_text || QDELETED(src) || !user.canUseTopic(src, BE_CLOSE))
		return
	if(!can_transmit_in_town(user))
		return
	if(on_cooldown)
		to_chat(user, span_warning("The gemstone inside still radiates heat from its last transmission. It will cool in [get_cooldown_text()]."))
		return
	var/usedcolor = user.voicecolor_override || user.voice_color
	user.whisper(input_text)
	input_text = trim(copytext(sanitize(input_text), 1, MAX_MESSAGE_LEN))
	if(!input_text)
		return
	if(length(input_text) > 100)
		input_text = "<small>[input_text]</small>"
	transmit_church_message(input_text, usedcolor)
	on_cooldown = TRUE
	cooldown_end_time = world.time + cooldown
	addtimer(CALLBACK(src, PROC_REF(reset_cooldown), user), cooldown)

/obj/item/scomstone/church/proc/transmit_church_message(message, voice_color)
	for(var/obj/item/scomstone/church/ring in SSroguemachine.scomm_machines)
		ring.repeat_message(message, src, voice_color)

/obj/item/scomstone/church/repeat_message(message, atom/source, tcolor, message_language)
	if(!istype(source, /obj/item/scomstone/church) || !message)
		return
	return ..(span_honeyyellow(message), source, tcolor, message_language)
