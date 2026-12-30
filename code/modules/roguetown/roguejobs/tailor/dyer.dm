GLOBAL_LIST_INIT(pridelist, list("Rainbow" = "#fcfcfc"))
GLOBAL_LIST_EMPTY(used_colors)

/obj/effect/overlay/floaty
	base_pixel_y = 16

/obj/effect/overlay/floaty/New()
	float(TRUE)

// DYE BIN

/obj/machinery/gear_painter
	name = "Dye Station"
	desc = "A station to give your apparel a fresh new color! Recommended to use with white items for best results."
	icon = 'icons/roguetown/misc/structure.dmi'
	icon_state = "dyestation"
	density = TRUE
	anchored = TRUE

	var/obj/effect/overlay/floaty/vis_holder

	var/atom/movable/inserted
	var/activecolor = "#FFFFFF"
	var/activecolor_detail = "#FFFFFF"
	var/activecolor_altdetail = "#FFFFFF"
	var/list/preview_containers = list()
	var/mob/preview_viewer
	var/list/allowed_types = list(
		/obj/item/clothing,
		/obj/item/rogueweapon,
		/obj/item/storage,
		/obj/item/bedroll,
		/obj/item/flowercrown,
		/obj/item/legwears,
		/obj/item/undies,
		/obj/item/natural/cloth,
		/obj/item/caparison,
		/obj/item/reagent_containers/glass/bottle/clayvase,
		/obj/item/reagent_containers/glass/bottle/clayfancyvase,
		/obj/item/reagent_containers/glass/cup/claycup,
		/obj/item/reagent_containers/glass/bottle/claybottle,
		/obj/item/roguestatue/clay,
		/obj/item/roguestatue/glass,
		/obj/item/natural/clay/porcelain,
		/obj/item/clothing/neck/roguetown/carved/porcelainamulet,
		/obj/item/clothing/ring/porcelain,
		/obj/item/clothing/head/roguetown/circlet/carvedgem/porcelain,
		/obj/item/reagent_containers/glass/cup/carved/porcelainfancy,
		/obj/item/reagent_containers/glass/cup/carved/porcelain,
		/obj/item/reagent_containers/glass/bowl/carved/porcelain,
		/obj/item/kitchen/spoon/carved/porcelain,
		/obj/item/kitchen/fork/carved/porcelain,
		/obj/item/cooking/platter/carved/porcelain,
		/obj/item/reagent_containers/glass/bucket/pot/porcelain,
		/obj/item/reagent_containers/glass/bottle/claytallbaked,
		/obj/item/reagent_containers/glass/bottle/clayfootbaked,
		/obj/item/reagent_containers/glass/bottle/claybamanabaked,
		/obj/item/reagent_containers/glass/bottle/clayamphorabaked,
		/obj/item/reagent_containers/glass/bottle/clayskinnybaked,
		/obj/item/reagent_containers/glass/carafe/porcelain
	)

/obj/machinery/gear_painter/Initialize(mapload)
	..()
	vis_holder = new(src)
	vis_contents += vis_holder
	GLOB.used_colors |= COLOR_MAP
	GLOB.used_colors |= GLOB.pridelist

/obj/machinery/gear_painter/Destroy()
	QDEL_NULL(vis_holder)
	vis_contents.Cut()
	clear_previews()
	if(inserted)
		inserted.forceMove(drop_location())
	return ..()

/obj/machinery/gear_painter/attackby(obj/item/I, mob/living/user)
	if(istype(I, /obj/item/rogueweapon) && user.cmode)
		return ..()
	if(inserted)
		to_chat(user, span_warning("Something is already inside!"))
		return ..()
	if(!is_type_in_list(I, allowed_types))
		to_chat(user, span_warning("[I] cannot be dyed!"))
		return ..()
	if(istype(I, /obj/item/rogueweapon) && !I.detail_tag)
		to_chat(user, span_warning("[I] cannot be dyed!"))
		return ..()
	if(!user.transferItemToLoc(I, src))
		to_chat(user, span_warning("[I] is stuck to your hand!"))
		return ..()

	user.visible_message(span_notice("[user] inserts [I] into [src]'s receptable."))

	inserted = I
	update_preview()
	ui_interact(user)

/obj/machinery/gear_painter/AllowDrop()
	return FALSE

/obj/machinery/gear_painter/attack_hand(mob/living/user)
	ui_interact(user)

