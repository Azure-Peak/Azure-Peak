/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/artifact
	name = "reiver's crossbow"
	desc = "A specially modified crossbow made to hit harder and load faster, probably a prized possession of a bandit leader."
	damfactor = 1.32
	accfactor = 1.3
	reloadtime = 30
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/slurbow/artifact
	name = "reiver's slurbow"
	desc = "A custom-modified slurbow made to hit much harder than the usual slurbow, with enchanted rune that enhance the force of any bolt coming out of it."
	damfactor = 0.66
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/slurbow/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/ammo_casing/caseless/rogue/javelin/steel/artifact
	name = "javelin of return"
	desc = "A steel javelin that is enchanted to return to the thrower after being thrown."
	max_integrity = 300
	sellprice = ARTIFACT_SELLPRICE

/obj/item/ammo_casing/caseless/rogue/javelin/steel/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
	AddComponent(/datum/component/returning_weapon)

/obj/item/rogueweapon/huntingknife/throwingknife/steel/artifact
	name = "tossblade of return"
	desc = "A steel tossblade that is enchanted to return to the thrower after being thrown."
	max_integrity = 300
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/huntingknife/throwingknife/steel/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
	AddComponent(/datum/component/returning_weapon)

/obj/item/rogueweapon/stoneaxe/hurlbat/artifact
	name = "hurlbat of return"
	desc = "A steel hurlbat that is enchanted to return to the thrower after being thrown."
	max_integrity = 300
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/stoneaxe/hurlbat/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
	AddComponent(/datum/component/returning_weapon)

/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact
	name = "fifteen-stones longbow"
	desc = "An enchanted longbow made out of the finest Rosawood yew, supposedly with a draw weight of fifteen stone, a number that appears very often in the history of Azuria and blamed for no less than fifteen assassinations. Arrows shot out from it are more accurate and stronger."
	damfactor = 1.3 + ARTIFACT_DAMFACTOR
	accfactor = 0.9 + ARTIFACT_ACCFACTOR
	sellprice = ARTIFACT_SELLPRICE

/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/artifact
	name = "eariiman's bow"
	desc = "A bow forged by an exceptional Earii bowyer. It seems to be made from parts taken from a white stag, and is exceptionally powerful and accurate."
	damfactor = 1 + ARTIFACT_DAMFACTOR
	accfactor = 1 + ARTIFACT_ACCFACTOR
	sellprice = ARTIFACT_SELLPRICE
	var/artifact_glow = ARTIFACT_GLOW_GOLD

/obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, artifact_glow)

/obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/artifact/janissary
	name = "janissary's bow"
	desc = "May your arrow fall beyond the last pillar."
	artifact_glow = ARTIFACT_GLOW_PURPLE

/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/heavy/artifact
	name = "siegebreaker"
	desc = "A very sturdy, reinforced siege bow."
	damfactor = 1 + ARTIFACT_DAMFACTOR
	accfactor = 0.5 + ARTIFACT_ACCFACTOR
	max_integrity = 150 + ARTIFACT_2H_INTEGRITY
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/heavy/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/gun/ballistic/revolver/grenadelauncher/sling/artifact
	name = "sling of the shepherd"
	desc = "An enchanted sling that looks like it is made of ordinary fabric, but imparts additional speed and magickal accuracy to projectiles it shoots."
	damfactor = 1 + ARTIFACT_DAMFACTOR
	accfactor = 1 + ARTIFACT_ACCFACTOR
	sellprice = ARTIFACT_SELLPRICE

/obj/item/gun/ballistic/revolver/grenadelauncher/sling/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
