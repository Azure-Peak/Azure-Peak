/obj/item/nightsoil_pot
	name = "endless potte of nitesoil"
	desc = "A clay pot taken from a goblin's camp. No matter how much is emptied from it, it always refills itself. Do the goblins actually use this to relieve themselves?"
	icon = 'icons/roguetown/items/cooking.dmi'
	icon_state = "clayporcelainpotraw"
	w_class = WEIGHT_CLASS_NORMAL
	grid_width = 64
	grid_height = 64
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE
	var/portions = NIGHTSOIL_POT_PORTIONS
	var/refill_day = 0

/obj/item/nightsoil_pot/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/nightsoil_pot/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "smells too much")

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
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/natural/restoring_whetstone/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/reagent_containers/glass/bucket/holding
	name = "bucket of holding"
	desc = "It's like a normal bucket, but when you look inside, its bottom seems to go on forever."
	volume = HOLDING_BUCKET_VOLUME
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/reagent_containers/glass/bucket/holding/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous", DUNGEON_UNIQUE_GLOW_PURPLE)

/obj/item/fishing/bait/endless
	name = "bait of endless renewal"
	desc = "A highly palatable dough that seems to never deplete despite being eaten by a fish. Fishes have been observed to chew endlessly on it without seemingly gaining anything."
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/fishing/bait/endless/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/structure/haybale/abundance
	name = "haybale of ever abundance"
	desc = "When the leylines ripped open in Tarichea, it is said that a certain bale of hay was connected to the realm of abundance, or as some scholars say, the realm of hay. These magickal, glowing haybales are widely sought after."
	resistance_flags = INDESTRUCTIBLE
	flags_1 = CHECK_RICOCHET_1 | NODECONSTRUCT_1
	feed = HAY_BALE_MAX
	infinite_feed = TRUE
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/structure/haybale/abundance/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/fishingrod/alwyn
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
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/fishingrod/alwyn/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/cooking/pan/blacksteel/holding
	name = "blacksteel frying pan of holding"
	desc = "A great frying pan that can hold more than the usual amount of goods."
	storage_type = /datum/component/storage/concrete/grid/food/cooking/pan/holding
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/cooking/pan/blacksteel/holding/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/needle/infinity
	name = "needle of infinity"
	desc = "A magically blessed needle said to never run out of thread, and sew armor just as fast."
	infinite = TRUE
	repair_multiplier = INFINITY_NEEDLE_REPAIR_MULT
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/needle/infinity/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/rogueweapon/hammer/steel/malum
	name = "hammer of Malum"
	desc = "A glowing hammer that repairs twice as fast and makes masterwork gears easily. Said to be blessed by Malum himself and never tires the smith. Work, work until the dae you die, until your work is perfect, and work some more!"
	quality = MALUM_HAMMER_QUALITY
	repair_multiplier = MALUM_HAMMER_REPAIR_MULT
	tireless = TRUE
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/rogueweapon/hammer/steel/malum/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/reagent_containers/glass/bottle/waterskin/everflowing
	name = "waterskin of everflowing abundance"
	desc = "A waterskin that can only hold water, but holds an infinite amount of clean water."
	list_reagents = list(/datum/reagent/water = 75)
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/reagent_containers/glass/bottle/waterskin/everflowing/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/reagent_containers/glass/bottle/waterskin/everflowing/on_reagent_change(changetype)
	. = ..()
	if(reagents.total_volume < volume || length(reagents.reagent_list) > 1)
		addtimer(CALLBACK(src, PROC_REF(refill)), 1, TIMER_UNIQUE)

/obj/item/reagent_containers/glass/bottle/waterskin/everflowing/proc/refill()
	for(var/datum/reagent/contained as anything in reagents.reagent_list.Copy())
		if(contained.type != /datum/reagent/water)
			reagents.del_reagent(contained.type)
	if(reagents.total_volume < volume)
		reagents.add_reagent(/datum/reagent/water, volume - reagents.total_volume)

