#define CIRCUMDATUM_BASE_NEED 10
#define CIRCUMDATUM_ENGAGED_NEED 30
#define CIRCUMDATUM_WOUNDED_NEED 20
#define CIRCUMDATUM_BASE_SCORE 25
#define VOLLEY_MODE_CASCADE 1
#define VOLLEY_MODE_SEEKER 2
#define VOLLEY_MODE_SOULSHOT 3
#define VOID_BEAM_MODE_SINGLE 1
#define VOID_BEAM_MODE_SPARK 2
#define TELO_EXPOSED_BONUS 10

/proc/telo_npc_exposed(mob/living/victim)
	return !!victim.has_status_effect(/datum/status_effect/debuff/exposed)

/proc/telo_npc_marked(mob/living/victim)
	return !!victim.has_status_effect(/datum/status_effect/debuff/seeker_marked)

/proc/telo_npc_guarding(mob/living/victim)
	return !!victim.has_status_effect(/datum/status_effect/buff/clash)

/datum/action/cooldown/spell/circumdatum
	npc_max_range = 7
	npc_targets_allies = TRUE

/datum/action/cooldown/spell/circumdatum/npc_ally_need(mob/living/ally)
	if(!ishuman(ally) || ally.has_status_effect(/datum/status_effect/buff/circumdatum))
		return 0
	. = CIRCUMDATUM_BASE_NEED
	if(npc_ally_engaged(ally))
		. += CIRCUMDATUM_ENGAGED_NEED
	if(ally.maxHealth > 0)
		. += round(CIRCUMDATUM_WOUNDED_NEED * clamp(1 - ally.health / ally.maxHealth, 0, 1))

/datum/action/cooldown/spell/circumdatum/npc_use_chance(atom/target)
	var/mob/living/ally = target
	if(!isliving(ally))
		return 0
	var/need = npc_ally_need(ally)
	if(need <= 0)
		return 0
	return CIRCUMDATUM_BASE_SCORE + need

/datum/action/cooldown/spell/projectile/arcyne_volley
	npc_min_range = 1
	npc_max_range = 8

/datum/action/cooldown/spell/projectile/arcyne_volley/npc_can_fire_past_allies()
	return TRUE

/datum/action/cooldown/spell/projectile/arcyne_volley/proc/npc_set_mode(index)
	if(index != current_mode)
		current_mode = index
		apply_mode(current_mode)

/datum/action/cooldown/spell/projectile/arcyne_volley/set_ai_aim_lock(turf/locked_turf)
	if(modes[current_mode]["fire"] == "homing")
		aim_locked_turf = null
		return
	return ..()

/datum/action/cooldown/spell/projectile/arcyne_volley/npc_use_chance(atom/target)
	var/mob/living/victim = target
	if(!isliving(victim))
		return 0
	var/guarded = telo_npc_guarding(victim)
	var/bonus = telo_npc_exposed(victim) ? TELO_EXPOSED_BONUS : 0
	if(npc_line_blocked(victim))
		if(guarded)
			return 0
		npc_set_mode(VOLLEY_MODE_SEEKER)
		return 45 + bonus
	if(!guarded)
		npc_set_mode(VOLLEY_MODE_SOULSHOT)
		var/list/pierce = get_impact_turfs(victim)
		var/hostiles = npc_hostiles_in(pierce)
		if(hostiles >= 2 && !npc_allies_in(pierce))
			return 55 + 10 * (hostiles - 2) + bonus
	npc_set_mode(VOLLEY_MODE_CASCADE)
	return 60 + bonus

/datum/action/cooldown/spell/void_beam
	npc_min_range = 2
	npc_max_range = 8

/datum/action/cooldown/spell/void_beam/npc_strafes_while_charging()
	return FALSE

/datum/action/cooldown/spell/void_beam/npc_hold_time()
	return beam_delay

/datum/action/cooldown/spell/void_beam/proc/npc_set_mode(index)
	if(index != current_mode && index <= LAZYLEN(modes))
		current_mode = index
		apply_mode()

/datum/action/cooldown/spell/void_beam/npc_use_chance(atom/target)
	var/mob/living/victim = target
	npc_set_mode(VOID_BEAM_MODE_SINGLE)
	if(!isliving(victim) || telo_npc_exposed(victim))
		return 0
	var/turf/origin = get_turf(owner)
	var/turf/spot = get_turf(victim)
	var/beam_dir = cardinal_toward(origin, spot)
	if(!beam_dir)
		return 0
	var/still = npc_target_stationary(victim)
	var/line_hits = 0
	if(still)
		var/list/line = build_beam_area(origin, beam_dir, 1)
		if((spot in line) && !npc_allies_in(line))
			line_hits = npc_hostiles_in(line)
	var/band_hits = 0
	if(LAZYLEN(modes) >= VOID_BEAM_MODE_SPARK && (still || telo_npc_marked(victim) || npc_target_closing(victim)))
		var/list/band = build_beam_area(origin, beam_dir, 3)
		if((spot in band) && !npc_allies_in(band))
			band_hits = npc_hostiles_in(band)
	if(band_hits > line_hits)
		npc_set_mode(VOID_BEAM_MODE_SPARK)
		var/datum/ai_controller/controller = owner.ai_controller
		if(!controller || npc_within_reserve(controller))
			return 70 + 10 * (band_hits - 1)
		npc_set_mode(VOID_BEAM_MODE_SINGLE)
	if(!line_hits)
		return 0
	return 70 + 10 * (line_hits - 1)

/datum/action/cooldown/spell/arcyne_burst
	npc_min_range = 2
	npc_max_range = 7

/datum/action/cooldown/spell/arcyne_burst
	npc_commits_aim = TRUE

/datum/action/cooldown/spell/arcyne_burst/npc_aim_delay()
	return blast_delay

/datum/action/cooldown/spell/arcyne_burst/npc_is_big_spell()
	return FALSE

/datum/action/cooldown/spell/arcyne_burst/npc_use_chance(atom/target)
	var/mob/living/victim = target
	if(!isliving(victim))
		return 0
	var/list/area = get_impact_turfs(victim)
	if(!length(area) || npc_allies_in(area))
		return 0
	. = 55 + 10 * max(0, npc_hostiles_in(area) - 1)
	if(npc_target_stationary(victim))
		. += 20
	if(telo_npc_exposed(victim))
		. += TELO_EXPOSED_BONUS

#undef CIRCUMDATUM_BASE_NEED
#undef CIRCUMDATUM_ENGAGED_NEED
#undef CIRCUMDATUM_WOUNDED_NEED
#undef CIRCUMDATUM_BASE_SCORE
#undef VOLLEY_MODE_CASCADE
#undef VOLLEY_MODE_SEEKER
#undef VOLLEY_MODE_SOULSHOT
#undef VOID_BEAM_MODE_SINGLE
#undef VOID_BEAM_MODE_SPARK
#undef TELO_EXPOSED_BONUS
