/mob/living/carbon/human/set_patron(datum/patron/new_patron)
	. = ..()
	if(. && devotion)
		devotion.patron = new_patron
	if(.)
		GLOB.church_devotion?.update_acolyte_divine_spell(src)
		update_mob_action_buttons(UPDATE_BUTTON_NAME)
