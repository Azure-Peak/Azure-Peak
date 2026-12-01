/datum/component/ranged_evasion
	COOLDOWN_DECLARE(evade_lockout)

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
	var/react_in = reaction_time(source) * reaction_mult
	if(react_in >= windup)
		AI_THINK(source, "EVADE: [shooter]'s [windup * 0.1]s windup is over before we read it ([react_in * 0.1]s)")
		return
	var/datum/ai_controller/controller = source.ai_controller
	controller.set_blackboard_key(BB_EVADE_SHOOTER, shooter)
	controller.set_blackboard_key(BB_EVADE_REACT_AT, world.time + react_in)
	controller.set_blackboard_key(BB_EVADE_UNTIL, world.time + windup + RANGED_EVADE_WINDOW_MARGIN)
	AI_THINK(source, "EVADE: saw [shooter] wind up for [windup * 0.1]s, reacting in [react_in * 0.1]s")

/datum/component/ranged_evasion/proc/on_projectile_incoming(mob/living/source, obj/projectile/incoming)
	SIGNAL_HANDLER
	var/mob/living/shooter = incoming.firer
	if(!isliving(shooter))
		return
	var/blocker = evasion_blocker(source, shooter)
	if(blocker)
		AI_THINK(source, "EVADE: ignored [incoming] ([blocker])")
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
		AI_THINK(source, "EVADE: couldn't step from [incoming] (already stepped)")
		return
	var/turf/destination = find_evade_turf(source, origin, angle)
	if(!destination)
		AI_THINK(source, "EVADE: nowhere off [incoming]'s line")
		return
	if(!ai_strafe_move(source.ai_controller, source, shooter, get_dir(source, destination)))
		return
	COOLDOWN_START(src, evade_lockout, source.ai_controller.movement_delay)
	AI_THINK(source, "EVADE: stepped off [incoming]'s line")

/datum/component/ranged_evasion/proc/find_evade_turf(mob/living/source, turf/origin, angle)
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

/datum/component/ranged_evasion/proc/reaction_time(mob/living/source)
	return max(RANGED_NPC_REACTION_TIME_MIN, RANGED_NPC_REACTION_TIME_BASE - round((source.STAPER + source.STAINT) / RANGED_NPC_REACTION_PER_STAT_POINT))

/datum/component/ranged_evasion/proc/evasion_blocker(mob/living/source, mob/living/shooter)
	var/datum/ai_controller/controller = source.ai_controller
	if(!controller || source.client || source.stat != CONSCIOUS || shooter == source)
		return "inactive"
	if(!source.can_see_cone(shooter) || !can_see(source, shooter, RANGED_EVADE_NOTICE_RANGE))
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
	return null
