/datum/component/contract_spawn
	var/dust_scheduled = FALSE
	var/gear_marked = FALSE

/datum/component/contract_spawn/Initialize(dust_corpse = TRUE)
	if(!isliving(parent))
		return COMPONENT_INCOMPATIBLE
	if(dust_corpse)
		RegisterSignal(parent, COMSIG_LIVING_DEATH, PROC_REF(on_death))
	RegisterSignal(parent, COMSIG_PARENT_QDELETING, PROC_REF(on_parent_qdel))
	addtimer(CALLBACK(src, PROC_REF(mark_gear)), CONTRACT_GEAR_MARK_DELAY)

/datum/component/contract_spawn/proc/mark_gear()
	gear_marked = TRUE
	var/mob/living/owner = parent
	for(var/obj/item/gear in owner.GetAllContents(/obj/item))
		ADD_TRAIT(gear, TRAIT_CONTRACT_GEAR, CONTRACT_SPAWN_TRAIT)

/datum/component/contract_spawn/proc/on_death(datum/source, gibbed)
	SIGNAL_HANDLER
	if(gibbed || dust_scheduled)
		return
	dust_scheduled = TRUE
	addtimer(CALLBACK(src, PROC_REF(dust_corpse)), QUEST_MOB_DUST_DELAY)

/datum/component/contract_spawn/proc/dust_corpse()
	dust_scheduled = FALSE
	var/mob/living/corpse = parent
	if(corpse.stat != DEAD)
		return
	if(HAS_TRAIT(corpse, TRAIT_NO_ROT))
		dust_scheduled = TRUE
		addtimer(CALLBACK(src, PROC_REF(dust_corpse)), QUEST_MOB_DUST_DELAY)
		return
	corpse.dust()

/datum/component/contract_spawn/proc/on_parent_qdel(datum/source, force)
	SIGNAL_HANDLER
	drop_foreign_gear()

/datum/component/contract_spawn/proc/drop_foreign_gear()
	if(!gear_marked || !ishuman(parent))
		return
	var/mob/living/carbon/human/owner = parent
	var/turf/T = get_turf(owner)
	if(!T)
		return
	owner.spill_embedded_objects()
	for(var/obj/item/gear in owner.get_equipped_items(TRUE) + owner.held_items)
		if(HAS_TRAIT(gear, TRAIT_CONTRACT_GEAR))
			drop_foreign_contents(gear, T)
		else if(!(gear.item_flags & ABSTRACT))
			owner.dropItemToGround(gear, TRUE)

/datum/component/contract_spawn/proc/drop_foreign_contents(obj/item/container, turf/T)
	if(!container.GetComponent(/datum/component/storage) && !container.GetComponent(/datum/component/holster))
		return
	for(var/obj/item/inner in container.contents)
		if(HAS_TRAIT(inner, TRAIT_CONTRACT_GEAR))
			drop_foreign_contents(inner, T)
		else if(!container.release_held(inner, T))
			inner.forceMove(T)
