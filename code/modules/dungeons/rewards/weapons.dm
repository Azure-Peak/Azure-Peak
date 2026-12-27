/obj/item/rogueweapon/stoneaxe/battle/artifact
	name = "gutspiller"
	desc = "A steel battleaxe of war. Has a wicked edge. Stained in the blood of countless victims."
	force = 27
	force_wielded = 32
	max_blade_int = 400
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/stoneaxe/battle/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/mace/goden/artifact
	name = "war club of the goblin chief"
	desc = "SMASH TINY HUMAN!!!"
	icon = 'icons/roguetown/weapons/melee/blunt32.dmi'
	icon_state = "club1"
	pixel_x = 0
	pixel_y = 0
	inhand_x_dimension = 32
	inhand_y_dimension = 32
	bigboy = FALSE
	gripsprite = FALSE
	dropshrink = GOBLIN_CLUB_SCALE
	force = 15
	force_wielded = 38
	minstr = 14
	wdefense_wbonus = 5
	max_integrity = 400
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/mace/goden/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/mace/goden/artifact/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.5 * GOBLIN_CLUB_SCALE,"sx" = -11,"sy" = -8,"nx" = 12,"ny" = -8,"wx" = -5,"wy" = -8,"ex" = 6,"ey" = -8,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 90,"sturn" = -90,"wturn" = -90,"eturn" = 90,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.7 * GOBLIN_CLUB_SCALE,"sx" = 5,"sy" = -4,"nx" = -5,"ny" = -4,"wx" = -5,"wy" = -3,"ex" = 7,"ey" = -4,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -45,"sturn" = 45,"wturn" = -45,"eturn" = 45,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.45 * GOBLIN_CLUB_SCALE,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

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

/obj/item/rogueweapon/pick/militia/steel/warpick/artifact
	name = "warpick of Gundu Zirak"
	desc = "A stronger, sturdier warpick that hits even harder than its ordinary counterpart."
	force = 28
	force_wielded = 33
	max_blade_int = 240
	max_integrity = 800
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/pick/militia/steel/warpick/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/shield/tower/metal/dwarf/artifact
	name = "shield of Gundu Zirak"
	desc = "A dwarven war shield of exceptional craftsmanship and durability."
	max_integrity = 450
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/shield/tower/metal/dwarf/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/greataxe/steel/doublehead/artifact
	name = "manheaver"
	force = 15 + ARTIFACT_1H_FORCE
	force_wielded = 35 + ARTIFACT_2H_FORCE
	wdefense = 3 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/greataxe/steel/doublehead/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, extra_desc = "Perfectly suited for heaving a man in half.")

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

/obj/item/rogueweapon/mace/goden/steel/artifact
	name = "boulder of the Berserker"
	desc = "SMASH."
	icon = 'icons/roguetown/items/natural.dmi'
	icon_state = "stonebig1"
	pixel_x = 0
	pixel_y = 0
	inhand_x_dimension = 32
	inhand_y_dimension = 32
	bigboy = FALSE
	gripsprite = FALSE
	force = 15
	force_wielded = 37
	minstr = 13
	max_integrity = 500
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/mace/goden/steel/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/mace/goden/steel/artifact/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6 * BOULDER_MACE_SCALE,"sx" = -8,"sy" = -4,"nx" = 8,"ny" = -4,"wx" = -5,"wy" = -4,"ex" = 5,"ey" = -4,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0)
			if("wielded")
				return list("shrink" = BOULDER_MACE_SCALE,"sx" = 0,"sy" = -2,"nx" = 0,"ny" = -2,"wx" = -7,"wy" = -2,"ex" = 7,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 1,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0)

