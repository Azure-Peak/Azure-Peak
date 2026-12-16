/obj/structure/roguemachine
	destroy_sound = 'sound/foley/breaksound.ogg'
	break_sound = 'sound/foley/machinebreak.ogg'
	anchored = TRUE
	max_integrity = 0

/obj/structure/roguemachine/proc/shake_on_hit()
	var/oldx = pixel_x
	animate(src, pixel_x = oldx + 2, time = 0.5)
	animate(pixel_x = oldx - 2, time = 0.5)
	animate(pixel_x = oldx, time = 0.5)
