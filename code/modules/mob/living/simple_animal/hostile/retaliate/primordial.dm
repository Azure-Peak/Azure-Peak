						//PRIMORDIALS//
					//////////////////////
						//////////////

//The idea for Primordials is that they are conjurable companions for arcyne types. They should cost essentia to conjure, and will follow the command minion order spell.
//Three differant types, air water and fire. Potential for unique effects/attacks for all three. Perhaps delineate between speed health and damage.

/mob/living/simple_animal/hostile/retaliate/rogue/primordial/Initialize(mapload, mob/user)
	if(user)
		summoner_ref = WEAKREF(user)
		if(user.mind && user.mind.current)
			summoner = user.mind.current.real_name
		else
			summoner = user.name
	// adds the name of the summoner to the faction, to avoid the hooded "Unknown" bug with Skeleton IDs
	if(user && user.mind && user.mind.current)
		faction = list("[user.mind.current.real_name]_faction")
	apply_fellowship_faction(user, src)
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_TOXIMMUNE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOFIRE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NIGHT_VISION, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BASHDOORS, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOSTINK, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_CRITICAL_RESISTANCE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_STRONGBITE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOFALLDAMAGE1, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	src.adjust_skillrank(/datum/skill/combat/unarmed, 3, TRUE)
	if(bolt_ability)
		ranged = FALSE
	. = ..()
	AddComponent(/datum/component/ai_aggro_system)
	if(bolt_ability)
		var/datum/action/cooldown/spell/bolt = new bolt_ability(src)
		bolt.Grant(src)
	if(special_ability)
		var/datum/action/cooldown/spell/special = new special_ability(src)
		special.Grant(src)

/datum/intent/simple/claw/primordial
	name = "claw"
	icon_state = "instrike"
	attack_verb = list("claws", "pecks")
	animname = "cut"
	blade_class = BCLASS_CUT
	hitsound = "smallslash"
	chargetime = 0
	penfactor = PEN_NONE
	candodge = TRUE
	canparry = TRUE
	miss_text = "claws at nothing"
	item_d_type = "slash"
	clickcd = 12

/mob/living/simple_animal/hostile/retaliate/rogue/primordial
	mob_size = MOB_SIZE_LARGE
	anatomy_type = /datum/anatomy/construct/primordial
	icon = 'icons/roguetown/mob/monster/primordial.dmi'
	faction = list(FACTION_PRIMORDIAL)
	var/next_heal_time = 0
	var/datum/weakref/summoner_ref
	var/special_ability
	var/bolt_ability

/mob/living/simple_animal/hostile/retaliate/rogue/primordial/Login()
	. = ..()
	var/datum/action/cooldown/spell/bolt = locate(bolt_ability) in actions
	if(bolt)
		to_chat(src, span_notice("You can cast [bolt.name]. Select its button, then hold middle-click to charge and release on a target to fire."))
	var/datum/action/cooldown/spell/breath = locate(special_ability) in actions
	if(breath)
		to_chat(src, span_notice("You can also use [breath.name] from its button. It strikes in the direction you are facing."))

/mob/living/simple_animal/hostile/retaliate/rogue/primordial/death()
	..()
	spill_embedded_objects()
	qdel(src)

/obj/effect/temp_visual/telegraph/primordial
	duration = 1 SECONDS
	fade_in = TRUE

/obj/effect/temp_visual/telegraph/primordial/fire
	light_color = GLOW_COLOR_FIRE

/obj/effect/temp_visual/telegraph/primordial/water
	light_color = GLOW_COLOR_ICE

/obj/effect/temp_visual/telegraph/primordial/air
	light_color = "#c0e8ff"

/mob/living/simple_animal/hostile/retaliate/rogue/primordial/fire
	name = "flame primordial"
	desc = "Billowing heat strikes your face and threatens to singe your eyebrows! \
	It may be wise not to touch it."
	icon_state = "primordial_fire"
	icon_living = "primordial_fire"
	icon_dead = ""
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	emote_hear = null
	emote_see = null
	see_in_dark = 10

	base_intents = list(/datum/intent/simple/claw/primordial)
	health = 550
	maxHealth = 550
	melee_damage_lower = 30
	melee_damage_upper = 40
	environment_smash = ENVIRONMENT_SMASH_NONE
	STACON = 10
	STASTR = 10
	STASPD = 13
	footstep_type = FOOTSTEP_MOB_BAREFOOT
	food = 0
	ai_controller = /datum/ai_controller/primordial
	move_base_delay = MOVEMENT_DELAY_SPD_17
	special_ability = /datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/primordial/flame
	bolt_ability = /datum/action/cooldown/spell/projectile/spitfire/primordial

/mob/living/simple_animal/hostile/retaliate/rogue/primordial/fire/lava_immune//regular primordial but immune to lava
	name = "Deep flame primordial"
	desc = "This flame primordial has been tempered by the scorch of molten lava."
	weather_immunities = list("lava")

