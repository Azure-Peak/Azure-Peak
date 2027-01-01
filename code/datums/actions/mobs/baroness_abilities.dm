/datum/action/cooldown/spell/baroness_summon
	name = "Defend Your Matriarch"
	desc = "Calls a skeletal knight to the Matriarch's side."
	button_icon = 'icons/mob/actions/mob_actions.dmi'
	button_icon_state = "mob_ability"
	panel = null
	use_chance = 100
	cooldown_time = BARONESS_SUMMON_COOLDOWN
	npc_escape = TRUE
	npc_max_range = 24
	npc_requires_los = FALSE

	click_to_activate = FALSE
	retrigger_after_cooldown = FALSE
	self_cast_possible = TRUE
	invocations = list()
	invocation_type = INVOCATION_NONE
	sound = null
	primary_resource_type = SPELL_COST_NONE
	spell_requirements = SPELL_REQUIRES_SAME_Z
	associated_stat = null
	has_visual_effects = FALSE
	glow_intensity = 0
	spell_impact_intensity = SPELL_IMPACT_NONE
	blocked_by_antimagic = FALSE
	charge_required = FALSE
	var/list/knights = list()

/datum/action/cooldown/spell/baroness_summon/Destroy()
	for(var/mob/living/knight as anything in get_living_knights())
		qdel(knight)
	knights.Cut()
	return ..()

/datum/action/cooldown/spell/baroness_summon/proc/get_living_knights()
	. = list()
	for(var/datum/weakref/knight_ref as anything in knights)
		var/mob/living/knight = knight_ref.resolve()
		if(knight && knight.stat != DEAD)
			. += knight

/datum/action/cooldown/spell/baroness_summon/can_cast_spell(feedback = TRUE)
	. = ..()
	if(!.)
		return
	var/mob/living/carbon/human/species/dwarf/mountain/baroness/baroness = owner
	return istype(baroness) && baroness.ward_broken && length(get_living_knights()) < BARONESS_MAX_KNIGHTS

/datum/action/cooldown/spell/baroness_summon/cast(atom/cast_on)
	. = ..()
	var/mob/living/baroness = owner
	var/list/spots = list()
	for(var/turf/open/spot in range(2, baroness))
		if(!spot.is_blocked_turf())
			spots += spot
	var/mob/living/knight = new /mob/living/carbon/human/species/dwarfskeleton/ambush/knight/summoned(length(spots) ? pick(spots) : get_turf(baroness))
	knight.faction |= baroness.faction
	knights += WEAKREF(knight)
	INVOKE_ASYNC(baroness, TYPE_PROC_REF(/atom/movable, say), "Defend your Matriarch!", null, list("colossus", "yell"))
	return TRUE
