/datum/supply_pack
	var/name = "Crate"
	var/group = ""
	var/hidden = FALSE
	var/contraband = FALSE
	var/cost = 700 // Minimum cost, or infinite points are possible.
	var/proprietor_cost
	var/access = FALSE
	var/access_any = FALSE
	var/list/contains = null
	var/crate_name = "crate"
	var/desc = ""//no desc by default
	var/crate_type = /obj/structure/closet/crate
	var/no_name_quantity = FALSE // If TRUE, do not display the name as "[Name] x [Amount]".
	var/not_in_public = FALSE // If true, this pack will not be listed in the public goldface.
	var/dangerous = FALSE // Should we message admins?
	var/special = FALSE //Event/Station Goals/Admin enabled packs
	var/special_enabled = FALSE
	var/DropPodOnly = FALSE//only usable by the Bluespace Drop Pod via the express cargo console
	var/admin_spawned = FALSE
	var/small_item = FALSE //Small items can be grouped into a single crate.
	var/ship_qty_min = 1
	var/ship_qty_max = 1
	var/list/display_icon

/datum/supply_pack/New()
	..()
	var/lim = round(cost * 0.1)
	cost = rand(cost-lim, cost+lim)
	if(cost < 1)
		cost = 1

/datum/supply_pack/proc/get_display_icon()
	if(display_icon)
		return display_icon
	display_icon = list()
	if(!length(contains))
		return display_icon
	var/atom/display_path = contains[1]
	if(!ispath(display_path, /atom))
		return display_icon
	display_icon["icon"] = "[initial(display_path.icon)]"
	display_icon["icon_state"] = initial(display_path.icon_state)
	return display_icon

/datum/supply_pack/proc/has_stat_card()
	for(var/path in contains)
		if(item_has_stat_card(path))
			return TRUE
	return FALSE

/datum/supply_pack/proc/generate(atom/A, datum/fund/paying_account)
	var/obj/structure/closet/crate/C
	if(paying_account)
		C = new /obj/structure/closet/crate(A)
		C.name = "[crate_name] - Purchased by [paying_account.name]"
	else
		C = new crate_type(A)
		C.name = crate_name
	if(access)
		C.req_access = list(access)
	if(access_any)
		C.req_one_access = access_any

	fill(C)
	return C

/datum/supply_pack/proc/fill(obj/structure/closet/crate/C)
	if (admin_spawned)
		for(var/item in contains)
			var/atom/A = new item(C)
			A.flags_1 |= ADMIN_SPAWNED_1
	else
		for(var/item in contains)
			new item(C)
