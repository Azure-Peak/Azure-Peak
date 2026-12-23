/datum/action/cooldown/spell/projectile/arcyne_bolt/piercing_note
	name = "Piercing Note"
	desc = "Fire a concentrated bolt of arcyne energy. Landing a rhythm will store a charge for one note, which will fade after 30 seconds if unused. You can store up to 2 charges. \
	Toggle arc mode (Shift+G) while the spell is active to lob it over obstacles at reduced damage."
	fluff_desc = null
	projectile_type = /obj/projectile/magic/arcyne_bolt/piercing_note
	projectile_type_arc = /obj/projectile/magic/arcyne_bolt/piercing_note/arc
	weapon_cast_penalized = FALSE

	var/notes_stored = 0
	var/pending_rhythm_time = -1
	var/fade_timer_id

/datum/action/cooldown/spell/projectile/arcyne_bolt/piercing_note/Grant(mob/grant_to)
	. = ..()
	if(!owner)
		return
	RegisterSignal(owner, COMSIG_MOB_RHYTHM_PROC, PROC_REF(on_rhythm_proc), override = TRUE)
	RegisterSignal(owner, list(COMSIG_MOB_ITEM_ATTACK_SUCCESS, COMSIG_HUMAN_MELEE_UNARMED_ATTACK_SUCCESS), PROC_REF(on_hit_landed), override = TRUE)
	update_arc_maptext()

/datum/action/cooldown/spell/projectile/arcyne_bolt/piercing_note/Remove(mob/living/remove_from)
	UnregisterSignal(remove_from, list(COMSIG_MOB_RHYTHM_PROC, COMSIG_MOB_ITEM_ATTACK_SUCCESS, COMSIG_HUMAN_MELEE_UNARMED_ATTACK_SUCCESS))
	clear_notes()
	return ..()

/datum/action/cooldown/spell/projectile/arcyne_bolt/piercing_note/can_cast_spell(feedback = TRUE)
	. = ..()
	if(!.)
		return FALSE
	if(!notes_stored)
		if(feedback)
			owner.balloon_alert(owner, "Land a rhythm first!")
		return FALSE

/datum/action/cooldown/spell/projectile/arcyne_bolt/piercing_note/fire_projectile(atom/target)
	. = ..()
	notes_stored--
	if(notes_stored <= 0)
		clear_notes()
		return
	update_arc_maptext()

/datum/action/cooldown/spell/projectile/arcyne_bolt/piercing_note/proc/on_rhythm_proc(mob/living/source, mob/living/target, landed)
	SIGNAL_HANDLER
	if(landed)
		store_note()
		return
	pending_rhythm_time = world.time

/datum/action/cooldown/spell/projectile/arcyne_bolt/piercing_note/proc/on_hit_landed(mob/living/source)
	SIGNAL_HANDLER
	if(pending_rhythm_time != world.time)
		return
	pending_rhythm_time = -1
	store_note()

/datum/action/cooldown/spell/projectile/arcyne_bolt/piercing_note/proc/store_note()
	if(fade_timer_id)
		deltimer(fade_timer_id)
	fade_timer_id = addtimer(CALLBACK(src, PROC_REF(fade_notes)), PIERCING_NOTE_DURATION, TIMER_STOPPABLE)
	if(notes_stored >= PIERCING_NOTE_MAX_CHARGES)
		return
	notes_stored++
	owner.balloon_alert(owner, "Note stored [notes_stored]/[PIERCING_NOTE_MAX_CHARGES]")
	build_all_button_icons(UPDATE_BUTTON_STATUS)
	update_arc_maptext()

/datum/action/cooldown/spell/projectile/arcyne_bolt/piercing_note/proc/fade_notes()
	if(currently_charging || charged)
		fade_timer_id = addtimer(CALLBACK(src, PROC_REF(fade_notes)), 1 SECONDS, TIMER_STOPPABLE)
		return
	clear_notes()
	if(owner)
		to_chat(owner, span_warning("My stored notes fade."))

