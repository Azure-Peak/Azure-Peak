/datum/action/cooldown/spell/projectile/bolstering_note
	source_aspect = /datum/magic_aspect/pseudo/bardic
	name = "Bolstering Note"
	desc = "Fire a note that passes through up to 3 people, friend or foe, restoring their stamina. Requires an instrument in hand."
	button_icon = 'icons/mob/actions/bardsongs.dmi'
	button_icon_state = "melody_t2_base"
	sound = 'sound/magic/buffrollaccent.ogg'
	spell_color = GLOW_COLOR_BUFF
	glow_intensity = GLOW_INTENSITY_MEDIUM
	attunement_school = ASPECT_NAME_AUGMENTATION

	projectile_type = /obj/projectile/magic/bolstering_note
	cast_range = SPELL_RANGE_PROJECTILE

	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_MINOR_PROJECTILE

	invocations = list("Vigor Redeat!")
	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	weapon_cast_penalized = FALSE
	charge_time = CHARGETIME_POKE
	charge_swingdelay_type = SWINGDELAY_NORMAL
	hold_drain = 1
	charge_slowdown = CHARGING_SLOWDOWN_SMALL
	charge_sound = 'sound/magic/charging.ogg'
	cooldown_time = 8 SECONDS

	associated_skill = /datum/skill/magic/arcane
	spell_tier = 2
	spell_impact_intensity = SPELL_IMPACT_NONE

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN

/datum/action/cooldown/spell/projectile/bolstering_note/can_cast_spell(feedback = TRUE)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/caster = owner
	for(var/obj/item/rogue/instrument/held in caster.held_items)
		return TRUE
	if(feedback)
		caster.balloon_alert(caster, "Need an instrument!")
	return FALSE

/obj/projectile/magic/bolstering_note
	name = "bolstering note"
	icon = 'icons/obj/magic_projectiles.dmi'
	icon_state = "mockery_note"
	color = GLOW_COLOR_BUFF
	damage = 0
	nodamage = TRUE
	speed = MAGE_PROJ_FAST
	movement_type = UNSTOPPABLE
	range = SPELL_RANGE_PROJECTILE
	hitsound = null
	guard_deflectable = FALSE
	var/hits = 0

/obj/projectile/magic/bolstering_note/prehit(atom/target)
	if(!isliving(target))
		return ..()
	var/mob/living/listener = target
	if(listener.stat == DEAD)
		return FALSE
	if(listener.anti_magic_check())
		visible_message(span_warning("[src] fizzles on contact with [listener]!"))
		playsound(get_turf(listener), 'sound/magic/magic_nulled.ogg', 100)
		qdel(src)
		return FALSE
	listener.stamina_add(-BOLSTERING_NOTE_STAMINA)
	listener.balloon_alert_to_viewers("<font color = '#44bb44'>+[BOLSTERING_NOTE_STAMINA] stam!</font>")
	to_chat(listener, span_notice("The note passes through me, and I catch my breath."))
	playsound(get_turf(listener), 'sound/magic/buffrollaccent.ogg', 50, TRUE)
	hits++
	if(hits >= BOLSTERING_NOTE_MAX_HITS)
		qdel(src)
	return FALSE

/obj/projectile/magic/bolstering_note/on_hit(target, blocked = FALSE)
	. = ..()
	qdel(src)
