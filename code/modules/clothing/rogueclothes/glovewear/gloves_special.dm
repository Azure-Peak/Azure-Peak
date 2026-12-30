// Gloves, Special.
	// For anything that's considered 'outside the norm' and isn't already secluded into another .dm file.
	// Blacksteel's stored here, most importantly.

// Gloves, Blacksteel.
	// Includes the Bracers as well. Why? Absolutely no idea, but I'm not inclined to change a good call.
/obj/item/clothing/gloves/roguetown/plate/blacksteel/modern
	name = "blacksteel plate gauntlets"
	desc = "Alloyed plate gauntlets, meticulously assembled from blacksteel. Each joint, a dozen segments; interconnected, interlinked, intertwined. Metal should not move so freely, like skin on flesh - yet it does."
	icon_state = "bplategloves"
	item_state = "bplategloves"

/obj/item/clothing/gloves/roguetown/plate/blacksteel
	name = "ancient blacksteel plate gauntlets"
	desc = "Wide-cuffed plate gauntlets, alloyed from a singular sheet of blacksteel. How would it feel, to see your greatest works slip away from your grasp; to see it twisted, violated, and alchemized into the very thing you swore to detest? To fall into Hell, with a head crooked up to forever-leer at the Paradise that was meant for you to reign? </br>	</br>Don't spare a breath; we both know the answer."
	icon_state = "bkgloves"
	item_state = "bkgloves"
	armor = ARMOR_PLATE_BSTEEL
	max_integrity = ARMOR_INT_SIDE_BLACKSTEEL
	smeltresult = /obj/item/ingot/blacksteel

/obj/item/clothing/wrists/roguetown/bracers/blacksteel
	name = "ancient blacksteel bracers"
	desc = "Antiquated wristguards of blacksteel, forgotten-yet-enduring after all this time. Who are you to know what awaits after lyfe, so fleeting yet fascinating? </br>	</br>Only the first tyme around is free; make the most of it, however you see fit."
	icon_state = "bsbracersclassic"
	smeltresult = /obj/item/ingot/blacksteel
	armor = ARMOR_PLATE_BSTEEL
	max_integrity = ARMOR_INT_SIDE_BLACKSTEEL
	anvilrepair = /datum/skill/craft/armorsmithing

/obj/item/clothing/wrists/roguetown/bracers/blacksteel/modern
	name = "blacksteel bracers"
	desc = "Alloyed plate bracers, meticulously assembled from blacksteel. Besilked straps peek out from both ends; soft enough to barely impede finer movements, while still strong enough to lock a pair of accompanying gauntlets-and-couters into place."
	icon_state = "bsbracers"

// Gloves, The Contraption.
	// I have no idea what this is, and I am scared because of it.
/obj/item/clothing/gloves/roguetown/chain/contraption
	var/obj/item/accepted_power_source = /obj/item/roguegear	//Bronze by default
	//this is what we use to double power items with, this isn't for all devices
	var/obj/item/prime_power_source = /obj/item/debug
	var/charge_per_source = 5
	var/charge_per_prime = 10
	//allows you to store several charges
	var/max_stored_charge = 20
	var/current_charge = 0
	var/misfire_chance = 15
	var/sneaky_misfire_chance
	var/misfiring = FALSE
	var/cog_accept = TRUE

/obj/item/clothing/gloves/roguetown/chain/contraption/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

// === CONTRAPTION CORE BEHAVIOR ===
/obj/item/clothing/gloves/roguetown/chain/contraption/proc/battery_collapse(obj/O, mob/living/user)
	to_chat(user, span_info("The [accepted_power_source.name] powering [src] fizzles into nothing!"))
	playsound(src, pick('sound/combat/hits/onmetal/grille (1).ogg','sound/combat/hits/onmetal/grille (2).ogg'), 100, FALSE)
	O.take_damage(400, BRUTE, "blunt", 1)

