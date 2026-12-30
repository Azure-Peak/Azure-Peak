/mob/living/simple_animal/hostile/retaliate/rogue/white_stag
	name = "The White Stag"
	icon = 'icons/mob/unique_shapeshifts/white_stag_shape.dmi'
	icon_state = "stag"
	icon_living = "stag"
	icon_dead = "stag_dead"
	pixel_x = -32
	gender = NEUTER
	mob_size = MOB_SIZE_LARGE
	anatomy_type = /datum/anatomy/quadruped/white_stag
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	faction = list("White Stag")
	threat_point = THREAT_LEGENDARY
	health = WHITE_STAG_HEALTH
	maxHealth = WHITE_STAG_HEALTH
	STASTR = 16
	STASPD = 18
	STACON = 20
	STAPER = 18
	STAWIL = 15
	STAINT = 15
	STALUC = 14
	combat_skill = SKILL_LEVEL_LEGENDARY
	canparry = TRUE
	d_intent = INTENT_PARRY
	setparrytime = 12
	base_intents = list(/datum/intent/simple/stag_gore, /datum/intent/simple/body_slam)
	melee_damage_lower = 45
	melee_damage_upper = 55
	attack_sound = BLADEWOOSH_LARGE
	environment_smash = ENVIRONMENT_SMASH_STRUCTURES
	aggressive = 1
	deaggroprob = 0
	food = 0
	emote_hear = null
	emote_see = null
	deathmessage = "lets out a final, haunting bell as its spirit departs, leaving a heavy carcass behind."
	rot_type = null
	ai_controller = /datum/ai_controller/white_stag
	move_base_delay = MOVEMENT_DELAY_SPD_17
	botched_butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/saiga_w = 6,
		/obj/item/reagent_containers/food/snacks/rogue/meat/saiga_ribs_w = 3,
		/obj/item/reagent_containers/food/snacks/rogue/meat/saiga_loins_w = 1,
		/obj/item/reagent_containers/food/snacks/rogue/meat/saiga_prime_w = 1,
		/obj/item/reagent_containers/food/snacks/fat = 2,
		/obj/item/natural/hide = 4,
		/obj/item/natural/bundle/bone/full = 4,
		/obj/item/alch/sinew = 2,
		/obj/item/alch/viscera = 1
	)
	butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/saiga_w = 10,
		/obj/item/reagent_containers/food/snacks/rogue/meat/saiga_ribs_w = 5,
		/obj/item/reagent_containers/food/snacks/rogue/meat/saiga_loins_w = 3,
		/obj/item/reagent_containers/food/snacks/rogue/meat/saiga_prime_w = 3,
		/obj/item/reagent_containers/food/snacks/fat = 6,
		/obj/item/natural/hide = 10,
		/obj/item/natural/bundle/bone/full = 10,
		/obj/item/alch/sinew = 5,
		/obj/item/alch/viscera = 3
	)
	perfect_butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/saiga_w = 8,
		/obj/item/reagent_containers/food/snacks/rogue/meat/saiga_ribs_w = 8,
		/obj/item/reagent_containers/food/snacks/rogue/meat/saiga_loins_w = 5,
		/obj/item/reagent_containers/food/snacks/rogue/meat/saiga_prime_w = 5,
		/obj/item/reagent_containers/food/snacks/fat = 6,
		/obj/item/natural/hide = 10,
		/obj/item/natural/bundle/bone/full = 10,
		/obj/item/alch/sinew = 5,
		/obj/item/alch/viscera = 3
	)
	head_butcher = /obj/item/natural/head/white_stag
	var/static/list/stag_abilities = list(
		/datum/action/cooldown/spell/telegraphed_strike/mob_ability/boar_charge/white_stag,
		/datum/action/cooldown/spell/telegraphed_strike/mob_ability/minotaur_sweep/white_stag,
	)
	var/static/list/stag_titles = list(
		"The White Spectre",
		"Lord Of The Woods",
		"The Ivory Wraith",
		"The Pale Sovereign",
		"The White Scourge",
		"The Pale Vengeance",
		"The Bleak Tyrant",
		"The Alabaster Monarch",
		"The Winter Herald",
		"The Ivory Giant",
		"The Forest Patriarch",
		"The Mist-Walker",
		"The Ghost of the Peak",
		"Kingslayer",
		"Durin's Bane",
		"The One",
		"King's Fever",
		"Lord Of The Hunt",
		"The Wild Hunter",
		"The Bleached Terror",
		"Terror Of The Woods",
		"Night Stalker",
		"The Silent Witness",
		"The Hunter's Ruin",
		"The Ivory Reaper",
		"The Uncatchable",
		"Winter's Wrath",
		"The Great White Calamity",
		"The Beast Of Old",
		"Snow Wraith",
		"Heart Of Ice",
		"Bone Stalker"
	)

/mob/living/simple_animal/hostile/retaliate/rogue/white_stag/Initialize(mapload)
	. = ..()
	real_name = pick(stag_titles)
	name = real_name
	ADD_TRAIT(src, TRAIT_DNR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAINSTUN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LONGSTRIDER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_MANEATER_IMMUNE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_KNEESTINGER_IMMUNITY, TRAIT_GENERIC)
	if(!ai_controller)
		return
	AddComponent(/datum/component/ai_aggro_system)
	for(var/ability_type in stag_abilities)
		var/datum/action/cooldown/spell/ability = new ability_type(src)
		ability.Grant(src)

/mob/living/simple_animal/hostile/retaliate/rogue/white_stag/apply_damage(damage = 0, damagetype = BRUTE, def_zone = null, blocked = FALSE, forced = FALSE)
	. = ..()
	if(damage > 5 && stat != DEAD)
		apply_status_effect(/datum/status_effect/buff/white_rush)

