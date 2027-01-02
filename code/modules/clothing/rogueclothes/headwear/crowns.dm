// Crowns.
	// Despite the name, this doesn't include actual flower crowns.
	// It does include circlets, however!

/obj/item/clothing/head/roguetown/crown
	body_parts_covered = NONE

#define GARRISON_CROWN_COLOR "#C2A245"

/obj/item/clothing/head/roguetown/crown/serpcrown
	name = "Crown of Azuria"
	article = "the"
	desc = "Heavy is the head that wears this."
	icon_state = "serpcrown"
	//dropshrink = 0
	dynamic_hair_suffix = null
	sellprice = 200
	resistance_flags = FIRE_PROOF | ACID_PROOF
	anvilrepair = /datum/skill/craft/armorsmithing
	visual_replacement = /obj/item/clothing/head/roguetown/crown/fakecrown
	no_loot_taint = TRUE
	var/listening = TRUE
	var/speaking = TRUE
	var/garrisonline = TRUE
	var/messagereceivedsound = 'sound/misc/scom.ogg'
	var/hearrange = 0 // Only hearable by wearer
	is_important = TRUE
	materia = list(/datum/materia_aspect/solar) // i don't think i have to explain this one
	var/register_as_roguemachine_crown = TRUE // New vars to allow custom donor crowns. Does not prevent custom crowns from being replaced by the original, though.
	var/replace_existing_roguemachine_crown = FALSE

/obj/item/clothing/head/roguetown/crown/serpcrown/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_VIBE_CROWN, VIBEDESC_CROWN))

/obj/item/clothing/head/roguetown/crown/serpcrown/Initialize(mapload)
	. = ..()
	if(register_as_roguemachine_crown)
		if(SSroguemachine.crown)
			if(!replace_existing_roguemachine_crown)
				qdel(src)
				return
			qdel(SSroguemachine.crown)
		SSroguemachine.crown = src
		SSroguemachine.scomm_machines += src
	become_hearing_sensitive()

/obj/item/clothing/head/roguetown/crown/serpcrown/equipped(mob/living/user, slot)
	. = ..()
	if(slot == SLOT_HEAD)
		ADD_TRAIT(user, TRAIT_GARRISON_ITEM, "[ref(src)]")

/obj/item/clothing/head/roguetown/crown/serpcrown/dropped(mob/living/user)
	..()
	REMOVE_TRAIT(user, TRAIT_GARRISON_ITEM, "[ref(src)]")

/obj/item/clothing/head/roguetown/crown/serpcrown/proc/anti_stall()
	src.visible_message(span_danger("The Crown of Azuria crumbles to dust, the ashes spiriting away in the direction of the Keep."))
	SSroguemachine.scomm_machines -= src
	SSroguemachine.crown = null //Do not harddel.
	qdel(src) //Anti-stall


/obj/item/clothing/head/roguetown/crown/serpcrown/attack_right(mob/living/carbon/human/user)
	user.changeNext_move(CLICK_CD_MELEE)
	visible_message(span_notice ("[user] presses [user.p_their()] hands against the [src]."))
	var/input_text = input(user, "Enter your ducal message:", "Crown SCOM")
	if(input_text)
		var/usedcolor = user.voice_color
		if(user.voicecolor_override)
			usedcolor = user.voicecolor_override
		user.whisper(input_text)
		if(length(input_text) > 100)
			input_text = "<small>[input_text]</small>"
		if(!garrisonline)
			for(var/obj/structure/roguemachine/scomm/S in SSroguemachine.scomm_machines)
				S.repeat_message(input_text, src, usedcolor)
			for(var/obj/item/scomstone/S in SSroguemachine.scomm_machines)
				S.repeat_message(input_text, src, usedcolor)
			for(var/obj/item/listenstone/S in SSroguemachine.scomm_machines)
				S.repeat_message(input_text, src, usedcolor)
			SSroguemachine.crown?.repeat_message(input_text, src, usedcolor)

		if(garrisonline)
			input_text = "<big><span style='color: [GARRISON_CROWN_COLOR]'>[input_text]</span></big>" // Prettying up for Garrison line
			for(var/obj/item/scomstone/bad/garrison/S in SSroguemachine.scomm_machines)
				S.repeat_message(input_text, src, usedcolor)
			for(var/obj/item/scomstone/garrison/S in SSroguemachine.scomm_machines)
				S.repeat_message(input_text, src, usedcolor)
			for(var/obj/structure/roguemachine/scomm/S in SSroguemachine.scomm_machines)
				if(S.garrisonline)
					S.repeat_message(input_text, src, usedcolor)
			SSroguemachine.crown?.repeat_message(input_text, src, usedcolor)

/obj/item/clothing/head/roguetown/crown/serpcrown/attack_self(mob/living/user)
	if(.)
		return
	user.changeNext_move(CLICK_CD_MELEE)
	playsound(loc, 'sound/misc/beep.ogg', 100, FALSE, -1)
	garrisonline = !garrisonline
	to_chat(user, span_info("I [garrisonline ? "connect the crown to the garrison SCOMline" : "connect the crown to the general SCOMline"]"))