/obj/item/clothing/gloves/roguetown/chain/contraption/proc/misfire(obj/O, mob/living/user)
	to_chat(user, span_danger("[src] spark violently in your hands!"))
	playsound(src, 'sound/misc/bell.ogg', 100)
	addtimer(CALLBACK(src, PROC_REF(misfire_result), O, user), rand(5, 30))

/obj/item/clothing/gloves/roguetown/chain/contraption/proc/misfire_result(obj/O, mob/living/user)
	misfiring = TRUE
	explosion(src, light_impact_range = 2, flame_range = 2, smoke = TRUE)
	O.take_damage(400, BRUTE, "blunt", 1)

/obj/item/clothing/gloves/roguetown/chain/contraption/proc/charge_deduction(obj/O, mob/living/user, deduction)
	current_charge -= deduction
	if(current_charge <= 0)
		addtimer(CALLBACK(src, PROC_REF(battery_collapse), O, user), 5)

/obj/item/clothing/gloves/roguetown/chain/contraption/voltic
	name = "voltic contraption gauntlets"
	desc = "A pair of bronze-plated gauntlets fitted with whirring machinery. Runic enigmas have been meticulously etched onto their joints, forming a voltic incantation that hums with electrical power. It hungers for cogs."
	icon_state = "volticgauntlets"
	slot_flags = ITEM_SLOT_GLOVES
	armor = ARMOR_MAILLE
	resistance_flags = FIRE_PROOF
	blocksound = CHAINHIT
	max_integrity = ARMOR_INT_SIDE_BRONZE
	break_sound = 'sound/foley/breaksound.ogg'
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	pickup_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/bronze
	grid_width = 64
	grid_height = 32
	unarmed_bonus = 1.2
	misfire_chance = 5
	var/activate_sound = 'sound/items/stunmace_gen (2).ogg'
	var/cdtime = 1.5 MINUTES
	var/activetime = 5 SECONDS
	var/delay = 5 SECONDS
	var/sprite_changes = 10
	var/datum/beam/current_beam = null
	var/active = FALSE
	var/cooldowny

/obj/item/clothing/gloves/roguetown/chain/contraption/voltic/attackby(obj/item/I, mob/user, params)
	var/datum/effect_system/spark_spread/S = new()
	var/turf/front = get_turf(src)
	if(istype(I, accepted_power_source))
		user.changeNext_move(CLICK_CD_FAST)
		S.set_up(1, 1, front)
		S.start()
		if((max_stored_charge - current_charge) < charge_per_source) //checking if there's too much charge
			to_chat(user, span_info("I try to insert the [I.name] but there's already \a [initial(accepted_power_source.name)] inside!"))
			playsound(src, 'sound/combat/hits/blunt/woodblunt (2).ogg', 100, TRUE)
			shake_camera(user, 1, 1)
		else
			to_chat(user, span_info("I insert the [I.name] and the [name] starts ticking."))
			current_charge += charge_per_source
			playsound(src, 'sound/combat/hits/blunt/woodblunt (2).ogg', 100, TRUE)
			qdel(I)
	if(istype(I, prime_power_source))
		user.changeNext_move(CLICK_CD_FAST)
		S.set_up(1, 1, front)
		S.start()
		if((max_stored_charge - current_charge) < charge_per_prime) //checking if there's too much charge with a prime source
			if((max_stored_charge - current_charge) < charge_per_source) //if there's too much for prime, we give it the standard charge
				to_chat(user, span_info("I try to insert the [I.name] but there's already \a [initial(accepted_power_source.name)] inside!"))
				playsound(src, 'sound/combat/hits/blunt/woodblunt (2).ogg', 100, TRUE)
				shake_camera(user, 1, 1)
			else
				to_chat(user, span_info("I insert the [I.name] and the [name] starts ticking. I feel I reached capacity before it was fully used"))
				current_charge = max_stored_charge
				playsound(src, 'sound/combat/hits/blunt/woodblunt (2).ogg', 100, TRUE)
				qdel(I)
		else
			to_chat(user, span_info("I insert the [I.name] and the [name] starts ticking. It gets a big boost"))
			current_charge += charge_per_prime
			playsound(src, 'sound/combat/hits/blunt/woodblunt (2).ogg', 100, TRUE)
			qdel(I)