/mob/living/simple_animal/hostile/retaliate/rogue/white_stag/death(gibbed)
	desc = "A creature of legend, now slain."
	return ..()

/mob/living/simple_animal/hostile/retaliate/rogue/white_stag/taunted(mob/user)
	emote("aggro")
	ai_controller?.force_aggro(user)

/mob/living/simple_animal/hostile/retaliate/rogue/white_stag/get_sound(input)
	switch(input)
		if("aggro")
			return 'sound/vo/mobs/saiga/attack (2).ogg'
		if("pain")
			return pick('sound/vo/mobs/saiga/pain (1).ogg', 'sound/vo/mobs/saiga/pain (2).ogg', 'sound/vo/mobs/saiga/pain (3).ogg')
		if("death")
			return pick('sound/vo/mobs/saiga/death (1).ogg', 'sound/vo/mobs/saiga/death (2).ogg')
		if("idle")
			return pick('sound/vo/mobs/saiga/idle (1).ogg', 'sound/vo/mobs/saiga/idle (2).ogg', 'sound/vo/mobs/saiga/idle (3).ogg', 'sound/vo/mobs/saiga/idle (4).ogg', 'sound/vo/mobs/saiga/idle (5).ogg', 'sound/vo/mobs/saiga/idle (6).ogg')

/mob/living/simple_animal/hostile/retaliate/rogue/white_stag/noai
	ai_controller = null

/mob/living/simple_animal/hostile/retaliate/rogue/white_stag/noai/Initialize(mapload)
	. = ..()
	addtimer(CALLBACK(src, PROC_REF(fade_away)), 1 SECONDS)

/mob/living/simple_animal/hostile/retaliate/rogue/white_stag/noai/proc/fade_away()
	visible_message(span_warning("The White Stag fades away, ever-watching..."))
	qdel(src)

/datum/intent/simple/stag_gore
	name = "gore"
	clickcd = CLICK_CD_QUICK
	icon_state = "stab"
	blade_class = BCLASS_STAB
	attack_verb = list("gores", "rams", "skewers")
	animname = "stab"
	hitsound = 'sound/combat/rend_hit.ogg'
	penfactor = PEN_BSTEEL
	item_d_type = "stab"
	candodge = TRUE
	canparry = TRUE
	miss_text = "thrusts its antlers wildly!"
	miss_sound = "bladewooshmed"

/obj/item/natural/head/white_stag
	name = "white stag head"
	desc = "The enormous head and rack of the ever elusive white stag, priceless."
	icon = 'icons/roguetown/items/bounty_heads_big.dmi'
	icon_state = "white_stag"
	layer = 3.1
	grid_height = 32
	grid_width = 32
	sellprice = 500
	pixel_x = -16

/obj/structure/fluff/walldeco/mounted_head
	name = "mounted white stag head"
	desc = "A grand trophy, looming from the wall with sightless, ivory eyes."
	icon = 'icons/roguetown/items/bounty_heads_big.dmi'
	icon_state = "white_stag"
	anchored = TRUE
	density = FALSE
	layer = ABOVE_MOB_LAYER
	pixel_x = -16
	var/stolen_item = /obj/item/natural/head/white_stag

/obj/structure/fluff/walldeco/mounted_head/attack_hand(mob/user)
	if(do_after(user, 50, target = src)) // Heavier than a painting
		to_chat(user, span_notice("You carefully pry [src] off the wall."))
		var/obj/item/I = new stolen_item(user.loc)
		user.put_in_hands(I)
		qdel(src)
		return
	..()

/obj/item/natural/head/white_stag/attack_turf(turf/T, mob/living/user)
	if(!isclosedturf(T))
		return ..()

	var/dir_to_wall = get_dir(user, T)
	if(!(dir_to_wall in GLOB.cardinals))
		return ..()

	to_chat(user, span_notice("You begin mounting [src] to the wall..."))
	if(do_after(user, 30, target = T))
		var/obj/structure/fluff/walldeco/mounted_head/S = new(user.loc)

		switch(dir_to_wall)
			if(NORTH)
				S.pixel_y = 32
				S.pixel_x = -16
			if(SOUTH)
				S.pixel_y = -32
				S.pixel_x = -16
			if(WEST)
				S.pixel_x = -48
			if(EAST)
				S.pixel_x = 16

		to_chat(user, span_notice("You mount [src] firmly."))
		qdel(src)
		return
	..()

#define MOVESPEED_ID_WHITE_RUSH "White Rush"

/datum/status_effect/buff/white_rush
	id = "white_rush"
	duration = 6 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/buff/white_rush
	var/healing_per_tick = 1

/atom/movable/screen/alert/status_effect/buff/white_rush
	name = "Forest Rush"
	desc = "I WILL NOT BE HUNTED."
	icon_state = "stag_heal"

/datum/status_effect/buff/white_rush/on_apply()
	. = ..()
	owner.add_movespeed_modifier(MOVESPEED_ID_WHITE_RUSH, update=TRUE, priority=15, multiplicative_slowdown=-2)

/datum/status_effect/buff/white_rush/tick()
	owner.adjustBruteLoss(-healing_per_tick)
	owner.heal_wounds(healing_per_tick)
	var/obj/effect/temp_visual/heal/E = new /obj/effect/temp_visual/heal_rogue(get_turf(owner))
	E.color = "#FF0000"

/datum/status_effect/buff/white_rush/on_remove()
	owner.remove_movespeed_modifier(MOVESPEED_ID_WHITE_RUSH)
	return ..()

#undef MOVESPEED_ID_WHITE_RUSH
