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
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_GREEN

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

/obj/item/rogueweapon/greataxe/steel/doublehead/artifact
	name = "manheaver"
	force = 15 + ARTIFACT_1H_FORCE
	force_wielded = 35 + ARTIFACT_2H_FORCE
	wdefense = 3 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_ORANGE

/obj/item/rogueweapon/greataxe/steel/doublehead/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, extra_desc = "Perfectly suited for heaving a man in half.")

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
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_RED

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
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_GOLD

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
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_PURPLE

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
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_PURPLE

/obj/item/rogueweapon/woodstaff/implement/grand/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/sword/long/kriegmesser/artifact
	abstract_type = /obj/item/rogueweapon/sword/long/kriegmesser/artifact
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH

/obj/item/rogueweapon/sword/long/kriegmesser/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/sword/long/kriegmesser/artifact/great
	name = "Großkriegmesser"
	desc = "All Grenzelhoftians know that simply by prefixing your kriegmesser with the word 'Great', can one achieve greatness by heaving your enemy in half!"
	artifact_glow = ARTIFACT_GLOW_ORANGE
	force = 25 + ARTIFACT_1H_FORCE
	force_wielded = 30 + ARTIFACT_2H_FORCE
	max_blade_int = 320 + ARTIFACT_SHARPNESS

/obj/item/rogueweapon/sword/long/kriegmesser/artifact/fake
	name = "Grobkriegmesser"
	desc = "One of the first things taught in the Celestial Academy of Magos in Grenzelhoft is that words have power, and you must be precise lest you invoke the wrong spell, enchantment, or summon a demon. You are staring down the creation of one such mistake, likely by a foreign student in the academy. Someone has confused Groß for Grob, and has thus made a kriegmesser that is utterly inferior to even an ordinary one. Not to be confused with Großkriegmesser. At least it will make a good display piece."
	artifact_glow = ARTIFACT_GLOW_PINK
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
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_BLUE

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
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_TEAL

/obj/item/rogueweapon/halberd/artifact/ComponentInitialize()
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
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_PURPLE

/obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy/artifact/ComponentInitialize()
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
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_GOLD

/obj/item/rogueweapon/sword/long/artifact/ComponentInitialize()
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
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_GREEN

/obj/item/rogueweapon/estoc/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/spear/partizan/artifact
	name = "Leibwachter's partizan"
	desc = "A specially forged Partizan made for a Leibwachter from Grenzelhoft, with extraordinary durability and a well-honed edge."
	force_wielded = 30 + ARTIFACT_2H_FORCE
	max_blade_int = 200 + ARTIFACT_SHARPNESS
	max_integrity = 250 + ARTIFACT_2H_INTEGRITY
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_BLUE

/obj/item/rogueweapon/spear/partizan/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/spear/artifact
	name = "brambleskewer"
	desc = "With this spear even the mighty Bramblesnout is just another in the list of prey you will take."
	max_blade_int = 180 + ARTIFACT_SHARPNESS
	max_integrity = 250 + ARTIFACT_2H_INTEGRITY
	wdefense = 4.5 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_GREEN

/obj/item/rogueweapon/spear/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/spear/lance/artifact
	name = "lance of Cynefrio"
	desc = "One of the alleged lost Regalia of Azuria. This lance is said to have belonged to Cynefrio, the Kin-Slayer who reigned only for one year, and is the very lance that skewered and killed his rival, Wulfric Eadring. Cynefrio himself did not live to enjoy his victory. Like the real historical article, it appears to have been mended by magic in the middle and the middle of its shaft runs red. But is it the authentic one?"
	force = 15 + ARTIFACT_1H_FORCE
	force_wielded = 20 + ARTIFACT_2H_FORCE
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_RED
	artifact_tag = ARTIFACT_TAG_REGALIA

/obj/item/rogueweapon/spear/lance/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/woodstaff/quarterstaff/gold/artifact
	name = "resplendent golden staff"
	desc = "A golden staff encrusted with motifs of Astrata and the sun. Upon closer examination, you can see a few scratched out words and an obscured face."
	max_integrity = 250 + ARTIFACT_2H_INTEGRITY
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_YELLOW
	artifact_tag = ARTIFACT_TAG_SACRED

/obj/item/rogueweapon/woodstaff/quarterstaff/gold/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/greatsword/elvish/artifact
	name = "Morvan's sword"
	desc = "An elvish curveblade with a form-fitted handle and exceptionally wicked sharp edge. Is this the rumored sword of Morvan, one of the lost twins of Rosawood?"
	force = 12 + ARTIFACT_1H_FORCE
	force_wielded = 30 + ARTIFACT_2H_FORCE
	max_blade_int = 300 + ARTIFACT_SHARPNESS
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_PURPLE

