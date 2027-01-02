/datum/mob_descriptor/voice
	abstract_type = /datum/mob_descriptor/voice
	slot = MOB_DESCRIPTOR_SLOT_VOICE
	verbage = "%SPEAK%"
	prefix = "a"
	suffix = "voice"

/datum/mob_descriptor/voice/proc/get_speaking_name(voice_gender, mob/living/described = null)
	return "[name] [voice_gender]"

/datum/mob_descriptor/voice/ordinary
	name = "Ordinary"
	prefix = "an"

/datum/mob_descriptor/voice/monotone
	name = "Monotone"

/datum/mob_descriptor/voice/deep
	name = "Deep"

/datum/mob_descriptor/voice/soft
	name = "Soft"

/datum/mob_descriptor/voice/shrill
	name = "Shrill"

/datum/mob_descriptor/voice/sleepy
	name = "Sleepy"

/datum/mob_descriptor/voice/commanding
	name = "Commanding"

/datum/mob_descriptor/voice/kind
	name = "Kind"

/datum/mob_descriptor/voice/growly
	name = "Growly"

/datum/mob_descriptor/voice/androgynous
	name = "Androgynous"
	prefix = "an"

/datum/mob_descriptor/voice/androgynous/get_speaking_name(voice_gender)
	return "Androgynous Person"

/datum/mob_descriptor/voice/nasal
	name = "Nasal"

/datum/mob_descriptor/voice/refined
	name = "Refined"

/datum/mob_descriptor/voice/cheery
	name = "Cheery"

/datum/mob_descriptor/voice/dispassionate
	name = "Dispassionate"

/datum/mob_descriptor/voice/gravelly
	name = "Gravelly"

/datum/mob_descriptor/voice/whiny
	name = "Whiny"

/datum/mob_descriptor/voice/melodic
	name = "Melodic"

/datum/mob_descriptor/voice/drawling
	name = "Drawling"

/datum/mob_descriptor/voice/stilted
	name = "Stilted"

/datum/mob_descriptor/voice/grave
	name = "Grave"

/datum/mob_descriptor/voice/doting
	name = "Doting"

/datum/mob_descriptor/voice/booming
	name = "Booming"

/datum/mob_descriptor/voice/lisping
	name = "Lisping"

/datum/mob_descriptor/voice/honeyed
	name = "Honeyed"

/datum/mob_descriptor/voice/facetious
	name = "Facetious"

/datum/mob_descriptor/voice/snide
	name = "Snide"

/datum/mob_descriptor/voice/smoker
	name = "Smoker's"

/datum/mob_descriptor/voice/smoker/get_speaking_name(voice_gender)
	return "Gravelly [voice_gender]"

/datum/mob_descriptor/voice/venomous
	name = "Venomous"

/datum/mob_descriptor/voice/hoarse
	name = "Hoarse"

/datum/mob_descriptor/voice/acerbic
	name = "Acerbic"
	prefix = "an"

/datum/mob_descriptor/voice/caustic
	name = "Caustic"

/datum/mob_descriptor/voice/laconic
	name = "Laconic"

/datum/mob_descriptor/voice/custom
	prefix = null
	var/custom_index

/datum/mob_descriptor/voice/custom/can_describe(mob/living/described)
	return length(described.custom_descriptors) >= custom_index

/datum/mob_descriptor/voice/custom/get_description(mob/living/described)
	var/datum/custom_descriptor_entry/entry = described.custom_descriptors[custom_index]
	return entry.content_text

/datum/mob_descriptor/voice/custom/get_examine_description(mob/living/described)
	return LOWER_TEXT(get_description(described))

/datum/mob_descriptor/voice/custom/get_pre_string(mob/living/described)
	var/datum/custom_descriptor_entry/entry = described.custom_descriptors[custom_index]
	switch(entry.prefix_type)
		if(CUSTOM_PREFIX_HAS_A)
			return "a "
		if(CUSTOM_PREFIX_HAS_AN)
			return "an "
	return null

/datum/mob_descriptor/voice/custom/get_speaking_name(voice_gender, mob/living/described = null)
	if(!described || length(described.custom_descriptors) < custom_index)
		return voice_gender
	var/datum/custom_descriptor_entry/entry = described.custom_descriptors[custom_index]
	if(!length(entry.content_text))
		return voice_gender
	return "[capitalize_uncased(entry.content_text)] [voice_gender]"

/datum/mob_descriptor/voice/custom/nine
	name = "Custom Voice"
	custom_index = 9
