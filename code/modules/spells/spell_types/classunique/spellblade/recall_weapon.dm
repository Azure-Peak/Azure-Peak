/datum/action/cooldown/spell/recall_weapon
	source_aspect = /datum/magic_aspect/pseudo/spellblade
	name = "Recall Weapon"
	desc = "Recall your bound weapon to your hand from anywhere."
	button_icon = 'icons/mob/actions/classuniquespells/spellblade.dmi'
	button_icon_state = "recall_weapon"
	sound = 'sound/magic/blink.ogg'
	spell_color = GLOW_COLOR_ARCANE
	glow_intensity = GLOW_INTENSITY_LOW

	click_to_activate = FALSE
	self_cast_possible = TRUE

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_SB_MOBILITY

	invocations = list("Revoca, ferrum!")
	invocation_type = INVOCATION_SHOUT

	charge_required = FALSE
	cooldown_time = 20 SECONDS

	associated_skill = /datum/skill/magic/arcane
	spell_tier = 1
	spell_impact_intensity = SPELL_IMPACT_NONE
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

/datum/action/cooldown/spell/recall_weapon/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	var/obj/item/bound_weapon = get_recall_weapon()

	if(!bound_weapon || QDELETED(bound_weapon))
		to_chat(H, span_warning("I have no bound weapon to recall!"))
		return FALSE

	if(bound_weapon in H.held_items)
		to_chat(H, span_warning("My bound weapon is already in my hand!"))
		return FALSE

	// If the weapon is embedded in someone, rip it out first
	if(bound_weapon.is_embedded && istype(bound_weapon.loc, /obj/item/bodypart))
		var/obj/item/bodypart/BP = bound_weapon.loc
		BP.remove_embedded_object(bound_weapon)
	else if(bound_weapon.is_embedded && isliving(bound_weapon.loc))
		var/mob/living/simple_holder = bound_weapon.loc
		simple_holder.simple_remove_embedded_object(bound_weapon)
	else if(ismob(bound_weapon.loc))
		var/mob/holder = bound_weapon.loc
		holder.dropItemToGround(bound_weapon, TRUE)
	else if(isitem(bound_weapon.loc))
		var/obj/item/strapitem = bound_weapon.loc
		var/datum/component/holster/strap = strapitem.GetComponent(/datum/component/holster)
		if(strap)
			strap.sheathed = null
			if(ismob(strapitem.loc))
				strap.update_icon(strapitem.loc)
			else
				strap.update_icon()
		else
			strapitem.release_held(bound_weapon, get_turf(strapitem))

	var/turf/weapon_turf = get_turf(bound_weapon)
	if(!weapon_turf)
		to_chat(H, span_warning("Cannot locate my bound weapon!"))
		return FALSE

	playsound(weapon_turf, 'sound/magic/blink.ogg', 30, TRUE)
	weapon_turf.visible_message(span_notice("[bound_weapon] vanishes in a flash of arcyne light."))

	if(!H.put_in_hands(bound_weapon))
		bound_weapon.forceMove(get_turf(H))
		to_chat(H, span_notice("My bound weapon returns to my feet - my hands are full."))
	else
		to_chat(H, span_notice("My bound weapon flies back to my hand."))

	playsound(get_turf(H), 'sound/magic/blink.ogg', 40, TRUE)
	H.visible_message(span_notice("[bound_weapon] materializes in [H]'s hand."))
	return TRUE

/datum/action/cooldown/spell/recall_weapon/proc/get_recall_weapon()
	var/mob/living/caster = owner
	var/datum/status_effect/buff/arcyne_momentum/M = caster.has_status_effect(/datum/status_effect/buff/arcyne_momentum)
	return M?.bound_weapon

/datum/action/cooldown/spell/recall_weapon/bound
	source_aspect = null
	primary_resource_cost = 0
	invocations = null
	invocation_type = INVOCATION_NONE
	cooldown_time = BOUND_RECALL_COOLDOWN
	associated_stat = null
	ignore_armor_penalty = TRUE

/datum/action/cooldown/spell/recall_weapon/bound/New(Target)
	. = ..()
	var/obj/item/weapon = Target
	if(istype(weapon))
		name = "Recall [weapon.name]"

/datum/action/cooldown/spell/recall_weapon/bound/get_recall_weapon()
	return target
