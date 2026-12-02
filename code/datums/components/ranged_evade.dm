/datum/component/ranged_evade
	var/escaping_telegraph = FALSE
	var/datum/weakref/weave_target_ref
	var/weave_from = 0
	var/weave_retry_at = 0
	var/datum/weakref/last_shooter_ref
	var/last_shot_at = 0
	COOLDOWN_DECLARE(sidestep_cooldown)

/datum/component/ranged_evade/Initialize()
	if(!isliving(parent))
		return COMPONENT_INCOMPATIBLE

/datum/component/ranged_evade/RegisterWithParent()
	RegisterSignal(parent, COMSIG_LIVING_RANGED_WINDUP_SEEN, PROC_REF(on_windup_seen))
	RegisterSignal(parent, COMSIG_LIVING_PROJECTILE_INCOMING, PROC_REF(on_projectile_incoming))
	RegisterSignal(parent, COMSIG_LIVING_TELEGRAPH_UNDER, PROC_REF(on_telegraph_under))

/datum/component/ranged_evade/UnregisterFromParent()
	UnregisterSignal(parent, list(COMSIG_LIVING_RANGED_WINDUP_SEEN, COMSIG_LIVING_PROJECTILE_INCOMING, COMSIG_LIVING_TELEGRAPH_UNDER))

/datum/component/ranged_evade/proc/on_telegraph_under(mob/living/source, obj/effect/temp_visual/telegraph/telegraph)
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

/datum/component/ranged_evade/proc/escape_telegraph(steps_left)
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

/datum/component/ranged_evade/proc/finish_telegraph_escape(mob/living/source, outcome)
	escaping_telegraph = FALSE
	AI_THINK(source, "EVADE: [outcome]")
	var/datum/ai_controller/controller = source.ai_controller
	if(!controller)
		return
	var/atom/current_target = controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(current_target)
		source.face_atom(current_target)

/datum/component/ranged_evade/proc/find_telegraph_escape(mob/living/source)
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

/datum/component/ranged_evade/proc/is_telegraphed(turf/check_turf)
	return check_turf && (locate(/obj/effect/temp_visual/telegraph) in check_turf)

/datum/component/ranged_evade/proc/on_windup_seen(mob/living/source, mob/living/shooter, windup, reaction_mult)
	SIGNAL_HANDLER
	var/blocker = perception_blocker(source, shooter)
	if(!blocker && !is_hostile(source, shooter))
		blocker = "not hostile"
	if(blocker)
		AI_THINK(source, "EVADE: ignored [shooter]'s windup ([blocker])")
		return
	if(!is_watching(source, shooter))
		var/chance = notice_chance(source, shooter)
		if(!prob(chance))
			AI_THINK(source, "EVADE: didn't notice [shooter]'s windup ([chance]%)")
			return
	SEND_SIGNAL(source, COMSIG_LIVING_NPC_BARK, windup_bark(shooter), shooter)
	blocker = action_blocker(source, shooter)
	if(blocker)
		AI_THINK(source, "EVADE: noticed [shooter]'s windup but can't react ([blocker])")
		return
	var/datum/ai_controller/controller = source.ai_controller
	controller.set_blackboard_key(BB_EVADE_SHOOTER, shooter)
	controller.set_blackboard_key(BB_EVADE_UNTIL, world.time + windup + RANGED_EVADE_WINDOW_MARGIN)
	var/react_in = reaction_time(source) * reaction_mult
	if(react_in >= windup)
		controller.clear_blackboard_key(BB_EVADE_REACT_AT)
		AI_THINK(source, "EVADE: too slow for [shooter]'s windup ([react_in * 0.1]s vs [windup * 0.1]s)")
		return
	controller.set_blackboard_key(BB_EVADE_REACT_AT, world.time + react_in)
	AI_THINK(source, "EVADE: saw [shooter] windup ([windup * 0.1]s), reacting in [react_in * 0.1]s")

/datum/component/ranged_evade/proc/weave_ready(mob/living/source, mob/living/target)
	if(body_blocker(source))
		return FALSE
	var/mob/living/noticed_target = weave_target_ref?.resolve()
	var/blocker = weave_blocker(source, target, noticed_target == target)
	if(blocker)
		if(noticed_target)
			AI_THINK(source, "WEAVE: stopped ([blocker])")
			weave_target_ref = null
		return FALSE
	if(noticed_target != target)
		if(world.time < weave_retry_at)
			return FALSE
		var/chance = notice_chance(source, target)
		if(!prob(chance))
			weave_retry_at = world.time + RANGED_WEAVE_NOTICE_RETRY
			AI_THINK(source, "WEAVE: didn't notice [target] ([chance]%)")
			return FALSE
		weave_target_ref = WEAKREF(target)
		weave_from = world.time + reaction_time(source)
		AI_THINK(source, "WEAVE: noticed [target], starting in [(weave_from - world.time) * 0.1]s")
	return world.time >= weave_from

