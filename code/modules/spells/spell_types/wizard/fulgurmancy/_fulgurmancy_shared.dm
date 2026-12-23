// Shared visual types for Fulgurmancy spells (Thunderstrike, Heaven's Strike telegraphs)

/obj/effect/temp_visual/telegraph/thunderstrike
	light_color = GLOW_COLOR_LIGHTNING
	duration = 4

/obj/effect/temp_visual/telegraph/thunderstrike/fadein
	fade_in = TRUE

/obj/effect/temp_visual/thunderstrike_actual
	icon = 'icons/effects/32x96.dmi'
	icon_state = "lightning"
	light_outer_range = 2
	duration = 1 SECONDS
	layer = MASSIVE_OBJ_LAYER

