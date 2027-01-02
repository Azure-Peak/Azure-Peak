#define VOID_BEAM_SLOWDOWN_ID "void_beam_windup"
#define VOID_BEAM_CHANNEL_SLOWDOWN_ID "void_beam_channel"

/datum/action/cooldown/spell/void_beam
	button_icon = 'icons/mob/actions/mage_telomancy.dmi'
	name = "Void Beam"
	expose_caster_on_deflect = FALSE
	desc = "Fire a lance of raw arcyne force that exposes your foe and push them back. It is well telegraphed and does a decent amount of damage. In SPARK mode, hitting them with the center is stronger. In Channel mode, you first fire a strong beam and then keep up a weaker beam until you cancel, run out of energy or are struck."
	button_icon_state = "void_beam"
	sound = 'sound/magic/soulshot.ogg'
	spell_color = GLOW_COLOR_ARCANE
	glow_intensity = GLOW_INTENSITY_HIGH
	attunement_school = ASPECT_NAME_TELOMANCY

	click_to_activate = TRUE
	cast_range = 8

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_MAJOR_AOE

	invocations = list("Lancea Vacui!")
	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	weapon_cast_penalized = TRUE
	charge_time = CHARGETIME_POKE
	charge_swingdelay_type = SWINGDELAY_PENALTY
	hold_drain = 1
	charge_slowdown = CHARGING_SLOWDOWN_SMALL
	charge_sound = 'sound/magic/charging.ogg'
	cooldown_time = 20 SECONDS

	associated_skill = /datum/skill/magic/arcane
	spell_tier = 3
	spell_impact_intensity = SPELL_IMPACT_MEDIUM
	displayed_damage = SPELL_DMG(100)

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

	var/beam_range = 8
	var/beam_delay = 1.5 SECONDS
	var/beam_damage = SPELL_DMG(100)
	var/push_dist = 1
	var/expose_duration = 6 SECONDS
	var/beam_slowdown = 2
	var/beam_lanes = 1
	var/beam_side_damage = SPELL_DMG(75)
	var/beam_side_vulnerable = 3 SECONDS
	var/beam_aim_time = 1 SECONDS
	var/beam_visual = /obj/effect/temp_visual/void_beam
	var/beam_channel = FALSE
	var/beam_channel_tick = 0.5 SECONDS
	var/beam_channel_damage = SPELL_DMG(25)
	var/beam_channel_side_damage = SPELL_DMG(20)
	var/beam_channel_drain = 20
	var/beam_channel_structure_mult = 0.5
	var/beam_channel_slowdown = 5
	var/beam_channel_sound_every = 6
	var/beam_red_span = 30 SECONDS
	var/beam_busy = FALSE
	var/beam_released = FALSE
	var/beam_broken = FALSE
	var/beam_channel_cooldown = 0
	var/list/beam_segments
	modes = list(
		list("name" = "Single", "tag" = "BEAM", "lanes" = 1, "windup" = 1.5 SECONDS, "cost" = SPELLCOST_MAJOR_AOE, "cooldown" = 20 SECONDS, "invocation" = "Lancea Vacui!"),
		list("name" = "Master Spark", "tag" = "SPARK", "lanes" = 3, "windup" = 2 SECONDS, "cost" = SPELLCOST_SUPER_PROJECTILE, "cooldown" = 30 SECONDS, "invocation" = "Scintilla Magistra!"),
		list("name" = "Channel", "tag" = "CHAN", "lanes" = 1, "windup" = 1.5 SECONDS, "cost" = SPELLCOST_MAJOR_AOE, "cooldown" = 30 SECONDS, "invocation" = "Flumen Vacui!", "channel" = TRUE, "swingdelay" = SWINGDELAY_CANCEL),
	)

/datum/action/cooldown/spell/void_beam/mastery
	desc = "Fire a lance of raw arcyne force that exposes your foe and push them back. It is well telegraphed and does a decent amount of damage. In SPARK mode, hitting them with the center is stronger. In Channel mode, you first fire a strong beam and then keep up a weaker beam until you cancel, run out of energy or are struck. In Channeled Spark mode, you channel all three SPARK beams."

