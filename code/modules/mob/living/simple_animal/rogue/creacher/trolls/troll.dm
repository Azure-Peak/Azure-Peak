/mob/living/simple_animal/hostile/retaliate/rogue/troll
	attack_aim = MOB_AIM_HIGH
	anatomy_type = /datum/anatomy/biped/tough
	icon = 'icons/roguetown/mob/monster/trolls/trolls.dmi'
	name = "troll"
	mob_size = MOB_SIZE_LARGE
	desc = "Elven legends say these monsters were servants of Dendor tasked to guard his realm; nowadays they are sometimes found in the company of orcs. It's said that fire curbs their almost magical regeneration."
	icon_state = "troll"
	icon_living = "troll"
	icon_dead = "troll_dead"
	pixel_x = -16

	faction = list(FACTION_TROLLS)
	threat_point = THREAT_DANGEROUS
	ambush_faction = "trolls"
	blood_toll_bucket = STATS_KILLED_TROLLMINOTAUR
	footstep_type = FOOTSTEP_MOB_HEAVY
	emote_hear = null
	emote_see = null
	verb_say = "groans"
	verb_ask = "grunts"
	verb_exclaim = "roars"
	verb_yell = "roars"

	see_in_dark = 10
	botched_butcher_results = list (
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak/troll = 2,
		/obj/item/natural/bundle/bone/full = 1,
		/obj/item/alch/horn = 1,
		/obj/item/natural/hide = 2)
	butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak/troll = 3,
		/obj/item/natural/hide = 3,
		/obj/item/natural/bundle/bone/full = 1,
		/obj/item/alch/sinew = 5,
		/obj/item/alch/horn = 2,
		/obj/item/alch/viscera = 3,
		)
	perfect_butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak/troll = 5,
		/obj/item/natural/hide = 5,
		/obj/item/natural/bundle/bone/full = 1,
		/obj/item/alch/sinew = 7,
		/obj/item/alch/horn = 2,
		/obj/item/alch/viscera = 3,
		)
	head_butcher = /obj/item/natural/head/troll
	health = TROLL_HEALTH
	maxHealth = TROLL_HEALTH
	food_type = list(
					/obj/item/reagent_containers/food/snacks/rogue/meat,
					/obj/item/bodypart,
					/obj/item/organ)

	base_intents = list(/datum/intent/simple/troll_strike, /datum/intent/simple/troll_sweep, /datum/intent/simple/troll_smash)
	attack_sound = list('sound/combat/wooshes/blunt/wooshhuge (1).ogg','sound/combat/wooshes/blunt/wooshhuge (2).ogg','sound/combat/wooshes/blunt/wooshhuge (3).ogg')
	melee_damage_lower = 40
	melee_damage_upper = 60
	environment_smash = ENVIRONMENT_SMASH_STRUCTURES

	STACON = 16
	STASTR = 16
	STASPD = 5
	STAWIL = 17

	deaggroprob = 0
	food = 0
	dodgetime = 20
	aggressive = TRUE
	remains_type = /obj/effect/decal/remains/troll

	ai_controller = /datum/ai_controller/troll
	move_base_delay = MOVEMENT_DELAY_SPD_17

	var/critvuln = FALSE
	var/regenerates = TRUE
	var/regen_rate = 0.01
	var/regen_fire_lockout = 10 SECONDS
	var/regen_blocked_until = 0
	var/regen_stalled = FALSE

/mob/living/simple_animal/hostile/retaliate/rogue/troll/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/ai_aggro_system)
	if(critvuln)
		ADD_TRAIT(src, TRAIT_CRITICAL_WEAKNESS, TRAIT_GENERIC)
	ai_controller.set_blackboard_key(BB_BASIC_FOODS, food_type)

/mob/living/simple_animal/hostile/retaliate/rogue/troll/death(gibbed)
	..()
	update_icon()
	if(!QDELETED(src) && !no_reanimate)
		src.AddComponent(/datum/component/deadite_animal_reanimation)

/mob/living/simple_animal/hostile/retaliate/rogue/troll/get_sound(input)
	switch(input)
		if("aggro")
			return pick('sound/vo/mobs/troll/aggro1.ogg','sound/vo/mobs/troll/aggro2.ogg')
		if("pain")
			return pick('sound/vo/mobs/troll/pain1.ogg','sound/vo/mobs/troll/pain2.ogg')
		if("death")
			return pick('sound/vo/mobs/troll/death.ogg')
		if("idle")
			return pick('sound/vo/mobs/troll/idle1.ogg','sound/vo/mobs/troll/idle2.ogg')
		if("cidle")
			return pick('sound/vo/mobs/troll/cidle1.ogg','sound/vo/mobs/troll/aggro2.ogg')

/mob/living/simple_animal/hostile/retaliate/rogue/troll/taunted(mob/user)
	emote("aggro")
	ai_controller?.force_aggro(user)
	return

/mob/living/simple_animal/hostile/retaliate/rogue/troll/Life(seconds, times_fired)
	..()
	if(pulledby)
		ai_controller?.force_aggro(pulledby)
	if(regenerates && stat != DEAD)
		handle_regeneration(seconds)

/mob/living/simple_animal/hostile/retaliate/rogue/troll/proc/handle_regeneration(seconds)
	if(on_fire)
		adjustFireLoss(rand(20, 35))
		if(stat == DEAD)
			return
	if(world.time < regen_blocked_until)
		return
	if(regen_stalled)
		regen_stalled = FALSE
		if(bruteloss > 0)
			visible_message(span_warning("\The [src]'s wounds begin to close."))
	if(bruteloss > 0)
		adjustHealth(-maxHealth * regen_rate * seconds)

