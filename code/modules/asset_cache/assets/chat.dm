/datum/asset/spritesheet_batched/chat
	name = "chat"

/datum/asset/spritesheet_batched/chat/create_spritesheets()
	insert_all_icons("ui", 'icons/mob/roguehud.dmi')

	var/datum/universal_icon/gargoyle = uni_icon('icons/mob/roguehud64.dmi', "f-zone_sel")
	gargoyle.scale(192, 192)
	insert_icon("gargoyle", gargoyle)
