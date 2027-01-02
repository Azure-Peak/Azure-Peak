// /datum/action/cooldown/spell - Ported from Vanderlin
// This is the new spell system built on top of /datum/action/cooldown.
// We'll gradually move spells over to this new system to complete the job of nuking proc holder from our codebase
// Adapted for AP. No Mana or Attunement system because imo,
// Attunement causes balance issues by varying effectiveness of spell dramatically based on caster's attunement
// And Mana is not necessary because we are going to stick with using blue / green bar to balance instead of a third bar and forcing long out of combat rest time that stacks on top of sleep based rest time. Just one system to KISS.

/**
 * # The spell action
 *
 * This is the base action for how many of the game's
 * spells (and spell adjacent) abilities function.
 * These spells function off of a cooldown-based system.
 *
 * ## Pre-spell checks:
 * - [can_cast_spell][/datum/action/cooldown/spell/can_cast_spell] checks if the OWNER
 * of the spell is able to cast the spell.
 * - [is_valid_target][/datum/action/cooldown/spell/is_valid_target] checks if the TARGET
 * THE SPELL IS BEING CAST ON is a valid target for the spell. NOTE: The CAST TARGET is often THE SAME as THE OWNER OF THE SPELL,
 * but is not always - depending on how [Pre Activate][/datum/action/cooldown/spell/PreActivate] is resolved.
 * - [can_invoke][/datum/action/cooldown/spell/can_invoke] is run in can_cast_spell to check if
 * the OWNER of the spell is able to say the current invocation.
 *
 * ## The spell chain:
 * - [before_cast][/datum/action/cooldown/spell/before_cast] is the last chance for being able
 * to interrupt a spell cast. This returns a bitflag. if SPELL_CANCEL_CAST is set, the spell will not continue.
 * - [spell_feedback][/datum/action/cooldown/spell/spell_feedback] is called right before cast, and handles
 * invocation and sound effects. Overridable, if you want a special method of invocation or sound effects,
 * or you want your spell to handle invocation / sound via special means.
 * - [cast][/datum/action/cooldown/spell/cast] is where the brunt of the spell effects should be done
 * and implemented.
 * - [after_cast][/datum/action/cooldown/spell/after_cast] is the aftermath - final effects that follow
 * the main cast of the spell. By now, the spell cooldown has already started
 *
 * ## Other procs called / may be called within the chain:
 * - [invocation][/datum/action/cooldown/spell/invocation] handles saying any vocal (or emotive) invocations the spell
 * may have, and can be overriden or extended. Called by spell_feedback.
 * - [reset_spell_cooldown][/datum/action/cooldown/spell/reset_spell_cooldown] is a way to handle reverting a spell's
 * cooldown and making it ready again if it fails to go off at any point. Not called anywhere by default. If you
 * want to cancel a spell in before_cast and would like the cooldown restart, call this.
 *
 */
/datum/action/cooldown/spell
	abstract_type = /datum/action/cooldown/spell
	name = "Spell"
	desc = "A wizard spell."
	background_icon = 'icons/mob/actions/roguespells.dmi'
	background_icon_state = "spell0"
	base_background_icon_state = "spell0"
	active_background_icon_state = "spell1"
	button_icon = 'icons/mob/actions/roguespells.dmi'
	button_icon_state = "shieldsparkles"
	check_flags = AB_CHECK_CONSCIOUS|AB_CHECK_PHASED|AB_CHECK_IMMOBILE
	panel = "Spells"
	click_to_activate = TRUE
	unset_after_click = FALSE
	selectable_on_cooldown = TRUE

	/// Primary resource type: SPELL_COST_NONE, SPELL_COST_STAMINA, SPELL_COST_ENERGY, SPELL_COST_DEVOTION, SPELL_COST_BLOOD
	var/primary_resource_type = SPELL_COST_STAMINA
	/// Primary resource cost to cast.
	var/primary_resource_cost = 0
	/// Secondary resource type (optional, for dual-drain spells like miracles that cost devotion + stamina).
	var/secondary_resource_type = SPELL_COST_NONE
	/// Secondary resource cost to cast.
	var/secondary_resource_cost = 0
	/// Cost to learn this spell in the tree.
	var/point_cost = 0
	/// Whether this spell was chosen through the aspect picker (counts against point budget).
	var/utility_learned = FALSE
	/// Tier of the spell, used to determine whether you can learn it based on class.
	var/spell_tier = 1
	/// If true, this utility spell requires the class to have minor aspect access (T2+ mage) to select.
	var/requires_aspect_access = FALSE
	/// Visual impact intensity for on-hit effects. See SPELL_IMPACT defines.
	var/spell_impact_intensity = SPELL_IMPACT_NONE
	/// Whether a guard deflecting this spell's non-projectile effect will expose the caster or not
	var/expose_caster_on_deflect = TRUE
	/// If true, the spell can be refunded. Set by learnspell when learned.
	var/refundable = FALSE
	/// Aspect type path this spell was granted by, if any. Used by the aspect picker
	/// to attribute pointbuy spells back to their source aspect for budget accounting.
	var/source_aspect
	/// If this spell is evil and can only be learned by heretics.
	var/zizo_spell = FALSE
	/// Damage value shown in spell examine. For non-projectile spells that want to display damage.
	/// Projectile spells auto-display from the projectile type.
	var/displayed_damage = 0

	/// The sound played on cast.
	var/sound = 'sound/magic/whiteflame.ogg'

	/// What is uttered when the user casts the spell. Can be a list for random selection.
	var/list/invocations
	/// What type of invocation the spell is.
	/// Can be "none", "whisper", "shout", "emote".
	var/invocation_type = INVOCATION_NONE
	/// If invocation is set, do we ignore whether the user can actually speak?
	var/ignore_can_speak = FALSE

	/// Generic spell flags that may or may not be related to casting.
	var/spell_flags = NONE
	/// Flag for certain states that the spell requires the user be in to cast.
	var/spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_SAME_Z
	/// This determines what type of antimagic is needed to block the spell.
	/// If SPELL_REQUIRES_NO_ANTIMAGIC is set in Spell requirements,
	/// The spell cannot be cast if the caster has any of the antimagic flags set.
	var/antimagic_flags = MAGIC_RESISTANCE_HOLY

	/// If set to a positive number, the spell will produce sparks when casted.
	var/sparks_amt = 0
	/// The typepath of the smoke to create on cast.
	var/smoke_type
	/// The amount of smoke to create on cast. This is a range, so a value of 5 will create enough smoke to cover everything within 5 steps.
	var/smoke_amt = 0

	/// Required worn items to cast.
	var/list/required_items

	/// Skill associated with spell scaling.
	/// NOT FUNCTIONALLY USED ATM FOR MAGE SPELLS. ON PURPOSE BY DESIGN (Only one source of scaling). If you want alternative scaling, you gotta hook it in yourself
	var/associated_skill = /datum/skill/magic/arcane
	/// Stat associated with spell scaling (charge time, cost adjustments).
	/// Set to NULL if you don't want any kind of scaling (positive or negative)
	var/associated_stat = STATKEY_INT

	// Pointed vars
	// In the TG refactor these weren't a given but almost all our spells are pointed including most spell types.
	// I don't really like this but oh well its required without creating a mess of inheritance.
	/// If this spell can be cast on yourself.
	var/self_cast_possible = TRUE
	/// The casting range of our spell.
	var/cast_range = 7
	var/impact_radius
	/// If TRUE, this spell may be cast at a target on a different Z-level. Defaults FALSE; only projectile spells opt in.
	var/allow_cross_z = FALSE
	/// Variable dictating if the spell will use turf based aim assist.
	var/aim_assist = TRUE

	/// Handles spells being able to be cast (in action.dm) while unconscious or immobile. Please use sparingly c:
	var/cast_while_unconscious = FALSE
	var/cast_while_immobile = FALSE

	var/supports_fellowship_snap = FALSE
	var/fellowship_snap = FALSE

	// Charged vars
	/// If the spell requires time to charge.
	var/charge_required = TRUE
	/// Charging intent, mirroring melee swingdelay_type. PENALTY = vulnerable if struck (yellow), CANCEL = interrupted if struck (red).
	var/charge_swingdelay_type = SWINGDELAY_NORMAL
	/// If nonzero, overrides the charge swingdelay penalty/disrupt duration (deciseconds) instead of charge_time + 20.
	var/charge_swingdelay_duration = 0
	/// Click spells only: a middle click on the target starts a do_after channel for charge_time instead of a mouse hold.
	var/channel_cast = FALSE
	/// Whether we're currently charging the spell.
	var/currently_charging = FALSE
	/// Whether the charge bar has completed and the spell is being held ready. While TRUE, hold_drain bleeds per process tick.
	var/fully_charged = FALSE
	/**
		* Cost per 0.2 seconds to hold the spell once charged. Charge-up itself is free.
		*
		* Drained on SSmousecharge (wait = 1, scaled by 0.5 in process()) from the moment
		* hold_grace_time expires until the spell is cast or dropped.
		*/
	var/hold_drain = 1
	var/hold_grace_time = SPELL_HOLD_GRACE
	var/hold_max_time = SPELL_HOLD_MAX
	var/fully_charged_at = 0
	var/hold_instability = 0
	var/hold_warned = 0
	var/next_hold_shake = 0
	/// Time to charge.
	var/charge_time = 0
	/// Slowdown while charging.
	var/charge_slowdown = 0
	/// Message to show when we start casting.
	var/charge_message
	// Not using looping_sound due to their tendancy to break and hard delete,
	// also all the invoke sounds are just static sounds.
	/// What sound file should we play when we start chanelling.
	var/charge_sound = 'sound/magic/charging.ogg'
	/// The actual sound we generate, don't mess with this.
	var/sound/charge_sound_instance
	// Following vars are used for mouse pointer charge only
	/// World time that the charge started.
	var/charge_started_at = 0
	/// Lag compensation for charging. If the server lag, we credits them for time held down.
	var/charge_started_realtime = 0
	/// Charge target time, from get_charge_time().
	var/charge_target_time = 0
	/// Whether the spell is currently charged, for cases where you want to keep casting after the initial charge (projectiles).
	var/charged = FALSE
	/// The school this spell attunes to. If set, holding a spell implement while casting will attune it (glow + name).
	/// Use ASPECT_NAME defines (e.g. ASPECT_NAME_PYROMANCY). Null means no attunement.
	var/attunement_school
	/// If TRUE, casting this spell while holding a non-implement rogueweapon incurs a 30% cooldown and stamina penalty.
	/// Offensive and CC spells should be TRUE. Buffs and utilities should be FALSE.
	var/weapon_cast_penalized = FALSE
	/// Transient flag set during Activate() when a weapon penalty is active for this cast.
	var/weapon_penalty_active = FALSE
	/// If TRUE, this spell ignores armor cooldown penalties (for armored casters like Tithebound).
	var/ignore_armor_penalty = FALSE
	/// If FALSE, victim antimagic does not stop this spell. Natural mob abilities are not magic.
	var/blocked_by_antimagic = TRUE
	/// If TRUE, casting will -not- apply the combat tag (skips stealth reveal and rest interruption).
	var/ignore_combat_tag = FALSE
	/// If FALSE, casting does not end the caster's invisibility or sneaking.
	var/breaks_invisibility = TRUE
	/// If TRUE, spell charges on button press, then waits for a separate middle-click to cast.
	/// If FALSE (default), spell uses hold-and-release: hold middle-click to charge, release to cast.
	var/charge_then_click = FALSE
	var/blocks_defense_while_channeling = FALSE
	var/cancel_penalty_mult = 1

	/// Roots the caster for the length of the cast
	var/freeze_cast = FALSE
	/// Sounds played as the wind-up begins. One is picked at random.
	var/list/telegraph_sound
	var/is_ranged_attack = FALSE
	/// If TRUE, faction allies of the caster are skipped by this spell's area effects.
	var/spare_allies = FALSE
	/// Extra offsets for mob_charge_effect, on top of the rune's own. For oversized casters.
	var/cast_effect_x_offset = 0
	var/cast_effect_y_offset = 0

	/// How long the caster is left open after the spell resolves. 0 disables the whole recovery step.
	var/recovery_time = 0
	/// Status effect applied to the caster for the recovery window.
	var/recovery_status = /datum/status_effect/debuff/exposed
	/// Movement slowdown during recovery. NONE (0) disables it.
	var/recovery_slowdown = CHARGING_SLOWDOWN_NONE

	/// Lore/flavor text. Shown on hover in spell lists, always shown in detailed examine.
	var/fluff_desc = ""

	/// If the spell creates visual effects.
	var/has_visual_effects = TRUE
	/// If TRUE, no overhead spell icon is shown while charging.
	var/hide_charge_effect = FALSE
	/// The color used for spell visual effects (rune, particles, wave). Each spell sets its own.
	var/spell_color = "#FFFFFF"
	/// Glow intensity while casting. Uses GLOW_INTENSITY defines. 0 = no glow.
	var/glow_intensity = 0
	/// The overhead spell icon effect shown while casting (old rune system).
	var/obj/effect/mob_charge_effect
	/// Mob light reference for cleanup.
	var/obj/effect/dummy/lighting_obj/moblight/spell_glow_light

	/// Timer ID for the auto cancel, so we can cancel it
	var/auto_cancel_timer = null

	/// A parent variable to store devotion cost. -- Kuan's Note: This is kinda needed if we want to shift Miracles from proc_holder to spell/cooldown
	var/devotion_cost = null

	/// Modes: from 1 to the length of modes.
	var/current_mode = 1
	/// Spell modes: list of lists. Each entry is a list of properties for a mode, the only mandatory ones are 'tag' which controls the maptext overlaid on the spell button, and 'name' which is printed to chat. Plenty of other supported properties, see apply_mode.
	var/modes
	/// Default maptext_x for the mode text. Generally, 2 is good for 4-5 character modes and 5 is good for 3-character modes. So you can set it per mode, or if they're all the same, just change this variable.
	var/default_maptext_x = 2

