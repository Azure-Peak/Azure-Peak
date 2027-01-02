/datum/component/ranged_evade
	var/escaping_zone = FALSE
	var/telegraph_check_pending = FALSE
	var/telegraph_read_until = 0
	var/telegraph_committed = FALSE
	var/telegraph_escapes_left = 0
	var/telegraph_balk_until = 0
	var/datum/weakref/last_shooter_ref
	var/last_shot_at = 0
	var/list/volley_lines
	COOLDOWN_DECLARE(sidestep_cooldown)

/datum/component/ranged_evade/Initialize()
	if(!isliving(parent))
		return COMPONENT_INCOMPATIBLE

/datum/component/ranged_evade/RegisterWithParent()
	RegisterSignal(parent, COMSIG_LIVING_RANGED_WINDUP_SEEN, PROC_REF(on_windup_seen))
	RegisterSignal(parent, COMSIG_LIVING_PROJECTILE_INCOMING, PROC_REF(on_projectile_incoming))
	RegisterSignal(parent, COMSIG_LIVING_TELEGRAPH_UNDER, PROC_REF(on_telegraph_under))
	RegisterSignal(parent, COMSIG_LIVING_HAZARD_UNDER, PROC_REF(on_hazard_under))

/datum/component/ranged_evade/UnregisterFromParent()
	UnregisterSignal(parent, list(COMSIG_LIVING_RANGED_WINDUP_SEEN, COMSIG_LIVING_PROJECTILE_INCOMING, COMSIG_LIVING_TELEGRAPH_UNDER, COMSIG_LIVING_HAZARD_UNDER))

/datum/component/ranged_evade/proc/on_hazard_under(mob/living/source, list/zone)
	SIGNAL_HANDLER
	if(escaping_zone || !source.npc_evades())
		return
	var/blocker = body_blocker(source)
	if(blocker)
		AI_THINK(source, "EVADE: standing in a live hazard, can't move ([blocker])")
		return
	escaping_zone = TRUE
	var/react_in = reaction_time(source)
	AI_THINK(source, "EVADE: standing in a live hazard, moving in [react_in * 0.1]s")
	addtimer(CALLBACK(src, PROC_REF(escape_zone), RANGED_EVADE_TELEGRAPH_ESCAPE_STEPS, zone.Copy()), react_in)

/datum/component/ranged_evade/proc/on_telegraph_under(mob/living/source, obj/effect/temp_visual/telegraph/telegraph)
	SIGNAL_HANDLER
	var/datum/ai_controller/controller = source.ai_controller
	if(telegraph_check_pending || escaping_zone || !controller || source.client || !source.npc_evades())
		return
	if(!read_telegraph(source))
		return
	notice_telegraph()

/datum/component/ranged_evade/proc/read_telegraph(mob/living/source)
	if(world.time < telegraph_read_until)
		return !telegraph_committed
	telegraph_read_until = world.time + RANGED_EVADE_TELEGRAPH_READ_TIME
	telegraph_balk_until = 0
	var/commit_chance = RANGED_EVADE_TELEGRAPH_COMMIT_CHANCE + (melee_blocker(source) ? RANGED_EVADE_TELEGRAPH_COMMIT_MELEE : 0)
	telegraph_committed = prob(commit_chance)
	var/datum/npc_tactics/tactics = source.get_npc_tactics()
	telegraph_escapes_left = telegraph_committed ? 0 : tactics.telegraph_escapes
	if(telegraph_committed)
		AI_THINK(source, "EVADE: pushing through the telegraph ([commit_chance]%)")
	else
		AI_THINK(source, "EVADE: wary of the telegraph")
	return !telegraph_committed

/datum/component/ranged_evade/proc/balks_at_telegraph(mob/living/source)
	if(!read_telegraph(source))
		return FALSE
	if(!telegraph_balk_until)
		telegraph_balk_until = world.time + RANGED_EVADE_TELEGRAPH_BALK + rand(0, RANGED_NPC_REACTION_JITTER)
		AI_THINK(source, "EVADE: balking at the telegraph's edge")
	return world.time < telegraph_balk_until

