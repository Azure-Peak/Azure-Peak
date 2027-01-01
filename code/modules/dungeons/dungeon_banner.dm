/obj/structure/dungeon_banner
	name = "banner"
	icon = 'icons/roguetown/misc/ravox_flags.dmi'
	icon_state = "redsmall"
	anchored = TRUE
	density = FALSE
	layer = BELOW_MOB_LAYER
	resistance_flags = INDESTRUCTIBLE
	var/datum/dungeon/dungeon
	var/raised = FALSE
	var/lowered_icon = "redsmall"
	var/raised_icon = "red"

/obj/structure/dungeon_banner/Initialize(mapload, datum/dungeon/owner)
	. = ..()
	dungeon = owner

/obj/structure/dungeon_banner/Destroy()
	if(dungeon)
		if(dungeon.banner == src)
			dungeon.banner = null
		dungeon = null
	return ..()

/obj/structure/dungeon_banner/attack_hand(mob/user)
	. = ..()
	if(!isliving(user) || !user.mind || !dungeon)
		return
	var/was_raised = raised
	var/question = raised ? "Tear down this banner? The dungeon will repopulate." : "Take over this dungeon? It will not repopulate. However, one of you must be here at least once every [DUNGEON_HOLD_ABSENCE / (1 MINUTES)] minutes."
	if(tgui_alert(user, question, dungeon.name, list("Yes", "No")) != "Yes")
		return
	if(QDELETED(src) || !user.Adjacent(src) || !do_after(user, DUNGEON_HOLD_CHANNEL, target = src))
		return
	if(QDELETED(src) || !dungeon || raised != was_raised)
		return
	if(raised)
		user.visible_message(span_warning("[user] tears down [src]."))
		dungeon.release_hold()
	else
		user.visible_message(span_notice("[user] raises [src]."))
		dungeon.take_hold(user)

/obj/structure/dungeon_banner/proc/set_raised(new_raised)
	raised = new_raised
	icon_state = raised ? raised_icon : lowered_icon

/datum/dungeon/proc/place_banner()
	if(banner || layout || !repopulates || !boss_spawn)
		return
	banner = new(get_turf(boss_spawn), src)

/datum/dungeon/proc/remove_banner()
	holders.Cut()
	QDEL_NULL(banner)

/datum/dungeon/proc/take_hold(mob/living/user)
	holders.Cut()
	var/list/present = get_players()
	present |= user
	for(var/mob/living/player as anything in present)
		if(player.mind)
			holders |= player.mind
	last_holder_visit = world.time
	banner?.set_raised(TRUE)
	reoccupy_pending = FALSE
	if(!reoccupy_timer)
		reoccupy_timer = addtimer(CALLBACK(src, PROC_REF(on_reoccupy_due)), DUNGEON_HOLD_ABSENCE, TIMER_STOPPABLE)

/datum/dungeon/proc/end_hold()
	holders.Cut()
	banner?.set_raised(FALSE)

/datum/dungeon/proc/release_hold()
	end_hold()
	deltimer(reoccupy_timer)
	reoccupy_timer = addtimer(CALLBACK(src, PROC_REF(on_reoccupy_due)), reoccupy_delay, TIMER_STOPPABLE)

/datum/dungeon/proc/note_holders()
	for(var/mob/living/player as anything in get_players())
		if(player.mind in holders)
			last_holder_visit = world.time
			return

/datum/dungeon/proc/extend_hold()
	if(!length(holders))
		return FALSE
	note_holders()
	var/remaining = last_holder_visit + DUNGEON_HOLD_ABSENCE - world.time
	if(remaining <= 0)
		end_hold()
		return FALSE
	reoccupy_timer = addtimer(CALLBACK(src, PROC_REF(on_reoccupy_due)), remaining, TIMER_STOPPABLE)
	return TRUE
