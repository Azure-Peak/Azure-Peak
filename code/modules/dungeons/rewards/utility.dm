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

/obj/item/nightsoil_pot/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Left-click a patch of soil to fertilize it. It will refill every dae.")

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

/obj/item/natural/restoring_whetstone/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/reagent_containers/glass/bucket/artifact
	name = "bucket of holding"
	desc = "It's like a normal bucket, but when you look inside, its bottom seems to go on forever."
	volume = HOLDING_BUCKET_VOLUME
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/reagent_containers/glass/bucket/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, ARTIFACT_GLOW_PURPLE)

/obj/item/fishing/bait/artifact
	name = "bait of endless renewal"
	desc = "A highly palatable dough that seems to never deplete despite being eaten by a fish. Fishes have been observed to chew endlessly on it without seemingly gaining anything."
	sellprice = ARTIFACT_SELLPRICE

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

/obj/item/fishingrod/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/cooking/pan/blacksteel/artifact
	name = "blacksteel frying pan of holding"
	desc = "A great frying pan that can hold more than the usual amount of goods."
	storage_type = /datum/component/storage/concrete/grid/food/cooking/pan/holding
	sellprice = ARTIFACT_SELLPRICE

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

/obj/item/rogueweapon/hammer/steel/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/reagent_containers/glass/bottle/waterskin/artifact
	name = "waterskin of everflowing abundance"
	desc = "A waterskin that can only hold water, but holds an infinite amount of clean water."
	list_reagents = list(/datum/reagent/water = 75)
	sellprice = ARTIFACT_SELLPRICE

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

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/first_warden/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, ARTIFACT_GLOW_RED)

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/drunkard
	name = "waterskin of the drunkard"
	desc = "Its content tastes like beer-flavored piss. But it is good piss."
	list_reagents = list(/datum/reagent/consumable/ethanol/beer = 75)
	sellprice = ARTIFACT_SELLPRICE

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/drunkard/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, ARTIFACT_GLOW_YELLOW)

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/tea_master
	name = "waterskin of tea master"
	desc = "Said to be left here by a Lingyuese or Kazengunese tea master. It produces an infinite amount of high quality tea, but can only be sipped from by its owner, such are its jealous runes!"
	list_reagents = list(/datum/reagent/consumable/caffeine/tea = 75)
	owner_only = TRUE
	sellprice = ARTIFACT_SELLPRICE

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/tea_master/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, ARTIFACT_GLOW_GREEN)

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/red
	name = "waterskin of red"
	volume = RED_WATERSKIN_VOLUME
	list_reagents = list(/datum/reagent/medicine/healthpot = RED_WATERSKIN_VOLUME)
	is_infinite = FALSE
	sellprice = ARTIFACT_SELLPRICE

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/red/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, ARTIFACT_GLOW_RED)

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/red/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("It regenerates [RED_WATERSKIN_REFILL] drams of health potion every minute.")

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/red/on_reagent_change(changetype)
	. = ..()
	if(reagents.total_volume < volume)
		addtimer(CALLBACK(src, PROC_REF(regenerate)), RED_WATERSKIN_REFILL_DELAY, TIMER_UNIQUE)

/obj/item/reagent_containers/glass/bottle/waterskin/bound/artifact/red/proc/regenerate()
	reagents.add_reagent(/datum/reagent/medicine/healthpot, min(RED_WATERSKIN_REFILL, volume - reagents.total_volume))

/obj/item/endless_bandages
	name = "endless bandages"
	icon = 'icons/roguetown/items/surgery.dmi'
	icon_state = "bandageroll2"
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_HIP
	grid_width = 64
	grid_height = 32
	sellprice = ARTIFACT_SELLPRICE
	var/bandages = ENDLESS_BANDAGES_MAX

/obj/item/endless_bandages/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact, ARTIFACT_GLOW_GREEN)

/obj/item/endless_bandages/examine(mob/user)
	. = ..()
	. += span_info("It holds [bandages] of [ENDLESS_BANDAGES_MAX] bandages.")

/obj/item/endless_bandages/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Use it in hand, or right-click it with a free hand, to take a bandage. A new one grows every minute.")

/obj/item/endless_bandages/attack_self(mob/living/user)
	. = ..()
	take_bandage(user)

/obj/item/endless_bandages/attack_right(mob/user)
	if(item_flags & IN_STORAGE)
		return
	take_bandage(user)

/obj/item/endless_bandages/proc/take_bandage(mob/user)
	if(!bandages)
		to_chat(user, span_warning("[src] has no bandages left."))
		return
	bandages--
	var/obj/item/natural/cloth/bandage/bandage = new(user.drop_location())
	bandage.AddComponent(/datum/component/unsellable, "was grown by magick")
	user.put_in_hands(bandage)
	update_icon_state()
	addtimer(CALLBACK(src, PROC_REF(grow_bandage)), ENDLESS_BANDAGES_DELAY, TIMER_UNIQUE)

/obj/item/endless_bandages/proc/grow_bandage()
	bandages++
	update_icon_state()
	if(bandages < ENDLESS_BANDAGES_MAX)
		addtimer(CALLBACK(src, PROC_REF(grow_bandage)), ENDLESS_BANDAGES_DELAY, TIMER_UNIQUE)

/obj/item/endless_bandages/update_icon_state()
	icon_state = bandages == ENDLESS_BANDAGES_MAX ? "bandageroll2" : "bandageroll1"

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
	sellprice = ARTIFACT_SELLPRICE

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

/obj/item/quiver/mechanized/bow/artifact
	abstract_type = /obj/item/quiver/mechanized/bow/artifact
	smeltresult = null
	sellprice = ARTIFACT_SELLPRICE

/obj/item/quiver/mechanized/bow/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/quiver/mechanized/bow/artifact/goblin_king
	name = "rain of the goblin king"
	endless_ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/stone

/obj/item/quiver/mechanized/bow/artifact/plenty
	name = "quiver of plenty"
	endless_ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/iron/conjured
	endless_ammo_conjured = TRUE

/obj/item/quiver/sling/artifact
	name = "bag of enlarged pebbles"
	endless_ammo_type = /obj/item/ammo_casing/caseless/rogue/sling_bullet/heavy_sling_bullet/conjured
	endless_ammo_conjured = TRUE
	sellprice = ARTIFACT_SELLPRICE

/obj/item/quiver/sling/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/storage/backpack/rogue/backpack/artifact
	name = "backpack of the loot gobblen"
	desc = "For the REALLY discerning goblins to loot an entire ruin and the Duchy empty."
	component_type = /datum/component/storage/concrete/roguetown/backpack/loot
	sellprice = ARTIFACT_SELLPRICE

/obj/item/storage/backpack/rogue/backpack/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/storage/backpack/rogue/satchel/artifact
	name = "satchel of the loot gobblen"
	desc = "For the discerning goblins to loot an entire ruin empty."
	component_type = /datum/component/storage/concrete/roguetown/satchel/loot
	sellprice = ARTIFACT_SELLPRICE

/obj/item/storage/backpack/rogue/satchel/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