/obj/item/clothing/gloves/roguetown/chain/contraption/voltic/get_mechanics_examine(mob/user)
	. = ..()
	if(accepted_power_source)
		. += span_info("Insert a bronze gear into the gauntlets to charge them.")
	. += span_info("Right-click the gauntlets while wearing or holding them to prime a short lightning burst.")
	. += span_info("The burst shocks nearby targets within 2 tiles, briefly immobilizes them, and consumes charge. After use, the gauntlets go on cooldown.")


/obj/item/clothing/gloves/roguetown/chain/contraption/voltic/attack_right(mob/user)
	if(loc != user)
		return
	if(cooldowny && world.time < cooldowny + cdtime)
		to_chat(user, span_warning("Nothing happens."))
		return
	user.visible_message(span_warning("[user] primes the [src]!"))
	if(activate_sound)
		playsound(user, activate_sound, 100, FALSE, -1)
	cooldowny = world.time
	addtimer(CALLBACK(src, PROC_REF(demagicify)), activetime)
	active = TRUE
	update_icon()
	activate(user)

/obj/item/clothing/gloves/roguetown/chain/contraption/voltic/proc/demagicify()
	active = FALSE
	update_icon()
	if(ismob(loc))
		var/mob/user = loc
		user.visible_message(span_warning("[src] settles down."))
		user.update_inv_wear_id()

/obj/item/clothing/gloves/roguetown/chain/contraption/voltic/proc/activate(mob/living/user) // === VOLTIC ZAP ===
	if(!user)
		return
	if(obj_broken)
		to_chat(user, span_warning("The gauntlets spark. they are too damaged to work!"))
		return
	if(!current_charge)
		to_chat(user, span_warning("The gauntlets sputter. It needs a [initial(accepted_power_source.name)]!"))
		playsound(src, 'sound/magic/magic_nulled.ogg', 100)
		return
	var/skill = user.get_skill_level(/datum/skill/craft/engineering)

	if(skill > 1) //if they have 2 or above it won't misfire
		misfire_chance = 0
	// Check for misfire before activation
	if(misfire_chance && prob(max(0, misfire_chance - user.goodluck(2) - skill)))
		misfire(src, user)
		return
	// spend a charge
	charge_deduction(null, user, 1)

	var/list/mob/living/valid_targets = list()
	// Find targets in range
	for(var/mob/living/carbon/C in view(2, user))
		if(C.anti_magic_check())
			visible_message(span_warning("The lightning fizzles harmlessly against [C]!"))
			playsound(get_turf(C), 'sound/magic/magic_nulled.ogg', 100)
			continue
		if(C == user)
			continue
		valid_targets += C
		user.visible_message(span_warning("[C] is connected to [user] with a voltic link!"),
		span_warning("You create a static link with [C]."))

	if(!valid_targets.len)
		return

	// Create beam effects and apply shock
	for(var/mob/living/carbon/C in valid_targets)
		if(C == user)
			continue
		var/datum/beam/current_beam
		for(var/x = 1; x <= sprite_changes; x++)
			current_beam = new(user, C, time = 50 / sprite_changes, icon_state = "lightning[ rand(1,12) ]", beam_type = /obj/effect/ebeam, max_distance = 10)
			INVOKE_ASYNC(current_beam, TYPE_PROC_REF(/datum/beam, Start))
			sleep(delay / sprite_changes)

		var/dist = get_dist(user, C)
		if(dist <= 2)
			if(HAS_TRAIT(C, TRAIT_SHOCKIMMUNE))
				continue
			else
				C.lightning_shock(src)
		else
			playsound(user, 'sound/items/stunmace_toggle (3).ogg', 100)
			user.visible_message(span_warning("The voltaic link fizzles out!"), span_warning("[C] is too far away!"))