/datum/component/ranged_evade/proc/notice_telegraph()
	var/mob/living/source = parent
	telegraph_check_pending = FALSE
	if(!in_danger(get_turf(source)))
		return
	if(telegraph_escapes_left <= 0)
		AI_THINK(source, "EVADE: caught in the telegraph, no escape left")
		return
	if(!escaping_zone)
		var/blocker = body_blocker(source)
		if(!blocker)
			escaping_zone = TRUE
			telegraph_escapes_left--
			var/react_in = reaction_time(source)
			AI_THINK(source, "EVADE: standing in a telegraph, moving in [react_in * 0.1]s")
			addtimer(CALLBACK(src, PROC_REF(escape_zone), RANGED_EVADE_TELEGRAPH_ESCAPE_STEPS), react_in)
			return
		AI_THINK(source, "EVADE: can't leave the telegraph yet ([blocker])")
	telegraph_check_pending = TRUE
	addtimer(CALLBACK(src, PROC_REF(notice_telegraph)), RANGED_EVADE_TELEGRAPH_RENOTICE)

/datum/component/ranged_evade/proc/mistake_chance(mob/living/source)
	var/datum/npc_tactics/tactics = source.get_npc_tactics()
	var/chance = tactics.evade_mistake_chance
	chance += max(0, count_enemies(source) - 1) * RANGED_EVADE_MISTAKE_PER_ENEMY
	if(melee_blocker(source))
		chance += RANGED_EVADE_MISTAKE_MELEE
	return clamp(chance, RANGED_EVADE_MISTAKE_MIN, RANGED_EVADE_MISTAKE_MAX)

/datum/component/ranged_evade/proc/random_evade_step(mob/living/source)
	var/list/open = list()
	for(var/step_dir in GLOB.cardinals)
		var/turf/candidate = get_step(source, step_dir)
		if(source.check_evade_turf(candidate))
			open += candidate
	if(!length(open))
		return null
	return pick(open)

/datum/component/ranged_evade/proc/escape_zone(steps_left, list/zone, lockout = 0)
	var/mob/living/source = parent
	source.ai_controller?.set_blackboard_key(BB_EVADE_ESCAPING, TRUE)
	if(!in_danger(get_turf(source), zone))
		finish_zone_escape(source, "clear of the danger zone")
		return
	var/blocker = body_blocker(source)
	if(blocker)
		finish_zone_escape(source, "stuck in the danger zone ([blocker])")
		return
	if(steps_left <= 0)
		finish_zone_escape(source, "ran out of steps in the danger zone")
		return
	var/turf/next_step
	if(prob(mistake_chance(source)))
		if(prob(RANGED_EVADE_MISTAKE_HESITATE_SHARE))
			AI_THINK(source, "EVADE: hesitated in the danger zone")
			addtimer(CALLBACK(src, PROC_REF(escape_zone), steps_left - 1, zone, lockout), RANGED_EVADE_HESITATION)
			return
		next_step = random_evade_step(source)
		AI_THINK(source, "EVADE: picked a direction in a panic")
	if(!next_step)
		next_step = find_zone_escape(source, zone)
	if(!next_step)
		finish_zone_escape(source, "no safe way out of the danger zone")
		return
	var/step_delay = evade_step(source, next_step, null, lockout, face_back = FALSE)
	if(!step_delay)
		finish_zone_escape(source, "couldn't step out of the danger zone")
		return
	AI_THINK(source, "EVADE: stepping out of the danger zone")
	addtimer(CALLBACK(src, PROC_REF(escape_zone), steps_left - 1, zone, lockout), step_delay)

/datum/component/ranged_evade/proc/finish_zone_escape(mob/living/source, outcome)
	escaping_zone = FALSE
	AI_THINK(source, "EVADE: [outcome]")
	var/datum/ai_controller/controller = source.ai_controller
	if(!controller)
		return
	controller.clear_blackboard_key(BB_EVADE_ESCAPING)
	var/atom/current_target = controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(current_target)
		source.face_atom(current_target)