/datum/action/cooldown/spell/void_beam/mastery/New(Target)
	modes += list(list("name" = "Channeled Spark", "tag" = "CHSPARK", "lanes" = 3, "windup" = 2 SECONDS, "cost" = SPELLCOST_SUPER_PROJECTILE, "cooldown" = 30 SECONDS, "invocation" = "Signum Amoris: Scintilla Magistra!", "channel" = TRUE, "swingdelay" = SWINGDELAY_CANCEL, "drain" = 30))
	return ..()

/datum/action/cooldown/spell/void_beam/item
	desc = "Fire a lance of raw arcyne force that exposes your foe. It is well telegraphed and does a decent amount of damage."
	modes = null
	invocations = null
	invocation_type = INVOCATION_NONE
	attunement_school = null
	associated_skill = null
	associated_stat = null
	weapon_cast_penalized = FALSE
	ignore_armor_penalty = TRUE
	cooldown_time = ITEM_VOID_BEAM_COOLDOWN
	push_dist = 0

/datum/action/cooldown/spell/void_beam/item/fire_beams(mob/living/carbon/human/H, turf/origin, beam_dir, lanes)
	if(owner != H)
		return
	return ..()

/datum/action/cooldown/spell/void_beam/apply_mode()
	. = ..()
	if(!LAZYLEN(modes))
		return
	var/list/mode = modes[current_mode]
	beam_lanes = mode["lanes"] || 1
	beam_delay = mode["windup"] || initial(beam_delay)
	beam_channel = !!mode["channel"]
	beam_channel_drain = mode["drain"] || initial(beam_channel_drain)
	charge_swingdelay_type = mode["swingdelay"] || initial(charge_swingdelay_type)

/datum/action/cooldown/spell/void_beam/toggle_alt_mode(mob/user)
	if(LAZYLEN(modes) && (currently_charging || charged || beam_busy))
		user.balloon_alert(user, "Not while casting!")
		return TRUE
	return ..()

/datum/action/cooldown/spell/void_beam/before_cast(atom/cast_on)
	. = ..()
	if(beam_channel && !(. & SPELL_CANCEL_CAST))
		. |= SPELL_NO_IMMEDIATE_COOLDOWN

/datum/action/cooldown/spell/void_beam/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H) || !get_turf(H))
		return FALSE

	H.add_movespeed_modifier(VOID_BEAM_SLOWDOWN_ID, update = TRUE, priority = 100, multiplicative_slowdown = beam_slowdown, movetypes = GROUND)
	playsound(H, 'sound/magic/charging.ogg', 60, TRUE, channel = CHANNEL_CHARGED_SPELL)
	if(beam_channel)
		begin_channel_hold(H)
	INVOKE_ASYNC(src, PROC_REF(windup_and_fire), H, cast_on)
	return TRUE

/datum/action/cooldown/spell/void_beam/Trigger(trigger_flags, atom/target)
	if(beam_busy)
		beam_released = TRUE
		return TRUE
	return ..()

/datum/action/cooldown/spell/void_beam/start_casting(client/source, atom/_target, turf/location, control, params)
	if(!beam_busy)
		return ..()
	var/list/modifiers = params2list(params)
	if(LAZYACCESS(modifiers, BUTTON_CHANGED) != MIDDLE_CLICK)
		return
	beam_released = TRUE
	return COMPONENT_CLIENT_MOUSEDOWN_INTERCEPT

/datum/action/cooldown/spell/void_beam/InterceptClickOn(mob/living/clicker, list/modifiers, atom/click_target)
	if(beam_busy)
		if(istext(modifiers))
			modifiers = params2list(modifiers)
		if(LAZYACCESS(modifiers, MIDDLE_CLICK))
			return TRUE
	return ..()

/datum/action/cooldown/spell/void_beam/is_committed_channel()
	return beam_busy || ..()

/datum/action/cooldown/spell/void_beam/cancel_casting(voluntary = FALSE, cost_mult_override = 0)
	if(beam_busy && !currently_charging && !charged)
		beam_broken = TRUE
		return FALSE
	return ..()

/datum/action/cooldown/spell/void_beam/Destroy()
	if(beam_busy)
		end_channel(owner)
	return ..()