// Unique Gloves, Restricted.
	// 'Restricted' in the sense that only specific Mercenaries or bodytypes're meant to wear it.
/obj/item/clothing/gloves/roguetown/plate/dwarven
	name = "isenban dwarven gauntlets"
	desc = "Finely sculpted gauntlets, composed of several carefully engineered layers of steel \
	shaped to the stout silhouette of a dwarf's hand."
	icon = 'icons/roguetown/clothing/special/culturearmor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/culturearmor_onmob.dmi'
	allowed_race = list(/datum/species/dwarf, /datum/species/dwarf/mountain)
	icon_state = "dwarfhand"
	item_state = "dwarfhand"

/obj/item/clothing/gloves/roguetown/elven_gloves
	name = "woad elven gloves"
	desc = "The insides are lined with soft, living leaves and soil. They wick away moisture easily."
	allowed_race = list(/datum/species/elf/wood, /datum/species/human/halfelf, /datum/species/elf/dark)
	icon = 'icons/roguetown/clothing/special/culturearmor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/culturearmor_onmob.dmi'
	icon_state = "welfhand"
	item_state = "welfhand"
	armor = ARMOR_BLACKOAK //Resistant to blunt and stab, super weak to slash.
	resistance_flags = FIRE_PROOF
	blocksound = SOFTHIT
	max_integrity = ARMOR_INT_SIDE_IRON
	smeltresult = /obj/item/rogueore/coal
	anvilrepair = /datum/skill/craft/carpentry

/obj/item/clothing/gloves/roguetown/elven_gloves/autumn
	name = "autumnwoad elven gloves"
	desc = "Barkgloves that've been freshly weened off the trunk of a sturdy Azurian elk tree, and \
	mystically preserved in a state of perpetual autumnage. Crimson vines and leaves poke out from \
	its living joints, wicking away sweat like a sponge to water. </br>'Through autumn's golden gown \
	we used to kick our way, you always loved this time of year..'"
	icon = 'icons/roguetown/clothing/special/culturearmor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/culturearmor_onmob.dmi'
	icon_state = "awelfhand"
	item_state = "awelfhand"
	max_integrity = ARMOR_INT_SIDE_LEATHER - 25 // -20% durability hit, with 175HP instead of 225HP.

// Unique Gloves, Unarmed-Centric.
	// Anything that ties into amplifying the damage of a wielder's punches (and kicks?).
/obj/item/clothing/gloves/roguetown/knuckles
	name = "steel knuckles" // Knuckledusters — high damage, moderate durability gloves. +8 bonus, 200 integrity. Still inferior to bandages (armor + higher bonus options) but not disposable.
	desc = "A mean looking pair of steel knuckles."
	icon = 'icons/roguetown/weapons/melee/unarmed32.dmi'
	icon_state = "steelknuckle"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/gloves.dmi'
	w_class = WEIGHT_CLASS_SMALL
	armor = ARMOR_PADDED_BAD
	max_integrity = ARMOR_INT_SIDE_LEATHER // 200 — small steel pieces, leather-tier durability
	anvilrepair = /datum/skill/craft/weaponsmithing
	smeltresult = /obj/item/ingot/steel
	unarmed_bonus = 8
	unarmed_weapon_effects = TRUE

/obj/item/clothing/gloves/roguetown/knuckles/Initialize(mapload)
	. = ..()
	initialize_church_relic()

/obj/item/clothing/gloves/roguetown/knuckles/Destroy()
	cleanup_church_relic()
	return ..()

/obj/item/clothing/gloves/roguetown/knuckles/get_mechanics_examine(mob/user)
	. = ..()
	. += span_notice("Allows unarmed parrying, similar to bracers. Takes integrity damage when parrying. Expert Pugilists parry far more effectively with these.")
	. += span_warning("While worn, I cannot wield weapons or hold a shield.")
	//. += span_notice("Activate - while held in your current hand - to turn these into knuckledusters, which can be wielded as a dedicated weapon for unarmed combat.")