/datum/component/ranged_evade/proc/find_zone_escape(mob/living/source, list/zone)
	var/turf/start = get_turf(source)
	var/list/came_from = list()
	came_from[start] = start
	var/list/frontier = list(start)
	for(var/depth in 1 to RANGED_EVADE_TELEGRAPH_ESCAPE_STEPS)
		var/list/next_frontier = list()
		for(var/turf/current as anything in shuffle(frontier))
			for(var/step_dir in shuffle(GLOB.cardinals))
				var/turf/candidate = get_step(current, step_dir)
				if(!candidate || came_from[candidate] || !source.check_evade_turf(candidate))
					continue
				came_from[candidate] = current
				if(!in_danger(candidate, zone))
					while(came_from[candidate] != start)
						candidate = came_from[candidate]
					return candidate
				next_frontier += candidate
		frontier = next_frontier
	return null

/datum/component/ranged_evade/proc/in_danger(turf/check_turf, list/zone)
	if(!check_turf)
		return FALSE
	if(zone)
		return (check_turf in zone)
	return !!(locate(/obj/effect/temp_visual/telegraph) in check_turf)

/datum/component/ranged_evade/proc/flee_landing(datum/weakref/shooter_ref, list/zone)
	var/mob/living/source = parent
	var/mob/living/shooter = shooter_ref.resolve()
	if(QDELETED(shooter) || escaping_zone)
		return
	var/blocker = evasion_blocker(source, shooter)
	if(blocker)
		AI_THINK(source, "EVADE: couldn't leave the landing zone ([blocker])")
		return
	if(!COOLDOWN_FINISHED(src, sidestep_cooldown))
		AI_THINK(source, "EVADE: couldn't leave the landing zone (on cooldown)")
		return
	escaping_zone = TRUE
	escape_zone(RANGED_EVADE_TELEGRAPH_ESCAPE_STEPS, zone, RANGED_EVADE_SIDESTEP_COOLDOWN)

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
	if(!reaction_mult || !source.npc_evades() || !prob(RANGED_EVADE_JUKE_CHANCE / reaction_mult))
		AI_THINK(source, "EVADE: saw [shooter]'s windup ([windup * 0.1]s), charging on")
		return
	var/juke_in = reaction_time(source)
	AI_THINK(source, "EVADE: saw [shooter]'s windup ([windup * 0.1]s), juking in [juke_in * 0.1]s")
	addtimer(CALLBACK(src, PROC_REF(juke), WEAKREF(shooter)), juke_in)

/datum/component/ranged_evade/proc/juke(datum/weakref/shooter_ref)
	var/mob/living/source = parent
	var/mob/living/shooter = shooter_ref.resolve()
	if(QDELETED(shooter) || escaping_zone)
		return
	var/blocker = evasion_blocker(source, shooter)
	if(blocker)
		AI_THINK(source, "EVADE: dropped the juke ([blocker])")
		return
	if(!COOLDOWN_FINISHED(src, sidestep_cooldown))
		AI_THINK(source, "EVADE: dropped the juke (on cooldown)")
		return
	var/turf/destination = find_evade_turf(source, list(list(get_turf(shooter), Get_Angle(shooter, source))))
	if(!destination || !evade_step(source, destination, shooter, RANGED_EVADE_SIDESTEP_COOLDOWN))
		AI_THINK(source, "EVADE: nowhere to juke")
		return
	AI_THINK(source, "EVADE: juked [shooter]'s cast")

/datum/component/ranged_evade/proc/on_projectile_incoming(mob/living/source, obj/projectile/incoming)
	SIGNAL_HANDLER
	var/mob/living/shooter = incoming.firer
	if(!isliving(shooter) || !source.npc_evades())
		return
	var/same_volley = (last_shot_at == world.time && last_shooter_ref?.resolve() == shooter)
	last_shooter_ref = WEAKREF(shooter)
	last_shot_at = world.time
	if(same_volley)
		if(volley_lines)
			volley_lines += list(list(get_turf(incoming), incoming.Angle))
		return
	volley_lines = null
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
	var/list/blast_turfs = incoming.landing_blast_turfs()
	if(blast_turfs)
		addtimer(CALLBACK(src, PROC_REF(flee_landing), WEAKREF(shooter), blast_turfs), step_in)
		return
	volley_lines = list(list(get_turf(incoming), incoming.Angle))
	addtimer(CALLBACK(src, PROC_REF(sidestep_projectile), "[incoming]", WEAKREF(shooter), volley_lines, impact_in - step_in), step_in)

