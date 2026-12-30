/datum/action/cooldown/spell/mend_wounds
	name = "Mend Wounds"
	desc = "Hold still to close my wounds and recover a tenth of my health. Being struck interrupts it."
	button_icon = 'icons/mob/actions/mob_actions.dmi'
	button_icon_state = "mend_wounds"
	hide_charge_effect = TRUE
	panel = null
	sound = null
	charge_sound = null
	cooldown_time = 10 SECONDS
	charge_time = 8 SECONDS
	charge_swingdelay_type = SWINGDELAY_CANCEL
	click_to_activate = FALSE
	primary_resource_type = SPELL_COST_NONE
	spell_requirements = SPELL_REQUIRES_NO_MOVE
	associated_skill = null
	associated_stat = null
	has_visual_effects = FALSE

/datum/action/cooldown/spell/mend_wounds/can_cast_spell(feedback = TRUE)
	. = ..()
	if(!.)
		return
	var/mob/living/simple_animal/beast = owner
	if(!istype(beast))
		return FALSE
	if(beast.simple_bleeding <= 0 && beast.getBruteLoss() <= 0)
		if(feedback)
			beast.balloon_alert(beast, "no wounds to mend")
		return FALSE

/datum/action/cooldown/spell/mend_wounds/cast(atom/cast_on)
	. = ..()
	var/mob/living/simple_animal/beast = owner
	beast.close_wounds(INFINITY)
	beast.adjustBruteLoss(-beast.maxHealth * 0.1)
	beast.visible_message(span_notice("[beast]'s wounds close."), span_notice("My wounds close."))
	return TRUE
