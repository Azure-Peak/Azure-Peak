/datum/emote/living/flap
	key = "flap"
	key_third_person = "flaps"
	message = "flaps their wings."
	restraint_check = TRUE
	var/wing_time = 20

/datum/emote/living/carbon/human/flap/can_run_emote(mob/user, status_check = TRUE , intentional)
	return FALSE

/datum/emote/living/flap/aflap
	key = "aflap"
	key_third_person = "aflaps"
	message = "flaps their wings ANGRILY!"
	restraint_check = TRUE
	wing_time = 10

/datum/emote/living/carbon/human/aflap/can_run_emote(mob/user, status_check = TRUE , intentional)
	return FALSE

/datum/emote/living/meow
	key = "meow"
	key_third_person = "meows!"
	message = "meows!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_meow()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		set name = "Meow"
		set category = "Emotes.Wildtongue" //Wildtongue
		emote("meow", intentional = TRUE, animal = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that."))
		return

/datum/emote/living/mreow
	key = "mreow"
	key_third_person = "meows!"
	message = "meows!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_mreow()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		set name = "Mreow"
		set category = "Emotes.Wildtongue" //Wildtongue
		emote("meow", intentional = TRUE, animal = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/mrrp
	key = "mrrp"
	key_third_person = "mrrps!"
	message = "mrrps!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/proc/emote_mrrp()
	set name = "Mrrp"
	set category = "Emotes.Wildtongue"
	if(iscarbon(src))
		var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
		if(!istype(tongue, /obj/item/organ/tongue/wild_tongue))
			to_chat(src, span_warning("Your tongue doesn't do that"))
			return
	emote("mrrp", intentional = TRUE, animal = TRUE)

/datum/emote/living/caw
	key = "caw"
	key_third_person = "caws!"
	message = "caws!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_caw()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		set name = "Caw"
		set category = "Emotes.Wildtongue"
		emote("caw", intentional = TRUE, animal = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/peep
	key = "peep"
	key_third_person = "peeps!"
	message = "peeps!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_peep()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		set name = "Peep"
		set category = "Emotes.Wildtongue"
		emote("peep", intentional = TRUE, animal = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/hoot
	key = "hoot"
	key_third_person = "hoots!"
	message = "hoots!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_hoot()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		set name = "Hoot"
		set category = "Emotes.Wildtongue"
		emote("hoot", intentional = TRUE, animal = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/squeak
	key = "squeak"
	key_third_person = "squeaks!"
	message = "squeaks!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/proc/emote_squeak()
	set name = "Squeak"
	set category = "Emotes.Wildtongue"
	if(iscarbon(src))
		var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
		if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/lizard) && !istype(tongue, /obj/item/organ/tongue/moth))
			to_chat(src, span_warning("Your tongue doesn't do that"))
			return
	emote("squeak", intentional = TRUE, animal = TRUE)

/datum/emote/living/hiss
	key = "hiss"
	key_third_person = "hisses!"
	message = "hisses!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/proc/emote_hiss()
	set name = "Hiss"
	set category = "Emotes.Wildtongue"
	if(iscarbon(src))
		var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
		if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/lizard))
			to_chat(src, span_warning("Your tongue doesn't do that"))
			return
	emote("hiss", intentional = TRUE, animal = TRUE)

/datum/emote/living/phiss
	key = "phiss"
	key_third_person = "hisses!"
	message = "hisses!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_phiss()
	set name = "PHiss"
	set category = "Emotes.Wildtongue"
	var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
	if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/lizard))
		to_chat(src, span_warning("Your tongue doesn't do that"))
		return
	emote("phiss", intentional = TRUE, animal = TRUE)

/datum/emote/living/roar
	key = "roar"
	key_third_person = "roars!"
	message = "roars!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE

