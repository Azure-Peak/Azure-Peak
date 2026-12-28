//drape
/obj/structure/drape/
	plane = -3

/obj/structure/drape/desert
	name = "desert drape"
	desc = "Made from durable fabric, it serves its purpose."
	icon = 'icons/roguetown/desert/drapes.dmi'
	icon_state = "desertdrape"

/obj/structure/drape/raneshen
	name = "raneshen drape"
	desc = "Made from prestigious fabric, a display of wealth."
	icon = 'icons/roguetown/desert/drapes.dmi'
	icon_state = "raneshendrape1"
	color = "#a3a3a3"

/obj/structure/drape/raneshen/Initialize(mapload)
	. = ..()
	icon_state = "raneshendrape[rand(1, 2)]"

//cushion
/obj/structure/bed/rogue/cushion
	name = "ranesheni cushion"
	desc = ""
	icon = 'icons/roguetown/desert/cushions.dmi'
	icon_state = "desertcushion1"
	attacked_sound = 'sound/foley/cloth_rip.ogg'
	break_sound = 'sound/foley/cloth_rip.ogg'
	sleepy = 2
	hidingspot = FALSE
	debris = null
	abstract_type = /obj/structure/bed/rogue/cushion

/obj/structure/bed/rogue/cushion/desert1
	icon_state = "desertcushion1"

/obj/structure/bed/rogue/cushion/desert2
	icon_state = "desertcushion2"

/obj/structure/bed/rogue/cushion/raneshen
	icon_state = "raneshencushion"

//kegs

/// The original hierarchy for barrels and buckets is kind of messy, and I didn't want to refactor it all to have sane subtypes.

/obj/structure/fermentation_keg/sandpot
	name = "sand pot"
	desc = "A common clay pot used for storing and sometimes fermenting fluids. Favoured over wooden barrels in the desert of Raneshen due to the relative scarcity of wood."
	icon = 'icons/roguetown/desert/pots.dmi'
	icon_state = "sandpot1"

/obj/structure/fermentation_keg/fancypot
	name = "fancy pot"
	desc = "Decorative and Practical!"
	icon = 'icons/roguetown/desert/pots.dmi'
	icon_state = "fancypot1"

/obj/structure/fermentation_keg/sandpot/Initialize(mapload)
	. = ..()
	icon_state = "sandpot[rand(1, 2)]"

/obj/structure/fermentation_keg/fancypot/Initialize(mapload)
	. = ..()
	icon_state = "fancypot[rand(1, 2)]"

// Subtypes for sandpots
/obj/structure/fermentation_keg/sandpot/random/water/Initialize(mapload)
	. = ..()
	icon_state = "sandpot1"
	reagents.add_reagent(/datum/reagent/water, rand(0,900))

/obj/structure/fermentation_keg/sandpot/random/beer/Initialize(mapload)
	. = ..()
	icon_state = "sandpot2"
	reagents.add_reagent(/datum/reagent/consumable/ethanol/beer, rand(0,900))

/obj/structure/fermentation_keg/sandpot/random/wine/Initialize(mapload)
	. = ..()
	icon_state = "sandpot2"
	reagents.add_reagent(/datum/reagent/consumable/ethanol/wine, rand(0,900))

/obj/structure/fermentation_keg/sandpot/water/Initialize(mapload)
	. = ..()
	icon_state = "sandpot1"
	reagents.add_reagent(/datum/reagent/water,900)

/obj/structure/fermentation_keg/sandpot/beer/Initialize(mapload)
	. = ..()
	icon_state = "sandpot2"
	reagents.add_reagent(/datum/reagent/consumable/ethanol/beer,900)

/obj/structure/fermentation_keg/sandpot/wine/Initialize(mapload)
	. = ..()
	icon_state = "sandpot2"
	reagents.add_reagent(/datum/reagent/consumable/ethanol/wine,900)

// Subtypes for fancypots
/obj/structure/fermentation_keg/fancypot/random/water/Initialize(mapload)
	. = ..()
	icon_state = "fancypot2"
	reagents.add_reagent(/datum/reagent/water, rand(0,900))

