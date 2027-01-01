

/obj/item/nightsoil_pot
	name = "endless potte of nitesoil"
	desc = "A clay pot taken from a goblin's camp. No matter how much is emptied from it, it always refills itself. Do the goblins actually use this to relieve themselves?"
	icon = 'icons/roguetown/items/cooking.dmi'
	icon_state = "clayporcelainpotraw"
	w_class = WEIGHT_CLASS_NORMAL
	grid_width = 64
	grid_height = 64
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_GREEN
	var/portions = NIGHTSOIL_POT_PORTIONS
	var/refill_day = 0

/obj/item/nightsoil_pot/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/nightsoil_pot/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/nightsoil_pot/update_overlays()
	. = ..()
	if(!portions)
		return
	var/mutable_appearance/filling = mutable_appearance('modular/Neu_Food/icons/cookware/pot.dmi', portions > NIGHTSOIL_POT_PORTIONS / 2 ? "pote_full" : "pote_half")
	filling.color = "#7a4a22"
	. += filling

/obj/item/nightsoil_pot/examine(mob/user)
	. = ..()
	refill()
	. += span_info("It holds [portions] of [NIGHTSOIL_POT_PORTIONS] portions.")

/obj/item/nightsoil_pot/pre_attack(atom/A, mob/living/user, params)
	if(!istype(A, /obj/structure/soil))
		return ..()
	refill()
	if(!portions)
		to_chat(user, span_warning("[src] is empty."))
		return TRUE
	var/obj/structure/soil/soil = A
	if(soil.apply_fertilizer(NIGHTSOIL_POT_FERTILIZE, user))
		portions--
		update_icon()
	return TRUE

/obj/item/nightsoil_pot/proc/refill()
	if(refill_day >= GLOB.dayspassed)
		return
	refill_day = GLOB.dayspassed
	portions = NIGHTSOIL_POT_PORTIONS
	update_icon()

/obj/item/natural/restoring_whetstone
	name = "whetstone of sharpening"
	desc = "If you tire of having to return to a grinding wheel with your weapon after a battle, this whetstone will restore your weapon fully, in no less than two strokes. Highly valued. It is said to be distilled from the purest stone of Mount Golgotha. How do you distill a stone? The magi of Azuria will not divulge their secret..."
	icon_state = "whetstone"
	force = 12
	throwforce = 18
	w_class = WEIGHT_CLASS_TINY
	experimental_inhand = FALSE
	sharpening_factor = 21
	restores_max_sharpness = TRUE
	spark_chance = 80
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_SILVER

/obj/item/natural/restoring_whetstone/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/reagent_containers/glass/bucket/artifact
	name = "bucket of holding"
	desc = "It's like a normal bucket, but when you look inside, its bottom seems to go on forever."
	volume = HOLDING_BUCKET_VOLUME
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_PURPLE

/obj/item/reagent_containers/glass/bucket/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/fishing/bait/artifact
	name = "bait of endless renewal"
	desc = "A highly palatable dough that seems to never deplete despite being eaten by a fish. Fishes have been observed to chew endlessly on it without seemingly gaining anything."
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_TEAL

/obj/item/fishing/bait/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/structure/haybale/artifact
	name = "haybale of ever abundance"
	desc = "When the leylines ripped open in Tarichea, it is said that a certain bale of hay was connected to the realm of abundance, or as some scholars say, the realm of hay. These magickal, glowing haybales are widely sought after."
	resistance_flags = INDESTRUCTIBLE
	flags_1 = CHECK_RICOCHET_1 | NODECONSTRUCT_1
	feed = HAY_BALE_MAX
	infinite_feed = TRUE
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_GOLD

/obj/structure/haybale/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/fishingrod/artifact
	name = "fishing rod of Alwyn"
	desc = "Said to be owned by Alwyn the Hermit and blessed after his death, this fishing rod will catch any and all fishes. It is said he has caught sixteen salmon in a single hour with this, and of course, being the devout he is, cooked and served them all on the spot to his entourage."
	icon_state = "blacksteelrod"
	max_integrity = 333
	is_silver = TRUE
	difficulty_modifier = ALWYN_ROD_DIFFICULTY
	bait_height_mult = ALWYN_ROD_BAIT_HEIGHT
	completion_speed_mult = ALWYN_ROD_COMPLETION_SPEED
	starting_reel = /obj/item/fishing/reel/leather
	starting_hook = /obj/item/fishing/hook/iron
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_BLUE

/obj/item/fishingrod/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/cooking/pan/blacksteel/artifact
	name = "blacksteel frying pan of holding"
	desc = "A great frying pan that can hold more than the usual amount of goods."
	storage_type = /datum/component/storage/concrete/grid/food/cooking/pan/holding
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_PURPLE

