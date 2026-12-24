/datum/action/cooldown/spell/projectile/arcyne_bolt/arcyne_note
	name = "Arcyne Note"
	desc = "Fire a note that passes through up to 3 people, friend or foe. Requires your greater instrument in hand. \
	Toggle mode (Shift+G) while the spell is active: Piercing Note damages, Bolstering Note restores stamina."
	fluff_desc = null
	projectile_type = /obj/projectile/magic/arcyne_bolt/piercing_note
	projectile_type_arc = null
	cooldown_time = 8 SECONDS
	modes = list(
		list("name" = "Piercing Note", "tag" = "PRC", "maptext_x" = 5, "proj" = /obj/projectile/magic/arcyne_bolt/piercing_note, "color" = GLOW_COLOR_ARCANE, "sound" = 'sound/magic/vlightning.ogg', "invocation" = "Magicae Sagitta!", "button_icon" = 'icons/mob/actions/mage_shared.dmi', "icon" = "greater_arcyne_bolt", "school" = ASPECT_NAME_KINESIS),
		list("name" = "Bolstering Note", "tag" = "BOL", "maptext_x" = 5, "proj" = /obj/projectile/magic/bolstering_note, "color" = GLOW_COLOR_BUFF, "sound" = 'sound/magic/buffrollaccent.ogg', "invocation" = "Vigor Redeat!", "button_icon" = 'icons/mob/actions/bardsongs.dmi', "icon" = "melody_t2_base", "school" = ASPECT_NAME_AUGMENTATION),
	)

/datum/action/cooldown/spell/projectile/arcyne_bolt/arcyne_note/apply_mode()
	var/list/mode = modes[current_mode]
	button_icon = mode["button_icon"]
	spell_color = mode["color"]
	attunement_school = mode["school"]
	if(mob_charge_effect)
		mob_charge_effect.icon = button_icon
	return ..()

/datum/action/cooldown/spell/projectile/arcyne_bolt/arcyne_note/can_cast_spell(feedback = TRUE)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/caster = owner
	for(var/obj/item/rogue/instrument/held in caster.held_items)
		if(held.greater && held.greater_owner?.resolve() == caster)
			return TRUE
	if(feedback)
		caster.balloon_alert(caster, "Need my greater instrument!")
	return FALSE

/obj/projectile/magic/arcyne_bolt/piercing_note
	name = "piercing note"
	movement_type = UNSTOPPABLE
	range = SPELL_RANGE_PROJECTILE
	var/hits = 0

/obj/projectile/magic/arcyne_bolt/piercing_note/on_hit(target, blocked = FALSE)
	. = ..()
	if(QDELETED(src))
		return
	if(isliving(target))
		hits++
		if(hits < ARCYNE_NOTE_MAX_HITS)
			return BULLET_ACT_FORCE_PIERCE
	qdel(src)
	return . || BULLET_ACT_HIT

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
	if(hits >= ARCYNE_NOTE_MAX_HITS)
		qdel(src)
	return FALSE

/obj/projectile/magic/bolstering_note/on_hit(target, blocked = FALSE)
	. = ..()
	qdel(src)
