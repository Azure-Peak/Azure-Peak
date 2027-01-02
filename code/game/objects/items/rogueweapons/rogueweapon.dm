

/obj/item/rogueweapon
	name = ""
	desc = ""
	has_item_quality = TRUE
	icon_state = "sabre"
	item_state = "sabre"
	lefthand_file = 'icons/mob/inhands/weapons/swords_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/swords_righthand.dmi'
	dam_icon = 'icons/effects/item_damage64.dmi'
	force = 15
	throwforce = 10
	w_class = WEIGHT_CLASS_NORMAL
	block_chance = 0
	armor_penetration = PEN_NONE
	sharpness = IS_SHARP
	possible_item_intents = list(SWORD_CUT, SWORD_THRUST)
	can_parry = TRUE
	wlength = WLENGTH_NORMAL
	parrysound = list('sound/combat/parry/parrygen.ogg')
	break_sound = 'sound/foley/breaksound.ogg'
	anvilrepair = /datum/skill/craft/weaponsmithing
	obj_flags = CAN_BE_HIT | UNIQUE_RENAME | CLAMP_BREAK
	blade_dulling = null
	max_integrity = 250
	integrity_failure = GENERIC_INTEG_FAILURE
	wdefense = 3
	wdefense_wbonus = 3 //Default is 3.
	experimental_onhip = TRUE
	experimental_onback = TRUE
	resistance_flags = FIRE_PROOF
	embedding = list(
		"embed_chance" = 20,
		"embedded_pain_multiplier" = 1,
		"embedded_fall_chance" = 0,
	)

	/// Icon for sheathing. Only null for weapons that are unsheathable.
	var/sheathe_icon = null

	var/datum/special_intent/special
	var/list/special_picks

	var/malumblessed_w = FALSE
	var/datum/weakref/npc_owner_ref

	// whether this is actually a tool, like hoes and hammers, not a weapon proper. used to allow TRAIT_WEAPONLESS users to conduct repairs and such
	var/is_tool = FALSE
	/// sigh
	var/hoe_damage = null //the durability damage received for every work cycle
	var/work_time = 3 SECONDS // the time it takes to make new soil or till soil
/obj/item/rogueweapon/Initialize(mapload)
	. = ..()
	if(!destroy_message)
		destroy_message = span_warning("\The [src] shatters!")

	if(!length(materia)) // some weapons will want custom aspects
		if(is_tool)
			materia = list(/datum/materia_aspect/tool)
		else
			materia = list(/datum/materia_aspect/weapon)
	initialize_church_relic()

/obj/item/rogueweapon/Destroy()
	cleanup_church_relic()
	if(!ispath(special))
		QDEL_NULL(special)
	return ..()

/obj/item/proc/initialize_church_relic()
	church_relic_patron = GLOB.church_relic_patrons[type]
	if(church_relic_patron)
		GLOB.church_relic_weapons += src
		GLOB.church_devotion?.update_relic(src)

/obj/item/proc/cleanup_church_relic()
	if(church_relic_patron)
		GLOB.church_relic_weapons -= src
		QDEL_NULL(church_relic_light)

/obj/item/proc/move_church_relic_light()
	SIGNAL_HANDLER
	if(loc)
		church_relic_light.forceMove(loc)
	else
		church_relic_light.moveToNullspace()
	church_relic_light.set_light_on(isturf(loc) || ismob(loc))

/obj/item/proc/on_church_relic_equipped(datum/source, mob/living/user, slot)
	SIGNAL_HANDLER
	if((slot != ITEM_SLOT_HANDS && !(slot == SLOT_GLOVES && istype(src, /obj/item/clothing/gloves/roguetown/knuckles))) || !isliving(user) || user.patron?.type == church_relic_patron)
		return
	burn_church_relic_holder(user)
	// Equipment signals fire before the hand insertion has finished.
	addtimer(CALLBACK(src, PROC_REF(drop_church_relic), user), 0)

/obj/item/proc/reject_church_relic_holder(mob/living/user)
	if((!user.is_holding(src) && user.get_item_by_slot(SLOT_GLOVES) != src) || user.patron?.type == church_relic_patron)
		return
	burn_church_relic_holder(user)
	drop_church_relic(user)

/obj/item/proc/burn_church_relic_holder(mob/living/user)
	to_chat(user, span_danger("Divine flames reject my unworthy grasp on [src]!"))
	user.adjust_fire_stacks(5)
	user.ignite_mob()

/obj/item/proc/drop_church_relic(mob/living/user)
	if(!QDELETED(user) && (user.is_holding(src) || user.get_item_by_slot(SLOT_GLOVES) == src) && user.patron?.type != church_relic_patron)
		user.dropItemToGround(src, force = TRUE)

/obj/item/rogueweapon/proc/get_special()
	RETURN_TYPE(/datum/special_intent)
	if(ispath(special))
		special = new special()
	return special

/obj/item/rogueweapon/examine(mob/user)
	. = ..()
	if(special_picks)
		. += span_notice("The Special Manoeuvre of this weapon can be changed. Right-click it with a free hand to select one. This can only be done once.")

