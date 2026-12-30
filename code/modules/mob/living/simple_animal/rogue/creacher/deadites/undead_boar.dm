/mob/living/simple_animal/hostile/retaliate/rogue/boar/undead
	anatomy_type = /datum/anatomy/quadruped/undead
	icon = 'icons/roguetown/mob/monster/deadites/boar_undead.dmi'
	name = "deadite bramblesnout"
	desc = "The terrifying bramblesnout, claimed by undeath. Its viciously curved tusks are splintered but lethal, backed by a ruined mass of muscle that no longer feels pain, fatigue, or mercy."
	icon_state = "boar"
	icon_living = "boar"
	icon_dead = "boar_dead"
	health = BOAR_HEALTH_UNDEAD
	maxHealth = BOAR_HEALTH_UNDEAD
	ai_controller = /datum/ai_controller/boar/undead
	move_base_delay = MOVEMENT_DELAY_SLOW
	charge_type = /datum/action/cooldown/spell/telegraphed_strike/mob_ability/boar_charge/undead

	head_butcher = /obj/item/natural/head/boar/undead
	botched_butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat_rotten = 2,
		/obj/item/alch/sinew = 2,
		/obj/item/natural/bone = 4,
		/obj/item/alch/viscera = 1,
		/obj/item/natural/hide = 1,
	)
	butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat_rotten = 4,
		/obj/item/reagent_containers/food/snacks/fat = 2,
		/obj/item/natural/bundle/bone/full = 1,
		/obj/item/alch/sinew = 3,
		/obj/item/alch/bone = 1,
		/obj/item/alch/viscera = 2,
		/obj/item/reagent_containers/food/snacks/rogue/meat_rotten = 2,
		/obj/item/natural/hide = 2,
	)
	perfect_butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat_rotten = 5,
		/obj/item/reagent_containers/food/snacks/fat = 3,
		/obj/item/natural/bundle/bone/full = 1,
		/obj/item/alch/sinew = 4,
		/obj/item/alch/bone = 1,
		/obj/item/alch/viscera = 2,
		/obj/item/reagent_containers/food/snacks/rogue/meat_rotten = 2,
		/obj/item/natural/hide = 3,
	)

/mob/living/simple_animal/hostile/retaliate/rogue/boar/undead/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/deadite, 15 MINUTES, "boar_downed", 0)

/mob/living/simple_animal/hostile/retaliate/rogue/terrorhog
	name = "Terrorhog"
	icon = 'icons/mob/unique_shapeshifts/boar_shape.dmi'
	icon_state = "boar"
	icon_living = "boar"
	icon_dead = "boar_dead"
	pixel_x = -16
	gender = NEUTER
	mob_size = MOB_SIZE_LARGE
	anatomy_type = /datum/anatomy/quadruped/undead/terrorhog
	mob_biotypes = MOB_UNDEAD|MOB_BEAST
	blood_toll_bucket = STATS_KILLED_DEADITES
	faction = list(FACTION_ZOMBIE)
	threat_point = THREAT_ELITE
	natural_wdef = SIMPLEMOB_NATURAL_WDEF_STRONG
	health = TERRORHOG_HEALTH
	maxHealth = TERRORHOG_HEALTH
	STASTR = 14
	STASPD = 18
	STACON = 20
	STAPER = 11
	STAWIL = 16
	STAINT = 8
	STALUC = 10
	canparry = TRUE
	d_intent = INTENT_PARRY
	setparrytime = 12
	base_intents = list(/datum/intent/simple/terrorhog_trample, /datum/intent/simple/body_slam)
	melee_damage_lower = 35
	melee_damage_upper = 45
	attack_sound = BLADEWOOSH_LARGE
	environment_smash = ENVIRONMENT_SMASH_STRUCTURES
	aggressive = 1
	deaggroprob = 0
	food = 0
	emote_hear = null
	emote_see = null
	footstep_type = FOOTSTEP_MOB_BAREFOOT
	deathmessage = "crashes down with a massive thud, its squealing finally falling silent."
	rot_type = null
	ai_controller = /datum/ai_controller/boar/undead
	move_base_delay = MOVEMENT_DELAY_SPD_17
	botched_butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat_rotten = 2,
		/obj/item/alch/sinew = 2,
		/obj/item/natural/bone = 4,
		/obj/item/alch/viscera = 1,
		/obj/item/natural/hide = 1,
	)
	butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat_rotten = 4,
		/obj/item/reagent_containers/food/snacks/fat = 2,
		/obj/item/natural/bundle/bone/full = 1,
		/obj/item/alch/sinew = 3,
		/obj/item/alch/bone = 1,
		/obj/item/alch/viscera = 2,
		/obj/item/reagent_containers/food/snacks/rogue/meat_rotten = 2,
		/obj/item/natural/hide = 2,
	)
	perfect_butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat_rotten = 5,
		/obj/item/reagent_containers/food/snacks/fat = 3,
		/obj/item/natural/bundle/bone/full = 1,
		/obj/item/alch/sinew = 4,
		/obj/item/alch/bone = 1,
		/obj/item/alch/viscera = 2,
		/obj/item/reagent_containers/food/snacks/rogue/meat_rotten = 2,
		/obj/item/natural/hide = 3,
	)
	head_butcher = /obj/item/natural/head/terrorhog
	var/static/list/hog_abilities = list(
		/datum/action/cooldown/spell/telegraphed_strike/mob_ability/boar_charge/undead,
		/datum/action/cooldown/spell/terrorhog_onslaught,
	)

