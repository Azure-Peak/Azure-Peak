// Threshers.
/obj/item/rogueweapon/thresher
	name = "thresher"
	desc = "A soilson's lyfeline, chiseled into a studded halflog that's tethered to a staff. It crushes produce into seeds, turns stalks into food, and melds the skulls of thieves into powdery debris."
	icon_state = "flail"
	force = 10
	force_wielded = 15
	possible_item_intents = list(MACE_STRIKE)
	gripped_intents = list(/datum/intent/flail/thresh, /datum/intent/flail/smash, MACE_STRIKE)
	icon = 'icons/roguetown/weapons/tools.dmi'
	item_state = "mace_greyscale"
	lefthand_file = 'icons/mob/inhands/weapons/melee_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/melee_righthand.dmi'
	sharpness = IS_BLUNT
	//dropshrink = 0.8
	slot_flags = ITEM_SLOT_BACK
	wlength = WLENGTH_NORMAL
	gripsprite = TRUE
	drop_sound = 'sound/foley/dropsound/wooden_drop.ogg'
	smeltresult = /obj/item/ingot/iron
	swingsound = BLUNTWOOSH_LARGE
	is_tool = TRUE

/obj/item/rogueweapon/thresher/get_mechanics_examine(mob/user)
	. = ..()
	. += span_notice("Left-click a piece of produce with the 'STRIKE' intent to mash it into seeds, which can be used to plant more crops.")
	. += span_notice("Left-click harvested stalks with the 'THRESH' intent to shuck them, turning them into piles of usable fibers, grains, oats, and rice.")