/obj/item/rogueweapon/greatsword/elvish/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/spear/keep_standard/artifact
	name = "War-Standard of Hael I"
	desc = "This pike, fashioned of blacksteel and engraved with runes in Old Psydonic, belonged to one of the bannermen of Hael I, the first Duke of the House of Karhart, the second noble house to rule over Azuria and the one to unite it with Heartfelt. The banner on it seems invincible and impossible to damage, and it glows with arcyne power greater than that of a regular ducal standard. For this reason it is not often brought out for war, for it does not represent the current Ducal house. But when war comes for Azuria, some will find it quite convenient to invoke the image of the great House of Karhart, unifier of Heartfelt and Azuria."
	resistance_flags = INDESTRUCTIBLE | FIRE_PROOF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_BLUE
	artifact_tag = ARTIFACT_TAG_REGALIA

/obj/item/rogueweapon/spear/keep_standard/artifact/Initialize(mapload)
	. = ..()
	lordcolor()

/obj/item/rogueweapon/spear/keep_standard/artifact/lordcolor(primary, secondary)
	..(CLOTHING_WHITE, CLOTHING_WHITE)

/obj/item/rogueweapon/spear/keep_standard/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/spear/trident/artifact
	name = "Aethelwine II's Fishing Trident"
	desc = "Aethelwine II had many hobbies besides conquest and women. One of which was fishing, which was taught to him by his concurrent bishop Alwyn the Hermit. To encourage the Duke to take more interest in fishing and managing natural resources of his realm, Alwyn blessed and presented as gift in 1076 a great fishing trident that can catch prized fishes easily. Unfortunately for Alwyn's plan, he died shortly after and Aethelwine II returned to womanizing instead of fishing. One can't help but wonder if Azuria's history would've changed if Aethelwine II was known as a fisher."
	fishing_skill_bonus = AETHELWINE_TRIDENT_FISHING_SKILL
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_TEAL
	artifact_tag = ARTIFACT_TAG_SACRED_REGALIA

/obj/item/rogueweapon/spear/trident/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/sword/long/lord
	name = "sword of the Mad Duke"
	force = 25 + ARTIFACT_1H_FORCE
	force_wielded = 30 + ARTIFACT_2H_FORCE
	max_integrity = 300
	max_blade_int = 320 + ARTIFACT_SHARPNESS
	wdefense = 4 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_RED
	no_loot_taint = TRUE

/obj/item/rogueweapon/sword/long/lord/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/greatsword/zhanmadao/artifact
	name = "Great Saigachopper"
	desc = "For why target the rider when you can chop their saiga in half, and then slay the knights with your friends?"
	force = 12 + ARTIFACT_1H_FORCE
	force_wielded = 30 + ARTIFACT_2H_FORCE
	max_blade_int = 300 + ARTIFACT_SHARPNESS
	wdefense = 5 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_RED

/obj/item/rogueweapon/greatsword/zhanmadao/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/greatsword/nodachi/artifact
	name = "Hi o Miyo"
	desc = "An exceptionally wicked, sharp nodachi. Its name means \"Look toward the Sun.\" For Astrata's order must be enforced with cold steel upon the wicked."
	force = 14 + ARTIFACT_1H_FORCE
	force_wielded = 35 + ARTIFACT_2H_FORCE
	max_blade_int = 240 + ARTIFACT_SHARPNESS
	wdefense = 4 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_YELLOW

/obj/item/rogueweapon/greatsword/nodachi/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/mace/goden/steel/kanabo/artifact
	name = "Onigiri"
	desc = "A massive, glowing kanabo able to crush a kouken's skull."
	force = 15 + ARTIFACT_1H_FORCE
	force_wielded = 35 + ARTIFACT_2H_FORCE
	max_integrity = 300 + ONIGIRI_INTEGRITY
	wdefense = 3 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_ORANGE

/obj/item/rogueweapon/mace/goden/steel/kanabo/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/spear/naginata/artifact
	name = "Hashimori"
	desc = "Said to be a replica of the naginata used by a legendary warrior-kouken, who held off ten Lingyuese rebels at a bridge to cover his lord's tactical withdrawal."
	force = 16 + ARTIFACT_1H_FORCE
	force_wielded = 30 + ARTIFACT_2H_FORCE
	max_blade_int = 220 + ARTIFACT_SHARPNESS
	max_integrity = 250 + ARTIFACT_2H_INTEGRITY
	wdefense = 5 + HASHIMORI_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_BLUE

/obj/item/rogueweapon/spear/naginata/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