/datum/action/cooldown/spell/New(Target)
	. = ..()
	// Create overhead spell icon effect (matching old proc_holder system)
	if(button_icon_state && !hide_charge_effect)
		var/obj/effect/R = new /obj/effect/spell_rune
		R.icon = button_icon
		R.icon_state = button_icon_state
		R.pixel_x += cast_effect_x_offset
		R.pixel_y += cast_effect_y_offset
		mob_charge_effect = R

	if(!charge_required)
		return
	if(charge_time <= 0)
		stack_trace("Charging spell [src] ([type]) has no charge time")
		charge_required = FALSE
		return
	if(charge_sound)
		charge_sound_instance = sound(charge_sound)

/datum/action/cooldown/spell/Destroy()
	QDEL_NULL(mob_charge_effect)
	QDEL_NULL(spell_glow_light)
	// Defensive: clean up ALL spell state regardless of current phase
	if(auto_cancel_timer)
		deltimer(auto_cancel_timer)
		auto_cancel_timer = null
	if(owner)
		if(currently_charging || charged)
			cancel_casting()
		// Unregister any lingering signals from any phase
		if(owner.client)
			UnregisterSignal(owner.client, list(COMSIG_CLIENT_MOUSEDOWN, COMSIG_CLIENT_MOUSEUP))
		UnregisterSignal(owner, list(COMSIG_MOB_LOGOUT, COMSIG_MOB_DEATH, COMSIG_MOVABLE_MOVED, COMSIG_MOB_KICKED_SUCCESSFUL, COMSIG_CARBON_SWAPHANDS))
	STOP_PROCESSING(SSfastprocess, src)
	STOP_PROCESSING(SSmousecharge, src)
	charge_sound_instance = null
	return ..()

/datum/action/cooldown/spell/process()
	if(fully_charged)
		if(!owner)
			return PROCESS_KILL
		if(!can_cast_spell(TRUE))
			cancel_casting()
			return PROCESS_KILL
		if(is_held_ready())
			if(!fully_charged_at)
				fully_charged_at = world.time
			var/held_for = world.time - fully_charged_at
			if(held_for < hold_grace_time)
				refresh_charge_intent()
				return
			if(has_hold_cap() && held_for >= hold_max_time)
				tear_loose()
				return PROCESS_KILL
			handle_hold_instability(held_for)
		if(hold_drain)
			var/ramped_drain = hold_drain * 0.5 * (1 + (hold_instability * SPELL_HOLD_DRAIN_RAMP))
			if(primary_resource_type == SPELL_COST_STAMINA && iscarbon(owner))
				var/mob/living/carbon/C = owner
				if(C.stamina >= C.max_stamina)
					owner.balloon_alert(owner, "Too exhausted to hold the spell!")
					cancel_casting(voluntary = is_held_ready())
					return PROCESS_KILL
			if(!check_resource_available(primary_resource_type, ramped_drain))
				owner.balloon_alert(owner, "I cannot hold the spell any longer!")
				cancel_casting(voluntary = is_held_ready())
				return PROCESS_KILL
			invoke_resource_cost(primary_resource_type, ramped_drain)
		refresh_charge_intent()
		return

	if(!currently_charging)
		return ..() // Parent handles cooldown icon updates

	if(!owner)
		return PROCESS_KILL

	if(!can_cast_spell(TRUE))
		cancel_casting()
		return PROCESS_KILL

	// Update mouse charge pointer based on progress
	if(owner.client && charge_started_at && charge_target_time)
		var/progress = max(world.time - charge_started_at, charge_started_realtime ? REALTIMEOFDAY - charge_started_realtime : 0)
		var/percentage = clamp((progress / charge_target_time) * 100, 0, 100)
		var/new_icon = SSmousecharge.access(percentage)
		if(owner.client.mouse_pointer_icon != new_icon)
			owner.client.mouse_pointer_icon = new_icon

	// Charge goal reached — enter the held phase; keep processing so hold_drain bleeds while held.
	if(charge_complete())
		fully_charged = TRUE
		fully_charged_at = world.time
		if(charge_sound_instance)
			owner.stop_sound_channel(CHANNEL_CHARGED_SPELL)
			playsound(owner, sound(null, repeat = 0), 50, FALSE, channel = CHANNEL_CHARGED_SPELL)
		if(owner.client)
			owner.client.mouse_pointer_icon = 'icons/effects/mousemice/swang/acharged.dmi'
			if(hide_charge_effect)
				owner.playsound_local(owner, 'sound/magic/charge_ready.ogg', 50, TRUE)
			else
				playsound(owner, 'sound/magic/charge_ready.ogg', 50, TRUE)

/datum/action/cooldown/spell/Grant(mob/grant_to)
	// Spells are hard baked to pratically only work with living owners
	if(!isliving(grant_to))
		qdel(src)
		return

	// If our spell is mind-bound, we only wanna grant it to our mind
	if(istype(target, /datum/mind))
		var/datum/mind/mind_target = target
		if(mind_target.current != grant_to)
			return

	. = ..()
	if(!owner)
		return

	// Register some signals so our button's icon stays up to date
	if(spell_requirements & SPELL_REQUIRES_STATION)
		RegisterSignal(owner, COMSIG_MOVABLE_Z_CHANGED, PROC_REF(update_status_on_signal))
	// TODO: COMSIG_MOB_EQUIPPED_ITEM doesn't exist in AP yet — need to port for garb/antimagic updates

	// TODO: devotion/blood cost signal updates for button status
	apply_mode() // does nothing on spells with no modes, required to initialize those that do have modes

/datum/action/cooldown/spell/Remove(mob/living/remove_from)
	UnregisterSignal(remove_from, list(
		COMSIG_MOVABLE_Z_CHANGED,
	))

	return ..()

/datum/action/cooldown/spell/is_action_active(atom/movable/screen/movable/action_button/current_button)
	if(charge_required && !click_to_activate)
		return currently_charging
	return ..()

/datum/action/cooldown/spell/should_check_consciousness()
	return !cast_while_unconscious

/datum/action/cooldown/spell/should_check_immobility()
	return !cast_while_immobile

/datum/action/cooldown/spell/IsAvailable(feedback = FALSE)
	return ..() && can_cast_spell(feedback = feedback)

/datum/action/cooldown/spell/Trigger(trigger_flags, atom/target)
	// We implement this can_cast_spell check before the parent call of Trigger()
	// to allow people to click unavailable abilities to get a feedback chat message
	// about why the ability is unavailable.
	// It is otherwise redundant, however, as IsAvailable() checks can_cast_spell as well.
	if(!can_cast_spell(feedback = !npc_controlled()))
		return FALSE

	return ..()

/datum/action/cooldown/spell/set_click_ability(mob/on_who)
	if(SEND_SIGNAL(on_who, COMSIG_MOB_SPELL_ACTIVATED, src) & SPELL_CANCEL_CAST)
		return FALSE

	if(currently_charging)
		return FALSE

	// Clear any existing mmb_intent (specials, kick, etc.) so they don't fire alongside the spell
	if(on_who.mmb_intent)
		qdel(on_who.mmb_intent)
		on_who.mmb_intent = null
		if(on_who.hud_used)
			on_who.hud_used.quad_intents?.switch_intent(null)

	// Deactivate any active proc_holder ranged ability before we take over click_intercept
	if(on_who.ranged_ability)
		on_who.ranged_ability.deactivate(on_who)

	if(click_to_activate)
		on_activation(on_who)

		if(on_who.client)
			for(var/datum/action/cooldown/spell/other_spell in on_who.actions)
				if(other_spell == src)
					continue
				other_spell.UnregisterSignal(on_who.client, list(COMSIG_CLIENT_MOUSEDOWN, COMSIG_CLIENT_MOUSEUP))
			UnregisterSignal(on_who.client, list(COMSIG_CLIENT_MOUSEDOWN, COMSIG_CLIENT_MOUSEUP))

		if(owner.client) // NPC skip this
			if(charge_required && !channel_cast)
				// If pointed we setup signals to override mouse down to call InterceptClickOn()
				RegisterSignal(owner.client, COMSIG_CLIENT_MOUSEDOWN, PROC_REF(start_casting))
			else
				// Non-charge spells still need to intercept middle-click MouseDown
				// to prevent the old system from starting its charging flow
				RegisterSignal(owner.client, COMSIG_CLIENT_MOUSEDOWN, PROC_REF(intercept_mousedown))

	return ..()

/// Re-register input signals after cooldown ends while the spell is still selected.
/// end_charging() unregisters MOUSEDOWN after a successful cast, so without this
/// the spell appears selected but won't respond to clicks until manually toggled.
/datum/action/cooldown/spell/on_retrigger_reselect()
	if(!owner?.client || !click_to_activate)
		return
	// Defensive: ensure clean slate before re-registering
	UnregisterSignal(owner.client, list(COMSIG_CLIENT_MOUSEDOWN, COMSIG_CLIENT_MOUSEUP))
	if(charge_required && !channel_cast)
		RegisterSignal(owner.client, COMSIG_CLIENT_MOUSEDOWN, PROC_REF(start_casting))
	else
		RegisterSignal(owner.client, COMSIG_CLIENT_MOUSEDOWN, PROC_REF(intercept_mousedown))

// Note: Destroy() calls Remove(), Remove() calls unset_click_ability() if our spell is active.
/datum/action/cooldown/spell/unset_click_ability(mob/on_who, refund_cooldown = TRUE)
	if(click_to_activate)
		if(currently_charging || charged)
			if(!cancel_casting(voluntary = refund_cooldown))
				on_who.balloon_alert(on_who, "Channeling was interrupted!")
		on_deactivation(on_who, refund_cooldown = refund_cooldown)

		// Clean up our own MOUSEDOWN/MOUSEUP and any lingering mob-level charge signals
		if(on_who.client)
			UnregisterSignal(on_who.client, list(COMSIG_CLIENT_MOUSEDOWN, COMSIG_CLIENT_MOUSEUP))
		UnregisterSignal(on_who, list(COMSIG_MOB_LOGOUT, COMSIG_MOB_DEATH, COMSIG_MOVABLE_MOVED, COMSIG_MOB_KICKED_SUCCESSFUL, COMSIG_CARBON_SWAPHANDS))

	return ..()

/*
 * The following three procs are only relevant to pointed spells
 */
/// Called when the spell is activated / the click ability is set to our spell
/datum/action/cooldown/spell/proc/on_activation(mob/on_who)
	SHOULD_CALL_PARENT(TRUE)

	build_all_button_icons()

	return TRUE

/// Called when the spell is deactivated / the click ability is unset from our spell
/datum/action/cooldown/spell/proc/on_deactivation(mob/on_who, refund_cooldown = TRUE)
	SHOULD_CALL_PARENT(TRUE)

	build_all_button_icons()

	return TRUE

/// When clicking out of view, use screen-loc to find the direction
/// and walk a line from the caster to the farthest tile at cast_range,
/// returning the farthest visible tile along that line.
/datum/action/cooldown/spell/proc/resolve_out_of_view_click(client/source, click_params)
	if(!source || !owner)
		return null
	var/turf/caster_turf = get_turf(owner)
	if(!caster_turf)
		return null

	// Self-cast spells just fall back to caster turf
	if(self_cast_possible)
		return caster_turf

	// Get angle from caster toward mouse position on screen
	var/angle = mouse_angle_from_client(source, click_params)
	if(isnull(angle))
		return null

	// Project a target tile at cast_range in that direction
	var/turf/far_turf = caster_turf
	for(var/i in 1 to cast_range)
		var/turf/check = locate(caster_turf.x + cos(angle) * i, caster_turf.y + sin(angle) * i, caster_turf.z)
		if(!check)
			break
		far_turf = check

	if(far_turf == caster_turf)
		return null

	// Walk the line and find the farthest visible tile
	var/list/line = get_line(caster_turf, far_turf)
	var/list/visible = get_hear(cast_range, caster_turf)
	var/turf/best
	for(var/turf/T in line)
		if(T == caster_turf)
			continue
		if(T in visible)
			best = T
		else
			break
	return best

