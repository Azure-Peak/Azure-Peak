//unique datums ฅ^•ﻌ•^ฅ
/obj/item/rogueweapon/lordscepter
	name = "master's rod"
	desc = "Bend the knee."
	force = 20
	force_wielded = 20
	possible_item_intents = list(/datum/intent/lordbash, /datum/intent/lord_electrocute, /datum/intent/lord_silence)
	gripped_intents = list(/datum/intent/lordbash)
	icon_state = "scepter"
	icon = 'icons/roguetown/weapons/misc32.dmi'
	sharpness = IS_BLUNT
	wlength = WLENGTH_NORMAL
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_HIP
	associated_skill = /datum/skill/combat/maces
	smeltresult = /obj/item/ingot/iron
	swingsound = BLUNTWOOSH_MED
	minstr = 5
	COOLDOWN_DECLARE(scepter)
	grid_height = 96
	grid_width = 32

/obj/item/rogueweapon/lordscepter/get_mechanics_examine(mob/user)
	. = ..()
	. += span_notice("Left-click an unruly subject with the 'ELECTROCUTE' or 'SILENCE' intents to remind them of their place.")
	. += span_notice("It can only affect those within the range of your estate, and those who have an account with the MEISTER.")

/obj/item/rogueweapon/lordscepter/getonmobprop(tag)
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -10,"sy" = -7,"nx" = 11,"ny" = -6,"wx" = -1,"wy" = -6,"ex" = 3,"ey" = -6,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 90,"sturn" = -90,"wturn" = -90,"eturn" = 90,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.5,"sx" = -1,"sy" = -4,"nx" = 1,"ny" = -3,"wx" = -1,"wy" = -6,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 20,"wturn" = 18,"eturn" = -19,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 0,"sy" = 2,"nx" = 1,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 4,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)

/obj/item/rogueweapon/lordscepter/proc/get_rod_target(atom/target, mob/living/user)
	if(!ishuman(user) || get_dist(user, target) > 7)
		return null
	user.changeNext_move(CLICK_CD_MELEE)
	var/mob/living/carbon/human/HU = user
	if(HU.job != "Grand Duke")
		to_chat(HU, span_danger("The rod doesn't obey me."))
		return null
	if(!ishuman(target) || target == HU)
		return null
	var/mob/living/carbon/human/H = target
	if(!istype(get_area(H), /area/rogue/indoors/town/manor))
		to_chat(HU, span_danger("The rod cannot be used on targets outside of the manor!"))
		return null
	if(H.mind?.has_antag_datum(/datum/antagonist/vampire/lord) || H.mind?.has_antag_datum(/datum/antagonist/lich) || H.mind?.has_antag_datum(/datum/antagonist/dreamwalker)) //(prevents exploits w/ the rod like muting a lich/dreamwalker or shocking a pre-ascension VL)
		to_chat(HU, span_danger("[H] doesn't seem remotely susceptible to the rod's influence!"))
		return null
	if(!SStreasury.has_account(H))
		to_chat(HU, span_danger("The target must have a Meister account!"))
		return null
	if(!COOLDOWN_FINISHED(src, scepter))
		to_chat(HU, span_danger("\The [src] is not ready yet! [round(COOLDOWN_TIMELEFT(src, scepter) / 10, 1)] seconds left!"))
		return null
	if(H.anti_magic_check())
		to_chat(HU, span_danger("Something is disrupting the rod's power!"))
		return null
	return H

/obj/item/rogueweapon/mace/stunmace
	force = 15
	force_wielded = 15
	name = "stunmace"
	icon = 'icons/roguetown/weapons/misc32.dmi'
	icon_state = "stunmace0"
	desc = "Pain is our currency here."
	gripped_intents = null
	w_class = WEIGHT_CLASS_NORMAL
	possible_item_intents = list(/datum/intent/mace/strike/stunner, /datum/intent/mace/smash/stunner)
	wbalance = WBALANCE_NORMAL
	minstr = 5
	wdefense = 0
	var/charge = 100
	var/on = FALSE