/datum/component/ranged_evade/proc/weave_blocker(mob/living/source, mob/living/target, already_noticed)
	if(!isliving(target) || target.stat == DEAD)
		return "no target"
	if(get_dist(source, target) < RANGED_WEAVE_MIN_DIST)
		return "too close"
	if(!can_see(source, target, RANGED_EVADE_NOTICE_RANGE))
		return "out of sight"
	if(!already_noticed && target.InCone(source, turn(source.dir, 180)))
		return "out of sight"
	if(!target.has_ranged_attack() && !(last_shooter_ref?.resolve() == target && world.time < last_shot_at + RANGED_WEAVE_SHOT_MEMORY))
		return "no ranged attack"
	return null

/datum/component/ranged_evade/proc/on_projectile_incoming(mob/living/source, obj/projectile/incoming)
	SIGNAL_HANDLER
	var/mob/living/shooter = incoming.firer
	if(!isliving(shooter))
		return
	last_shooter_ref = WEAKREF(shooter)
	last_shot_at = world.time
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
	addtimer(CALLBACK(src, PROC_REF(sidestep_projectile), WEAKREF(incoming), WEAKREF(shooter), get_turf(incoming), incoming.Angle, impact_in - step_in), step_in)

/datum/component/ranged_evade/proc/sidestep_projectile(datum/weakref/incoming_ref, datum/weakref/shooter_ref, turf/origin, angle, lands_in)
	var/mob/living/source = parent
	var/obj/projectile/incoming = incoming_ref.resolve()
	var/mob/living/shooter = shooter_ref.resolve()
	if(QDELETED(incoming) || QDELETED(shooter))
		return
	var/blocker = evasion_blocker(source, shooter)
	if(blocker)
		AI_THINK(source, "EVADE: couldn't step from [incoming] ([blocker])")
		return
	if(!COOLDOWN_FINISHED(src, sidestep_cooldown))
		AI_THINK(source, "EVADE: couldn't step from [incoming] (on cooldown)")
		return
	var/turf/destination = find_evade_turf(source, origin, angle)
	if(!destination)
		AI_THINK(source, "EVADE: no turf off [incoming]'s line")
		return
	if(!evade_step(source, destination, shooter, RANGED_EVADE_SIDESTEP_COOLDOWN))
		return
	AI_THINK(source, "EVADE: stepped off [incoming]'s line")
	addtimer(CALLBACK(src, PROC_REF(confirm_dodge), shooter_ref, world.time), max(lands_in, 0) + NPC_BARK_DODGE_BEAT)

/datum/component/ranged_evade/proc/confirm_dodge(datum/weakref/shooter_ref, stepped_at)
	var/mob/living/source = parent
	var/hit_at = source.ai_controller?.blackboard["bb_last_ranged_hit_time"]
	if(hit_at && hit_at >= stepped_at)
		return
	SEND_SIGNAL(source, COMSIG_LIVING_NPC_BARK, NPC_BARK_DODGED_SHOT, shooter_ref.resolve())

/datum/component/ranged_evade/proc/windup_bark(mob/living/shooter)
	var/datum/action/cooldown/spell/spell = shooter.channeling_spell
	if(!spell)
		return NPC_BARK_SAW_ARCHER
	if(ispath(spell.associated_skill, /datum/skill/magic/holy))
		return NPC_BARK_SAW_PRIEST
	return NPC_BARK_SAW_CASTER

/datum/component/ranged_evade/proc/evade_step(mob/living/source, turf/destination, atom/threat, lockout, face_back = TRUE)
	var/step_delay = source.npc_walk_step(destination)
	if(!step_delay)
		return 0
	COOLDOWN_START(src, sidestep_cooldown, max(lockout, step_delay))
	if(face_back)
		addtimer(CALLBACK(source, TYPE_PROC_REF(/atom, face_atom), threat), step_delay)
	return step_delay

/datum/component/ranged_evade/proc/find_evade_turf(mob/living/source, turf/origin, angle)
	var/along_x = sin(angle)
	var/along_y = cos(angle)
	var/clearance = 0.5 * (abs(along_x) + abs(along_y))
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