/obj/item/reagent_containers/glass/bottle/waterskin/bound/first_warden
	name = "waterskin of the first warden"
	desc = "A waterskin said to be blessed and enchanted for the first warden of Azuria, Elanthil of Rosawood, who was later ennobled as a knight and then disappeared on a ship to Etrusca shortly after. This waterskin must be bound to an owner, can only be sipped from by said owner, and contains an infinite mixture of water, lumpy etruccino, and tea."
	list_reagents = list(/datum/reagent/water = 25, /datum/reagent/consumable/caffeine/coffee/cheese = 25, /datum/reagent/consumable/caffeine/tea = 25)
	owner_only = TRUE
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/reagent_containers/glass/bottle/waterskin/bound/first_warden/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous", DUNGEON_UNIQUE_GLOW_RED)

/obj/item/reagent_containers/glass/bottle/waterskin/bound/drunkard
	name = "waterskin of the drunkard"
	desc = "Its content tastes like beer-flavored piss. But it is good piss."
	list_reagents = list(/datum/reagent/consumable/ethanol/beer = 75)
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/reagent_containers/glass/bottle/waterskin/bound/drunkard/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous", DUNGEON_UNIQUE_GLOW_YELLOW)

/obj/item/reagent_containers/glass/bottle/waterskin/bound/tea_master
	name = "waterskin of tea master"
	desc = "Said to be left here by a Lingyuese or Kazengunese tea master. It produces an infinite amount of high quality tea, but can only be sipped from by its owner, such are its jealous runes!"
	list_reagents = list(/datum/reagent/consumable/caffeine/tea = 75)
	owner_only = TRUE
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/reagent_containers/glass/bottle/waterskin/bound/tea_master/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous", DUNGEON_UNIQUE_GLOW_GREEN)

/obj/item/goblin_horn
	name = "warhorn of the goblin king"
	desc = "It is unknown whether a goblin king really exists. What is for certain, though, is that blowing this horn will summon goblins from out of nowhere."
	icon = 'icons/obj/items/signalhorn.dmi'
	icon_state = "signalhorn"
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_NECK
	w_class = WEIGHT_CLASS_NORMAL
	grid_height = 64
	grid_width = 32
	sellprice = DUNGEON_UNIQUE_SELLPRICE
	COOLDOWN_DECLARE(horn_cooldown)

/obj/item/goblin_horn/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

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

/obj/item/clothing/mask/cigarette/rollie/zigar/infinite
	name = "infinite zigar"
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/clothing/mask/cigarette/rollie/zigar/infinite/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/clothing/mask/cigarette/rollie/zigar/infinite/process()
	smoketime = initial(smoketime)
	if(reagents.total_volume < reagents.maximum_volume)
		reagents.clear_reagents()
		reagents.add_reagent_list(list_reagents)
	return ..()

/obj/item/clothing/mask/cigarette/rollie/zigar/infinite/attack_self(mob/user)
	if(lit)
		extinguish()
		return
	return ..()

/obj/item/quiver/mechanized/bow/goblin_king
	name = "rain of the goblin king"
	endless_ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/stone
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/quiver/mechanized/bow/goblin_king/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/quiver/mechanized/bow/plenty
	name = "quiver of plenty"
	endless_ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/iron/conjured
	endless_ammo_conjured = TRUE
	smeltresult = null
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/quiver/mechanized/bow/plenty/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/quiver/sling/enlarged_pebbles
	name = "bag of enlarged pebbles"
	endless_ammo_type = /obj/item/ammo_casing/caseless/rogue/sling_bullet/heavy_sling_bullet/conjured
	endless_ammo_conjured = TRUE
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/quiver/sling/enlarged_pebbles/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/storage/backpack/rogue/backpack/loot_gobblen
	name = "backpack of the loot gobblen"
	component_type = /datum/component/storage/concrete/roguetown/backpack/loot
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/storage/backpack/rogue/backpack/loot_gobblen/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")

/obj/item/storage/backpack/rogue/satchel/loot_gobblen
	name = "satchel of the loot gobblen"
	component_type = /datum/component/storage/concrete/roguetown/satchel/loot
	sellprice = DUNGEON_UNIQUE_SELLPRICE

/obj/item/storage/backpack/rogue/satchel/loot_gobblen/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/dungeon_unique, "is too famous")