/datum/intent/mace/strike/stunner/afterchange()
	var/obj/item/rogueweapon/mace/stunmace/I = masteritem
	if(I)
		if(I.on)
			hitsound = list('sound/items/stunmace_hit (1).ogg','sound/items/stunmace_hit (2).ogg')
		else
			hitsound = list('sound/combat/hits/blunt/metalblunt (1).ogg', 'sound/combat/hits/blunt/metalblunt (2).ogg', 'sound/combat/hits/blunt/metalblunt (3).ogg')
	. = ..()

/datum/intent/mace/smash/stunner/afterchange()
	var/obj/item/rogueweapon/mace/stunmace/I = masteritem
	if(I)
		if(I.on)
			hitsound = list('sound/items/stunmace_hit (1).ogg','sound/items/stunmace_hit (2).ogg')
		else
			hitsound = list('sound/combat/hits/blunt/metalblunt (1).ogg', 'sound/combat/hits/blunt/metalblunt (2).ogg', 'sound/combat/hits/blunt/metalblunt (3).ogg')
	. = ..()

/obj/item/rogueweapon/mace/stunmace/Initialize(mapload)
	. = ..()
	START_PROCESSING(SSobj, src)

/obj/item/rogueweapon/mace/stunmace/Destroy()
	STOP_PROCESSING(SSobj, src)
	. = ..()

/obj/item/rogueweapon/mace/stunmace/funny_attack_effects(mob/living/target, mob/living/user, nodmg)
	. = ..()
	if(on)
		target.electrocute_act(5, src)
		charge -= 33
		if(charge <= 0)
			on = FALSE
			charge = 0
			update_icon()
			if(user.a_intent)
				var/datum/intent/I = user.a_intent
				if(istype(I))
					I.afterchange()

/obj/item/rogueweapon/mace/stunmace/update_icon()
	if(on)
		icon_state = "stunmace1"
	else
		icon_state = "stunmace0"

/obj/item/rogueweapon/mace/stunmace/attack_self(mob/user)
	if(on)
		on = FALSE
	else
		if(charge <= 33)
			to_chat(user, span_warning("It's out of juice."))
			return
		user.visible_message(span_warning("[user] flicks [src] on."))
		on = TRUE
		charge--
	playsound(user, pick('sound/items/stunmace_toggle (1).ogg','sound/items/stunmace_toggle (2).ogg','sound/items/stunmace_toggle (3).ogg'), 100, TRUE)
	if(user.a_intent)
		var/datum/intent/I = user.a_intent
		if(istype(I))
			I.afterchange()
	update_icon()
	add_fingerprint(user)

/obj/item/rogueweapon/mace/stunmace/process()
	if(on)
		charge--
	else
		if(charge < 100)
			charge++
	if(charge <= 0)
		on = FALSE
		charge = 0
		update_icon()
		var/mob/user = loc
		if(istype(user))
			if(user.a_intent)
				var/datum/intent/I = user.a_intent
				if(istype(I))
					I.afterchange()
		playsound(src, pick('sound/items/stunmace_toggle (1).ogg','sound/items/stunmace_toggle (2).ogg','sound/items/stunmace_toggle (3).ogg'), 100, TRUE)

/obj/item/rogueweapon/mace/stunmace/extinguish()
	if(on)
		var/mob/living/user = loc
		if(istype(user))
			user.electrocute_act(5, src)
		on = FALSE
		charge = 0
		update_icon()
		playsound(src, pick('sound/items/stunmace_toggle (1).ogg','sound/items/stunmace_toggle (2).ogg','sound/items/stunmace_toggle (3).ogg'), 100, TRUE)