/obj/item/rogueweapon/mace/maul/grand/artifact
	name = "Festungsmauerzertrümmerungshammer"
	desc = "It means fortress wall-breaking hammer in Grenzelhoftian. And is obviously a serious and usable name."
	force_wielded = 35
	gripped_intents = list(/datum/intent/mace/smash/crush/demolish, /datum/intent/mace/strike/grand)
	demolish_percent = SIEGE_HAMMER_DEMOLISH_PERCENT
	max_integrity = 900
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/mace/maul/grand/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/stoneaxe/battle/hornwulf/artifact
	name = "axe of the Aspirant"
	desc = "A vicious, two-handed long axe for those who aspires to kill their way to divinity."
	force = 20 + ARTIFACT_1H_FORCE
	force_wielded = 34 + ARTIFACT_2H_FORCE
	max_blade_int = 350 + ARTIFACT_SHARPNESS
	wdefense = 4 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/stoneaxe/battle/hornwulf/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/woodstaff/implement/grand/artifact
	name = "grand staff of the melee magi"
	desc = "A reinforced grand staff that is able to hit someone from two paces away."
	base_implement_name = null
	implement_upgradable = FALSE
	gripped_intents = list(/datum/intent/spear/bash/ranged/quarterstaff, /datum/intent/spear/thrust/quarterstaff, /datum/intent/mace/smash/wood/ranged)
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/woodstaff/implement/grand/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, ARTIFACT_GLOW_PURPLE)

/obj/item/rogueweapon/sword/long/kriegmesser/artifact
	abstract_type = /obj/item/rogueweapon/sword/long/kriegmesser/artifact
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/sword/long/kriegmesser/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/sword/long/kriegmesser/artifact/great
	name = "Großkriegmesser"
	desc = "All Grenzelhoftians know that simply by prefixing your kriegmesser with the word 'Great', can one achieve greatness by heaving your enemy in half!"
	force = 25 + ARTIFACT_1H_FORCE
	force_wielded = 30 + ARTIFACT_2H_FORCE
	max_blade_int = 320 + ARTIFACT_SHARPNESS

/obj/item/rogueweapon/sword/long/kriegmesser/artifact/fake
	name = "Grobkriegmesser"
	desc = "One of the first things taught in the Celestial Academy of Magos in Grenzelhoft is that words have power, and you must be precise lest you invoke the wrong spell, enchantment, or summon a demon. You are staring down the creation of one such mistake, likely by a foreign student in the academy. Someone has confused Groß for Grob, and has thus made a kriegmesser that is utterly inferior to even an ordinary one. Not to be confused with Großkriegmesser. At least it will make a good display piece."
	force = 25 - ARTIFACT_1H_FORCE
	force_wielded = 30 - ARTIFACT_2H_FORCE
	max_blade_int = 320 - ARTIFACT_SHARPNESS

/obj/item/rogueweapon/greatsword/grenz/artifact
	name = "zweihander of the champion"
	desc = "A zweihander specifically forged for a Grenzelhoftian count or a duke's personal champion, glistening with magickal light. Its edge seems exceptionally sharp."
	force = 14 + ARTIFACT_1H_FORCE
	force_wielded = 35 + ARTIFACT_2H_FORCE
	max_blade_int = 240 + ARTIFACT_SHARPNESS
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/greatsword/grenz/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/halberd/artifact
	name = "halberd of the champion"
	desc = "A halberd specifically forged for a Grenzelhoftian count or a duke's personal champion, glistening with magickal light. Its shaft seems exceptionally sturdy."
	force = 15 + ARTIFACT_1H_FORCE
	force_wielded = 30 + ARTIFACT_2H_FORCE
	max_integrity = 250 + ARTIFACT_2H_INTEGRITY
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/halberd/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact
	name = "fifteen-stones longbow"
	desc = "An enchanted longbow made out of the finest Rosawood yew, supposedly with a draw weight of fifteen stone, a number that appears very often in the history of Azuria and blamed for no less than fifteen assassinations. Arrows shot out from it are more accurate and stronger."
	damfactor = 1.3 + ARTIFACT_DAMFACTOR
	accfactor = 0.9 + ARTIFACT_ACCFACTOR
	sellprice = ARTIFACT_SELLPRICE

/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/stoneaxe/battle/ice/artifact
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/stoneaxe/battle/ice/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, ARTIFACT_GLOW_BLUE)

/obj/item/rogueweapon/huntingknife/idagger/steel/fire/artifact
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/huntingknife/idagger/steel/fire/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, ARTIFACT_GLOW_RED)

/obj/item/rogueweapon/sword/sabre/bane/artifact
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/sword/sabre/bane/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, ARTIFACT_GLOW_GREEN)

/obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/artifact
	name = "eariiman's bow"
	desc = "A bow forged by an exceptional Earii bowyer. It seems to be made from parts taken from a white stag, and is exceptionally powerful and accurate."
	damfactor = 1 + ARTIFACT_DAMFACTOR
	accfactor = 1 + ARTIFACT_ACCFACTOR
	sellprice = ARTIFACT_SELLPRICE

/obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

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

/obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy/artifact
	name = "flamberge of the exarch's champion"
	desc = "For the power of Tarichea must be defended with gilbranze and magick alyke."
	force = 14 + ARTIFACT_1H_FORCE
	force_wielded = 35 + ARTIFACT_2H_FORCE
	max_blade_int = 180 + ARTIFACT_SHARPNESS
	max_integrity = 130 + ARTIFACT_2H_INTEGRITY
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, ARTIFACT_GLOW_PURPLE)

/obj/item/rogueweapon/sword/artifact
	name = "arming sword of the shieldward"
	desc = "Go forth! My squire, with our shield and sword we shall crush the foes of the Duchy! Charge!"
	force = 22 + ARTIFACT_1H_FORCE
	force_wielded = 25 + ARTIFACT_2H_FORCE
	max_blade_int = 200 + ARTIFACT_SHARPNESS
	wdefense = 4 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/sword/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/sword/long/artifact
	name = "longsword of the errant knight"
	desc = "A weapon from an age gone by, but nevertheless the symbol of chivalry and honor. This one was probably left behind by a great knight battling evils on Azuria."
	force = 25 + ARTIFACT_1H_FORCE
	force_wielded = 30 + ARTIFACT_2H_FORCE
	max_blade_int = 320 + ARTIFACT_SHARPNESS
	wdefense = 4 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/sword/long/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/sword/sabre/artifact
	name = "freefencer's sabre"
	desc = "A sabre with an exceptionally well-balanced and swift blade. It just feels oddly swift in anyone's hand, even a novice.</br></br>Best used for the Aavnic hand-slice, a well-known technique that has felled many a foe."
	force = 22 + ARTIFACT_1H_FORCE
	force_wielded = 25 + ARTIFACT_2H_FORCE
	max_blade_int = 230 + ARTIFACT_SHARPNESS
	wdefense = 7 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/sword/sabre/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/sword/rapier/artifact
	name = "duelist's spear"
	desc = "A rapier is but a spear you can carry, legally. And this one will certainly prove its worth."
	force = 25
	max_integrity = 300
	max_blade_int = 300
	wdefense = 8
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/sword/rapier/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/estoc/artifact
	name = "stag-killer"
	desc = "An exceptionally well-reinforced and pointy estoc that can be used as a substitute for a lance and still not break."
	force = 20 + ARTIFACT_1H_FORCE
	force_wielded = 28 + ARTIFACT_2H_FORCE
	max_blade_int = 400 + ARTIFACT_SHARPNESS
	max_integrity = 300 + ARTIFACT_ESTOC_INTEGRITY
	wdefense = 3 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/estoc/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/huntingknife/idagger/steel/artifact
	name = "heartfelt romance"
	desc = "The quickest way to a man's heart."
	force = 20 + ARTIFACT_DAGGER_FORCE
	max_blade_int = 200 + ARTIFACT_SHARPNESS
	max_integrity = 150 + ARTIFACT_1H_INTEGRITY
	wdefense = 3 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/huntingknife/idagger/steel/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/huntingknife/idagger/steel/parrying/artifact
	name = "second shield"
	desc = "So you thought I was disarmed!"
	max_integrity = 200 + ARTIFACT_1H_INTEGRITY
	wdefense = 9 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/huntingknife/idagger/steel/parrying/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/mace/warhammer/steel/artifact
	name = "Ritterknacker"
	desc = "Groß for cracking a knight's skull open!"
	force = 25 + ARTIFACT_1H_FORCE
	force_wielded = 27 + ARTIFACT_2H_FORCE
	max_integrity = 200 + ARTIFACT_1H_INTEGRITY
	wdefense = 4 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/rogueweapon/mace/warhammer/steel/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