/datum/component/ranged_evade/proc/sidestep_projectile(incoming, datum/weakref/shooter_ref, list/lines, lands_in)
	var/mob/living/source = parent
	var/mob/living/shooter = shooter_ref.resolve()
	if(QDELETED(shooter))
		return
	var/blocker = evasion_blocker(source, shooter)
	if(blocker)
		AI_THINK(source, "EVADE: couldn't step from [incoming] ([blocker])")
		return
	if(!COOLDOWN_FINISHED(src, sidestep_cooldown))
		AI_THINK(source, "EVADE: couldn't step from [incoming] (on cooldown)")
		return
	var/turf/destination
	if(prob(mistake_chance(source)))
		destination = random_evade_step(source)
		AI_THINK(source, "EVADE: misjudged [incoming]'s line")
	else
		destination = find_evade_turf(source, lines)
	if(!destination)
		AI_THINK(source, "EVADE: no turf clear of [incoming] ([length(lines)] incoming)")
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
		if(istype(shooter.get_active_held_item(), /obj/item/gun) || istype(shooter.get_inactive_held_item(), /obj/item/gun))
			return NPC_BARK_SAW_ARCHER
		return NPC_BARK_SAW_CASTER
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

/datum/component/ranged_evade/proc/find_evade_turf(mob/living/source, list/lines)
	var/list/safe = list()
	for(var/step_dir in GLOB.cardinals)
		var/turf/candidate = get_step(source, step_dir)
		if(source.check_evade_turf(candidate) && clear_of_lines(candidate, lines))
			safe += candidate
	if(!length(safe))
		return null
	return pick(safe)

/datum/component/ranged_evade/proc/clear_of_lines(turf/candidate, list/lines)
	for(var/list/line as anything in lines)
		var/turf/origin = line[1]
		var/along_x = sin(line[2])
		var/along_y = cos(line[2])
		if(abs((candidate.x - origin.x) * along_y - (candidate.y - origin.y) * along_x) <= 0.5 * (abs(along_x) + abs(along_y)))
			return FALSE
	return TRUE

/datum/component/ranged_evade/proc/is_watching(mob/living/source, mob/living/shooter)
	var/datum/ai_controller/controller = source.ai_controller
	return controller.blackboard[BB_EVADE_SHOOTER] == shooter && world.time < controller.blackboard[BB_EVADE_UNTIL]

/datum/component/ranged_evade/proc/notice_chance(mob/living/source, mob/living/shooter)
	var/datum/npc_tactics/tactics = source.get_npc_tactics()
	var/chance = tactics.evade_notice_chance
	var/facing = source.dir
	if(!(get_dir(source, shooter) in list(facing, turn(facing, 45), turn(facing, -45))))
		chance -= RANGED_EVADE_NOTICE_PERIPHERAL
	chance -= count_enemies(source, shooter) * RANGED_EVADE_NOTICE_PER_ENEMY
	return clamp(chance, RANGED_EVADE_NOTICE_MIN, RANGED_EVADE_NOTICE_MAX)

/datum/component/ranged_evade/proc/count_enemies(mob/living/source, mob/living/except)
	. = 0
	var/list/aggro_table = source.ai_controller.blackboard[BB_MOB_AGGRO_TABLE]
	for(var/mob/enemy as anything in aggro_table)
		if(enemy != except && !QDELETED(enemy) && enemy.stat != DEAD)
			.++

/datum/component/ranged_evade/proc/reaction_time(mob/living/source)
	var/datum/npc_tactics/tactics = source.get_npc_tactics()
	return tactics.ranged_reaction + rand(0, RANGED_NPC_REACTION_JITTER)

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
