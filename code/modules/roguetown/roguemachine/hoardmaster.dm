/obj/structure/roguemachine/Hoardmaster
	name = ""
	desc = ""
	icon = 'icons/roguetown/misc/96x96.dmi'
	icon_state = "Hoardmaster"
	density = TRUE
	blade_dulling = DULLING_BASH
	max_integrity = 0
	anchored = TRUE
	layer = ABOVE_MOB_LAYER
	var/upgrade_flags


/obj/structure/roguemachine/Hoardmaster/Initialize(mapload)
	. = ..()
	update_icon()
	var/namechance = rand(1,6)
	switch(namechance)
		if(1)
			name = "Hoardmaster Skyblue"
		if(2)
			name = "Hoardmaster Thea"
		if(3)
			name = "Hoardmaster Radagon"
		if(4)
			name = "Hoardmaster Shiver"
		if(5)
			name = "Hoardmaster Deathbringer"
		if(6)
			name = "Hoardmaster Darkstalker"

/obj/structure/roguemachine/Hoardmaster/examine(mob/user)
	. = ..()
	if(user.mind?.has_antag_datum(/datum/antagonist/bandit))
		. += "Formerly a covetous creature, this one now shares its Hoard with the Freefolk. Protecting the transactor's Hoard, and trading it for Favor."
		return
	else
		. += "Some mean looking statue of a dragon. Something about it makes me uneasy, like its eyes are following me."
		return

/obj/structure/roguemachine/Hoardmaster/proc/get_unlocked_cats(mob/user)
	var/list/unlocked_cats = list("Things")
	switch(user.advjob)
		if("Brigand")
			unlocked_cats+="Brigand"
		if("Sellsword")
			unlocked_cats+="Sellsword"
		if("Hedge Alchemist")
			unlocked_cats+="Alchemist"
		if("Hedge Knight")
			unlocked_cats+="Knight"
		if("Hedge Mage")
			unlocked_cats+="Mage"
		if("Knave")
			unlocked_cats+="Knave"
		if("Iconoclast")
			unlocked_cats+="Iconoclast"
	return unlocked_cats

/obj/structure/roguemachine/Hoardmaster/proc/get_pack_section(datum/supply_pack/pack)
	var/static/list/sections_by_path = list(
		/obj/item/clothing/gloves/roguetown/knuckles = "Weapons",
		/obj/item/clothing/mask/cigarette = "Smokes & Powders",
		/obj/item/clothing/neck/roguetown/talkstone = "Trinkets",
		/obj/item/clothing/neck/roguetown/blkknight = "Trinkets",
		/obj/item/clothing/ring = "Trinkets",
		/obj/item/clothing/head = "Head",
		/obj/item/clothing/mask = "Head",
		/obj/item/clothing/neck = "Neck",
		/obj/item/clothing/suit = "Body",
		/obj/item/clothing/wrists = "Arms",
		/obj/item/clothing/gloves = "Arms",
		/obj/item/clothing/under = "Legs",
		/obj/item/clothing/shoes = "Legs",
		/obj/item/rogueweapon/shield = "Shields",
		/obj/item/rogueweapon/scabbard = "Belts & Bags",
		/obj/item/rogueweapon/spellbook = "Trinkets",
		/obj/item/rogueweapon = "Weapons",
		/obj/item/gun = "Ranged",
		/obj/item/quiver = "Ranged",
		/obj/item/storage/belt/rogue/surgery_bag = "Supplies",
		/obj/item/storage/belt/rogue/leather/tossbelt = "Ranged",
		/obj/item/storage = "Belts & Bags",
		/obj/item/twstrap = "Belts & Bags",
		/obj/item/explosive = "Explosives",
		/obj/item/reagent_containers/food = "Food",
		/obj/item/reagent_containers/powder = "Smokes & Powders",
		/obj/item/reagent_containers/glass/bottle/rogue = "Potions",
		/obj/item/reagent_containers/glass/bottle/alchemical = "Potions",
		/obj/item/bodypart = "Prosthetics",
		/obj/item/scomstone = "Trinkets",
		/obj/item/scrying = "Trinkets",
		/obj/item/mattcoin = "Trinkets",
		/obj/item/goldleech = "Trinkets",
		/obj/structure/closet/crate = "Crates",
	)
	var/first_path = pack.contains[1]
	for(var/section_path in sections_by_path)
		if(ispath(first_path, section_path))
			return sections_by_path[section_path]
	return "Supplies"

