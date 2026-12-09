/datum/class_choice/implement
	name = "Implement"
	slot = "backr"
	var/tier = "lesser"

/datum/class_choice/implement/New()
	options = GLOB.implement_choices[tier]
	return ..()

/datum/class_choice/implement/greater
	tier = "greater"

/datum/class_choice/implement/grand
	tier = "grand"

/datum/class_choice/implement/witch
	requires = list("Witch Type" = "Old Magick")
