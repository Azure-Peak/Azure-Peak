/mob/living/carbon/human/set_patron(datum/patron/new_patron)
	. = ..()
	if(. && devotion)
		devotion.patron = new_patron
	if(.)
		check_ministry_faith()
		if(!GLOB.church_devotion?.has_fragmented_upgrade(patron, "miracles_2"))
			REMOVE_TRAIT(src, TRAIT_CURSE_RESIST, CHURCH_MIRACLES_TRAIT)
		update_mob_action_buttons(UPDATE_BUTTON_NAME)