/obj/item/rogueweapon/spear/keep_standard
	name = "ducal standard"
	desc = "The local lord's banner, fashioned to a blacksteel pike and turned into a deadly instrument of war. \
	The man who wields this is said to bring great fortune to his house, and those who keep him safe. \
	<small>Runes glow near the head of the pike. A sure sign of the arcyne.</small>"
	force = 15 // Standard of the keep.
	force_wielded = 30 // Big ol' flag that they keep to give bonuses, used by the manorguard standard bearer.
	throwforce = 10 //No
	possible_item_intents = list(SPEAR_BASH)
	gripped_intents = list(/datum/intent/spear/thrust, /datum/intent/spear/bash/ranged, /datum/intent/mace/smash/eaglebeak) // GET THEM OFF OF ME!!! OOOUGH!!!
	icon = 'icons/roguetown/weapons/polearms64.dmi'
	icon_state = "standard"
	max_blade_int = 200
	max_integrity = 250
	smeltresult = /obj/item/ingot/blacksteel
	resistance_flags = FIRE_PROOF
	var/active_item = FALSE

/obj/item/rogueweapon/spear/keep_standard/equipped(mob/living/user)
	. = ..()
	if(active_item)
		return
	active_item = TRUE
	if(HAS_TRAIT(user, TRAIT_STANDARD_BEARER))
		to_chat(user, span_suppradio("The standard's runes pulse, accepting me as its <b>master</b>."))
		user.add_stress(/datum/stressevent/keep_standard)
		add_verb(user, /mob/proc/standard_position)
		add_verb(user, /mob/proc/standard_rally)
	else
		to_chat(user, span_suicide("The standard's runes pulse, rejecting me as its <b>master</b>."))

/obj/item/rogueweapon/spear/keep_standard/dropped(mob/living/user)
	..()
	if(!active_item)
		return
	active_item = FALSE
	if(HAS_TRAIT(user, TRAIT_STANDARD_BEARER))
		to_chat(user, span_monkeyhive("The standard's runes pulse, rhythmically, as if sad to see you release your control."))
		user.remove_stress(/datum/stressevent/keep_standard)
		remove_verb(user, /mob/proc/standard_position)
		remove_verb(user, /mob/proc/standard_rally)
	else
		to_chat(user, span_suicide("The standard's runes pulse, as if sighing in relief once I let go."))

//Shameless copy of how clothes handle it.
/obj/item/rogueweapon/spear/keep_standard/update_icon()
	refresh_detail_overlay()

/obj/item/rogueweapon/spear/keep_standard/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary, GLOB.lordsecondary)
	GLOB.lordcolor += src

/obj/item/rogueweapon/spear/keep_standard/lordcolor(primary, secondary)
	detail_tag = "_detail"
	altdetail_tag = "_detailalt"
	detail_color = primary
	altdetail_color = secondary
	update_icon()

/obj/item/rogueweapon/spear/keep_standard/Destroy()
	GLOB.lordcolor -= src
	return ..()

// Katars. Dedicated unarmed weapons that wouldn't fit elsewhere.
/obj/item/rogueweapon/katar
	name = "katar"
	desc = "A steel blade that sits above the user's fist. Commonly used by those proficient at unarmed fighting."
	icon_state = "katar"
	icon = 'icons/roguetown/weapons/unarmed32.dmi'
	slot_flags = ITEM_SLOT_HIP
	force = 24
	possible_item_intents = list(/datum/intent/katar/cut, /datum/intent/katar/thrust)
	gripsprite = FALSE
	wlength = WLENGTH_SHORT
	w_class = WEIGHT_CLASS_SMALL
	parrysound = list('sound/combat/parry/bladed/bladedsmall (1).ogg','sound/combat/parry/bladed/bladedsmall (2).ogg','sound/combat/parry/bladed/bladedsmall (3).ogg')
	max_blade_int = 200
	max_integrity = 80
	swingsound = list('sound/combat/wooshes/bladed/wooshsmall (1).ogg','sound/combat/wooshes/bladed/wooshsmall (2).ogg','sound/combat/wooshes/bladed/wooshsmall (3).ogg')
	associated_skill = /datum/skill/combat/unarmed
	pickup_sound = 'sound/foley/equip/swordsmall2.ogg'
	throwforce = 12
	wdefense = 0	//Meant to be used with bracers
	wbalance = WBALANCE_NORMAL
	thrown_bclass = BCLASS_CUT
	anvilrepair = /datum/skill/craft/weaponsmithing
	smeltresult = /obj/item/ingot/steel
	grid_height = 64
	grid_width = 32
	sharpness_mod = 2	//Can't parry, so it decays quicker on-hit.

