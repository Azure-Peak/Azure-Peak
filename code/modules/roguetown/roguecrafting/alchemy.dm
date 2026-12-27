/datum/crafting_recipe/roguetown/alchemy
	abstract_type = /datum/crafting_recipe/roguetown/alchemy
	req_table = FALSE
	verbage_simple = "mix"
	skillcraft = /datum/skill/craft/alchemy
	subtype_reqs = TRUE
	structurecraft = /obj/structure/fluff/alch

/datum/crafting_recipe/roguetown/alchemy/bbomb
	name = "bottle bomb"
	category = "Table"
	result = list(/obj/item/explosive/fused/bottle)
	reqs = list(/obj/item/reagent_containers/glass/bottle = 1, /obj/item/natural/ash = 2, /obj/item/rogueore/coal = 1, /obj/item/natural/cloth = 1)
	craftdiff = 2

/datum/crafting_recipe/roguetown/alchemy/ozium
	name = "ozium"
	category = "Table"
	result = list(/obj/item/reagent_containers/powder/ozium)
	reqs = list(/obj/item/natural/ash = 2, /datum/reagent/berrypoison = 2, /obj/item/reagent_containers/food/snacks/grown/rogue/swampweeddry = 1)
	craftdiff = 2

/datum/crafting_recipe/roguetown/alchemy/ozium_3x
	name = "ozium (x3)"
	category = "Table"
	result = list(/obj/item/reagent_containers/powder/ozium,
					/obj/item/reagent_containers/powder/ozium,
					/obj/item/reagent_containers/powder/ozium)
	reqs = list(/obj/item/natural/ash = 3, /datum/reagent/berrypoison = 3, /obj/item/reagent_containers/food/snacks/grown/rogue/swampweeddry = 2)
	craftdiff = 3

/datum/crafting_recipe/roguetown/alchemy/moon
	name = "moondust"
	category = "Table"
	result = list(/obj/item/reagent_containers/powder/moondust)
	reqs = list(/obj/item/natural/ash = 2, /obj/item/reagent_containers/food/snacks/grown/rogue/pipeweeddry = 1, /datum/reagent/berrypoison = 2)
	craftdiff = 2

/datum/crafting_recipe/roguetown/alchemy/moon_3x
	name = "moondust (x3)"
	category = "Table"
	result = list(/obj/item/reagent_containers/powder/moondust,
					/obj/item/reagent_containers/powder/moondust,
					/obj/item/reagent_containers/powder/moondust
				)
	reqs = list(/obj/item/natural/ash = 3, /obj/item/reagent_containers/food/snacks/grown/rogue/pipeweeddry = 2, /datum/reagent/berrypoison = 3)
	craftdiff = 3

/datum/crafting_recipe/roguetown/alchemy/moon_purest
	name = "purified moondust"
	category = "Table"
	result = list(/obj/item/reagent_containers/powder/moondust_purest)
	reqs = list(/obj/item/reagent_containers/powder/moondust = 1, /datum/reagent/buff/speed = 15, /datum/reagent/buff/endurance = 15)
	craftdiff = 4

/datum/crafting_recipe/roguetown/alchemy/moon_purest_3x
	name = "purified moondust (x3)"
	category = "Table"
	result = list(/obj/item/reagent_containers/powder/moondust_purest,
					/obj/item/reagent_containers/powder/moondust_purest,
					/obj/item/reagent_containers/powder/moondust_purest
				)
	reqs = list(/obj/item/reagent_containers/powder/moondust = 3, /datum/reagent/buff/speed = 30, /datum/reagent/buff/endurance = 30)
	craftdiff = 5

/datum/crafting_recipe/roguetown/alchemy/spice_compost
	name = "spice (compost)"
	category = "Table"
	result = list(/obj/item/reagent_containers/powder/spice)
	reqs = list(/obj/item/natural/ash = 2, /obj/item/compost = 2, /datum/reagent/berrypoison = 2)
	craftdiff = 3

