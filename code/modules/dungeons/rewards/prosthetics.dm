/obj/item/rogueweapon/contraption/steelprosthetic/sword_arm
	desc = "A steel prosthetic arm that can hold an entire steel arming sword within. This is physically impossible, so it must be magick of the ancient empire!"
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/contraption/steelprosthetic/sword_arm/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/rogueweapon/contraption/steelprosthetic/sword_arm/attack_self(mob/user)
	var/choice = tgui_input_list(user, "Choose the side and the limb", "make your choice", list("Left Arm", "Right Arm"))
	if(!choice || QDELETED(src) || !user.is_holding(src))
		return
	var/arm_type = choice == "Left Arm" ? /obj/item/bodypart/l_arm/prosthetic/steel/sword_arm : /obj/item/bodypart/r_arm/prosthetic/steel/sword_arm
	var/obj/item/arm = new arm_type(get_turf(src))
	qdel(src)
	user.put_in_hands(arm)

/obj/item/bodypart/l_arm/prosthetic/steel/sword_arm
	desc = "A steel prosthetic arm that can hold an entire steel arming sword within. This is physically impossible, so it must be magick of the ancient empire!"
	held_weapon_type = /obj/item/rogueweapon/sword/arm_blade
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/bodypart/l_arm/prosthetic/steel/sword_arm/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/bodypart/r_arm/prosthetic/steel/sword_arm
	desc = "A steel prosthetic arm that can hold an entire steel arming sword within. This is physically impossible, so it must be magick of the ancient empire!"
	held_weapon_type = /obj/item/rogueweapon/sword/arm_blade
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/bodypart/r_arm/prosthetic/steel/sword_arm/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/rogueweapon/sword/arm_blade
	item_flags = DROPDEL
	smeltresult = null
	sellprice = 0

/obj/item/rogueweapon/sword/arm_blade/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, TRAIT_GENERIC)
