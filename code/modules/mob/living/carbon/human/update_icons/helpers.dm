//! Misc helpers that don't belong anywhere else.

/**
 * This regenerates all layers.
 *
 * It is no longer considered legacy code, as there are legitimate reasons to do so.
 *
 * HOWEVER: Remember that this is ***the*** most expensive proc to call in rendering code:
 *
 * So use it ***EXTREMELY SPARINGLY*** when there are ***NO OTHER OPTIONS.***
 */
/mob/living/carbon/human/regenerate_icons()
	if(!..())
		icon_render_key = null //invalidate bodyparts cache
		if(dna.species)
			if(dna.species.regenerate_icons(src))
				return
		update_body()
		update_inv_wear_id()
		update_inv_gloves()
		update_inv_shoes()
		update_inv_wear_mask()
		update_inv_head()
		update_inv_belt()
		update_inv_back()
		update_inv_pants()
		update_inv_armor()
		update_inv_neck()
		update_inv_cloak()
		update_inv_pants()
		update_inv_shirt()
		update_inv_mouth()
		update_transform()
		//damage overlays
		update_damage_overlays()
		// updates gargoyle type if it needs to be changed
		update_zone_select_gender()

/mob/living/carbon/human/proc/update_observer_view(obj/item/I, inventory)
	if(observers && observers.len)
		for(var/M in observers)
			var/mob/dead/observe = M
			if(observe.client && observe.client.eye == src)
				if(observe.hud_used)
					if(inventory && !observe.hud_used.inventory_shown)
						continue
					observe.client.screen += I
			else
				observers -= observe
				if(!observers.len)
					observers = null
					break
