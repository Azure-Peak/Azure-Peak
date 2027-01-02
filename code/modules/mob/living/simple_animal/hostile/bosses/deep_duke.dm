#define DEEP_DUKE_PHASE_DAMAGE 5
#define DEEP_DUKE_FINAL_PHASE 3

/mob/living/simple_animal/hostile/boss/deep_duke
	name = "Duke of the Deep"
	desc = "An enormous, bloated deep one, pulsating with ancient power from the abyss."
	mob_biotypes = MOB_ORGANIC|MOB_HUMANOID
	gender = MALE
	faction = list(FACTION_DEEPONE)
	icon = 'icons/roguetown/mob/monster/pufferboss.dmi'
	icon_state = "pufferman"
	icon_living = "pufferman"
	icon_dead = "pufferman_dead"
	pixel_x = -16
	threat_point = THREAT_LEGENDARY
	health = DEEP_DUKE_HEALTH
	maxHealth = DEEP_DUKE_HEALTH
	base_intents = list(/datum/intent/simple/claw/deep_duke)
	melee_damage_lower = 55
	melee_damage_upper = 75
	obj_damage = 100
	environment_smash = 0
	attack_sound = 'sound/combat/wooshes/punch/punchwoosh (1).ogg'
	speak_emote = list("burbles")
	STASTR = 18
	STAPER = 15
	STAINT = 12
	STACON = 20
	STAWIL = 20
	STASPD = 10
	STALUC = 14
	patron = /datum/patron/divine/abyssor
	footstep_type = FOOTSTEP_MOB_BAREFOOT
	move_base_delay = MOVEMENT_DELAY_SPD_3
	loot = list(/obj/item/rogueweapon/mace/goden/deepduke)
	ai_controller = /datum/ai_controller/deep_duke
	var/phase = 0
	var/list/phase_health = list(0.75, 0.5, 0.25)
	var/list/phase_messages = list(
		"The Duke of the Deep's eyes glow with an intense blue light as its skin starts to shift!",
		"The Duke of the Deep roars in anger as barnacles and coral formations burst from its skin!",
		"The Duke's flesh splits open revealing glowing eldritch sigils as it howls in rage!",
	)
	var/list/phase_colors = list("#66DDFF", "#44BBFF", "#2299FF")
	var/list/minion_types = list(
		/mob/living/carbon/human/species/deepone = 40,
		/mob/living/carbon/human/species/deepone/spit = 30,
		/mob/living/carbon/human/species/deepone/arm = 20,
		/mob/living/carbon/human/species/deepone/wiz = 20,
	)
	var/max_minions = 4
	var/list/minion_refs = list()

/mob/living/simple_animal/hostile/boss/deep_duke/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOBREATH, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAINSTUN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_TOXIMMUNE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BLOODLOSS_IMMUNE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_CRITICAL_RESISTANCE, TRAIT_GENERIC)
	AddComponent(/datum/component/ai_aggro_system, aggro_range = 8, maintain_range = 24)
	for(var/ability_type in list(
		/datum/action/cooldown/spell/projectile/deepone_spit/volley,
		/datum/action/cooldown/spell/telegraphed_strike/mob_ability/elemental_slam/tidal_wave,
		/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/whirlpool,
		/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/quake/coral,
		/datum/action/cooldown/spell/deep_call,
	))
		var/datum/action/cooldown/spell/ability = new ability_type(src)
		ability.Grant(src)

/mob/living/simple_animal/hostile/boss/deep_duke/Destroy()
	for(var/mob/living/minion as anything in get_living_minions())
		if(!minion.mind)
			qdel(minion)
	minion_refs.Cut()
	return ..()

/mob/living/simple_animal/hostile/boss/deep_duke/updatehealth()
	. = ..()
	if(stat == DEAD)
		return
	while(phase < DEEP_DUKE_FINAL_PHASE && health <= maxHealth * phase_health[phase + 1])
		enter_phase(phase + 1)

/mob/living/simple_animal/hostile/boss/deep_duke/proc/enter_phase(new_phase)
	phase = new_phase
	melee_damage_lower += DEEP_DUKE_PHASE_DAMAGE
	melee_damage_upper += DEEP_DUKE_PHASE_DAMAGE
	color = phase_colors[phase]
	visible_message(span_boldwarning(phase_messages[phase]))
	playsound(src, 'sound/misc/undertow.ogg', 100, TRUE)
	for(var/mob/living/viewer in viewers(7, src))
		if(viewer.client)
			shake_camera(viewer, 2 SECONDS, 1)
	if(phase == DEEP_DUKE_FINAL_PHASE)
		move_base_delay = MOVEMENT_DELAY_SPD_10
		update_move_intent_slowdown()

/mob/living/simple_animal/hostile/boss/deep_duke/proc/get_living_minions()
	. = list()
	for(var/datum/weakref/minion_ref as anything in minion_refs)
		var/mob/living/minion = minion_ref.resolve()
		if(minion && minion.stat != DEAD)
			. += minion

/mob/living/simple_animal/hostile/boss/deep_duke/proc/summon_minions(amount)
	amount = min(amount, max_minions - length(get_living_minions()))
	if(amount <= 0)
		return
	var/list/spots = list()
	for(var/turf/open/spot in oview(3, src))
		if(!spot.is_blocked_turf())
			spots += spot
	for(var/i in 1 to min(amount, length(spots)))
		var/minion_type = pickweight(minion_types)
		var/mob/living/minion = new minion_type(pick_n_take(spots))
		minion.faction |= faction
		minion.mark_contract_spawned()
		minion_refs += WEAKREF(minion)

/datum/intent/simple/claw/deep_duke
	attack_verb = list("smashes", "slams")
	blade_class = BCLASS_CHOP
	animname = "cut"
	hitsound = 'sound/combat/hits/blunt/metalblunt (1).ogg'
	clickcd = DEEPONE_ATTACK_SPEED
	penfactor = PEN_LIGHT
	chargetime = 2

/obj/structure/coral_formation
	name = "living coral"
	desc = "A sharp formation of living coral that pulses with an eerie light."
	icon = 'icons/obj/coral.dmi'
	icon_state = "coral"
	density = TRUE
	anchored = TRUE
	max_integrity = 150

#undef DEEP_DUKE_PHASE_DAMAGE
#undef DEEP_DUKE_FINAL_PHASE
