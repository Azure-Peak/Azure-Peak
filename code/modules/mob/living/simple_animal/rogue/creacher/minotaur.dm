/mob/living/simple_animal/hostile/retaliate/rogue/minotaur
	attack_aim = MOB_AIM_HIGH
	anatomy_type = /datum/anatomy/biped/tough
	icon = 'icons/mob/newminotaur.dmi'
	name = "Minotaur"
	mob_size = MOB_SIZE_LARGE
	desc = "An unusually giant relative of the more familiar manners of Wild-Kin. This one looks aggressive."
	icon_state = "MinotaurMale"
	icon_living = "MinotaurMale"
	icon_dead = "MinotaurMale_dead"
	pixel_x = -16
	gender = MALE
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	blood_toll_bucket = STATS_KILLED_TROLLMINOTAUR
	emote_hear = null
	emote_see = null
	speak_chance = 1
	see_in_dark = 10

	STACON = 19
	STASTR = 16
	STASPD = 5
	base_intents = list(/datum/intent/simple/minotaur_unarmed)
	botched_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 1,
						/obj/item/natural/hide = 1, /obj/item/natural/bundle/bone/full = 2)
	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 2,
						/obj/item/natural/hide = 2, /obj/item/natural/bundle/bone/full = 2)
	perfect_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 4,
						/obj/item/natural/hide = 4, /obj/item/natural/bundle/bone/full = 2)
	head_butcher = /obj/item/natural/head/minotaur
	faction = list(FACTION_CAVES)
	threat_point = THREAT_ELITE
	ambush_faction = "wildlife"
	var/sweep_ability = /datum/action/cooldown/spell/telegraphed_strike/mob_ability/minotaur_sweep/slam

	health = MINOTAUR_HEALTH
	maxHealth = MINOTAUR_HEALTH
	melee_damage_lower = 55
	melee_damage_upper = 80
	limb_destroyer = 0 // seems strong
	environment_smash = ENVIRONMENT_SMASH_STRUCTURES
	obj_damage = 1
	food_type = list(/obj/item/reagent_containers/food/snacks/rogue/meat,
	//obj/item/bodypart,
	//obj/item/organ
	)
	footstep_type = FOOTSTEP_MOB_HEAVY

	deaggroprob = 0
	food = 0
	attack_sound = list('sound/combat/wooshes/blunt/wooshhuge (1).ogg','sound/combat/wooshes/blunt/wooshhuge (2).ogg','sound/combat/wooshes/blunt/wooshhuge (3).ogg')
	dodgetime = 0
	aggressive = 1

//new ai, old ai off
	ai_controller = /datum/ai_controller/minotaur
	move_base_delay = MOVEMENT_DELAY_SPD_17

/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/ai_aggro_system)
	update_icon()
	ADD_TRAIT(src, TRAIT_NOPAINSTUN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BASHDOORS, TRAIT_GENERIC)
	ai_controller.set_blackboard_key(BB_BASIC_FOODS, food_type)

	var/datum/action/cooldown/spell/telegraphed_strike/mob_ability/minotaur_charge/charge = new(src)
	charge.Grant(src)
	if(sweep_ability)
		var/datum/action/cooldown/spell/telegraphed_strike/mob_ability/minotaur_sweep/sweep = new sweep_ability(src)
		sweep.Grant(src)

/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/female
	icon_state = "MinotaurFem"
	icon_living = "MinotaurFem"
	icon_dead = "MinotaurFem_dead"

/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/axe
	icon_state = "MinotaurMale_Axe"
	icon_living = "MinotaurMale_Axe"
	icon_dead = "MinotaurMale_dead"
	base_intents = list(/datum/intent/simple/minotaur_axe)
	sweep_ability = /datum/action/cooldown/spell/telegraphed_strike/mob_ability/minotaur_sweep/axe
	melee_damage_lower = 65
	melee_damage_upper = 85
	limb_destroyer = TRUE

/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/axe/female
	icon_state = "MinotaurFem_Axe"
	icon_living = "MinotaurFem_Axe"
	icon_dead = "MinotaurFem_dead"

/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/death(gibbed)
	..()
	update_icon()

/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/taunted(mob/user)
	emote("aggro")
	ai_controller?.force_aggro(user)
	return

/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/Life()
	..()
	if(pulledby)
		ai_controller?.force_aggro(pulledby)

