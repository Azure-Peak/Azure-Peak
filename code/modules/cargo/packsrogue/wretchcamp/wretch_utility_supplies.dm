/datum/supply_pack/rogue/medical_utility_wretch
	group = "Illicit Utility Supplies"
	crate_name = "suspicious crate"
	crate_type = /obj/structure/closet/crate/chest/merchant

/datum/supply_pack/rogue/medical_utility_wretch/smokebomb
	name = "Smoke Bomb III Pack"
	cost =	20
	contains = list(
					/obj/item/explosive/impact/smoke/bomb,
					/obj/item/explosive/impact/smoke/bomb,
					/obj/item/explosive/impact/smoke/bomb
				)

/datum/supply_pack/rogue/medical_utility_wretch/bottlebombs
	name = "Bottle Bomb V Pack"
	cost = 35
	contains = list(
					/obj/item/explosive/fused/bottle,
					/obj/item/explosive/fused/bottle,
					/obj/item/explosive/fused/bottle,
					/obj/item/explosive/fused/bottle,
					/obj/item/explosive/fused/bottle
				)

/datum/supply_pack/rogue/medical_utility_wretch/goldleech
	name = "Goldleech III Pack"
	cost = 30
	contains = list(
					/obj/item/goldleech,
					/obj/item/goldleech,
					/obj/item/goldleech
				)

/datum/supply_pack/rogue/medical_utility_wretch/lockpicks
	name = "Ring of Lockpicks, III"
	cost = 15 //Cheaper, because Matthiosian miracles exist
	contains = list(/obj/item/lockpickring/mundane)

/datum/supply_pack/rogue/medical_utility_wretch/prybar
	name = "Prybar"
	cost = 30 //Cheaper, because Matthiosian miracles exist
	contains = list(/obj/item/prybar)

/datum/supply_pack/rogue/medical_utility_wretch/castificopick
	name = "Key of Liberation"
	cost =	100 //Significantly cheaper than the bath-house because wretches have access to the LIBERTAS.
	contains = list(/obj/item/castifico_key/liberation)

/datum/supply_pack/rogue/medical_utility_wretch/grapplinghook
	name =	"Grappling Hook"
	cost =	200 //Still extremely expensive compared to artificer but considering you need a virtue/soft antagonist to lead you here. IDC anymore.
	contains = list(/obj/item/grapplinghook)

/datum/supply_pack/rogue/medical_utility_wretch/replica_red_ring
	name = "Replica Red Ring"
	cost = REPLICA_GLOW_RING_COST
	contains = list(/obj/item/clothing/ring/glow/replica/red)

/datum/supply_pack/rogue/medical_utility_wretch/replica_blue_ring
	name = "Replica Blue Ring"
	cost = REPLICA_GLOW_RING_COST
	contains = list(/obj/item/clothing/ring/glow/replica/blue)

/datum/supply_pack/rogue/medical_utility_wretch/replica_green_ring
	name = "Replica Green Ring"
	cost = REPLICA_GLOW_RING_COST
	contains = list(/obj/item/clothing/ring/glow/replica/green)

//Technically medical but this bloats up the category less (artificer is still tenfold cheaper for these)

/datum/supply_pack/rogue/medical_utility_wretch/prarmlbrz
	name = "Prosthetic Bronze Arm (L)"
	cost = 120
	contains = list(/obj/item/bodypart/l_arm/prosthetic/bronzeleft)

/datum/supply_pack/rogue/medical_utility_wretch/prarmrbrz
	name = "Prosthetic Bronze Arm (R)"
	cost = 120
	contains = list(/obj/item/bodypart/r_arm/prosthetic/bronzeright)

/datum/supply_pack/rogue/medical_utility_wretch/prleglbrz
	name = "Prosthetic Bronze Leg (L)"
	cost = 80
	contains = list(/obj/item/bodypart/l_leg/prosthetic/bronzeleft)

/datum/supply_pack/rogue/medical_utility_wretch/prlegrbrz
	name = "Prosthetic Bronze Leg (R)"
	cost = 80
	contains = list(/obj/item/bodypart/r_leg/prosthetic/bronzeright)