/obj/machinery/gear_painter/proc/pick_dye(mob/user, current_color, prompt_title)
	if(alert(user, "Input Choice", prompt_title, "Color Wheel", "Color Preset") == "Color Wheel")
		var/c = sanitize_hexcolor(color_pick_sanitized(user, "Choose your dye:", "Dyes", current_color), 6, TRUE)
		return (c == "#000000") ? "#FFFFFF" : c

	var/list/colors_to_pick = list()
	if(GLOB.lordprimary)
		colors_to_pick["Primary Keep Color"] = GLOB.lordprimary
	if(GLOB.lordsecondary)
		colors_to_pick["Secondary Keep Color"] = GLOB.lordsecondary
	colors_to_pick += GLOB.used_colors.Copy()
	var/picked = tgui_input_list(user, "Choose your dye:", "Dyes", null|colors_to_pick)
	if(!picked)
		return null
	return colors_to_pick[picked]

/obj/machinery/gear_painter/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "DyeStation", name)
		ui.open()

/obj/machinery/gear_painter/ui_data(mob/user)
	var/list/data = ..()

	data["activecolor"] = activecolor
	data["activecolor_detail"] = activecolor_detail
	data["activecolor_altdetail"] = activecolor_altdetail

	if(inserted)
		var/obj/item/inserted_item = inserted
		data["inserted"] = "[inserted]"
		data["show_activecolor"] = !istype(inserted, /obj/item/rogueweapon)
		data["show_activecolor_detail"] = inserted_item.detail_color
		data["show_activecolor_altdetail"] = inserted_item.altdetail_color
	else
		data["inserted"] = null
		data["show_activecolor"] = FALSE
		data["show_activecolor_detail"] = FALSE
		data["show_activecolor_altdetail"] = FALSE

	return data

/obj/machinery/gear_painter/ui_static_data(mob/user)
	var/list/data = ..()
	data["preview"] = "\ref[vis_holder]"
	return data

// Previews
/obj/machinery/gear_painter/proc/preview_base()
	var/mutable_appearance/stack = mutable_appearance()
	stack.dir = SOUTH
	return stack

/obj/machinery/gear_painter/proc/build_preview(obj/item/preview_item)
	var/mutable_appearance/MA = preview_base()

	if(istype(preview_item, /obj/item/clothing))
		build_preview_clothing(preview_item, MA)
	else
		build_preview_basic(preview_item, MA)

	return MA

/obj/machinery/gear_painter/proc/update_preview()
	if(inserted)
		vis_holder.appearance = build_preview(inserted)
	else
		clear_previews()

/obj/machinery/gear_painter/proc/clear_previews()
	vis_holder.overlays.Cut()

// Preview Helpers
/obj/machinery/gear_painter/proc/preview_layer(file, state, layer_color)
	var/mutable_appearance/layer = mutable_appearance(file, state)
	layer.dir = SOUTH
	layer.appearance_flags = RESET_COLOR
	if(layer_color)
		layer.color = layer_color
	return layer

/obj/machinery/gear_painter/proc/build_preview_basic(obj/item/preview_item, mutable_appearance/MA)
	var/has_detail = preview_item.detail_tag && preview_item.detail_color
	var/has_altdetail = preview_item.altdetail_tag && preview_item.altdetail_color
	MA.overlays += preview_layer(preview_item.icon, preview_item.icon_state, istype(preview_item, /obj/item/rogueweapon) ? null : activecolor)
	if(has_detail)
		MA.overlays += preview_layer(preview_item.icon, "[preview_item.icon_state][preview_item.detail_tag]", activecolor_detail)
	if(has_altdetail)
		MA.overlays += preview_layer(preview_item.icon, "[preview_item.icon_state][preview_item.altdetail_tag]", activecolor_altdetail)

/obj/machinery/gear_painter/proc/build_preview_clothing(obj/item/clothing/preview_item, mutable_appearance/MA)
	var/obj/item/clothing/clothing_item = preview_item
	var/mob_icon_to_use = clothing_item.mob_overlay_icon
	if(!mob_icon_to_use)
		build_preview_basic(preview_item, MA)
		return

	var/has_detail = preview_item.detail_tag && preview_item.detail_color
	var/has_altdetail = preview_item.altdetail_tag && preview_item.altdetail_color
	var/worn_state = clothing_item.icon_state

	MA.overlays += preview_layer(mob_icon_to_use, worn_state, activecolor)
	if(has_detail)
		MA.overlays += preview_layer(mob_icon_to_use, "[worn_state][preview_item.detail_tag]", activecolor_detail)
	if(has_altdetail)
		MA.overlays += preview_layer(mob_icon_to_use, "[worn_state][preview_item.altdetail_tag]", activecolor_altdetail)

	var/sleeved = clothing_item.sleeved
	if(sleeved && icon_exists(sleeved, worn_state))
		if(icon_exists(sleeved, "r_[worn_state]"))
			MA.overlays += preview_layer(sleeved, "r_[worn_state]", activecolor)
		if(icon_exists(sleeved, "l_[worn_state]"))
			MA.overlays += preview_layer(sleeved, "l_[worn_state]", activecolor)
		if(has_detail && clothing_item.sleeved_detail)
			if(icon_exists(sleeved, "r_[worn_state][preview_item.detail_tag]"))
				MA.overlays += preview_layer(sleeved, "r_[worn_state][preview_item.detail_tag]", activecolor_detail)
			if(icon_exists(sleeved, "l_[worn_state][preview_item.detail_tag]"))
				MA.overlays += preview_layer(sleeved, "l_[worn_state][preview_item.detail_tag]", activecolor_detail)


