/**
 * ### Projectile spells
 *
 * Spells that fire a projectile on cast — either at a clicked target
 * (click_to_activate = TRUE) or in the caster's facing direction.
 *
 * Supports firing multiple projectiles per cast via projectiles_per_fire.
 * The iteration index is passed to ready_projectile() so subtypes can
 * apply spread angles (see Stygian Efflorescence for a shotgun pattern).
 *
 * Supports arc mode toggle via projectile_type_arc.
 */
/datum/action/cooldown/spell/projectile
	abstract_type = /datum/action/cooldown/spell/projectile
	self_cast_possible = FALSE
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC
	allow_cross_z = TRUE // Projectiles may cross Z-levels, normally.
	is_ranged_attack = TRUE

	/// What projectile we create when we shoot our spell.
	var/obj/projectile/projectile_type = /obj/projectile/magic/teleport
	/// Optional arc mode projectile variant. If set, spell supports arc mode toggle.
	var/obj/projectile/projectile_type_arc
	/// How many projectiles we fire per cast. Each gets ready_projectile() called with an iteration index.
	var/projectiles_per_fire = 1
	/// Whether this spell is currently set to fire in arc mode.
	var/arc_mode = FALSE
	/// If TRUE, a non-click (facing-direction) cast snaps the aim to the nearest cardinal direction.
	var/cardinal_aim = FALSE
	/// Where the target was when the spell was cast. Used for NPC lead aiming.
	var/turf/aim_locked_turf

/datum/action/cooldown/spell/projectile/generate_wiki_html(mob/user)
	if(!displayed_damage && projectile_type)
		displayed_damage = initial(projectile_type.damage)
	return ..()

/datum/action/cooldown/spell/projectile/set_ai_aim_lock(turf/locked_turf)
	aim_locked_turf = locked_turf

/datum/action/cooldown/spell/projectile/can_use(atom/target)
	. = ..()
	if(!. || !npc_controlled() || !isliving(owner))
		return .
	if(npc_line_obstructed(target))
		return FALSE
	return !npc_line_blocked(target) || npc_can_fire_past_allies()

/datum/action/cooldown/spell/projectile/proc/npc_can_fire_past_allies()
	return !!projectile_type_arc

/datum/action/cooldown/spell/projectile/npc_cast_target(atom/target)
	if(projectile_type_arc)
		arc_mode = npc_line_blocked(target)
	return target

/datum/action/cooldown/spell/projectile/ai_commit_time()
	return charge_required ? charge_time : 0

/// cast_on is the turf or atom we're firing at.
/datum/action/cooldown/spell/projectile/cast(atom/cast_on)
	. = ..()
	if(!isturf(owner.loc))
		return FALSE

	var/atom/target = cast_on
	if(!click_to_activate && (QDELETED(cast_on) || cast_on == owner))
		var/aim_dir = cardinal_aim ? angle2dir_cardinal(dir2angle(owner.dir)) : owner.dir
		target = get_ranged_target_turf(owner, aim_dir, cast_range)
	else if(aim_locked_turf && isliving(owner))
		var/mob/living/caster = owner
		var/obj/projectile/active_type = active_projectile_type()
		var/datum/npc_tactics/tactics = caster.get_npc_tactics()
		target = caster.get_ranged_lead_turf(target, aim_locked_turf, initial(active_type.speed), caster.STAINT, tactics.spell_aim_error) || target

	fire_projectile(target)
	aim_locked_turf = null
	return TRUE

/datum/action/cooldown/spell/projectile/proc/active_projectile_type()
	return (arc_mode && projectile_type_arc) ? projectile_type_arc : projectile_type

/datum/action/cooldown/spell/projectile/can_cast_cross_z()
	var/obj/projectile/active_type = active_projectile_type()
	return ..() && initial(active_type.arcshot)

/// Fire the projectile(s) at the target.
/datum/action/cooldown/spell/projectile/proc/fire_projectile(atom/target)
	for(var/i in 1 to projectiles_per_fire)
		var/active_type = active_projectile_type()
		var/obj/projectile/to_fire = new active_type(owner.loc)
		ready_projectile(to_fire, target, owner, i)
		to_fire.fire()
	return TRUE