/obj/item/clothing/gloves/roguetown/knuckles/mob_can_equip(mob/living/M, mob/living/equipper, slot, disable_warning = FALSE, bypass_equip_delay_self = FALSE)
	if(slot == SLOT_GLOVES && (locate(/obj/item/rogueweapon/shield) in M.held_items))
		if(!disable_warning)
			to_chat(M, span_warning("I can't wear [src] while holding a shield."))
		return FALSE
	return ..()

/obj/item/clothing/gloves/roguetown/knuckles/equipped(mob/user, slot)
	. = ..()
	if(slot == SLOT_GLOVES)
		to_chat(user, span_warning("[src] strengthens my unarmed strikes, but hinders my ability to wield most things!"))
		ADD_TRAIT(user, TRAIT_WEAPONLESS, REF(src))

/obj/item/clothing/gloves/roguetown/knuckles/dropped(mob/user)
	. = ..()
	to_chat(user, span_warning("Free from [src], my fingers feel lithe and dexterous once more. I can wield most things again."))
	REMOVE_TRAIT(user, TRAIT_WEAPONLESS, REF(src))

/obj/item/clothing/gloves/roguetown/knuckles/bronze
	name = "bronze knuckles"
	desc = "A mean looking pair of bronze knuckles. Mildly heavier than its steel counterpart, making it a solid defensive option, if less wieldy."
	icon_state = "bronzeknuckle"
	smeltresult = /obj/item/ingot/bronze

/obj/item/clothing/gloves/roguetown/knuckles/iron
	name = "iron knuckles"
	desc = "A mean looking pair of iron knuckles, not that good in quality but they do the job."
	icon = 'icons/roguetown/weapons/melee/unarmed32.dmi'
	icon_state = "ironknuckle"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/gloves.dmi'
	w_class = WEIGHT_CLASS_SMALL
	armor = ARMOR_PADDED_BAD
	max_integrity = ARMOR_INT_SIDE_LEATHER -50 // 150 — small iron pieces, leather-tier durability
	anvilrepair = /datum/skill/craft/weaponsmithing
	smeltresult = /obj/item/ingot/iron
	unarmed_bonus = 7

/obj/item/clothing/gloves/roguetown/knuckles/silver/psy
	name = "psydonic knuckles"
	desc = "A simple piece of harm molded in a holy mixture of steel and silver, finished with three stumps - Psydon's crown - to crush the heretics' garments and armor into smithereens."
	icon_state = "psyknuckle"
	smeltresult = /obj/item/ingot/silverblessed

/obj/item/clothing/gloves/roguetown/knuckles/silver/psy/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_NONE,\
		silver_type = SILVER_PSYDONIAN\
	)

/obj/item/clothing/gloves/roguetown/knuckles/silver
	name = "silver knuckles"
	desc = "A simple piece of harm that has been molded from pure silver, and further studded to stop errant strikes dead in their tracks. Though ostensibly holy, these heftsome knuckleweights are \
	more strongly associated with underground pugilistic tournaments; a solid right hook could drive more-than-enough force to blow a yeoman's jaw clean off."
	icon_state = "silverknuckle"
	is_silver = TRUE
	smeltresult = /obj/item/ingot/silver

/obj/item/clothing/gloves/roguetown/knuckles/silver/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_NONE,\
		silver_type = SILVER_TENNITE\
	)

/obj/item/clothing/gloves/roguetown/knuckles/silver/psy/old
	name = "enduring knuckles"
	desc = "A simple piece of harm molded in a holy mixture of steel and silver, its holy blessing long since faded. You are HIS weapon, you needn't fear Aeon."
	icon_state = "opsyknuckle"
	is_silver = FALSE
	smeltresult = /obj/item/ingot/steel

/obj/item/clothing/gloves/roguetown/knuckles/silver/psy/old/ComponentInitialize()
	return

