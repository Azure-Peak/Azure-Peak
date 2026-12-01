/datum/component/ranged_evasion
	var/escaping_telegraph = FALSE
	COOLDOWN_DECLARE(evade_lockout)

/datum/component/ranged_evasion/Initialize()
	if(!isliving(parent))
		return COMPONENT_INCOMPATIBLE

/datum/component/ranged_evasion/RegisterWithParent()
	RegisterSignal(parent, COMSIG_LIVING_RANGED_WINDUP_SEEN, PROC_REF(on_windup_seen))
	RegisterSignal(parent, COMSIG_LIVING_PROJECTILE_INCOMING, PROC_REF(on_projectile_incoming))
	RegisterSignal(parent, COMSIG_LIVING_TELEGRAPH_MARKED, PROC_REF(on_telegraph_marked))

/datum/component/ranged_evasion/UnregisterFromParent()
	UnregisterSignal(parent, list(COMSIG_LIVING_RANGED_WINDUP_SEEN, COMSIG_LIVING_PROJECTILE_INCOMING, COMSIG_LIVING_TELEGRAPH_MARKED))

/datum/component/ranged_evasion/proc/on_telegraph_marked(mob/living/source, obj/effect/temp_visual/telegraph/marker)
	SIGNAL_HANDLER
	if(escaping_telegraph)
		return
	var/blocker = body_blocker(source)
	if(blocker)
		AI_THINK(source, "EVADE: ignored a telegraph under us ([blocker])")
		return
	escaping_telegraph = TRUE
	var/react_in = reaction_time(source)
	AI_THINK(source, "EVADE: standing in a telegraph, moving in [react_in * 0.1]s")
	addtimer(CALLBACK(src, PROC_REF(escape_telegraph), RANGED_EVADE_TELEGRAPH_ESCAPE_STEPS), react_in)

/datum/component/ranged_evasion/proc/escape_telegraph(steps_left)
	var/mob/living/source = parent
	if(!is_telegraphed(get_turf(source)))
		finish_telegraph_escape(source, "clear of the telegraph")
		return
	var/blocker = body_blocker(source)
	if(blocker)
		finish_telegraph_escape(source, "stuck in the telegraph ([blocker])")
		return
	if(steps_left <= 0)
		finish_telegraph_escape(source, "ran out of steps in the telegraph")
		return
	var/turf/next_step = find_telegraph_escape(source)
	if(!next_step)
		finish_telegraph_escape(source, "no way out of the telegraph")
		return
	var/step_delay = evade_step(source, next_step, null, 0, face_back = FALSE)
	if(!step_delay)
		finish_telegraph_escape(source, "couldn't step out of the telegraph")
		return
	addtimer(CALLBACK(src, PROC_REF(escape_telegraph), steps_left - 1), step_delay)

/datum/component/ranged_evasion/proc/finish_telegraph_escape(mob/living/source, outcome)
	escaping_telegraph = FALSE
	AI_THINK(source, "EVADE: [outcome]")
	var/datum/ai_controller/controller = source.ai_controller
	if(!controller)
		return
	var/atom/current_target = controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(current_target)
		source.face_atom(current_target)

/datum/component/ranged_evasion/proc/find_telegraph_escape(mob/living/source)
	var/turf/start = get_turf(source)
	var/list/came_from = list()
	came_from[start] = start
	var/list/frontier = list(start)
	for(var/depth in 1 to RANGED_EVADE_TELEGRAPH_ESCAPE_STEPS)
		var/list/next_frontier = list()
		for(var/turf/current as anything in shuffle(frontier))
			for(var/step_dir in shuffle(GLOB.cardinals))
				var/turf/candidate = get_step(current, step_dir)
				if(!candidate || came_from[candidate] || !source.check_dodge_turf(candidate))
					continue
				came_from[candidate] = current
				if(!is_telegraphed(candidate))
					while(came_from[candidate] != start)
						candidate = came_from[candidate]
					return candidate
				next_frontier += candidate
		frontier = next_frontier
	return null

/datum/component/ranged_evasion/proc/is_telegraphed(turf/check_turf)
	return check_turf && (locate(/obj/effect/temp_visual/telegraph) in check_turf)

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
	var/blocker = evasion_blocker(source, shooter)
	if(blocker)
		AI_THINK(source, "EVADE: ignored [incoming] ([blocker])")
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
	var/blocker = body_blocker(source)
	if(blocker)
		return blocker
	if(shooter == source)
		return "inactive"
	if(shooter.InCone(source, turn(source.dir, 180)) || !can_see(source, shooter, RANGED_EVADE_NOTICE_RANGE))
		return "out of sight"
	if(!source.npc_detect_sneak(shooter))
		return "shooter hidden"
	var/datum/ai_controller/controller = source.ai_controller
	var/atom/current_target = controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	var/list/aggro_table = controller.blackboard[BB_MOB_AGGRO_TABLE]
	if(shooter != current_target && !(aggro_table && aggro_table[shooter]))
		return "not an enemy"
	if(current_target && source.Adjacent(current_target))
		return "in melee"
	return null

/datum/component/ranged_evasion/proc/body_blocker(mob/living/source)
	var/datum/ai_controller/controller = source.ai_controller
	if(!controller || source.client || source.stat != CONSCIOUS)
		return "inactive"
	if(source.channeling_spell)
		return "casting"
	if(world.time < controller.blackboard[BB_NPC_INPUT_FREE_AT] || world.time < controller.blackboard[BB_ABILITY_COMMITTED_UNTIL])
		return "mid action"
	if(world.time < controller.blackboard[BB_THROW_WINDUP_UNTIL] || world.time < controller.blackboard[BB_ARCHER_NPC_NEXT_SHOT])
		return "drawing"
	if(!controller.can_move() || source.pulledby || source.pulling || !(source.mobility_flags & MOBILITY_STAND))
		return "can't move"
	return null