/obj/item/rogueweapon/thresher/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen") return list("shrink" = 0.7,"sx" = -9,"sy" = 0,"nx" = 10,"ny" = 1,"wx" = -5,"wy" = 0,"ex" = 2,"ey" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -15,"sturn" = 12,"wturn" = 0,"eturn" = 354,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded") return list("shrink" = 0.8,"sx" = 4,"sy" = -8,"nx" = -3,"ny" = -9,"wx" = -2,"wy" = -6,"ex" = 7,"ey" = -7,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = -6,"wturn" = 7,"eturn" = -21,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt") return list("shrink" = 0.7,"sx" = 5,"sy" = 2,"nx" = -1,"ny" = 2,"wx" = 0,"wy" = 4,"ex" = 1,"ey" = 3,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0,"northabove" = 1,"southabove" = 0,"eastabove" = 0,"westabove" = 0)

/datum/intent/flail/thresh
	name = "thresh"
	desc = "Throttle stalks into fiber-and-food with a swift blow."
	icon_state = "inthresh"
	chargetime = 0
	noaa = TRUE
	candodge = FALSE
	misscost = 0
	no_attack = TRUE

/obj/item/rogueweapon/afterattack(obj/target, mob/user, proximity)
	if(user.used_intent.type == /datum/intent/flail/thresh)
		if(isturf(target.loc))
			var/turf/T = target.loc
			var/found = FALSE
			for(var/obj/item/natural/chaff/C in T)
				found = TRUE
				C.thresh()
			if(found)
				playsound(loc,"plantcross", 100, FALSE)
				playsound(loc,"smashlimb", 50, FALSE)
				user.visible_message(span_notice("[user] threshes the stalks!"), \
									span_notice("I thresh the stalks."))
			return
	..()

/obj/item/rogueweapon/thresher/aalloy
	name = "decrepit thresher"
	desc = "A thresher of rotted metal; from when the wheat was plentiful, and when Man wasn't burdened with the weight of sin."
	force = 5
	force_wielded = 7
	icon_state = "athresh"
	smeltresult = /obj/item/ingot/aalloy
	color = "#bb9696"

/obj/item/rogueweapon/thresher/bronze
	name = "bronze thresher"
	desc = "Threshed stalks beget grains to eat, and stricken grains beget seeds to grow. This cycle, humble as it is, is the sole reason why Psydonia's many inhabitants still lyve todae."
	force = 15
	force_wielded = 20
	icon_state = "bronzethresh"
	smeltresult = /obj/item/ingot/bronze
	max_integrity = 300

/obj/item/rogueweapon/thresher/blacksteel
	name = "blacksteel thresher"
	desc = "Hard work is only 'hard work' if you don't have the right tool for the job."
	force = 20
	force_wielded = 25
	icon_state = "blacksteelthresh"
	smeltresult = /obj/item/ingot/blacksteel
	max_integrity = 500

// Sickles.
/obj/item/rogueweapon/sickle
	name = "sickle"
	desc = "Rusted blade, worn handle, symbol of toil."
	icon_state = "sickle"
	force = 10
	possible_item_intents = list(DAGGER_CUT)
	icon = 'icons/roguetown/weapons/tools.dmi'
	item_state = "crysknife"
	lefthand_file = 'icons/mob/inhands/weapons/swords_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/swords_righthand.dmi'
	sharpness = IS_SHARP
	//dropshrink = 0.8
	wlength = WLENGTH_SHORT
	slot_flags = ITEM_SLOT_HIP
	max_blade_int = 300
	smeltresult = /obj/item/ingot/iron
	is_tool = TRUE

/obj/item/rogueweapon/sickle/examine(mob/user)
	. = ..()
	. += span_notice("Left-click a crop, plant, or bushel of herbs to instantly harvest them. Lone herbs can be left-clicked again to turn them into fibers.")

/obj/item/rogueweapon/sickle/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen") return list("shrink" = 0.6,"sx" = -9,"sy" = 1,"nx" = 12,"ny" = 1,"wx" = -5,"wy" = 1,"ex" = 4,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("onbelt") return list("shrink" = 0.5,"sx" = -2,"sy" = -3,"nx" = 3,"ny" = -3,"wx" = -2,"wy" = -3,"ex" = 3,"ey" = -2,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/rogueweapon/sickle/aalloy
	name = "decrepit sickle"
	desc = "Her thought was simple; to separate the wheat from the chaff. By removing the limitations set upon one's spirit by lyfe, only then could divinity be obtained. She was correct - yet Her ascension had gone terribly awry, all-the-same."
	icon_state = "asickle"
	color = "#bb9696"
	smeltresult = /obj/item/ingot/aaslag

/obj/item/rogueweapon/sickle/bronze
	name = "bronze sickle"
	desc = "Wheat from the chaff, flesh from the bone. Carve a meal from the stalks, and cultivate your own kingdom upon the soil."
	force = 15
	icon_state = "bronzesickle"
	smeltresult = /obj/item/ingot/bronze
	max_integrity = 300

/obj/item/rogueweapon/sickle/copper
	name = "copper sickle"
	icon_state = "csickle"
	smeltresult = /obj/item/ingot/copper

/obj/item/rogueweapon/sickle/blacksteel
	name = "blacksteel sickle"
	desc = "The burden of a dae's farmstead, accomplished in mere seconds. Why don't they make more of these?"
	force = 20
	icon_state = "blacksteelsickle"
	smeltresult = /obj/item/ingot/blacksteel
	max_integrity = 450
	max_blade_int = 450

// Hoes.
/obj/item/rogueweapon/hoe
	force = 10
	force_wielded = 15
	possible_item_intents = list(/datum/intent/pick)
	gripped_intents = list(TILL_INTENT, /datum/intent/pick, SPEAR_BASH)
	name = "hoe"
	desc = "A humble tool for humble tillage. Would you be more concerned if it wasn't dirty and worn?"
	icon_state = "hoe"
	slot_flags = ITEM_SLOT_BACK
	icon = 'icons/roguetown/weapons/tools.dmi'
	item_state = "pitchfork"
	lefthand_file = 'icons/mob/inhands/weapons/polearms_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/polearms_righthand.dmi'
	sharpness = IS_BLUNT
	//dropshrink = 0.8
	wlength = WLENGTH_NORMAL
	drop_sound = 'sound/foley/dropsound/wooden_drop.ogg'
	smeltresult = /obj/item/ingot/iron
	hoe_damage = null //the durability damage received for every work cycle
	work_time = 3 SECONDS // the time it takes to make new soil or till soil
	is_tool = TRUE

/obj/item/rogueweapon/hoe/get_mechanics_examine(mob/user)
	. = ..()
	. += span_notice("Left-clicking a patch of dirt on the 'TILL' intent allows you to make a new plot, fit for planting-and-farming crops.")
	. += span_notice("Left-clicking a plot with crops already planted on it will attempt to remove any weeds present. A deweeded crop is a healthy crop!")

/obj/item/rogueweapon/hoe/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.7,
"sx" = -11,
"sy" = 1,
"nx" = 12,
"ny" = 0,
"wx" = -7,
"wy" = -0,
"ex" = 6,
"ey" = 3,
"northabove" = 0,
"southabove" = 1,
"eastabove" = 1,
"westabove" = 0,
"nturn" = -15,
"sturn" = 12,
"wturn" = 0,
"eturn" = 354,
"nflip" = 0,
"sflip" = 8,
"wflip" = 8,
"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.8,
"sx" = 4,
"sy" = -6,
"nx" = -8,
"ny" = -6,
"wx" = 2,
"wy" = -6,
"ex" = 5,
"ey" = -3,
"northabove" = 0,
"southabove" = 1,
"eastabove" = 1,
"westabove" = 1,
"nturn" = -40,
"sturn" = 40,
"wturn" = 60,
"eturn" = 25,
"nflip" = 8,
"sflip" = 0,
"wflip" = 0,
"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/rogueweapon/attack_turf(turf/T, mob/living/user)
	if(user.used_intent.type == /datum/intent/till)
		if(user.get_skill_level(/datum/skill/labor/farming) == SKILL_LEVEL_LEGENDARY) //check if the user has legendary farming skill
			work_time = 0.5 SECONDS //if legendary skill, do_afters take half a second instead of 3

		user.changeNext_move(CLICK_CD_INTENTCAP)
		if(istype(T, /turf/open/floor/rogue/grass) || istype(T, /turf/open/floor/rogue/grassred) || istype(T, /turf/open/floor/rogue/grassyel) || istype(T, /turf/open/floor/rogue/grasscold) || istype(T, /turf/open/floor/rogue/snow) || istype(T, /turf/open/floor/rogue/snowrough) || istype(T, /turf/open/floor/rogue/snowpatchy))
			playsound(T,'sound/items/dig_shovel.ogg', 100, TRUE)
			if (do_after(user, work_time, target = src))
				apply_farming_fatigue(user, 10)
				if(hoe_damage)
					to_chat(user,span_warning("[src] degrades."))
					src.take_damage(hoe_damage, BRUTE, "blunt")
				T.ChangeTurf(/turf/open/floor/rogue/dirt, flags = CHANGETURF_INHERIT_AIR)
				playsound(T,'sound/items/dig_shovel.ogg', 100, TRUE)
			return
		if(istype(T, /turf/open/floor/rogue/dirt))
			playsound(T,'sound/items/dig_shovel.ogg', 100, TRUE)
			if(do_after(user, work_time, target = src))
				playsound(T,'sound/items/dig_shovel.ogg', 100, TRUE)
				var/obj/structure/soil/soil = get_soil_on_turf(T)
				if(soil)
					soil.user_till_soil(user)
					if(hoe_damage)
						to_chat(user,span_warning("[src] degrades."))
						src.take_damage(hoe_damage, BRUTE, "blunt")
				else
					apply_farming_fatigue(user, 10)
					if(hoe_damage)
						to_chat(user,span_warning("[src] degrades."))
						src.take_damage(hoe_damage, BRUTE, "blunt")
					new /obj/structure/soil(T)
			return
	. = ..()

/datum/intent/reap
	name = "reap"
	desc = "Harvest ripe crops in a three-by-two area in front of you."
	icon_state = "inreap"
	chargetime = 0
	noaa = TRUE
	no_attack = TRUE
	candodge = FALSE
	canparry = FALSE
	misscost = 0

/datum/intent/till
	name = "hoe"
	desc = "Till dirt into soil, and tear weeds from crops with a swift motion."
	icon_state = "inhoe"
	chargetime = 0
	noaa = TRUE
	candodge = FALSE
	misscost = 0

/obj/item/rogueweapon/hoe/stone
	name = "stone hoe"
	desc = "A makeshift hoe made out of stone, aeons late to the art of cultivation."
	icon_state = "stonehoe"
	force = 7
	force_wielded = 12
	smeltresult = null
	anvilrepair = null
	max_integrity = 100
	hoe_damage = 25
	work_time = 15 SECONDS
	anvilrepair = /datum/skill/craft/crafting

/obj/item/rogueweapon/hoe/copper
	name = "copper hoe"
	icon_state = "choe"
	smeltresult = /obj/item/ingot/copper

/obj/item/rogueweapon/hoe/bronze
	name = "bronze hoe"
	desc = "Till the soil, so that it may receive your seed. Alongside the sickle and thresher, it forms the holy trinity of agriculturality. Don't ask about the pitchfork."
	force = 15
	force_wielded = 20
	icon_state = "bronzehoe"
	smeltresult = /obj/item/ingot/bronze
	max_integrity = 300

/obj/item/rogueweapon/hoe/aalloy
	name = "decrepit hoe"
	desc = "Food is what cultivates lyfe; and without lyfe, there would be nothing left. At least, that is what His children would want you to believe."
	icon_state = "ahoe"
	smeltresult = /obj/item/ingot/aalloy
	color = "#bb9696"

/obj/item/rogueweapon/hoe/blacksteel
	name = "blacksteel hoe"
	desc = "Wasting such valuable alloys on a dirty hoe? Shame, shame, shame! At least it can till the soil like a dagger-through-butter."
	force = 20
	force_wielded = 25
	icon_state = "blacksteelhoe"
	smeltresult = /obj/item/ingot/blacksteel
	max_integrity = 500

// Pitchforks.
/obj/item/rogueweapon/pitchfork
	name = "pitchfork"
	desc = "A thrice-pronged staff that scoops crops, nitesoil, and refuse without further dirtying one's hands. It pairs quite nicely with a lit torch, whenever the need to hunt vile creechers and lords arises."
	force = 10
	force_wielded = 15
	possible_item_intents = list(SPEAR_BASH)
	gripped_intents = list(DUMP_INTENT, SPEAR_BASH, SPEAR_THRUST)
	icon_state = "pitchfork"
	icon = 'icons/roguetown/weapons/tools.dmi'
	item_state = "pitchfork"
	lefthand_file = 'icons/mob/inhands/weapons/polearms_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/polearms_righthand.dmi'
	sharpness = IS_BLUNT
	associated_skill = /datum/skill/combat/polearms
	//dropshrink = 0.8
	wlength = WLENGTH_GREAT
	var/list/forked = list()
	slot_flags = ITEM_SLOT_BACK
	drop_sound = 'sound/foley/dropsound/wooden_drop.ogg'
	smeltresult = /obj/item/ingot/iron
	is_tool = TRUE

/obj/item/rogueweapon/pitchfork/get_mechanics_examine(mob/user)
	. = ..()
	. += span_notice("Right-click a composter to flip it around. This helps to accelerate the transformation of compost into fertilizer, which can be used to improve the health of many crops.")
	. += span_notice("Left-click with the 'SCOOP' intent selected to gather stalks. A single pitchfork can hold up to nineteen pieces of such at any given time.")
	. += span_notice("Once gathered, left-clicking an adjacent tile or unwielding the pitchfork will dump all gathered stalks out onto it.")

/obj/item/rogueweapon/pitchfork/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen") return list("shrink" = 0.7,"sx" = -9,"sy" = 2,"nx" = 10,"ny" = 2,"wx" = -6,"wy" = 1,"ex" = 3,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -15,"sturn" = 12,"wturn" = 0,"eturn" = 354,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded") return list("shrink" = 0.8,"sx" = 7,"sy" = -3,"nx" = -6,"ny" = -2,"wx" = -3,"wy" = -2,"ex" = 7,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 39,"wturn" = -35,"eturn" = 27,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onback") return list("shrink" = 0.7,"sx" = 1,"sy" = 3,"nx" = -1,"ny" = 3,"wx" = 4,"wy" = 3,"ex" = -3,"ey" = 3,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 8,"sflip" = 0,"wflip" = 0,"eflip" = 8,"northabove" = 1,"southabove" = 0,"eastabove" = 0,"westabove" = 0)

/datum/intent/pforkdump
	name = "scoop"
	desc = "Gather stalks, compost, and other refuse without needing to get your hands dirty."
	icon_state = "inscoop"
	chargetime = 0
	noaa = TRUE
	candodge = FALSE
	misscost = 0
	no_attack = TRUE

/obj/item/rogueweapon/pitchfork/afterattack(obj/target, mob/user, proximity)
	if((!proximity) || (!wielded))
		return ..()

	if(isopenturf(target))
		if(forked.len)
			for(var/obj/item/I in forked)
				I.forceMove(target)
				forked -= I
			to_chat(user, span_warning("I dump the stalks."))
		update_icon()
		return
	..()

/obj/item/rogueweapon/pitchfork/ungrip(mob/living/carbon/user, show_message = TRUE)
	if(forked.len)
		var/turf/T = get_turf(user)
		for(var/obj/item/I in forked)
			I.forceMove(T)
			forked -= I
		update_icon()
	..()

/obj/item/rogueweapon/pitchfork/update_icon()
	if(forked.len)
		icon_state = "[initial(icon_state)]stuff"
	else
		icon_state = initial(icon_state)
	..()

/*
//make this attack_turf instead
/obj/item/rogueweapon/hoe/afterattack(obj/target, mob/user, proximity)
	if((!proximity) || (!wielded))
		return ..()

	if(istype(target, /turf/open/floor/rogue/dirt))
		var/obj/machinery/crop/R = locate() in target
		if(R)
			to_chat(user,span_warning("There's already a mound here."))
			return
		if(prob(10)) //ROGTODO make this farming skill based maybe a stat too
			user.visible_message(span_notice("[user] tills the soil!"), \
								span_notice("I till the soil."))
			new /obj/machinery/crop(target)
		else
			to_chat(user,span_warning("I till the soil."))
		return
	..()
*/


/obj/item/rogueweapon/pitchfork/copper
	name = "copper pitchfork"
	icon_state = "cpitchfork"
	smeltresult = /obj/item/ingot/copper

/obj/item/rogueweapon/pitchfork/bronze
	name = "bronze pitchfork"
	desc = "'Ah, there you are! I tell you, the others simply do not appreciate the labors I pull to keep their hands clean. I'd like to see a hoe try to scoop a whole cart's worth of wheat on its own - see how that fares!'"
	icon_state = "bronzepitchfork"
	force = 15
	force_wielded = 20
	smeltresult = /obj/item/ingot/bronze
	max_integrity = 300

/obj/item/rogueweapon/pitchfork/aalloy
	name = "decrepit pitchfork"
	desc = "Do not fault the layman for fearing Her disciples, nor for driving them out of the villages with pitchforks-and-torches. They, too, will come to see the blessings of Zizo, all in due tyme."
	icon_state = "apitchfork"
	smeltresult = /obj/item/ingot/aalloy
	color = "#bb9696"

/obj/item/rogueweapon/pitchfork/blacksteel
	name = "blacksteel pitchfork"
	desc = "You're either the richest peasant in all of Psydonia, or the poorest noble."
	icon_state = "blacksteelpitchfork"
	force = 20
	force_wielded = 25
	smeltresult = /obj/item/ingot/blacksteel
	max_integrity = 500

// Scythes.
/obj/item/rogueweapon/scythe
	name = "scythe"
	desc = "The bane of fields, the trimmer of grass, the harvester of wheat, and - depending on who you ask - the shepherd of souls to the afterlyfe."
	icon_state = "peasantscythe"
	icon = 'icons/roguetown/weapons/polearms64.dmi'
	force = 15
	force_wielded = 25
	possible_item_intents = list(SPEAR_BASH)
	gripped_intents = list(
		/datum/intent/spear/cut/scythe,
		SPEAR_BASH,
		MACE_STRIKE,
		/datum/intent/reap,
	)
	pixel_y = -16
	pixel_x = -16
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	bigboy = TRUE
	gripsprite = TRUE
	wlength = WLENGTH_GREAT
	w_class = WEIGHT_CLASS_BULKY
	minstr = 8
	max_blade_int = 120
	anvilrepair = /datum/skill/craft/carpentry
	smeltresult = /obj/item/rogueore/coal
	associated_skill = /datum/skill/labor/farming
	walking_stick = TRUE
	wdefense = 6
	thrown_bclass = BCLASS_BLUNT
	throwforce = 10
	resistance_flags = FLAMMABLE

/obj/item/rogueweapon/scythe/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.7,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.7,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)