/obj/item/cooking/pan/blacksteel/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/needle/artifact
	name = "needle of infinity"
	desc = "A magically blessed needle said to never run out of thread, and sew armor just as fast."
	infinite = TRUE
	repair_multiplier = INFINITY_NEEDLE_REPAIR_MULT
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_PINK

/obj/item/needle/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/hammer/steel/artifact
	name = "hammer of Malum"
	desc = "A glowing hammer that repairs twice as fast and makes masterwork gears easily. Said to be blessed by Malum himself and never tires the smith. Work, work until the dae you die, until your work is perfect, and work some more!"
	quality = MALUM_HAMMER_QUALITY
	repair_multiplier = MALUM_HAMMER_REPAIR_MULT
	tireless = TRUE
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_ORANGE

/obj/item/rogueweapon/hammer/steel/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/pick/steel/artifact
	name = "Mountain Heavers"
	desc = "A great pickaxe that obliterate normal rocks with four times the usual speed."
	plain_rock_multiplier = MOUNTAIN_HEAVERS_ROCK_MULT
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_ORANGE

/obj/item/rogueweapon/pick/steel/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/machinery/anvil/artifact
	name = "movable anvil of repair"
	desc = "A movable anvil that will guarantee repair success - and is of course, movable around. Right-click to anchor it in place."
	anchored = FALSE
	resistance_flags = INDESTRUCTIBLE
	flags_1 = NODECONSTRUCT_1
	drag_slowdown = MOVABLE_ANVIL_DRAG_SLOWDOWN
	min_repair_skill = MOVABLE_ANVIL_MIN_REPAIR_SKILL
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_ORANGE

/obj/machinery/anvil/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/machinery/anvil/artifact/attack_right(mob/user)
	toggle_anchor(user)
	return TRUE

/obj/item/reagent_containers/glass/bottle/waterskin/artifact
	name = "waterskin of everflowing abundance"
	desc = "A waterskin that can only hold water, but holds an infinite amount of clean water."
	list_reagents = list(/datum/reagent/water = 75)
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_BLUE

/obj/item/reagent_containers/glass/bottle/waterskin/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/reagent_containers/glass/bottle/waterskin/artifact/on_reagent_change(changetype)
	. = ..()
	if(reagents.total_volume < volume || length(reagents.reagent_list) > 1)
		addtimer(CALLBACK(src, PROC_REF(refill)), 1, TIMER_UNIQUE)

/obj/item/reagent_containers/glass/bottle/waterskin/artifact/proc/refill()
	for(var/datum/reagent/contained as anything in reagents.reagent_list.Copy())
		if(contained.type != /datum/reagent/water)
			reagents.del_reagent(contained.type)
	if(reagents.total_volume < volume)
		reagents.add_reagent(/datum/reagent/water, volume - reagents.total_volume)

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/first_warden
	name = "waterskin of the first warden"
	desc = "A waterskin said to be blessed and enchanted for the first warden of Azuria, Elanthil of Rosawood, who was later ennobled as a knight and then disappeared on a ship to Etrusca shortly after. This waterskin must be bound to an owner, can only be sipped from by said owner, and contains an infinite mixture of water, lumpy etruccino, and tea."
	list_reagents = list(/datum/reagent/water = 25, /datum/reagent/consumable/caffeine/coffee/cheese = 25, /datum/reagent/consumable/caffeine/tea = 25)
	owner_only = TRUE
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_ORANGE

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/first_warden/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/drunkard
	name = "waterskin of the drunkard"
	desc = "Its content tastes like beer-flavored piss. But it is good piss."
	list_reagents = list(/datum/reagent/consumable/ethanol/beer = 75)
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_YELLOW

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/drunkard/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/tea_master
	name = "endless waterskin of tea master"
	desc = "Said to be left here by a Lingyuese or Kazengunese tea master. It produces an infinite amount of high quality tea, but can only be sipped from by its owner, such are its jealous runes!"
	list_reagents = list(/datum/reagent/consumable/caffeine/tea = 75)
	owner_only = TRUE
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_GREEN

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/tea_master/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/red
	name = "endless waterskin of red"
	desc = "A magical waterskin that regenerates a small amount of health potion once in a while."
	volume = RED_WATERSKIN_VOLUME
	list_reagents = list(/datum/reagent/medicine/healthpot = RED_WATERSKIN_VOLUME)
	is_infinite = FALSE
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_RED

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/red/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/red/on_reagent_change(changetype)
	. = ..()
	if(reagents.total_volume < volume)
		addtimer(CALLBACK(src, PROC_REF(regenerate)), RED_WATERSKIN_REFILL_DELAY, TIMER_UNIQUE)

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/red/proc/regenerate()
	reagents.add_reagent(/datum/reagent/medicine/healthpot, min(RED_WATERSKIN_REFILL, volume - reagents.total_volume))

