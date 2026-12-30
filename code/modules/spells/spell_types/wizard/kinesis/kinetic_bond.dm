/datum/action/cooldown/spell/kinetic_bond
	button_icon = 'icons/mob/actions/mage_kinesis.dmi'
	name = "Kinetic Bond"
	desc = "Cast on someone in your fellowship in bonding mode to bond with them. Clicking on your bonded ally in bonding mode releases them from the bond. One warding orb will regenerate every 8 seconds around a bonded ally, up to three maximum, reducing an incoming blow's integrity damage by 25% before disintegrating. Each orb will take 10 energy from the caster to regenerate. Kinetic Pulse will restore one orb immediately. Cast in ally mode to grasp them to your side after a short channel. Use self mode to do it the other way round. They must be within 7 tiles of you."
	button_icon_state = "gravity"
	sound = 'sound/magic/magnet.ogg'
	spell_color = GLOW_COLOR_KINESIS
	glow_intensity = GLOW_INTENSITY_MEDIUM
	attunement_school = ASPECT_NAME_KINESIS

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_GROUND
	self_cast_possible = FALSE

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_TELEPORT

	invocations = list("Vinculum!")
	invocation_type = INVOCATION_SHOUT

	charge_required = FALSE
	weapon_cast_penalized = TRUE
	cooldown_time = 34 SECONDS

	associated_skill = /datum/skill/magic/arcane
	spell_tier = 2
	spell_impact_intensity = SPELL_IMPACT_MEDIUM

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

	var/channel_time = 1.5 SECONDS
	var/datum/status_effect/buff/kinetic_bond/link
	var/reeling = FALSE
	var/binds = TRUE
	var/pulls_self = FALSE
	modes = list(
		list("name" = "Bonding", "tag" = "BOND", "maptext_x" = 2, "sound" = 'sound/magic/magnet.ogg', "invocation" = "Vinculum!", "binds" = TRUE, "pulls_self" = FALSE),
		list("name" = "Ally", "tag" = "ALLY", "maptext_x" = 2, "sound" = 'sound/magic/whiteflame.ogg', "invocation" = "Ad Me!", "binds" = FALSE, "pulls_self" = FALSE),
		list("name" = "Self", "tag" = "SLF", "maptext_x" = 5, "sound" = 'sound/magic/whiteflame.ogg', "invocation" = "Ad Te!", "binds" = FALSE, "pulls_self" = TRUE),
	)

/datum/action/cooldown/spell/kinetic_bond/apply_mode()
	. = ..()
	if(!LAZYLEN(modes))
		return
	binds = modes[current_mode]["binds"]
	pulls_self = modes[current_mode]["pulls_self"]

/datum/action/cooldown/spell/kinetic_bond/Remove(mob/living/remove_from)
	QDEL_NULL(link)
	return ..()

/datum/action/cooldown/spell/kinetic_bond/Destroy()
	QDEL_NULL(link)
	return ..()

/datum/action/cooldown/spell/kinetic_bond/proc/get_bonded()
	if(QDELETED(link) || QDELETED(link.owner))
		return null
	return link.owner

/datum/action/cooldown/spell/kinetic_bond/InterceptClickOn(mob/living/clicker, list/modifiers, atom/click_target)
	if(!binds)
		return ..(clicker, modifiers, get_bonded() || click_target)
	selecting = TRUE
	. = ..()
	selecting = FALSE

/datum/action/cooldown/spell/kinetic_bond/before_cast(atom/cast_on)
	. = ..()
	if((. & SPELL_CANCEL_CAST) || !binds)
		return
	. |= SPELL_NO_IMMEDIATE_COOLDOWN | SPELL_NO_IMMEDIATE_COST
	if(cast_on == get_bonded())
		. |= SPELL_NO_FEEDBACK