/datum/action/cooldown/spell/InterceptClickOn(mob/living/clicker, list/modifiers, atom/click_target)
	if(istext(modifiers))
		modifiers = params2list(modifiers)
	// The AI drives abilities through Trigger(target) with no click behind them.
	if(isnull(modifiers) && npc_controlled())
		if(QDELETED(click_target))
			return FALSE
		return PreActivate(click_target)
	if(!LAZYACCESS(modifiers, MIDDLE_CLICK))
		return

	if(fellowship_snap && click_target != clicker && !(isliving(click_target) && shares_fellowship(clicker, click_target)))
		var/mob/living/snapped = get_snap_target(clicker)
		if(snapped)
			click_target = snapped
		else
			clicker.balloon_alert(clicker, "no fellow in range!")

	if(charge_required && !charged && !channel_cast)
		end_charging()
		return

	var/atom/aim_assist_target
	if(aim_assist && isturf(click_target))
		// Find any human in the list. We aren't picky, it's aim assist after all
		aim_assist_target = locate(/mob/living/carbon/human) in click_target
		if(!aim_assist_target)
			// If we didn't find a human, we settle for any living at all
			aim_assist_target = locate(/mob/living) in click_target

	return ..(clicker, modifiers, aim_assist_target || click_target)

// Where the cast chain starts
/datum/action/cooldown/spell/PreActivate(atom/target)
	charged = FALSE
	fully_charged = FALSE
	STOP_PROCESSING(SSmousecharge, src)
	if(owner?.channeling_spell == src)
		owner.channeling_spell = null
	if(!is_valid_target(target))
		if(charge_required && click_to_activate)
			to_chat(owner, span_warning("I can't cast [src] on [target]!"))
		return FALSE

	return Activate(target)

/// Returns TRUE if the caster is holding a penalized weapon in either hand, or recently had one.
/// Weapons with is_implement (implements, wooden staves, arcyne armaments) do not trigger this penalty.
/datum/action/cooldown/spell/proc/check_weapon_in_hand()
	if(!weapon_cast_penalized)
		return FALSE
	if(!ishuman(owner))
		return FALSE
	if(HAS_TRAIT(owner, TRAIT_WARLOCK)) //rituos users get to ignore this, that's your whole shtick
		return FALSE
	var/mob/living/carbon/human/H = owner
	for(var/obj/item/held in list(H.get_active_held_item(), H.get_inactive_held_item()))
		if(istype(held, /obj/item/gun))
			return TRUE
		if(!istype(held, /obj/item/rogueweapon))
			continue
		if(istype(held, /obj/item/rogueweapon/shield))
			continue
		var/obj/item/rogueweapon/W = held
		if(W.is_implement)
			continue
		return TRUE
	if(H.has_status_effect(/datum/status_effect/recent_weapon))
		return TRUE
	return FALSE

/// Returns the caster's associated stat value for this spell's scaling.
/// Returns the scaling threshold (no effect) if associated_stat is null.
/datum/action/cooldown/spell/proc/get_caster_stat(mob/living/caster)
	if(!associated_stat)
		return SPELL_SCALING_THRESHOLD
	return caster.get_stat_level(associated_stat)

/// Returns a display-friendly label for this spell's associated stat.
/datum/action/cooldown/spell/proc/get_stat_label()
	switch(associated_stat)
		if(STATKEY_STR)
			return "Strength"
		if(STATKEY_PER)
			return "Perception"
		if(STATKEY_INT)
			return "Intelligence"
		if(STATKEY_CON)
			return "Constitution"
		if(STATKEY_WIL)
			return "Willpower"
		if(STATKEY_SPD)
			return "Speed"
		if(STATKEY_LCK)
			return "Fortune"
	return "Intelligence"

/// Adjust the cooldown time based on associated_stat and armor.
/datum/action/cooldown/spell/proc/get_adjusted_cooldown()
	if(!isliving(owner))
		return cooldown_time
	var/mob/living/living_owner = owner
	var/base = cooldown_time
	var/newcd = base

	// Dominant faith adjust
	if(istype(living_owner) && (primary_resource_type == SPELL_COST_DEVOTION || secondary_resource_type == SPELL_COST_DEVOTION) && !ispath(living_owner.patron.associated_faith, /datum/faith/old_god) && !ispath(GLOB.dominant_faith_tracker.dominant_faith, /datum/faith/old_god))
		if(living_owner.patron.associated_faith == GLOB.dominant_faith_tracker.dominant_faith)
			newcd -= base * DOMINANT_FAITH_ADJUST
			// This subtype ignores adjusted cooldowns when starting its recharge.
			if(!istype(src, /datum/action/cooldown/spell/miracle) && GLOB.church_devotion.has_fragmented_upgrade(living_owner.patron, "faith"))
				newcd -= base * DOMINANT_FAITH_ADJUST
		else
			newcd += base * DOMINANT_FAITH_ADJUST

	// Stat scaling
	var/stat_value = get_caster_stat(living_owner)
	if(stat_value > SPELL_SCALING_THRESHOLD)
		var/diff = min(stat_value, SPELL_POSITIVE_SCALING_THRESHOLD) - SPELL_SCALING_THRESHOLD
		newcd -= base * diff * COOLDOWN_REDUCTION_PER_INT
	else if(stat_value < SPELL_SCALING_THRESHOLD)
		var/diff = SPELL_SCALING_THRESHOLD - stat_value
		newcd += base * diff * COOLDOWN_REDUCTION_PER_INT

	// Armor penalties on cooldown, not stamina cost
	newcd += base * get_armor_cd_multiplier(living_owner)

	// Weapon-in-hand penalty
	if(weapon_penalty_active)
		newcd += base * WEAPON_CAST_PENALTY

	if(HAS_TRAIT(living_owner, TRAIT_LEYLINE_HASTE)) // Hastens CD by 25%.
		newcd *= 0.75

	return newcd

/// Returns the armor cooldown penalty multiplier for this spell and caster.
/// 0 means no penalty. Spells with ignore_armor_penalty always return 0.
/datum/action/cooldown/spell/proc/get_armor_cd_multiplier(mob/living/user)
	if(ignore_armor_penalty)
		return 0
	if(!user.check_armor_skill())
		return UNTRAINED_ARMOR_CD_PENALTY
	if(!ishuman(user))
		return 0
	var/mob/living/carbon/human/H = user
	var/ac = H.highest_ac_worn()
	if(ac == ARMOR_CLASS_HEAVY)
		return HEAVY_ARMOR_CD_PENALTY
	if(ac == ARMOR_CLASS_MEDIUM)
		return MEDIUM_ARMOR_CD_PENALTY
	return 0

/// Adjust resource cost based on the spell's associated_stat.
/datum/action/cooldown/spell/proc/get_adjusted_cost(base_cost)
	if(base_cost <= 0)
		return 0

	var/mob/living/living_owner = owner
	var/new_cost = base_cost

	var/stat_value = get_caster_stat(living_owner)
	if(stat_value > SPELL_SCALING_THRESHOLD)
		var/diff = stat_value - SPELL_SCALING_THRESHOLD
		new_cost -= base_cost * diff * FATIGUE_REDUCTION_PER_INT
	else if(stat_value < SPELL_SCALING_THRESHOLD)
		var/diff = SPELL_SCALING_THRESHOLD - stat_value
		new_cost += base_cost * diff * FATIGUE_REDUCTION_PER_INT

	// Weapon-in-hand penalty
	if(weapon_penalty_active)
		new_cost += base_cost * WEAPON_CAST_PENALTY

	return max(new_cost, 0.1)

/// Checks if the owner of the spell can currently cast it.
/// Does not check anything involving potential targets.
/datum/action/cooldown/spell/proc/can_cast_spell(feedback = TRUE)
	if(!owner)
		CRASH("[type] - can_cast_spell called on a spell without an owner!")

	if(!(spell_flags & SPELL_IGNORE_SPELLBLOCK) && (HAS_TRAIT(owner, TRAIT_SPELLBLOCK) || HAS_TRAIT(owner, TRAIT_SPELLCOCKBLOCK)))
		if(feedback)
			owner.balloon_alert(owner, "Can't focus on casting...")
		return FALSE

	if(HAS_TRAIT(owner, TRAIT_SPELL_VAMPIRE_BLOCK))
		if(feedback)
			owner.balloon_alert(owner, "My vitae drowns out the spell!")
		return FALSE

	if(HAS_TRAIT(owner, TRAIT_CURSE_NOC))
		if(feedback)
			owner.balloon_alert(owner, "My magicka has left me...")
		return FALSE

	if(owner.mind?.has_spellmiracle_block_antag())
		if(primary_resource_type == SPELL_COST_DEVOTION || secondary_resource_type == SPELL_COST_DEVOTION)
			if(feedback)
				owner.balloon_alert(owner, "The gods reject what I am!")
			return FALSE
		if(source_aspect)
			if(feedback)
				owner.balloon_alert(owner, "The arcyne rejects what I am!")
			return FALSE

	var/mob/living/sanctuary_caster = owner
	if(istype(sanctuary_caster))
		if(GLOB.church_devotion?.blocks_inhumen_miracles(sanctuary_caster))
			if(primary_resource_type == SPELL_COST_DEVOTION || GLOB.church_devotion.is_inhumen_patron_miracle(type))
				if(feedback)
					sanctuary_caster.balloon_alert(sanctuary_caster, "I stand on sacred ground! The ascendant's influence cannot reach here!")
				return FALSE

	// Vampires may only use T1 and lesser miracles, for self heal and disguise, more powerful miracles are denied - If you metacheck this I'll skrill you.
	if(owner.mind?.has_antag_datum(/datum/antagonist/vampire))
		var/vamp_miracle_tier = get_miracle_tier(type)
		if(!isnull(vamp_miracle_tier) && vamp_miracle_tier > CLERIC_T1)
			if(feedback)
				owner.balloon_alert(owner, "I cannot disguise my nature to use such powers!")
			return FALSE

	var/mob/living/living_owner = owner
	if(istype(living_owner) && living_owner.has_status_effect(/datum/status_effect/debuff/clickcd))
		if(feedback)
			owner.balloon_alert(owner, "I can't act yet!")
		return FALSE

	if(!(spell_requirements & SPELL_CASTABLE_WHILE_MOUNTED) && owner.client && owner.buckled && isliving(owner.buckled))
		if(feedback)
			owner.balloon_alert(owner, "Too distracted riding to cast!")
		return FALSE

	if((spell_requirements & SPELL_REQUIRES_CMODE) && !owner.cmode)
		if(feedback)
			owner.balloon_alert(owner, "Only in combat mode!")
		return FALSE

	for(var/datum/action/cooldown/spell/spell in owner.actions)
		if(spell == src)
			continue
		if(spell.currently_charging)
			if(feedback)
				owner.balloon_alert(owner, "Already channeling!")
			return FALSE

	if(!check_cost(feedback = feedback))
		return FALSE

	// Certain spells are not allowed on the centcom zlevel
	var/turf/caster_turf = owner.loc
	if(!istype(caster_turf))
		if(feedback)
			owner.balloon_alert(owner, "Cannot cast here!")
		return FALSE // no spell casting when you're inside something please
	if((spell_requirements & SPELL_REQUIRES_STATION) && is_centcom_level(caster_turf.z))
		if(feedback)
			owner.balloon_alert(owner, "Cannot cast here!")
		return FALSE

	if((spell_requirements & SPELL_REQUIRES_MIND) && !owner.mind)
		// No point in feedback here, as mindless mobs aren't players
		return FALSE

	// If the spell requires the user has no antimagic equipped, and they're holding antimagic
	// that corresponds with the spell's antimagic, then they can't actually cast the spell
	if((spell_requirements & SPELL_REQUIRES_NO_ANTIMAGIC) && owner.anti_magic_check())
		if(feedback)
			owner.balloon_alert(owner, "Antimagic is preventing casting!")
		return FALSE

	if(!can_invoke(feedback = feedback))
		return FALSE

	if(!ishuman(owner))
		if(spell_requirements & (SPELL_REQUIRES_HUMAN))
			if(feedback)
				owner.balloon_alert(owner, "Can only be cast by humans!")
			return FALSE

	if(LAZYLEN(required_items))
		if(!HAS_TRAIT(owner, TRAIT_HALLOWED))
			var/found = FALSE
			for(var/item_type in required_items)
				if(GLOB.church_devotion?.waives_miracle_psycross(owner, type, item_type))
					found = TRUE
					break
			for(var/obj/item/I in owner.contents)
				if(is_type_in_list(I, required_items))
					found = TRUE
					break
			if(!found && feedback)
				owner.balloon_alert(owner, "Missing something to cast!")
				return FALSE

	return TRUE

/datum/action/cooldown/spell/proc/get_impact_turfs(atom/center)
	. = list()
	var/turf/epicenter = get_turf(center)
	if(!epicenter || isnull(impact_radius))
		return
	for(var/turf/affected in range(impact_radius, epicenter))
		if(affected && !affected.GetComponent(/datum/component/active_evade))
			. += affected

