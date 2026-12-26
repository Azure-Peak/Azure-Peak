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

/obj/item/rogueweapon/mace/goden/steel/paalloy/dungeon_unique
	name = "Grabbedat"
	desc = "Once a revered weapon of ancient heroes, now known exclusively as Grabbedat. The name commemorates the exact circumstances under which the goblins acquired it. Historical accounts suggest the transfer of ownership was neither legal nor amicable. Goblin historians maintain that if somebody wanted to keep it, they should have held on tighter."
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/mace/goden/steel/paalloy/dungeon_unique/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/rogueweapon/mace/goden/dungeon_unique
	name = "war club of the goblin chief"
	desc = "SMASH TINY HUMAN!!!"
	icon = 'icons/roguetown/weapons/blunt32.dmi'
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