/datum/crafting_recipe/roguetown/alchemy/spice_compost_3x
	name = "spice (compost) (x3)"
	category = "Table"
	result = list(/obj/item/reagent_containers/powder/spice,
					/obj/item/reagent_containers/powder/spice,
					/obj/item/reagent_containers/powder/spice
				)
	reqs = list(/obj/item/natural/ash = 3, /obj/item/compost = 3, /datum/reagent/berrypoison = 3)
	craftdiff = 4

/datum/crafting_recipe/roguetown/alchemy/spice_poo
	name = "spice (nightsoil)"
	category = "Table"
	result = list(/obj/item/reagent_containers/powder/spice)
	reqs = list(/obj/item/natural/ash = 2, /obj/item/natural/poo = 1, /datum/reagent/berrypoison = 2)
	craftdiff = 3

/datum/crafting_recipe/roguetown/alchemy/spice_poo_3x
	name = "spice (nightsoil) (x3)"
	category = "Table"
	result = list(/obj/item/reagent_containers/powder/spice,
					/obj/item/reagent_containers/powder/spice,
					/obj/item/reagent_containers/powder/spice
				)
	reqs = list(/obj/item/natural/ash = 3, /obj/item/natural/poo = 2, /datum/reagent/berrypoison = 3)
	craftdiff = 4

/datum/crafting_recipe/roguetown/alchemy/herozium
	name = "herozium"
	category = "Table"
	result = list(/obj/item/reagent_containers/powder/herozium)
	reqs = list(/obj/item/reagent_containers/powder/ozium = 1, /datum/reagent/buff/strength = 15, /obj/item/natural/ash = 2)
	craftdiff = 4

/datum/crafting_recipe/roguetown/alchemy/herozium_3x
	name = "herozium (x3)"
	category = "Table"
	result = list(/obj/item/reagent_containers/powder/herozium,
					/obj/item/reagent_containers/powder/herozium,
					/obj/item/reagent_containers/powder/herozium
				)
	reqs = list(/obj/item/reagent_containers/powder/ozium = 3, /datum/reagent/buff/strength = 30, /obj/item/natural/ash = 3)
	craftdiff = 5

/datum/crafting_recipe/roguetown/alchemy/starsugar
	name = "starsugar"
	category = "Table"
	result = list(/obj/item/reagent_containers/powder/starsugar)
	reqs = list(/obj/item/alch/solardust = 1, /obj/item/alch/salvia = 1, /datum/reagent/medicine/strongmana = 15, /obj/item/alch/sleep_powder = 1)
	craftdiff = 4

/datum/crafting_recipe/roguetown/alchemy/starsugar_3x
	name = "starsugar (x3)"
	category = "Table"
	result = list(/obj/item/reagent_containers/powder/starsugar,
					/obj/item/reagent_containers/powder/starsugar,
					/obj/item/reagent_containers/powder/starsugar
				)
	reqs = list(/obj/item/alch/solardust = 2, /obj/item/alch/salvia = 2, /datum/reagent/medicine/strongmana = 30, /obj/item/alch/sleep_powder = 2)
	craftdiff = 5

/datum/crafting_recipe/roguetown/alchemy/quicksilver
	name = "quicksilver"
	category = "Table"
	result = list(/obj/item/quicksilver = 1)
	reqs = list(/obj/item/reagent_containers/food/snacks/grown/rogue/fyritius/bloodied = 1, /datum/reagent/water/blessed = 45, /obj/item/natural/cloth = 1, /obj/item/alch/silverdust = 1)
	craftdiff = 4

/datum/crafting_recipe/roguetown/alchemy/qsabsolution
	name = "absolving silver"
	category = "Basic Transmutation"
	req_table = FALSE
	result = list(/obj/item/quicksilver/luxinfused = 1)
	reqs = list(/obj/item/reagent_containers/food/snacks/grown/rogue/fyritius/bloodied = 1, /datum/reagent/water/blessed = 45, /obj/item/natural/cloth = 1, /obj/item/alch/silverdust = 1)
	craftdiff = 0
	verbage_simple = "transmute"
	structurecraft = null

