//axe objs ฅ^•ﻌ•^ฅ

// Axes.
	// Half-and-a-hander tools that excel in cutting, chopping, thwacking and hacking.
/obj/item/rogueweapon/stoneaxe
	name = "stone axe"
	desc = "A rough stone axe, fashioned from a wooden staff and a sharpened hunk of flint. It feels poorly balanced in your hands."
	icon_state = "stoneaxe"
	icon = 'icons/roguetown/weapons/melee/axes32.dmi'
	item_state = "axe"
	slot_flags = ITEM_SLOT_HIP | ITEM_SLOT_BACK
	force = 18
	force_wielded = 20
	possible_item_intents = list(/datum/intent/axe/chop/stone)
	lefthand_file = 'icons/mob/inhands/weapons/rogue_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/rogue_righthand.dmi'
	parrysound = list('sound/combat/parry/wood/parrywood (1).ogg', 'sound/combat/parry/wood/parrywood (2).ogg', 'sound/combat/parry/wood/parrywood (3).ogg')
	swingsound = BLADEWOOSH_MED
	associated_skill = /datum/skill/combat/axes
	max_blade_int = 100
	minstr = 8
	wdefense = 1
	w_class = WEIGHT_CLASS_BULKY
	wlength = WLENGTH_SHORT
	pickup_sound = 'sound/foley/equip/rummaging-03.ogg'
	gripped_intents = list(/datum/intent/axe/chop/stone)
	resistance_flags = FLAMMABLE
	special = /datum/special_intent/axe_swing
	anvilrepair = /datum/skill/craft/crafting

/obj/item/rogueweapon/stoneaxe/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -11,"sy" = -8,"nx" = 12,"ny" = -8,"wx" = -5,"wy" = -8,"ex" = 6,"ey" = -8,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 90,"sturn" = -90,"wturn" = -90,"eturn" = 90,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.7,"sx" = 5,"sy" = -4,"nx" = -5,"ny" = -4,"wx" = -5,"wy" = -3,"ex" = 7,"ey" = -4,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -45,"sturn" = 45,"wturn" = -45,"eturn" = 45,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.5,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)
	return ..()

/obj/item/rogueweapon/stoneaxe/boneaxe
	name = "bone axe"
	desc = "A crude tool, hewn from cruder marrow under what must've been the crudest circumstances."
	icon_state = "boneaxe"
	slot_flags = ITEM_SLOT_HIP | ITEM_SLOT_BACK
	force = 18
	force_wielded = 22
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop)
	lefthand_file = 'icons/mob/inhands/weapons/rogue_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/rogue_righthand.dmi'
	parrysound = list('sound/combat/parry/wood/parrywood (1).ogg', 'sound/combat/parry/wood/parrywood (2).ogg', 'sound/combat/parry/wood/parrywood (3).ogg')
	swingsound = BLADEWOOSH_MED
	associated_skill = /datum/skill/combat/axes
	max_blade_int = 100
	minstr = 8
	wdefense = 1
	w_class = WEIGHT_CLASS_BULKY
	wlength = WLENGTH_SHORT
	pickup_sound = 'sound/foley/equip/rummaging-03.ogg'
	gripped_intents = list(/datum/intent/axe/cut,/datum/intent/axe/chop)
	resistance_flags = FLAMMABLE
	anvilrepair = /datum/skill/craft/weaponsmithing
	materia = list(/datum/materia_aspect/tool, /datum/materia_aspect/death)

/obj/item/rogueweapon/stoneaxe/woodcut
	name = "iron axe"
	desc = "It carves, it chops, and it cleaves without compromise; what more could you truly ask for?"
	icon_state = "axe"
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/bash)
	gripped_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/bash)
	force = 20
	force_wielded = 26
	max_blade_int = 400
	smeltresult = /obj/item/ingot/iron
	wdefense = 2
	is_tool = TRUE // set here to exclude battleaxes and such
	anvilrepair = /datum/skill/craft/weaponsmithing

/obj/item/rogueweapon/stoneaxe/woodcut/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.5,"sx" = -9,"sy" = -8,"nx" = 9,"ny" = -7,"wx" = -7,"wy" = -8,"ex" = 3,"ey" = -8,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 90,"sturn" = -90,"wturn" = -90,"eturn" = 90,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.7,"sx" = 4,"sy" = -4,"nx" = -6,"ny" = -3,"wx" = -4,"wy" = -4,"ex" = 4,"ey" = -3,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -44,"sturn" = 45,"wturn" = -33,"eturn" = 33,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/rogueweapon/stoneaxe/woodcut/cleric
	name = "anointed war axe"
	icon_state = "crusaderaxe"
	desc = "A crusader's axe, adorned with a blade of cold iron and blessed to smite evil. Though this blessed alloy lacks the strength to \
	sunder those who bear greater curses, it nevertheless channels enough power to dispel the lesser curses of mindless fiends-and-foes."
	force = 25
	force_wielded = 27
	max_blade_int = 450 //+50
	max_integrity = 300 //+50
	wdefense = 5
	smeltresult = /obj/item/ingot/iron
	is_even_lesser_silver = TRUE // adv paladin exclusive weapon, works like unblessed silver but only in pve