/obj/item/rogueweapon/katar/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.4,"sx" = -7,"sy" = -4,"nx" = 7,"ny" = -4,"wx" = -3,"wy" = -4,"ex" = 1,"ey" = -4,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 110,"sturn" = -110,"wturn" = -110,"eturn" = 110,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/rogueweapon/katar/bronze
	name = "bronze katar"
	desc = "A bronze blade that sits above the user's fist. Commonly used by those proficient at unarmed fighting."
	icon_state = "bronzekatar"
	force = 21 //-3 damage malus, same as the knuckles.
	max_integrity = 80
	smeltresult = /obj/item/ingot/bronze

/obj/item/rogueweapon/katar/bronze/gladiator
	name = "arbelos"
	icon_state = "bronzescissor"
	item_state = "bronzescissor"
	desc = "A sharpened axhead that's been mounted onto a bronze gauntlet. Popularized at the turn of the millennium within the Underdark's gladiatorial arenas, \
	it triumphs over the katar when it comes to thawrting blows and cleaving skulls. The wooden handle used to connect its axhead to the gauntlet is fragile, however; \
	all it takes is a precise strike to neuter such a weapon."
	wdefense = 5 //Much higher than usual for most unarmed weapons..
	max_integrity = 150 //..and tougher, too.
	max_blade_int = 150 // Reduced sharpness, however, as a result. Such a weapon is built for gladitorial combat, not the rigors of the wilderness. Keep it sharpened
	possible_item_intents = list(/datum/intent/axe/chop/arbelos, /datum/intent/axe/cut/arbelos, /datum/intent/katar/thrust/arbelos)
	thrown_bclass = BCLASS_CHOP

/obj/item/rogueweapon/katar/abyssor
	name = "barotrauma"
	desc = "A gift from a creature of the sea. The claw is sharpened to a wicked edge."
	icon_state = "abyssorclaw"
	force = 27
	max_integrity = 80

/obj/item/rogueweapon/katar/ravox
	name = "arbiter"
	desc = "A deadly claw fashioned for justicars. It's cuts strike deep into one's soul."
	icon_state = "ravoxclaw"
	force = 27
	max_integrity = 80

/obj/item/rogueweapon/katar/silver
	name = "silver katar"
	desc = "An exotic weapon that was born from frugality and scarcity, strongly associated with Saint Abenjunne of Astrata. As the folktale goes, this humble preacher belonged to an old village, whose \
	lyvestock would be hunted every nite by a ferocious verebeaste. Though no weapon of steel-nor-iron could hope to rupture its hide, they had little silver to call upon; save for the abbey's lone \
	psicrucifix. After praying for guidence, the preacher was said to've been guided by a ray of daelight to the silvered steeple - and through divine heat, melted it into a hand-dagger that would soon \
	rip the verebeaste apart."
	icon_state = "silverkatar"
	is_silver = TRUE
	smeltresult = /obj/item/ingot/silver

/obj/item/rogueweapon/katar/silver/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_NONE,\
		silver_type = SILVER_TENNITE\
	)

/obj/item/rogueweapon/katar/silver/psy
	name = "psydonic katar"
	desc = "An exotic weapon taken from the hands of wandering monks, an esoteric design to the Otavan Orthodoxy. Special care was taken into account towards the user's knuckles: silver-tipped steel from tip to edges, and His holy cross reinforcing the heart of the weapon, with curved shoulders to allow its user to deflect incoming blows - provided they lead it in with the blade."
	icon_state = "psykatar"
	smeltresult = /obj/item/ingot/silverblessed