/obj/item/clothing/gloves/roguetown/knuckles/decrepit
	name = "decrepit knuckles"
	desc = "A set of knuckles made of ancient metals, Aeon's grasp withers their form."
	icon_state = "aknuckle"
	max_integrity = 50 //Extra fragile - ancient and degraded.
	smeltresult = /obj/item/ingot/aalloy
	unarmed_bonus = 4

/obj/item/clothing/gloves/roguetown/knuckles/ancient
	name = "ancient knuckles"
	desc = "A set of knuckles made of ancient metals, Aeon's grasp has been lifted from their form."
	icon_state = "aknuckle"
	smeltresult = /obj/item/ingot/aaslag
	unarmed_bonus = 6

/obj/item/clothing/gloves/roguetown/knuckles/eora
	name = "close caress"
	desc = "Some times call for a more intimate approach."
	icon_state = "eoraknuckle"
	max_integrity = 150
	unarmed_bonus = 10//So they are better how they used to be

/obj/item/clothing/gloves/roguetown/knuckles/ravox
	name = "\"Judge\" and \"Jury\""
	desc = "A pair of sanctified fighting gloves, bound in justiciar's red. An ancient design for the most primal form of censure.<br>The crime was terrible, the evidence is clear. Your peers consider all, for His court demands it. The sentence is read. Justice requires retribution. Justice requires you.<br>Break this demon, shatter this saint. Strike with sorrow, tearful condemner, and mourn the tragedy of the fool before you. This is the duty of the honourable, the deed of a killer. Justice stands immortal."
	icon_state = "ravoxknuckle"
	max_integrity = 150
	unarmed_bonus = 10

/obj/item/clothing/gloves/roguetown/knuckles/blacksteel
	name = "blacksteel knuckles"
	desc = "Take that, taste the pain!"
	icon_state = "bsknuckle"
	max_integrity = 200
	unarmed_bonus = 12
	smeltresult = /obj/item/ingot/blacksteel

/obj/item/clothing/gloves/roguetown/bandages
	name = "bandages"
	desc = "Thickly-woven bandages that've been wrapped around the hands. It soaks up the sweat from your palm, strengthens your fists, and protects your knuckles from dislodged teeth."
	sleeved = 'icons/roguetown/clothing/onmob/gloves.dmi'
	icon = 'icons/roguetown/clothing/object/gloves.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/gloves.dmi'
	icon_state = "clothwraps"
	item_state = "clothwraps"
	armor = ARMOR_PADDED_BAD //Light padding — worse than leather gloves, but offers some cushioning.
	max_integrity = 200
	resistance_flags = FIRE_PROOF
	blocksound = SOFTHIT
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	anvilrepair = null
	sewrepair = TRUE
	salvage_result = /obj/item/natural/cloth
	unarmed_bonus = 3 //Light armor with good durability and a flat unarmed damage bonus. Loadout-selectable.
	unarmed_weapon_effects = TRUE

/obj/item/clothing/gloves/roguetown/bandages/get_mechanics_examine(mob/user)
	. = ..()
	. += span_notice("Allows unarmed parrying, similar to bracers. Takes integrity damage when parrying. Expert Pugilists parry far more effectively with these.")

/obj/item/clothing/gloves/roguetown/bandages/weighted
	name = "weighted bandages"
	desc = "Thickly-woven bandages that've been wrapped around the hands, fitted with padded knuckleweights. It soaks up the sweat from your palm, strengthens your fists, and protects your knuckles from dislodged teeth."
	unarmed_bonus = 4 //Craftable. Given to non-specialized Monks and other certain subclasses.

/obj/item/clothing/gloves/roguetown/bandages/pugilist
	name = "pugilistic bandages"
	desc = "Thickly-woven bandages that've been wrapped around the hands, fitted with alloyed knuckleweights. It soaks up the sweat from your palm, strengthens your fists, and protects your knuckles from dislodged teeth."
	unarmed_bonus = 6 //Non-craftable. Restricted to Monks who've specialized in unarmed combat, and nothing else.

// Unique Gloves, Special.
	// Pretty much anything else that doesn't fit in the preceding categories (or just hasn't been sorted yet. No shame there.)
