/datum/component/ranged_evasion
	var/list/recent_incoming = list()
	var/list/barrage = list()
	COOLDOWN_DECLARE(evade_lockout)
	COOLDOWN_DECLARE(overwhelmed)

/datum/component/ranged_evasion/Initialize()
	if(!isliving(parent))
		return COMPONENT_INCOMPATIBLE

/datum/component/ranged_evasion/RegisterWithParent()
	RegisterSignal(parent, COMSIG_LIVING_RANGED_WINDUP_SEEN, PROC_REF(on_windup_seen))
	RegisterSignal(parent, COMSIG_LIVING_PROJECTILE_INCOMING, PROC_REF(on_projectile_incoming))

/datum/component/ranged_evasion/UnregisterFromParent()
	UnregisterSignal(parent, list(COMSIG_LIVING_RANGED_WINDUP_SEEN, COMSIG_LIVING_PROJECTILE_INCOMING))

/datum/component/ranged_evasion/proc/on_windup_seen(mob/living/source, mob/living/shooter, windup, reaction_mult)
	SIGNAL_HANDLER
	var/blocker = evasion_blocker(source, shooter)
	if(blocker)
		AI_THINK(source, "EVADE: ignored [shooter]'s windup ([blocker])")
		return
	if(!is_watching(source, shooter))
		var/chance = notice_chance(source, shooter)
		if(!prob(chance))
			AI_THINK(source, "EVADE: didn't notice [shooter]'s windup ([chance]%)")
			return
	var/datum/ai_controller/controller = source.ai_controller
	controller.set_blackboard_key(BB_EVADE_SHOOTER, shooter)
	controller.set_blackboard_key(BB_EVADE_UNTIL, world.time + windup + RANGED_EVADE_WINDOW_MARGIN)
	var/react_in = reaction_time(source) * reaction_mult
	if(react_in >= windup)
		AI_THINK(source, "EVADE: [shooter]'s [windup * 0.1]s windup is over before we read it ([react_in * 0.1]s)")
		return
	var/juke_in = rand(react_in, max(react_in, round(windup)))
	controller.set_blackboard_key(BB_EVADE_REACT_AT, world.time + react_in)
	AI_THINK(source, "EVADE: saw [shooter] wind up for [windup * 0.1]s, juking in [juke_in * 0.1]s")
	addtimer(CALLBACK(src, PROC_REF(anticipate_windup), WEAKREF(shooter), rand(1, RANGED_EVADE_JUKE_STEPS_MAX)), juke_in)

/datum/component/ranged_evasion/proc/anticipate_windup(datum/weakref/shooter_ref, steps_left)
	var/mob/living/source = parent
	var/mob/living/shooter = shooter_ref.resolve()
	if(QDELETED(shooter))
		return
	var/blocker = evasion_blocker(source, shooter)
	if(blocker)
		AI_THINK(source, "EVADE: couldn't move off [shooter]'s aim ([blocker])")
		return
	if(!COOLDOWN_FINISHED(src, evade_lockout))
		AI_THINK(source, "EVADE: couldn't move off [shooter]'s aim (recovering)")
		return
	var/turf/destination = find_evade_turf(source, get_turf(shooter), Get_Angle(shooter, source), must_clear = FALSE)
	if(!destination)
		AI_THINK(source, "EVADE: nowhere to move off [shooter]'s aim")
		return
	var/step_delay = evade_step(source, destination, shooter, 0, face_back = steps_left <= 1)
	if(!step_delay)
		return
	AI_THINK(source, "EVADE: juked off [shooter]'s aim, [steps_left - 1] more")
	if(steps_left > 1)
		addtimer(CALLBACK(src, PROC_REF(anticipate_windup), shooter_ref, steps_left - 1), step_delay + rand(0, RANGED_EVADE_JUKE_PAUSE_MAX))

/datum/component/ranged_evasion/proc/on_projectile_incoming(mob/living/source, obj/projectile/incoming)
	SIGNAL_HANDLER
	var/mob/living/shooter = incoming.firer
	if(!isliving(shooter))
		return
	if(!COOLDOWN_FINISHED(src, overwhelmed))
		barrage += WEAKREF(incoming)
		AI_THINK(source, "EVADE: ignored [incoming] (overwhelmed)")
		return
	var/blocker = evasion_blocker(source, shooter)
	if(blocker)
		AI_THINK(source, "EVADE: ignored [incoming] ([blocker])")
		return
	if(track_flood(source, shooter, incoming))
		return
	if(incoming.homing)
		AI_THINK(source, "EVADE: ignored [incoming] (homing)")
		return
	if(!is_watching(source, shooter))
		var/chance = notice_chance(source, shooter) * RANGED_EVADE_NOTICE_UNWATCHED_MULT
		if(!prob(chance))
			AI_THINK(source, "EVADE: didn't notice [incoming] ([chance]%)")
			return
	var/impact_in = get_dist_euclidian(incoming, source) * incoming.speed
	var/step_in = reaction_time(source) + max(0, source.ai_controller.movement_cooldown - world.time)
	if(step_in >= impact_in)
		AI_THINK(source, "EVADE: [incoming] lands in [impact_in * 0.1]s, too fast to step ([step_in * 0.1]s)")
		return
	AI_THINK(source, "EVADE: [incoming] lands in [impact_in * 0.1]s, stepping in [step_in * 0.1]s")
	addtimer(CALLBACK(src, PROC_REF(sidestep_projectile), WEAKREF(incoming), WEAKREF(shooter), get_turf(incoming), incoming.Angle), step_in)