/obj/item/rogueweapon/katar/silver/psy/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_NONE,\
		silver_type = SILVER_PSYDONIAN\
	)

/obj/item/rogueweapon/katar/silver/psy/preblessed/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_PSYDONIAN,\
		silver_type = SILVER_PSYDONIAN\
	)

/obj/item/rogueweapon/katar/punchdagger
	name = "punch dagger"
	desc = "A weapon that combines the ergonomics of the Ranesheni katar with the capabilities of the Western Psydonian \"knight-killers\". It can be tied around the wrist."
	slot_flags = ITEM_SLOT_WRISTS|ITEM_SLOT_HIP
	max_integrity = 120		//Steel dagger -30
	force = 15		//Steel dagger -5
	throwforce = 8
	wdefense = 0	//Hell no!
	thrown_bclass = BCLASS_STAB
	possible_item_intents = list(/datum/intent/dagger/thrust, /datum/intent/dagger/thrust/pick)
	icon_state = "plug"

/obj/item/rogueweapon/katar/punchdagger/frei
	name = "vývrtka"
	desc = "A type of punch dagger of Aavnic make initially designed to level the playing field with an orc in fisticuffs, its serrated edges and longer, thinner point are designed to maximize pain for the recipient. It's aptly given the name of \"corkscrew\", and this specific one has the colours of Szöréndnížina. Can be worn on your ring slot."
	force = 18
	icon_state = "freiplug"
	slot_flags = ITEM_SLOT_RING
	icon = 'icons/roguetown/weapons/special/freifechter32.dmi'
	possible_item_intents = list(/datum/intent/dagger/thrust, /datum/intent/dagger/thrust/pick, /datum/intent/mace/smash)

// Handclaws. Harsher Katars, essentially.
/obj/item/rogueweapon/handclaw
	name = "iron hound claws"
	desc = "A pair of heavily curved claws, styled after beasts of the wilds for rending bare flesh, \
			A show of the continual worship and veneration of beasts of strength in Gronn."
	icon_state = "ironclaws"
	icon = 'icons/roguetown/weapons/unarmed32.dmi'
	wdefense = 3
	force = 25
	possible_item_intents = list(/datum/intent/claw/cut, /datum/intent/claw/chop)
	wbalance = WBALANCE_NORMAL
	slot_flags = ITEM_SLOT_HIP
	max_blade_int = 150
	max_integrity = 200
	gripsprite = FALSE
	parrysound = list('sound/combat/parry/bladed/bladedthin (1).ogg', 'sound/combat/parry/bladed/bladedthin (2).ogg', 'sound/combat/parry/bladed/bladedthin (3).ogg')
	swingsound = list('sound/combat/wooshes/bladed/wooshmed (1).ogg','sound/combat/wooshes/bladed/wooshmed (2).ogg','sound/combat/wooshes/bladed/wooshmed (3).ogg')
	swingsound = BLADEWOOSH_SMALL
	wlength = WLENGTH_NORMAL
	w_class = WEIGHT_CLASS_NORMAL
	associated_skill = /datum/skill/combat/unarmed
	pickup_sound = 'sound/foley/equip/swordsmall2.ogg'
	throwforce = 12
	thrown_bclass = BCLASS_CUT
	anvilrepair = /datum/skill/craft/weaponsmithing
	smeltresult = /obj/item/ingot/iron
	grid_height = 96
	grid_width = 32

/obj/item/rogueweapon/handclaw/steel
	name = "steel mantis claws"
	desc = "A pair of steel claws. An uncommon sight in Gronn as they do not forge their own steel, \
			Their longer blades offer a superior defence option but their added weight slows them down."
	icon_state = "steelclaws"
	icon = 'icons/roguetown/weapons/unarmed32.dmi'
	wdefense = 6
	force = 35
	possible_item_intents = list(/datum/intent/claw/cut, /datum/intent/claw/chop)
	wbalance = WBALANCE_HEAVY
	max_blade_int = 180
	max_integrity = 200
	smeltresult = /obj/item/ingot/steel
	sharpness_mod = 2