/obj/item/rogueweapon/stoneaxe/woodcut/troll
	name = "crude heavy axe"
	desc = "An axe clearly made for some large creecher. Though crude and imbalanced, the massive stone axhead is more-than-capable of splitting \
	steel in twain. </br>'Ah, the great communicator! Allow me to communicate my desire to have your mammons!'"
	icon_state = "trollaxe"
	wbalance = WBALANCE_HEAVY
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/bash)
	gripped_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/bash/battle)
	force = 25
	force_wielded = 30					//Basically a slight better steel cutting axe.
	max_integrity = 150					//50% less than normal axe
	max_blade_int = 333
	minstr = 13							//Heavy, but still good.
	wdefense = 3						//Slightly better than norm, has 6 defense 2 handing it.
	minstr_req = TRUE

/obj/item/rogueweapon/stoneaxe/woodcut/woodcutter
	name = "woodcutter's handaxe"
	icon_state = "axeclassic"
	desc = "A short-handled axe with a carved grip, made of high quality wood. Perfect for the discerning carpenter."
	max_integrity = 275

/obj/item/rogueweapon/stoneaxe/woodcut/steel
	name = "steel axe"
	icon_state = "saxe"
	desc = "'It carves, it chops, and it cleaves without compromise; what more could you truly ask for?' </br>Evidently, no one answered this question with 'a steel axhead' until now."
	force = 26
	force_wielded = 28
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/bash)
	gripped_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/bash) //Slight upgrade - you can deliver harder strikes when wielding the Steel Axe in both hands.
	max_blade_int = 500
	smeltresult = /obj/item/ingot/steel
	wdefense = 3

/obj/item/rogueweapon/stoneaxe/woodcut/steel/decorated
	name = "decorated axe"
	icon_state = "nsapo"
	desc = "Traditionally referred to as a 'nsapo', this beautifully decorated axe traces its roots back to the earliest daes of Psydonian \
	civilization. Such makes it a favorite amongst the nobility of both Naledi and Ranenshen."
	max_integrity = 300
	smeltresult = /obj/item/ingot/gold
	wdefense = 5
	no_loot_taint = TRUE

/obj/item/rogueweapon/stoneaxe/woodcut/steel/woodcutter
	name = "woodcutter's axe"
	icon = 'icons/roguetown/weapons/melee/axes64.dmi'
	icon_state = "woodcutter"
	desc = "A long-handled axe with a carved grip, made of high quality wood. Perfect for those in the lumber trade."
	max_integrity = 300		//100 higher than normal; basically it's main difference.
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/bash)
	gripped_intents = list(/datum/intent/axe/cut/long, /datum/intent/axe/chop/long, /datum/intent/axe/bash)
	wlength = WLENGTH_LONG
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK		//Needs to go on back.
	pixel_y = -16
	pixel_x = -16
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	bigboy = TRUE
	is_tool = TRUE

/obj/item/rogueweapon/stoneaxe/woodcut/steel/graggar
	name = "vicious tomahawk"
	icon_state = "graggartomahawk"
	desc = "A handaxe of greater stature, intricately decorated with the Sinistar's heraldry. Worshippers wield it to strengthen their soul's connection \
	to the force of violence; a blessing, before they pursue the most dangerous game of all."
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/bash, /datum/intent/axe/thrust)
	force = 30
	wdefense = 5
	smeltresult = /obj/item/ingot/component/graggar
	special = /datum/special_intent/axe_swing/graggarite
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/rogueweapon/stoneaxe/woodcut/steel/graggar/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_HORDE, "AXE", "RENDERED ASUNDER")

/obj/item/rogueweapon/stoneaxe/woodcut/steel/graggar/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_GRAGGAR_WEAPON))

/obj/item/rogueweapon/stoneaxe/woodcut/steel/paaxe
	name = "ancient axe"
	desc = "A hatchet of polished gilbranze. Vheslyn molested the hearts of Man with sin - of greed towards the better offerings, and of lust for His divinity. With \
	a single blow, blood gouted from bone and seeped into the soil; the first murder."
	icon_state = "ahandaxe"
	smeltresult = /obj/item/ingot/aaslag

/obj/item/rogueweapon/stoneaxe/woodcut/aaxe
	name = "decrepit axe"
	desc = "A hatchet of rotted metal. It reigns from a tyme before the Comet Syon's impact; when Man wrought metal not to spill blood, but to better shape the world in His image."
	icon_state = "ahandaxe"
	force = 17
	force_wielded = 20
	max_integrity = 180
	blade_dulling = DULLING_SHAFT_CONJURED
	color = "#bb9696"
	smeltresult = /obj/item/ingot/aaslag
	anvilrepair = null

/obj/item/rogueweapon/stoneaxe/woodcut/pick
	name = "Pulaski axe"
	desc = "An odd mix of a pickaxe front and a hatchet blade back, capable of being switched between."
	icon_state = "paxe"
	possible_item_intents = list(/datum/intent/axe/cut,/datum/intent/axe/chop, /datum/intent/mace/warhammer/pick, /datum/intent/axe/bash)
	gripped_intents = list(/datum/intent/axe/cut,/datum/intent/axe/chop, /datum/intent/mace/warhammer/pick, /datum/intent/axe/bash)
	smeltresult = /obj/item/ingot/steel
	wlength = WLENGTH_NORMAL
	toolspeed = 2