/obj/item/dmusicbox/artifact
	name = "compact dwarven music box"
	desc = "Tis lyke an ordinary dwarven music box, but compact and able to fit in a satchel!"
	w_class = WEIGHT_CLASS_NORMAL
	twohands_required = FALSE
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_ORANGE

/obj/item/dmusicbox/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/endless_bandages
	name = "endless bandages"
	desc = "A roll of bandages that seems to never end...or well, it regrow one once in a while."
	icon = 'icons/roguetown/items/surgery.dmi'
	icon_state = "bandageroll2"
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_HIP
	grid_width = 64
	grid_height = 32
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_GREEN

/obj/item/endless_bandages/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
	AddComponent(/datum/component/conjured_supply, /obj/item/natural/cloth/bandage, ENDLESS_BANDAGES_MAX, ENDLESS_BANDAGES_DELAY, CALLBACK(src, PROC_REF(on_grown)))

/obj/item/endless_bandages/examine(mob/user)
	. = ..()
	. += span_info("It holds [length(contents)] of [ENDLESS_BANDAGES_MAX] bandages.")

/obj/item/endless_bandages/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("It will conjure a new bandage every [DisplayTimeText(ENDLESS_BANDAGES_DELAY)] while there's less than [ENDLESS_BANDAGES_MAX].")

/obj/item/endless_bandages/attack_self(mob/living/user)
	. = ..()
	take_bandage(user)

/obj/item/endless_bandages/attack_right(mob/user)
	if(item_flags & IN_STORAGE)
		to_chat(user, span_warning("I need to take [src] out first."))
		return
	take_bandage(user)

/obj/item/endless_bandages/attackby(obj/item/I, mob/user, params)
	if(!istype(I, /obj/item/natural/cloth/bandage) || !I.GetComponent(/datum/component/conjured_item))
		return ..()
	if(length(contents) >= ENDLESS_BANDAGES_MAX)
		to_chat(user, span_warning("[src] is full."))
		return TRUE
	if(user.transferItemToLoc(I, src))
		var/datum/component/conjured_supply/supply = GetComponent(/datum/component/conjured_supply)
		supply.track(I)
	return TRUE

/obj/item/endless_bandages/Entered(atom/movable/arrived, atom/old_loc)
	. = ..()
	update_icon_state()

/obj/item/endless_bandages/Exited(atom/movable/gone, direction)
	. = ..()
	update_icon_state()
	var/datum/component/conjured_supply/supply = GetComponent(/datum/component/conjured_supply)
	supply?.on_used(gone)

/obj/item/endless_bandages/update_icon_state()
	icon_state = length(contents) >= ENDLESS_BANDAGES_MAX ? "bandageroll2" : "bandageroll1"

/obj/item/endless_bandages/proc/take_bandage(mob/user)
	var/obj/item/natural/cloth/bandage/bandage = locate() in src
	if(!bandage)
		to_chat(user, span_warning("[src] is empty."))
		return
	bandage.forceMove(user.drop_location())
	user.put_in_hands(bandage)

/obj/item/endless_bandages/proc/on_grown(obj/item/bandage)
	update_icon_state()
	RegisterSignal(bandage, COMSIG_MOVABLE_MOVED, PROC_REF(on_bandage_moved))

/obj/item/endless_bandages/proc/on_bandage_moved(obj/item/bandage, atom/old_loc)
	SIGNAL_HANDLER
	if(istype(old_loc, /obj/item/bodypart) && !QDELETED(bandage))
		var/datum/component/conjured_item/conjured = bandage.GetComponent(/datum/component/conjured_item)
		addtimer(CALLBACK(conjured, TYPE_PROC_REF(/datum/component/conjured_item, dispel)), 1)

/obj/item/goblin_horn
	name = "warhorn of the goblin king"
	desc = "It is unknown whether a goblin king really exists. What is for certain, though, is that blowing this horn will summon goblins from out of nowhere."
	icon = 'icons/obj/items/signalhorn.dmi'
	icon_state = "signalhorn"
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_NECK
	w_class = WEIGHT_CLASS_NORMAL
	grid_height = 64
	grid_width = 32
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_RED
	COOLDOWN_DECLARE(horn_cooldown)