/mob/living/carbon/human/proc/emote_roar()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		set name = "Roar"
		set category = "Emotes.Wildtongue"
		emote("roar", intentional = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/howl
	key = "howl"
	key_third_person = "howls!"
	message = "howls!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_howl()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		set name = "Howl"
		set category = "Emotes.Wildtongue"
		emote("howl", intentional = TRUE, animal = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/cackle
	key = "cackle"
	key_third_person = "cackles!"
	message = "cackles!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/datum/emote/living/cackle/run_emote(mob/living/user, params, type_override, intentional)
	. = ..()
	if(.)
		// Apply Xylix buff to those with the trait who hear the cackling
		// Only apply if the hearer is not the one cackling
		for(var/mob/living/carbon/human/H in hearers(7, user))
			if(H == user || !H.client)
				continue
			if(HAS_TRAIT(H, TRAIT_XYLIX) && !H.has_status_effect(/datum/status_effect/buff/xylix_joy))
				H.apply_status_effect(/datum/status_effect/buff/xylix_joy)
				to_chat(H, span_info("The cackling brings a smile to my face, and fortune to my steps!"))

/mob/living/carbon/human/proc/emote_cackle()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		set name = "Cackle"
		set category = "Emotes.Wildtongue"
		emote("cackle", intentional = TRUE, animal = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/whine
	key = "whine"
	key_third_person = "whines."
	message = "whines."
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_whine()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		set name = "Whine"
		set category = "Emotes.Wildtongue"
		emote("whine", intentional = TRUE, animal = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/fwhine
	key = "fwhine"
	key_third_person = "whines like a Venard."
	message = "whines like a Venard."
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_fwhine()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		set name = "Whine (Venard)"
		set category = "Emotes.Wildtongue"
		emote("fwhine", intentional = TRUE, animal = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/psnort
	key = "psnort"
	key_third_person = "psnorts"
	message = "lets out an elongated snort."
	emote_type = EMOTE_AUDIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_snort()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		set name = "Snort (Animal)"
		set category = "Emotes.Wildtongue"
		emote("psnort", intentional = TRUE, animal = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/oink
	key = "oink"
	key_third_person = "oinks."
	message = "oinks."
	emote_type = EMOTE_AUDIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_oink()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		set name = "Oink"
		set category = "Emotes.Wildtongue"
		emote("oink", intentional = TRUE, animal = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/trill
	key = "trill"
	key_third_person = "trills!"
	message = "trills!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_trill()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		set name = "Trill"
		set category = "Emotes.Wildtongue"
		emote("trill", intentional = TRUE, animal = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/purr
	key = "purr"
	key_third_person = "purrs!"
	message = "purrs!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_purr()
	set name = "Purr"
	set category = "Emotes.Wildtongue"
	var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
	if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/lizard))
		to_chat(src, span_warning("Your tongue doesn't do that"))
		return
	emote("purr", intentional = TRUE, animal = TRUE)

/datum/emote/living/moo
	key = "moo"
	key_third_person = "moos!"
	message = "moos!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_moo()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		set name = "Moo"
		set category = "Emotes.Wildtongue"
		emote("moo", intentional = TRUE, animal = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/bark
	key = "bark"
	key_third_person = "barks!"
	message = "barks!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_bark()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		set name = "Bark"
		set category = "Emotes.Wildtongue"
		emote("bark", intentional = TRUE, animal = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/growl
	key = "growl"
	key_third_person = "growls!"
	message = "growls!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_growl()
	set name = "Growl"
	set category = "Emotes.Wildtongue"
	var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
	if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/lizard))
		to_chat(src, span_warning("Your tongue doesn't do that"))
		return
	emote("growl", intentional = TRUE, animal = TRUE)

/datum/emote/living/prbt
	key = "prbt"
	key_third_person = "prbts!"
	message = "prbts!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/proc/emote_prbt()
	set name = "Prbt"
	set category = "Emotes.Wildtongue"
	if(iscarbon(src))
		var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
		if(!istype(tongue, /obj/item/organ/tongue/wild_tongue))
			to_chat(src, span_warning("Your tongue doesn't do that"))
			return
	emote("prbt", intentional = TRUE, animal = TRUE)

/datum/emote/living/bleat
	key = "bleat"
	key_third_person = "bleats!"
	message = "bleats!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled sound!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_bleat()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		set name = "Bleat"
		set category = "Emotes.Wildtongue"
		emote("bleat", intentional = TRUE, animal = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/chitter
	key = "chitter"
	key_third_person = "chitters!"
	message = "chitters!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "makes a muffled chitter!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_chitter()
	set name = "Chitter"
	set category = "Emotes.Wildtongue"
	var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
	if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/moth))
		to_chat(src, span_warning("Your tongue doesn't do that"))
		return
	emote("chitter", intentional = TRUE, animal = TRUE)

/datum/emote/living/flutter
	key = "flutter"
	key_third_person = "flutters!"
	message = "flutters!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	show_runechat = FALSE

/mob/living/carbon/human/proc/emote_flutter()
	set name = "Flutter"
	set category = "Emotes.Wildtongue"
	var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
	if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/moth))
		to_chat(src, span_warning("Your tongue doesn't do that"))
		return
	emote("flutter", intentional = TRUE)

/datum/emote/living/yip
	key = "yip"
	key_third_person = "yips"
	message = "yips!"
	emote_type = EMOTE_AUDIBLE
	message_muffled = "makes a muffled yip!"
	is_animal = TRUE
	show_runechat = FALSE

/mob/living/carbon/human/proc/emote_yip()
	set name = "Yip"
	set category = "Emotes.Wildtongue"
	var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
	if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/lizard))
		to_chat(src, span_warning("Your tongue doesn't do that"))
		return
	emote("yip", intentional = TRUE)

/datum/emote/living/lizard_bellow
	key = "bellow"
	key_third_person = "bellows"
	message = "bellows!"
	emote_type = EMOTE_AUDIBLE
	message_muffled = "makes a muffled bellow!"
	is_animal = TRUE
	show_runechat = FALSE

/mob/living/carbon/human/proc/emote_lizard_bellow()
	set name = "LizBellow"
	set category = "Emotes.Wildtongue"
	var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
	if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/lizard))
		to_chat(src, span_warning("Your tongue doesn't do that"))
		return
	emote("bellow", intentional = TRUE)