/datum/crafting_recipe/roguetown/alchemy/transisdust
	name = "sui dust"
	category = "Table"
	result = list(/obj/item/alch/transisdust)
	reqs = list(/obj/item/herbseed/taraxacum = 1, /obj/item/herbseed/hypericum = 1, /obj/item/herbseed/salvia = 1)
	craftdiff = 3

//Hard to craft but feasable, will give ONE vial but that has 10 units so, enough to cure 2 people if they ration it.
/datum/crafting_recipe/roguetown/alchemy/curerot
	name = "rot cure potion"
	category = "Table"
	result = list(/obj/item/reagent_containers/glass/bottle/alchemical/rogue/rotcure = 1)
	reqs = list(/obj/item/reagent_containers/glass/bottle/alchemical = 1, /obj/item/reagent_containers/food/snacks/grown/rogue/fyritius = 1, /obj/item/heart_blood_vial/filled = 2, /obj/item/alch/viscera = 2)
	craftdiff = 5	//Master-level

/datum/crafting_recipe/roguetown/alchemy/paralytic_venom
	name = "paralytic venom activation"
	category = "Table"
	result = list(/obj/item/reagent_containers/glass/bottle/alchemical/spidervenom_paralytic = 1)
	reqs = list(/obj/item/reagent_containers/spidervenom_inert = 2, /obj/item/reagent_containers/powder/moondust = 1, /obj/item/reagent_containers/glass/bottle/alchemical = 1)
	craftdiff = 5
	verbage_simple = "mix"

/datum/crafting_recipe/roguetown/alchemy/revival_potion
	name = "revival potion"
	category = "Table"
	result = list(/obj/item/reagent_containers/glass/bottle/revival = 1)
	reqs = list(/obj/item/reagent_containers/food/snacks/eoran_aril/auric = 1,
					/obj/item/alch/viscera = 2,
				/obj/item/reagent_containers/glass/bottle/alchemical,
				/obj/item/reagent_containers/spidervenom_inert = 1,
				/obj/item/alch/horn = 1)
	craftdiff = 5
	verbage_simple = "mix"

/datum/crafting_recipe/roguetown/alchemy/revival_potion_spider
	name = "revival potion"
	category = "Table"
	result = list(/obj/item/reagent_containers/glass/bottle/revival = 1)
	reqs = list(/obj/item/reagent_containers/food/snacks/eoran_aril/auric = 1,
					/obj/item/alch/viscera = 2,
				/obj/item/reagent_containers/glass/bottle/alchemical,
				/obj/item/reagent_containers/spidervenom_inert = 3)
	craftdiff = 5
	verbage_simple = "mix"

/obj/item/trans_table_upgrade
	name = "Transmutation Equipment Kit"
	desc = "An expensive and difficult endeavor to forge: a complete set of equipment that can be used to upgrade a mundane alchemy station into a transmutative laboratory."
	icon = 'icons/roguetown/misc/gadgets.dmi'
	icon_state = "atinkerkit"
	grid_height = 64
	grid_width = 64

/obj/item/trans_table_upgrade/attack_obj(obj/O, mob/living/user)
	. = ..()
	if(istype(O, /obj/structure/fluff/alch) && !istype(O, /obj/structure/fluff/alch/trans))
		var/newloc = get_turf(O)
		user.visible_message(span_notice("[user] tinkers with [O], setting up an advanced alchemical workspace!"), span_notice("I set out my tools and upgrade [O]."))
		qdel(O)
		new /obj/structure/fluff/alch/trans(newloc)
		qdel(src)

/datum/crafting_recipe/roguetown/alchemy/transmutation_equipment
	name = "transmutation equipment"
	category = "Table"
	result = list(/obj/item/trans_table_upgrade)
	reqs = list(/obj/item/ingot/purifiedaalloy = 2)
	craftdiff = 1
	verbage_simple = "forge"

