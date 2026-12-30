/obj/item/rogueweapon/stoneaxe/battle/artifact
	name = "gutspiller"
	desc = "A steel battleaxe of war. Has a wicked edge. Stained in the blood of countless victims."
	force = 27
	force_wielded = 32
	max_blade_int = 400
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_RED

/obj/item/rogueweapon/stoneaxe/battle/artifact/ComponentInitialize()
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
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_ORANGE

/obj/item/rogueweapon/pick/militia/steel/warpick/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/shield/tower/metal/dwarf/artifact
	name = "shield of Gundu Zirak"
	desc = "A dwarven war shield of exceptional craftsmanship and durability."
	max_integrity = 450
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_GOLD

/obj/item/rogueweapon/shield/tower/metal/dwarf/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/shield/tower/metal/artifact
	name = "shield of the stalwart knight"
	desc = "Behind me, squyre! You will live to tell the tale of Ser Alan the Wall!"
	max_integrity = 280 + ARTIFACT_1H_INTEGRITY
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_SILVER
	preset_heraldry = "kitesh_ortodo"

/obj/item/rogueweapon/shield/tower/metal/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/shield/bronze/great/artifact
	name = "legionnaire's shield"
	desc = "For I am an unbreakable wall upon which the tides of barbarians shall break."
	max_integrity = 360 + ARTIFACT_1H_INTEGRITY
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_GOLD

/obj/item/rogueweapon/shield/bronze/great/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/stoneaxe/battle/ice/artifact
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_BLUE

/obj/item/rogueweapon/stoneaxe/battle/ice/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/huntingknife/idagger/steel/fire/artifact
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_RED

/obj/item/rogueweapon/huntingknife/idagger/steel/fire/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/sword/sabre/bane/artifact
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_GREEN

/obj/item/rogueweapon/sword/sabre/bane/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/sword/artifact
	name = "arming sword of the shieldward"
	desc = "Go forth! My squire, with our shield and sword we shall crush the foes of the Duchy! Charge!"
	force = 22 + ARTIFACT_1H_FORCE
	force_wielded = 25 + ARTIFACT_2H_FORCE
	max_blade_int = 200 + ARTIFACT_SHARPNESS
	wdefense = 4 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_BLUE

/obj/item/rogueweapon/sword/artifact/ComponentInitialize()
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
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_TEAL

/obj/item/rogueweapon/sword/sabre/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/sword/sabre/shamshir/artifact
	name = "sabre of the dune"
	desc = "May your enemies be parted as quick as sand between your hands."
	force = 24 + ARTIFACT_1H_FORCE
	force_wielded = 25 + ARTIFACT_2H_FORCE
	max_blade_int = 230 + ARTIFACT_SHARPNESS
	wdefense = 6 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_ORANGE

/obj/item/rogueweapon/sword/sabre/shamshir/artifact/ComponentInitialize()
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
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_SILVER

/obj/item/rogueweapon/sword/rapier/artifact/ComponentInitialize()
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
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_PINK

/obj/item/rogueweapon/huntingknife/idagger/steel/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/huntingknife/idagger/steel/parrying/artifact
	name = "second shield"
	desc = "So you thought I was disarmed!"
	max_integrity = 200 + ARTIFACT_1H_INTEGRITY
	wdefense = 9 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_BLUE

/obj/item/rogueweapon/huntingknife/idagger/steel/parrying/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/huntingknife/idagger/steel/silver/elvish/artifact
	name = "Eadric's revenge"
	desc = "What looks like an ordinary elvish dagger is in fact a poisoned dagger with enough strength to puncture through plate armor."
	force = 22 + ARTIFACT_DAGGER_FORCE
	max_blade_int = 200 + ARTIFACT_SHARPNESS
	max_integrity = 100 + ARTIFACT_1H_INTEGRITY
	wdefense = 6 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_PURPLE

/obj/item/rogueweapon/huntingknife/idagger/steel/silver/elvish/artifact/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/envenomed_blade)

/obj/item/rogueweapon/huntingknife/idagger/steel/silver/elvish/artifact/ComponentInitialize()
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
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_SILVER

/obj/item/rogueweapon/mace/warhammer/steel/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/mace/artifact
	name = "Dukeslayer"
	desc = "For Duke Cynefrio was a most valiant man, and even on the ground while assaulted by twelve Eariimen he would not fall, parrying their blows with every last breath and movement of his. And where the blows and weapons went past his skilled arms, it would be stopped by his finest blacksteel armor. That is, until the strongest Eariiman of them all picked out a large, rounded rock from the stream, and threw it with the force of four men unto the Duke's head. And with a bloody crack of the skull, Duke Cynefrio's time on Psydonia was brought to an end."
	icon = 'icons/roguetown/items/natural.dmi'
	icon_state = "stone1"
	force = DUKESLAYER_FORCE
	force_wielded = DUKESLAYER_FORCE
	throwforce = DUKESLAYER_FORCE
	possible_item_intents = list(/datum/intent/mace/strike, /datum/intent/mace/smash)
	gripped_intents = null
	max_integrity = DUKESLAYER_INTEGRITY
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_RED
	artifact_tag = ARTIFACT_TAG_REGALIA

