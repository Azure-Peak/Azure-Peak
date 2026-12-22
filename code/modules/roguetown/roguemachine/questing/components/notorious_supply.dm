/datum/component/notorious_supply

/datum/component/notorious_supply/Initialize(mob/living/bearer)
	if(!isitem(parent) || !istype(bearer))
		return COMPONENT_INCOMPATIBLE
	RegisterSignal(bearer, list(COMSIG_LIVING_DEATH, COMSIG_PARENT_QDELETING), PROC_REF(on_bearer_gone))

/datum/component/notorious_supply/proc/on_bearer_gone(datum/source)
	SIGNAL_HANDLER
	qdel(parent)