/obj/item/rogueweapon/attack_right(mob/user)
	. = ..()
	if(!special_picks)
		return
	var/list/options = list()
	for(var/datum/special_intent/S as anything in special_picks)
		options[S::name] = S
	var/choice = tgui_input_list(user, "Choose the Manoeuvre", "MANOEUVRE", options)
	if(!choice || !special_picks)
		return
	if(!ispath(special))
		qdel(special)
	special = options[choice]
	special_picks = null

/obj/item/rogueweapon/dropped(mob/user, silent)
	. = ..()
	if(istype(src, /obj/item/rogueweapon/shield))
		return
	if(is_implement)
		return
	if(isliving(user))
		var/mob/living/L = user
		L.apply_status_effect(/datum/status_effect/recent_weapon)

/obj/item/rogueweapon/ComponentInitialize()
	if(is_silver) // By default, silver weapons are supposed to be blesseable.
		AddComponent(\
			/datum/component/silverbless,\
			pre_blessed = BLESSING_NONE,\
			silver_type = SILVER_TENNITE\
		)

/obj/item/rogueweapon/proc/on_blessed(blessing_type)
	return

/obj/item/rogueweapon/get_examine_string(mob/user, thats = FALSE)
	return "[thats? "That's ":""]<b>[get_examine_name(user)]</b> <font size = 1>[get_blade_dulling_text(src)]</font>"

/obj/item/rogueweapon/obj_break(damage_flag)
	..()
	if(force)
		force /= 5
	if(force_wielded)
		force_wielded /= 5
	update_force_dynamic()
	if(armor_penetration)
		armor_penetration /= 5
	if(wdefense)
		wdefense /= 2
	if(wdefense_wbonus)
		wdefense_wbonus = -3
	update_wdefense_dynamic()
	if(sharpness & IS_SHARP)
		sharpness = IS_BLUNT
	if(can_parry)
		can_parry = FALSE

/obj/item/rogueweapon/obj_fix()
	force = initial(force)
	force_wielded = initial(force_wielded)
	update_force_dynamic()
	armor_penetration = initial(armor_penetration)
	wdefense = initial(wdefense)
	wdefense_wbonus = initial(wdefense_wbonus)
	update_wdefense_dynamic()
	sharpness = initial(sharpness)
	can_parry = initial(can_parry)
	..()

/obj/item/rogueweapon/rmb_self(mob/user, keybind = FALSE)
	if(has_altgrip_modes() && (keybind || user.cmode))
		altgrip(user)
		return
	return ..()

/obj/item/rogueweapon/twirl_skill_needed()
	return twirly - ((associated_skill == /datum/skill/combat/arcyne) ? 1 : 0)

/obj/item/shaft
	name = "debug shaft"
	desc = "you should not see this"
	icon = 'icons/roguetown/misc/shafts.dmi'
	icon_state = "woodshaft"
	grid_height = 32
	grid_width = 32

/obj/item/shaft/wood
	name = "wood shaft"
	desc = "standard, reliable, easy to produce. Weak to slashes, but strong against blunt forces."

/obj/item/shaft/reinforced
	name = "reinforced wood shaft"
	desc = "A wooden beam with studs and plates. Will hold up considerably well against slashes, but will suffer against stabs."
	icon_state = "reinforcedshaft"

/obj/item/shaft/metal
	name = "metal shaft"
	desc = "A hefty, forged shaft. Exceptionally difficult to cut, but easier to bend with blunt force."
	icon_state = "metalshaft"

/obj/item/rogueweapon/attackby(obj/item/W, mob/living/user, params)
	if(istype(W, /obj/item/shaft) && (blade_dulling != DULLING_SHAFT_GRAND && blade_dulling != DULLING_SHAFT_CONJURED) && (blade_dulling > DULLING_FLOOR))	//hacky
		user.visible_message(span_info("[user] begins to replace the shaft on [src]..."))
		if(do_after(user, 50))
			user.visible_message(span_info("[user] replaces the shaft with [W]."))
			replace_shaft(W)
			playsound(user, 'sound/foley/Building-01.ogg', 100)
	. = ..()


/obj/item/rogueweapon/proc/replace_shaft(obj/item/shaft/S)
	var/new_shaft
	var/obj/item/shaft/replaced_shaft
	switch(S.type)
		if(/obj/item/shaft/wood)
			new_shaft = DULLING_SHAFT_WOOD
		if(/obj/item/shaft/reinforced)
			new_shaft = DULLING_SHAFT_REINFORCED
		if(/obj/item/shaft/metal)
			new_shaft = DULLING_SHAFT_METAL
	switch(blade_dulling)
		if(DULLING_SHAFT_WOOD)
			replaced_shaft = /obj/item/shaft/wood
		if(DULLING_SHAFT_REINFORCED)
			replaced_shaft = /obj/item/shaft/reinforced
		if(DULLING_SHAFT_METAL)
			replaced_shaft = /obj/item/shaft/metal
	blade_dulling = new_shaft
	qdel(S)
	new replaced_shaft(src.drop_location())

/obj/item/rogueweapon/get_mechanics_examine(mob/user)
	. = ..()
	if(twirly)
		. += span_info("Right-click to twirl it one-handed[has_altgrip_modes()?", out of combat mode":""]. Safe at [skill_to_string(twirl_skill_needed())] skill.")