/datum/emote/living/lizard_hiss
	key = "hiss"
	key_third_person = "hisses"
	message = "hisses!"
	emote_type = EMOTE_AUDIBLE
	message_muffled = "makes a muffled hiss!"
	is_animal = TRUE
	show_runechat = FALSE

/mob/living/carbon/human/proc/emote_lizard_hiss()
	set name = "LizHiss"
	set category = "Emotes.Wildtongue"
	var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
	if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/lizard))
		to_chat(src, span_warning("Your tongue doesn't do that"))
		return
	emote("hiss", intentional = TRUE)

/datum/emote/living/lizard_squeal
	key = "squeal"
	key_third_person = "squeals"
	message = "squeals!"
	emote_type = EMOTE_AUDIBLE
	message_muffled = "makes a muffled squeal!"
	is_animal = TRUE
	show_runechat = FALSE

/mob/living/carbon/human/proc/emote_lizard_squeal()
	set name = "LizSqueal"
	set category = "Emotes.Wildtongue"
	var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
	if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/lizard))
		to_chat(src, span_warning("Your tongue doesn't do that"))
		return
	emote("squeal", intentional = TRUE)

/datum/emote/living/emote_lizard_thump
	key = "thump"
	key_third_person = "squeals"
	message = "thumps!"
	emote_type = EMOTE_VISIBLE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_lizard_thump()
	set name = "LizThump"
	set category = "Emotes.Wildtongue"
	var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
	if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/lizard))
		to_chat(src, span_warning("Your tongue doesn't do that"))
		return
	emote("thump", intentional = TRUE)

// counting construct emotes as "animal" for the same reason all of the above are (preferences)
/datum/emote/living/emote_construct_tick
	key = "tick"
	key_third_person = "ticks"
	message = "emits a mechanical ticking."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_construct_tick()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/construct))
		set name = "Tick"
		set category = "Emotes.Noises"
		emote("tick", intentional = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/emote_construct_creak
	key = "creak"
	key_third_person = "creaks"
	message = "creaks."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE
	is_animal = TRUE
	vary = TRUE

/mob/living/carbon/human/proc/emote_construct_creak()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/construct))
		set name = "Creak"
		set category = "Emotes.Noises"
		emote("creak", intentional = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/emote_construct_spark
	key = "spark"
	key_third_person = "sparks"
	message = "twitches and emits a small arcyne spark."
	emote_type = EMOTE_AUDIBLE
	show_runechat = FALSE
	is_animal = TRUE
	snd_vol = 25
	vary = TRUE

/mob/living/carbon/human/proc/emote_construct_spark()
	if(istype(usr.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/construct))
		set name = "Spark"
		set category = "Emotes.Noises"
		emote("spark", intentional = TRUE)
	else
		to_chat(usr, span_warning("Your tongue doesn't do that"))
		return

/datum/emote/living/gao
	key = "gao"
	key_third_person = "gaos"
	message = "gaos."
	emote_type = EMOTE_AUDIBLE
	message_muffled = "lets out a silent gao."
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_gao()
	set name = "Gao"
	set category = "Emotes.Wildtongue"
	var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
	if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/lizard))
		to_chat(src, span_warning("Your tongue doesn't do that"))
		return
	emote("gao", intentional = TRUE, animal = TRUE)

/datum/emote/living/woof
	key = "woof"
	key_third_person = "woofs"
	message = "woofs."
	emote_type = EMOTE_AUDIBLE
	message_muffled = "lets out a silent woof."
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_woof()
	set name = "Woof"
	set category = "Emotes.Wildtongue"
	var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
	if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/lizard))
		to_chat(src, span_warning("Your tongue doesn't do that"))
		return
	emote("woof", intentional = TRUE, animal = TRUE)

/datum/emote/living/woof2
	key = "woof2"
	key_third_person = "woofs"
	message = "woofs."
	emote_type = EMOTE_AUDIBLE
	message_muffled = "lets out a silent woof."
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_woof2()
	set name = "Woof2"
	set category = "Emotes.Wildtongue"
	var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
	if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/lizard))
		to_chat(src, span_warning("Your tongue doesn't do that"))
		return
	emote("woof2", intentional = TRUE, animal = TRUE)