/// bottle craft

/datum/crafting_recipe/roguetown/alchemy/glassbottles
	name = "alchemy bottles"
	category = "Containers"
	result = list(/obj/item/reagent_containers/glass/bottle/alchemical, /obj/item/reagent_containers/glass/bottle/alchemical, /obj/item/reagent_containers/glass/bottle/alchemical, /obj/item/reagent_containers/glass/bottle/alchemical, /obj/item/reagent_containers/glass/bottle/alchemical, /obj/item/reagent_containers/glass/bottle/alchemical)
	reqs = list(/obj/item/natural/stone = 1, /obj/item/natural/dirtclod = 1)
	craftdiff = 0
	verbage_simple = "forge"

/datum/crafting_recipe/roguetown/alchemy/glassbottles2
	name = "glass bottles"
	category = "Containers"
	result = list(/obj/item/reagent_containers/glass/bottle, /obj/item/reagent_containers/glass/bottle, /obj/item/reagent_containers/glass/bottle)
	reqs = list(/obj/item/natural/stone = 1, /obj/item/natural/dirtclod = 1)
	craftdiff = 0
	verbage_simple = "forge"

/datum/crafting_recipe/roguetown/alchemy/distill
	name = "distill water"
	category = "Basic Transmutation"
	result = list(/obj/item/reagent_containers/glass/bottle/rogue/water = 1)
	reqs = list(/obj/item/reagent_containers/glass/bottle = 1, /datum/reagent/water/gross = 48)
	craftdiff = 1

/datum/crafting_recipe/roguetown/alchemy/w2w
	name = "water to wine"
	category = "Basic Transmutation"
	result = list(/obj/item/reagent_containers/glass/bottle/rogue/wine = 1)
	reqs = list(/obj/item/reagent_containers/glass/bottle = 1, /datum/reagent/water = 50)
	craftdiff = 3 //WHO THE FUCK THOUGHT SETTING THIS AT 2 WAS A GOOD IDEA? MAKE IT MAKE SENSE.
	verbage_simple = "transmute"

/datum/crafting_recipe/roguetown/alchemy/skysugarbase
	name = "panacea of skysugar"
	category = "Basic Transmutation"
	result = list(/obj/item/reagent_containers/food/snacks/skysugarbase = 1)
	reqs = list(/obj/item/reagent_containers/food/snacks/rogue/raisins/blackberry = 1, /obj/item/reagent_containers/lux_impure = 1, /obj/item/reagent_containers/powder/starsugar = 1)
	craftdiff = 5 //Better hope you've been practicing!
	verbage_simple = "transmute"

/datum/crafting_recipe/roguetown/alchemy/skysugar
	name = "skysugar slab to skysugar powder (x3)"
	category = "Basic Transmutation"
	result = list(/obj/item/reagent_containers/powder/starsugar/skysugar,
					/obj/item/reagent_containers/powder/starsugar/skysugar,
					/obj/item/reagent_containers/powder/starsugar/skysugar)
	reqs = list(/obj/item/reagent_containers/food/snacks/skysugarslab = 1)
	craftdiff = 1 //Hard part's done. Time to break it up!
	verbage_simple = "transmute"

/datum/crafting_recipe/roguetown/alchemy/frankenbrew
	name = "reanimation elixir"
	category = "Table"
	result = list(
		/obj/item/reagent_containers/glass/bottle/frankenbrew,
		/obj/item/reagent_containers/glass/bottle/frankenbrew
	)
	reqs = list(
		/obj/item/reagent_containers/glass/bottle = 2,
		/obj/item/reagent_containers/food/snacks/grown/manabloom = 1,
		/obj/item/reagent_containers/lux = 1,
		/obj/item/alch/calendula = 1,
		/datum/reagent/water = 90
	)
	craftdiff = 4
	verbage_simple = "mix"