/obj/item/rogueweapon/stoneaxe/woodcut/wardenpick
	name = "warden's axe"
	desc = "A multi-use axe smithed by the Wardens since time immemorial for both its use as a tool and a weapon."
	icon_state = "wardenpax"
	force = 22
	force_wielded = 28
	possible_item_intents = list(/datum/intent/axe/cut,/datum/intent/axe/chop, /datum/intent/mace/warhammer/pick, /datum/intent/axe/bash)
	gripped_intents = list(/datum/intent/axe/cut,/datum/intent/axe/chop, /datum/intent/mace/warhammer/pick, /datum/intent/axe/bash)
	smeltresult = /obj/item/ingot/steel
	wlength = WLENGTH_NORMAL
	toolspeed = 2

/obj/item/rogueweapon/stoneaxe/woodcut/bronze
	name = "bronze axe"
	icon_state = "bronzeaxe"
	desc = "An antiquital handstaff, fitted with a bronze axhead. Such a tool once allowed humenity to carve civilization out of Psydonia's wildernesses; now, it's a rare \
	sight beyond the Deadland's nomadic barbarian-tribes."
	force = 23 //Basic balance idea. Damage's between iron and steel, but with a sharper edge than steel. Probably not historically accurate, but we're here to have fun.
	force_wielded = 27
	max_blade_int = 550
	smeltresult = /obj/item/ingot/bronze
	wdefense = 2
	armor_penetration = PEN_LIGHT //In-between a hurblat and hatchet. Far harder to reproduce.
	throwforce = 32
	throw_speed = 6
	embedding = list("embedded_pain_multiplier" = 4, "embed_chance" = 33, "embedded_fall_chance" = 2)

// Hatchets.
	// One-handed variant of the Axe that's much more compact and - in the case of Tomahawks - capable of heavy throwing damage.
/obj/item/rogueweapon/stoneaxe/handaxe
	name = "hatchet"
	desc = "For those who seek to be a little more discrete with their carving, chopping, and cleaving."
	force = 19
	possible_item_intents = list(/datum/intent/axe/cut/handaxe, /datum/intent/axe/chop)
	gripped_intents = null
	icon_state = "hatchet"
	minstr = 1
	max_blade_int = 350
	max_integrity = 175 //A little crappier than the Decrepit variant.
	smeltresult = /obj/item/ingot/iron
	gripped_intents = null
	wdefense = 2
	throwforce = 25 //You ever had an axe thrown at you?
	embedding = list("embedded_pain_multiplier" = 6, "embed_chance" = 30, "embedded_fall_chance" = 50) //Lesser variant of the Hurlbat's dedicated power.
	wlength = WLENGTH_SHORT
	w_class = WEIGHT_CLASS_SMALL
	wbalance = WBALANCE_SWIFT
	grid_height = 96 //Can be stowed in the belt as a larger - if slightly more intimidating - counterpart to the Hunting Knife.
	grid_width = 32
	throw_speed = 3
	armor_penetration = PEN_LIGHT
	is_tool = TRUE
	anvilrepair = /datum/skill/craft/weaponsmithing
	special = /datum/special_intent/hatchet_twirl

/obj/item/rogueweapon/stoneaxe/handaxe/copper
	name = "copper hatchet"
	desc = "A handheld cleaver with a copper axhead. Flecklets of green cling to its flake-touched edge."
	max_integrity = 100
	force = 13
	icon_state = "chatchet"
	smeltresult = /obj/item/ingot/copper
	throwforce = 20 //You ever had an axe thrown at you?
	throw_speed = 3
	armor_penetration = PEN_LIGHT

/obj/item/rogueweapon/stoneaxe/handaxe/silver
	name = "silver tomahawk"
	desc = "Once, a ceremonial rendition of the handaxes that Psydonia's ancestors built the first civilizations \
	with. Now, an uncommon - but very much lethal - alternative to the tossblade, well-weighted for slashing and throwing."
	icon_state = "tomahawk_silver"
	throwforce = 30
	thrown_damage_flag = "piercing"
	smeltresult = /obj/item/ingot/silver
	is_tool = FALSE
	is_silver = TRUE
	resistance_flags = FIRE_PROOF

/obj/item/rogueweapon/stoneaxe/handaxe/silver/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_NONE,\
		silver_type = SILVER_TENNITE\
	)

/obj/item/rogueweapon/stoneaxe/handaxe/silver/psy
	name = "psydonic tomahawk"
	desc = "'History prefers legends to men. It prefers nobility to brutality, soaring speeches to \
	quiet deeds. History remembers the battle, but forgets the blood. However history remembers me, \
	if it remembers me at all, shall only be a fraction of the truth.'"
	icon_state = "tomahawk_silver"
	smeltresult = /obj/item/ingot/silverblessed

/obj/item/rogueweapon/stoneaxe/handaxe/silver/psy/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_NONE,\
		silver_type = SILVER_PSYDONIAN\
	)