/datum/action/cooldown/spell/void_beam/proc/begin_channel_hold(mob/living/carbon/human/H)
	cancel_retrigger()
	beam_busy = TRUE
	beam_released = FALSE
	beam_broken = FALSE
	beam_channel_cooldown = get_adjusted_cooldown()
	H.channeling_spell = src
	H.AddElement(/datum/element/relay_attackers)
	RegisterSignals(H, list(COMSIG_ATOM_WAS_ATTACKED, COMSIG_MOB_KICKED_SUCCESSFUL, COMSIG_MOB_LOGOUT, COMSIG_MOB_DEATH), PROC_REF(break_channel), TRUE)
	RegisterSignals(H, list(COMSIG_MOB_SPELL_ACTIVATED, COMSIG_MOB_BEFORE_SPELL_CAST), PROC_REF(block_other_spells), TRUE)

/datum/action/cooldown/spell/void_beam/proc/break_channel(datum/source)
	SIGNAL_HANDLER
	beam_broken = TRUE

/datum/action/cooldown/spell/void_beam/proc/block_other_spells(mob/source, datum/action/cooldown/spell/spell)
	SIGNAL_HANDLER
	if(spell == src)
		return NONE
	source.balloon_alert(source, "Already channeling!")
	return SPELL_CANCEL_CAST

/datum/action/cooldown/spell/void_beam/proc/channel_broken(mob/living/carbon/human/H)
	if(beam_broken || owner != H)
		return TRUE
	if(H.IsParalyzed() || H.IsStun() || H.IsKnockdown() || H.IsUnconscious() || H.pulledby)
		return TRUE
	var/datum/status_effect/swingdelay/disrupt/SW = H.has_status_effect(/datum/status_effect/swingdelay/disrupt)
	return SW?.is_disrupted()

/datum/action/cooldown/spell/void_beam/proc/windup_and_fire(mob/living/carbon/human/H, atom/target)
	var/windup = beam_delay
	var/lanes = beam_lanes
	var/channel = beam_busy
	var/aim_time = min(beam_aim_time, windup)
	var/tracks_target = npc_controlled()
	H.changeNext_move(windup)
	if(channel)
		show_red_intent(H)
	else
		H.apply_status_effect(/datum/status_effect/swingdelay/penalty, windup + 2)
	var/list/warnings = list()
	var/beam_dir = cardinal_toward(get_turf(H), get_turf(target)) || nearest_cardinal(H.dir)
	if(H.dir != beam_dir)
		H.setDir(beam_dir)
	var/last_dir = null
	var/turf/last_origin = null
	var/locked = FALSE
	var/elapsed = 0
	while(elapsed < windup)
		if(QDELETED(H) || H.stat != CONSCIOUS || (channel && (beam_released || channel_broken(H))))
			finish_windup(H, warnings, locked)
			if(channel)
				end_channel(H)
			return
		var/turf/origin = get_turf(H)
		if(!locked)
			if(tracks_target)
				beam_dir = cardinal_toward(origin, get_turf(target)) || beam_dir
				if(H.dir != beam_dir)
					H.setDir(beam_dir)
			else
				beam_dir = nearest_cardinal(H.dir)
			locked = (elapsed >= aim_time)
		if(locked)
			hold_aim(H, beam_dir)
		if(beam_dir != last_dir || origin != last_origin)
			last_dir = beam_dir
			last_origin = origin
			redraw_warnings(build_beam_area(origin, beam_dir, lanes), warnings)
		sleep(2)
		elapsed += 2

	finish_windup(H, warnings, locked && !channel)
	if(QDELETED(H))
		if(channel)
			end_channel(H)
		return
	if(channel)
		channel_beam(H, beam_dir, lanes)
		return
	fire_beams(H, get_turf(H), beam_dir, lanes)

