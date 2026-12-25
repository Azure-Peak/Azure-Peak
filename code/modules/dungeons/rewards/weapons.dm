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
