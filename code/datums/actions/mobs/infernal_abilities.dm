/obj/effect/temp_visual/telegraph/hellfire
	light_color = GLOW_COLOR_FIRE
	light_outer_range = 2
	duration = 2 SECONDS

/*
*/
/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/meteor_storm
	name = "Meteor Storm"
	desc = "Calls a rain of burning rock down onto a patch of ground."
	button_icon_state = "meteor_storm"
	cooldown_time = 25 SECONDS
	lockout_time = 8 SECONDS
	npc_min_range = 2
	npc_max_range = 9
	cast_range = 9
	use_chance = 55
	required_zones = list(BODY_ZONE_L_ARM, BODY_ZONE_R_ARM)

	windup_time = TELEGRAPH_ULTIMATE
	telegraph_type = /obj/effect/temp_visual/telegraph/hellfire
	telegraph_sound = list('sound/magic/meteorstorm.ogg')
	recovery_time = 3 SECONDS
	recovery_status = /datum/status_effect/debuff/vulnerable
	recovery_slowdown = CHARGING_SLOWDOWN_MEDIUM

	blast_radius = 3
	damage = 45
	strike_damage_type = BURN
	blade_class = BCLASS_BURN
	strike_armor_pen = PEN_NONE
	damage_structures = TRUE
	structure_damage = 45
	strike_sound = null
	detonate_sound = null
	hit_sound = list('sound/misc/explode/incendiary (1).ogg','sound/misc/explode/incendiary (2).ogg')
	var/scorch_stacks = 2
	var/victim_slowdown = 3 SECONDS

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/meteor_storm/on_impact(mob/living/H, facing, atom/movable/visual)
	if(!locked_turf)
		return
	playsound(locked_turf, 'sound/magic/fireball.ogg', 100, TRUE, 6)

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/meteor_storm/on_pattern_turf(turf/T, mob/living/H, facing)
	new /obj/effect/temp_visual/dragonfire(T)

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/ground/meteor_storm/on_hit_target(mob/living/H, mob/living/L, facing)
	if(scorch_stacks)
		apply_scorch_stack(L, scorch_stacks)
	if(victim_slowdown)
		L.apply_slowdown(victim_slowdown)

/*
*/
/datum/action/cooldown/spell/call_infernals
	name = "Call Infernals"
	desc = "Drags lesser infernals through the veil to fight alongside it."
	button_icon = 'icons/mob/actions/mob_actions.dmi'
	button_icon_state = "mob_ability"
	panel = null
	use_chance = 40
	shared_cooldown = "mob_special"
	lockout_time = 6 SECONDS
	cooldown_time = 40 SECONDS
	npc_min_range = 0
	npc_max_range = 9
	self_targetable = TRUE
	required_zones = list(BODY_ZONE_HEAD)

	click_to_activate = TRUE
	retrigger_after_cooldown = FALSE
	self_cast_possible = TRUE
	invocations = list()
	invocation_type = INVOCATION_NONE
	sound = list('sound/magic/whiteflame.ogg')
	primary_resource_type = SPELL_COST_NONE
	spell_requirements = SPELL_REQUIRES_SAME_Z
	associated_stat = null
	has_visual_effects = FALSE
	glow_intensity = 0
	spell_impact_intensity = SPELL_IMPACT_NONE
	blocked_by_antimagic = FALSE
	charge_required = FALSE

	var/list/spawn_types = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/imp,
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/hellhound,
	)
	var/summon_count = 2
	/// Hard ceiling on how many of its own summons can be alive at once.
	var/max_alive = 4
	var/list/spawned

/datum/action/cooldown/spell/call_infernals/proc/live_count()
	var/list/still_up = list()
	for(var/datum/weakref/ref as anything in spawned)
		var/mob/living/summoned = ref.resolve()
		if(QDELETED(summoned) || summoned.stat == DEAD)
			continue
		still_up += ref
	spawned = length(still_up) ? still_up : null
	return length(still_up)

/datum/action/cooldown/spell/call_infernals/can_use(atom/target)
	if(!..())
		return FALSE
	return live_count() < max_alive

/datum/action/cooldown/spell/call_infernals/cast(atom/cast_on)
	. = ..()
	var/mob/living/summoner = owner
	if(!isliving(summoner))
		return FALSE
	var/room = max_alive - live_count()
	if(room <= 0)
		return FALSE
	var/list/turflist = list()
	for(var/turf/open/candidate in RANGE_TURFS(1, summoner))
		if(candidate.is_blocked_turf())
			continue
		turflist += candidate
	if(!length(turflist))
		return FALSE
	summoner.say("To me, my minions!")
	summoner.visible_message(span_boldwarning("[summoner] tears the veil open, and things come through!"))
	for(var/i in 1 to min(summon_count, room))
		var/mob_path = pick(spawn_types)
		var/mob/living/summoned = new mob_path(pick(turflist))
		summoned.faction = summoner.faction.Copy()
		LAZYADD(spawned, WEAKREF(summoned))
	return TRUE

/*
*/
/datum/action/cooldown/spell/projectile/fireball/mob_ability/watcher/great
	name = "Eye of Ruin"
	cooldown_time = 6.5 SECONDS
	npc_min_range = 1
	npc_max_range = 9
	use_chance = 70
	shared_cooldown = null
	lockout_time = 0
	damage_mult = 1.4