/datum/action/cooldown/spell/void_beam/proc/channel_beam(mob/living/carbon/human/H, beam_dir, lanes)
	if(!beam_busy)
		return
	H.add_movespeed_modifier(VOID_BEAM_CHANNEL_SLOWDOWN_ID, update = TRUE, priority = 100, multiplicative_slowdown = beam_channel_slowdown, movetypes = GROUND)
	fire_beams(H, get_turf(H), beam_dir, lanes)
	var/turf/last_origin = null
	var/list/lines = list()
	var/list/turf/zone = list()
	var/ticks = 0
	while(!QDELETED(src) && !QDELETED(H) && H.stat == CONSCIOUS && !beam_released)
		if(channel_broken(H))
			H.balloon_alert(H, "Channeling was interrupted!")
			break
		var/turf/origin = get_turf(H)
		if(!origin)
			break
		if(!check_resource_available(SPELL_COST_ENERGY, beam_channel_drain, FALSE))
			H.balloon_alert(H, "I cannot hold the spell any longer!")
			break
		apply_residual_focus(invoke_resource_cost(SPELL_COST_ENERGY, beam_channel_drain))
		hold_aim(H, beam_dir)
		keep_channel_intent(H)
		if(origin != last_origin)
			last_origin = origin
			lines = build_channel_lines(origin, beam_dir, lanes)
			zone = list()
			for(var/list/turf/line as anything in lines)
				zone += line
			draw_channel_segments(lines, beam_dir)
		warn_channel_occupants(H, zone)
		if(ticks)
			if(ticks % beam_channel_sound_every == 0)
				playsound(origin, 'sound/magic/obeliskbeam.ogg', 60, TRUE, 4)
			var/lane = 0
			for(var/list/turf/line as anything in lines)
				lane++
				void_beam_detonate(line, H, origin, beam_dir, (lane == 1) ? beam_channel_damage : beam_channel_side_damage, 0, 0, src, name, FALSE, TRUE, structure_mult = beam_channel_structure_mult)
		ticks++
		sleep(beam_channel_tick)
	end_channel(H)

/datum/action/cooldown/spell/void_beam/proc/build_channel_lines(turf/origin, beam_dir, lanes)
	. = list()
	. += list(build_beam_line(origin, beam_dir))
	if(lanes < 3)
		return
	for(var/turf/flank as anything in beam_flanks(origin, beam_dir))
		. += list(build_beam_line(flank, beam_dir))

/datum/action/cooldown/spell/void_beam/proc/keep_channel_intent(mob/living/carbon/human/H)
	H.changeNext_move(beam_channel_tick + 1)
	show_red_intent(H)

/datum/action/cooldown/spell/void_beam/proc/show_red_intent(mob/living/carbon/human/H)
	var/datum/status_effect/swingdelay/disrupt/SW = H.has_status_effect(/datum/status_effect/swingdelay/disrupt)
	if(SW && (SW.duration == -1 || SW.duration - world.time > beam_channel_tick + 2))
		return
	if(SW)
		H.remove_status_effect(/datum/status_effect/swingdelay/disrupt)
	H.apply_status_effect(/datum/status_effect/swingdelay/disrupt, beam_red_span)

/datum/action/cooldown/spell/void_beam/proc/warn_channel_occupants(mob/living/carbon/human/H, list/turf/zone)
	for(var/turf/T as anything in zone)
		for(var/mob/living/L in T)
			if(L != H)
				SEND_SIGNAL(L, COMSIG_LIVING_HAZARD_UNDER, zone)

/datum/action/cooldown/spell/void_beam/proc/draw_channel_segments(list/lines, beam_dir)
	clear_channel_segments()
	for(var/list/turf/line as anything in lines)
		var/index = 0
		var/last_index = length(line)
		for(var/turf/T as anything in line)
			index++
			var/obj/effect/void_beam_channel/seg = new(T)
			seg.setDir(beam_dir)
			if(index == 1)
				seg.icon_state = "obeliskbeam_start"
			else if(index == last_index)
				seg.icon_state = "obeliskbeam_end"
			LAZYADD(beam_segments, seg)

/datum/action/cooldown/spell/void_beam/proc/clear_channel_segments()
	QDEL_LIST(beam_segments)

/datum/action/cooldown/spell/void_beam/proc/end_channel(mob/living/carbon/human/H)
	if(!beam_busy)
		return
	beam_busy = FALSE
	beam_released = FALSE
	beam_broken = FALSE
	clear_channel_segments()
	if(H)
		UnregisterSignal(H, list(COMSIG_ATOM_WAS_ATTACKED, COMSIG_MOB_KICKED_SUCCESSFUL, COMSIG_MOB_LOGOUT, COMSIG_MOB_DEATH, COMSIG_MOB_SPELL_ACTIVATED, COMSIG_MOB_BEFORE_SPELL_CAST))
		if(H.channeling_spell == src)
			H.channeling_spell = null
		if(!QDELETED(H))
			H.remove_movespeed_modifier(VOID_BEAM_CHANNEL_SLOWDOWN_ID)
			H.remove_status_effect(/datum/status_effect/swingdelay/disrupt)
			release_aim(H)
	if(!QDELETED(src) && owner)
		StartCooldown(beam_channel_cooldown)