/datum/action/cooldown/spell/projectile/arcyne_bolt/piercing_note/proc/clear_notes()
	if(fade_timer_id)
		deltimer(fade_timer_id)
		fade_timer_id = null
	notes_stored = 0
	pending_rhythm_time = -1
	if(owner)
		build_all_button_icons(UPDATE_BUTTON_STATUS)
		update_arc_maptext()

/datum/action/cooldown/spell/projectile/arcyne_bolt/piercing_note/update_arc_maptext()
	var/label = arc_mode ? "ARC [notes_stored]" : "[notes_stored]/[PIERCING_NOTE_MAX_CHARGES]"
	for(var/datum/hud/hud as anything in viewers)
		var/atom/movable/screen/movable/action_button/B = viewers[hud]
		if(!B)
			continue
		var/atom/movable/screen/arc_maptext_holder/holder
		for(var/atom/movable/screen/arc_maptext_holder/existing in B.vis_contents)
			holder = existing
			break
		if(!holder)
			holder = new(B)
			B.vis_contents.Add(holder)
		holder.maptext = MAPTEXT(label)
		holder.color = arc_mode ? "#00ccff" : spell_color

/obj/projectile/magic/arcyne_bolt/piercing_note
	name = "piercing note"
	damage = SPELL_DMG(50)

/obj/projectile/magic/arcyne_bolt/piercing_note/arc
	name = "arced piercing note"
	damage = SPELL_DMG(38)
	arcshot = TRUE

/datum/action/cooldown/spell/projectile/arcyne_bolt/piercing_note/fiery
	button_icon = 'icons/mob/actions/mage_pyromancy.dmi'
	name = "Fiery Note"
	desc = "Fire a slow fire bolt at a single target, lightly burning anyone next to them. Landing a rhythm will store a charge for one note, which will fade after 30 seconds if unused. You can store up to 2 charges. \
	Toggle arc mode (Shift+G) while the spell is active to lob it over obstacles at reduced damage."
	button_icon_state = "spitfire"
	sound = 'sound/magic/whiteflame.ogg'
	spell_color = GLOW_COLOR_FIRE
	charge_sound = 'sound/magic/charging_fire.ogg'
	attunement_school = ASPECT_NAME_PYROMANCY
	invocations = list("Evomere Flammas!")
	projectile_type = /obj/projectile/magic/arcyne_bolt/piercing_note/fiery
	projectile_type_arc = /obj/projectile/magic/arcyne_bolt/piercing_note/fiery/arc

/obj/projectile/magic/arcyne_bolt/piercing_note/fiery
	name = "fiery note"
	collision_element = PROJECTILE_ELEMENT_FIRE
	icon = 'icons/obj/projectiles.dmi'
	icon_state = "fireball"
	light_color = "#f8af07"
	light_outer_range = 2
	damage = SPELL_DMG(60)
	damage_type = BURN
	flag = "fire"
	woundclass = BCLASS_BURN
	speed = MAGE_PROJ_VERY_SLOW
	var/splash_damage = SPELL_DMG(15)
	impact_sounds = list('sound/misc/explode/incendiary (1).ogg', 'sound/misc/explode/incendiary (2).ogg')

/obj/projectile/magic/arcyne_bolt/piercing_note/fiery/on_hit(target)
	. = ..()
	if(. == BULLET_ACT_BLOCK || out_of_effective_range() || !isliving(firer))
		return
	var/turf/epicenter = get_turf(target)
	if(!epicenter)
		return
	for(var/turf/T in range(1, epicenter))
		new /obj/effect/temp_visual/fire(T)
		for(var/mob/living/L in T)
			if(L == target || L == firer || L.stat == DEAD)
				continue
			if(L.anti_magic_check())
				continue
			if(L.guard_deflect_spell("Fiery Note", TRUE, firer, punish_caster = FALSE))
				continue
			arcyne_strike(firer, L, null, splash_damage, BODY_ZONE_CHEST, BCLASS_BURN, spell_name = "Fiery Note", allow_shield_check = TRUE, damage_type = BURN, skip_animation = TRUE, no_crit = TRUE, SPELL_STRIKE_SCALING)

/obj/projectile/magic/arcyne_bolt/piercing_note/fiery/arc
	name = "arced fiery note"
	damage = SPELL_DMG(45)
	arcshot = TRUE