/obj/structure/roguemachine/Hoardmaster/attack_hand(mob/living/user)
	if(!HAS_TRAIT(user, TRAIT_FREEMAN))
		return
	. = ..()
	if(.)
		return
	if(!ishuman(user))
		return
	user.changeNext_move(CLICK_CD_INTENTCAP)

/obj/structure/roguemachine/Hoardmaster/ui_state(mob/user)
	return GLOB.human_adjacent_state

/obj/structure/roguemachine/Hoardmaster/ui_interact(mob/user, datum/tgui/ui)
	if(!ishuman(user) || !HAS_TRAIT(user, TRAIT_FREEMAN) || !user.mind?.has_antag_datum(/datum/antagonist/bandit))
		ui?.close()
		return
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "Hoardmaster", "Wishes for the Free")
		ui.open()

/obj/structure/roguemachine/Hoardmaster/ui_data(mob/user)
	var/list/data = list()
	var/datum/antagonist/bandit/B = user.mind?.has_antag_datum(/datum/antagonist/bandit)
	data["favor"] = B ? B.favor : 0
	return data

/obj/structure/roguemachine/Hoardmaster/ui_static_data(mob/user)
	var/list/data = list()
	var/list/unlocked_cats = get_unlocked_cats(user)
	data["categories"] = unlocked_cats
	var/list/pax = list()
	for(var/pack in SSmerchant.supply_packs)
		var/datum/supply_pack/PA = SSmerchant.supply_packs[pack]
		if(PA.group in unlocked_cats)
			pax += PA
	var/list/packs = list()
	for(var/datum/supply_pack/PA in sortList(pax))
		packs += list(list(
			"path" = "[PA.type]",
			"name" = PA.name,
			"group" = PA.group,
			"count" = length(PA.contains),
			"cost" = PA.cost,
			"section" = get_pack_section(PA),
			"has_stats" = item_has_stat_card(PA.contains[1]) ? TRUE : FALSE,
		) + PA.get_display_icon())
	data["packs"] = packs
	return data

/obj/structure/roguemachine/Hoardmaster/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	var/mob/living/carbon/human/M = usr
	if(!istype(M) || !HAS_TRAIT(M, TRAIT_FREEMAN))
		return
	if(!M.canUseTopic(src, BE_CLOSE))
		return
	if(action != "buy" && action != "preview")
		return
	var/datum/antagonist/bandit/B = M.mind?.has_antag_datum(/datum/antagonist/bandit)
	if(!B)
		return
	var/path = text2path(params["path"])
	if(!ispath(path, /datum/supply_pack))
		message_admins("silly MOTHERFUCKER [M.key] IS TRYING TO BUY A [path] WITH THE HOARDMASTER")
		return
	var/datum/supply_pack/PA = SSmerchant.supply_packs[path]
	if(!PA || !(PA.group in get_unlocked_cats(M)))
		return TRUE
	if(action == "preview")
		show_item_stats(M, PA.contains)
		return FALSE
	var/cost = PA.cost
	if(B.favor >= cost)
		B.favor -= cost
		playsound(loc, 'sound/misc/hoardmasterpurchase.ogg', 80, FALSE, -1)
	else
		say("Earn your keep first!")
		return TRUE
	var/shoplength = PA.contains.len
	var/l
	for(l=1,l<=shoplength,l++)
		var/pathi = pick(PA.contains)
		var/atom/hmasteritem = new pathi(get_turf(M))
		hmasteritem.flags_1 |= HOARDMASTER_SPAWNED_1
		if(istype(hmasteritem, /obj/item))
			var/obj/item/newitem = hmasteritem
			newitem.mark_as_worn()
			newitem.sellprice = 0
			if(newitem.smeltresult)
				newitem.smeltresult = /obj/item/natural/ash
			if(newitem.salvage_result)
				newitem.salvage_result = /obj/item/natural/ash
	M.changeNext_move(CLICK_CD_INTENTCAP)
	return TRUE

/obj/structure/roguemachine/hoardbarrier //Blocks sprite locations
	name = ""
	desc = "Formerly a covetous creature, this one now shares its Hoard with the Freefolk. Protecting the transactor's Hoard, and trading it for Favor."
	icon = 'icons/roguetown/underworld/underworld.dmi'
	icon_state = "spiritpart"
	density = TRUE
	anchored = TRUE
