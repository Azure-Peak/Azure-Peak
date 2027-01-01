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

/obj/structure/dungeon_banner/examine(mob/user)
	. = ..()
	. += span_info(DUNGEON_HOLD_NOTE)

/obj/structure/dungeon_banner/attack_hand(mob/user)
	. = ..()
	if(!isliving(user) || !user.mind || !dungeon)
		return
	var/was_raised = raised
	var/question = raised ? "Tear down this banner? The dungeon will repopulate." : "Take over this dungeon? It will not repopulate. However, one of you must return here at least once every [DUNGEON_HOLD_ABSENCE / (1 MINUTES)] minutes.\n\n[DUNGEON_HOLD_NOTE]"
	if(tgui_alert(user, question, dungeon.name, list("Yes", "No")) != "Yes")
		return
	if(QDELETED(src) || !user.Adjacent(src) || !do_after(user, DUNGEON_HOLD_CHANNEL, target = src))
		return
	if(QDELETED(src) || !dungeon || raised != was_raised)
		return
	if(raised)
		user.visible_message(span_warning("[user] tears down a banner."))
		dungeon.release_hold(user)
	else
		user.visible_message(span_notice("[user] raises a banner to claim the ruin for themselves."))
		dungeon.take_hold(user)

/obj/structure/dungeon_banner/proc/set_raised(new_raised)
	raised = new_raised
	icon_state = raised ? raised_icon : lowered_icon

/datum/dungeon/proc/place_banner()
	if(banner || layout || !repopulates || !boss_spawn)
		return
	banner = new(get_turf(boss_spawn), src)

/datum/dungeon/proc/remove_banner()
	end_hold()
	QDEL_NULL(banner)

/datum/dungeon/proc/take_hold(mob/living/user)
	holders.Cut()
	var/list/present = get_players()
	present |= user
	for(var/mob/living/player as anything in present)
		if(player.mind)
			holders |= player.mind
	last_holder_visit = world.time
	restart_hold_warnings()
	banner?.set_raised(TRUE)
	reoccupy_pending = FALSE
	if(!reoccupy_timer)
		reoccupy_timer = addtimer(CALLBACK(src, PROC_REF(on_reoccupy_due)), DUNGEON_HOLD_ABSENCE, TIMER_STOPPABLE)

/datum/dungeon/proc/end_hold()
	clear_hold_warnings()
	deltimer(hold_warning_timer)
	hold_warning_timer = null
	holders.Cut()
	banner?.set_raised(FALSE)

/datum/dungeon/proc/release_hold(mob/living/user)
	var/list/former_holders = holders - user?.mind
	if(length(former_holders))
		addtimer(CALLBACK(src, PROC_REF(notify_torn_down), former_holders), DUNGEON_HOLD_TEARDOWN_NOTICE)
	end_hold()
	deltimer(reoccupy_timer)
	reoccupy_timer = addtimer(CALLBACK(src, PROC_REF(on_reoccupy_due)), reoccupy_delay, TIMER_STOPPABLE)

/datum/dungeon/proc/notify_torn_down(list/former_holders)
	var/message = "You have a feeling that your banner has been torn down at [name]."
	var/category = "dungeon_banner_[REF(src)]"
	for(var/datum/mind/holder as anything in former_holders)
		var/mob/target = holder.current
		if(!target)
			continue
		to_chat(target, span_userdanger(message))
		target.playsound_local(target, 'sound/misc/notice (2).ogg', 100, FALSE)
		var/atom/movable/screen/alert/dungeon_banner_torn/notice = target.throw_alert(category, /atom/movable/screen/alert/dungeon_banner_torn)
		if(notice)
			notice.desc = message
			notice.category = category

/atom/movable/screen/alert/dungeon_banner_torn
	name = "Banner Torn Down"
	icon = 'icons/roguetown/misc/ravox_flags.dmi'
	icon_state = "redsmall"

/atom/movable/screen/alert/dungeon_banner_torn/Click()
	to_chat(usr, span_userdanger(desc))
	usr.clear_alert(category)
	return TRUE

/datum/dungeon/proc/note_holders()
	for(var/mob/living/player as anything in get_players())
		if(player.mind in holders)
			mark_holder_present()
			return

/datum/dungeon/proc/mark_holder_present()
	last_holder_visit = world.time
	if(hold_warned)
		restart_hold_warnings()

/datum/dungeon/proc/restart_hold_warnings()
	var/static/list/warnings = DUNGEON_HOLD_WARNINGS
	clear_hold_warnings()
	deltimer(hold_warning_timer)
	hold_warning_timer = addtimer(CALLBACK(src, PROC_REF(check_hold_warning)), DUNGEON_HOLD_ABSENCE - warnings[1], TIMER_STOPPABLE)

/datum/dungeon/proc/clear_hold_warnings()
	hold_warned = FALSE
	var/category = "dungeon_hold_[REF(src)]"
	for(var/datum/mind/holder as anything in holders)
		holder.current?.clear_alert(category)

/datum/dungeon/proc/check_hold_warning()
	var/static/list/warnings = DUNGEON_HOLD_WARNINGS
	hold_warning_timer = null
	if(!length(holders))
		return
	note_holders()
	var/remaining = last_holder_visit + DUNGEON_HOLD_ABSENCE - world.time
	if(hold_warning_timer || remaining <= 0)
		return
	var/next_warning = 0
	for(var/warning in warnings)
		if(remaining > warning)
			next_warning = warning
			break
	if(remaining <= warnings[1])
		warn_holders(remaining)
	hold_warning_timer = addtimer(CALLBACK(src, PROC_REF(check_hold_warning)), max(remaining - next_warning, 1 SECONDS), TIMER_STOPPABLE)

/datum/dungeon/proc/warn_holders(remaining)
	hold_warned = TRUE
	var/message = "Your banner at [name] will fall in [round(remaining / (1 MINUTES))] minutes."
	var/category = "dungeon_hold_[REF(src)]"
	for(var/datum/mind/holder as anything in holders)
		var/mob/target = holder.current
		if(!target || target.stat == DEAD)
			continue
		to_chat(target, span_userdanger(message))
		target.playsound_local(target, 'sound/misc/notice (2).ogg', 100, FALSE)
		target.clear_alert(category)
		var/atom/movable/screen/alert/dungeon_banner_warning/notice = target.throw_alert(category, /atom/movable/screen/alert/dungeon_banner_warning)
		if(notice)
			notice.desc = "[message] Return there to renew your claim."

/atom/movable/screen/alert/dungeon_banner_warning
	name = "Banner Warning"
	icon = 'icons/roguetown/misc/ravox_flags.dmi'
	icon_state = "redsmall"

/atom/movable/screen/alert/dungeon_banner_warning/Click()
	to_chat(usr, span_userdanger(desc))
	return TRUE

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
