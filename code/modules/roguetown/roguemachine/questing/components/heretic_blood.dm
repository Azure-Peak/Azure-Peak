/datum/component/heretic_blood
	var/marques = 0

/datum/component/heretic_blood/Initialize(_marques)
	if(!isliving(parent) || _marques <= 0)
		return COMPONENT_INCOMPATIBLE
	marques = _marques