/datum/action/cooldown/spell/kinetic_bond/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE
	var/mob/living/bonded = get_bonded()
	if(binds)
		if(!isliving(cast_on))
			to_chat(H, span_warning("That is not a valid target!"))
			return FALSE
		if(cast_on == bonded)
			QDEL_NULL(link)
			return TRUE
		if(!shares_fellowship(H, cast_on))
			to_chat(H, span_warning("[cast_on] is not in my fellowship!"))
			return FALSE
		return bind(H, cast_on)

	if(!bonded)
		to_chat(H, span_warning("I am not bonded to anyone!"))
		return FALSE
	if(reeling)
		return FALSE

	reeling = TRUE
	INVOKE_ASYNC(src, PROC_REF(show_pull), pulls_self ? H : bonded, pulls_self ? bonded : H)
	. = arcyne_grasp(H, bonded, channel_time, pulls_self)
	reeling = FALSE

/datum/action/cooldown/spell/kinetic_bond/proc/show_pull(mob/living/mover, mob/living/goal)
	var/list/indicator = list()
	var/elapsed = 0
	while(reeling && elapsed < channel_time)
		if(QDELETED(mover) || QDELETED(goal))
			break
		var/turf/spot = get_turf(mover)
		telegraph_apply(indicator, list(spot), /obj/effect/temp_visual/telegraph/kinesis/push)
		for(var/obj/effect/temp_visual/telegraph/marker as anything in indicator)
			marker.setDir(get_dir(spot, get_turf(goal)) || mover.dir)
		sleep(2)
		elapsed += 2
	telegraph_clear(indicator)

/datum/action/cooldown/spell/kinetic_bond/proc/bind(mob/living/carbon/human/H, mob/living/fellow)
	if(!(get_turf(fellow) in get_hear(cast_range, get_turf(H))))
		to_chat(H, span_warning("I can't cast where I can't see!"))
		return FALSE
	QDEL_NULL(link)
	fellow.remove_status_effect(/datum/status_effect/buff/kinetic_bond)
	fellow.apply_status_effect(/datum/status_effect/buff/kinetic_bond, src)
	if(!link)
		return FALSE
	H.Beam(fellow, "purple_lightning", time = 0.5 SECONDS)
	fellow.balloon_alert_to_viewers("<font color='[spell_color]'>bonded!</font>")
	to_chat(H, span_notice("I am bonded to [fellow]."))
	to_chat(fellow, span_notice("I am bonded to [H]."))
	return TRUE

#define KINETIC_BOND_FILTER "kinetic_bond_glow"

/mob/living/proc/kinetic_bond_warded()
	var/datum/status_effect/buff/kinetic_bond/bond = has_status_effect(/datum/status_effect/buff/kinetic_bond)
	return bond?.wards_blow()

/atom/movable/screen/alert/status_effect/buff/kinetic_bond
	name = "Kinetic Bond"
	desc = "I am bonded to a mage. Warding orbs regrow around me, ready to blunt a blow before it lands."
	icon_state = "buff"

/datum/status_effect/buff/kinetic_bond
	id = "kinetic_bond"
	duration = -1
	alert_type = /atom/movable/screen/alert/status_effect/buff/kinetic_bond
	var/datum/action/cooldown/spell/kinetic_bond/bond_spell
	var/orbs = 0
	var/max_orbs = 3
	var/orb_regen = 8 SECONDS
	var/orb_energy_cost = 10
	var/orb_radius = 11
	var/next_orb_at = 0
	var/bond_range = 10
	var/tether_time = 60 SECONDS
	var/tether_breaks_at = 0
	var/list/tether_warnings = list(30 SECONDS, 10 SECONDS)
	var/tether_warnings_given = 0
	var/last_struck_time = -1
	var/list/orb_visuals

/datum/status_effect/buff/kinetic_bond/on_creation(mob/living/new_owner, datum/action/cooldown/spell/kinetic_bond/new_spell)
	bond_spell = new_spell
	return ..()

/datum/status_effect/buff/kinetic_bond/on_apply()
	. = ..()
	if(!.)
		return
	if(QDELETED(bond_spell) || !bond_spell.owner)
		return FALSE
	orb_visuals = list()
	next_orb_at = world.time + orb_regen
	bond_spell.link = src
	owner.add_filter(KINETIC_BOND_FILTER, 2, list("type" = "outline", "color" = GLOW_COLOR_KINESIS, "alpha" = 120, "size" = 1))
	RegisterSignals(owner, list(COMSIG_MOB_ITEM_BEING_ATTACKED, COMSIG_MOB_ATTACKED_BY_HAND, COMSIG_ATOM_BULLET_ACT, COMSIG_ATOM_HITBY, COMSIG_ATOM_WAS_ATTACKED), PROC_REF(on_struck))