/obj/item/rogueweapon/scythe/pre_attack(atom/target, mob/living/user, params)
	if(..())
		return TRUE
	if(!istype(user.used_intent, /datum/intent/reap))
		return FALSE
	if(wielded && (isturf(target) || istype(target, /obj/structure/soil)))
		reap_area(user, get_turf(target))
	return TRUE

/obj/item/rogueweapon/scythe/proc/reap_area(mob/living/user, turf/center)
	var/turf/origin = user.loc
	if(!isturf(origin) || !center || center == origin || !origin.Adjacent(center))
		return

	var/direction = telegraph_cardinal(get_dir(origin, center))
	var/side = turn(direction, 90)
	var/reap_time = get_farming_do_time(user, 1.5 SECONDS)
	user.changeNext_move(CLICK_CD_MELEE)
	if(!do_after(user, reap_time, target = center))
		return
	if(user.loc != origin || !wielded || user.incapacitated())
		return
	if(user.get_active_held_item() != src)
		return

	playsound(user, pick(BLADEWOOSH_LARGE), 100, FALSE)
	var/reaped = FALSE
	var/list/rows = list(center, get_step(center, direction))
	for(var/turf/row in rows)
		var/list/tiles = list(row, get_step(row, side), get_step(row, turn(side, 180)))
		for(var/turf/tile in tiles)
			if(tile == origin || !reap_path_clear(origin, tile))
				continue
			var/obj/structure/soil/soil = get_soil_on_turf(tile)
			if(!soil?.plant || !soil.produce_ready || soil.plant_dead)
				continue
			soil.user_harvests(user)
			reaped = TRUE
	if(reaped)
		playsound(center, 'sound/items/seed.ogg', 100, FALSE)
	else
		to_chat(user, span_warning("There is nothing to harvest!"))

