/datum/crafting_recipe/roguetown/gravemarker
	name = "grave marker"
	result = /obj/structure/gravemarker
	reqs = list(/obj/item/grown/log/tree/stick = 1)
	time = 10 SECONDS
	verbage_simple = "tie together"
	verbage = "ties together"
	craftsound = 'sound/foley/Building-01.ogg'
	structurecraft = /obj/structure/closet/dirthole
	craftdiff = 0

/datum/crafting_recipe/roguetown/gravemarker/TurfCheck(mob/user, turf/T)
	if(!(locate(/obj/structure/closet/dirthole) in T))
		to_chat(user, span_warning("There is no grave here."))
		return FALSE
	for(var/obj/structure/closet/dirthole/D in T)
		if(D.stage != 4)
			to_chat(user, span_warning("The grave isn't covered."))
			return FALSE
	if(locate(/obj/structure/gravemarker) in T)
		to_chat(user, span_warning("This grave is already hallowed."))
		return FALSE
	return TRUE

/obj/structure/gravemarker
	name = "grave marker"
	desc = "A simple marker honouring the departed.."
	icon = 'icons/turf/roguefloor.dmi'
	icon_state = "gravemarker1"
	density = FALSE
	max_integrity = 0
	static_debris = list(/obj/item/grown/log/tree/stick = 1)
	anchored = TRUE
	layer = 2.91
	obj_flags = UNIQUE_RENAME
	var/wrotesign

/obj/structure/gravemarker/examine(mob/user)
	. = ..()
	if(wrotesign)
		if(!user.is_literate())
			. += "I do not know how to read. Not like this one's name matters much anymore."
		else
			. += span_notice("A grave marker. It says... \"[wrotesign]\".")


/obj/structure/gravemarker/attackby(obj/item/W, mob/user, params)
	if(!user.cmode)
		if(!user.is_literate())
			to_chat(user, span_warning("I do not know how to write. It shall remain unmarked."))
			return
		if((user.used_intent.blade_class == BCLASS_STAB) && (W.wlength == WLENGTH_SHORT))
			if(wrotesign)
				to_chat(user, span_warning("Something is already carved here."))
				return
			else
				var/inputty = stripped_input(user, "Someone rests here. Perhaps I should carve a name?", "", null, 200)
				if(inputty && !wrotesign)
					wrotesign = inputty
					name = "[inputty]"
		else
			to_chat(user, span_warning("Alas, this will not work. I could carve words, if I stabbed at this with something possessing a short, sharp point. A knife comes to mind."))
			return

/obj/structure/gravemarker/Destroy()
	var/turf/T = get_turf(src)
	if(T)
		new /obj/item/grown/log/tree/stick(T)
	..()

/mob/dead/new_player/proc/reducespawntime(amt)
	if(ckey)
		if(amt)
			if(GLOB.respawntimes[ckey])
				GLOB.respawntimes[ckey] = GLOB.respawntimes[ckey] + amt

/obj/structure/gravemarker/OnCrafted(dir, mob/user)
	icon_state = "gravemarker[rand(1,3)]"
	var/burial_favor_awarded = FALSE
	for(var/obj/structure/closet/dirthole/hole in loc)
		if(hole.stage == 4 && !hole.opened)
			if(award_burial_favor(hole))
				burial_favor_awarded = TRUE
		if(pacify_coffin(hole, user))
			to_chat(user, span_notice("I feel their soul finding peace..."))
	if(burial_favor_awarded)
		to_chat(user, span_notice("I've given the deceased a proper burial. I feel the gods smile upon my actions."))
	return ..()

/obj/structure/gravemarker/proc/award_burial_favor(atom/movable/container)
	var/awarded = FALSE
	for(var/atom/movable/content in container)
		if(ishuman(content))
			var/mob/living/carbon/human/corpse = content
			var/datum/mind/character = corpse.mind || corpse.last_mind
			if(corpse.stat != DEAD || !character?.key || character.church_burial_favor_given)
				continue
			var/dnr = HAS_TRAIT(corpse, TRAIT_DNR)
			if(!dnr && character.current == corpse)
				for(var/mob/dead/observer/ghost in GLOB.observer_list)
					if(ghost.mind == character && !ghost.can_reenter_corpse)
						dnr = TRUE
						break
			if(dnr)
				character.church_burial_favor_given = TRUE
				GLOB.church_favor.earn(50, "NECRA - BURIAL RITES GIVEN")
				awarded = TRUE
		else if(!ismob(content))
			if(award_burial_favor(content))
				awarded = TRUE
	return awarded