/mob/living/simple_animal/hostile/retaliate/rogue/terrorhog/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_DNR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAINSTUN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LONGSTRIDER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_KNEESTINGER_IMMUNITY, TRAIT_GENERIC)
	AddComponent(/datum/component/ai_aggro_system)
	for(var/ability_type in hog_abilities)
		var/datum/action/cooldown/spell/ability = new ability_type(src)
		ability.Grant(src)

/mob/living/simple_animal/hostile/retaliate/rogue/terrorhog/apply_damage(damage = 0, damagetype = BRUTE, def_zone = null, blocked = FALSE, forced = FALSE)
	. = ..()
	if(damage > 5 && stat != DEAD)
		apply_status_effect(/datum/status_effect/buff/blood_frenzy)

/mob/living/simple_animal/hostile/retaliate/rogue/terrorhog/death(gibbed)
	desc = "No longer do the wails of this profane creature pierce the night."
	return ..()

/mob/living/simple_animal/hostile/retaliate/rogue/terrorhog/taunted(mob/user)
	emote("aggro")
	ai_controller?.force_aggro(user)

/mob/living/simple_animal/hostile/retaliate/rogue/terrorhog/get_sound(input)
	switch(input)
		if("aggro")
			return pick('modular/Creechers/sound/pighangry.ogg', 'sound/vo/mobs/boar/boar_charge.ogg')
		if("pain")
			return pick('modular/Creechers/sound/pighangry.ogg', 'sound/vo/mobs/vw/attack (1).ogg')
		if("death")
			return 'modular/Creechers/sound/piglin.ogg'
		if("idle")
			return pick('modular/Creechers/sound/pig1.ogg', 'modular/Creechers/sound/pig2.ogg')

/datum/intent/simple/terrorhog_trample
	name = "slash"
	clickcd = CLICK_CD_QUICK
	icon_state = "inchop"
	blade_class = BCLASS_CHOP
	attack_verb = list("tramples", "slashes", "eviscerates")
	animname = "chop"
	hitsound = 'sound/combat/rend_hit.ogg'
	penfactor = PEN_HEAVY
	item_d_type = "slash"
	candodge = TRUE
	canparry = TRUE
	miss_text = "swings its massive head wildly!"
	miss_sound = "bladewooshlarge"
	swingdelay = 0.7 SECONDS
	cleave = /datum/cleave_pattern/frontal_t

#define MOVESPEED_ID_BLOOD_FRENZY "Blood Frenzy"

/datum/status_effect/buff/blood_frenzy
	id = "blood_frenzy"
	duration = 3 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/buff/blood_frenzy

/atom/movable/screen/alert/status_effect/buff/blood_frenzy
	name = "Blood Frenzy"
	desc = "THE SMELL OF BLOOD DRIVES ME FORWARD."
	icon_state = "buff"

/datum/status_effect/buff/blood_frenzy/on_apply()
	. = ..()
	owner.add_movespeed_modifier(MOVESPEED_ID_BLOOD_FRENZY, update=TRUE, priority=15, multiplicative_slowdown=-1)

/datum/status_effect/buff/blood_frenzy/tick()
	var/obj/effect/temp_visual/heal/E = new /obj/effect/temp_visual/heal_rogue(get_turf(owner))
	E.color = "#8B0000"

/datum/status_effect/buff/blood_frenzy/on_remove()
	owner.remove_movespeed_modifier(MOVESPEED_ID_BLOOD_FRENZY)
	return ..()

#undef MOVESPEED_ID_BLOOD_FRENZY
