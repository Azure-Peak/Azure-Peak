//! HUD Integration
//! Human HUD updates for items in our inventory.

//update whether our head item appears on our hud.
/mob/living/carbon/human/update_hud_head(obj/item/I)
	I.screen_loc = rogueui_head
	if(client && hud_used && hud_used.hud_shown)
		if(hud_used.inventory_shown)
			client.screen += I
	update_observer_view(I,1)

//update whether our mask item appears on our hud.
/mob/living/carbon/human/update_hud_wear_mask(obj/item/I)
	I.screen_loc = rogueui_mask
	if(client && hud_used && hud_used.hud_shown)
		if(hud_used.inventory_shown)
			client.screen += I
	update_observer_view(I,1)

/mob/living/carbon/human/update_hud_mouth(obj/item/I)
	I.screen_loc = rogueui_mouth
	if(client && hud_used && hud_used.hud_shown)
		if(hud_used.inventory_shown)
			client.screen += I
	update_observer_view(I,1)

//update whether our neck item appears on our hud.
/mob/living/carbon/human/update_hud_neck(obj/item/I)
	I.screen_loc = rogueui_neck
	if(client && hud_used && hud_used.hud_shown)
		if(hud_used.inventory_shown)
			client.screen += I
	update_observer_view(I,1)

//update whether our back item appears on our hud.
/mob/living/carbon/human/update_hud_back(obj/item/I)
	I.screen_loc = ui_back
	if(client && hud_used && hud_used.hud_shown)
		client.screen += I
	update_observer_view(I)

//update whether our back item appears on our hud.
/mob/living/carbon/human/update_hud_backr(obj/item/I)
	if(I.bigboy)
		I.screen_loc = "WEST-4:-16,SOUTH+5:-16"
	else
		I.screen_loc = rogueui_backr
	if(client && hud_used && hud_used.hud_shown)
		client.screen += I
	update_observer_view(I)

//update whether our back item appears on our hud.
/mob/living/carbon/human/update_hud_backl(obj/item/I)
	if(I.bigboy)
		I.screen_loc = "WEST-2:-16,SOUTH+5:-16"
	else
		I.screen_loc = rogueui_backl
	if(client && hud_used && hud_used.hud_shown)
		client.screen += I
	update_observer_view(I)

