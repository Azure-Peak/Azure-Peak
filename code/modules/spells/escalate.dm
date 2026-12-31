/atom/movable/screen/arc_maptext_holder/escalate_timer
	maptext_x = 0
	maptext_y = 11
	maptext_width = 32

/datum/action/cooldown/spell/escalate
	name = "ESCALATE"
	desc = "No more stallin! ATTACK THEM!!!"
	button_icon_state = "bcry"
	click_to_activate = FALSE
	charge_required = FALSE
	check_flags = AB_CHECK_CONSCIOUS
	primary_resource_type = SPELL_COST_NONE
	spell_requirements = SPELL_CASTABLE_WHILE_MOUNTED
	spell_flags = SPELL_IGNORE_SPELLBLOCK
	associated_skill = null
	associated_stat = null
	sound = null
	has_visual_effects = FALSE
	hide_charge_effect = TRUE
	var/datum/callback/on_escalate
	var/escalates_at
	var/atom/movable/screen/arc_maptext_holder/escalate_timer/timer_label

/datum/action/cooldown/spell/escalate/Destroy()
	on_escalate = null
	QDEL_NULL(timer_label)
	return ..()

/datum/action/cooldown/spell/escalate/create_button()
	var/atom/movable/screen/movable/action_button/button = ..()
	var/atom/movable/screen/arc_maptext_holder/label = new(button)
	label.maptext = MAPTEXT("ESCALATE")
	label.maptext_x = 0
	label.color = GLOW_COLOR_FIRE
	button.vis_contents += label
	if(!timer_label)
		timer_label = new()
	button.vis_contents += timer_label
	return button

/datum/action/cooldown/spell/escalate/proc/start_timer(time_left)
	escalates_at = world.time + time_left
	START_PROCESSING(SSfastprocess, src)

/datum/action/cooldown/spell/escalate/process()
	if(!owner || !escalates_at)
		return PROCESS_KILL
	var/time_left = max(escalates_at - world.time, 0)
	timer_label?.maptext = MAPTEXT("<center>[time2text(time_left, "mm:ss", 0)]</center>")
	if(!time_left)
		return PROCESS_KILL

/datum/action/cooldown/spell/escalate/cast(atom/cast_on)
	. = ..()
	if(!on_escalate)
		return FALSE
	on_escalate.Invoke(owner)
	return TRUE

/mob/living/proc/grant_escalate(datum/callback/on_escalate, time_left)
	revoke_escalate()
	var/datum/action/cooldown/spell/escalate/escalate = new(src)
	escalate.on_escalate = on_escalate
	escalate.Grant(src)
	if(time_left)
		escalate.start_timer(time_left)

/mob/living/proc/start_escalate_timer(time_left)
	var/datum/action/cooldown/spell/escalate/escalate = locate() in actions
	escalate?.start_timer(time_left)

/mob/living/proc/revoke_escalate()
	qdel(locate(/datum/action/cooldown/spell/escalate) in actions)

/mob/living/proc/shout_battlecry(mob/living/instigator)
	addtimer(CALLBACK(src, TYPE_PROC_REF(/mob, emote), "warcry", null, "lets out a battlecry!!!", FALSE, TRUE), src == instigator ? 0 : rand(1, 1 SECONDS))
