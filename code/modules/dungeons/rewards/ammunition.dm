/obj/item/quiver/mechanized/bow/artifact
	abstract_type = /obj/item/quiver/mechanized/bow/artifact
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH

/obj/item/quiver/mechanized/bow/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/quiver/mechanized/bow/artifact/goblin_king
	name = "rain of the goblin king"
	desc = "An artificer must've been kidnapped to create this mechanical quiver of exceptional craftsmanship that creates conjured arrows. It is also of questionable taste, because it makes conjured stone arrows."
	artifact_glow = ARTIFACT_GLOW_GREEN
	endless_ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/stone/conjured
	endless_ammo_conjured = TRUE

/obj/item/quiver/mechanized/bow/artifact/plenty
	name = "quiver of plenty"
	desc = "A mechanical quiver that produces an endless stream of conjured broadhead arrows."
	artifact_glow = ARTIFACT_GLOW_GOLD
	endless_ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/iron/conjured
	endless_ammo_conjured = TRUE

/obj/item/quiver/sling/artifact
	name = "bag of enlarged pebbles"
	endless_ammo_type = /obj/item/ammo_casing/caseless/rogue/sling_bullet/heavy_sling_bullet/conjured
	endless_ammo_conjured = TRUE
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_BLUE

/obj/item/quiver/sling/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/twstrap/bombstrap/artifact
	abstract_type = /obj/item/twstrap/bombstrap/artifact
	max_storage = ARTIFACT_BANDOLIER_STORAGE
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	var/grown_type

/obj/item/twstrap/bombstrap/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
	AddComponent(/datum/component/conjured_supply, grown_type, ARTIFACT_BANDOLIER_GROWN_MAX, ARTIFACT_BANDOLIER_GROW_DELAY, CALLBACK(src, PROC_REF(add_bomb)))

/obj/item/twstrap/bombstrap/artifact/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("It will conjure a new bomb every [DisplayTimeText(ARTIFACT_BANDOLIER_GROW_DELAY)] while there's less than [ARTIFACT_BANDOLIER_GROWN_MAX].")

/obj/item/twstrap/bombstrap/artifact/proc/add_bomb(obj/item/bomb)
	tweps += bomb
	update_icon()

/obj/item/twstrap/bombstrap/artifact/pyromaniac
	name = "bandolier of the pyromaniac"
	desc = "For the maniac who believes the world will be reborn in Astrata's fire."
	artifact_glow = ARTIFACT_GLOW_RED
	storable_types = list(/obj/item/explosive/fused/bottle)
	grown_type = /obj/item/explosive/fused/bottle

/obj/item/twstrap/bombstrap/artifact/smoke
	name = "bandolier of smoke"
	desc = "For the more discreet maniac who wishes to survive to their next crime."
	artifact_glow = ARTIFACT_GLOW_PURPLE
	storable_types = list(/obj/item/explosive/impact/smoke/bomb)
	grown_type = /obj/item/explosive/impact/smoke/bomb

/obj/item/quiver/bolt/artifact
	name = "pouch of fire bolts"
	desc = "A pouch of regenerating fire bolts for crossbowmen who really want to lay on the hurt."
	max_storage = FIRE_BOLT_POUCH_MAX
	allowed_ammo_type = /obj/item/ammo_casing/caseless/rogue/bolt/pyro
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_RED

/obj/item/quiver/bolt/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
	AddComponent(/datum/component/conjured_supply, /obj/item/ammo_casing/caseless/rogue/bolt/pyro, FIRE_BOLT_POUCH_MAX, FIRE_BOLT_POUCH_GROW_DELAY, CALLBACK(src, PROC_REF(add_bolt)))

/obj/item/quiver/bolt/artifact/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("It will conjure a new bolt every [DisplayTimeText(FIRE_BOLT_POUCH_GROW_DELAY)] while there's less than [FIRE_BOLT_POUCH_MAX].")

/obj/item/quiver/bolt/artifact/proc/add_bolt(obj/item/bolt)
	arrows += bolt
	update_icon()