/datum/status_effect/buff/kinetic_bond/tick()
	var/mob/living/caster = bond_spell?.owner
	if(QDELETED(caster) || caster.stat == DEAD || owner.stat == DEAD || !shares_fellowship(caster, owner))
		qdel(src)
		return
	if(caster.z != owner.z || get_dist(caster, owner) > bond_range)
		if(!tether_breaks_at)
			tether_breaks_at = world.time + tether_time
			tether_warnings_given = 0
			return
		if(world.time >= tether_breaks_at)
			qdel(src)
			return
		warn_tether(caster)
		return
	tether_breaks_at = 0
	if(orbs < max_orbs && world.time >= next_orb_at && caster.energy >= orb_energy_cost)
		caster.energy_add(-orb_energy_cost)
		orbs++
		next_orb_at = world.time + orb_regen
		rebuild_orbs()

/datum/status_effect/buff/kinetic_bond/proc/warn_tether(mob/living/caster)
	if(tether_warnings_given >= length(tether_warnings))
		return
	var/threshold = tether_warnings[tether_warnings_given + 1]
	if(tether_breaks_at - world.time > threshold)
		return
	tether_warnings_given++
	var/seconds_left = threshold / (1 SECONDS)
	to_chat(caster, span_warning("I am too far from [owner], my bond will break in [seconds_left] seconds."))
	to_chat(owner, span_warning("I am too far from [caster], my bond will break in [seconds_left] seconds."))

/datum/status_effect/buff/kinetic_bond/proc/wards_blow()
	return orbs > 0 || last_struck_time == world.time

/datum/status_effect/buff/kinetic_bond/proc/restore_orb()
	if(orbs >= max_orbs)
		return
	orbs++
	rebuild_orbs()

/datum/status_effect/buff/kinetic_bond/proc/on_struck(datum/source)
	SIGNAL_HANDLER
	if(orbs <= 0 || world.time == last_struck_time || owner.has_status_effect(/datum/status_effect/buff/iron_skin))
		return
	last_struck_time = world.time
	if(orbs >= max_orbs)
		next_orb_at = world.time + orb_regen
	orbs--
	rebuild_orbs()

/datum/status_effect/buff/kinetic_bond/proc/clear_orbs()
	for(var/obj/effect/orb in orb_visuals)
		if(owner)
			owner.vis_contents -= orb
		if(!QDELETED(orb))
			qdel(orb)
	orb_visuals = list()

/datum/status_effect/buff/kinetic_bond/proc/rebuild_orbs()
	clear_orbs()
	for(var/i in 1 to orbs)
		var/obj/effect/circumdatum_orb/orb = new()
		orb.color = GLOW_COLOR_KINESIS
		orb_visuals += orb
		owner.vis_contents += orb
		orb.circle((i - 1) * (360 / orbs), orb_radius)

/datum/status_effect/buff/kinetic_bond/proc/sever()
	var/datum/action/cooldown/spell/kinetic_bond/old_spell = bond_spell
	bond_spell = null
	if(!old_spell || old_spell.link != src)
		return
	old_spell.link = null
	if(!owner || QDELETED(old_spell.owner))
		return
	owner.balloon_alert_to_viewers("<font color='[GLOW_COLOR_KINESIS]'>bond broken!</font>")
	to_chat(old_spell.owner, span_warning("My bond with [owner] breaks."))
	to_chat(owner, span_warning("My bond with [old_spell.owner] breaks."))

/datum/status_effect/buff/kinetic_bond/on_remove()
	UnregisterSignal(owner, list(COMSIG_MOB_ITEM_BEING_ATTACKED, COMSIG_MOB_ATTACKED_BY_HAND, COMSIG_ATOM_BULLET_ACT, COMSIG_ATOM_HITBY, COMSIG_ATOM_WAS_ATTACKED))
	owner.remove_filter(KINETIC_BOND_FILTER)
	clear_orbs()
	sever()
	. = ..()

/datum/status_effect/buff/kinetic_bond/Destroy()
	clear_orbs()
	sever()
	return ..()

#undef KINETIC_BOND_FILTER