/datum/action/cooldown/spell/void_beam/proc/hold_aim(mob/living/carbon/human/H, beam_dir)
	H.facing_locked = TRUE
	H.tempfixeye = TRUE
	H.nodirchange = TRUE
	if(H.dir != beam_dir)
		H.setDir(beam_dir)

/datum/action/cooldown/spell/void_beam/proc/release_aim(mob/living/carbon/human/H)
	H.facing_locked = FALSE
	H.tempfixeye = FALSE
	if(!H.fixedeye)
		H.nodirchange = FALSE

/datum/action/cooldown/spell/void_beam/proc/fire_beams(mob/living/carbon/human/H, turf/origin, beam_dir, lanes)
	var/list/turf/centre = build_beam_line(origin, beam_dir)
	void_beam_detonate(centre, H, origin, beam_dir, beam_damage, push_dist, expose_duration, src, name, beam_visual)
	if(lanes < 3)
		return
	var/quiet = length(centre) > 0
	for(var/turf/flank as anything in beam_flanks(origin, beam_dir))
		var/list/turf/side = build_beam_line(flank, beam_dir)
		void_beam_detonate(side, H, flank, beam_dir, beam_side_damage, push_dist, 0, src, name, beam_visual, quiet, beam_side_vulnerable)
		if(length(side))
			quiet = TRUE

/datum/action/cooldown/spell/void_beam/get_impact_turfs(atom/center)
	var/turf/origin = get_turf(owner)
	var/beam_dir = cardinal_toward(origin, get_turf(center))
	if(!beam_dir)
		return list()
	return build_beam_area(origin, beam_dir, beam_lanes)

/datum/action/cooldown/spell/void_beam/proc/beam_flanks(turf/origin, beam_dir)
	. = list()
	if(!origin)
		return
	for(var/side in list(turn(beam_dir, 90), turn(beam_dir, -90)))
		var/turf/flank = get_step(origin, side)
		if(flank && !flank.density)
			. += flank

/datum/action/cooldown/spell/void_beam/proc/build_beam_area(turf/origin, beam_dir, lanes)
	. = build_beam_line(origin, beam_dir)
	if(lanes < 3)
		return
	for(var/turf/flank as anything in beam_flanks(origin, beam_dir))
		. += build_beam_line(flank, beam_dir)

/datum/action/cooldown/spell/void_beam/proc/build_beam_line(turf/origin, beam_dir)
	var/list/turf/line = list()
	var/turf/current = origin
	for(var/i in 1 to beam_range)
		var/turf/next = get_step(current, beam_dir)
		if(!next || next.density || next.GetComponent(/datum/component/active_evade))
			break
		line += next
		current = next
	return line

/datum/action/cooldown/spell/void_beam/proc/cardinal_toward(turf/origin, turf/tt)
	if(!origin || !tt || tt == origin)
		return null
	var/dx = tt.x - origin.x
	var/dy = tt.y - origin.y
	if(abs(dx) >= abs(dy))
		return (dx > 0) ? EAST : WEST
	return (dy > 0) ? NORTH : SOUTH

/datum/action/cooldown/spell/void_beam/proc/nearest_cardinal(dir)
	if(dir & NORTH)
		return NORTH
	if(dir & SOUTH)
		return SOUTH
	if(dir & EAST)
		return EAST
	if(dir & WEST)
		return WEST
	return SOUTH

/datum/action/cooldown/spell/void_beam/proc/redraw_warnings(list/turf/line, list/warnings)
	for(var/obj/effect/old in warnings)
		qdel(old)
	warnings.Cut()
	for(var/turf/T in line)
		warnings += new /obj/effect/temp_visual/telegraph/telomancy(T)

/datum/action/cooldown/spell/void_beam/proc/finish_windup(mob/living/carbon/human/H, list/warnings, locked = FALSE)
	for(var/obj/effect/old in warnings)
		qdel(old)
	warnings.Cut()
	if(H && !QDELETED(H))
		H.remove_movespeed_modifier(VOID_BEAM_SLOWDOWN_ID)
		H.stop_sound_channel(CHANNEL_CHARGED_SPELL)
		if(locked)
			release_aim(H)