/proc/get_visible_area_turfs(turf/center, radius)
	. = list()
	if(!center)
		return
	var/list/visible = get_hear(radius, center)
	for(var/turf/T in range(radius, center))
		if(T in visible)
			if(!T.GetComponent(/datum/component/active_evade))
				. += T

/**
 * Check if the target we're casting on is a valid target.
 * For self-casted spells, the target being checked (cast_on) is the caster.
 *
 * Return TRUE if cast_on is valid, FALSE otherwise
 */
/datum/action/cooldown/spell/proc/is_valid_target(atom/cast_on)
	if(click_to_activate && !self_cast_possible)
		if(cast_on == owner)
			owner.balloon_alert(owner, "Can't self cast!")
			return FALSE

	if((spell_requirements & SPELL_REQUIRES_TARGET_CMODE) && isliving(cast_on))
		var/mob/living/living_target = cast_on
		if(!living_target.cmode)
			owner.balloon_alert(owner, "They aren't ready to fight!")
			return FALSE

	return TRUE

// The actual cast chain occurs here, in Activate().
// You should generally not be overriding or extending Activate() for spells.
// Defer to any of the cast chain procs instead.
/datum/action/cooldown/spell/Activate(atom/target)
	SHOULD_NOT_OVERRIDE(TRUE)

	// Pre-casting of the spell
	// Pre-cast is the very last chance for a spell to cancel
	// Stuff like target input can go here.
	var/precast_result = before_cast(target)
	if(precast_result & SPELL_CANCEL_CAST)
		if(charge_required)
			cancel_casting()
		return FALSE

	// Extra safety
	if(!check_cost())
		if(charge_required && click_to_activate && !channel_cast && owner?.client)
			UnregisterSignal(owner.client, list(COMSIG_CLIENT_MOUSEDOWN, COMSIG_CLIENT_MOUSEUP))
			RegisterSignal(owner.client, COMSIG_CLIENT_MOUSEDOWN, PROC_REF(start_casting))
		return FALSE

	// Check for weapon-in-hand penalty before cast
	weapon_penalty_active = check_weapon_in_hand()
	if(weapon_penalty_active)
		if(ishuman(owner))
			var/mob/living/carbon/human/wpn_check = owner
			var/has_weapon_now = FALSE
			for(var/obj/item/held in list(wpn_check.get_active_held_item(), wpn_check.get_inactive_held_item()))
				if(istype(held, /obj/item/gun))
					has_weapon_now = TRUE
					break
				if(!istype(held, /obj/item/rogueweapon) || istype(held, /obj/item/rogueweapon/shield))
					continue
				var/obj/item/rogueweapon/W = held
				if(!W.is_implement)
					has_weapon_now = TRUE
					break
			if(has_weapon_now)
				to_chat(owner, span_warning("Holding a weapon interferes with my arcyne conduits! This spell is more exhausting than usual."))
			else
				to_chat(owner, span_warning("My hands still tingle from holding a weapon - my arcyne conduits are disrupted! This spell is more exhausting than usual."))

	// Break invisibility on spell cast, same as proc_holder spells
	if(breaks_invisibility)
		if(owner.mob_timers[MT_INVISIBILITY] > world.time)
			owner.mob_timers[MT_INVISIBILITY] = world.time
			owner.update_sneak_invis(reset = TRUE)
		if(isliving(owner))
			var/mob/living/L = owner
			if(L.rogue_sneaking)
				L.mob_timers[MT_FOUNDSNEAK] = world.time
				L.update_sneak_invis(reset = TRUE)

	// Actually cast the spell. Main effects go here
	var/cast_result = cast(target)

	// If cast() returns FALSE, the spell fizzled - skip cooldown, cost, and feedback
	if(cast_result == FALSE)
		weapon_penalty_active = FALSE
		if(charge_required && click_to_activate && !channel_cast && owner?.client)
			UnregisterSignal(owner.client, list(COMSIG_CLIENT_MOUSEDOWN, COMSIG_CLIENT_MOUSEUP))
			RegisterSignal(owner.client, COMSIG_CLIENT_MOUSEDOWN, PROC_REF(start_casting))
		build_all_button_icons()
		return FALSE

	if(QDELETED(src))
		return TRUE

	if(owner && is_cancel_penalized())
		owner.spell_cancel_streak = 0

	// Spell succeeded - do invocation and sound effects after cast
	// Placed after cast() so failed casts don't trigger invocations
	// Spells that need pre-cast invocation (e.g. teleports) should call spell_feedback() manually in cast()
	if(!(precast_result & SPELL_NO_FEEDBACK))
		spell_feedback(owner)

	if(isliving(owner))
		var/mob/living/L = owner
		// Special case: if this is a miracle, and we're a heretic, we flag the target with a higher index false-positive chance
		if((primary_resource_type == SPELL_COST_DEVOTION || secondary_resource_type == SPELL_COST_DEVOTION) && istype(L.patron, /datum/patron/inhumen))
			ADD_TRAIT(target, TRAIT_ASCENDENT_MIRACLED, TRAIT_GENERIC)

	if(!(precast_result & SPELL_NO_IMMEDIATE_COOLDOWN))
		// The entire spell is done, start the actual cooldown at its adjusted duration
		StartCooldown(get_adjusted_cooldown())

	var/spent = 0
	if(!(precast_result & SPELL_NO_IMMEDIATE_COST))
		// Invoke the base cost of the spell based on primary/secondary resource types
		spent = invoke_cost()

	apply_residual_focus(spent)

	if(attunement_school)
		var/obj/item/rogueweapon/implement = get_held_implement(owner)
		implement?.attune_implement(spell_color, attunement_school)

	weapon_penalty_active = FALSE

	// And then proceed with the aftermath of the cast
	// Final effects that happen after all the casting is done can go here
	after_cast(target)
	build_all_button_icons()

	return TRUE

/datum/action/cooldown/spell/proc/can_cast_cross_z()
	return allow_cross_z

/**
 * Actions done before the actual cast is called.
 * This is the last chance to cancel the spell from being cast.
 *
 * Can be used for target selection or to validate checks on the caster (cast_on).
 *
 * Returns a bitflag.
 * - SPELL_CANCEL_CAST will stop the spell from being cast.
 * - SPELL_NO_FEEDBACK will prevent the spell from calling [proc/spell_feedback] on cast. (invocation, sounds)
 * - SPELL_NO_IMMEDIATE_COOLDOWN will prevent the spell from starting its cooldown between cast and before after_cast.
 * - SPELL_NO_IMMEDIATE_COST will prevent the spell from charging its cost between cast and before after_cast.
 */
/datum/action/cooldown/spell/proc/before_cast(atom/cast_on)
	SHOULD_CALL_PARENT(TRUE)

	var/sig_return = SEND_SIGNAL(src, COMSIG_SPELL_BEFORE_CAST, cast_on)
	if(owner)
		sig_return |= SEND_SIGNAL(owner, COMSIG_MOB_BEFORE_SPELL_CAST, src, cast_on)

	if(click_to_activate)
		if(sig_return & SPELL_CANCEL_CAST)
			return sig_return

		if(!can_cast_cross_z())
			var/turf/caster_t = get_turf(owner)
			var/turf/target_t = get_turf(cast_on)
			if(caster_t && target_t && caster_t.z != target_t.z)
				to_chat(owner, span_warning("I can't reach that from here!"))
				return sig_return | SPELL_CANCEL_CAST

		if(get_dist(owner, cast_on) > cast_range)
			owner.balloon_alert(owner, "Too far away!")
			return sig_return | SPELL_CANCEL_CAST

		if((primary_resource_type == SPELL_COST_DEVOTION) && HAS_TRAIT(cast_on, TRAIT_ATHEISM_CURSE))
			if(isliving(cast_on))
				var/mob/living/L = cast_on
				L.visible_message(
					span_danger("[L] recoils in disgust!"),
					span_userdanger("These fools are trying to cure me with religion!!")
				)
			return sig_return | SPELL_CANCEL_CAST

		//Psydonites/Vheslynites feel nothing
		if((primary_resource_type == SPELL_COST_DEVOTION) && HAS_TRAIT(cast_on, TRAIT_PSYDONITE) && !(spell_flags & SPELL_PSYDON) || HAS_TRAIT(cast_on, TRAIT_UNFORGIVABLE) && !(spell_flags & SPELL_PSYDON))
			cast_on.visible_message(span_info("[cast_on] stirs for a moment, the miracle dissipates."), span_blue("A dull warmth swells in your heart, only to fade as quickly as it arrived."))
			playsound(cast_on, 'sound/magic/PSY.ogg', 100, FALSE, -1)
			owner.playsound_local(owner, 'sound/magic/PSY.ogg', 100, FALSE, -1)
			return sig_return | SPELL_CANCEL_CAST

	// An NPC has no mouse to hold, so it charges through a do_after even on click-to-activate spells.
	if(charge_required && (!click_to_activate || channel_cast || npc_controlled()))
		// Use a simple do_after for non-click charge spells
		var/require_no_move = (spell_requirements & SPELL_REQUIRES_NO_MOVE)
		on_start_charge()
		charge_started_at = world.time
		charge_target_time = charge_time
		apply_charge_intent()
		var/kick_cancels = npc_controlled()
		if(kick_cancels)
			RegisterSignal(owner, COMSIG_MOB_KICKED_SUCCESSFUL, PROC_REF(signal_cancel), TRUE)
		var/success = TRUE
		if(!do_after(owner, charge_time, needhand = FALSE, extra_checks = CALLBACK(src, PROC_REF(do_after_checks), owner, cast_on), no_interrupt = !require_no_move, allow_movement = !require_no_move))
			success = FALSE
			sig_return |= SPELL_CANCEL_CAST
		if(kick_cancels && owner)
			UnregisterSignal(owner, COMSIG_MOB_KICKED_SUCCESSFUL)

		if(currently_charging) // in case charging was interrupted elsewhere
			on_end_charge(success)
		if(channel_cast)
			charged = FALSE

	if(!(sig_return & SPELL_CANCEL_CAST) && npc_controlled() && !npc_cast_safe(cast_on))
		npc_aborted = TRUE
		sig_return |= SPELL_CANCEL_CAST

	return sig_return

/datum/action/cooldown/spell/proc/do_after_checks(mob/owner, atom/cast_on)
	if(!currently_charging)
		return FALSE
	if(!can_cast_spell(TRUE))
		return FALSE
	if(channel_cast && get_dist(owner, cast_on) > cast_range)
		return FALSE
	if(!is_valid_target(cast_on))
		return FALSE
	return TRUE

/**
 * Actions done as the main effect of the spell.
 *
 * For spells without a click intercept, [cast_on] will be the owner.
 * For click spells, [cast_on] is whatever the owner clicked on in casting the spell.
 */
/datum/action/cooldown/spell/proc/cast(atom/cast_on)
	SHOULD_CALL_PARENT(TRUE)

	SEND_SIGNAL(src, COMSIG_SPELL_CAST, cast_on)
	record_featured_object_stat(FEATURED_STATS_SPELLS, name)
	if(owner)
		SEND_SIGNAL(owner, COMSIG_MOB_CAST_SPELL, src, cast_on)
		if(owner.ckey)
			owner.log_message("cast the spell [name][cast_on != owner ? " on / at [key_name_admin(cast_on)]":""].", LOG_ATTACK)
			if(cast_on != owner)
				cast_on.log_message("affected by spell [name] by [key_name_admin(owner)].", LOG_ATTACK)

/**
 * Actions done after the main cast is finished.
 * This is called after the cooldown's already begun.
 *
 * It can be used to apply late spell effects where order matters
 * (for example, causing smoke *after* a teleport occurs in cast())
 * or to clean up variables or references post-cast.
 */
/datum/action/cooldown/spell/proc/after_cast(atom/cast_on)
	SHOULD_CALL_PARENT(TRUE)

	SEND_SIGNAL(src, COMSIG_SPELL_AFTER_CAST, cast_on)
	if(!owner)
		return

	SEND_SIGNAL(owner, COMSIG_MOB_AFTER_SPELL_CAST, src, cast_on)

	// Casting while guarding breaks guard stance with a strain
	if(isliving(owner))
		var/mob/living/guarding_caster = owner
		if(guarding_caster.has_status_effect(/datum/status_effect/buff/clash))
			guarding_caster.bad_guard(span_warning("I can't focus while casting spells!"), cheesy = TRUE)

	if(ishuman(owner))
		var/mob/living/carbon/human/H = owner
		if(!ignore_combat_tag)
			H.changeNext_inCombat(IN_COMBAT_DELAY)

	// Sparks and smoke can only occur if there's an owner to source them from.
	if(sparks_amt)
		do_sparks(sparks_amt, FALSE, get_turf(owner))

	if(ispath(smoke_type, /datum/effect_system/smoke_spread))
		var/datum/effect_system/smoke_spread/smoke = new smoke_type()
		smoke.set_up(smoke_amt, loca = get_turf(owner))
		smoke.start()

	clear_cast_effect(owner)

	// Clean up glow
	if(spell_glow_light)
		QDEL_NULL(spell_glow_light)

	if(has_visual_effects)
		var/mob/living/living_owner = owner
		living_owner.finish_spell_visual_effects(spell_color)

	// Reset mouse pointer
	if(owner.client)
		owner.client.mouse_pointer_icon = 'icons/effects/mousemice/human.dmi'