/obj/item/rogueweapon/stoneaxe/handaxe/silver/psy/preblessed/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_PSYDONIAN,\
		silver_type = SILVER_PSYDONIAN\
	)

// Hurlbats.
	// Hatchets that're completely focused on dealing heavy armor-penetrating throwing damage. Because tossblades are *so* last season.
/obj/item/rogueweapon/stoneaxe/hurlbat
	name = "hurlbat"
	desc = "With the sleek, lightweight design of a tossblade, and the stopping power of a battleaxe, the hurlbat's tricky design allows it to strike its targets with deadly efficiency. Although its historic origin is disputed, it is often-seen amongst Varangian Bounty-Hunters and ruthless Steppesmen."
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_MOUTH
	wlength = WLENGTH_SHORT
	w_class = WEIGHT_CLASS_SMALL
	wbalance = WBALANCE_SWIFT
	minstr = 13 //Better hit those weights or go back to tossblades chuddy!
	anvilrepair = /datum/skill/craft/weaponsmithing
	smeltresult = /obj/item/ingot/steel
	grid_height = 64
	grid_width = 32
	force = 20
	throwforce = 32 //You ever had an axe thrown at you?
	throw_speed = 6 //Batarangs, baby.
	max_integrity = 50 //Brittle design, hits hard, breaks quickly.
	armor_penetration = PEN_MEDIUM //On-par with steel tossblades.
	wdefense = 1
	icon_state = "hurlbat"
	embedding = list("embedded_pain_multiplier" = 6, "embed_chance" = 50, "embedded_fall_chance" = 30) //high chance at embed, high chance to fall out on its own.
	possible_item_intents = list(/datum/intent/axe/chop/stone)
	gripped_intents = null
	special = null
	thrown_damage_flag = "piercing"		//Checks piercing type like an arrow.
	anvilrepair = /datum/skill/craft/weaponsmithing

/obj/item/rogueweapon/stoneaxe/hurlbat/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.5,"sx" = -10,"sy" = -6,"nx" = 11,"ny" = -3,"wx" = -4,"wy" = -3,"ex" = 5,"ey" = -6,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/rogueweapon/stoneaxe/hurlbat/blacksteel
	name = "blacksteel hurlbat"
	desc = "A magnificent throwing axe of blacksteel, weighted to penetrate most cuirasses with a single well-aimed toss."
	smeltresult = /obj/item/ingot/blacksteel
	icon_state = "bs_hurlbat"
	armor_penetration = PEN_HEAVY //+I PEN,
	possible_item_intents = list(/datum/intent/axe/chop)
	force = 24
	throwforce = 40
	max_integrity = 80 //A little less fragile!
	max_blade_int = 150 //Sharp!
	resistance_flags = FIRE_PROOF

// Battle Axes.
	// Two-handed variant of the Axe with better combat-related statistics. Uniquely has the 'HACK' intent, which (alongside the Rapier's 'LUNGE' intent) has total armor penetration.
/obj/item/rogueweapon/stoneaxe/battle
	name = "battle axe"
	desc = "A steel cleaver with a studded handle and twin-spiked axhead, purpose-made to part limbs from laymen. Its wicked edge glimmers with a razor-sharp twang, yearning for war."
	icon_state = "battleaxe"
	force = 25
	force_wielded = 30
	wlength = WLENGTH_LONG		//It's a big battle-axe.
	max_blade_int = 300
	smeltresult = /obj/item/ingot/steel
	smelt_bar_num = 2
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/bash/battle)
	gripped_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/chop/heavy, /datum/intent/axe/bash/battle)
	minstr = 9
	wdefense = 4
	anvilrepair = /datum/skill/craft/weaponsmithing

/obj/item/rogueweapon/stoneaxe/battle/abyssoraxe
	name = "Tidecleaver"
	desc = "An axe made in image and inspiration of the rumored Tidecleaver, an axe capable of parting the ocean itself. The steel hums the crash of waves."
	icon_state = "abyssoraxe"
	icon = 'icons/roguetown/weapons/melee/axes32.dmi'
	max_integrity = 400 // higher int than usual
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/mace/warhammer/pick, /datum/intent/axe/bash/battle)
	gripped_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/mace/warhammer/pick, /datum/intent/axe/bash/battle)

/obj/item/rogueweapon/stoneaxe/woodcut/bronzebattleaxe
	name = "bronze war axe"
	icon_state = "bronzebattleaxe"
	desc = "An antiquital handstaff, fitted with a thrice-wedged bronze axhead. The unique design of its edge, similar to the khopesh, ensures that each \
	swing properly ferries all of its wielder's strength into its destination."
	force = 23 // Similar presentation to a battle axe, albeit without the durability or full damage.
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/bash)
	gripped_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/bash/battle)
	force_wielded = 27
	max_blade_int = 500
	smeltresult = /obj/item/ingot/bronze
	minstr = 8
	wdefense = 4
	armor_penetration = PEN_LIGHT //In-between a hurblat and hatchet. Far harder to reproduce.
	throwforce = 32
	throw_speed = 6
	embedding = list("embedded_pain_multiplier" = 4, "embed_chance" = 33, "embedded_fall_chance" = 2)

