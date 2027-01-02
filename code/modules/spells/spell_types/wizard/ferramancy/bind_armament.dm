/datum/action/cooldown/spell/bind_armament
	name = "Bind Armament"
	desc = "Bind a weapon, adding Arcyne Armament to the skills on top of its original skill. Cast with an empty hand to release the bond. If another takes up the weapon, the bond dissipates."
	button_icon = 'icons/mob/actions/classuniquespells/spellblade.dmi'
	button_icon_state = "bind_weapon"
	spell_color = GLOW_COLOR_ARCANE
	glow_intensity = GLOW_INTENSITY_LOW
	attunement_school = ASPECT_NAME_FERRAMANCY
	sound = 'sound/magic/charged.ogg'

	click_to_activate = FALSE
	self_cast_possible = TRUE

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_CANTRIP

	invocations = list("Vinculum Ferri.")
	invocation_type = INVOCATION_WHISPER

	charge_required = TRUE
	charge_time = CHARGETIME_MINOR
	charge_slowdown = CHARGING_SLOWDOWN_NONE
	cooldown_time = 3 SECONDS

	associated_skill = /datum/skill/magic/arcane
	spell_tier = 1
	spell_impact_intensity = SPELL_IMPACT_NONE
	point_cost = 2
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN

	var/bind_skill = /datum/skill/combat/arcyne
	var/obj/item/bound

/datum/action/cooldown/spell/bind_armament/Destroy()
	release_bind()
	return ..()

/datum/action/cooldown/spell/bind_armament/proc/release_bind()
	if(bound && !QDELETED(bound))
		var/datum/component/skill_bind/existing = bound.GetComponent(/datum/component/skill_bind)
		if(existing)
			qdel(existing)
	bound = null

/datum/action/cooldown/spell/bind_armament/proc/get_bound_weapon()
	if(bound && !QDELETED(bound) && bound.GetComponent(/datum/component/skill_bind))
		return bound
	bound = null
	return null

/datum/action/cooldown/spell/bind_armament/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE
	var/obj/item/weapon = H.get_active_held_item()
	if(!weapon)
		var/obj/item/current_bound = get_bound_weapon()
		if(current_bound)
			to_chat(H, span_notice("The arcyne bond on [current_bound] fades."))
			release_bind()
			return TRUE
		to_chat(H, span_warning("I have no bound weapon to release!"))
		return FALSE
	if(!istype(weapon, /obj/item/rogueweapon) || !ispath(weapon.associated_skill, /datum/skill/combat))
		to_chat(H, span_warning("[weapon] is not something I can bind."))
		return FALSE
	if(ispath(weapon.associated_skill, /datum/skill/combat/shields))
		to_chat(H, span_warning("[weapon] is a shield, not a proper weapon!"))
		return FALSE
	if(weapon.GetComponent(/datum/component/skill_bind))
		to_chat(H, span_warning("[weapon] already has an arcyne bond."))
		return FALSE
	release_bind()
	weapon.AddComponent(/datum/component/skill_bind, bind_skill, H)
	bound = weapon
	to_chat(H, span_notice("I bind [weapon]. I can use Arcyne Armament with it."))
	playsound(get_turf(H), 'sound/magic/charged.ogg', 50, TRUE)
	H.visible_message(span_notice("[H] passes a hand over [weapon], which glows faintly."))
	return TRUE