/obj/machinery/gear_painter/ui_act(action, params)
	. = ..()
	if(.)
		return

	switch(action)
		if("select")
			if(istype(inserted, /obj/item/rogueweapon))
				return
			var/c = pick_dye(usr, activecolor, "Primary Dye")
			if(!c)
				return
			activecolor = c
			update_preview()
			return TRUE

		if("select_detail")
			var/c = pick_dye(usr, activecolor_detail, "Secondary Dye")
			if(!c)
				return
			activecolor_detail = c
			update_preview()
			return TRUE

		if("select_altdetail")
			var/c = pick_dye(usr, activecolor_altdetail, "Tertiary Dye")
			if(!c)
				return
			activecolor_altdetail = c
			update_preview()
			return TRUE

		if("paint_primary")
			if(!inserted || istype(inserted, /obj/item/rogueweapon))
				return
			var/obj/item/inserted_item = inserted
			inserted.add_atom_colour(activecolor, FIXED_COLOUR_PRIORITY)
			inserted_item.update_icon()
			if(inserted_item.glaze_bonus_pct > 0 && !inserted_item.glazed)
				inserted_item.glazed = TRUE
			playsound(src, "bubbles", 50, 1)
			return TRUE

		if("paint_detail")
			if(!inserted)
				return
			var/obj/item/inserted_item = inserted
			if(inserted_item.detail_color)
				inserted_item.detail_color = activecolor_detail
			inserted_item.update_icon()
			playsound(src, "bubbles", 50, 1)
			return TRUE

		if("paint_altdetail")
			if(!inserted)
				return
			var/obj/item/inserted_item = inserted
			if(inserted_item.altdetail_color)
				inserted_item.altdetail_color = activecolor_altdetail
			inserted_item.update_icon()
			playsound(src, "bubbles", 50, 1)
			return TRUE

		if("paint_all")
			if(!inserted)
				return
			var/obj/item/inserted_item = inserted
			if(!istype(inserted, /obj/item/rogueweapon))
				inserted.add_atom_colour(activecolor, FIXED_COLOUR_PRIORITY)
				inserted_item.update_icon()
				if(inserted_item.glaze_bonus_pct > 0 && !inserted_item.glazed)
					inserted_item.glazed = TRUE
			if(inserted_item.detail_color)
				inserted_item.detail_color = activecolor_detail
			if(inserted_item.altdetail_color)
				inserted_item.altdetail_color = activecolor_altdetail
			inserted_item.update_icon()
			playsound(src, "bubbles", 50, 1)
			return TRUE

		if("clear_primary")
			if(!inserted || istype(inserted, /obj/item/rogueweapon))
				return
			var/obj/item/inserted_item = inserted
			inserted_item.remove_atom_colour(FIXED_COLOUR_PRIORITY)
			inserted_item.update_icon()
			playsound(src, "bubbles", 50, 1)
			return TRUE

		if("clear_detail")
			if(!inserted)
				return
			var/obj/item/inserted_item = inserted
			if(inserted_item.detail_color)
				inserted_item.detail_color = "#FFFFFF"
			inserted_item.update_icon()
			playsound(src, "bubbles", 50, 1)
			return TRUE

		if("clear_altdetail")
			if(!inserted)
				return
			var/obj/item/inserted_item = inserted
			if(inserted_item.altdetail_color)
				inserted_item.altdetail_color = "#FFFFFF"
			inserted_item.update_icon()
			playsound(src, "bubbles", 50, 1)
			return TRUE

		if("clear_all")
			if(!inserted)
				return
			var/obj/item/inserted_item = inserted
			if(!istype(inserted_item, /obj/item/rogueweapon))
				inserted_item.remove_atom_colour(FIXED_COLOUR_PRIORITY)
			if(inserted_item.detail_color)
				inserted_item.detail_color = "#FFFFFF"
			if(inserted_item.altdetail_color)
				inserted_item.altdetail_color = "#FFFFFF"
			inserted_item.update_icon()
			playsound(src, "bubbles", 50, 1)
			return TRUE

		if("eject")
			if(!inserted)
				return
			inserted.forceMove(drop_location())
			inserted = null
			update_preview()
			return TRUE


// PAINTBRUSH

/obj/item/dye_brush
	icon = 'icons/roguetown/items/misc.dmi'
	name = "dye brush"
	desc = "A sizable brush made of the finest mane-hairs. Thick dye adheres to it well."
	icon_state = "dbrush"
	w_class = WEIGHT_CLASS_SMALL
	dropshrink = 0.7
	grid_width = 32
	grid_height = 32

	var/dye = null

