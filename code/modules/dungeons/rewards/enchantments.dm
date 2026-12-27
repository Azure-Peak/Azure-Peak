/datum/magic_item/dungeon
	description = null
	var/list/worn_traits = list()

/datum/magic_item/dungeon/on_equip(obj/item/i, mob/living/user, slot)
	. = ..()
	if(slot == ITEM_SLOT_HANDS)
		remove_worn_traits(user)
		return
	for(var/trait in worn_traits)
		ADD_TRAIT(user, trait, REF(src))

/datum/magic_item/dungeon/on_drop(obj/item/i, mob/living/user)
	. = ..()
	remove_worn_traits(user)

/datum/magic_item/dungeon/proc/remove_worn_traits(mob/living/user)
	for(var/trait in worn_traits)
		REMOVE_TRAIT(user, trait, REF(src))

/datum/magic_item/dungeon/dendor
	name = "Dendor's Blessings"
	glow_color = ARTIFACT_GLOW_GREEN
	worn_traits = list(TRAIT_KNEESTINGER_IMMUNITY, TRAIT_LEECHIMMUNE)

/datum/magic_item/dungeon/sure_footing
	name = "sure footing"
	worn_traits = list(TRAIT_LONGSTRIDER, TRAIT_NOFALLDAMAGE1)

/datum/magic_item/dungeon/webwalking
	name = "webwalking"
	worn_traits = list(TRAIT_WEBWALK)

/obj/item/enchantmentscroll/dungeon
	abstract_type = /obj/item/enchantmentscroll/dungeon
	apply_to_pretty = "Can be applied to boots."
	var/list/enchantable_types = list(/obj/item/clothing/shoes)
	var/enchanted_suffix

/obj/item/enchantmentscroll/dungeon/attack_obj(obj/item/O, mob/living/user)
	if(!..())
		return
	if(!is_type_in_list(O, enchantable_types))
		to_chat(user, span_notice("You don't think [O] will take to the enchantment. Best not to waste the ink."))
		return
	to_chat(user, span_notice("You scribe intricate runes onto [O] with [src], imbuing it with an enchantment!"))
	var/magiceffect = new component
	O.AddComponent(/datum/component/magic_item, magiceffect)
	O.name += " of [enchanted_suffix]"
	qdel(src)

/obj/item/enchantmentscroll/dungeon/dendor
	name = "tincture of Dendor's Blessings"
	component = /datum/magic_item/dungeon/dendor
	enchantable_types = list(/obj/item/clothing)
	enchanted_suffix = "Dendor's Blessings"
	apply_to_pretty = "Can be applied to clothing."
	effects_pretty = "Grants the wearer immunity to kneestingers and leeches."

/obj/item/enchantmentscroll/dungeon/sure_footing
	name = "runic tincture of sure footing"
	component = /datum/magic_item/dungeon/sure_footing
	enchanted_suffix = "sure footing"
	effects_pretty = "Removes the slowdown from mud and dirt, and softens minor falls."

/obj/item/enchantmentscroll/dungeon/webwalking
	name = "runic tincture of webwalking"
	component = /datum/magic_item/dungeon/webwalking
	enchanted_suffix = "webwalking"
	effects_pretty = "Allows the wearer to move freely through webs."
