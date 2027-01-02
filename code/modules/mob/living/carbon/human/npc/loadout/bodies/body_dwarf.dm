/datum/npc_body/mountain_dwarf
	species = /datum/species/dwarf/mountain
	male_name_file = "strings/rt/names/dwarf/dwarmm.txt"
	female_name_file = "strings/rt/names/dwarf/dwarmf.txt"
	voice = /datum/npc_voice/bandit

/datum/npc_body/mountain_dwarf/baroness
	body_gender = FEMALE
	voice = /datum/npc_voice/baroness
	randomise_character = FALSE
	random_hair = FALSE
	random_eyes = FALSE
	var/skin_color = "f2ebe8"
	var/eye_color = "#e60000"
	var/hair_color = "#DDDDDD"
	var/hairstyle = /datum/sprite_accessory/hair/head/longest

/datum/npc_body/mountain_dwarf/baroness/apply_appearance(mob/living/carbon/human/H)
	if(!H)
		return
	H.age = AGE_OLD
	H.skin_tone = skin_color
	var/obj/item/organ/eyes/organ_eyes = H.getorgan(/obj/item/organ/eyes)
	if(organ_eyes)
		organ_eyes.eye_color = eye_color
		organ_eyes.accessory_colors = "[eye_color][eye_color]"
	var/obj/item/bodypart/head/head = H.get_bodypart(BODY_ZONE_HEAD)
	if(head)
		var/datum/bodypart_feature/hair/head/new_hair = new()
		new_hair.set_accessory_type(hairstyle, null, H)
		head.add_bodypart_feature(new_hair)
		new_hair.accessory_colors = hair_color
		new_hair.hair_color = hair_color
	H.hair_color = hair_color
	H.dna.update_ui_block(DNA_HAIR_COLOR_BLOCK)
	return ..()

/datum/npc_body/mountain_dwarf/baroness/apply_name(mob/living/carbon/human/H, datum/name_culture/culture, datum/name_culture/heritage)
	if(!H)
		return
	H.real_name = "The Baroness"
	H.name = H.real_name
