// Virtues that let you unlock crafter role
#define SKILLED_BSMITH "Blacksmith Apprentice"
#define SKILLED_TAILOR "Tailor Apprentice"
#define SKILLED_HUNTER "Hunter Apprentice"
#define SKILLED_PHYS "Physician Apprentice"
#define SKILLED_COOK "Chef Apprentice"
#define SKILLED_ARTIF "Artificer Apprentice"

/datum/virtue/utility/skilled
	name = "Skilled Apprentice"
	desc = "In my youth I had the privilege of being an apprentice to a notable craftsman, learning much and more from them."
	ui_fa_icon = "school"
	max_choices = 2
	stackable = TRUE
	softcap = TRUE
	added_skills = list(list(/datum/skill/craft/crafting, 2, 2))
	choice_costs = list(0, 20)
	extra_choices = list(
		SKILLED_BSMITH,
		SKILLED_TAILOR,
		SKILLED_HUNTER,
		SKILLED_PHYS,
		SKILLED_COOK,
		SKILLED_ARTIF,
	)
	choice_tooltips = list(
		SKILLED_BSMITH	= "Grants Expert Forgehand. Weaponsmithing, Armorsmithing, Blacksmithing and Smelting raised to Apprentice. Stashed Hammer and Tongs.",
		SKILLED_TAILOR	= "Grants Expert Clothier. Butchering, Tanning raised to Apprentice. Sewing raised to Journeyman. Stashed Needle & Scissors.",
		SKILLED_HUNTER	= "Grants Expert Survivalist. Trapping, Tracking, Butchering, Sewing, Hunting, Cooking and Tanning raised to Apprentice.",
		SKILLED_PHYS	= "Grants Expert Physicker and Alchemist. Alchemy and Medicine raised to Apprentice. Grants secular diagnose, a stashed medicine pouch and an improvised surgery kit.",
		SKILLED_COOK	= "Grants Homesteader, Cicerone and Seed Known. Cooking and Fishing are raised by three and two levels respectively, then Farming, Butchering raised to Apprentice. Stashed hoe, frying pan, and pot.",
		SKILLED_ARTIF	= "Grants Expert Forgehand. Carpentry, Masonry, Engineering, Smelting and Ceramics raised to Apprentice. Stashed Hammer, Chisel and Hand Saw.",
	)

/datum/virtue/utility/skilled/on_load()
	added_skills.Cut()	// This whole datum gets saved, so we need to make sure we aren't infinitely stacking these every time we join / save / load.
	added_traits.Cut()