/// Announces the wind-up. Called at the head of whichever commitment phase the spell uses.
/datum/action/cooldown/spell/proc/announce_telegraph(mob/living/caster)
	if(QDELETED(caster))
		return
	if(telegraph_sound)
		playsound(get_turf(caster), telegraph_sound, 100, TRUE)

/// Roots the caster for `duration`. No-op unless the spell opts in via freeze_cast.
/// The duration is a safety cap - the commitment path that applied it is expected to clear it.
/datum/action/cooldown/spell/proc/apply_cast_freeze(mob/living/caster, duration)
	if(!freeze_cast || !isliving(caster) || duration <= 0)
		return
	caster.Immobilize(duration, ignore_canstun = TRUE)

/datum/action/cooldown/spell/proc/clear_cast_freeze(mob/living/caster)
	if(!freeze_cast || !isliving(caster))
		return
	caster.SetImmobilized(0, ignore_canstun = TRUE)

/// Shows/hides the overhead cast rune. Shared by the charge-up and telegraph-windup paths.
/datum/action/cooldown/spell/proc/show_cast_effect(mob/caster)
	if(mob_charge_effect && !QDELETED(caster))
		caster.vis_contents |= mob_charge_effect

/datum/action/cooldown/spell/proc/clear_cast_effect(mob/caster)
	if(mob_charge_effect && !QDELETED(caster))
		caster.vis_contents -= mob_charge_effect

/// Opens the caster up for recovery_time after the spell resolves. Callers decide when the spell has
/// actually resolved - instant spells can fire this from after_cast, telegraphed ones only once the hit lands.
/datum/action/cooldown/spell/proc/start_recovery(mob/living/caster)
	if(!recovery_time || QDELETED(caster))
		clear_recovery_penalty(caster)
		return
	if(recovery_status)
		caster.apply_status_effect(recovery_status, recovery_time)
	caster.apply_status_effect(/datum/status_effect/debuff/clickcd, recovery_time)
	set_recovery_penalty(caster)
	sleep(recovery_time)
	clear_recovery_penalty(caster)

/datum/action/cooldown/spell/proc/set_recovery_penalty(mob/living/caster)
	if(recovery_slowdown <= CHARGING_SLOWDOWN_NONE || QDELETED(caster))
		return
	caster.add_movespeed_modifier(MOVESPEED_ID_SPELL_RECOVERY, TRUE, 100, override = TRUE, multiplicative_slowdown = recovery_slowdown)

/datum/action/cooldown/spell/proc/clear_recovery_penalty(mob/living/caster)
	caster?.remove_movespeed_modifier(MOVESPEED_ID_SPELL_RECOVERY)

/// Provides feedback after a spell cast occurs, in the form of a cast sound and/or invocation
/datum/action/cooldown/spell/proc/spell_feedback(mob/living/invoker)
	if(!invoker)
		return

	///even INVOCATION_NONE should go through this because the signal might change that
	invocation(invoker)

	if(sound)
		playsound(owner, sound, 60, TRUE)

/// The invocation that accompanies the spell, called from spell_feedback() before cast().
/datum/action/cooldown/spell/proc/invocation(mob/living/invoker)
	if(!invocations)
		return
	if(istext(invocations))
		invocations = list(invocations)
	if(!islist(invocations) || !length(invocations))
		return

	var/chosen_invocation = pick(invocations)
	//lists can be sent by reference, a string would be sent by value
	var/list/invocation_list = list(chosen_invocation, invocation_type)
	SEND_SIGNAL(invoker, COMSIG_MOB_PRE_INVOCATION, src, invocation_list)
	var/used_invocation_message = invocation_list[INVOCATION_MESSAGE]
	var/used_invocation_type = invocation_list[INVOCATION_TYPE]

	switch(used_invocation_type)
		if(INVOCATION_SHOUT)
			invoker.say(used_invocation_message, forced = "spell ([src])", language = /datum/language/common)

		if(INVOCATION_WHISPER)
			invoker.whisper(used_invocation_message, forced = "spell ([src])", language = /datum/language/common)

		if(INVOCATION_EMOTE)
			invoker.visible_message(
				span_danger(capitalize(replacetext(used_invocation_message, "%CASTER", invoker.name)))
			)

/// When we start charging the spell called from set_click_ability or start_casting
/datum/action/cooldown/spell/proc/on_start_charge()
	set waitfor = 0
	currently_charging = TRUE
	fully_charged = FALSE
	fully_charged_at = 0
	hold_instability = 0
	hold_warned = 0
	next_hold_shake = 0
	if(owner)
		owner.tempfixeye = TRUE
		if(!owner.fixedeye)
			owner.nodirchange = TRUE
		owner.channeling_spell = src
		announce_telegraph(owner)
		if(is_ranged_attack && isliving(owner))
			var/mob/living/caster = owner
			caster.notify_ranged_windup(charge_time)
		apply_cast_freeze(owner, charge_time)
	STOP_PROCESSING(SSfastprocess, src)
	START_PROCESSING(SSmousecharge, src)
	build_all_button_icons(UPDATE_BUTTON_STATUS|UPDATE_BUTTON_BACKGROUND)

	if(charge_slowdown)
		owner.add_movespeed_modifier(MOVESPEED_ID_SPELL_CASTING, override = TRUE, multiplicative_slowdown = charge_slowdown)

	if(charge_sound_instance)
		playsound(owner, charge_sound_instance, 50, FALSE, channel = CHANNEL_CHARGED_SPELL)

	show_cast_effect(owner)

	// Spell glow light
	if(glow_intensity && spell_color && isliving(owner))
		if(spell_glow_light)
			QDEL_NULL(spell_glow_light)
		var/mob/living/L = owner
		spell_glow_light = L.mob_light(spell_color, glow_intensity, FLASH_LIGHT_SPELLGLOW)

	// Rune-under + particles
	if(has_visual_effects)
		var/mob/living/caster = owner
		caster.start_spell_visual_effects(spell_color)

	// Mouse charge pointer
	if(owner.client)
		owner.client.mouse_pointer_icon = 'icons/effects/mousemice/swang/acharging.dmi'

	if(charge_message)
		owner.balloon_alert(owner, charge_message)

	if(spell_requirements & SPELL_REQUIRES_NO_MOVE)
		owner.balloon_alert(owner, "Be still while channelling...")

	if(owner?.mmb_intent)
		owner.mmb_intent_change(null)

/// When finish charging the spell called from set_click_ability or try_casting
/// This does not mean we succeeded in charging the spell just that we did mouseUp/ended the do_after
/datum/action/cooldown/spell/proc/on_end_charge(success, quiet = FALSE)
	if(owner)
		owner.tempfixeye = FALSE
		if(!owner.fixedeye)
			owner.nodirchange = FALSE
	end_charging()
	. = success
	if(success)
		charged = TRUE
		return
	if(owner && !quiet)
		owner.balloon_alert(owner, "Channeling was interrupted!")

/// End the charging cycle
/datum/action/cooldown/spell/proc/end_charging()
	currently_charging = FALSE
	fully_charged = FALSE
	fully_charged_at = 0
	hold_warned = 0
	next_hold_shake = 0
	charge_started_at = null
	charge_started_realtime = 0
	charge_target_time = null
	// Only drop the cache if we're not about to enter the "charged, waiting to fire" phase
	// (charge-then-click spells). Caller sets charged=TRUE after this returns on success.
	if(owner?.channeling_spell == src && !charged)
		owner.channeling_spell = null
	STOP_PROCESSING(SSmousecharge, src)
	build_all_button_icons(UPDATE_BUTTON_STATUS|UPDATE_BUTTON_BACKGROUND)

	// Clean up glow before the owner guard below - the light is owner-independent and
	// must be dropped even if owner is gone, or it lingers on the mob permanently.
	if(spell_glow_light)
		QDEL_NULL(spell_glow_light)

	if(!owner)
		return

	if(owner.client)
		UnregisterSignal(owner.client, list(COMSIG_CLIENT_MOUSEDOWN, COMSIG_CLIENT_MOUSEUP))
	UnregisterSignal(owner, list(COMSIG_MOB_LOGOUT, COMSIG_MOB_DEATH, COMSIG_MOVABLE_MOVED, COMSIG_MOB_KICKED_SUCCESSFUL, COMSIG_CARBON_SWAPHANDS))
	clear_charge_intent()
	clear_cast_freeze(owner)

	// When charging ends, other spells may have had their buttons stuck red
	// because can_cast_spell() returned FALSE while we were charging.
	// Rebuild their icons now so they re-evaluate IsAvailable().
	for(var/datum/action/cooldown/spell/other_spell in owner.actions)
		if(other_spell == src)
			continue
		other_spell.build_all_button_icons(UPDATE_BUTTON_STATUS)

	if(charge_slowdown)
		owner.remove_movespeed_modifier(MOVESPEED_ID_SPELL_CASTING)

	if(charge_sound_instance)
		owner.stop_sound_channel(CHANNEL_CHARGED_SPELL)
		playsound(owner, sound(null, repeat = 0), 50, FALSE, channel = CHANNEL_CHARGED_SPELL)

	clear_cast_effect(owner)

	if(has_visual_effects)
		var/mob/living/caster = owner
		caster.cancel_spell_visual_effects()

	// Reset mouse pointer
	if(owner.client)
		owner.client.mouse_pointer_icon = 'icons/effects/mousemice/human.dmi'

	// Always restore the spell to "selected and listening" if it's still the active click intercept.
	// This prevents dead-spell states where charging ends but no input handler is registered.
	if(click_to_activate && charge_required && !channel_cast && owner?.client)
		RegisterSignal(owner.client, COMSIG_CLIENT_MOUSEDOWN, PROC_REF(start_casting))

/datum/action/cooldown/spell/proc/apply_charge_intent()
	var/mob/living/living_owner = owner
	if(charge_swingdelay_type == SWINGDELAY_NORMAL || !istype(living_owner))
		return
	var/charge_dur = charge_swingdelay_duration || ((charge_time || 0) + 20)
	switch(charge_swingdelay_type)
		if(SWINGDELAY_PENALTY)
			living_owner.apply_status_effect(/datum/status_effect/swingdelay/penalty, charge_dur)
		if(SWINGDELAY_CANCEL, SWINGDELAY_CANCELSLOW)
			living_owner.apply_status_effect(/datum/status_effect/swingdelay/disrupt, charge_dur, (charge_swingdelay_type == SWINGDELAY_CANCELSLOW))
			living_owner.AddElement(/datum/element/relay_attackers)
			RegisterSignal(living_owner, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(signal_cancel), TRUE)

/datum/action/cooldown/spell/proc/clear_charge_intent()
	var/mob/living/living_owner = owner
	if(charge_swingdelay_type == SWINGDELAY_NORMAL || !istype(living_owner))
		return
	living_owner.remove_status_effect(/datum/status_effect/swingdelay/penalty)
	living_owner.remove_status_effect(/datum/status_effect/swingdelay/disrupt)
	if(charge_swingdelay_type == SWINGDELAY_CANCEL || charge_swingdelay_type == SWINGDELAY_CANCELSLOW)
		UnregisterSignal(living_owner, COMSIG_ATOM_WAS_ATTACKED)

/// Keep the charge swingdelay penalty topped up while the spell is held ready, so the
/// caster stays committed/vulnerable for the whole hold, not just the charge window.
/datum/action/cooldown/spell/proc/refresh_charge_intent()
	var/mob/living/living_owner = owner
	if(charge_swingdelay_type == SWINGDELAY_NORMAL || !istype(living_owner))
		return
	var/datum/status_effect/swingdelay/SW
	switch(charge_swingdelay_type)
		if(SWINGDELAY_PENALTY)
			SW = living_owner.has_status_effect(/datum/status_effect/swingdelay/penalty)
		if(SWINGDELAY_CANCEL, SWINGDELAY_CANCELSLOW)
			SW = living_owner.has_status_effect(/datum/status_effect/swingdelay/disrupt)
	if(!SW || SW.duration == -1)
		return
	if(SW.duration - world.time > 1 SECONDS)
		return
	SW.duration = world.time + (charge_swingdelay_duration || 20) + 3 SECONDS
	SW.renew_mob_effect()

/datum/action/cooldown/spell/proc/is_committed_channel()
	if(charge_swingdelay_type == SWINGDELAY_NORMAL)
		return FALSE
	return currently_charging || charged

/// Bypass the straining / mouse hold mechanics for NPC
/datum/action/cooldown/spell/proc/is_held_ready()
	return charge_required && click_to_activate && !channel_cast && !npc_controlled()

/datum/action/cooldown/spell/proc/has_hold_cap()
	return is_held_ready() && !charge_then_click && hold_max_time > hold_grace_time

