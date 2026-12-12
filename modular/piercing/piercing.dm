/datum/sprite_accessory/piercing
	abstract_type = /datum/sprite_accessory/piercing
	icon = 'modular/icons/mob/sprite_accessory/piercings/rings.dmi'
	color_key_name = "Piercings"
	layer = BODY_ADJ_LAYER
	color_disabled = TRUE
	var/piercing_type

/datum/sprite_accessory/piercing/get_icon_state(obj/item/organ/organ, obj/item/bodypart/bodypart, mob/living/carbon/owner)
	var/obj/item/organ/breasts/breasts = owner.getorganslot(ORGAN_SLOT_BREASTS)
	var/tag = icon_state
	pixel_y = 0
	pixel_x = 0
	if(!breasts)
		tag += "-1"
		if(!owner.is_bulky_body())
			if(owner.gender == MALE)
				pixel_y = 1
			if(is_species(owner,/datum/species/elf) && owner.gender == MALE)
				pixel_y = 2
		else
			if(owner.gender == MALE)
				tag += "-m"
			else
				pixel_y = 1
		return tag

	switch(owner.dna.species.type)
		if(/datum/species/dwarf, /datum/species/dwarf/gnome, /datum/species/kobold)
			pixel_y = -3
		if(/datum/species/anthromorphsmall, /datum/species/goblinp)
			pixel_y = -4
		else
			if(owner.is_bulky_body())
				if(breasts.breast_size == 0)
					pixel_y = 1
				else
					pixel_y = 2
			if(is_species(owner,/datum/species/elf) && owner.gender == MALE)
				pixel_y = 2

	tag += "-[clamp(breasts.breast_size, 1, 12)]"
	return tag


/*
/datum/sprite_accessory/piercing/get_icon_state(obj/item/organ/organ, obj/item/bodypart/bodypart, mob/living/carbon/owner)
	if(owner.getorganslot(ORGAN_SLOT_BREASTS))
		var/obj/item/organ/breasts/breasts = owner.getorganslot(ORGAN_SLOT_BREASTS)
		var/tag = icon_state
		if(is_species(owner,/datum/species/dwarf))
			tag = tag + "_dwarf"
			pixel_y = -2
		if(is_species(owner,/datum/species/elf) && owner.gender == MALE)
			tag = tag + "_f"
			pixel_y = -2
		return tag

/datum/sprite_accessory/underwear/briefs/get_icon_state(obj/item/organ/organ, obj/item/bodypart/bodypart, mob/living/carbon/owner)
	if(is_species(owner,/datum/species/dwarf))
		return "maledwarf_reg"
	if(owner.gender == FEMALE)
		return "maleelf_reg"
	return "male_reg"
*/
/datum/sprite_accessory/piercing/adjust_appearance_list(list/appearance_list, obj/item/organ/organ, obj/item/bodypart/bodypart, mob/living/carbon/owner)
	generic_gender_feature_adjust(appearance_list, organ, bodypart, owner, OFFSET_SUIT, OFFSET_SUIT)

/datum/sprite_accessory/piercing/is_visible(obj/item/organ/organ, obj/item/bodypart/bodypart, mob/living/carbon/owner)
	if(owner.underwear && owner.underwear.covers_breasts)
		return FALSE
	return is_human_part_visible(owner, HIDEBOOB|HIDEJUMPSUIT)

/datum/sprite_accessory/piercing/rings
	icon = 'modular/icons/mob/sprite_accessory/piercings/rings.dmi'
	name = "rings"
	icon_state = "rings"
	piercing_type = /obj/item/piercings/rings

/datum/sprite_accessory/piercing/rings/emerald
	name = "rings (emerald)"
	icon_state = "rings-e"
	piercing_type = /obj/item/piercings/rings/emerald

/datum/sprite_accessory/piercing/rings/gold
	name = "rings (gold)"
	icon_state = "rings-g"
	piercing_type = /obj/item/piercings/rings/gold

/datum/sprite_accessory/piercing/rings/silver
	name = "rings (silver)"
	icon_state = "rings-s"
	piercing_type = /obj/item/piercings/rings/silver

/datum/sprite_accessory/piercing/beads
	icon = 'modular/icons/mob/sprite_accessory/piercings/beads.dmi'
	name = "beads"
	icon_state = "beads"
	piercing_type = /obj/item/piercings/beads

/datum/sprite_accessory/piercing/beads/emerald
	name = "beads (emerald)"
	icon_state = "beads-e"
	piercing_type = /obj/item/piercings/beads/emerald

/datum/sprite_accessory/piercing/beads/gold
	name = "beads (gold)"
	icon_state = "beads-g"
	piercing_type = /obj/item/piercings/beads/gold

/datum/sprite_accessory/piercing/beads/silver
	name = "beads (silver)"
	icon_state = "beads-s"
	piercing_type = /obj/item/piercings/beads/silver