/datum/crafting_recipe/roguetown/alchemy/frankenbrew_small
	name = "reanimation elixir (impure lux)"
	category = "Table"
	result = list(
		/obj/item/reagent_containers/glass/bottle/frankenbrew
	)
	reqs = list(
		/obj/item/reagent_containers/glass/bottle = 1,
		/obj/item/reagent_containers/food/snacks/grown/manabloom = 1,
		/obj/item/reagent_containers/lux_impure = 1,
		/obj/item/alch/calendula = 1,
		/datum/reagent/water = 45
	)
	craftdiff = 4
	verbage_simple = "mix"
	required_tech_node = "LUX_FILTRATION"
	tech_unlocked = FALSE

/datum/crafting_recipe/roguetown/alchemy/frankenbrew_leechtick
	name = "reanimation elixir (leechtick)"
	category = "Table"
	result = list(
		/obj/item/reagent_containers/glass/bottle/frankenbrew/full,
		/obj/item/heart_blood_vial
	)
	reqs = list(
		/obj/item/reagent_containers/glass/bottle = 1,
		/obj/item/reagent_containers/food/snacks/grown/manabloom = 1,
		/obj/item/leechtick_bloated = 1,
		/obj/item/alch/calendula = 1,
		/obj/item/heart_blood_vial/filled = 1,
		/datum/reagent/water = 60
	)
	craftdiff = 4
	verbage_simple = "mix"

/datum/crafting_recipe/roguetown/alchemy/bandage
	name = "bandages (alchemy)"
	result = list(/obj/item/natural/cloth/bandage)
	reqs = list(
		/obj/item/natural/cloth = 1,
		/obj/item/alch/bonemeal = 1,
		)
	craftdiff = 2
	subtype_reqs = FALSE //so you dont craft bandages from bandages

/datum/crafting_recipe/roguetown/alchemy/glut
	name = "glut (from gnoll flesh)"
	craftdiff = 4
	result = list(
		/obj/item/roguegem/blood_diamond
		)
	reqs = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak/gnoll = 2,
		)
	subtype_reqs = TRUE

/datum/crafting_recipe/roguetown/alchemy/gnoll_flesh
	name = "gnoll flesh (from glut)"
	craftdiff = 4
	result = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak/gnoll
		)
	reqs = list(
		/obj/item/roguegem/blood_diamond = 2,
		)
	subtype_reqs = TRUE

/datum/crafting_recipe/roguetown/alchemy/begin_magnum_opus
	name = "blackened materia"
	category = "Magnum Opus"
	craftdiff = SKILL_LEVEL_MASTER // you need expert to make catalysts, but mages have positive int = they can craft 1 level above their tier, also this should be difficult ic
	result = list(
		/obj/item/alch/precursor/nigredo,
		/obj/item/alch/precursor/nigredo // one for a catalyst, one to take with you up the chain
	)
	reqs = list(
		/obj/item/rogueore/cinnabar = 1,
		/obj/item/natural/ash = 3
	)

/datum/crafting_recipe/roguetown/alchemy/catalyzation_reagent_pacifist
	name = "catalyzing reagent (cinnabar)" // expensive alternative to planar materials
	category = "Basic Transmutation"
	craftdiff = SKILL_LEVEL_EXPERT
	result = list(
		/obj/item/storage/roguebag/trans
	)
	reqs = list(
		/obj/item/rogueore/cinnabar = 1,
		/obj/item/natural/ash = 3,
		/obj/item/storage/roguebag = 1
	)

/datum/crafting_recipe/roguetown/alchemy/catalyzation_reagent
	name = "catalyzing reagent (iridescent scale)"
	category = "Basic Transmutation"
	craftdiff = SKILL_LEVEL_EXPERT
	result = list(
		/obj/item/storage/roguebag/trans
	)
	reqs = list(
		/obj/item/magic/fae/iridescentscale = 1,
		/obj/item/natural/ash = 3,
		/obj/item/storage/roguebag = 1
	)

// Ruina recipes: original ingredients, buff potions swapped for loversruin, we use miracle skill to gate those