/obj/item/clothing/head/roguetown/crown/serpcrown/MiddleClick(mob/user)
	if(.)
		return
	user.changeNext_move(CLICK_CD_MELEE)
	playsound(loc, 'sound/misc/beep.ogg', 100, FALSE, -1)
	listening = !listening
	speaking = !speaking
	to_chat(user, span_info("I [speaking ? "unmute" : "mute"] the crown's SCOM capabilities."))
	update_icon()

/obj/item/clothing/head/roguetown/crown/serpcrown/proc/repeat_message(message, atom/A, tcolor, message_language)
	if(!ismob(loc))
		return
	if(tcolor)
		voicecolor_override = tcolor
	if(speaking && message)
		playsound(loc, messagereceivedsound, 100, TRUE, -1)
		say(message, language = message_language)
	voicecolor_override = null

/obj/item/clothing/head/roguetown/crown/serpcrown/say(message, bubble_type, list/spans = list(), sanitize = TRUE, datum/language/language = null, ignore_spam = FALSE, forced = null)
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

/obj/item/clothing/head/roguetown/crown/serpcrown/Destroy()
	SSroguemachine.scomm_machines -= src
	if(SSroguemachine.crown == src)
		SSroguemachine.crown = null
	lose_hearing_sensitivity()
	return ..()

#undef GARRISON_CROWN_COLOR

/obj/item/clothing/head/roguetown/crown/fakecrown
	name = "old crown"
	desc = "A crown, now seemingly lacking any greater purpose other than it's collectors value."
	icon_state = "serpcrown"
	no_loot_taint = TRUE

/obj/item/clothing/head/roguetown/crown/surplus
	name = "crown"
	icon_state = "serpcrowno"
	sellprice = 100
	allowed_race = list(/datum/species/goblinp)
	no_loot_taint = TRUE

/obj/item/clothing/head/roguetown/crown/sparrowcrown
	name = "champion's circlet"
	desc = ""
	icon_state = "sparrowcrown"
	//dropshrink = 0
	dynamic_hair_suffix = null
	resistance_flags = FIRE_PROOF | ACID_PROOF
	sellprice = 50
	anvilrepair = /datum/skill/craft/armorsmithing
	no_loot_taint = TRUE

/obj/item/clothing/head/roguetown/nyle
	name = "jewel of nyle"
	icon_state = "nile"
	body_parts_covered = null
	slot_flags = ITEM_SLOT_HEAD
	dynamic_hair_suffix = null
	sellprice = 100
	resistance_flags = FIRE_PROOF
	anvilrepair = /datum/skill/craft/armorsmithing
	no_loot_taint = TRUE

/obj/item/clothing/head/roguetown/nyle/consortcrown
	name = "gem-encrusted crown"
	icon_state = "consortcrown"
	item_state = "consortcrown"
	sellprice = 100

/obj/item/clothing/head/roguetown/circlet
	name = "golden circlet"
	body_parts_covered = NONE
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head_items.dmi'
	icon_state = "circlet"
	item_state = "circlet"
	sellprice = 50
	no_loot_taint = TRUE

/obj/item/clothing/head/roguetown/circlet/carvedgem
	name = "generic carved gem circlet"
	desc = "You shouldn't see this."
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head.dmi'
	smeltresult = null
	salvage_result = null
	sellprice = 0

/obj/item/clothing/head/roguetown/circlet/carvedgem/jade
	name = "jade circlet"
	desc = "An ornate circlet carved out of jade."
	icon_state = "circlet_jade"

/obj/item/clothing/head/roguetown/circlet/carvedgem/amber
	name = "amber circlet"
	desc = "An ornate circlet carved out of amber."
	icon_state = "circlet_amber"

/obj/item/clothing/head/roguetown/circlet/carvedgem/shell
	name = "shell circlet"
	desc = "An ornate circlet carved out of shell."
	icon_state = "circlet_shell"

/obj/item/clothing/head/roguetown/circlet/carvedgem/rose
	name = "rosestone circlet"
	desc = "An ornate circlet carved out of rosestone."
	icon_state = "circlet_rose"

/obj/item/clothing/head/roguetown/circlet/carvedgem/turq
	name = "cerulite circlet"
	desc = "An ornate circlet carved out of cerulite."
	icon_state = "circlet_turq"

/obj/item/clothing/head/roguetown/circlet/carvedgem/onyxa
	name = "onyxa circlet"
	desc = "An ornate circlet carved out of onyxa."
	icon_state = "circlet_onyxa"

/obj/item/clothing/head/roguetown/circlet/carvedgem/coral
	name = "heartstone circlet"
	desc = "An ornate circlet carved out of heartstone."
	icon_state = "circlet_coral"

/obj/item/clothing/head/roguetown/circlet/carvedgem/porcelain
	name = "porcelain circlet"
	desc = "An ornate circlet made out of porcelain."
	icon_state = "circlet_porcelain"
	toggle_icon_state = FALSE

/obj/item/clothing/head/roguetown/circlet/carvedgem/opal
	name = "opal circlet"
	desc = "An ornate circlet carved out of opal."
	icon_state = "circlet_opal"
	alternate_worn_layer = 8.9 //On top of helmet