/obj/item/goblin_horn/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/goblin_horn/attack_self(mob/living/user)
	. = ..()
	if(!can_sound(user))
		return
	user.visible_message(span_userdanger("[user] is about to sound [src]!"))
	if(!do_after(user, GOBLIN_HORN_WINDUP) || !can_sound(user))
		return
	sound_horn(user)

/obj/item/goblin_horn/proc/can_sound(mob/living/user)
	if(!COOLDOWN_FINISHED(src, horn_cooldown))
		to_chat(user, span_warning("[src] cannot be blown again yet."))
		return FALSE
	if(!length(user.get_possible_ambush_spawn(GOBLIN_HORN_MIN_DIST, GOBLIN_HORN_MAX_DIST)))
		to_chat(user, span_warning("This place is too lightly vegetated for enemies to hide."))
		return FALSE
	return TRUE

/obj/item/goblin_horn/proc/sound_horn(mob/living/user)
	COOLDOWN_START(src, horn_cooldown, GOBLIN_HORN_COOLDOWN)
	user.visible_message(span_userdanger("[user] blows the horn!"))
	playsound(src, 'sound/items/horn/signalhorn.ogg', 100, TRUE)
	var/datum/quest_faction/goblins = get_quest_faction(QUEST_FACTION_FOREST_GOBLIN)
	var/list/spawn_turfs = shuffle(user.get_possible_ambush_spawn(GOBLIN_HORN_MIN_DIST, GOBLIN_HORN_MAX_DIST))
	var/list/picks = compose_threat_picks(goblins.mob_types, GOBLIN_HORN_BUDGET, GOBLIN_HORN_MAX_GOBLINS)
	for(var/i in 1 to length(picks))
		var/goblin_type = picks[i]
		var/mob/living/goblin = new goblin_type(spawn_turfs[(i - 1) % length(spawn_turfs) + 1])
		goblin.mark_contract_spawned()

/obj/item/clothing/mask/cigarette/rollie/zigar/artifact
	name = "infinite zigar"
	desc = "A zigar that has passed between no less than four users, quite likely to satisfy their addiction. And kill them."
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_ORANGE

/obj/item/clothing/mask/cigarette/rollie/zigar/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/mask/cigarette/rollie/zigar/artifact/process()
	smoketime = initial(smoketime)
	if(reagents.total_volume < reagents.maximum_volume)
		reagents.clear_reagents()
		reagents.add_reagent_list(list_reagents)
	return ..()

/obj/item/clothing/mask/cigarette/rollie/zigar/artifact/attack_self(mob/user)
	if(lit)
		extinguish()
		return
	return ..()

/obj/item/storage/backpack/rogue/backpack/artifact
	name = "backpack of the loot gobblen"
	desc = "For the REALLY discerning goblins to loot an entire ruin and the Duchy empty."
	component_type = /datum/component/storage/concrete/roguetown/backpack/loot
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_PURPLE

/obj/item/storage/backpack/rogue/backpack/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/storage/backpack/rogue/satchel/beltpack/artifact
	name = "inquisitor's lost beltpack"
	desc = "It appears this was lost by an Inquisitor and is caked in mud, and definitely belongs to an era before the War of the Valley. Perhaps lost by one of the Inquisitors that accompanied the Otavan army when they invaded Azuria. It is enchanted with unknown Otavan Psydonic magick that allows it to hold more than a satchel!"
	component_type = /datum/component/storage/concrete/roguetown/satchel/artifact_pack
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_GREY
	artifact_tag = ARTIFACT_TAG_INQUISITION

/obj/item/storage/backpack/rogue/satchel/beltpack/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/cloak/wickercloak/artifact
	name = "cloak of holdeing"
	desc = "A wicker cloak once used by a madman, able to hold a lot of bottlebombs and other items such as waterskins and hardtacks."
	storage = /datum/component/storage/concrete/roguetown/satchel/artifact_pack
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_ORANGE

/obj/item/clothing/cloak/wickercloak/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/cloak/tabard/stabard/artifact
	name = "surcoat of the House of Eadrings"
	desc = "A surcoat worn by one of the Knight of the House of Eadrings in the Battle of Cabbit Hill. Holds more than the usual coat."
	color = CLOTHING_BLUE
	detail_tag = "_quad"
	detail_color = CLOTHING_WHITE
	custom_design = TRUE
	storage = /datum/component/storage/concrete/roguetown/cloak/artifact_surcoat
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_BLUE
	artifact_tag = ARTIFACT_TAG_REGALIA

/obj/item/clothing/cloak/tabard/stabard/artifact/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/cloak/tabard/stabard/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/storage/backpack/rogue/satchel/artifact
	name = "satchel of the loot gobblen"
	desc = "For the discerning goblins to loot an entire ruin empty."
	component_type = /datum/component/storage/concrete/roguetown/satchel/loot
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_TEAL