/// Configure the projectile before firing. Override for spell-specific setup (e.g., spread angles).
/// iteration is the 1-indexed projectile number within this volley.
/datum/action/cooldown/spell/projectile/proc/ready_projectile(obj/projectile/to_fire, atom/target, mob/user, iteration)
	to_fire.firer = user
	to_fire.fired_from = get_turf(user)
	to_fire.def_zone = user.zone_selected
	to_fire.source_spell = src

	// Propagate spell impact intensity to the projectile
	if(istype(to_fire, /obj/projectile/magic))
		var/obj/projectile/magic/M = to_fire
		M.spell_impact_intensity = spell_impact_intensity

	// Accuracy from PER and skill, matching the old proc_holder system
	if(isliving(user))
		var/mob/living/L = user
		L.apply_spell_accuracy(to_fire)

	to_fire.preparePixelProjectile(target, user)

	// Register hit signal so the spell knows when the projectile connects
	RegisterSignal(to_fire, COMSIG_PROJECTILE_SELF_ON_HIT, PROC_REF(on_cast_hit))

/// Signal handler for when our projectile hits something.
/datum/action/cooldown/spell/projectile/proc/on_cast_hit(atom/source, mob/firer, atom/hit, angle)
	SIGNAL_HANDLER

	SEND_SIGNAL(src, COMSIG_SPELL_PROJECTILE_HIT, hit, firer, source)

/// Toggle arc mode on this spell. Only works if projectile_type_arc is set.
/datum/action/cooldown/spell/projectile/proc/toggle_arc_mode(mob/user)
	if(!projectile_type_arc)
		to_chat(user, span_warning("[name] cannot be arced."))
		return
	arc_mode = !arc_mode
	if(arc_mode)
		to_chat(user, span_notice("[name] arc mode enabled - aim above or below to lob the shot across elevations."))
	else
		to_chat(user, span_notice("[name] arc mode disabled."))
	update_arc_maptext()

/// Updates the ARC maptext indicator on the spell's action button.
/datum/action/cooldown/spell/projectile/proc/update_arc_maptext()
	for(var/datum/hud/hud as anything in viewers)
		var/atom/movable/screen/movable/action_button/B = viewers[hud]
		var/atom/movable/screen/arc_maptext_holder/arc_holder
		for(var/atom/movable/screen/arc_maptext_holder/existing in B.vis_contents)
			arc_holder = existing
			break
		if(!arc_holder)
			arc_holder = new(B)
			B.vis_contents.Add(arc_holder)
		if(arc_mode)
			arc_holder.maptext = MAPTEXT("ARC")
			arc_holder.color = "#00ccff"
		else
			arc_holder.maptext = null

/datum/action/cooldown/spell/projectile/get_spell_statistics(mob/living/user)
	if(LAZYLEN(modes) && modes[current_mode]["ground"])
		return ..(user)
	var/list/stats = ..(user)
	// Replace cast range with projectile range
	for(var/i in stats)
		if(findtext(i, "Range:"))
			stats -= i
			break
	var/proj_range = initial(projectile_type.range)
	if(proj_range)
		stats.Insert(1, span_info("Projectile range: [proj_range] tiles"))
	// Auto-display projectile damage
	var/proj_damage = initial(projectile_type.damage)
	if(proj_damage > 0)
		var/follow_damage = initial(projectile_type.reduced_damage)
		if(projectiles_per_fire > 1 && follow_damage)
			stats += span_info("Damage: [proj_damage], then [follow_damage] x[projectiles_per_fire - 1]")
		else if(projectiles_per_fire > 1)
			stats += span_info("Damage: [proj_damage] x[projectiles_per_fire]")
		else
			stats += span_info("Damage: [proj_damage]")
	if(projectile_type_arc)
		stats += span_info("Arc Mode (toggle with Shift+G): lobs the shot across elevations - aim at a target a level above or below, or at an opening over them.")
	return stats

/datum/action/cooldown/spell/projectile/apply_mode()
	..()
	if(!LAZYLEN(modes))
		return
	var/list/mode = modes[current_mode]
	projectile_type = (mode["proj"] || projectile_type)
	projectile_type_arc = (mode["proj_arc"] || projectile_type_arc)
	projectiles_per_fire = (("per_fire" in mode) ? mode["per_fire"] : projectiles_per_fire)
	arc_mode = (("arc" in mode) ? mode["arc"] : arc_mode)