/obj/item/rogueweapon/handclaw/gronn
	name = "gronn beast claws"
	desc = "A pair of uniquely reinforced iron claws forged with the addition of bone by the Iskarn shamans of the Northern Empty. \
			Their bone-weighted edges bite deep into hide and leather, and their light weight supports rapid aggressive slashes. \
			</br>'To see the claws of the four, Is to see the true danger of the north. Not man, Not land but beast. We are all prey in their eyes.'"
	icon_state = "gronnclaws"
	icon = 'icons/roguetown/weapons/unarmed32.dmi'
	wdefense = 4
	force = 25
	possible_item_intents = list(/datum/intent/claw/cut/gronn, /datum/intent/claw/chop/gronn, /datum/intent/claw/rend)
	wbalance = WBALANCE_SWIFT
	max_blade_int = 200
	max_integrity = 200

/obj/item/rogueweapon/handclaw/gronn/silver
	name = "silver ravager claws"
	desc = "A trinity of silver claws, forged in defiant reverence of the Old Ways that still permeate throughout the Northern Empty. \
			The psicruciformic edge shreds through the hide of thralls; resurrected corpses from Gronnic antiquity, said to've been born through faithlessness and despair. \
			Few shamen hold the strength to wield it, and fewer will speak of what they, alone, know - the true fate of the Weeping Father. \
			</br>'Here we stand, to turn and face the odds; sacrifice yourself, or bow to lesser gods!'"
	smeltresult = /obj/item/ingot/silver
	icon_state = "silverclaws"
	wdefense = 3
	possible_item_intents = list(/datum/intent/claw/cut, /datum/intent/claw/chop)
	wbalance = WBALANCE_NORMAL
	max_blade_int = 150
	is_silver = TRUE

/obj/item/rogueweapon/handclaw/gronn/silver/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_NONE,\
		silver_type = SILVER_TENNITE\
	)

/obj/item/rogueweapon/handclaw/blacksteel
	name = "blacksteel eagle claws"
	desc = "A magnificent pair of blacksteel claws. While the Northern Empty is unfamiliar with blacksteel, they are familiar with an alloy of \
			startingly similar repute; blacker-than-black, impossibly strong, and purported to've been the remains of divine matter. Such were wielded by \
			a legendary champion of the Fjall - one whose valor, though forgotten by tyme, still echoes throughout the world they saved. \
			</br>'Here in the wake, I know when the noose was set, but the truth is that I regret what I have left!'"
	icon_state = "bskatarclaw"
	icon = 'icons/roguetown/weapons/unarmed32.dmi'
	wdefense = 1
	force = 35
	possible_item_intents = list(/datum/intent/claw/cut/gronn, /datum/intent/claw/chop/gronn, /datum/intent/claw/rend)
	wbalance = WBALANCE_HEAVY
	max_blade_int = 350
	smeltresult = /obj/item/ingot/blacksteel
	sharpness_mod = 2

/obj/item/rogueweapon/handclaw/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.4,"sx" = -7,"sy" = -4,"nx" = 7,"ny" = -4,"wx" = -3,"wy" = -4,"ex" = 1,"ey" = -4,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 110,"sturn" = -110,"wturn" = -110,"eturn" = 110,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/rogueweapon/handclaw/steel/graggaredged
	name = "vicious sickleclaw"
	desc = "A tainted mimicry of Ravox's falx, forever stained with the blood of the one they both cherished above all else. The fury of God, for \
	just a moment, wilted before the sorrow of Man; before the wounded champion lept forth and drove His blade straight into the Sinistar's eye."
	icon_state = "graggarpatasickle"
	icon = 'icons/roguetown/weapons/unarmed32.dmi'
	wdefense = 3
	force = 35
	possible_item_intents = list(/datum/intent/claw/cut, /datum/intent/claw/chop)
	wbalance = WBALANCE_HEAVY
	max_blade_int = 333
	max_integrity = 333
	sharpness_mod = 2
	smeltresult = /obj/item/ingot/component/graggar
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/rogueweapon/handclaw/steel/graggaredged/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_HORDE, "GAUNTLET", "RENDERED ASUNDER")