/obj/item/storage/backpack/rogue/satchel/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/reagent_containers/food/snacks/artifact
	abstract_type = /obj/item/reagent_containers/food/snacks/artifact
	faretype = FARE_FINE
	resistance_flags = FIRE_PROOF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	var/meals_held = 1
	var/max_bites
	var/bites_left
	var/regrow_timer
	var/list/bites_eaten = list()

/obj/item/reagent_containers/food/snacks/artifact/Initialize(mapload)
	. = ..()
	max_bites = bitesize * meals_held
	bites_left = max_bites

/obj/item/reagent_containers/food/snacks/artifact/examine(mob/user)
	. = ..()
	. += span_info("It has [bites_left] of [max_bites] bites left.")

/obj/item/reagent_containers/food/snacks/artifact/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("It regrows a bite every [DisplayTimeText(ENDLESS_FOOD_BITE_DELAY)].")

/obj/item/reagent_containers/food/snacks/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/reagent_containers/food/snacks/artifact/cooking(input as num, burninput, atom/A)
	return

/obj/item/reagent_containers/food/snacks/artifact/burning(input as num)
	return

/obj/item/reagent_containers/food/snacks/artifact/attack(mob/living/M, mob/living/user, def_zone)
	if(!bites_left && user.used_intent.type != INTENT_HARM && !user.cmode)
		to_chat(user, span_warning("[src] has not regrown yet."))
		return FALSE
	return ..()

/obj/item/reagent_containers/food/snacks/artifact/On_Consume(mob/living/eater)
	reagents.clear_reagents()
	for(var/reagent_type in list_reagents)
		reagents.add_reagent(reagent_type, list_reagents[reagent_type], tastes.Copy())
	var/datum/weakref/eater_ref = WEAKREF(eater)
	bites_eaten[eater_ref]++
	bitecount = bites_eaten[eater_ref]
	..()
	if(bitecount >= bitesize)
		bites_eaten -= eater_ref
	bitecount = 0
	bites_left = max(bites_left - 1, 0)
	if(!regrow_timer)
		regrow_timer = addtimer(CALLBACK(src, PROC_REF(regrow_bite)), ENDLESS_FOOD_BITE_DELAY, TIMER_STOPPABLE)

/obj/item/reagent_containers/food/snacks/artifact/proc/regrow_bite()
	regrow_timer = null
	bites_left++
	if(bites_left < max_bites)
		regrow_timer = addtimer(CALLBACK(src, PROC_REF(regrow_bite)), ENDLESS_FOOD_BITE_DELAY, TIMER_STOPPABLE)

/obj/item/reagent_containers/food/snacks/artifact/squyres_delight
	name = "endless squyre's delight"
	desc = "It is unknown who conceived this piece of magickal item, or how old it is. But for a piece of fried, battered butter, it is surprisingly delicious, and seems to regrow itself and can never be eaten fully."
	artifact_glow = ARTIFACT_GLOW_GOLD
	icon = 'modular/Neu_Food/icons/cooked/cooked_deep_fried.dmi'
	icon_state = "squiresdelight"
	dish_type = DISH_SWEET|DISH_DAIRY|DISH_EGG|DISH_MEAT|DISH_VEGETABLE
	list_reagents = list(/datum/reagent/consumable/nutriment = BUTTER_NUTRITION * 2)
	tastes = list("crunchy toastcrumbs" = 1, "molten butter" = 1)
	bitesize = 6
	eat_effect = /datum/status_effect/buff/greatsnackbuff

/obj/item/reagent_containers/food/snacks/artifact/second_cake
	name = "second cake"
	desc = "You cannot slice it. And it seems to go on endlessly."
	artifact_glow = ARTIFACT_GLOW_PINK
	icon = 'modular/Neu_Food/icons/cooked/cooked_cakes.dmi'
	icon_state = "frostedcake"
	dish_type = DISH_PASTRY|DISH_DAIRY|DISH_EGG|DISH_SWEET
	list_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_HALF_MEAL)
	tastes = list("cake" = 1, "sugary frosting" = 1)
	w_class = WEIGHT_CLASS_NORMAL
	bitesize = 3
	eat_effect = /datum/status_effect/buff/snackbuff
	extra_eat_effect = /datum/status_effect/buff/sweet

/obj/item/reagent_containers/food/snacks/artifact/onigiri_kai
	name = "Onigiri Kai"
	desc = "Unlike the original, this one is an infinite edible riceball."
	artifact_glow = ARTIFACT_GLOW_SILVER
	icon = 'modular/Neu_Food/icons/cooked/cooked_rice.dmi'
	icon_state = "rice"
	list_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_FULL_MEAL)
	tastes = list("rice" = 1)
	bitesize = 4
	eat_effect = /datum/status_effect/buff/mealbuff