/obj/item/rogueweapon/stoneaxe/battle/silver
	name = "silver war axe"
	desc = "A hefty battle axe, fashioned from pure silver. Even with a one-handed grasp, an efforted swing carries enough momentum to cleave through maille-and-flesh alike."
	icon_state = "silveraxe"
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/chop/heavy, /datum/intent/axe/bash/battle)
	smeltresult = /obj/item/ingot/silver
	is_silver = TRUE
	resistance_flags = FIRE_PROOF

/obj/item/rogueweapon/stoneaxe/battle/silver/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_NONE,\
		silver_type = SILVER_TENNITE\
	)

/obj/item/rogueweapon/stoneaxe/battle/silver/psy
	name = "psydonic war axe"
	desc = "An ornate battle axe, plated in a ceremonial veneer of silver. Even with a one-handed grasp, an efforted swing carries enough momentum to cleave through maille-and-flesh alike. </br>The premiere instigator of conflict against elven attachees."
	icon_state = "psyaxe"
	smeltresult = /obj/item/ingot/silverblessed

/obj/item/rogueweapon/stoneaxe/battle/silver/psy/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_NONE,\
		silver_type = SILVER_PSYDONIAN\
	)

/obj/item/rogueweapon/stoneaxe/battle/silver/psy/preblessed/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_PSYDONIAN,\
		silver_type = SILVER_PSYDONIAN\
	)

/obj/item/rogueweapon/stoneaxe/battle/steppesman
	name = "aavnic valaška"
	desc = "A steel axe of Aavnic make that combines a deadly weapon with a walking stick - hence its pointed end. It has a flat head that \
	fits the hand comfortably, and it's usable for chopping and smashing. You could probably stab someone if you tried really hard."
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/mace/smash)
	gripped_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/mace/smash, /datum/intent/axe/bash/battle)
	force_wielded = 25	//No damage changes for wielded/unwielded
	icon_state = "valaska"
	walking_stick = TRUE

/obj/item/rogueweapon/stoneaxe/battle/steppesman/chupa
	name = "aavnic ćiupaga"
	desc = "A steel axe of Aavnic make that combines a deadly weapon with a walking stick - hence its pointed end. It has a flat head that \
	fits the hand comfortably, and it's usable for chopping and smashing. It can hook an opponent's weapon in a pinch. It carries the colours of Szöréndnížina."
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/cut/lunge, /datum/intent/sword/disarm)
	gripped_intents = list(/datum/intent/axe/cut ,/datum/intent/axe/chop, /datum/intent/mace/smash)
	force = 22
	force_wielded = 25
	icon_state = "ciupaga"
	pixel_y = -10
	pixel_x = 0
	icon = 'icons/roguetown/weapons/melee/axes64.dmi'
	inhand_x_dimension = 64
	inhand_y_dimension = 64

/obj/item/rogueweapon/stoneaxe/battle/holyseeaxe
	name = "holy see axe"
	desc = "A blessed axe, wielded by the Holy See's crusaders to keep the forces of evil at bay, \
			it is oft rumored these axes are commonplace amongst the greater crusades of the See against \
			Heathenry and Heretic alyke, often used to tear down walls and fortifications that heretics hide within, \
			a ceremonial manifestation of Malum's destruction and Astrata's all-reaching grasp of authority."
	icon_state = "churchaxe"
	wdefense = 5
	max_blade_int = 260
	max_integrity = 150

/obj/item/rogueweapon/stoneaxe/battle/blacksteel
	name = "blacksteel axe"
	desc = "A magnificent battle axe of blacksteel, fitted to counter both unarmored assailants and heavy infantry. The edge might be fluted with nobler alloys, but it is no less wicked when introduced to maille-and-bone."
	icon_state = "bs_axe"
	force = 30
	force_wielded = 35
	smeltresult = /obj/item/ingot/blacksteel
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/bash/battle, /datum/intent/axe/thrust)
	wdefense_wbonus = 4 //Increased defense when wielded.
	max_blade_int = 500 //Sharper than sharp.
	resistance_flags = FIRE_PROOF

// Poleaxes.
	// An in-between for Greataxes and Battle Axes, with the added benefit of having polearm-styled thrusting and striking intents.
/obj/item/rogueweapon/greataxe/steel/knight
	name = "poleaxe"
	desc = "A poleaxe, fitted with a reinforced shaft and a beaked axhead of steel. It is the ultimate weapon for a well-seasoned knight, capable of \
	humbling any foe that may assail their presence. </br>'Away with you, vile beggar!'"
	icon_state = "steelpoleaxe"
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/mace/strike)
	gripped_intents = list(/datum/intent/axe/cut/long, /datum/intent/axe/chop/long, /datum/intent/mace/strike/poleaxe, /datum/intent/spear/thrust/militia)
	special = /datum/special_intent/side_sweep
	max_blade_int = 300