/obj/item/rogueweapon/mace/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
	AddComponent(/datum/component/bound_spell, /datum/action/cooldown/spell/recall_weapon/bound)

/obj/item/rogueweapon/mace/cudgel/flanged/artifact
	name = "mace of Eadbirga"
	desc = "A Mace is a symbol of office in many cultures, Azuria included. This steel mace is alleged to have belonged to Eadbirga, the first Duke of Azuria."
	force = 27 + ARTIFACT_1H_FORCE
	max_integrity = 350 + ARTIFACT_1H_INTEGRITY
	wdefense = 3 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_REGALIA

/obj/item/rogueweapon/mace/cudgel/flanged/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/whip/spiderwhip/artifact
	name = "Wretchcracker"
	desc = "A fitting name given by the fittingly scornful drow to an enchanted whip."
	force = 22 + ARTIFACT_1H_FORCE
	max_integrity = 250 + ARTIFACT_1H_INTEGRITY
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_PURPLE

/obj/item/rogueweapon/whip/spiderwhip/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/flail/sflail/artifact
	name = "Ravoxian justice"
	desc = "For the cracked skulls cannot enact injustice. So sayeth the radical Ravoxian."
	force = 30 + ARTIFACT_1H_FORCE
	max_integrity = 150 + ARTIFACT_1H_INTEGRITY
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_RED
	artifact_tag = ARTIFACT_TAG_SACRED

/obj/item/rogueweapon/flail/sflail/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/mace/steel/holyseemace/artifact
	name = "envoy's Holy See mace"
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_YELLOW
	artifact_tag = ARTIFACT_TAG_SACRED

/obj/item/rogueweapon/mace/steel/holyseemace/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, extra_desc = "There are many maces forged and distributed by the Holy See and given to its templars. This is one of the most important ones, a gift from Grenzelhoft specifically to the Bishop of Azuria in the yil 1417, to better affirm the tie between the two churches.")

/obj/item/rogueweapon/sword/rapier/lord
	name = "sword of the Mad Duke"
	desc = "A royal heirloom whose spiraling basket hilt is inlaid with fine cut gems. It bears the burnish of \
	time, where once sharply defined features have been worn down by so many hands. An old rumor ties this implement \
	to the siege that smashed the Mad Duke's keep to rubble, and burnt the Duke himself to cinders."
	icon_state = "lordrap"
	sheathe_icon = "lordrapier"
	force = 25
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_RED
	max_integrity = 300
	max_blade_int = 300
	wdefense = 8
	no_loot_taint = TRUE

/obj/item/rogueweapon/sword/rapier/lord/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/sword/sabre/mulyeog/rumacaptain/artifact
	name = "Inma-Chamdo"
	desc = "A samjeongdo forged over three hundred yils ago, of exceptionally wicked sharpness and quality. Its name means \"Human Devil Cutter.\" A treasured relic that was handed only to some of the original Ruma, before they became the wandering mercenary clan they are now."
	force = 27 + ARTIFACT_1H_FORCE
	force_wielded = 25 + ARTIFACT_2H_FORCE
	max_blade_int = 230 + ARTIFACT_SHARPNESS
	wdefense = 3 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_GOLD

/obj/item/rogueweapon/sword/sabre/mulyeog/rumacaptain/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/sword/sabre/mulyeog/rumahench/artifact
	name = "Xinhwando"
	desc = "A hwando of exceptional quality, forged from imported steel."
	force = 27 + ARTIFACT_1H_FORCE
	force_wielded = 25 + ARTIFACT_2H_FORCE
	max_blade_int = 230 + ARTIFACT_SHARPNESS
	wdefense = 3 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_TEAL

/obj/item/rogueweapon/sword/sabre/mulyeog/rumahench/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/sword/sabre/hook/artifact
	name = "Shuangdie"
	desc = "A pair of hook swords of exceptional quality. They always come in a pair. Forged for only the strongest martial artists."
	force = 20 + ARTIFACT_1H_FORCE
	force_wielded = 25 + ARTIFACT_2H_FORCE
	max_blade_int = 230 + ARTIFACT_SHARPNESS
	max_integrity = 180 + ARTIFACT_1H_INTEGRITY
	wdefense = 5 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = SHUANGDIE_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_PINK

/obj/item/rogueweapon/sword/sabre/hook/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/sword/falx/dadao/artifact
	name = "Guitou"
	desc = "Its name means \"Ghost Head\". It is used for executing people, perhaps on the battlefield."
	force = 22 + ARTIFACT_1H_FORCE
	force_wielded = 25 + ARTIFACT_2H_FORCE
	max_blade_int = 230 + ARTIFACT_SHARPNESS
	max_integrity = 150 + ARTIFACT_1H_INTEGRITY
	wdefense = 6 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_GREY

/obj/item/rogueweapon/sword/falx/dadao/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