/mob/living/simple_animal/hostile/retaliate/rogue/troll/adjustFireLoss(amount, updating_health = TRUE, forced = FALSE)
	. = ..()
	if(amount > 0 && regenerates && stat != DEAD)
		stall_regeneration()

/mob/living/simple_animal/hostile/retaliate/rogue/troll/proc/stall_regeneration()
	regen_blocked_until = world.time + regen_fire_lockout
	if(regen_stalled)
		return
	regen_stalled = TRUE
	visible_message(span_warning("\The [src]'s wounds stop closing."))

/mob/living/simple_animal/hostile/retaliate/rogue/troll/choose_attack_intent(atom/target)
	if(swinging || !length(possible_a_intents))
		return a_intent
	var/datum/intent/red = ready_red_swing()
	if(red)
		return red
	for(var/datum/intent/option in possible_a_intents)
		if(!istype(option.cleave, /datum/cleave_pattern/frontal_arc))
			continue
		if(get_dist(src, target) <= option.reach && swipe_catches_more(option, target))
			return option
	var/datum/intent/basic = possible_a_intents[1]
	if(!ishuman(target))
		return basic
	var/datum/intent/chop = locate(/datum/intent/simple/troll_axe/chop) in possible_a_intents
	if(chop && !intent_gets_through(basic, target) && intent_gets_through(chop, target))
		return chop
	return basic

/mob/living/simple_animal/hostile/retaliate/rogue/troll/proc/swipe_catches_more(datum/intent/swipe, atom/target)
	var/turf/origin = get_turf(target)
	if(!swipe.cleave || !origin)
		return FALSE
	for(var/turf/T in swipe.cleave.get_cleave_turfs(src, origin))
		for(var/mob/living/L in T)
			if(L == target || L == src || L.stat == DEAD || faction_check_mob(L))
				continue
			return TRUE
	return FALSE

/mob/living/simple_animal/hostile/retaliate/rogue/troll/proc/intent_gets_through(datum/intent/attack, mob/living/carbon/human/victim)
	var/d_type = attack.item_d_type
	var/obj/item/clothing/worn = victim.get_best_worn_armor(BODY_ZONE_CHEST, d_type)
	if(!worn)
		return TRUE
	if(d_type in ARMOR_DR_TYPES)
		return FALSE
	return attack.penfactor > worn.armor.getRating(d_type)

// these procs apply to all trolls. that being said; if you want your regular trolls to hide, USE BOG TROLLS!!
// normal trolls DO NOT have the overrides to make these function right.
/mob/living/simple_animal/hostile/retaliate/rogue/troll/proc/hide()
	flick("troll_hiding", src)
	icon_state = "troll_hide"

/mob/living/simple_animal/hostile/retaliate/rogue/troll/proc/ambush()
	// find out a better way to do hide & ambush procs on trolls if youre adding another thats going to use these
	if(src.icon_state == "troll_hide")
		flick("troll_ambush", src)
		icon_state = initial(icon_state)

/obj/effect/decal/remains/troll
	name = "remains"
	gender = PLURAL
	icon_state = "Trolld"

/datum/intent/simple/troll_strike
	name = "strike"
	icon_state = "instrike"
	attack_verb = list("strikes", "pummels", "clubs")
	animname = "strike"
	blade_class = BCLASS_BLUNT
	item_d_type = "blunt"
	hitsound = list('sound/combat/hits/blunt/genblunt (1).ogg','sound/combat/hits/blunt/genblunt (2).ogg','sound/combat/hits/blunt/genblunt (3).ogg')
	penfactor = PEN_NONE
	wbalance = WBALANCE_HEAVY
	intent_intdamage_factor = BLUNT_DEFAULT_INT_DAMAGEFACTOR
	clickcd = TROLL_ATTACK_SPEED
	miss_sound = "bluntwooshlarge"

/datum/intent/simple/troll_sweep
	name = "sweeping strike"
	icon_state = "insweep"
	attack_verb = list("sweeps through", "smashes across")
	animname = "strike"
	blade_class = BCLASS_BLUNT
	item_d_type = "blunt"
	hitsound = list('sound/combat/hits/blunt/genblunt (1).ogg','sound/combat/hits/blunt/genblunt (2).ogg','sound/combat/hits/blunt/genblunt (3).ogg')
	penfactor = PEN_NONE
	damfactor = 1.1
	wbalance = WBALANCE_HEAVY
	intent_intdamage_factor = BLUNT_DEFAULT_INT_DAMAGEFACTOR
	clickcd = CLICK_CD_GLACIAL
	cleave = /datum/cleave_pattern/frontal_arc
	miss_sound = "bluntwooshhuge"

/datum/intent/simple/troll_smash
	name = "smash"
	icon_state = "insmash"
	attack_verb = list("smashes", "slams", "pounds")
	animname = "strike"
	blade_class = BCLASS_SMASH
	item_d_type = "blunt"
	hitsound = list('sound/combat/hits/smashlimb (1).ogg','sound/combat/hits/smashlimb (2).ogg','sound/combat/hits/smashlimb (3).ogg')
	chargetime = 0
	penfactor = PEN_NONE
	wbalance = WBALANCE_HEAVY
	intent_intdamage_factor = BLUNT_DEFAULT_INT_DAMAGEFACTOR
	damfactor = 1.25
	swingdelay = 1 SECONDS
	swingdelay_type = SWINGDELAY_CANCEL
	candodge = FALSE
	canparry = FALSE
	clickcd = 1.3 SECONDS
	ai_reuse_cooldown = 10 SECONDS
	cleave = /datum/cleave_pattern/horizontal_sweep
	miss_text = "smashes the ground"
	miss_sound = "bluntwooshlarge"