/obj/item/rogueweapon/greataxe/steel/knight/attackby(obj/item/W, mob/living/user, params)
	..()
	if(istype(W, /obj/item/natural/cloth) && !detail_tag)
		var/choice = tgui_input_list(user, "Choose a color.", "Banner", COLOR_MAP)
		user.visible_message(span_warning("[user] adds a banner to [src]."))
		user.transferItemToLoc(W, src, FALSE, FALSE)
		detail_color = COLOR_MAP[choice]
		detail_tag = "_detail"
		update_icon()

/obj/item/rogueweapon/greataxe/steel/knight/update_icon()
	refresh_detail_overlay()

/obj/item/rogueweapon/greataxe/steel/knight/attack_self(mob/living/user)
	. = ..()
	update_icon()

/obj/item/rogueweapon/greataxe/steel/knight/silver
	name = "silver poleaxe"
	desc = "A poleaxe, fitted with a reinforced shaft and a beaked axhead of pure silver. It may not stop the darkness; but it will halt \
	its march, long enough, to shepherd away the defenseless. </br>'O'er the Horizon, the stars and spirals I see; and below it, the horrors \
	that've been felled by me. Through the darkness, I see my home and its beautiful light; and it will continue to shimmer, as long as I \
	fight. Forever I stand, forever I'll hold - 'til the Horizon grows still, and my spirit trails home..'"
	icon_state = "silverpoleaxe"
	is_silver = TRUE
	smeltresult = /obj/item/ingot/silver
	resistance_flags = FIRE_PROOF

/obj/item/rogueweapon/greataxe/steel/knight/silver/attackby(obj/item/W, mob/living/user, params)
	..()
	if(istype(W, /obj/item/natural/cloth) && !detail_tag)
		var/choice = tgui_input_list(user, "Choose a color.", "Banner", COLOR_MAP)
		user.visible_message(span_warning("[user] adds a banner to [src]."))
		user.transferItemToLoc(W, src, FALSE, FALSE)
		detail_color = COLOR_MAP[choice]
		detail_tag = "_detail"
		update_icon()

/obj/item/rogueweapon/greataxe/steel/knight/silver/update_icon()
	refresh_detail_overlay()

/obj/item/rogueweapon/greataxe/steel/knight/silver/attack_self(mob/living/user)
	. = ..()
	update_icon()

/obj/item/rogueweapon/greataxe/steel/knight/silver/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_NONE,\
		silver_type = SILVER_TENNITE\
	)

/obj/item/rogueweapon/greataxe/steel/knight/silver/psy
	name = "psydonic poleaxe"
	desc = "A poleaxe, fitted with a reinforced shaft and a beaked axhead of alloyed silver. As the fragility of swords've \
	become more apparent, the Psydonic Orders - following the disastrous Massacre of Blastenghyll - have shifted their focus \
	towards arming their paladins with longer-lasting greatweapons."
	icon_state = "silverpoleaxe"
	smeltresult = /obj/item/ingot/silverblessed

/obj/item/rogueweapon/greataxe/steel/knight/silver/psy/attackby(obj/item/W, mob/living/user, params)
	..()
	if(istype(W, /obj/item/natural/cloth) && !detail_tag)
		var/choice = tgui_input_list(user, "Choose a color.", "Banner", COLOR_MAP)
		user.visible_message(span_warning("[user] adds a banner to [src]."))
		user.transferItemToLoc(W, src, FALSE, FALSE)
		detail_color = COLOR_MAP[choice]
		detail_tag = "detail"
		update_icon()

/obj/item/rogueweapon/greataxe/steel/knight/silver/psy/update_icon()
	refresh_detail_overlay()

/obj/item/rogueweapon/greataxe/steel/knight/silver/psy/attack_self(mob/living/user)
	. = ..()
	update_icon()

/obj/item/rogueweapon/greataxe/steel/knight/silver/psy/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_NONE,\
		silver_type = SILVER_PSYDONIAN\
	)

/obj/item/rogueweapon/greataxe/steel/knight/silver/psy/preblessed/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_PSYDONIAN,\
		silver_type = SILVER_PSYDONIAN\
	)

// Greataxes.
	// Axes that chop from two tiles away. Inherits the one-tiled 'HACK' intent, but loses it if its force exceeds that of a Battle Axe.
/obj/item/rogueweapon/greataxe
	name = "greataxe"
	desc = "A large axe, requiring both hands to properly swing. It carves, chops, and cleaves from afar."
	icon_state = "igreataxe"
	icon = 'icons/roguetown/weapons/melee/axes64.dmi'
	force = 15
	force_wielded = 30
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, SPEAR_BASH) //bash is for nonlethal takedowns, only targets limbs
	gripped_intents = list(/datum/intent/axe/cut/long, /datum/intent/axe/chop/long, /datum/intent/axe/chop/heavy, /datum/intent/axe/sweep)
	pixel_y = -16
	pixel_x = -16
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	bigboy = TRUE
	gripsprite = TRUE
	wlength = WLENGTH_GREAT
	w_class = WEIGHT_CLASS_BULKY
	minstr = 11
	max_blade_int = 200
	anvilrepair = /datum/skill/craft/weaponsmithing
	smeltresult = /obj/item/ingot/iron
	associated_skill = /datum/skill/combat/axes
	wdefense = 4

