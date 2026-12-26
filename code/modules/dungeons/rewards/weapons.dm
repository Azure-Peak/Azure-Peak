/obj/item/rogueweapon/stoneaxe/battle/dungeon_unique
	name = "gutspiller"
	desc = "A steel battleaxe of war. Has a wicked edge. Stained in the blood of countless victims."
	force = 27
	force_wielded = 32
	max_blade_int = 400
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/stoneaxe/battle/dungeon_unique/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/rogueweapon/mace/goden/dungeon_unique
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
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/mace/goden/dungeon_unique/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/rogueweapon/mace/goden/dungeon_unique/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.5 * GOBLIN_CLUB_SCALE,"sx" = -11,"sy" = -8,"nx" = 12,"ny" = -8,"wx" = -5,"wy" = -8,"ex" = 6,"ey" = -8,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 90,"sturn" = -90,"wturn" = -90,"eturn" = 90,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.7 * GOBLIN_CLUB_SCALE,"sx" = 5,"sy" = -4,"nx" = -5,"ny" = -4,"wx" = -5,"wy" = -3,"ex" = 7,"ey" = -4,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -45,"sturn" = 45,"wturn" = -45,"eturn" = 45,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.45 * GOBLIN_CLUB_SCALE,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/dungeon_unique
	name = "reiver's crossbow"
	desc = "A specially modified crossbow made to hit harder and load faster, probably a prized possession of a bandit leader."
	damfactor = 1.32
	accfactor = 1.3
	reloadtime = 30
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/dungeon_unique/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/slurbow/dungeon_unique
	name = "reiver's slurbow"
	desc = "A custom-modified slurbow made to hit much harder than the usual slurbow, with enchanted rune that enhance the force of any bolt coming out of it."
	damfactor = 0.66
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/slurbow/dungeon_unique/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/rogueweapon/pick/militia/steel/warpick/dungeon_unique
	name = "warpick of Gundu Zirak"
	desc = "A stronger, sturdier warpick that hits even harder than its ordinary counterpart."
	force = 28
	force_wielded = 33
	max_blade_int = 240
	max_integrity = 800
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/pick/militia/steel/warpick/dungeon_unique/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/rogueweapon/shield/tower/metal/dwarf/dungeon_unique
	name = "shield of Gundu Zirak"
	desc = "A dwarven war shield of exceptional craftsmanship and durability."
	max_integrity = 450
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/shield/tower/metal/dwarf/dungeon_unique/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/rogueweapon/greataxe/steel/doublehead/dungeon_unique
	name = "manheaver"
	force = 15 + DUNGEON_UNIQUE_1H_FORCE
	force_wielded = 35 + DUNGEON_UNIQUE_2H_FORCE
	wdefense = 3 + DUNGEON_UNIQUE_WDEF
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/greataxe/steel/doublehead/dungeon_unique/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous", extra_desc = "Perfectly suited for heaving a man in half.")

/obj/item/ammo_casing/caseless/rogue/javelin/steel/returning
	name = "javelin of return"
	desc = "A steel javelin that is enchanted to return to the thrower after being thrown."
	max_integrity = 300
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/ammo_casing/caseless/rogue/javelin/steel/returning/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")
	AddComponent(/datum/component/returning_weapon)

/obj/item/rogueweapon/huntingknife/throwingknife/steel/returning
	name = "tossblade of return"
	desc = "A steel tossblade that is enchanted to return to the thrower after being thrown."
	max_integrity = 300
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/huntingknife/throwingknife/steel/returning/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")
	AddComponent(/datum/component/returning_weapon)

/obj/item/rogueweapon/stoneaxe/hurlbat/returning
	name = "hurlbat of return"
	desc = "A steel hurlbat that is enchanted to return to the thrower after being thrown."
	max_integrity = 300
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/stoneaxe/hurlbat/returning/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")
	AddComponent(/datum/component/returning_weapon)

/obj/item/rogueweapon/mace/goden/steel/boulder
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
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/mace/goden/steel/boulder/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/rogueweapon/mace/goden/steel/boulder/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6 * BOULDER_MACE_SCALE,"sx" = -8,"sy" = -4,"nx" = 8,"ny" = -4,"wx" = -5,"wy" = -4,"ex" = 5,"ey" = -4,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0)
			if("wielded")
				return list("shrink" = BOULDER_MACE_SCALE,"sx" = 0,"sy" = -2,"nx" = 0,"ny" = -2,"wx" = -7,"wy" = -2,"ex" = 7,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 1,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0)