/obj/item/reagent_containers/food/snacks/artifact/great_ham
	name = "Great Haunch of Ham"
	desc = "This seemingly infinite haunch of smoked ham will sate the hunger of anyone who eat it. How delicious!"
	artifact_glow = ARTIFACT_GLOW_ORANGE
	icon = 'modular/Neu_Food/icons/cooked/cooked_meat.dmi'
	icon_state = "ham_s6"
	dish_type = DISH_MEAT
	list_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_MEAL_AND_HALF)
	tastes = list("smoky hog" = 1)
	w_class = WEIGHT_CLASS_NORMAL
	bitesize = 6
	meals_held = 2
	eat_effect = /datum/status_effect/buff/greatmealbuff

/obj/item/reagent_containers/food/snacks/artifact/cheese_wheel
	name = "Ancyent Cheese Wheel"
	desc = "An aged cheese wheel that is likely over century old, and yet, it seems to never, ever, deplete."
	artifact_glow = ARTIFACT_GLOW_YELLOW
	icon = 'modular/Neu_Food/icons/others/dairy.dmi'
	icon_state = "blue_cheese"
	cuisine = CUISINE_OTAVAIS|CUISINE_NORTHERN|CUISINE_ETRUSCAN
	dish_type = DISH_DAIRY
	list_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_FULL_MEAL)
	tastes = list("cheese" = 1)
	w_class = WEIGHT_CLASS_NORMAL
	bitesize = 5
	meals_held = 2
	eat_effect = /datum/status_effect/buff/snackbuff

/obj/item/reagent_containers/food/snacks/artifact/hardtack
	name = "Squire Errant's Sustenance"
	desc = "A stack of hardtack that whenever you divide, seems to regrow over and over and over. It is enough to feed an armee."
	artifact_glow = ARTIFACT_GLOW_GREY
	icon = 'modular/Neu_Food/icons/cooked/cooked_baked.dmi'
	icon_state = "tack6"
	cuisine = CUISINE_NORTH_IMPERIAL|CUISINE_NORTHERN
	dish_type = DISH_BREAD
	faretype = FARE_POOR
	list_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_HALF_MEAL)
	tastes = list("spelt" = 1)
	w_class = WEIGHT_CLASS_TINY
	bitesize = 6
	meals_held = 4

/obj/item/reagent_containers/food/snacks/artifact/frybird_bucket
	name = "Kouken's Frybird Bucket"
	desc = "Also known as \"karaage\", this is a Kazengunese style of frybird with crispy, thin skin made with potato flour, invented back in the dae of the Celestial Empire. This is a sign of Astrata's favor upon the nobles of Kazengun, for letting them eat such a delicious food. This bucket seems to be infinite. It is considered a sacred artifact."
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_SACRED
	portable = FALSE
	icon = 'modular/Neu_Food/icons/cooked/cooked_meat_meal.dmi'
	icon_state = "frybirdbucket"
	cuisine = CUISINE_SOUTHEASTERN
	dish_type = DISH_POULTRY
	list_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_MEAL_AND_QUARTER)
	tastes = list("frybird" = 1)
	w_class = WEIGHT_CLASS_NORMAL
	bitesize = 4
	meals_held = 3
	eat_effect = /datum/status_effect/buff/mealbuff

/obj/item/reagent_containers/food/snacks/artifact/dragees
	name = "Infinite Dragees"
	desc = "These candies never seems to end..."
	artifact_glow = ARTIFACT_GLOW_TEAL
	icon = 'modular/Neu_Food/icons/others/sweet.dmi'
	icon_state = "dragee3"
	cuisine = CUISINE_OTAVAIS
	dish_type = DISH_SWEET|DISH_MEAT
	faretype = FARE_LAVISH
	list_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_QUARTER_MEAL)
	tastes = list("nutty sugariness" = 1)
	w_class = WEIGHT_CLASS_TINY
	bitesize = 3
	eat_effect = /datum/status_effect/buff/sweet

/obj/item/reagent_containers/food/snacks/artifact/chocolate
	name = "Abundant Chocolate"
	desc = "This chocolate bar never seems to end..."
	artifact_glow = ARTIFACT_GLOW_PURPLE
	icon = 'modular/Neu_Food/icons/others/sweet.dmi'
	icon_state = "chocolate"
	cuisine = CUISINE_OTAVAIS
	dish_type = DISH_SWEET|DISH_DAIRY
	faretype = FARE_LAVISH
	list_reagents = list(/datum/reagent/consumable/nutriment = NUTRITION_HALF_MEAL)
	tastes = list("sugary richness" = 1)
	w_class = WEIGHT_CLASS_TINY
	bitesize = 4
	eat_effect = /datum/status_effect/buff/sweet