/proc/void_beam_detonate(list/turf/line, mob/living/carbon/human/caster, turf/origin, beam_dir, damage = 35, push_dist = 1, expose_dur = 6 SECONDS, datum/action/cooldown/spell/guard_source, spell_name = "Void Beam", beam_type = /obj/effect/temp_visual/void_beam, quiet = FALSE, vulnerable_dur = 0, structure_mult = SPELL_DAMAGE_INTEGRITY_MODIFIER)
	if(caster)
		caster.remove_movespeed_modifier(VOID_BEAM_SLOWDOWN_ID)
	if(!length(line))
		return

	if(!quiet)
		playsound(origin, 'sound/magic/obeliskbeam.ogg', 90, TRUE, 4)
	var/index = 0
	var/last_index = length(line)
	var/list/struck = list()
	var/deflected = FALSE

	for(var/turf/T in line)
		index++
		if(beam_type)
			var/obj/effect/temp_visual/void_beam/seg = new beam_type(T)
			seg.setDir(beam_dir)
			if(index == 1)
				seg.icon_state = "obeliskbeam_start"
			else if(index == last_index)
				seg.icon_state = "obeliskbeam_end"

		for(var/obj/structure/S in T)
			S.take_damage(damage * structure_mult, BRUTE, "blunt", FALSE)

		for(var/mob/living/L in T.contents)
			if(L in struck)
				continue
			struck += L
			if(L.anti_magic_check())
				L.visible_message(span_warning("The beam splinters against [L]!"))
				playsound(T, 'sound/magic/magic_nulled.ogg', 100)
				continue
			if(guard_source && !QDELETED(guard_source) && guard_source.spell_guard_check(L, TRUE, caster, punish_caster = deflected ? FALSE : null))
				deflected = TRUE
				L.visible_message(span_warning("[L] turns the beam aside!"))
				continue
			if(istype(caster) && !QDELETED(caster) && ishuman(L))
				if(arcyne_strike(caster, L, null, damage, caster.zone_selected, \
					BCLASS_PIERCE, spell_name = spell_name, \
					damage_type = BRUTE, \
					skip_animation = TRUE, spell_aim = TRUE, SPELL_STRIKE_SCALING) == ARCYNE_STRIKE_WARDED)
					continue
			else
				L.adjustBruteLoss(SPELL_DMG_VS(L, damage))
				SEND_SIGNAL(L, COMSIG_ATOM_WAS_ATTACKED, caster, damage)
			if(expose_dur)
				L.apply_status_effect(/datum/status_effect/debuff/exposed, expose_dur)
			if(vulnerable_dur)
				L.apply_status_effect(/datum/status_effect/debuff/vulnerable, vulnerable_dur)
			if(push_dist)
				var/push_dir = get_dir(origin, L) || beam_dir
				L.safe_throw_at(get_ranged_target_turf(L, push_dir, push_dist), push_dist, 1, caster, force = MOVE_FORCE_STRONG)
			new /obj/effect/temp_visual/spell_impact(get_turf(L), GLOW_COLOR_ARCANE, SPELL_IMPACT_MEDIUM)

/obj/effect/temp_visual/void_beam
	name = "void beam"
	icon = 'icons/effects/void_beam.dmi'
	icon_state = "obeliskbeam_mid"
	layer = ABOVE_MOB_LAYER
	plane = GAME_PLANE_UPPER
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	light_color = "#F5CF45"
	light_power = 4
	light_outer_range = 3
	duration = 6

/obj/effect/temp_visual/void_beam/aberrant
	icon = 'icons/effects/effects.dmi'
	light_color = "#9400D3"

/obj/effect/void_beam_channel
	name = "void beam"
	icon = 'icons/effects/void_beam.dmi'
	icon_state = "obeliskbeam_mid"
	layer = ABOVE_MOB_LAYER
	plane = GAME_PLANE_UPPER
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	movement_type = FLYING
	light_color = "#F5CF45"
	light_power = 4
	light_outer_range = 3
	ai_path_weight = 15

#undef VOID_BEAM_SLOWDOWN_ID
#undef VOID_BEAM_CHANNEL_SLOWDOWN_ID

/obj/effect/temp_visual/telegraph/telomancy
	light_color = TELEGRAPH_COLOR_ARCANE
	duration = 3 SECONDS

/obj/effect/temp_visual/telegraph/telomancy/fadein
	fade_in = TRUE