/datum/virtue/utility/skilled/apply_to_human(mob/living/carbon/human/recipient)
	. = ..()
	if(!triumph_check(recipient))
		return

	added_skills.Cut()	// We make sure we have clean lists. These are applied later in the virtue proc stack.
	added_traits.Cut()

	added_skills = list(list(/datum/skill/craft/crafting, 2, 2))
	for(var/choice in picked_choices)
		switch(choice)
			if(SKILLED_BSMITH)
				added_skills.Add(list(list(/datum/skill/craft/weaponsmithing, 2, 2)))
				added_skills.Add(list(list(/datum/skill/craft/armorsmithing, 2, 2)))
				added_skills.Add(list(list(/datum/skill/craft/blacksmithing, 2, 2)))
				added_skills.Add(list(list(/datum/skill/craft/smelting, 2, 2)))
				added_traits.Add(TRAIT_SMITHING_EXPERT)
				recipient.mind?.special_items["Hammer"] = /obj/item/rogueweapon/hammer/iron
				recipient.mind?.special_items["Tongs"] = /obj/item/rogueweapon/tongs
			if(SKILLED_TAILOR)
				added_skills.Add(list(list(/datum/skill/labor/butchering, 2, 2)))
				added_skills.Add(list(list(/datum/skill/craft/sewing, 3, 3)))
				added_skills.Add(list(list(/datum/skill/craft/tanning, 2, 2)))
				added_traits.Add(TRAIT_SEWING_EXPERT)
				recipient.mind?.special_items["Needle"] = /obj/item/needle
				recipient.mind?.special_items["Scissors"] = /obj/item/rogueweapon/huntingknife/scissors
			if(SKILLED_HUNTER)
				added_skills.Add(list(list(/datum/skill/craft/traps, 2, 2)))
				added_skills.Add(list(list(/datum/skill/misc/tracking, 2, 2)))
				added_skills.Add(list(list(/datum/skill/labor/butchering, 2, 2)))
				added_skills.Add(list(list(/datum/skill/craft/sewing, 2, 2)))
				added_skills.Add(list(list(/datum/skill/craft/tanning, 2, 2)))
				added_skills.Add(list(list(/datum/skill/misc/hunting, 2, 2)))
				added_skills.Add(list(list(/datum/skill/craft/cooking, 2, 2)))
				added_traits.Add(TRAIT_SURVIVAL_EXPERT, TRAIT_MASTERFUL_HUNTER)
			if(SKILLED_PHYS)
				added_skills.Add(list(list(/datum/skill/craft/alchemy, 2, 2)))
				added_skills.Add(list(list(/datum/skill/misc/medicine, 2, 2)))
				added_traits.Add(TRAIT_MEDICINE_EXPERT, TRAIT_ALCHEMY_EXPERT)
				if(!recipient.mind?.has_spell(/obj/effect/proc_holder/spell/invoked/diagnose/secular))
					recipient.mind?.AddSpell(new /obj/effect/proc_holder/spell/invoked/diagnose/secular)
				recipient.mind?.special_items["Medicine Pouch"] = /obj/item/storage/belt/rogue/pouch/medicine
				recipient.mind?.special_items["Improv. Surgery Kit"] = /obj/item/storage/belt/rogue/surgery_bag/full/bad
			if(SKILLED_COOK)
				added_skills.Add(list(list(/datum/skill/craft/cooking, 3, 3)))
				added_skills.Add(list(list(/datum/skill/labor/fishing, 2, 2)))
				added_skills.Add(list(list(/datum/skill/labor/farming, 2, 2)))
				added_skills.Add(list(list(/datum/skill/labor/butchering, 2, 2)))
				added_traits.Add(TRAIT_HOMESTEAD_EXPERT, TRAIT_CICERONE, TRAIT_SEEDKNOW)
				recipient.mind?.special_items["Trusty Hoe"] = /obj/item/rogueweapon/hoe
				recipient.mind?.special_items["Skillet"] = /obj/item/cooking/pan
				recipient.mind?.special_items["Iron Pot"] = /obj/item/reagent_containers/glass/bucket/pot
			if(SKILLED_ARTIF)
				added_skills.Add(list(list(/datum/skill/craft/carpentry, 2, 2)))
				added_skills.Add(list(list(/datum/skill/craft/masonry, 2, 2)))
				added_skills.Add(list(list(/datum/skill/craft/engineering, 2, 2)))
				added_skills.Add(list(list(/datum/skill/craft/smelting, 2, 2)))
				added_skills.Add(list(list(/datum/skill/craft/ceramics, 2, 2)))
				added_traits.Add(TRAIT_SMITHING_EXPERT)
				recipient.mind?.special_items["Hammer"] = /obj/item/rogueweapon/hammer/wood
				recipient.mind?.special_items["Chisel"] = /obj/item/rogueweapon/chisel
				recipient.mind?.special_items["Hand Saw"] = /obj/item/rogueweapon/handsaw


#undef SKILLED_BSMITH
#undef SKILLED_TAILOR
#undef SKILLED_HUNTER
#undef SKILLED_PHYS
#undef SKILLED_COOK
#undef SKILLED_ARTIF

/datum/virtue/utility/apprentice
	name = "Labourious Apprentice"
	desc = "I've toiled away a part of my lyfe at the behest of another labourer, learning a thing or two."
	ui_fa_icon = "trowel"
	added_stashed_items = list("Lamptern" = /obj/item/flashlight/flare/torch/lantern)
	added_traits = list(TRAIT_HOMESTEAD_EXPERT)
	max_choices = 4
	choice_costs = list(0, 0, 3, 3)
	extra_choices = list(
		"Mining Skill (+3, Up to Legendary)" = list(/datum/skill/labor/mining, TRAIT_SMITHING_EXPERT),
		"Lumberjacking Skill (+3, Up to Legendary)" = /datum/skill/labor/lumberjacking,
		"Farming Skill (+3, Up to Legendary)" = /datum/skill/labor/farming,
		"Stashed Steel Axe" = /obj/item/rogueweapon/stoneaxe/woodcut/steel/woodcutter,
		"Stashed Steel Pickaxe" = /obj/item/rogueweapon/pick/steel,
		"Stashed Bronze Dolabra" = /obj/item/rogueweapon/pick/bronze, ///Less force & integ than the others, but can perform both roles
		"Stashed Tilling Bundle" = /obj/item/parcel/virtue_bundle/tilling,
		"Stashed Soil Nursing Bundle" = /obj/item/parcel/virtue_bundle/soil_nursing,
		"Stashed Morale Bundle" = /obj/item/parcel/virtue_bundle/morale
	)
	choice_tooltips = list(
		"Mining Skill (+3, Up to Legendary)" = "Grants Expert Forgehand. Mining raised by 3.",
		"Lumberjacking Skill (+3, Up to Legendary)" = "Lumberjacking raised by 3.",
		"Farming Skill (+3, Up to Legendary)" = "Farming raised by 3.",
		"Stashed Tilling Bundle" = "Stashed bundle holding an iron hoe and a spade.",
		"Stashed Soil Nursing Bundle" = "Stashed bundle holding a bucket, a bottle of water, a pouch with 4 compost and a pouch with 4 oat seeds.",
		"Stashed Morale Bundle" = "Stashed bundle holding 4 bottles of beer, a loaf of bread and a salumoi."
	)