/obj/item/flashlight/flare/torch/lantern/artifact
	name = "undying lamptern"
	desc = "LET THERE BE LIGHT."
	light_outer_range = UNDYING_LAMPTERN_RANGE
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_YELLOW

/obj/item/flashlight/flare/torch/lantern/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/flashlight/flare/torch/lantern/artifact/process()
	fuel = initial(fuel)
	return ..()

/obj/item/bedroll/artifact
	name = "traveller's bedroll"
	desc = "As good as an inn's bed! In fact, even better!"
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_GREEN

/obj/item/bedroll/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/bedroll/artifact/lay_out(mob/user)
	var/obj/structure/bed/rogue/bedroll/artifact/bed = new(get_turf(src))
	bed.color = color
	if(!user.transferItemToLoc(src, bed))
		qdel(bed)

/obj/structure/bed/rogue/bedroll/artifact
	name = "traveller's bedroll"
	desc = "As good as an inn's bed! In fact, even better!"
	sleepy = TRAVELLERS_BEDROLL_SLEEP

/obj/structure/bed/rogue/bedroll/artifact/roll_up()
	qdel(src)

/obj/structure/bed/rogue/bedroll/artifact/Destroy()
	for(var/obj/item/bedroll/artifact/bedroll in src)
		bedroll.color = color
		bedroll.forceMove(drop_location())
	return ..()

/obj/item/reagent_containers/glass/souppe_pot
	name = "potte of endless souppe"
	desc = "A kettle of souppe that never runs out. Highly nutritious. But it cannot be poured from, only eaten from with or without a spoon."
	icon = 'modular/Neu_Food/icons/cookware/pot.dmi'
	icon_state = "kettle"
	item_state = "pot"
	experimental_inhand = TRUE
	drop_sound = 'sound/foley/dropsound/shovel_drop.ogg'
	force = 10
	throwforce = 10
	w_class = WEIGHT_CLASS_NORMAL
	grid_width = 32
	grid_height = 64
	volume = ENDLESS_SOUPPE_PER_SOUP * 3
	list_reagents = list(
		/datum/reagent/consumable/soup/veggie/thickfrypotato = ENDLESS_SOUPPE_PER_SOUP,
		/datum/reagent/consumable/soup/veggie/thickfryonion = ENDLESS_SOUPPE_PER_SOUP,
		/datum/reagent/consumable/soup/veggie/thickfrycabbage = ENDLESS_SOUPPE_PER_SOUP,
	)
	is_infinite = TRUE
	reagent_flags = NONE
	spillable = FALSE
	possible_item_intents = list(INTENT_POUR)
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_ORANGE

/obj/item/reagent_containers/glass/souppe_pot/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/reagent_containers/glass/souppe_pot/update_overlays()
	. = ..()
	if(!reagents?.total_volume)
		return
	var/mutable_appearance/filling = mutable_appearance(icon, "pote_full")
	filling.color = mix_color_from_reagents(reagents.reagent_list)
	. += filling

/obj/item/reagent_containers/glass/souppe_pot/attack_obj(obj/target, mob/living/user)
	return

/obj/item/reagent_containers/glass/souppe_pot/attackby(obj/item/I, mob/user, params)
	if(!istype(I, /obj/item/kitchen/spoon))
		return ..()
	if(!canconsume(user, user) || !do_after(user, 1 SECONDS, target = src))
		return TRUE
	playsound(src, 'sound/misc/eat.ogg', rand(30, 60), TRUE)
	user.visible_message(span_info("[user] eats from [src]."))
	reagents.trans_to(user, amount_per_gulp, transfered_by = user, method = INGEST, consume_source = FALSE)
	return TRUE

/obj/item/grapplinghook/artifact
	name = "quick grappling hook"
	desc = "An enchanted grappling hook, faster than usual."
	work_time_mult = QUICK_GRAPPLER_TIME_MULT
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_SILVER

/obj/item/grapplinghook/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/ring/ringing_stone
	name = "ringing stone"
	desc = "Someone had the genius idea of stapling a sending stone to a gold ring and thus created a two wae communication device. It is unknown why no one else has replicated this experiment."
	icon = 'icons/roguetown/clothing/ringing_stone.dmi'
	icon_state = "ring_g"
	sellprice = RINGING_STONE_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_PURPLE
	var/obj/item/clothing/ring/ringing_stone/paired_with