/datum/component/ranged_evasion/proc/sidestep_projectile(datum/weakref/incoming_ref, datum/weakref/shooter_ref, turf/origin, angle)
	var/mob/living/source = parent
	var/obj/projectile/incoming = incoming_ref.resolve()
	var/mob/living/shooter = shooter_ref.resolve()
	if(QDELETED(incoming) || QDELETED(shooter))
		return
	var/blocker = evasion_blocker(source, shooter)
	if(blocker)
		AI_THINK(source, "EVADE: couldn't step from [incoming] ([blocker])")
		return
	if(!COOLDOWN_FINISHED(src, evade_lockout))
		AI_THINK(source, "EVADE: couldn't step from [incoming] (recovering)")
		return
	var/turf/destination = find_evade_turf(source, origin, angle)
	if(!destination)
		AI_THINK(source, "EVADE: nowhere off [incoming]'s line")
		return
	if(evade_step(source, destination, shooter, RANGED_EVADE_RECOVERY))
		AI_THINK(source, "EVADE: stepped off [incoming]'s line")

/datum/component/ranged_evasion/proc/track_flood(mob/living/source, mob/living/shooter, obj/projectile/incoming)
	var/list/still_recent = list()
	var/first_seen = world.time
	for(var/datum/weakref/seen as anything in recent_incoming)
		var/seen_at = recent_incoming[seen]
		if(seen_at >= world.time - RANGED_EVADE_OVERWHELM_WINDOW)
			still_recent[seen] = seen_at
			first_seen = min(first_seen, seen_at)
	still_recent[WEAKREF(incoming)] = world.time
	recent_incoming = still_recent
	if(length(recent_incoming) < RANGED_EVADE_OVERWHELM_COUNT)
		return FALSE
	barrage = recent_incoming.Copy()
	recent_incoming = list()
	COOLDOWN_START(src, overwhelmed, RANGED_EVADE_OVERWHELM_DURATION)
	var/react_in = max(0, first_seen + reaction_time(source) - world.time)
	AI_THINK(source, "EVADE: overwhelmed by [shooter]'s barrage, scrambling in [react_in * 0.1]s")
	addtimer(CALLBACK(src, PROC_REF(scramble), WEAKREF(shooter), RANGED_EVADE_SCRAMBLE_STEPS, pick(-1, 1)), react_in)
	return TRUE

/datum/component/ranged_evasion/proc/barrage_inbound(mob/living/source)
	for(var/datum/weakref/shot_ref as anything in barrage)
		var/obj/projectile/shot = shot_ref.resolve()
		if(QDELETED(shot))
			continue
		if((source.x - shot.x) * sin(shot.Angle) + (source.y - shot.y) * cos(shot.Angle) > 0)
			return TRUE
	return FALSE

/datum/component/ranged_evasion/proc/scramble(datum/weakref/shooter_ref, steps_left, side)
	var/mob/living/source = parent
	var/mob/living/shooter = shooter_ref.resolve()
	var/datum/ai_controller/controller = source.ai_controller
	if(QDELETED(shooter) || !controller || source.stat != CONSCIOUS || !controller.can_move() || source.pulledby || !(source.mobility_flags & MOBILITY_STAND))
		return
	if(!barrage_inbound(source))
		AI_THINK(source, "EVADE: barrage already landed, holding")
		source.face_atom(shooter)
		return
	var/facing = npc_face_dir(source, shooter)
	var/turf/destination = get_step(source, turn(facing, 90 * side))
	if(!source.check_dodge_turf(destination))
		if(steps_left < RANGED_EVADE_SCRAMBLE_STEPS)
			source.face_atom(shooter)
			return
		side = -side
		destination = get_step(source, turn(facing, 90 * side))
		if(!source.check_dodge_turf(destination))
			AI_THINK(source, "EVADE: nowhere to scramble")
			return
	var/step_delay = evade_step(source, destination, shooter, 0, face_back = steps_left <= 1)
	if(!step_delay)
		return
	AI_THINK(source, "EVADE: scrambling out of [shooter]'s line")
	if(steps_left > 1)
		addtimer(CALLBACK(src, PROC_REF(scramble), shooter_ref, steps_left - 1, side), step_delay)