/obj/item/dye_brush/update_icon()
	if(dye)
		var/mutable_appearance/M = mutable_appearance('icons/roguetown/items/misc.dmi', "dbrush_colour")
		M.color = dye
		M.alpha = 150
		add_overlay(M)
	else
		cut_overlays()

/obj/item/dye_brush/examine(mob/user)
	. = ..()

	if(dye)
		. += span_notice("It is currently lathering <font color=[dye]>paint</font>.")
	else
		. += span_notice("Use in active hand to pick a paint.")

/obj/item/dye_brush/attack_self(mob/user)
	..()

	if(dye)
		to_chat(user, span_warning("[src] is already carrying <font color=[dye]>dye</font>. I need to wash it."))
		return

	var/choice_mode = alert(user, "Input Choice", "Brush Dye", "Color Wheel", "Color Preset")
	if(choice_mode == "Color Preset")
		var/list/presets = COLOR_MAP
		presets += GLOB.pridelist

		var/picked = tgui_input_list(user, "Choose your dye:", "Dyes", null|presets)
		if(!picked)
			return

		dye = presets[picked]
	else
		var/hexdye = sanitize_hexcolor(color_pick_sanitized(user, "Choose your dye:", "Dyes", dye), 6, TRUE)
		if(hexdye == "#000000")
			return
		dye = hexdye

	update_icon()

/obj/item/dye_brush/pre_attack(atom/A, mob/living/user, params)
	if(..())
		return TRUE
	var/obj/item/target = A
	if(!istype(target) || target.glazed || !target.icon)
		return FALSE

	var/static/list/glaze_finishes = list(
		"Clear glaze" = "glazed",
		"Kintsugi glaze" = "shattergold",
		"Lakkarian glaze" = "naled"
	)

	var/list/choices = list()
	for(var/finish in glaze_finishes)
		if(icon_exists(target.icon, "[target.icon_state]_[glaze_finishes[finish]]"))
			choices += finish
	if(!length(choices))
		return FALSE

	if(target.reagents && target.reagents.total_volume)
		to_chat(user, span_notice("I can't glaze [target] while it has liquid in it."))
		return TRUE

	var/choice = choices[1]
	if(length(choices) > 1)
		choice = tgui_input_list(user, "Which finish shall I glaze [target] with?", "Glazing", choices)
	if(!choice)
		return TRUE

	if(QDELETED(target) || target.glazed || !in_range(target, user))
		return TRUE

	if(!do_after(user, 3 SECONDS, target = target))
		return TRUE
	if(target.glazed)
		return TRUE

	target.glazed = TRUE
	target.glaze_suffix = glaze_finishes[choice]
	target.glaze_bonus_flat = rand(5, 15)
	target.icon_state = "[target.icon_state]_[target.glaze_suffix]"
	target.update_icon()
	playsound(loc, "sound/foley/scrubbing[pick(1,2)].ogg", 60, TRUE)
	user.visible_message(span_notice("[user] glazes [target]."), \
		span_notice("I glaze [target] with [LOWER_TEXT(choice)]."))
	return TRUE

/obj/item/dye_brush/attack_turf(turf/T, mob/living/user)
	if(!iswallturf(T))
		return
	if(!dye)
		to_chat(user, span_warning("[src] has no dye!"))
		return
	if(T.color)
		to_chat(user, span_warning("[T] is already painted by a <font color=[T.color]>dye</font>!"))
		return

	if(!do_after(user, 6 SECONDS, TRUE, T))
		return
	user.visible_message(span_notice("[user] finishes <font color=[dye]>painting</font> [T]."), \
		span_notice("I finish <font color=[dye]>painting</font> [T].")
	)
	playsound(loc,"sound/foley/scrubbing[pick(1,2)].ogg", 60, TRUE)
	T.color = dye

	..()

/obj/item/dye_brush/attack_obj(obj/O, mob/living/user)
	if(!isstructure(O))
		return
	if(!dye)
		to_chat(user, span_warning("[src] has no dye!"))
		return
	if(O.color)
		to_chat(user, span_warning("[O] is already painted by a <font color=[O.color]>dye</font>!"))
		return

	if(!do_after(user, 3 SECONDS, TRUE, O))
		return
	user.visible_message(span_notice("[user] finishes <font color=[dye]>painting</font> [O]."), \
		span_notice("I finish <font color=[dye]>painting</font> [O].")
	)
	playsound(loc,"sound/foley/scrubbing[pick(1,2)].ogg", 60, TRUE)
	O.color = dye

	..()

/obj/item/dye_brush/wash_act(clean)
	if(!dye)
		return
	dye = null
	update_icon()
