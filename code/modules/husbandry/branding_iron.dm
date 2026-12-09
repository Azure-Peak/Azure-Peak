/obj/item/branding_iron
	name = "branding iron"
	desc = "An iron rod with a flat head. It can be used to mark a beast as one's property."
	icon = 'icons/roguetown/weapons/tools.dmi'
	icon_state = "branding_iron"
	force = 5
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_HIP
	smeltresult = /obj/item/ingot/iron
	grid_width = 32
	grid_height = 64
	var/hot_until = 0

/obj/item/branding_iron/proc/is_hot()
	return world.time < hot_until

/obj/item/branding_iron/get_temperature()
	if(is_hot())
		return FIRE_MINIMUM_TEMPERATURE_TO_SPREAD
	return ..()

/obj/item/branding_iron/fire_act(added, maxstacks)
	. = ..()
	heat()

/obj/item/branding_iron/proc/heat()
	hot_until = world.time + LIVESTOCK_BRAND_HEAT_TIME
	update_icon()
	addtimer(CALLBACK(src, TYPE_PROC_REF(/atom, update_icon)), LIVESTOCK_BRAND_HEAT_TIME, TIMER_UNIQUE | TIMER_OVERRIDE)

/obj/item/branding_iron/update_icon()
	. = ..()
	icon_state = is_hot() ? "branding_iron_hot" : "branding_iron"

/obj/item/branding_iron/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Left click a lit fire or a lamptern to heat it. Left click an animal with the hot iron to brand it as mine.")
	. += span_info("Only branded animals breed. Their children will inherit the same brand.")
	. += span_info("I can keep [LIVESTOCK_BRAND_MAX_HERDS] herds under my brand. A herdsman can keep up to [LIVESTOCK_BRAND_MAX_HERDS_HERDSMAN].")
	. += span_info("An animal that have another person's brand must trust me (By petting them) before it can be branded.")
	. += span_info("Taming animal automatically applies your brand to them.")
	. += span_info("Use it in hand to see what general area your branded animals are, and to give up your brand on them.")
	. += span_info("Giving them up will result in them dying if not claimed within [DisplayTimeText(LIVESTOCK_ABANDONED_LIFETIME)].")

/obj/item/branding_iron/examine(mob/user)
	. = ..()
	if(is_hot())
		. += span_warning("The brand glows hot.")
	var/mob/living/carbon/human/brander = user
	if(istype(brander))
		var/datum/livestock_brand/my_brand = brander.get_livestock_brand()
		. += span_info("I have branded [length(my_brand.herds)] out of [my_brand.max_herds] herds.")

/obj/item/branding_iron/attack_self(mob/living/carbon/human/user)
	. = ..()
	if(!istype(user))
		return
	var/datum/livestock_brand/my_brand = user.get_livestock_brand()
	if(!length(my_brand.herds))
		to_chat(user, span_warning("I have not branded any animals."))
		return
	var/list/choices = list()
	for(var/datum/component/domestic_animal/domestic as anything in my_brand.herds)
		var/atom/animal = domestic.parent
		choices["[length(choices) + 1]. [animal.name], [get_area_name(animal)]"] = domestic
	var/choice = tgui_input_list(user, "Give up my brand on which animals?", "My Brand", choices)
	var/datum/component/domestic_animal/chosen = choices[choice]
	if(!chosen || QDELETED(chosen) || chosen.brand != my_brand || !user.is_holding(src))
		return
	chosen.abandon()
	to_chat(user, span_notice("I give up my brand on \the [chosen.parent]. [length(my_brand.herds)] out of [my_brand.max_herds] herds."))

/obj/item/branding_iron/pre_attack(atom/target, mob/living/user, params)
	var/obj/machinery/light/rogue/fire = target
	var/obj/item/flame = target
	if((istype(fire) && fire.on) || (istype(flame) && flame.get_temperature()))
		heat()
		user.visible_message(span_notice("[user] heats \the [src] over \the [target]."), span_notice("I heat \the [src] over \the [target]."))
		return TRUE
	if(!isliving(target))
		return ..()
	if(target == user)
		to_chat(user, span_warning(pick("You're fairly sure you belong to yourself.", "I brand, therefore I am.", "You sure about this?", "Who am I to judge?", "Odd choice.")))
		return TRUE
	var/datum/component/domestic_animal/domestic = target.GetComponent(/datum/component/domestic_animal)
	if(!domestic)
		to_chat(user, span_warning(pick("That's outlawed in this realm. Fool.", "Not todae.", "The gods forbid this.")))
		return TRUE
	brand(domestic, user)
	return TRUE

/obj/item/branding_iron/proc/brand(datum/component/domestic_animal/domestic, mob/living/carbon/human/user)
	var/mob/living/simple_animal/animal = domestic.parent
	if(!istype(user) || animal.stat == DEAD)
		return
	if(!is_hot())
		to_chat(user, span_warning("\The [src] is cold."))
		return
	var/datum/livestock_brand/my_brand = user.get_livestock_brand()
	if(domestic.brand == my_brand)
		to_chat(user, span_warning("\The [animal] [domestic.count > 1 ? "are" : "is"] already branded as mine."))
		return
	if(domestic.brand && !animal.is_animal_friend(user))
		to_chat(user, span_warning("\The [animal] [domestic.count > 1 ? "are" : "is"] branded as [domestic.brand.name]'s and [domestic.count > 1 ? "do" : "does"] not trust me."))
		return
	user.visible_message(span_notice("[user] presses \the [src] to \the [animal]."), span_notice("I press \the [src] to \the [animal]."))
	animal.hold_still()
	if(!do_after(user, LIVESTOCK_BRAND_TIME, target = animal) || QDELETED(domestic) || animal.stat == DEAD || !is_hot())
		return
	domestic.set_brand(my_brand)
	playsound(animal, 'sound/items/firesnuff.ogg', 60, TRUE)
	to_chat(user, span_notice("\The [animal] [domestic.count > 1 ? "are" : "is"] branded as mine now.[length(my_brand.herds)] out of [my_brand.max_herds] herds."))
