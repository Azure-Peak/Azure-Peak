//Function used to fade a circular mask out of objects on GAME_PLANE_UPPER_TRANSPARENT layer.
//Mask is defined in screen_objects.dm, /atom/movable/screen/canopy_hole

/client
	var/atom/movable/screen/canopy_hole/canopy_hole

/client/proc/update_canopy_hole()
	var/atom/movable/screen/plane_master/canopy/PM = mob?.hud_used?.plane_masters["[GAME_PLANE_UPPER_TRANSPARENT]"]
	if(!PM)
		return
	if(mob.cmode)
		if(!canopy_hole)
			canopy_hole = new /atom/movable/screen/canopy_hole
		screen |= canopy_hole
		PM.filters = filter(type = "alpha", render_source = GAME_PLANE_UPPER_TRANSPARENT_RENDER_TARGET, x = 86, flags = MASK_INVERSE)
	else
		PM.filters = null
		if(canopy_hole)
			screen -= canopy_hole