/datum/crafting_recipe/roguetown/alchemy/ruina
	abstract_type = /datum/crafting_recipe/roguetown/alchemy/ruina
	category = "Table"
	required_trait = TRAIT_CRACKHEAD
	skillcraft = /datum/skill/magic/holy // we use miracle skill instead, to prevent devotee from being too strong

/datum/crafting_recipe/roguetown/alchemy/ruina/ozium
	name = "ozium (ruina)"
	result = list(/obj/item/reagent_containers/powder/ozium)
	reqs = list(/obj/item/natural/ash = 2, /datum/reagent/berrypoison = 2, /obj/item/reagent_containers/food/snacks/grown/rogue/swampweeddry = 1)
	craftdiff = 1

/datum/crafting_recipe/roguetown/alchemy/ruina/moondust
	name = "moondust (ruina)"
	result = list(/obj/item/reagent_containers/powder/moondust)
	reqs = list(/obj/item/natural/ash = 2, /obj/item/reagent_containers/food/snacks/grown/rogue/pipeweeddry = 1, /datum/reagent/berrypoison = 2)
	craftdiff = 1

/datum/crafting_recipe/roguetown/alchemy/ruina/moondust_purest
	name = "purified moondust (ruina)"
	result = list(/obj/item/reagent_containers/powder/moondust_purest)
	reqs = list(/obj/item/reagent_containers/powder/moondust = 1, /datum/reagent/consumable/ethanol/loversruin = 30)
	craftdiff = 2

/datum/crafting_recipe/roguetown/alchemy/ruina/spice_compost
	name = "spice (compost) (ruina)"
	result = list(/obj/item/reagent_containers/powder/spice)
	reqs = list(/obj/item/natural/ash = 2, /obj/item/compost = 2, /datum/reagent/berrypoison = 2)
	craftdiff = 1

/datum/crafting_recipe/roguetown/alchemy/ruina/spice_poo
	name = "spice (nightsoil) (ruina)"
	result = list(/obj/item/reagent_containers/powder/spice)
	reqs = list(/obj/item/natural/ash = 2, /obj/item/natural/poo = 1, /datum/reagent/berrypoison = 2)
	craftdiff = 1

/datum/crafting_recipe/roguetown/alchemy/ruina/herozium
	name = "herozium (ruina)"
	result = list(/obj/item/reagent_containers/powder/herozium)
	reqs = list(/obj/item/reagent_containers/powder/ozium = 1, /datum/reagent/consumable/ethanol/loversruin = 15, /obj/item/natural/ash = 2)
	craftdiff = 3

/datum/crafting_recipe/roguetown/alchemy/ruina/starsugar
	name = "starsugar (ruina)"
	result = list(/obj/item/reagent_containers/powder/starsugar)
	reqs = list(/obj/item/alch/solardust = 1, /obj/item/alch/salvia = 1, /datum/reagent/consumable/ethanol/loversruin = 15, /obj/item/alch/sleep_powder = 1)
	craftdiff = 2

/datum/crafting_recipe/roguetown/alchemy/ruina/skysugarbase
	name = "panacea of skysugar (ruina)"
	result = list(/obj/item/reagent_containers/food/snacks/skysugarbase)
	reqs = list(/obj/item/reagent_containers/food/snacks/rogue/raisins/blackberry = 1, /obj/item/reagent_containers/lux_impure = 1, /obj/item/reagent_containers/powder/starsugar = 1)
	craftdiff = 5 // only if you are a devotee heretic, ser

/datum/crafting_recipe/roguetown/alchemy/ruina/skysugar
	name = "skysugar powder (x3) (ruina)"
	result = list(/obj/item/reagent_containers/powder/starsugar/skysugar,
					/obj/item/reagent_containers/powder/starsugar/skysugar,
					/obj/item/reagent_containers/powder/starsugar/skysugar)
	reqs = list(/obj/item/reagent_containers/food/snacks/skysugarslab = 1)
	craftdiff = 5 // only if you are a devotee heretic, ser