/mob/living/simple_animal/hostile/retaliate/rogue/primordial/water
	name = "water primordial"
	desc = "A torrential flood, magically animated and bound to service. It seems \
	to draw moisture from the ground it traverses."
	icon_state = "primordial_water"
	icon_living = "primordial_water"
	icon_dead = ""
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	emote_hear = null
	emote_see = null
	speak_chance = 1
	see_in_dark = 10

	attack_sound = list('sound/misc/undertow.ogg')

	base_intents = list(/datum/intent/simple/claw/primordial)

	health = 800
	maxHealth = 800
	melee_damage_lower = 25
	melee_damage_upper = 35
	environment_smash = ENVIRONMENT_SMASH_NONE

	STACON = 10
	STASTR = 10
	STASPD = 8
	footstep_type = FOOTSTEP_MOB_BAREFOOT
	food = 0

	ai_controller = /datum/ai_controller/primordial
	move_base_delay = MOVEMENT_DELAY_SPD_10
	special_ability = /datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/primordial/deluge
	bolt_ability = /datum/action/cooldown/spell/projectile/primordial/frost_bolt

/obj/effect/deluge
	name = "floodwaters"
	desc = "A surging flood churns across the ground."
	icon = 'icons/turf/roguefloor.dmi'
	icon_state = ""
	anchored = TRUE
	density = FALSE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	var/list/turf_data = list()
	var/duration = 15 SECONDS
	var/flood_turf = /turf/open/water

/obj/effect/deluge/Initialize(mapload, list/flood_turfs, flood_duration)
	. = ..()
	if(flood_duration)
		duration = flood_duration
	for(var/turf/open/T in flood_turfs)
		if(istype(T, /turf/open/water) || T.density)
			continue
		turf_data[T] = T.type
		T.ChangeTurf(flood_turf, flags = CHANGETURF_IGNORE_AIR)
	if(!length(turf_data))
		return INITIALIZE_HINT_QDEL
	QDEL_IN(src, duration)

/obj/effect/deluge/Destroy()
	for(var/turf/T as anything in turf_data)
		if(!istype(T, flood_turf))
			continue
		T.ChangeTurf(turf_data[T], flags = CHANGETURF_IGNORE_AIR)
	turf_data.Cut()
	return ..()

/mob/living/simple_animal/hostile/retaliate/rogue/primordial/air
	name = "air primordial"
	desc = "Storm-winds whip at the air wherever this creature travels! \
	It is scarcely even easy to keep one's footing while close."
	icon_state = "primordial_air"
	icon_living = "primordial_air"
	icon_dead = ""
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	emote_hear = null
	emote_see = null
	speak_chance = 1
	see_in_dark = 10

	attack_sound = list('sound/combat/wooshes/bladed/wooshmed (1).ogg','sound/combat/wooshes/bladed/wooshmed (2).ogg','sound/combat/wooshes/bladed/wooshmed (3).ogg')

	base_intents = list(/datum/intent/simple/claw/primordial)

	health = 400
	maxHealth = 400
	melee_damage_lower = 35
	melee_damage_upper = 45
	environment_smash = ENVIRONMENT_SMASH_NONE
	ranged = 1
	ranged_cooldown_time = 4 SECONDS
	projectiletype = /obj/projectile/magic/arcyne_bolt/primordial
	projectilesound = 'sound/magic/vlightning.ogg'

	STACON = 10
	STASTR = 10
	STASPD = 13
	footstep_type = FOOTSTEP_MOB_BAREFOOT
	food = 0

	ai_controller = /datum/ai_controller/primordial
	move_base_delay = MOVEMENT_DELAY_SPD_23
	special_ability = /datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/primordial/gale
	bolt_ability = /datum/action/cooldown/spell/projectile/primordial/arcyne_bolt

/obj/effect/temp_visual/dir_setting/gust
	icon = 'icons/effects/effects.dmi'
	icon_state = "kick"
	layer = ABOVE_MOB_LAYER
	anchored = TRUE
	duration = 8

/datum/status_effect/buff/windswept
	id = "windswept"
	alert_type = /atom/movable/screen/alert/status_effect/buff/windswept
	duration = 4 SECONDS
	status_type = STATUS_EFFECT_REFRESH

/atom/movable/screen/alert/status_effect/buff/windswept
	name = "Windswept"
	desc = "Battering winds throw off my footing - I can't keep pace."
	icon_state = "debuff"

/datum/status_effect/buff/windswept/on_apply()
	. = ..()
	owner.add_movespeed_modifier(MOVESPEED_ID_WINDSWEPT, update = TRUE, priority = 100, multiplicative_slowdown = 1.5, movetypes = GROUND)

/datum/status_effect/buff/windswept/on_remove()
	owner.remove_movespeed_modifier(MOVESPEED_ID_WINDSWEPT, TRUE)
	. = ..()

/obj/projectile/magic/frost_shard/primordial
	name = "primordial frost shard"
	damage = SPELL_DMG(18)
	reduced_damage = SPELL_DMG(5)
	arcshot = TRUE

/obj/projectile/magic/arcyne_bolt/primordial
	name = "primordial gale"
	damage = SPELL_DMG(27)
	flag = "blunt"
	woundclass = BCLASS_BLUNT
	hitsound = 'sound/combat/hits/blunt/shovel_hit2.ogg'
	impact_sounds = list('sound/combat/hits/blunt/shovel_hit.ogg', 'sound/combat/hits/blunt/shovel_hit2.ogg', 'sound/combat/hits/blunt/shovel_hit3.ogg')
	arcshot = TRUE
