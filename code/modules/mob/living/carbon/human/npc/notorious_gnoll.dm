/mob/living/carbon/human/species/gnoll/notorious
	ai_controller = /datum/ai_controller/human_npc/melee/abilities
	faction = list(FACTION_ORCS)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_ELITE_PLUS
	var/gnoll_class_type = /datum/advclass/gnoll/generic
	var/gnoll_class_category = CTAG_GNOLL
	var/datum/advclass/gnoll_class
	var/list/gnoll_class_answers
	var/class_worn = FALSE

/mob/living/carbon/human/species/gnoll/notorious/champion
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_GNOLL_CHAMPION
	gnoll_class_type = /datum/advclass/gnoll/champion

/mob/living/carbon/human/species/gnoll/notorious/shaman
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	threat_point = THREAT_APEX
	boss_class = BOSS_CLASS_SHAMAN
	d_intent = INTENT_DODGE
	gnoll_class_type = /datum/advclass/gnoll/shaman

/mob/living/carbon/human/species/gnoll/notorious/impure
	threat_point = THREAT_TOUGH
	gnoll_class_type = /datum/advclass/gnoll_impure
	gnoll_class_category = CTAG_GNOLL_IMPURE

/mob/living/carbon/human/species/gnoll/notorious/Initialize(mapload)
	. = ..()
	gender = pick(MALE, FEMALE)
	real_name = gnoll_pack_name()
	name = real_name
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)

/mob/living/carbon/human/species/gnoll/notorious/after_creation()
	..()
	set_patron(/datum/patron/inhumen/graggar)
	AddComponent(/datum/component/ai_aggro_system)
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	wear_gnoll_class()
	fill_energy()

/mob/living/carbon/human/species/gnoll/notorious/proc/roll_gnoll_class()
	if(gnoll_class)
		return
	for(var/datum/advclass/candidate as anything in SSrole_class_handler.sorted_class_categories[gnoll_class_category])
		if(candidate.type == gnoll_class_type)
			gnoll_class = candidate
			break
	if(!gnoll_class)
		return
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
	if(!client)
		return
	if(istype(ai_controller))
		QDEL_NULL(ai_controller)
	take_gnoll_class()

/mob/living/carbon/human/species/gnoll/notorious/proc/wear_gnoll_class()
	if(class_worn)
		return
	roll_gnoll_class()
	if(!gnoll_class)
		return
	class_worn = TRUE
	gnoll_class.equipme(src, given_answers = gnoll_class_answers, apply_prefs = FALSE)
	var/datum/action/cooldown/spell/gnoll/claws/claws = locate() in actions
	if(claws)
		put_in_l_hand(new claws.left_claw_type(src))
		put_in_r_hand(new claws.right_claw_type(src))
	regenerate_icons()
	take_gnoll_class()

/mob/living/carbon/human/species/gnoll/notorious/proc/take_gnoll_class()
	if(!class_worn || !mind || mind.has_antag_datum(/datum/antagonist/gnoll))
		return
	for(var/spell_type in gnoll_class.subclass_spells)
		var/datum/granted = locate(spell_type) in actions
		mind.AddSpell(granted || new spell_type)
	mind.add_antag_datum(/datum/antagonist/gnoll/notorious)
	add_verb(src, /mob/living/carbon/human/proc/gnoll_inspect_skin)
	to_chat(src, span_notice("You are a [gnoll_class.name]."))

/datum/antagonist/gnoll/notorious
	show_in_roundend = FALSE
	show_in_antagpanel = FALSE