/datum/component/ranged_evasion/proc/evade_step(mob/living/source, turf/destination, atom/threat, lockout, face_back = TRUE)
	var/step_delay = max(source.cached_multiplicative_slowdown, world.tick_lag)
	if(!source.Move(destination, get_dir(source, destination), DELAY_TO_GLIDE_SIZE(step_delay)))
		return 0
	COOLDOWN_START(source.ai_controller, movement_cooldown, step_delay)
	COOLDOWN_START(src, evade_lockout, max(lockout, step_delay))
	if(face_back)
		addtimer(CALLBACK(source, TYPE_PROC_REF(/atom, face_atom), threat), step_delay)
	return step_delay

/datum/component/ranged_evasion/proc/find_evade_turf(mob/living/source, turf/origin, angle, must_clear = TRUE)
	var/along_x = sin(angle)
	var/along_y = cos(angle)
	var/clearance = must_clear ? 0.5 * (abs(along_x) + abs(along_y)) : 0
	var/list/safe = list()
	for(var/step_dir in GLOB.cardinals)
		var/turf/candidate = get_step(source, step_dir)
		if(!source.check_dodge_turf(candidate))
			continue
		if(abs((candidate.x - origin.x) * along_y - (candidate.y - origin.y) * along_x) > clearance)
			safe += candidate
	if(!length(safe))
		return null
	return pick(safe)

/datum/component/ranged_evasion/proc/is_watching(mob/living/source, mob/living/shooter)
	var/datum/ai_controller/controller = source.ai_controller
	return controller.blackboard[BB_EVADE_SHOOTER] == shooter && world.time < controller.blackboard[BB_EVADE_UNTIL]

/datum/component/ranged_evasion/proc/notice_chance(mob/living/source, mob/living/shooter)
	var/chance = RANGED_EVADE_NOTICE_BASE + (source.STAPER - AI_PER_BASELINE) * RANGED_EVADE_NOTICE_PER_PER
	var/facing = source.dir
	if(!(get_dir(source, shooter) in list(facing, turn(facing, 45), turn(facing, -45))))
		chance -= RANGED_EVADE_NOTICE_PERIPHERAL
	var/list/aggro_table = source.ai_controller.blackboard[BB_MOB_AGGRO_TABLE]
	if(length(aggro_table))
		for(var/mob/enemy as anything in aggro_table)
			if(enemy != shooter && !QDELETED(enemy) && enemy.stat != DEAD)
				chance -= RANGED_EVADE_NOTICE_PER_ENEMY
	return clamp(chance, RANGED_EVADE_NOTICE_MIN, RANGED_EVADE_NOTICE_MAX)

/datum/component/ranged_evasion/proc/reaction_time(mob/living/source)
	return max(RANGED_NPC_REACTION_TIME_MIN, RANGED_NPC_REACTION_TIME_BASE - round((source.STAPER + source.STAINT) / RANGED_NPC_REACTION_PER_STAT_POINT)) + rand(0, RANGED_NPC_REACTION_JITTER)

/datum/component/ranged_evasion/proc/evasion_blocker(mob/living/source, mob/living/shooter)
	var/datum/ai_controller/controller = source.ai_controller
	if(!controller || source.client || source.stat != CONSCIOUS || shooter == source)
		return "inactive"
	if(shooter.InCone(source, turn(source.dir, 180)) || !can_see(source, shooter, RANGED_EVADE_NOTICE_RANGE))
		return "out of sight"
	if(!source.npc_detect_sneak(shooter))
		return "shooter hidden"
	var/atom/current_target = controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	var/list/aggro_table = controller.blackboard[BB_MOB_AGGRO_TABLE]
	if(shooter != current_target && !(aggro_table && aggro_table[shooter]))
		return "not an enemy"
	if(current_target && source.Adjacent(current_target))
		return "in melee"
	if(source.channeling_spell)
		return "casting"
	if(world.time < controller.blackboard[BB_NPC_INPUT_FREE_AT] || world.time < controller.blackboard[BB_ABILITY_COMMITTED_UNTIL])
		return "mid action"
	if(world.time < controller.blackboard[BB_THROW_WINDUP_UNTIL] || world.time < controller.blackboard[BB_ARCHER_NPC_NEXT_SHOT])
		return "drawing"
	if(!controller.can_move() || source.pulledby || source.pulling || !(source.mobility_flags & MOBILITY_STAND))
		return "can't move"
	if(HAS_TRAIT(source, TRAIT_NODEF) || source.has_status_effect(/datum/status_effect/debuff/exposed) || source.has_status_effect(/datum/status_effect/debuff/vulnerable) || source.has_status_effect(/datum/status_effect/debuff/riposted))
		return "off balance"
	if(isanimal(source))
		var/mob/living/simple_animal/beast = source
		if(beast.is_winded())
			return "winded"
	if(!COOLDOWN_FINISHED(src, overwhelmed))
		return "overwhelmed"
	return null
