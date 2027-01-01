/datum/component/item_spell
	dupe_mode = COMPONENT_DUPE_UNIQUE
	var/datum/action/cooldown/spell/spell
	var/list/active_slots
	var/enabled = TRUE
	var/datum/weakref/wearer_ref

/datum/component/item_spell/Initialize(spell_type, list/active_slots = list(ITEM_SLOT_HANDS))
	if(!isitem(parent))
		return COMPONENT_INCOMPATIBLE
	src.active_slots = active_slots
	spell = new spell_type(parent)

/datum/component/item_spell/RegisterWithParent()
	RegisterSignal(parent, COMSIG_ITEM_EQUIPPED, PROC_REF(on_equipped))
	RegisterSignal(parent, COMSIG_ITEM_DROPPED, PROC_REF(on_dropped))
	RegisterSignal(parent, COMSIG_PARENT_EXAMINE, PROC_REF(on_examine))

/datum/component/item_spell/UnregisterFromParent()
	UnregisterSignal(parent, list(COMSIG_ITEM_EQUIPPED, COMSIG_ITEM_DROPPED, COMSIG_PARENT_EXAMINE))

/datum/component/item_spell/Destroy(force, silent)
	wearer_ref = null
	update_spell()
	QDEL_NULL(spell)
	return ..()

/datum/component/item_spell/proc/on_equipped(datum/source, mob/user, slot)
	SIGNAL_HANDLER
	wearer_ref = (slot in active_slots) ? WEAKREF(user) : null
	update_spell()

/datum/component/item_spell/proc/on_dropped(datum/source, mob/user)
	SIGNAL_HANDLER
	wearer_ref = null
	update_spell()

/datum/component/item_spell/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	if(!QDELETED(spell))
		examine_list += span_info("It grants [spell.name] while [(ITEM_SLOT_HANDS in active_slots) ? "held" : "worn"].")

/datum/component/item_spell/proc/set_enabled(new_enabled)
	enabled = new_enabled
	update_spell()

/datum/component/item_spell/proc/update_spell()
	if(QDELETED(spell))
		return
	var/mob/living/wearer = enabled ? wearer_ref?.resolve() : null
	if(spell.owner == wearer)
		return
	if(spell.owner)
		if(spell.currently_charging || spell.charged)
			spell.cancel_casting()
		spell.Remove(spell.owner)
	if(isliving(wearer))
		spell.Grant(wearer)
