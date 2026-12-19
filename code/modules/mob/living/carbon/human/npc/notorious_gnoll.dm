/mob/living/carbon/human/species/gnoll/notorious
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_ORCS)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	var/datum/advclass/gnoll_class
	var/list/gnoll_class_answers
	var/class_worn = FALSE
	var/pack_gnoll = FALSE

/mob/living/carbon/human/species/gnoll/notorious/pack
	threat_point = THREAT_ELITE_PLUS
	pack_gnoll = TRUE

/mob/living/carbon/human/species/gnoll/notorious/Initialize(mapload)
	. = ..()
	gender = pick(MALE, FEMALE)
	real_name = gnoll_pack_name()
	name = real_name
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)

/mob/living/carbon/human/species/gnoll/notorious/after_creation()
	if(class_worn)
		return
	..()
	set_patron(/datum/patron/inhumen/graggar)
	AddComponent(/datum/component/ai_aggro_system)
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	roll_gnoll_class()
	gnoll_class?.equipme(src, given_answers = gnoll_class_answers, apply_prefs = FALSE)
	skin_armor = new /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/notorious(src)
	put_in_r_hand(new /obj/item/rogueweapon/werewolf_claw/gnoll/notorious/right(src))
	put_in_l_hand(new /obj/item/rogueweapon/werewolf_claw/gnoll/notorious/left(src))
	regenerate_icons()
	fill_energy()

/mob/living/carbon/human/species/gnoll/notorious/proc/roll_gnoll_class()
	if(gnoll_class)
		return
	var/list/all_classes = SSrole_class_handler.sorted_class_categories[CTAG_GNOLL]
	if(!length(all_classes))
		return
	var/list/classes = list()
	for(var/datum/advclass/candidate as anything in all_classes)
		if((initial(candidate.maximum_possible_slots) == -1) == pack_gnoll)
			classes += candidate
	gnoll_class = pick(length(classes) ? classes : all_classes)
	gnoll_class_answers = list()
	for(var/datum/class_choice/choice as anything in gnoll_class.subclass_choices)
		var/list/options = choice.get_options(src)
		if(length(options))
			gnoll_class_answers[choice.name] = pick(options)

/mob/living/carbon/human/species/gnoll/notorious/death(gibbed, nocutscene = FALSE)
	. = ..()
	if(!gibbed && stat == DEAD && HAS_TRAIT(src, TRAIT_CONTRACT_SPAWNED))
		addtimer(CALLBACK(src, PROC_REF(melt_into_blood)), QUEST_GNOLL_MELT_DELAY, TIMER_UNIQUE)

/mob/living/carbon/human/species/gnoll/notorious/proc/melt_into_blood()
	if(QDELETED(src) || stat != DEAD)
		return
	buckled?.unbuckle_mob(src, force = TRUE)
	pulledby?.stop_pulling()
	visible_message(span_danger("[src] melts into a puddle of blood!"))
	playsound(src, 'sound/magic/slimesquish.ogg', 60, TRUE)
	var/matrix/melted = matrix(transform)
	melted.Scale(1.2, 0.1)
	animate(src, transform = melted, color = get_blood_color(), alpha = 0, time = QUEST_GNOLL_MELT_TIME, easing = SINE_EASING | EASE_IN)
	addtimer(CALLBACK(src, PROC_REF(leave_blood_puddle)), QUEST_GNOLL_MELT_TIME)

/mob/living/carbon/human/species/gnoll/notorious/proc/leave_blood_puddle()
	if(QDELETED(src))
		return
	var/turf/T = get_turf(src)
	if(T)
		var/obj/effect/decal/cleanable/blood/puddle/puddle = locate() in T
		if(!puddle)
			puddle = new(T, get_blood_color())
		puddle.blood_vol += BLOOD_VOLUME_NORMAL
		puddle.update_icon()
	qdel(src)

/mob/living/carbon/human/species/gnoll/notorious/Login()
	. = ..()
	if(!client || class_worn)
		return
	if(istype(ai_controller))
		QDEL_NULL(ai_controller)
	wear_gnoll_class()

/mob/living/carbon/human/species/gnoll/notorious/proc/wear_gnoll_class()
	class_worn = TRUE
	roll_gnoll_class()
	if(!gnoll_class)
		return
	for(var/obj/item/rogueweapon/werewolf_claw/claw in held_items)
		qdel(claw)
	QDEL_NULL(skin_armor)
	if(!istype(patron, /datum/patron/inhumen/graggar))
		set_patron(/datum/patron/inhumen/graggar)
	gnoll_class.equipme(src, given_answers = gnoll_class_answers, apply_prefs = FALSE)
	if(mind && !mind.has_antag_datum(/datum/antagonist/gnoll))
		mind.add_antag_datum(/datum/antagonist/gnoll/notorious)
	add_verb(src, /mob/living/carbon/human/proc/gnoll_inspect_skin)
	to_chat(src, span_notice("You are a [gnoll_class.name]. Your claws are sheathed until you use your claws ability."))

/datum/antagonist/gnoll/notorious
	show_in_roundend = FALSE
	show_in_antagpanel = FALSE

/obj/item/rogueweapon/werewolf_claw/gnoll/notorious
	force = 27
	wdefense = 6
	wlength = WLENGTH_SHORT
	special = /datum/special_intent/shin_swipe

/obj/item/rogueweapon/werewolf_claw/gnoll/notorious/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, TRAIT_GENERIC)

/obj/item/rogueweapon/werewolf_claw/gnoll/notorious/right
	icon_state = "claw_r"

/obj/item/rogueweapon/werewolf_claw/gnoll/notorious/left
	icon_state = "claw_l"

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/notorious
	icon_state = "templar"
	max_integrity = 475
	armor = ARMOR_GNOLL_STANDARD
