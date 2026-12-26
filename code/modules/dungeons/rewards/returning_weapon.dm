/datum/component/returning_weapon
	dupe_mode = COMPONENT_DUPE_UNIQUE
	var/datum/weakref/owner_ref

/datum/component/returning_weapon/Initialize()
	if(!isitem(parent))
		return COMPONENT_INCOMPATIBLE
	RegisterSignal(parent, COMSIG_ITEM_ATTACK_SELF, PROC_REF(on_attack_self))
	RegisterSignal(parent, COMSIG_MOVABLE_IMPACT, PROC_REF(on_impact))
	RegisterSignal(parent, COMSIG_PARENT_EXAMINE, PROC_REF(on_examine))

/datum/component/returning_weapon/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	var/mob/living/owner = owner_ref?.resolve()
	if(owner)
		examine_list += span_info("It is bound to [owner == user ? "me" : owner.real_name].")
	else
		examine_list += span_info("It is not bound to anyone.")
	if(owner != user)
		examine_list += span_info("Use it in hand to bind it. It returns to its owner when thrown.")

/datum/component/returning_weapon/proc/on_attack_self(datum/source, mob/living/user)
	SIGNAL_HANDLER
	if(!isliving(user) || user == owner_ref?.resolve())
		return
	INVOKE_ASYNC(src, PROC_REF(bind_to), user)

/datum/component/returning_weapon/proc/bind_to(mob/living/user)
	to_chat(user, span_notice("I begin binding [parent] to myself."))
	if(!do_after(user, RETURNING_WEAPON_BIND_TIME, target = parent) || !user.is_holding(parent))
		return
	owner_ref = WEAKREF(user)
	to_chat(user, span_notice("[parent] is now bound to me."))

/datum/component/returning_weapon/proc/on_impact(datum/source, atom/hit_atom, datum/thrownthing/throwingdatum)
	SIGNAL_HANDLER
	var/mob/living/owner = owner_ref?.resolve()
	if(!owner || throwingdatum?.thrower != owner)
		return
	addtimer(CALLBACK(src, PROC_REF(return_to_owner)), RETURNING_WEAPON_DELAY, TIMER_UNIQUE | TIMER_OVERRIDE)

/datum/component/returning_weapon/proc/return_to_owner()
	var/obj/item/weapon = parent
	var/mob/living/owner = owner_ref?.resolve()
	if(!owner || owner.stat == DEAD)
		return
	if(weapon.is_embedded)
		if(istype(weapon.loc, /obj/item/bodypart))
			var/obj/item/bodypart/limb = weapon.loc
			limb.remove_embedded_object(weapon)
		else if(isliving(weapon.loc))
			var/mob/living/victim = weapon.loc
			victim.simple_remove_embedded_object(weapon)
	if(QDELETED(weapon) || !isturf(weapon.loc) || weapon.throwing)
		return
	playsound(weapon, 'sound/magic/blink.ogg', 30, TRUE)
	owner.put_in_hands(weapon)
	owner.visible_message(span_notice("[weapon] returns to [owner]."), span_notice("[weapon] returns to me."))