/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/get_sound(input)
	switch(input)
		if("aggro")
			return pick('sound/vo/mobs/minotaur/minoroar.ogg','sound/vo/mobs/minotaur/minoroar2.ogg','sound/vo/mobs/minotaur/minoroar3.ogg','sound/vo/mobs/minotaur/minoroar4.ogg')
		if("pain")
			return pick('sound/vo/mobs/minotaur/minopain.ogg', 'sound/vo/mobs/minotaur/minopain2.ogg')
		if("death")
			return pick('sound/vo/mobs/minotaur/minodie.ogg', 'sound/vo/mobs/minotaur/minodie2.ogg')
		if("idle")
			return pick('sound/vo/mobs/minotaur/minoidle.ogg', 'sound/vo/mobs/minotaur/minoidle2.ogg')

/datum/intent/simple/minotaur_unarmed
	name = "minotaur unarmed"
	icon_state = "instrike"
	attack_verb = list("punches", "strikes", "kicks", "steps on", "crushes", "bites")
	animname = "cut"
	blade_class = BCLASS_CUT
	hitsound = "smallslash"
	chargetime = 0
	penfactor = PEN_NONE
	swingdelay = 3
	candodge = TRUE
	canparry = TRUE
	item_d_type = "stab"
	clickcd = MINOTAUR_ATTACK_SPEED

/datum/intent/simple/minotaur_axe
	name = "minotaur axe"
	icon_state = "instrike"
	attack_verb = list("hacks at", "slashes", "chops", "cleaves", "carves into", "buries its axe into")
	animname = "chop"
	blade_class = BCLASS_CUT
	hitsound = "genchop"
	chargetime = 10
	penfactor = PEN_NONE
	swingdelay = 3
	candodge = TRUE
	canparry = TRUE
	reach = 2
	item_d_type = "stab"
	clickcd = MINOTAUR_AXE_ATTACK_SPEED

// Dungeon-taur - Less health then normal.
/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/wounded
	name = "Wounded Minotaur"
	icon_state = "wminotaur"
	icon_living = "wminotaur"
	threat_point = THREAT_DANGEROUS_PLUS
	health = MINOTAUR_WOUNDED_HEALTH
	maxHealth = MINOTAUR_WOUNDED_HEALTH

/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/axe/wounded
	name = "Wounded Minotaur"
	icon_state = "wminotaur_axe"
	icon_living = "wminotaur_axe"
	threat_point = THREAT_DANGEROUS_PLUS
	health = MINOTAUR_WOUNDED_HEALTH
	maxHealth = MINOTAUR_WOUNDED_HEALTH

//Same as usual wounded, unique for orc dungeon. Prisoner-minotaur, doesn't attack orcs for dungeon related stuff.
/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/wounded/chained
	name = "Chained Minotaur"
	icon_state = "chainedminotaur"
	icon_living = "chainedminotaur"
	icon_dead = "chainedminotaur_dead"
	faction = list(FACTION_ORCS, FACTION_CAVES)

/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/axe/boss
	name = "Enraged Minotaur"
	icon_state = "wowminotaur_axe"
	icon_living = "wowminotaur_axe"
	threat_point = THREAT_LEGENDARY
	health = MINOTAUR_BOSS_HEALTH
	maxHealth = MINOTAUR_BOSS_HEALTH
	var/enraged = FALSE

/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/axe/boss/Initialize(mapload)
	. = ..()
	resize = MINOTAUR_BOSS_SCALE
	update_transform()
	var/datum/action/cooldown/spell/telegraphed_strike/mob_ability/minotaur_sweep/slam/slam = new(src)
	slam.Grant(src)
	RegisterSignal(src, COMSIG_LIVING_HEALTH_UPDATE, PROC_REF(check_rage))

/mob/living/simple_animal/hostile/retaliate/rogue/minotaur/axe/boss/proc/check_rage(datum/source)
	SIGNAL_HANDLER
	if(enraged || stat == DEAD || health > maxHealth * MINOTAUR_BOSS_RAGE_HEALTH)
		return
	enraged = TRUE
	add_atom_colour("#ff9090", TEMPORARY_COLOUR_PRIORITY)
	for(var/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ability in actions)
		ability.cooldown_time *= MINOTAUR_BOSS_RAGE_COOLDOWN_MULT
	INVOKE_ASYNC(src, PROC_REF(emote), "aggro")