/obj/item/rogueweapon/greataxe/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/rogueweapon/greataxe/militia
	name = "militia war axe"
	desc = "Shovels have always held some manner of importance in a militiaman's lyfe. Instead of digging corpsepits, however, this poleaxe will now fill them up."
	icon_state = "peasantwaraxe"
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, SPEAR_BASH) //bash is for nonlethal takedowns, only targets limbs
	gripped_intents = list(/datum/intent/rend/reach, /datum/intent/axe/chop/long, SPEAR_BASH)
	force = 15
	force_wielded = 25
	minstr = 10
	max_blade_int = 130
	anvilrepair = /datum/skill/craft/carpentry
	smeltresult = /obj/item/rogueore/coal
	wdefense = 4
	wbalance = WBALANCE_HEAVY

/obj/item/rogueweapon/greataxe/militia/silver
	name = "silver militia shovelaxe"
	desc = "'Do you think Psydon stays in Heaven because He too lives in fear of what He's created?' </br>A silver shovel, improvised - perhaps, by the hands of a particularly desperate gravedigger - to fill a polearm's duty."
	icon_state = "silvershovelwaraxe"
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, SPEAR_BASH) //bash is for nonlethal takedowns, only targets limbs
	gripped_intents = list(/datum/intent/rend/reach, /datum/intent/axe/chop/long, SPEAR_BASH)
	anvilrepair = /datum/skill/craft/carpentry
	smeltresult = /obj/item/ingot/silver
	is_silver = TRUE

/obj/item/rogueweapon/greataxe/militia/silver/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_NONE,\
		silver_type = SILVER_TENNITE\
	)

/obj/item/rogueweapon/greataxe/militia/silver/preblessed/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_TENNITE,\
		silver_type = SILVER_TENNITE\
	)

/obj/item/rogueweapon/greataxe/bronze
	name = "bronze greataxe"
	desc = "A massive staff with a bronze axhead mantled onto the wood. It splits and carves from afar with lethal force; be it lumber or limbs."
	icon_state = "bronzegreataxe"
	force = 15
	force_wielded = 30
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, SPEAR_BASH) //bash is for nonlethal takedowns, only targets limbs
	gripped_intents = list(/datum/intent/axe/cut/long/bronze, /datum/intent/axe/chop/long, /datum/intent/axe/chop/heavy, /datum/intent/axe/sweep)
	minstr = 11
	wdefense = 7
	max_blade_int = 400
	smeltresult = /obj/item/ingot/bronze
	throwforce = 32
	throw_speed = 3
	embedding = list("embedded_pain_multiplier" = 4, "embed_chance" = 33, "embedded_fall_chance" = 2)

/obj/item/rogueweapon/greataxe/steel
	name = "steel greataxe"
	desc = "A large axe with a sharpened steel edge, requiring both hands to properly swing. It carves, chops, and cleaves from afar."
	force = 15
	force_wielded = 30
	icon_state = "sgreataxe"
	minstr = 11
	max_blade_int = 250
	smeltresult = /obj/item/ingot/steel

/obj/item/rogueweapon/greataxe/blacksteel
	name = "blacksteel greataxe"
	desc = "A magnificent greataxe of blacksteel, tipped with spikes to keep the horrors at bay. No one's quite sure as to whether it's meant \
	to be called a 'poleaxe' or 'greataxe'; at this point, however, the terms might as well be interchangeable amongst the laymen."
	icon_state = "bs_greataxe"
	force = 20
	force_wielded = 35
	smeltresult = /obj/item/ingot/blacksteel
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/thrust, SPEAR_BASH)
	gripped_intents = list(/datum/intent/axe/cut/long, /datum/intent/axe/chop/long, /datum/intent/axe/thrust/ranged, /datum/intent/axe/sweep)
	max_blade_int = 500
	wdefense_wbonus = 4 //Increased defense when wielded.
	special = /datum/special_intent/axe_swing //Weapon specials on a non-greatsword? How scandalous!
	resistance_flags = FIRE_PROOF

/obj/item/rogueweapon/greataxe/dreamscape
	name = "otherworldly axe"
	desc = "A strange axe, who knows where it came from. It feels cold and unusually heavy."
	force = 10
	force_wielded = 35
	gripped_intents = list(/datum/intent/axe/cut/long, /datum/intent/axe/chop/long, /datum/intent/axe/sweep)
	icon_state = "dreamaxe"
	minstr = 13
	max_blade_int = 250
	anvilrepair = /datum/skill/craft/weaponsmithing
	smeltresult = null
	associated_skill = /datum/skill/combat/axes
	wdefense = 5
	item_flags = DREAM_ITEM
	wbalance = WBALANCE_HEAVY

/obj/item/rogueweapon/greataxe/dreamscape/active
	// to do, make this burn you if you don't regularly soak it.
	desc = "A strange axe, who knows where it came from. It is searing hot to the blade, the hilt is barely able to be held."
	icon_state = "dreamaxeactive"
	force = 15
	force_wielded = 40
	gripped_intents = list(/datum/intent/axe/cut/long, /datum/intent/axe/chop/long, /datum/intent/axe/sweep)
	max_blade_int = 500
	wdefense = 6