/datum/action/cooldown/spell/proc/handle_hold_instability(held_for)
	if(!has_hold_cap())
		return
	hold_instability = clamp((held_for - hold_grace_time) / (hold_max_time - hold_grace_time), 0, 1)

	var/mob/living/living_owner = owner
	if(!istype(living_owner))
		return

	if(world.time >= next_hold_shake)
		living_owner.do_jitter_animation(round(hold_instability * 300))
		shake_camera(living_owner, 2, 0.05 + (hold_instability * 0.15))
		next_hold_shake = world.time + round(9 - (hold_instability * 6), 1)

	if(!hold_warned)
		hold_warned = 1
		living_owner.balloon_alert_to_viewers("<font color='#d4d36c'>Straining</font>")
	else if(hold_warned < 2 && hold_instability >= 0.66)
		hold_warned = 2
		living_owner.balloon_alert_to_viewers("<font color='#a8665a'>Unraveling</font>")

/datum/action/cooldown/spell/proc/tear_loose()
	var/mob/living/living_owner = owner
	if(istype(living_owner))
		living_owner.do_jitter_animation(600)
		shake_camera(living_owner, 4, 0.4)
		living_owner.balloon_alert_to_viewers("<font color='#bb2b2b'>The spell unravels!</font>", "<font color='#bb2b2b'>The spell unravels — the backlash guts me!</font>")
		playsound(living_owner, 'sound/magic/magic_nulled.ogg', 60, TRUE)
	cancel_casting(voluntary = TRUE, cost_mult_override = SPELL_HOLD_TEAR_COST)

/datum/action/cooldown/spell/proc/is_cancel_penalized()
	if(!cancel_penalty_mult)
		return FALSE
	if(!source_aspect || ispath(source_aspect, /datum/magic_aspect/pseudo))
		return FALSE
	return TRUE

/// Whether the charge window has elapsed. Credits real held time so tick lag can't eat a full charge.
/datum/action/cooldown/spell/proc/charge_complete()
	if(world.time >= (charge_started_at + charge_target_time))
		return TRUE
	if(charge_started_realtime && (REALTIMEOFDAY - charge_started_realtime) >= charge_target_time)
		return TRUE
	return FALSE

/datum/action/cooldown/spell/proc/past_cancel_commitment()
	if(fully_charged || charged)
		return TRUE
	if(charge_target_time <= 0 || !charge_started_at)
		return FALSE
	return (world.time - charge_started_at) >= max(charge_target_time * CANCEL_GRACE_FRACTION, CANCEL_GRACE_MINIMUM)

/datum/action/cooldown/spell/proc/count_cancel()
	if(!owner || !is_cancel_penalized())
		return 0
	var/last = owner.mob_timers[MT_SPELL_CANCEL]
	if(!last || world.time > last + CANCEL_STREAK_WINDOW)
		owner.spell_cancel_streak = 0
	owner.spell_cancel_streak++
	owner.mob_timers[MT_SPELL_CANCEL] = world.time
	return owner.spell_cancel_streak

/datum/action/cooldown/spell/proc/apply_cancel_penalty(was_fully_charged, cost_mult_override = 0, streak = 1)
	if(!owner)
		return
	streak = max(streak, 1)

	var/penalty_cooldown = min(round(get_adjusted_cooldown() * CANCEL_PENALTY_COOLDOWN * cancel_penalty_mult), CANCEL_PENALTY_COOLDOWN_MAX) * streak
	if(penalty_cooldown > 0)
		StartCooldown(penalty_cooldown)

	if(!cost_mult_override)
		if(streak > 1)
			owner.balloon_alert_to_viewers("Fumbles the spell!", "Canceled again! [streak]x penalty!")
		else
			owner.balloon_alert(owner, was_fully_charged ? "Canceled! Full cost applied!" : "Canceled! Partial cost applied!")

	// Last, because a drain that caps the stamina bar emotes and sleeps.
	var/cost_mult = (cost_mult_override || (was_fully_charged ? CANCEL_PENALTY_COST_CHARGED : CANCEL_PENALTY_COST_PARTIAL)) * cancel_penalty_mult * streak
	invoke_resource_cost(primary_resource_type, primary_resource_cost * cost_mult)
	invoke_resource_cost(secondary_resource_type, secondary_resource_cost * cost_mult)

/// Cancel casting and all its effects.
/// [voluntary] must only be TRUE when the caster themselves backed out.
/datum/action/cooldown/spell/proc/cancel_casting(voluntary = FALSE, cost_mult_override = 0)
	if(QDELETED(src)) // Timer
		return
	if(auto_cancel_timer)
		deltimer(auto_cancel_timer)
		auto_cancel_timer = null

	var/streak = (voluntary && !cost_mult_override) ? count_cancel() : 0
	var/penalise = voluntary && is_cancel_penalized() && (streak > 1 || past_cancel_commitment())
	var/was_fully_charged = fully_charged || charged

	charged = FALSE
	end_charging() // end_charging() handles MOUSEDOWN re-registrations
	reset_spell_cooldown()

	if(!penalise)
		return FALSE
	// Async so the stamina drain (which can emote) leaves the SIGNAL_HANDLER call stack.
	INVOKE_ASYNC(src, PROC_REF(apply_cancel_penalty), was_fully_charged, cost_mult_override, streak)
	return TRUE

/// Checks if the current OWNER of the spell is in a valid state to say the spell's invocation
/datum/action/cooldown/spell/proc/can_invoke(feedback = TRUE)
	if(spell_requirements & SPELL_CASTABLE_WITHOUT_INVOCATION)
		return TRUE

	if(invocation_type == INVOCATION_NONE)
		return TRUE

	var/mob/living/living_owner = owner
	if(invocation_type == INVOCATION_EMOTE && HAS_TRAIT(living_owner, TRAIT_EMOTEMUTE))
		if(feedback)
			owner.balloon_alert(owner, "Can't position your hands correctly to invoke!")
		return FALSE

	if((invocation_type == INVOCATION_WHISPER || invocation_type == INVOCATION_SHOUT) && !ignore_can_speak && !living_owner.can_speak_vocal())
		if(feedback)
			owner.balloon_alert(owner, "Can't get the words out to invoke!")
		return FALSE

	return TRUE

/// Resets the cooldown of the spell, sending COMSIG_SPELL_CAST_RESET
/// and allowing it to be used immediately (+ updating button icon accordingly)
/datum/action/cooldown/spell/proc/reset_spell_cooldown()
	SEND_SIGNAL(src, COMSIG_SPELL_CAST_RESET)
	next_use_time = min(next_use_time, world.time) // Fully refund whatever cooldown was applied (adjusted or not) so the spell is ready now
	build_all_button_icons()

