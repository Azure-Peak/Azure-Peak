/// Keeps the parent within the distance of its owner as naturally as possible,
/// but teleporting if necessary.
/datum/component/leash
	/// The owner of the leash. If this is qdeleted, the leash is as well.
	var/atom/movable/owner

	/// The maximum distance you can move from your owner
	var/distance

	/// The object type to create on the old turf when forcibly teleporting out
	var/force_teleport_out_effect

	/// The object type to create on the new turf when forcibly teleporting out
	var/force_teleport_in_effect

	var/beam_icon_state
	var/beam_icon
	var/beam_color
	var/snap_distance
	var/force_teleports
	var/datum/callback/break_callback
	var/duration
	var/tight = FALSE

	var/list/beams = list()

	VAR_PRIVATE
		// Pathfinding can yield, so only move us closer if this is the best one
		current_path_tick = 0
		last_completed_path_tick = 0

		performing_path_move = FALSE

/datum/component/leash/Initialize(
	atom/movable/owner,
	distance = 3,
	force_teleport_out_effect,
	force_teleport_in_effect,
	beam_icon_state,
	beam_icon,
	force_teleports = TRUE,
	break_callback,
	duration,
	beam_color,
	snap_distance,
)
	. = ..()

	if (!ismovable(parent))
		stack_trace("Parent must be a movable")
		return COMPONENT_INCOMPATIBLE

	if (!ismovable(owner))
		stack_trace("[owner] (owner) is not a movable")
		return COMPONENT_INCOMPATIBLE

	if (!isnum(distance))
		stack_trace("[distance] (distance) must be a number")
		return COMPONENT_INCOMPATIBLE

	if (!isnull(force_teleport_out_effect) && !ispath(force_teleport_out_effect))
		stack_trace("force_teleport_out_effect must be null or a path, not [force_teleport_out_effect]")
		return COMPONENT_INCOMPATIBLE

	if (!isnull(force_teleport_in_effect) && !ispath(force_teleport_in_effect))
		stack_trace("force_teleport_in_effect must be null or a path, not [force_teleport_in_effect]")
		return COMPONENT_INCOMPATIBLE

	src.owner = owner
	src.distance = distance
	src.force_teleport_out_effect = force_teleport_out_effect
	src.force_teleport_in_effect = force_teleport_in_effect
	src.beam_icon_state = beam_icon_state
	src.beam_icon = beam_icon
	src.beam_color = beam_color
	src.snap_distance = snap_distance
	src.force_teleports = force_teleports
	src.break_callback = break_callback
	src.duration = duration

	RegisterSignal(owner, COMSIG_QDELETING, PROC_REF(remove_leash))

	var/static/list/container_connections = list(
		COMSIG_MOVABLE_MOVED = PROC_REF(on_moved),
	)

	AddComponent(/datum/component/connect_containers, owner, container_connections)
	RegisterSignal(owner, COMSIG_MOVABLE_MOVED, PROC_REF(on_moved))
	RegisterSignal(parent, COMSIG_MOVABLE_MOVED, PROC_REF(on_moved))
	RegisterSignal(parent, COMSIG_MOVABLE_PRE_MOVE, PROC_REF(on_parent_pre_move))

	if(isnum(duration) && duration > 0)
		addtimer(CALLBACK(src, PROC_REF(remove_leash)), duration)

	check_distance()

/datum/component/leash/UnregisterFromParent()
	. = ..()
	UnregisterSignal(parent, COMSIG_MOVABLE_MOVED, COMSIG_MOVABLE_PRE_MOVE)
	UnregisterSignal(owner, COMSIG_MOVABLE_MOVED)

/datum/component/leash/Destroy()
	owner = null
	break_callback = null
	QDEL_LIST(beams)
	return ..()

/datum/component/leash/proc/set_distance(distance)
	ASSERT(isnum(distance))
	src.distance = distance
	check_distance()

/datum/component/leash/proc/remove_leash()
	SIGNAL_HANDLER
	PRIVATE_PROC(TRUE)

	if(break_callback)
		break_callback.InvokeAsync()

	qdel(src)

/datum/component/leash/proc/on_moved(atom/movable/source)
	SIGNAL_HANDLER
	PRIVATE_PROC(TRUE)

	check_distance()

/datum/component/leash/proc/on_parent_pre_move(atom/movable/source, atom/new_location)
	SIGNAL_HANDLER
	PRIVATE_PROC(TRUE)

	if (performing_path_move)
		return NONE

	if (tight)
		if (source.throwing || source.pulledby)
			return NONE
		return COMPONENT_MOVABLE_BLOCK_PRE_MOVE

	var/new_distance = distance_to_owner(new_location)
	if (new_distance <= distance || new_distance <= distance_to_owner(source))
		return NONE

	if(ismob(source))
		to_chat(source, span_warning("Too far!"))

	return COMPONENT_MOVABLE_BLOCK_PRE_MOVE

