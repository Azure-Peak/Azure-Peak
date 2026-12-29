/obj/item/rogueweapon/contraption/steelprosthetic/artifact
	desc = "A steel prosthetic arm that can hold an entire regenerating steel arming sword within. This is physically impossible, so it must be magick of the ancient empire!"
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_SILVER

/obj/item/rogueweapon/contraption/steelprosthetic/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/contraption/steelprosthetic/artifact/attack_self(mob/user)
	var/choice = tgui_input_list(user, "Choose the side and the limb", "make your choice", list("Left Arm", "Right Arm"))
	if(!choice || QDELETED(src) || !user.is_holding(src))
		return
	var/arm_type = choice == "Left Arm" ? /obj/item/bodypart/l_arm/prosthetic/steel/sword_arm : /obj/item/bodypart/r_arm/prosthetic/steel/sword_arm
	var/obj/item/arm = new arm_type(get_turf(src))
	qdel(src)
	user.put_in_hands(arm)

/obj/item/bodypart/l_arm/prosthetic/steel/sword_arm
	desc = "A steel prosthetic arm that can hold an entire regenerating steel arming sword within. This is physically impossible, so it must be magick of the ancient empire!"
	var/datum/action/sword_arm/sword_action
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_SILVER

/obj/item/bodypart/l_arm/prosthetic/steel/sword_arm/Initialize(mapload)
	. = ..()
	sword_action = new(src)

/obj/item/bodypart/l_arm/prosthetic/steel/sword_arm/Destroy()
	QDEL_NULL(sword_action)
	return ..()

/obj/item/bodypart/l_arm/prosthetic/steel/sword_arm/attach_limb(mob/living/carbon/C, special)
	. = ..()
	if(.)
		sword_action.Grant(C)

/obj/item/bodypart/l_arm/prosthetic/steel/sword_arm/drop_limb(special)
	if(owner)
		sword_action.Remove(owner)
	return ..()

/obj/item/bodypart/l_arm/prosthetic/steel/sword_arm/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/bodypart/r_arm/prosthetic/steel/sword_arm
	desc = "A steel prosthetic arm that can hold an entire regenerating steel arming sword within. This is physically impossible, so it must be magick of the ancient empire!"
	var/datum/action/sword_arm/sword_action
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_SILVER

/obj/item/bodypart/r_arm/prosthetic/steel/sword_arm/Initialize(mapload)
	. = ..()
	sword_action = new(src)

/obj/item/bodypart/r_arm/prosthetic/steel/sword_arm/Destroy()
	QDEL_NULL(sword_action)
	return ..()

/obj/item/bodypart/r_arm/prosthetic/steel/sword_arm/attach_limb(mob/living/carbon/C, special)
	. = ..()
	if(.)
		sword_action.Grant(C)

/obj/item/bodypart/r_arm/prosthetic/steel/sword_arm/drop_limb(special)
	if(owner)
		sword_action.Remove(owner)
	return ..()

/obj/item/bodypart/r_arm/prosthetic/steel/sword_arm/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/datum/action/sword_arm
	name = "Sword Arm"
	desc = "Draw or retract the sword within your arm."
	button_icon = 'icons/roguetown/weapons/melee/swords32.dmi'
	button_icon_state = "sword1"
	check_flags = AB_CHECK_CONSCIOUS | AB_CHECK_IMMOBILE | AB_CHECK_HANDS_BLOCKED
	var/swords = SWORD_ARM_MAX_SWORDS

/datum/action/sword_arm/get_display_desc(mob/user)
	return "[desc] [swords] of [SWORD_ARM_MAX_SWORDS] swords left."

/datum/action/sword_arm/Remove(mob/remove_from)
	var/obj/item/blade = get_blade()
	. = ..()
	if(blade)
		qdel(blade)

/datum/action/sword_arm/Trigger(trigger_flags)
	if(!..())
		return FALSE
	var/obj/item/blade = get_blade()
	if(blade)
		qdel(blade)
		owner.visible_message(span_notice("The sword dematerializes."), span_notice("The sword dematerializes."))
		playsound(owner, 'sound/foley/equip/scabbard_holster.ogg', 60, TRUE)
		return TRUE
	draw_blade()
	return TRUE

/datum/action/sword_arm/proc/get_blade()
	var/obj/item/bodypart/arm = target
	var/obj/item/held = owner?.get_item_for_held_index(arm.held_index)
	return istype(held, /obj/item/rogueweapon/sword/arm_blade) ? held : null

/datum/action/sword_arm/proc/draw_blade()
	var/obj/item/bodypart/arm = target
	if(arm.disabled)
		to_chat(owner, span_warning("My arm does not respond."))
		return
	if(owner.get_item_for_held_index(arm.held_index))
		to_chat(owner, span_warning("My hand is full."))
		return
	if(swords <= 0)
		to_chat(owner, span_warning("No sword has regrown yet."))
		return
	var/obj/item/blade = new /obj/item/rogueweapon/sword/arm_blade()
	if(!owner.put_in_hand(blade, arm.held_index, forced = TRUE))
		qdel(blade)
		return
	swords--
	addtimer(CALLBACK(src, PROC_REF(regrow_sword)), SWORD_ARM_REGROW_DELAY)
	build_all_button_icons(UPDATE_BUTTON_NAME)
	owner.visible_message(span_warning("A sword springs out of [owner]'s arm!"), span_notice("A sword springs out of my arm!"))
	playsound(owner, 'sound/foley/equip/swordlarge1.ogg', 60, TRUE)

/datum/action/sword_arm/proc/regrow_sword()
	swords++
	build_all_button_icons(UPDATE_BUTTON_NAME)

/obj/item/rogueweapon/sword/arm_blade
	item_flags = DROPDEL
	smeltresult = null
	sellprice = 0
	unenchantable = TRUE

/obj/item/rogueweapon/sword/arm_blade/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, TRAIT_GENERIC)