/datum/component/ranged_evade/proc/is_watching(mob/living/source, mob/living/shooter)
	var/datum/ai_controller/controller = source.ai_controller
	return controller.blackboard[BB_EVADE_SHOOTER] == shooter && world.time < controller.blackboard[BB_EVADE_UNTIL]

/datum/component/ranged_evade/proc/notice_chance(mob/living/source, mob/living/shooter)
	var/chance = RANGED_EVADE_NOTICE_BASE + (source.STAPER - AI_PER_BASELINE) * RANGED_EVADE_NOTICE_PER_STAT_POINT
	var/facing = source.dir
	if(!(get_dir(source, shooter) in list(facing, turn(facing, 45), turn(facing, -45))))
		chance -= RANGED_EVADE_NOTICE_PERIPHERAL
	var/list/aggro_table = source.ai_controller.blackboard[BB_MOB_AGGRO_TABLE]
	if(length(aggro_table))
		for(var/mob/enemy as anything in aggro_table)
			if(enemy != shooter && !QDELETED(enemy) && enemy.stat != DEAD)
				chance -= RANGED_EVADE_NOTICE_PER_ENEMY
	return clamp(chance, RANGED_EVADE_NOTICE_MIN, RANGED_EVADE_NOTICE_MAX)

/datum/component/ranged_evade/proc/reaction_time(mob/living/source)
	return max(RANGED_NPC_REACTION_TIME_MIN, RANGED_NPC_REACTION_TIME_BASE - round((source.STAPER + source.STAINT) / RANGED_NPC_REACTION_PER_STAT_POINT)) + rand(0, RANGED_NPC_REACTION_JITTER)

/datum/component/ranged_evade/proc/evasion_blocker(mob/living/source, mob/living/shooter)
	var/blocker = body_blocker(source)
	if(blocker)
		return blocker
	blocker = perception_blocker(source, shooter)
	if(blocker)
		return blocker
	if(!is_enemy(source, shooter))
		return "not an enemy"
	return melee_blocker(source)

/datum/component/ranged_evade/proc/action_blocker(mob/living/source, mob/living/shooter)
	var/blocker = body_blocker(source)
	if(blocker)
		return blocker
	if(!is_enemy(source, shooter))
		return "not an enemy"
	return melee_blocker(source)

/datum/component/ranged_evade/proc/perception_blocker(mob/living/source, mob/living/shooter)
	if(!source.ai_controller || source.client || source.stat != CONSCIOUS)
		return "inactive"
	if(shooter == source)
		return "self"
	if(shooter.InCone(source, turn(source.dir, 180)) || !can_see(source, shooter, RANGED_EVADE_NOTICE_RANGE))
		return "out of sight"
	if(!source.npc_detect_sneak(shooter))
		return "shooter hidden"
	return null

/datum/component/ranged_evade/proc/is_enemy(mob/living/source, mob/living/shooter)
	var/datum/ai_controller/controller = source.ai_controller
	var/list/aggro_table = controller.blackboard[BB_MOB_AGGRO_TABLE]
	return shooter == controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET] || (aggro_table && aggro_table[shooter])

/datum/component/ranged_evade/proc/is_hostile(mob/living/source, mob/living/shooter)
	var/datum/targetting_datum/targetting = source.ai_controller.blackboard[BB_TARGETTING_DATUM]
	return targetting?.can_attack(source, shooter)

/datum/component/ranged_evade/proc/melee_blocker(mob/living/source)
	var/atom/current_target = source.ai_controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(current_target && source.Adjacent(current_target))
		return "in melee"
	return null

/datum/component/ranged_evade/proc/body_blocker(mob/living/source)
	var/datum/ai_controller/controller = source.ai_controller
	if(!controller || source.client || source.stat != CONSCIOUS)
		return "inactive"
	if(source.channeling_spell)
		return "casting"
	if(world.time < controller.blackboard[BB_NPC_INPUT_FREE_AT] || world.time < controller.blackboard[BB_ABILITY_COMMITTED_UNTIL])
		return "mid action"
	if(world.time < controller.blackboard[BB_THROW_WINDUP_UNTIL] || world.time < controller.blackboard[BB_ARCHER_NPC_AIM_RELEASE])
		return "own windup"
	if(!controller.can_move() || source.pulledby || source.pulling || !(source.mobility_flags & MOBILITY_STAND))
		return "can't move"
	return null