/obj/item/rogueweapon/handclaw/steel/graggaredged/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_GRAGGAR_WEAPON)

/obj/item/rogueweapon/handclaw/steel/graggarblunt
	name = "vicious mantlebreaker"
	desc = "A tainted mimicry of Astrata's staff, studded with the remains of divine bone and gristle. By His command, the Apotheosis rose; and with His \
	final heartbeat, the Sinistar fell. How little He could've known, that it would ultimately be a tragedy without purpose - a war without reason."
	icon_state = "graggarpataclub"
	icon = 'icons/roguetown/weapons/unarmed32.dmi'
	wdefense = 3
	force = 35
	possible_item_intents = list(/datum/intent/mace/strike, /datum/intent/mace/smash)
	wbalance = WBALANCE_HEAVY
	max_blade_int = 333
	max_integrity = 333
	smeltresult = /obj/item/ingot/component/graggar
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/rogueweapon/handclaw/steel/graggarblunt/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_HORDE, "GAUNTLET", "RENDERED ASUNDER")

/obj/item/rogueweapon/handclaw/steel/graggarblunt/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_GRAGGAR_WEAPON)

/obj/item/rogueweapon/handclaw/ironclaw
	name = "iron fighting claws"
	desc = "A pair of heavily curved claws, styled after beasts and used in combat by some of the more uncivilized warriors who try to mimic the fighting styles of the wild, or by anyone who thinks they can actually do that."
	icon_state = "ironclaw"
	icon = 'icons/roguetown/weapons/unarmed32.dmi'
	wdefense = 3 // this is not a katar?
	force = 20
	possible_item_intents = list(/datum/intent/claw/cut, /datum/intent/claw/chop)
	wbalance = WBALANCE_NORMAL
	slot_flags = ITEM_SLOT_HIP
	max_blade_int = 150 //nerfed compared to the gronn special claws
	max_integrity = 180
	sharpness_mod = 2
	gripsprite = FALSE
	parrysound = list('sound/combat/parry/bladed/bladedthin (1).ogg', 'sound/combat/parry/bladed/bladedthin (2).ogg', 'sound/combat/parry/bladed/bladedthin (3).ogg')
	swingsound = list('sound/combat/wooshes/bladed/wooshmed (1).ogg','sound/combat/wooshes/bladed/wooshmed (2).ogg','sound/combat/wooshes/bladed/wooshmed (3).ogg')
	swingsound = BLADEWOOSH_SMALL
	wlength = WLENGTH_NORMAL
	w_class = WEIGHT_CLASS_NORMAL
	associated_skill = /datum/skill/combat/unarmed
	pickup_sound = 'sound/foley/equip/swordsmall2.ogg'
	throwforce = 12
	thrown_bclass = BCLASS_CUT
	anvilrepair = /datum/skill/craft/weaponsmithing
	smeltresult = /obj/item/ingot/iron
	grid_height = 96
	grid_width = 32

/obj/item/rogueweapon/handclaw/ironclaw/blunt
	name = "iron grip club"
	desc = "A sturdy handle of iron with a solid spiked bludgeon on the end. It is a simple weapon, alternative to a cudgel or mace for those who prefer to fight with a different grip."
	icon_state = "ironblunt"
	icon = 'icons/roguetown/weapons/unarmed32.dmi'
	wdefense = 3
	force = 20
	possible_item_intents = list(/datum/intent/mace/strike, /datum/intent/mace/smash/lesser, /datum/intent/mace/rangedthrust/short)
	wbalance = WBALANCE_NORMAL
	swingsound = BLUNTWOOSH_MED
