/datum/component/bound_spell
	dupe_mode = COMPONENT_DUPE_UNIQUE
	var/list/spell_types
	var/list/spells = list()
	var/datum/weakref/owner_ref

/datum/component/bound_spell/Initialize(spell_types)
	if(!isitem(parent))
		return COMPONENT_INCOMPATIBLE
	src.spell_types = islist(spell_types) ? spell_types : list(spell_types)

/datum/component/bound_spell/RegisterWithParent()
	RegisterSignal(parent, COMSIG_ITEM_ATTACK_SELF, PROC_REF(on_attack_self))
	RegisterSignal(parent, COMSIG_PARENT_EXAMINE, PROC_REF(on_examine))

/datum/component/bound_spell/UnregisterFromParent()
	UnregisterSignal(parent, list(COMSIG_ITEM_ATTACK_SELF, COMSIG_PARENT_EXAMINE))

/datum/component/bound_spell/Destroy(force, silent)
	unbind()
	return ..()

/datum/component/bound_spell/proc/get_spell_names()
	var/list/names = list()
	for(var/datum/action/cooldown/spell/spell_type as anything in spell_types)
		names += initial(spell_type.name)
	return names

/datum/component/bound_spell/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	var/mob/living/owner = owner_ref?.resolve()
	if(owner)
		examine_list += span_info("It is bound to [owner == user ? "me" : owner.real_name].")
	else
		examine_list += span_info("It is not bound to anyone.")
	if(owner != user)
		examine_list += span_info("Use it in hand to bind it. Binding it grants [english_list(get_spell_names())].")

/datum/component/bound_spell/proc/on_attack_self(datum/source, mob/living/user)
	SIGNAL_HANDLER
	if(!isliving(user) || user == owner_ref?.resolve())
		return
	INVOKE_ASYNC(src, PROC_REF(start_binding), user)

/datum/component/bound_spell/proc/start_binding(mob/living/user)
	to_chat(user, span_notice("I begin binding [parent] to myself."))
	if(!do_after(user, BOUND_SPELL_BIND_TIME, target = parent) || !user.is_holding(parent))
		return
	bind(user)
	to_chat(user, span_notice("[parent] is now bound to me."))

/datum/component/bound_spell/proc/bind(mob/living/user)
	unbind()
	owner_ref = WEAKREF(user)
	for(var/spell_type in spell_types)
		var/datum/action/cooldown/spell/spell = new spell_type(parent)
		spell.Grant(user)
		spells += spell

/datum/component/bound_spell/proc/unbind()
	var/mob/living/owner = owner_ref?.resolve()
	if(owner)
		to_chat(owner, span_warning("[parent] is no longer bound to me."))
	owner_ref = null
	for(var/datum/action/cooldown/spell/spell as anything in spells)
		if(!QDELETED(spell))
			qdel(spell)
	spells.Cut()