/datum/component/leash/proc/check_distance()
	set waitfor = FALSE
	PRIVATE_PROC(TRUE)

	if (QDELETED(src))
		return

	if (beam_icon && beam_icon_state)
		var/list/true_path = get_path_to(parent, get_turf(owner), TYPE_PROC_REF(/turf, Heuristic_cardinal_3d), 33, 250, 1, TYPE_PROC_REF(/turf, reachableTurftest_ignoring_mobs))
		if (QDELETED(src))
			return
		true_path |= list(get_turf(owner))
		redraw_beams(true_path)

	if (performing_path_move || within_reach())
		return

	var/atom/movable/atom_parent = parent
	if (isnull(owner.loc))
		atom_parent.moveToNullspace() // If our parent is in nullspace I guess we gotta go there too
		return
	if (isnull(atom_parent.loc))
		force_teleport_back("in nullspace") // If we're in nullspace, get outta there
		return

	SEND_SIGNAL(parent, COMSIG_LEASH_PATH_STARTED)

	current_path_tick += 1
	var/our_path_tick = current_path_tick

	var/turf/parent_turf = get_turf(parent)
	var/turf/owner_turf = get_turf(owner)
	var/same_level = parent_turf && owner_turf && parent_turf.z == owner_turf.z
	var/list/path = get_path_to(parent, get_turf(owner), TYPE_PROC_REF(/turf, Heuristic_cardinal_3d), mintargetdist = same_level ? distance : null, adjacent = TYPE_PROC_REF(/turf, reachableTurftest_ignoring_mobs))
	if (!same_level && length(path))
		path.len--

	if (QDELETED(src) || last_completed_path_tick > our_path_tick)
		return

	last_completed_path_tick = our_path_tick

	commit_path(path)

/datum/component/leash/proc/commit_path(list/turf/path)
	PRIVATE_PROC(TRUE)

	performing_path_move = TRUE

	var/atom/movable/movable_parent = parent

	for (var/turf/to_move as anything in path)
		// Could be an older path, don't make us teleport back
		if (to_move == movable_parent.loc)
			continue

		if (to_move.z != movable_parent.z)
			if (!take_stairs(to_move))
				path_failed("bad path step")
				performing_path_move = FALSE
				return
			continue

		if (!to_move.Adjacent(parent))
			continue

		if (!movable_parent.Move(to_move))
			path_failed("bad path step")
			performing_path_move = FALSE
			return

	if (!within_reach())
		path_failed("incomplete path")
		if (QDELETED(src))
			return

	performing_path_move = FALSE
	SEND_SIGNAL(parent, COMSIG_LEASH_PATH_COMPLETE)

/datum/component/leash/proc/pull_to(turf/destination)
	var/atom/movable/movable_parent = parent
	if (performing_path_move || !destination || movable_parent.loc == destination)
		return FALSE
	if (movable_parent.z != destination.z || !destination.Adjacent(movable_parent))
		return FALSE
	performing_path_move = TRUE
	. = movable_parent.Move(destination)
	performing_path_move = FALSE

/datum/component/leash/proc/distance_to_owner(atom/from)
	var/turf/here = get_turf(from)
	var/turf/there = get_turf(owner)
	if (!here || !there)
		return INFINITY
	if (here.z == there.z)
		return get_dist(here, there)
	return max(abs(here.x - there.x), abs(here.y - there.y)) + abs(here.z - there.z)

/datum/component/leash/proc/within_reach()
	var/turf/here = get_turf(parent)
	var/turf/there = get_turf(owner)
	if (!here || !there || here.z != there.z)
		return FALSE
	return get_dist(here, there) <= distance

/datum/component/leash/proc/take_stairs(turf/destination)
	PRIVATE_PROC(TRUE)

	var/atom/movable/movable_parent = parent
	var/obj/structure/stairs/stairs = locate() in movable_parent.loc
	if (!stairs)
		return FALSE
	if (stairs.get_target_loc(stairs.dir) != destination && stairs.get_target_loc(REVERSE_DIR(stairs.dir)) != destination)
		return FALSE
	movable_travel_z_level(movable_parent, destination)
	return movable_parent.loc == destination

/datum/component/leash/proc/path_failed(reason)
	PRIVATE_PROC(TRUE)

	if (snap_distance && distance_to_owner(parent) <= snap_distance)
		addtimer(CALLBACK(src, PROC_REF(check_distance)), LEASH_RETRY_DELAY, TIMER_UNIQUE | TIMER_OVERRIDE)
		return

	force_teleport_back(reason)

/datum/component/leash/proc/force_teleport_back(reason)
	PRIVATE_PROC(TRUE)

	if(!force_teleports)
		if(break_callback)
			break_callback.Invoke()
		qdel(src)
		return

	var/atom/movable/movable_parent = parent

	SSblackbox.record_feedback("tally", "leash_force_teleport_back", 1, reason)

	if (force_teleport_out_effect)
		new force_teleport_out_effect(movable_parent.loc)

	movable_parent.forceMove(get_turf(owner))

	if (force_teleport_in_effect)
		new force_teleport_in_effect(movable_parent.loc)

	SEND_SIGNAL(parent, COMSIG_LEASH_FORCE_TELEPORT)

/datum/component/leash/proc/redraw_beams(list/path)
	for(var/datum/beam/beam as anything in beams)
		beams -= beam
		qdel(beam)

	var/atom/movable/movable_parent = parent
	if(!length(path))
		return
	var/turf/first_turf = path[1]
	var/atom/new_host = movable_parent

	var/normal_direction = get_dir(movable_parent, first_turf) // we want to follow 1 dir until it turns and follow that way
	var/dist = length(path)
	for(var/turf/to_move as anything in path)
		dist--
		if(dist == 0)
			beams += new_host.Beam(to_move, beam_icon_state, beam_icon, time = INFINITY, beam_color = beam_color, emissive = FALSE, beam_plane = GAME_PLANE_FOV_HIDDEN)
			normal_direction = get_dir(new_host, to_move)
			new_host = to_move

		else if((get_dir(new_host, to_move) == normal_direction))
			continue

		beams += new_host.Beam(to_move, beam_icon_state, beam_icon, time = INFINITY, beam_color = beam_color, emissive = FALSE, beam_plane = GAME_PLANE_FOV_HIDDEN)
		normal_direction = get_dir(new_host, to_move)
		new_host = to_move