/// Generate HTML for the OOC encyclopedia entry.
/datum/action/cooldown/spell/proc/generate_wiki_html(mob/user)
	var/s_range
	if(self_cast_possible && !click_to_activate)
		s_range = "Self"
	else
		s_range = "[cast_range] tiles"

	var/s_invocation_type = "None"
	switch(invocation_type)
		if(INVOCATION_SHOUT)
			s_invocation_type = "Shout"
		if(INVOCATION_WHISPER)
			s_invocation_type = "Whisper"
		if(INVOCATION_EMOTE)
			s_invocation_type = "Emote"

	var/s_invocations = "None"
	if(length(invocations))
		s_invocations = invocations.Join(", ")

	var/s_cost = "[primary_resource_cost] stamina"
	if(primary_resource_type == SPELL_COST_DEVOTION)
		s_cost = "[primary_resource_cost] devotion"
	else if(primary_resource_type == SPELL_COST_BLOOD)
		s_cost = "[primary_resource_cost] blood"
	else if(primary_resource_type == SPELL_COST_NONE)
		s_cost = "None"

	var/s_charge = "None"
	if(charge_required && charge_time)
		s_charge = "[charge_time / 10]s"

	var/s_damage = ""
	if(displayed_damage)
		s_damage = "<tr><th>Damage</th><td>[displayed_damage]</td></tr>"

	var/html = {"
		<h2>[name]</h2>
		[desc ? "<div class='recipe-desc'>[desc]</div>" : ""]
		<table>
			<tr><th>Tier</th><td>[spell_tier]</td></tr>
			[s_damage]
			<tr><th>Cost</th><td>[s_cost]</td></tr>
			<tr><th>Range</th><td>[s_range]</td></tr>
			<tr><th>Charge Time</th><td>[s_charge]</td></tr>
			<tr><th>Cooldown</th><td>[cooldown_time / 10]s</td></tr>
			<tr><th>Invocations</th><td>[s_invocations]</td></tr>
			<tr><th>Invocation Type</th><td>[s_invocation_type]</td></tr>
		</table>
	"}
	return html

/// Check if the spell is castable by cost. Checks both primary and secondary resources.
/datum/action/cooldown/spell/proc/check_cost(feedback = TRUE)
	if(!check_resource_available(primary_resource_type, primary_resource_cost, feedback))
		return FALSE
	if(!check_resource_available(secondary_resource_type, secondary_resource_cost, feedback))
		return FALSE
	return TRUE

/// Check if a specific resource type has enough to cover the cost.
/// INT scaling applies to stamina and energy costs. Devotion and blood pass through raw.
/datum/action/cooldown/spell/proc/check_resource_available(resource_type, base_cost, feedback = TRUE)
	var/mob/living/caster = owner
	switch(resource_type)
		if(SPELL_COST_NONE)
			return TRUE

		if(SPELL_COST_STAMINA)
			var/used_cost = get_adjusted_cost(base_cost)
			if(used_cost <= 0)
				return TRUE
			if(caster.stamina + used_cost > caster.max_stamina)
				if(feedback)
					owner.balloon_alert(owner, "Too exhausted to cast!")
				return FALSE
			return TRUE

		if(SPELL_COST_ENERGY)
			var/used_cost = get_adjusted_cost(base_cost)
			if(used_cost <= 0)
				return TRUE
			if(caster.energy < used_cost)
				if(feedback)
					owner.balloon_alert(owner, "Not enough energy to cast!")
				return FALSE
			return TRUE

		if(SPELL_COST_DEVOTION)
			// Devotion is not scaled by INT
			if(base_cost <= 0)
				return TRUE
			var/mob/living/carbon/human/H = caster
			if(!istype(H) || !H.devotion || H.devotion.devotion < base_cost)
				if(feedback)
					owner.balloon_alert(owner, "Devotion too weak!")
				return FALSE
			return TRUE

		if(SPELL_COST_BLOOD)
			if(base_cost <= 0)
				return TRUE
			if(caster.blood_volume - base_cost < BLOOD_VOLUME_BAD)
				if(feedback)
					owner.balloon_alert(owner, "Not enough blood!")
				return FALSE
			return TRUE

	return TRUE

/// Charge the owner with the cost of the spell. Drains both primary and secondary resources.
/// Returns the sum of stamina + energy spent. Refund does not touch devotion / blood.
/datum/action/cooldown/spell/proc/invoke_cost()
	if(!owner)
		return

	var/primary_spent = invoke_resource_cost(primary_resource_type, primary_resource_cost)
	var/secondary_spent = invoke_resource_cost(secondary_resource_type, secondary_resource_cost)

	var/refundable_total = 0
	if(primary_resource_type == SPELL_COST_STAMINA || primary_resource_type == SPELL_COST_ENERGY)
		refundable_total += (primary_spent || 0)
	if(secondary_resource_type == SPELL_COST_STAMINA || secondary_resource_type == SPELL_COST_ENERGY)
		refundable_total += (secondary_spent || 0)
	return refundable_total

/// Returns the highest-tier implement currently held by the user, or null.
/datum/action/cooldown/spell/proc/get_held_implement(mob/user)
	if(!ishuman(user))
		return null
	var/mob/living/carbon/human/H = user
	var/obj/item/rogueweapon/best
	for(var/obj/item/held in list(H.get_active_held_item(), H.get_inactive_held_item()))
		if(!istype(held, /obj/item/rogueweapon))
			continue
		var/obj/item/rogueweapon/W = held
		if(W.implement_refund > (best ? best.implement_refund : 0))
			best = W
	return best

/// Apply or extend the residual focus buff based on how much stamina/energy this cast drained
/// and which implement (if any) the caster is holding. No implement = no refund.
/datum/action/cooldown/spell/proc/apply_residual_focus(refundable_spent)
	if(refundable_spent <= 0)
		return
	var/obj/item/rogueweapon/implement = get_held_implement(owner)
	if(!implement?.implement_refund)
		return
	if(!isliving(owner))
		return
	var/pool = refundable_spent * implement.implement_refund
	if(pool <= 0)
		return
	var/mob/living/L = owner
	L.apply_status_effect(/datum/status_effect/buff/residual_focus, pool)

/// Drain a specific resource type by the given base cost.
/// INT scaling applies to stamina and energy. Devotion and blood use raw cost.
/datum/action/cooldown/spell/proc/invoke_resource_cost(resource_type, base_cost)
	if(resource_type == SPELL_COST_NONE)
		return

	switch(resource_type)
		if(SPELL_COST_STAMINA)
			var/used_cost = get_adjusted_cost(base_cost)
			if(used_cost <= 0)
				return
			var/mob/living/caster = owner
			caster.stamina_add(used_cost) // positive = add fatigue (drain green bar)
			return used_cost

		if(SPELL_COST_ENERGY)
			var/used_cost = get_adjusted_cost(base_cost)
			if(used_cost <= 0)
				return
			var/mob/living/caster = owner
			caster.energy_add(-used_cost) // negative = drain blue bar
			return used_cost

		if(SPELL_COST_DEVOTION)
			// Devotion is not scaled by INT
			if(base_cost <= 0)
				return
			var/mob/living/carbon/human/H = owner
			if(!istype(H))
				return
			H.devotion?.update_devotion(-base_cost)
			return base_cost

		if(SPELL_COST_BLOOD)
			if(base_cost <= 0)
				return
			var/mob/living/caster = owner
			caster.blood_volume = max(0, caster.blood_volume - base_cost)
			return base_cost

/// Examine the spell when shift-clicking the action button.
/datum/action/cooldown/spell/proc/examine(mob/user)
	var/list/inspec = list("<br><span class='notice'><b>[name]</b></span>")
	var/display_desc = get_display_desc(owner)
	if(display_desc)
		inspec += "\n[display_desc]"
	if(fluff_desc)
		inspec += "<br><details><summary><small>Learn More</small></summary><br>[span_notice(fluff_desc)]</details>"
	var/list/stats = get_spell_statistics(user)
	if(length(stats))
		inspec += "<br>" + stats.Join("<br>")
	to_chat(user, "[inspec.Join()]")

/datum/action/cooldown/spell/get_display_desc(mob/user)
	. = ..()
	if(!isliving(user))
		return .
	var/mob/living/caster = user
	if(cooldown_time && !istype(src, /datum/action/cooldown/spell/miracle) && (primary_resource_type == SPELL_COST_DEVOTION || secondary_resource_type == SPELL_COST_DEVOTION) && GLOB.church_devotion?.has_fragmented_upgrade(caster.patron, "faith"))
		. += "<br>" + span_honeyyellow("<b>Faith I:</b> The dominant-faith cooldown reduction is doubled when this spell uses adjusted cooldowns.")

/// Returns a list of spell statistics for examine display.
/// Mirrors proc_holder's get_spell_statistics.
/datum/action/cooldown/spell/proc/get_spell_statistics(mob/living/user)
	var/list/stats = list()

	// Activation mode
	if(!click_to_activate)
		stats += span_info("Activation: Self-cast")
	else if(charge_required && charge_then_click)
		stats += span_info("Activation: Hold middle-click to charge, then middle-click a target to cast")
	else if(charge_required)
		stats += span_info("Activation: Hold middle-click to charge, release to cast")
	else
		stats += span_info("Activation: Middle-click a target to cast")

	if(click_to_activate)
		stats += span_info("Range: [cast_range] tiles")
	else
		stats += span_info("Range: Self")

	var/display_charge = charge_time
	if(user && HAS_TRAIT(user, TRAIT_SWIFTCAST))
		display_charge = 0

	// Charge time
	if(display_charge > 0)
		stats += span_info("Charge time: [DisplayTimeText(display_charge)]")
		if(HAS_TRAIT(user, TRAIT_LEYLINE_HASTE))
			stats += span_info(" <font color='#00e1ff'>Ley Lines (-25%)</font>")
	else
		stats += span_info("Charge time: Instant")
		if(HAS_TRAIT(user, TRAIT_SWIFTCAST))
			stats += span_info(" <font color='#8c00ff'>(Swiftcast)</font>")

	if(display_charge > 0 && has_hold_cap())
		stats += span_info("Hold: [DisplayTimeText(hold_grace_time)] free, then it destabilizes and drains ever faster until it tears loose at [DisplayTimeText(hold_max_time)]")

	// Cooldown
	stats += get_cooldown_stat_lines(user)

	// Primary resource cost
	if(primary_resource_cost > 0)
		var/cost_label = get_resource_label(primary_resource_type)
		if(primary_resource_type == SPELL_COST_STAMINA || primary_resource_type == SPELL_COST_ENERGY)
			var/dynamic_cost = user ? get_adjusted_cost(primary_resource_cost) : primary_resource_cost
			if(dynamic_cost != primary_resource_cost)
				stats += span_info("[cost_label]: [primary_resource_cost] (current: [dynamic_cost])")
				if(user)
					stats += get_fatigue_breakdown(user, primary_resource_cost)
			else
				stats += span_info("[cost_label]: [primary_resource_cost]")
		else
			stats += span_info("[cost_label]: [primary_resource_cost]")

	// Secondary resource cost
	if(secondary_resource_cost > 0)
		var/cost_label = get_resource_label(secondary_resource_type)
		if(secondary_resource_type == SPELL_COST_STAMINA || secondary_resource_type == SPELL_COST_ENERGY)
			var/dynamic_cost = user ? get_adjusted_cost(secondary_resource_cost) : secondary_resource_cost
			if(dynamic_cost != secondary_resource_cost)
				stats += span_info("[cost_label]: [secondary_resource_cost] (current: [dynamic_cost])")
				if(user)
					stats += get_fatigue_breakdown(user, secondary_resource_cost)
			else
				stats += span_info("[cost_label]: [secondary_resource_cost]")
		else
			stats += span_info("[cost_label]: [secondary_resource_cost]")

	// Damage display for non-projectile spells that opt in
	if(displayed_damage > 0)
		stats += span_info("Damage: [displayed_damage]")

	return stats

/// Returns a human-readable label for a resource type.
/datum/action/cooldown/spell/proc/get_resource_label(resource_type)
	switch(resource_type)
		if(SPELL_COST_STAMINA)
			return "Stamina cost"
		if(SPELL_COST_ENERGY)
			return "Energy cost"
		if(SPELL_COST_DEVOTION)
			return "Devotion cost"
		if(SPELL_COST_BLOOD)
			return "Blood cost"
	return "Cost"

/// Builds the cooldown-related examine lines (headline + stat breakdown + remaining).
/// Split out so subtypes whose cooldown depends on cast context - e.g. augmentations
/// that cost differently on self vs. ally - can present every relevant figure instead
/// of the single ambiguous number get_adjusted_cooldown() returns outside a cast.
/datum/action/cooldown/spell/proc/get_cooldown_stat_lines(mob/living/user)
	var/list/lines = list()
	var/base_cd = cooldown_time
	if(!base_cd)
		return lines
	var/dynamic_cd = user ? get_adjusted_cooldown() : base_cd
	if(abs(dynamic_cd - base_cd) > 0.5) // Meaningful change threshold
		lines += span_info("Cooldown: [DisplayTimeText(base_cd)] (current: [DisplayTimeText(dynamic_cd)])")
		if(user)
			var/list/cd_breakdown = get_cooldown_breakdown(user)
			if(length(cd_breakdown))
				lines += cd_breakdown
	else
		lines += span_info("Cooldown: [DisplayTimeText(base_cd)]")
	// Show remaining cooldown if on cooldown
	var/time_left = max(next_use_time - world.time, 0)
	if(time_left > 0)
		lines += span_warning("Remaining: [DisplayTimeText(time_left)]")
	return lines

/// Breakdown of cooldown modifiers for examine.
/datum/action/cooldown/spell/proc/get_cooldown_breakdown(mob/living/user)
	var/list/breakdown = list()
	var/base = cooldown_time
	var/stat_value = get_caster_stat(user)
	var/stat_label = get_stat_label()
	if((primary_resource_type == SPELL_COST_DEVOTION || secondary_resource_type == SPELL_COST_DEVOTION) && !ispath(user.patron.associated_faith, /datum/faith/old_god) && !ispath(GLOB.dominant_faith_tracker.dominant_faith, /datum/faith/old_god))
		if(user.patron.associated_faith == GLOB.dominant_faith_tracker.dominant_faith)
			var/faith_adjust = DOMINANT_FAITH_ADJUST
			if(!istype(src, /datum/action/cooldown/spell/miracle) && GLOB.church_devotion.has_fragmented_upgrade(user.patron, "faith"))
				faith_adjust *= 2
			breakdown += span_smallgreen("	Dominant faith: -[DisplayTimeText(base * faith_adjust)]")
		else
			breakdown += span_smallred("	Suppressed faith: +[DisplayTimeText(base * DOMINANT_FAITH_ADJUST)]")
	if(stat_value > SPELL_SCALING_THRESHOLD)
		var/diff = min(stat_value, SPELL_POSITIVE_SCALING_THRESHOLD) - SPELL_SCALING_THRESHOLD
		var/stat_mod = base * diff * COOLDOWN_REDUCTION_PER_INT
		breakdown += span_smallgreen("	[stat_label]: -[DisplayTimeText(stat_mod)]")
	else if(stat_value < SPELL_SCALING_THRESHOLD)
		var/diff = SPELL_SCALING_THRESHOLD - stat_value
		var/stat_mod = base * diff * COOLDOWN_REDUCTION_PER_INT
		breakdown += span_smallred("	[stat_label]: +[DisplayTimeText(stat_mod)]")
	if(!user.check_armor_skill())
		var/armor_mod = base * UNTRAINED_ARMOR_CD_PENALTY
		breakdown += span_smallred("	Untrained armor: +[DisplayTimeText(armor_mod)]")
	var/armor_mult = get_armor_cd_multiplier(user)
	if(armor_mult > 0)
		var/armor_mod = base * armor_mult
		var/armor_label = user.check_armor_skill() ? "Armor weight" : "Untrained armor"
		breakdown += span_smallred("	[armor_label]: +[DisplayTimeText(armor_mod)]")
	if(HAS_TRAIT(user, TRAIT_LEYLINE_HASTE))
		breakdown += span_smallgreen("	<font color='#00e1ff'>Ley Lines (-25%)</font>")
	return breakdown

/// Breakdown of resource cost modifiers for examine.
/datum/action/cooldown/spell/proc/get_fatigue_breakdown(mob/living/user, base_cost)
	var/list/breakdown = list()
	var/stat_value = get_caster_stat(user)
	var/stat_label = get_stat_label()
	if(stat_value > SPELL_SCALING_THRESHOLD)
		var/diff = stat_value - SPELL_SCALING_THRESHOLD
		var/stat_mod = base_cost * diff * FATIGUE_REDUCTION_PER_INT
		breakdown += span_smallgreen("	[stat_label]: -[stat_mod]")
	else if(stat_value < SPELL_SCALING_THRESHOLD)
		var/diff = SPELL_SCALING_THRESHOLD - stat_value
		var/stat_mod = base_cost * diff * FATIGUE_REDUCTION_PER_INT
		breakdown += span_smallred("	[stat_label]: +[stat_mod]")
	return breakdown

/// Intercept middle-click MouseDown for non-charge V2 spells.
/// Prevents the old system from entering its charging flow when a V2 spell is active.
/datum/action/cooldown/spell/proc/intercept_mousedown(client/source, atom/_target, turf/location, control, params)
	SIGNAL_HANDLER

	var/list/modifiers = params2list(params)
	// Only intercept middle clicks — let other buttons through to normal handling
	if(!LAZYACCESS(modifiers, MIDDLE_CLICK))
		return
	if(source)
		source.mouse_pointer_icon = 'icons/effects/mousemice/human_attack.dmi'
	return COMPONENT_CLIENT_MOUSEDOWN_INTERCEPT

/// Try to begin the casting process on mouse down.
/datum/action/cooldown/spell/proc/start_casting(client/source, atom/_target, turf/location, control, params)
	SIGNAL_HANDLER

	if(QDELETED(src) || QDELETED(owner))
		return

	var/list/modifiers = params2list(params)
	if(charge_started_at || currently_charging)
		if(LAZYACCESS(modifiers, BUTTON_CHANGED) == RIGHT_CLICK)
			cancel_casting(voluntary = TRUE)
		return COMPONENT_CLIENT_MOUSEDOWN_INTERCEPT
	if(LAZYACCESS(modifiers, BUTTON_CHANGED) != MIDDLE_CLICK)
		return
	if(LAZYACCESS(modifiers, SHIFT_CLICKED))
		return
	if(LAZYACCESS(modifiers, CTRL_CLICKED))
		return
	if(LAZYACCESS(modifiers, ALT_CLICKED))
		return
	if(!isturf(owner.loc))
		return
	if(!IsAvailable())
		return COMPONENT_CLIENT_MOUSEDOWN_INTERCEPT // Still consume the click so it doesn't fall through to old charge system

	if(istype(_target, /atom/movable/screen/inventory))
		pass() // Inventory clicks resolve to the actual item later in ClickOn — allow charging
	else if(isnull(location) || istype(_target, /atom/movable/screen))
		if(_target.plane != CLICKCATCHER_PLANE)
			return

	// Register here because the mouse up can get triggered before the mouse down otherwise
	RegisterSignal(source, COMSIG_CLIENT_MOUSEUP, PROC_REF(try_casting))
	// Getting kicked interrupt your charging. It requires some skills on the part of the martial but is far more frequently
	// Available than guard stances.
	RegisterSignal(owner, list(COMSIG_MOB_DEATH, COMSIG_MOB_KICKED_SUCCESSFUL), PROC_REF(signal_cancel))
	RegisterSignal(owner, COMSIG_CARBON_SWAPHANDS, PROC_REF(signal_cancel_swap))
	RegisterSignal(owner, COMSIG_MOB_LOGOUT, PROC_REF(signal_cancel_full))
	if(spell_requirements & SPELL_REQUIRES_NO_MOVE)
		RegisterSignal(owner, COMSIG_MOVABLE_MOVED, PROC_REF(signal_cancel), TRUE)
	apply_charge_intent()

	var/spell_timeout = 3 MINUTES

	// Cancel the next click with 3 minutes timeout
	source?.click_intercept_time = world.time + spell_timeout
	// Failsafe to cancel casting in extreme circumstances
	auto_cancel_timer = addtimer(CALLBACK(src, PROC_REF(cancel_casting)), spell_timeout, TIMER_STOPPABLE)

	on_start_charge()
	charge_started_at = world.time
	charge_started_realtime = REALTIMEOFDAY
	charge_target_time = charge_time

	if(HAS_TRAIT(owner, TRAIT_SWIFTCAST)) // Makes your next spell be instant.
		charge_target_time = 0
	else if(HAS_TRAIT(owner, TRAIT_LEYLINE_HASTE)) // Leyline cast reduction by 25%.
		charge_target_time = charge_time * 0.75
	else
		charge_target_time = charge_time

	return COMPONENT_CLIENT_MOUSEDOWN_INTERCEPT

/datum/action/cooldown/spell/proc/try_casting(client/source, atom/_target, turf/location, control, params)
	SIGNAL_HANDLER

	if(QDELETED(src) || QDELETED(owner))
		return

	var/list/modifiers = params2list(params)
	if(LAZYACCESS(modifiers, BUTTON_CHANGED) != MIDDLE_CLICK)
		return

	// Stop the failsafe timer
	if(auto_cancel_timer)
		deltimer(auto_cancel_timer)
		auto_cancel_timer = null

	// This can happen
	if(!source || !charge_started_at || !can_cast_spell(TRUE))
		cancel_casting()
		return

	var/success = charge_complete()

	// Charge-then-click: releasing the mouse doesn't cast — wait for a second click
	if(charge_then_click)
		if(!success)
			// Still charging — ignore the mouseup, keep charging
			return
		// Charge complete — transition to "click to cast" mode, still bleeding hold_drain while held.
		on_end_charge(TRUE)
		fully_charged = TRUE
		fully_charged_at = world.time
		START_PROCESSING(SSmousecharge, src)
		charge_started_at = 0
		UnregisterSignal(source, list(COMSIG_CLIENT_MOUSEUP, COMSIG_CLIENT_MOUSEDOWN))
		RegisterSignal(source, COMSIG_CLIENT_MOUSEDOWN, PROC_REF(cast_after_charge))
		auto_cancel_timer = addtimer(CALLBACK(src, PROC_REF(cancel_casting)), 30 SECONDS, TIMER_STOPPABLE)
		if(owner)
			owner.balloon_alert(owner, "Spell ready — middle-click target!")
		return

	var/penalised = FALSE
	if(!success)
		var/streak = count_cancel()
		penalised = streak && (streak > 1 || past_cancel_commitment())
		if(penalised)
			INVOKE_ASYNC(src, PROC_REF(apply_cancel_penalty), fully_charged, 0, streak)

	if(!on_end_charge(success, quiet = penalised)) // Give them another try — end_charging() already re-registered MOUSEDOWN
		return

	// At this point we DO care about the _target value
	if(isnull(location) || istype(_target, /atom/movable/screen))
		_target = resolve_out_of_view_click(source, params)
		if(!_target)
			return // Stay selected — end_charging() already re-registered MOUSEDOWN

	// Call this directly to do all the relevant checks and aim assist
	// If it fails (cooldown, invalid target), end_charging() already re-registered MOUSEDOWN
	INVOKE_ASYNC(src, PROC_REF(finish_intercepted_cast), source, modifiers, _target)

/// Handle the second click for charge-then-click spells.
/// Spell is already charged — this middle-click picks the target and casts.
/datum/action/cooldown/spell/proc/cast_after_charge(client/source, atom/_target, turf/location, control, params)
	SIGNAL_HANDLER

	if(QDELETED(src) || QDELETED(owner))
		return

	var/list/modifiers = params2list(params)
	if(LAZYACCESS(modifiers, BUTTON_CHANGED) == RIGHT_CLICK)
		cancel_casting(voluntary = TRUE)
		return
	if(LAZYACCESS(modifiers, BUTTON_CHANGED) != MIDDLE_CLICK)
		return

	if(auto_cancel_timer)
		deltimer(auto_cancel_timer)
		auto_cancel_timer = null

	if(!source || !charged || !can_cast_spell(TRUE))
		cancel_casting()
		return

	UnregisterSignal(source, COMSIG_CLIENT_MOUSEDOWN)

	if(isnull(location) || istype(_target, /atom/movable/screen))
		_target = resolve_out_of_view_click(source, params)
		if(!_target)
			// Re-register so they can try again
			UnregisterSignal(source, COMSIG_CLIENT_MOUSEDOWN)
			RegisterSignal(source, COMSIG_CLIENT_MOUSEDOWN, PROC_REF(cast_after_charge))
			return

	INVOKE_ASYNC(src, PROC_REF(finish_intercepted_cast), source, modifiers, _target)

/// Runs the actual cast out of the mouse signal handler, which must not sleep.
/datum/action/cooldown/spell/proc/finish_intercepted_cast(client/source, list/modifiers, atom/_target)
	InterceptClickOn(owner, modifiers, _target)
	if(source)
		source.click_intercept_time = 0

/// punish_caster overrides expose_caster_on_deflect for one call, for spells that mix a direct strike with a telegraphed zone.
/datum/action/cooldown/spell/proc/spell_guard_check(mob/living/target, no_message = FALSE, mob/living/attacker, punish_caster)
	if(!isliving(target))
		return FALSE
	if(target == owner)
		return FALSE
	if(isnull(attacker))
		attacker = owner
	if(isnull(punish_caster))
		punish_caster = expose_caster_on_deflect
	return target.guard_deflect_spell(name, no_message, attacker, punish_caster)

/datum/action/cooldown/spell/proc/signal_cancel()
	SIGNAL_HANDLER

	if(QDELETED(src))
		return
	cancel_casting()
	if(!owner)
		return
	owner.balloon_alert(owner, "Channeling was interrupted!")

/datum/action/cooldown/spell/proc/signal_cancel_swap()
	SIGNAL_HANDLER

	if(QDELETED(src))
		return
	if(cancel_casting(voluntary = (usr == owner)))
		return
	owner?.balloon_alert(owner, "Channeling was interrupted!")

/datum/action/cooldown/spell/proc/signal_cancel_full()
	SIGNAL_HANDLER

	if(QDELETED(src))
		return
	cancel_casting()

// Spell visual effects — mob-owned for safety (if spell hard-deletes, mob Destroy still cleans up).
// AP uses per-spell color instead of Vanderlin's attunement blending.

/// Start spell visual effects. Creates a rune under the caster and begins particle effects.
/mob/living/proc/start_spell_visual_effects(spell_color = "#FFFFFF")
	if(QDELETED(src))
		return

	if(spell_rune)
		QDEL_NULL(spell_rune)

	var/obj/effect/spell_rune_under/rune = new(null, src, spell_color)
	vis_contents |= rune
	spell_rune = rune

	start_spell_particles(spell_color, rune)

/// Intermittent particle effect while charging. Self-repeats via timer until the rune it was started for is gone.
/mob/living/proc/start_spell_particles(spell_color = "#FFFFFF", obj/effect/spell_rune_under/rune)
	if(QDELETED(src) || QDELETED(rune) || spell_rune != rune)
		return

	var/obj/effect/temp_visual/particle_up/particles = new(null, src, rune)
	vis_contents |= particles
	particles.color = spell_color

	addtimer(CALLBACK(src, PROC_REF(start_spell_particles), spell_color, rune), 3.6 SECONDS)

/// Finish spell visual effects on successful cast. Cleans up rune and creates wave_up.
/mob/living/proc/finish_spell_visual_effects(spell_color = "#FFFFFF")
	if(QDELETED(src))
		return

	if(spell_rune)
		QDEL_NULL(spell_rune)

	var/obj/effect/temp_visual/wave_up/wave = new(null, src)
	vis_contents |= wave
	wave.color = spell_color

/// Called by the Alt Mode keybind (Shift+G). Do NOT add a spell that has both fellowship-snap and multiple modes to cycle through; they use the same key.
/// Return TRUE if handled.
/datum/action/cooldown/spell/proc/toggle_alt_mode(mob/user)
	if(supports_fellowship_snap) // fellowship snap spell
		fellowship_snap = !fellowship_snap
		if(fellowship_snap)
			to_chat(user, span_notice("[name]: Fellowship Mode enabled - an off-target cast snaps to your nearest fellowship member in range."))
		else
			to_chat(user, span_notice("[name]: Fellowship Mode disabled."))
		update_snap_maptext()
		return TRUE
	if(LAZYLEN(modes)) // spell with alt modes
		current_mode = (current_mode % LAZYLEN(modes)) + 1
		to_chat(user, span_notice("[name]: [modes[current_mode]["name"]] mode."))
		apply_mode()
		return TRUE
	return FALSE // if it's neither, the keybind does nothing

/datum/action/cooldown/spell/proc/set_fellowship_snap(enabled)
	if(!supports_fellowship_snap || fellowship_snap == enabled)
		return
	fellowship_snap = enabled
	update_snap_maptext()

/datum/action/cooldown/spell/proc/update_mode_maptext()
	for(var/datum/hud/hud as anything in viewers)
		var/atom/movable/screen/movable/action_button/B = viewers[hud]
		var/atom/movable/screen/arc_maptext_holder/holder
		for(var/atom/movable/screen/arc_maptext_holder/existing in B.vis_contents)
			holder = existing
			break
		if(!holder)
			holder = new(B)
			B.vis_contents.Add(holder)
		holder.maptext = MAPTEXT(modes[current_mode]["tag"])
		holder.color = (modes[current_mode]["color"] || spell_color) // sane fallback
		holder.maptext_x = (modes[current_mode]["maptext_x"] || holder.maptext_x)

/// Called on mode change, and also on grant. Applies various properties from the modes alists; if you need more properties, either add them here (preferred) or override this if you're sure it's a one-time thing.
/datum/action/cooldown/spell/proc/apply_mode()
	SHOULD_CALL_PARENT(TRUE)
	if(!LAZYLEN(modes))
		return
	var/list/mode = modes[current_mode]
	if(mode["invocation"])
		invocations = (islist(mode["invocation"]) ? mode["invocation"] : list(mode["invocation"]))
	invocation_type = (mode["invocation_type"] || invocation_type)
	button_icon_state = (mode["icon"] || button_icon_state)
	if(mob_charge_effect)
		mob_charge_effect.icon_state = button_icon_state
	primary_resource_cost = (mode["cost"] || primary_resource_cost)
	cooldown_time = (mode["cooldown"] || cooldown_time)
	charge_time = (mode["charge"] || charge_time)
	charge_slowdown = (mode["slowdown"] || charge_slowdown)
	sound = (mode["sound"] || sound)
	if(!isnull(mode["radius"]))
		impact_radius = mode["radius"]
	build_all_button_icons()
	update_mode_maptext()
	return

/datum/action/cooldown/spell/proc/get_snap_target(mob/living/clicker)
	if(!clicker.current_fellowship)
		return null
	var/mob/living/nearest
	var/nearest_dist = INFINITY
	for(var/mob/living/candidate in view(cast_range, clicker))
		if(candidate == clicker)
			continue
		if(candidate.stat == DEAD)
			continue
		if(!candidate.mind)
			continue
		if(!shares_fellowship(clicker, candidate))
			continue
		var/dist = get_dist(clicker, candidate)
		if(dist < nearest_dist)
			nearest_dist = dist
			nearest = candidate
	return nearest

/datum/action/cooldown/spell/proc/update_snap_maptext()
	for(var/datum/hud/hud as anything in viewers)
		var/atom/movable/screen/movable/action_button/B = viewers[hud]
		var/atom/movable/screen/arc_maptext_holder/holder
		for(var/atom/movable/screen/arc_maptext_holder/existing in B.vis_contents)
			holder = existing
			break
		if(!holder)
			holder = new(B)
			B.vis_contents.Add(holder)
		if(fellowship_snap)
			holder.maptext = MAPTEXT("SNAP")
			holder.color = "#66ff66"
		else
			holder.maptext = null

/// Cancel spell visual effects. Cleans up rune (particles auto-clean via signal).
/mob/living/proc/cancel_spell_visual_effects()
	if(QDELETED(src))
		return

	if(spell_rune)
		QDEL_NULL(spell_rune)