/obj/item/rogueweapon/scythe/proc/reap_path_clear(turf/origin, turf/destination)
	var/turf/previous = origin
	for(var/turf/step in get_line(origin, destination))
		if(step == origin)
			continue
		if(step.is_blocked_turf(exclude_mobs = TRUE) || !previous.Adjacent(step))
			return FALSE
		previous = step
	return previous == destination


/datum/intent/reap
	name = "reap"
	desc = "Harvest ripe crops in a three-by-two area in front of you."
	icon_state = "inreap"
	chargetime = 0
	noaa = TRUE
	no_attack = TRUE
	candodge = FALSE
	canparry = FALSE
	misscost = 0

/obj/item/rogueweapon/scythe/militia
	desc = "The bane of fields, the trimmer of grass, the harvester of wheat, and - depending on who you ask - the shepherd of souls to the afterlyfe. This one has been reinforced."
	name = "militia scythe"
	smeltresult = /obj/item/ingot/iron
	force = 18
	force_wielded = 28

/obj/item/rogueweapon/scythe/silver
	name = "silver scythe"
	is_silver = TRUE
	desc = "The bane of fields, the trimmer of grass, the harvester of wheat, and - depending on who you ask - the shepherd of souls to the afterlyfe. This one is made of silver."
	icon_state = "silverpeasantscythe"
	smeltresult = /obj/item/ingot/silver

/obj/item/rogueweapon/scythe/silver/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_NONE,\
		silver_type = SILVER_TENNITE\
	)
