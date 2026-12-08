// Please only put REALLY, REALLY MISCELLANEOUS stuff in here. Like rolling pins
/obj/item/kitchen/rollingpin
	name = "rolling pin"
	desc = "A wooden implement designed to flatten dough."
	icon = 'modular/Neu_Food/icons/cookware/misc.dmi'
	icon_state = "rolling_pin"
	force = 8
	throwforce = 5
	throw_speed = 1
	throw_range = 7
	w_class = WEIGHT_CLASS_NORMAL
	attack_verb = list("bashed", "battered", "bludgeoned", "thrashed", "whacked")
	custom_price = 20
	grid_width = 32
	grid_height = 64
	experimental_onhip = TRUE
	experimental_inhand = TRUE
	associated_skill = /datum/skill/craft/cooking //Same deal as the frypan!
	slot_flags = ITEM_SLOT_HIP

/obj/item/kitchen/rollingpin/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.4,"sx" = -10,"sy" = 0,"nx" = 11,"ny" = 0,"wx" = -4,"wy" = 0,"ex" = 2,"ey" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/kitchen/rollingpin/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Left-click on a wad of dough, whether balled-up or sliced into halves, to further flatten it out.")

/obj/item/kitchen/rollingpin/suicide_act(mob/living/carbon/user)
	user.visible_message("<span class='suicide'>[user] begins flattening [user.p_their()] head with \the [src]! It looks like [user.p_theyre()] trying to commit suicide!</span>")
	return BRUTELOSS

/obj/item/tablecloth/silk
	name = "silk tablecloth"
	desc = "A fancy silk tablecloth, laid out for diplomatic feasts and other important events."
	icon = 'modular/Neu_Food/icons/cookware/misc.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head_items.dmi'
	icon_state = "tablecloth_silk"
	w_class = WEIGHT_CLASS_NORMAL
	grid_width = 32
	grid_height = 64
	flags_inv = HIDEHAIR|HIDEFACIALHAIR|HIDEFACE|HIDESNOUT|HIDEEARS
	flags_cover = HEADCOVERSEYES
	body_parts_covered = HEAD|HAIR|EARS|NECK|MOUTH|NOSE|EYES
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	body_parts_inherent = HEAD
	var/wet = 0

/obj/item/tablecloth/silk/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Tablecloths not only function like cloth - in regards to being able to clean messes, but can also be worn on the head in a pinch.")

/obj/item/tablecloth/hankerchief
	name = "silk hankerchief"
	desc = "A section of silken cloth, and a vital piece of decor for any self-respecting party."
	icon = 'modular/Neu_Food/icons/cookware/misc.dmi'
	dropshrink = 0.5
	grid_width = 32
	grid_height = 32
	icon_state = "hankerchief"

/obj/item/tablecloth/hankerchief/psy
	icon_state = "hankerchief_psy"

/obj/item/tablecloth/hankerchief/rosa
	icon_state = "hankerchief_rosa"

/obj/item/tablecloth/hankerchief/azurosa
	icon_state = "hankerchief_azurosa"

/obj/item/tablecloth/hankerchief/fancy
	icon_state = "hankerchief_fancy"
