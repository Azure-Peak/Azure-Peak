/datum/class_choice/garrison_cloak
	name = "Cloak"
	slot = "cloak"
	var/owner_label
	var/name_word = 1

/datum/class_choice/garrison_cloak/post_equip(mob/living/carbon/human/H, option)
	var/obj/item/clothing/cloak/cloak = H.cloak
	if(!istype(cloak, options[option]))
		return
	var/list/name_words = splittext(H.real_name, " ")
	cloak.name = "[owner_label] [cloak.name] ([name_words[min(name_word, length(name_words))]])"

/datum/class_choice/garrison_cloak/manatarms
	owner_label = "man-at-arms"
	options = list(
		"Jupon" = /obj/item/clothing/cloak/tabard/stabard/surcoat/guard,
		"Surcoat" = /obj/item/clothing/cloak/tabard/stabard/guard,
		"Hood" = /obj/item/clothing/cloak/tabard/stabard/guardhood,
	)

/datum/class_choice/garrison_cloak/sergeant
	owner_label = "sergeant"
	options = list(
		"Jupon" = /obj/item/clothing/cloak/tabard/stabard/surcoat/guard,
		"Surcoat" = /obj/item/clothing/cloak/tabard/stabard/guard,
		"Hood" = /obj/item/clothing/cloak/tabard/stabard/guardhood,
		"Cape" = /obj/item/clothing/cloak/cape/guard,
	)

/datum/class_choice/garrison_cloak/squire
	owner_label = "squire's"
	options = list(
		"Jupon" = /obj/item/clothing/cloak/tabard/stabard/surcoat/guard,
		"Surcoat" = /obj/item/clothing/cloak/tabard/stabard/guard,
		"Hood" = /obj/item/clothing/cloak/tabard/stabard/guardhood,
		"Tabard" = /obj/item/clothing/cloak/tabard/retinue,
		"Cape" = /obj/item/clothing/cloak/cape/guard,
	)

/datum/class_choice/garrison_cloak/knight
	owner_label = "knight's"
	name_word = 2
	options = list(
		"Jupon" = /obj/item/clothing/cloak/tabard/stabard/surcoat/guard,
		"Surcoat" = /obj/item/clothing/cloak/tabard/stabard/guard,
		"Hood" = /obj/item/clothing/cloak/tabard/stabard/guardhood,
		"Tabard" = /obj/item/clothing/cloak/tabard/retinue,
		"Cape" = /obj/item/clothing/cloak/cape/guard,
	)

/datum/class_choice/ancient_cloak
	name = "Cloak"
	slot = "cloak"
	options = list(
		"Black Jupon" = /obj/item/clothing/cloak/tabard/stabard/surcoat/necro,
		"Black Tabard" = /obj/item/clothing/cloak/tabard/necro,
		"Black Cloak" = /obj/item/clothing/cloak/half/lich,
		"Black Toga" = /obj/item/clothing/cloak/tabard/toga/lich,
	)