/obj/structure/fermentation_keg/fancypot/random/beer/Initialize(mapload)
	. = ..()
	icon_state = "fancypot2"
	reagents.add_reagent(/datum/reagent/consumable/ethanol/beer, rand(0,900))

/obj/structure/fermentation_keg/fancypot/random/wine/Initialize(mapload)
	. = ..()
	icon_state = "fancypot2"
	reagents.add_reagent(/datum/reagent/consumable/ethanol/wine, rand(0,900))

/obj/structure/fermentation_keg/fancypot/water/Initialize(mapload)
	. = ..()
	icon_state = "fancypot2"
	reagents.add_reagent(/datum/reagent/water,900)

/obj/structure/fermentation_keg/fancypot/beer/Initialize(mapload)
	. = ..()
	icon_state = "fancypot2"
	reagents.add_reagent(/datum/reagent/consumable/ethanol/beer,900)

/obj/structure/fermentation_keg/fancypot/wine/Initialize(mapload)
	. = ..()
	icon_state = "fancypot2"
	reagents.add_reagent(/datum/reagent/consumable/ethanol/wine,900)

///
/obj/machinery/light/rogue/campfire/fireplace/desert
	name = "desert fireplace"
	icon = 'icons/roguetown/desert/fireplace.dmi'
	icon_state = "fireplace1"
	base_state = "fireplace"
	fueluse = 0
	density = FALSE
	anchored = TRUE
	cookonme = FALSE

///////////

/obj/structure/pillar
	name = "pillar"
	desc = ""
	icon = 'icons/roguetown/desert/sandpillar.dmi'
	opacity = 0
	max_integrity = 1000
	density = TRUE
	blade_dulling = DULLING_BASH
	anchored = TRUE
	alpha = 255
	destroy_sound = 'sound/foley/smash_rock.ogg'
	attacked_sound = 'sound/foley/hit_rock.ogg'
	static_debris = list(/obj/item/natural/stone = 10)
	layer = 4.82
	pixel_x = -16
	plane = GAME_PLANE_UPPER

	abstract_type = /obj/structure/pillar

/obj/structure/pillar/sand1
	icon_state = "sandpillar1"

////chairs

/obj/structure/chair/wood/raneshen
	name = "raneshen chair"
	icon = 'icons/roguetown/desert/chairs.dmi'
	icon_state = "raneshenchair"

/obj/structure/chair/wood/rogue/throne/raneshen
	name = "raneshen throne"
	icon_state = "raneshenthrone"
	icon = 'icons/roguetown/desert/throne.dmi'
	pixel_x = -16

/obj/structure/chair/sofa
	name = "old ratty sofa"
	buildstackamount = 1
	item_chair = null

/obj/structure/chair/sofa/left
	icon_state = "sofaend_left"

/obj/structure/chair/sofa/right
	icon_state = "sofaend_right"

/obj/structure/chair/sofa/corner
	icon_state = "sofacorner"

/obj/structure/chair/raneshen_sofa/right
	name = "raneshen sofa"
	icon_state = "raneshensofa_right"
	icon = 'icons/roguetown/desert/chairs.dmi'
	buildstackamount = 1
	item_chair = null

/obj/structure/chair/raneshen_sofa/left
	name = "raneshen sofa"
	icon_state = "raneshensofa_left"
	icon = 'icons/roguetown/desert/chairs.dmi'
	buildstackamount = 1
	item_chair = null

//Sandrocks

/obj/structure/sandrock
	name = "sandrock"
	desc = "A large desert rock protuding from the ground."
	icon_state = "rock1"
	icon = 'icons/roguetown/desert/sandrock.dmi'
	opacity = 0
	max_integrity = 1000
	density = TRUE
	blade_dulling = DULLING_BASH
	anchored = TRUE
	alpha = 255
	destroy_sound = 'sound/foley/smash_rock.ogg'
	attacked_sound = 'sound/foley/hit_rock.ogg'
	static_debris = list(/obj/item/natural/stone = 10)
	pixel_x = -48
	pixel_y = -18
	layer = 4.81
	plane = GAME_PLANE_UPPER

	abstract_type = /obj/structure/sandrock