/obj/item/rogueweapon/mace/maul/grand/siege_hammer
	name = "Festungsmauerzertrümmerungshammer"
	desc = "It means fortress wall-breaking hammer in Grenzelhoftian. And is obviously a serious and usable name."
	force_wielded = 35
	gripped_intents = list(/datum/intent/mace/smash/crush/demolish, /datum/intent/mace/strike/grand)
	demolish_percent = SIEGE_HAMMER_DEMOLISH_PERCENT
	max_integrity = 900
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/mace/maul/grand/siege_hammer/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/rogueweapon/stoneaxe/battle/hornwulf/aspirant
	name = "axe of the Aspirant"
	desc = "A vicious, two-handed long axe for those who aspires to kill their way to divinity."
	force = 20 + DUNGEON_UNIQUE_1H_FORCE
	force_wielded = 34 + DUNGEON_UNIQUE_2H_FORCE
	max_blade_int = 350 + DUNGEON_UNIQUE_SHARPNESS
	wdefense = 4 + DUNGEON_UNIQUE_WDEF
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/stoneaxe/battle/hornwulf/aspirant/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/rogueweapon/woodstaff/implement/grand/melee_magi
	name = "grand staff of the melee magi"
	desc = "A reinforced grand staff that is able to hit someone from two paces away."
	base_implement_name = null
	implement_upgradable = FALSE
	gripped_intents = list(/datum/intent/spear/bash/ranged/quarterstaff, /datum/intent/spear/thrust/quarterstaff, /datum/intent/mace/smash/wood/ranged)
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/woodstaff/implement/grand/melee_magi/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous", DUNGEON_UNIQUE_GLOW_PURPLE)

/obj/item/rogueweapon/sword/long/kriegmesser/gross
	name = "Großkriegmesser"
	desc = "All Grenzelhoftians know that simply by prefixing your kriegmesser with the word 'Great', can one achieve greatness by heaving your enemy in half!"
	force = 25 + DUNGEON_UNIQUE_1H_FORCE
	force_wielded = 30 + DUNGEON_UNIQUE_2H_FORCE
	max_blade_int = 320 + DUNGEON_UNIQUE_SHARPNESS
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/sword/long/kriegmesser/gross/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/rogueweapon/sword/long/kriegmesser/grob
	name = "Grobkriegmesser"
	desc = "One of the first things taught in the Celestial Academy of Magos in Grenzelhoft is that words have power, and you must be precise lest you invoke the wrong spell, enchantment, or summon a demon. You are staring down the creation of one such mistake, likely by a foreign student in the academy. Someone has confused Groß for Grob, and has thus made a kriegmesser that is utterly inferior to even an ordinary one. Not to be confused with Großkriegmesser. At least it will make a good display piece."
	force = 25 - DUNGEON_UNIQUE_1H_FORCE
	force_wielded = 30 - DUNGEON_UNIQUE_2H_FORCE
	max_blade_int = 320 - DUNGEON_UNIQUE_SHARPNESS
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/sword/long/kriegmesser/grob/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/rogueweapon/greatsword/grenz/champion
	name = "zweihander of the champion"
	desc = "A zweihander specifically forged for a Grenzelhoftian count or a duke's personal champion, glistening with magickal light. Its edge seems exceptionally sharp."
	force = 14 + DUNGEON_UNIQUE_1H_FORCE
	force_wielded = 35 + DUNGEON_UNIQUE_2H_FORCE
	max_blade_int = 240 + DUNGEON_UNIQUE_SHARPNESS
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/greatsword/grenz/champion/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/rogueweapon/halberd/champion
	name = "halberd of the champion"
	desc = "A halberd specifically forged for a Grenzelhoftian count or a duke's personal champion, glistening with magickal light. Its shaft seems exceptionally sturdy."
	force = 15 + DUNGEON_UNIQUE_1H_FORCE
	force_wielded = 30 + DUNGEON_UNIQUE_2H_FORCE
	max_integrity = 250 + DUNGEON_UNIQUE_2H_INTEGRITY
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/halberd/champion/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/fifteen_stones
	name = "fifteen-stones longbow"
	desc = "An enchanted longbow made out of the finest Rosawood yew, supposedly with a draw weight of fifteen stone, a number that appears very often in the history of Azuria and blamed for no less than fifteen assassinations. Arrows shot out from it are more accurate and stronger."
	damfactor = 1.3 + DUNGEON_UNIQUE_DAMFACTOR
	accfactor = 0.9 + DUNGEON_UNIQUE_ACCFACTOR
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow/fifteen_stones/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/gun/ballistic/revolver/grenadelauncher/sling/shepherd
	name = "sling of the shepherd"
	desc = "An enchanted sling that looks like it is made of ordinary fabric, but imparts additional speed and magickal accuracy to projectiles it shoots."
	damfactor = 1 + DUNGEON_UNIQUE_DAMFACTOR
	accfactor = 1 + DUNGEON_UNIQUE_ACCFACTOR
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/gun/ballistic/revolver/grenadelauncher/sling/shepherd/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy/exarch
	name = "flamberge of the exarch's champion"
	desc = "For the power of Tarichea must be defended with gilbranze and magick alyke."
	force = 14 + DUNGEON_UNIQUE_1H_FORCE
	force_wielded = 35 + DUNGEON_UNIQUE_2H_FORCE
	max_blade_int = 180 + DUNGEON_UNIQUE_SHARPNESS
	max_integrity = 130 + DUNGEON_UNIQUE_2H_INTEGRITY
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy/exarch/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous", DUNGEON_UNIQUE_GLOW_PURPLE)
