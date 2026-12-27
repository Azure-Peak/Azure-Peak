#define SKILL_BIND_GLOW_FILTER "skill_bind_glow"

/datum/component/skill_bind
	var/bound_skill
	var/list/original_secondary
	var/list/applied_secondary
	var/datum/weakref/binder_ref
	var/glow_applied = FALSE

/datum/component/skill_bind/Initialize(skill, mob/binder)
	if(!isitem(parent))
		return COMPONENT_INCOMPATIBLE
	if(!skill)
		return COMPONENT_INCOMPATIBLE
	bound_skill = skill
	if(binder)
		binder_ref = WEAKREF(binder)
	var/obj/item/I = parent
	original_secondary = I.secondary_skills
	applied_secondary = original_secondary ? original_secondary.Copy() : list()
	applied_secondary[bound_skill] = max(applied_secondary[bound_skill] || 0, 1)
	I.secondary_skills = applied_secondary
	apply_glow(I)
	RegisterSignal(parent, COMSIG_PARENT_EXAMINE, PROC_REF(on_examine))
	RegisterSignal(parent, COMSIG_ITEM_EQUIPPED, PROC_REF(on_equipped))

/datum/component/skill_bind/proc/apply_glow(obj/item/I)
	if(glow_applied || already_glows(I))
		return
	I.add_filter(SKILL_BIND_GLOW_FILTER, 2, list("type" = "drop_shadow", "x" = 0, "y" = 0, "size" = 1, "offset" = 2, "color" = GLOW_COLOR_ARCANE))
	glow_applied = TRUE

/datum/component/skill_bind/proc/already_glows(obj/item/I)
	if(I.GetComponent(/datum/component/conjured_item))
		return TRUE
	for(var/filter_name in I.filter_data)
		var/list/params = I.filter_data[filter_name]
		if(params?["type"] == "outline" || params?["type"] == "drop_shadow")
			return TRUE
	return FALSE

/datum/component/skill_bind/proc/on_equipped(datum/source, mob/equipper, slot)
	SIGNAL_HANDLER
	var/mob/binder = binder_ref?.resolve()
	if(equipper && equipper == binder)
		return
	var/obj/item/I = parent
	if(istype(I))
		I.visible_message(span_warning("The bond on [I] breaks."))
	qdel(src)

/datum/component/skill_bind/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	examine_list += "It is bound. Its caster can use Arcyne Armament with it."

/datum/component/skill_bind/Destroy()
	var/obj/item/I = parent
	if(istype(I))
		if(I.secondary_skills == applied_secondary)
			I.secondary_skills = original_secondary
		if(glow_applied)
			I.remove_filter(SKILL_BIND_GLOW_FILTER)
			glow_applied = FALSE
	original_secondary = null
	applied_secondary = null
	return ..()

#undef SKILL_BIND_GLOW_FILTER
