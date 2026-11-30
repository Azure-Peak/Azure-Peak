/client
	var/atom/movable/screen/canopy_hole/canopy_hole

/client/proc/update_canopy_hole()
	var/atom/movable/screen/plane_master/canopy/PM = mob?.hud_used?.plane_masters["[GAME_PLANE_UPPER_TRANSPARENT]"] // your hud's lookup
	if(!PM)
		return
	if(mob.cmode)
		if(!canopy_hole)
			canopy_hole = new /atom/movable/screen/canopy_hole
		screen |= canopy_hole
		PM.filters = filter(type = "alpha", render_source = "canopy_hole", flags = MASK_INVERSE)
	else
		PM.filters = null
		if(canopy_hole)
			screen -= canopy_hole
