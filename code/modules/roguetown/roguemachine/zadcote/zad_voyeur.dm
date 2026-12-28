/obj/item/roguemachine/zadcote/proc/begin_voyeur(datum/zadlink/link, mob/living/carbon/human/operator)
	if(!allows_voyeur)
		to_chat(operator, span_warning("You can't scry from this zadcote."))
		return FALSE
	if(!link || link.severed)
		to_chat(operator, span_warning("That zadlink is severed."))
		return FALSE
	var/obj/item/zadcage/cage = link.resolve_cage()
	if(!cage)
		to_chat(operator, span_warning("That zadlink has no bonded zadcage."))
		return FALSE
	if(cage.voyeur_screye?.resolve())
		to_chat(operator, span_warning("That zadcage is already being scried."))
		return FALSE
	if(world.time < voyeur_cooldown_until)
		to_chat(operator, span_warning("You can scry again in [DisplayTimeText(voyeur_cooldown_until - world.time)]."))
		return FALSE
	voyeur_cooldown_until = world.time + ZAD_VOYEUR_COOLDOWN
	to_chat(operator, span_notice("You put your hands onto the zadcote. Arcyne energy flows from the zadcote to you..."))
	cage.telegraph_voyeur()
	if(!do_after(operator, ZAD_VOYEUR_DOAFTER, target = src))
		if(!QDELETED(cage))
			cage.end_voyeur_visuals()
		return FALSE
	if(QDELETED(cage))
		return FALSE
	if(link.severed || !cage.start_voyeur(operator))
		cage.end_voyeur_visuals()
		return FALSE
	return TRUE

/obj/item/zadcage/proc/telegraph_voyeur()
	var/obj/effect/temp_visual/zad_tracked/zad_scry_marker/marker = new(get_turf(src))
	marker.start_tracking(src)
	voyeur_marker = WEAKREF(marker)
	playsound(src, pick('sound/vo/mobs/bird/CROW_01.ogg','sound/vo/mobs/bird/CROW_02.ogg','sound/vo/mobs/bird/CROW_03.ogg'), 70, TRUE, 2)
	var/mob/holder = holder_mob()
	if(holder && holder.stat != DEAD && holder.stat != UNCONSCIOUS)
		to_chat(holder, span_warning("The zad in your zadcage stirs."))

/obj/item/zadcage/proc/start_voyeur(mob/living/carbon/human/operator)
	if(!operator || !operator.key)
		return FALSE
	var/mob/holder = holder_mob()
	var/atom/movable/target = holder || src
	var/turf/cage_turf = get_turf(src)
	message_admins("ZAD VOYEUR: [operator.real_name] ([operator.ckey]) scryed via zadcage on [holder ? "[holder.real_name] ([holder.ckey])" : "the empty cage at [AREACOORD(cage_turf)]"]")
	log_game("ZAD VOYEUR: [operator.real_name] ([operator.ckey]) scryed via zadcage on [holder ? "[holder.real_name] ([holder.ckey])" : "the empty cage"]")
	var/atom/movable/broadcaster = visible_holder()
	var/source_desc
	if(broadcaster == src)
		source_desc = "the zad in [src]"
	else if(ismob(broadcaster))
		source_desc = "a zadcage on [broadcaster]"
	else
		source_desc = "[broadcaster]"
	broadcaster.visible_message(span_notice("A strange blue glow comes from [source_desc]."))
	add_filter("zad_voyeur_glow", 2, list("type" = "outline", "size" = 1, "color" = "#4488ff"))
	set_light(2, 2, 2, l_color = "#1b7bf1")
	var/mob/dead/observer/eye/screye/zadcote_voyeur/S = operator.scry_ghost(/mob/dead/observer/eye/screye/zadcote_voyeur)
	if(!S)
		end_voyeur_visuals()
		return FALSE
	S.bonded_cage = WEAKREF(src)
	voyeur_screye = WEAKREF(S)
	if(holder)
		voyeur_holder = WEAKREF(holder)
	S.ManualFollow(target)
	operator.visible_message(span_danger("[operator] stares into the zadcote as [operator.p_their()] eyes roll back into [operator.p_their()] head."))
	to_chat(S, span_notice("Your vision is replaced with that of a zad. Click <b>Stop Scrying</b> in the IC Tab to return early. The scry will end on its own after [ZAD_VOYEUR_DURATION / (1 MINUTES)] minute\s."))
	if(holder && holder.stat != DEAD && holder.stat != UNCONSCIOUS)
		holder.throw_alert("scryingeye", /atom/movable/screen/alert/scryingeye, override = TRUE)
		to_chat(holder, span_warning("You feel a pair of eyes peering through the zad in your zadcage."))
		holder.balloon_alert_to_viewers("<font color='#b388ff'>scried!</font>")
		holder.playsound_local(holder, 'sound/magic/scryed_on.ogg', 75, TRUE)
	voyeur_timer = addtimer(CALLBACK(src, PROC_REF(finish_voyeur)), ZAD_VOYEUR_DURATION, TIMER_STOPPABLE)
	return TRUE

/obj/item/zadcage/proc/finish_voyeur()
	var/mob/dead/observer/eye/screye/zadcote_voyeur/S = voyeur_screye?.resolve()
	var/mob/holder = voyeur_holder?.resolve()
	voyeur_screye = null
	voyeur_holder = null
	if(voyeur_timer)
		deltimer(voyeur_timer)
		voyeur_timer = null
	end_voyeur_visuals()
	if(holder)
		holder.clear_alert("scryingeye", TRUE)
	if(S && !QDELETED(S))
		S.bonded_cage = null
		S.reenter_corpse()

/obj/item/zadcage/proc/end_voyeur_visuals()
	remove_filter("zad_voyeur_glow")
	set_light(0)
	var/obj/effect/temp_visual/zad_tracked/zad_scry_marker/marker = voyeur_marker?.resolve()
	voyeur_marker = null
	if(marker && !QDELETED(marker))
		qdel(marker)

/mob/dead/observer/eye/screye/zadcote_voyeur
	name = "scrying through a zad"
	var/datum/weakref/bonded_cage

/mob/dead/observer/eye/screye/zadcote_voyeur/Initialize(mapload)
	. = ..()
	add_verb(src, /mob/dead/observer/eye/screye/zadcote_voyeur/proc/end_zad_voyeur)

/mob/dead/observer/eye/screye/zadcote_voyeur/proc/end_zad_voyeur()
	set category = "IC"
	set name = "Stop Scrying"
	set desc = "Stop scrying through the zad and return to your body."
	var/obj/item/zadcage/cage = bonded_cage?.resolve()
	if(cage)
		cage.finish_voyeur()
	else
		reenter_corpse()