/datum/virtue/utility/apprentice/apply_to_human(mob/living/carbon/human/recipient)
	. = ..()
	if(!triumph_check(recipient))
		return
	for(var/choice in picked_choices)
		if(islist(extra_choices[choice]))
			var/list/choicelist = extra_choices[choice]
			for(var/subchoice in choicelist)
				if(ispath(subchoice, /datum/skill))
					recipient.adjust_skillrank(subchoice, SKILL_LEVEL_JOURNEYMAN, silent = TRUE)
				else if(subchoice in GLOB.roguetraits)
					ADD_TRAIT(recipient, subchoice, TRAIT_VIRTUE)
		if(ispath(extra_choices[choice], /datum/skill))
			recipient.adjust_skillrank(extra_choices[choice], SKILL_LEVEL_JOURNEYMAN, silent = TRUE)
		if(ispath(extra_choices[choice], /obj/item))
			var/obj/item/I = extra_choices[choice]
			recipient.mind?.special_items[capitalize(I::name)] = extra_choices[choice]

/obj/item/parcel/virtue_bundle
	name = "bundle"
	desc = "A bundle of supplies, wrapped up for the road."
	icon_state = "ration_large"
	w_class = WEIGHT_CLASS_NORMAL
	dropshrink = 1
	sealed_noun = "bundle"
	var/list/bundle_contents = list()

/obj/item/parcel/virtue_bundle/Initialize(mapload)
	. = ..()
	invisibility = initial(invisibility)
	QDEL_NULL(proximity_monitor)
	for(var/path in bundle_contents)
		var/obj/item/I = new path(src)
		// Same treatment stashed items get, so the bundle can't be farmed for materials
		I.special_item = TRUE
		I.smeltresult = /obj/item/natural/ash
		I.salvage_result = /obj/item/natural/ash
		contained_items += I

/obj/item/parcel/virtue_bundle/tilling
	name = "tilling bundle"
	bundle_contents = list(
		/obj/item/rogueweapon/hoe,
		/obj/item/rogueweapon/shovel/small,
		/obj/item/storage/roguebag,
	)

/obj/item/parcel/virtue_bundle/soil_nursing
	name = "soil nursing bundle"
	bundle_contents = list(
		/obj/item/reagent_containers/glass/bucket,
		/obj/item/reagent_containers/glass/bottle/rogue/water,
		/obj/item/storage/belt/rogue/pouch/compost,
		/obj/item/storage/belt/rogue/pouch/oat_seeds,
		/obj/item/storage/roguebag,
	)

/obj/item/parcel/virtue_bundle/morale
	name = "morale bundle"
	bundle_contents = list(
		/obj/item/reagent_containers/glass/bottle/rogue/beer,
		/obj/item/reagent_containers/glass/bottle/rogue/beer,
		/obj/item/reagent_containers/glass/bottle/rogue/beer,
		/obj/item/reagent_containers/glass/bottle/rogue/beer,
		/obj/item/reagent_containers/food/snacks/rogue/bread,
		/obj/item/reagent_containers/food/snacks/rogue/meat/salami,
		/obj/item/storage/roguebag,
	)

/obj/item/storage/belt/rogue/pouch/compost
	populate_contents = list(
		/obj/item/compost,
		/obj/item/compost,
		/obj/item/compost,
		/obj/item/compost,
	)

/obj/item/storage/belt/rogue/pouch/oat_seeds
	populate_contents = list(
		/obj/item/seeds/wheat/oat,
		/obj/item/seeds/wheat/oat,
		/obj/item/seeds/wheat/oat,
		/obj/item/seeds/wheat/oat,
	)