/obj/structure/sandrock/sandrock1
	icon_state = "sandrock1"

/obj/structure/sandrock/sandrock2
	icon_state = "sandrock2"

/obj/structure/sandrock/sandrock3
	icon_state = "sandrock3"

/obj/structure/sandrock/sandrock4
	icon_state = "sandrock4"

/obj/item/natural/rock/desert
	name = "sand rock"
	icon = 'icons/roguetown/desert/small_sandrock.dmi'
	icon_state = "sandrock1"

/obj/item/natural/rock/desert/Initialize(mapload)
	. = ..()
	icon_state = "sandrock[rand(1,2)]"

//bush

/obj/structure/flora/roguegrass/bush/desert
	name = "saigahorn"
	desc = ""
	icon = 'icons/roguetown/desert/flora.dmi'
	icon_state = "saigahorn1"

/obj/structure/flora/roguegrass/bush/desert/Initialize(mapload)
	. = ..()
	icon_state = "saigahorn[rand(1, 3)]"

/obj/structure/flora/roguegrass/bush/desertshrub
	name = "treelet"
	desc = "A rounded bush-like tree or perhaps tree-like bush native to Raneshen. A valuable source of wood in the sparse desert."
	icon = 'icons/roguetown/desert/flora.dmi'
	icon_state = "bushshrub1"
	attacked_sound = 'sound/misc/woodhit.ogg'
	max_integrity = 100
	debris = list(/obj/item/natural/fibers = 1, /obj/item/grown/log/tree/stick = 1, /obj/item/grown/log/tree/small = 1)

/obj/structure/flora/roguegrass/bush/desertshrub/Initialize(mapload)
	. = ..()
	icon_state = "bushshrub[pick(1,2)]"

/obj/structure/flora/roguetree/palm
	name = "palm tree"
	desc = "Scant, precious shade."
	icon = 'icons/roguetown/desert/bigpalm.dmi'
	icon_state = "palm1"
	stump_type = /obj/structure/flora/roguetree/stump/palm
	pixel_x = -32
	opacity = 0 //palm trees are skinny
	density = 0

/obj/structure/flora/roguetree/palm/Initialize(mapload)
	. = ..()
	icon_state = "palm[rand(1,2)]"

/obj/structure/flora/roguetree/stump/palm
	name = "tree stump"
	desc = "Shade no more."
	icon_state = "palmstump1"
	icon = 'icons/roguetown/desert/bigpalm.dmi'
	stump_type = null
	pixel_x = -32
	density = 0

/obj/structure/flora/roguetree/stump/palm/Initialize(mapload)
	. = ..()
	icon_state = "palmstump[rand(1,2)]"

//Stairs

/obj/structure/stairs/desert
	name = "sand stairs"
	icon = 'icons/roguetown/desert/sandstairs.dmi'
	icon_state = "sandstairs"
	max_integrity = 600

// Effects
/obj/effect/decal/edge/desert_gray
	color = "#655653"

/obj/effect/decal/edge_corner/desert_gray
	color = "#655653"

//Decor
/obj/structure/vase
	name = "fancy pot"
	desc = "Decorative and Practical!"
	icon = 'icons/roguetown/desert/pots.dmi'
	icon_state = "fancypot1"
	anchored = TRUE
	opacity = FALSE
	density = TRUE
	max_integrity = 100

/obj/structure/flora/roguegrass/desertgrass
	name = "desert grass"
	desc = "Dry grass struggling to survive in the arid climate."
	icon = 'icons/roguetown/desert/flora.dmi'
	icon_state = "desertgrass1"

/obj/structure/flora/roguegrass/desertgrass/update_icon()
	icon_state = "desertgrass[rand(1, 5)]"