/datum/action/cooldown/spell/projectile/fireball/mob_ability/watcher/great/npc_use_chance(atom/target)
	if(npc_line_blocked(target) || npc_allies_in(get_impact_turfs(target)))
		return 0
	return ..()

/datum/action/cooldown/spell/projectile/fireball/mob_ability/watcher/great/npc_is_big_spell()
	return FALSE

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/flame_pulse
	name = "Flame Pulse"
	desc = "Bursts into flame, burning everyone around you and pushing them back."
	button_icon = 'icons/mob/actions/mage_pyromancy.dmi'
	button_icon_state = "fire_blast"
	click_to_activate = FALSE
	cooldown_time = 12 SECONDS
	shared_cooldown = null
	lockout_time = 0
	npc_max_range = 9
	npc_escape = TRUE
	require_target_in_pattern = FALSE
	use_chance = 80

	windup_time = TELEGRAPH_DODGEABLE
	freeze_cast = FALSE
	track_target = FALSE
	telegraph_type = /obj/effect/temp_visual/telegraph/hellfire
	telegraph_sound = list('sound/magic/charging_fire.ogg')
	sweep_step = 0

	damage = 30
	strike_damage_type = BURN
	blade_class = BCLASS_BURN
	strike_sound = 'sound/misc/explode/incendiary (1).ogg'
	detonate_sound = null
	hit_sound = list('sound/magic/repulse.ogg')
	var/scorch_stacks = 1
	var/push_dist = 2
	var/npc_extra_foe_bonus = 15
	var/npc_boxed_in_bonus = 40

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/flame_pulse/npc_use_chance(atom/target)
	var/foes = npc_hostiles_in(get_pattern_turfs(owner, NORTH))
	if(!foes)
		return 0
	. = use_chance + npc_extra_foe_bonus * (foes - 1)
	if(npc_boxed_in())
		. += npc_boxed_in_bonus

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/flame_pulse/proc/npc_boxed_in()
	var/exits = 0
	for(var/dir in GLOB.cardinals)
		var/turf/exit = get_step(owner, dir)
		if(exit && !exit.is_blocked_turf(source_atom = owner))
			exits++
	return exits <= 1

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/flame_pulse/get_pattern_offsets()
	. = list()
	for(var/x in -1 to 1)
		for(var/y in -1 to 1)
			if(!x && !y)
				continue
			. += list(list(x, y))

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/flame_pulse/get_sweep_bands()
	return list(get_pattern_offsets())

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/flame_pulse/on_pattern_turf(turf/T, mob/living/H, facing)
	new /obj/effect/temp_visual/dragonfire(T)

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/flame_pulse/on_hit_target(mob/living/H, mob/living/L, facing)
	if(scorch_stacks)
		apply_scorch_stack(L, scorch_stacks)
	var/push_dir = get_dir(H, L)
	var/turf/landing = get_turf(L)
	if(!push_dir || !landing)
		return
	var/steps = 0
	for(var/i in 1 to push_dist)
		var/turf/next = get_step(landing, push_dir)
		if(!next || next.density || islava(next))
			break
		var/turf/below = GET_TURF_BELOW(next)
		if(below && next.can_zFall(L, 1, below))
			break
		landing = next
		steps++
	if(steps)
		L.safe_throw_at(landing, steps, 2, H, force = MOVE_FORCE_STRONG)

/*
*/
/datum/action/cooldown/spell/projectile/spitfire/mob_ability
	panel = null
	retrigger_after_cooldown = FALSE
	self_cast_possible = FALSE
	invocations = list()
	invocation_type = INVOCATION_NONE
	primary_resource_type = SPELL_COST_NONE
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC
	associated_stat = null
	weapon_cast_penalized = FALSE
	hold_drain = 0

/*
*/
/datum/action/cooldown/spell/projectile/spitfire_bolt
	name = "Spitfire"
	desc = "Spits a gobbet of flame."
	button_icon = 'icons/mob/actions/mob_actions.dmi'
	button_icon_state = "mob_ability"
	hide_charge_effect = TRUE
	panel = null
	use_chance = 55
	shared_cooldown = "mob_special"
	lockout_time = 2 SECONDS
	cooldown_time = 6 SECONDS
	npc_min_range = 2
	npc_max_range = 7
	cast_range = 8
	required_zones = list(BODY_ZONE_HEAD)

	click_to_activate = TRUE
	retrigger_after_cooldown = FALSE
	self_cast_possible = FALSE
	invocations = list()
	invocation_type = INVOCATION_NONE
	sound = null
	primary_resource_type = SPELL_COST_NONE
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC
	associated_stat = null
	has_visual_effects = FALSE
	glow_intensity = 0
	spell_impact_intensity = SPELL_IMPACT_NONE

	charge_required = TRUE
	charge_time = TELEGRAPH_DODGEABLE
	charge_sound = null
	charge_slowdown = CHARGING_SLOWDOWN_NONE
	freeze_cast = FALSE
	telegraph_sound = list('sound/magic/fireball.ogg')

	projectile_type = /obj/projectile/magic/firebolt