/obj/item/clothing/ring/ringing_stone/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/ring/ringing_stone/Destroy()
	if(paired_with)
		paired_with.paired_with = null
		paired_with = null
	return ..()

/obj/item/clothing/ring/ringing_stone/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Right click while worn, or use in hand, to speak through its paired stone. Everyone nearby can hear it at both ends.")

/obj/item/clothing/ring/ringing_stone/attack_self(mob/user)
	speak_through_stone(user, src, paired_with)

/obj/item/clothing/ring/ringing_stone/attack_right(mob/user)
	if(loc != user)
		return ..()
	speak_through_stone(user, src, paired_with)

/obj/item/rogueweapon/huntingknife/chefknife/artifact
	name = "The butcherer's knife"
	desc = "A wicked sharp knife that also have exceptional force. It looks like it will yield extra meat when butchering."
	force = BUTCHERER_KNIFE_FORCE
	max_blade_int = 200 + ARTIFACT_SHARPNESS
	max_integrity = 175 + ARTIFACT_1H_INTEGRITY
	butcher_extra_meat = BUTCHERER_KNIFE_EXTRA_MEAT
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_RED

/obj/item/rogueweapon/huntingknife/chefknife/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/structure/handcart/artifact
	name = "Handcart of the Nomad"
	desc = "A bottomless handcart, allegedly commissioned en masse by an Aavnic orc raider who decided he needs a better cart to hold his loot. Unfortunately, most of it were stolen after a rival tribe made off with most of it."
	resistance_flags = INDESTRUCTIBLE
	flags_1 = NODECONSTRUCT_1
	maximum_capacity = NOMAD_HANDCART_CAPACITY
	upgradeable = FALSE
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_PURPLE

/obj/structure/handcart/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/soap/artifact
	name = "Soap of Cleansing"
	desc = "A herbal soap that is meant to cleanse anything, and everything quickly."
	icon_state = "soap_herbal"
	grind_results = null
	cleanspeed = CLEANSING_SOAP_SCRUB_TIME
	bathe_time = CLEANSING_SOAP_BATHE_TIME
	clean_strength = CLEAN_GOD
	infinite = TRUE
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_TEAL

/obj/item/soap/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/broom/artifact
	name = "Broom of the Handmaid"
	desc = "A broom that would clean exceptionally quickly, allegedly owned by one of Hael-I's personal handmaiden. It also makes an exceptionally sturdy weapon for a broom, and can SMASH someone away."
	gripped_intents = list(/datum/intent/use, /datum/intent/mace/strike/wood, /datum/intent/spear/thrust/quarterstaff, /datum/intent/mace/smash/wood)
	force = HANDMAID_BROOM_FORCE
	force_wielded = HANDMAID_BROOM_FORCE_WIELDED
	max_integrity = HANDMAID_BROOM_INTEGRITY
	wdefense = HANDMAID_BROOM_WDEF
	base_sweep_time = HANDMAID_BROOM_SWEEP_TIME
	min_sweep_time = HANDMAID_BROOM_SWEEP_TIME
	firefuel = 0
	resistance_flags = FIRE_PROOF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_PINK

/obj/item/broom/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/lockpick/unbreakable
	resistance_flags = INDESTRUCTIBLE

/obj/item/lockpickring/artifact
	name = "The Skeleton Key"
	desc = "A lockpick ring with lockpicks that never break."
	picks = list(/obj/item/lockpick/unbreakable, /obj/item/lockpick/unbreakable, /obj/item/lockpick/unbreakable)
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_SILVER

/obj/item/lockpickring/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/halberd/bardiche/scythe/artifact
	name = "Dendor's Reaping"
	desc = "A blessed scythe that nearly instantly reap all of the grasses in front of it, and makes for a great weapon too."
	gripped_intents = list(/datum/intent/spear/cut/bardiche, /datum/intent/spear/cut/bardiche/cleave, /datum/intent/axe/chop/scythe, /datum/intent/reap/dendor)
	force = 15 + ARTIFACT_1H_FORCE
	force_wielded = 33 + ARTIFACT_2H_FORCE
	max_blade_int = 300 + ARTIFACT_SHARPNESS
	max_integrity = 300 + ARTIFACT_2H_INTEGRITY
	wdefense = 5 + ARTIFACT_WDEF
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE_HIGH
	artifact_glow = ARTIFACT_GLOW_GREEN
	artifact_tag = ARTIFACT_TAG_SACRED

/obj/item/rogueweapon/halberd/bardiche/scythe/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogueweapon/halberd/bardiche/scythe/artifact/pre_attack(atom/target, mob/living/user, params)
	if(..())
		return TRUE
	return try_reap(target, user)
