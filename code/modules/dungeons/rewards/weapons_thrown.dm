/obj/item/ammo_casing/caseless/rogue/javelin/steel/artifact
	name = "javelin of return"
	desc = "A steel javelin that is enchanted to return to the thrower after being thrown."
	max_integrity = 300
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_BLUE

/obj/item/ammo_casing/caseless/rogue/javelin/steel/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
	AddComponent(/datum/component/bound_spell, /datum/action/cooldown/spell/recall_weapon/bound)

/obj/item/rogueweapon/huntingknife/throwingknife/steel/artifact
	name = "tossblade of return"
	desc = "A steel tossblade that is enchanted to return to the thrower after being thrown."
	max_integrity = 300
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_TEAL

/obj/item/rogueweapon/huntingknife/throwingknife/steel/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
	AddComponent(/datum/component/bound_spell, /datum/action/cooldown/spell/recall_weapon/bound)

/obj/item/rogueweapon/stoneaxe/hurlbat/artifact
	name = "hurlbat of return"
	desc = "A steel hurlbat that is enchanted to return to the thrower after being thrown."
	max_integrity = 300
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_RED

/obj/item/rogueweapon/stoneaxe/hurlbat/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
	AddComponent(/datum/component/bound_spell, /datum/action/cooldown/spell/recall_weapon/bound)

/obj/item/rogueweapon/huntingknife/throwingknife/kazengun/artifact
	name = "Tsubame"
	desc = "An enchanted, returning eastern tossblade."
	max_integrity = 300
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_SILVER

/obj/item/rogueweapon/huntingknife/throwingknife/kazengun/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
	AddComponent(/datum/component/bound_spell, /datum/action/cooldown/spell/recall_weapon/bound)