/obj/item/rogueweapon/greataxe/dreamscape/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ODD, HERESYDESC_DREAM_ITEM))

/obj/item/rogueweapon/greataxe/dreamscape/active/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_DREAMWALKER_WEAPON))

/obj/item/rogueweapon/greataxe/steel/doublehead
	name = "double-headed steel greataxe"
	desc = "A large axe with a twinned axhead of steel, requiring both hands to properly swing. It carves, chops, and cleaves from \
	afar. </br>'Crush your enemies, see them driven before you, and hear the lamentations of the women..'"
	icon_state = "doublegreataxe"
	force = 15
	force_wielded = 35
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, SPEAR_BASH) //bash is for nonlethal takedowns, only targets limbs
	gripped_intents = list(/datum/intent/axe/cut/long, /datum/intent/axe/chop/long, /datum/intent/axe/sweep)
	max_blade_int = 230
	wdefense = 3
	minstr = 13

/obj/item/rogueweapon/greataxe/steel/doublehead/minotaur
	name = "minotaur greataxe"
	desc = "An incredibly heavy greataxe, pried from the cold-and-dead hands of Dendor's most wicked beaste. It commands the strength \
	of a true champion to wield. </br>'Grant me one request; grant me REVENGE! And if you do not listen, then to HELL with you!'"
	icon_state = "minotaurgreataxe"
	max_blade_int = 333
	minstr = 14 //Double-headed greataxe with extra durability. Rare dungeon loot in minotaur dungeons; no longer drops from every single minotaur.
	wbalance = WBALANCE_HEAVY
	minstr_req = TRUE

/obj/item/rogueweapon/greataxe/steel/doublehead/graggar
	name = "vicious greataxe"
	desc = "Crystalline violence, jagged and cruel - fit for only those of anointed strength. Though the edge thrums with unspeakable \
	power, it is only your hands that can determine whether it will defy fate.. ..or fufill it."
	icon_state = "graggargaxe"
	minstr = 12
	force = 20
	force_wielded = 40
	max_blade_int = 270
	gripped_intents = list(/datum/intent/axe/cut/long, /datum/intent/axe/chop/long, /datum/intent/axe/sweep)
	smeltresult = /obj/item/ingot/component/graggar
	special = /datum/special_intent/wave_swing/vicious
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/rogueweapon/greataxe/steel/doublehead/graggar/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_GRAGGAR_WEAPON))

/obj/item/rogueweapon/greataxe/steel/doublehead/graggar/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_HORDE, "AXE", "RENDERED ASUNDER")

/obj/item/rogueweapon/greataxe/steel/doublehead/oath
	name = "oath"
	desc = "A hefty, steel-forged axe marred by the touch of countless Wardens. Despite its weathered etchings and worn grip, the blade has been honed to a razor's edge and you can see your reflection in the finely polished metal."
	icon_state = "oath"
	force = 30
	force_wielded = 40
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/bash/battle)
	gripped_intents = list(/datum/intent/axe/cut/long, /datum/intent/axe/chop/long, /datum/intent/axe/sweep)
	special = /datum/special_intent/wave_swing/vicious
	max_blade_int = 500
	dropshrink = 0.75
	wlength = WLENGTH_LONG
	slot_flags = ITEM_SLOT_BACK
	wbalance = WBALANCE_HEAVY
	smeltresult = /obj/item/ingot/steel
	minstr = 12
	wdefense = 5
	anvilrepair = /datum/skill/craft/weaponsmithing

/obj/item/rogueweapon/greataxe/steel/doublehead/oath/getonmobprop(tag)
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.5,"sx" = -8,"sy" = -1,"nx" = 9,"ny" = -1,"wx" = -4,"wy" = -1,"ex" = 3,"ey" = -1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -45,"sturn" = 45,"wturn" = 45,"eturn" = -45,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0,"wielded")
			if("wielded")
				return list("shrink" = 0.5,"sx" = 4,"sy" = -4,"nx" = -6,"ny" = -3,"wx" = -8,"wy" = -4,"ex" = 8,"ey" = -4,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0,"onback")
			if("onbelt")
				return list("shrink" = 0.5,"sx" = 1,"sy" = -1,"nx" = 1,"ny" = -1,"wx" = 4,"wy" = -1,"ex" = -1,"ey" = -1,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 8,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 1,"southabove" = 0,"eastabove" = 0,"westabove" = 0,)

// Unique Axes.
	// For anything that doesn't quite 'fit' into the fold.
/obj/item/rogueweapon/stoneaxe/battle/ice
	name = "deathfrost axe"
	desc = "This axe's blade is as sharp as it is cold."
	icon = 'icons/roguetown/weapons/melee/axes64.dmi'
	icon_state = "iceaxe"
	smeltresult = null
	special = /datum/special_intent/permafrost
	var/active_intents = list(/datum/intent/axe/cut/frost, /datum/intent/axe/chop/frost, /datum/intent/axe/bash)
	var/active_gripped_intents = list(/datum/intent/axe/cut/frost, /datum/intent/axe/chop/frost, /datum/intent/axe/bash)
	var/inactive_intents = list()
	var/inactive_gripped_intents = list()
