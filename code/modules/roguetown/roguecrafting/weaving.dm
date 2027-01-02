/datum/crafting_recipe/roguetown/weaving
	abstract_type = /datum/crafting_recipe/roguetown/weaving
	display_category = ITEM_CAT_GARMENT_COMMON
	structurecraft = /obj/machinery/loom
	skillcraft = /datum/skill/craft/sewing
	subtype_reqs = TRUE		//For subtypes of fur

/datum/crafting_recipe/roguetown/weaving/rags
	name = "webbed shirt"
	result = list(/obj/item/clothing/suit/roguetown/shirt/undershirt/webs)
	reqs = list(/obj/item/natural/silk = 1)
	craftdiff = 1

/datum/crafting_recipe/roguetown/weaving/webbing
	name = "webbed leggings"
	result = list(/obj/item/clothing/under/roguetown/webs)
	reqs = list(/obj/item/natural/silk = 2)
	craftdiff = 1

/datum/crafting_recipe/roguetown/weaving/shepardmask
	name = "half-mask"
	display_category = ITEM_CAT_CLOTH_MASK
	result = list(/obj/item/clothing/mask/rogue/shepherd)
	reqs = list(/obj/item/natural/cloth = 1,
				/obj/item/natural/silk = 1)
	craftdiff = 1

/datum/crafting_recipe/roguetown/weaving/cloak
	name = "silk half cloak"
	result = list(/obj/item/clothing/cloak/half)
	reqs = list(/obj/item/natural/cloth = 1,
				/obj/item/natural/silk = 1)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/puritan
	name = "puritan's cape"
	display_category = ITEM_CAT_GARMENT_FINE
	result = list(/obj/item/clothing/cloak/cape/puritan)
	reqs = list(/obj/item/natural/silk = 4)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/puritangold
	name = "puritan's cape, golden order"
	display_category = ITEM_CAT_GARMENT_FINE
	result = list(/obj/item/clothing/cloak/cape/puritan/gold)
	reqs = list(/obj/item/natural/silk = 4)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/puritansilver
	name = "puritan's cape, silver order"
	display_category = ITEM_CAT_GARMENT_FINE
	result = list(/obj/item/clothing/cloak/cape/puritan/silver)
	reqs = list(/obj/item/natural/silk = 4)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/shirt
	name = "formal silks"
	display_category = ITEM_CAT_GARMENT_FINE
	result = list(/obj/item/clothing/suit/roguetown/shirt/undershirt/puritan)
	reqs = list(/obj/item/natural/silk = 5)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/undividedrobe
	name = "undivided robes"
	result = list(/obj/item/clothing/suit/roguetown/shirt/robe/undivided)
	reqs = list(/obj/item/natural/cloth = 3,
				/obj/item/natural/silk = 1)
	craftdiff = 4

/datum/crafting_recipe/roguetown/weaving/hankerchief
	name = "silk handkerchief"
	result = list(/obj/item/tablecloth/hankerchief)
	reqs = list(/obj/item/natural/silk = 2)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/hankerchieffancy
	name = "silk handkerchief, fancy"
	result = list(/obj/item/tablecloth/hankerchief/fancy)
	reqs = list(/obj/item/natural/silk = 2)
	craftdiff = 4

/datum/crafting_recipe/roguetown/weaving/hankerchiefpsy
	name = "silk handkerchief, psydonic"
	result = list(/obj/item/tablecloth/hankerchief/psy)
	reqs = list(/obj/item/natural/silk = 2)
	craftdiff = 4

/datum/crafting_recipe/roguetown/weaving/hankerchiefrosa
	name = "silk handkerchief, rosa"
	result = list(/obj/item/tablecloth/hankerchief/rosa)
	reqs = list(/obj/item/natural/silk = 2)
	craftdiff = 4

/datum/crafting_recipe/roguetown/weaving/hankerchiefazurosa
	name = "silk handkerchief, azurosa"
	result = list(/obj/item/tablecloth/hankerchief/azurosa)
	reqs = list(/obj/item/natural/silk = 2)
	craftdiff = 4

/datum/crafting_recipe/roguetown/weaving/undividedclericrobe
	name = "undivided devotee robes"
	result = list(/obj/item/clothing/suit/roguetown/shirt/robe/undividedcleric)
	reqs = list(/obj/item/natural/cloth = 3,
				/obj/item/natural/silk = 1)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/astratarobe
	name = "astrata robes"
	result = list(/obj/item/clothing/suit/roguetown/shirt/robe/astrata)
	reqs = list(/obj/item/natural/cloth = 3,
				/obj/item/natural/silk = 1)
	craftdiff = 4

/datum/crafting_recipe/roguetown/weaving/ravoxrobe
	name = "ravox robes"
	result = list(/obj/item/clothing/suit/roguetown/shirt/robe/ravox)
	reqs = list(/obj/item/natural/cloth = 3,
				/obj/item/natural/silk = 1)
	craftdiff = 4

/datum/crafting_recipe/roguetown/weaving/abyssorrobe
	name = "abyssor robes"
	result = list(/obj/item/clothing/suit/roguetown/shirt/robe/abyssor)
	reqs = list(/obj/item/natural/cloth = 3,
				/obj/item/natural/silk = 1)
	craftdiff = 4

/datum/crafting_recipe/roguetown/weaving/undividedclerichood
	name = "undivided devotee hood"
	result = list(/obj/item/clothing/head/roguetown/roguehood/undividedcleric)
	reqs = list(/obj/item/natural/cloth = 2,
				/obj/item/natural/silk = 1)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/undividedhood
	name = "undivided hood"
	result = list(/obj/item/clothing/head/roguetown/roguehood/undivided)
	reqs = list(/obj/item/natural/cloth = 2,
				/obj/item/natural/silk = 1)
	craftdiff = 4 //On par w/robes, clergy gear shouldn't be easily obtainable

/datum/crafting_recipe/roguetown/weaving/abyssorhood
	name = "abyssor hood"
	result = list(/obj/item/clothing/head/roguetown/roguehood/abyssor)
	reqs = list(/obj/item/natural/cloth = 2,
				/obj/item/natural/silk = 1)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/astratahood
	name = "solar hood"
	result = list(/obj/item/clothing/head/roguetown/roguehood/astrata)
	reqs = list(/obj/item/natural/cloth = 2,
				/obj/item/natural/silk = 1)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/ravoxhood
	name = "ravox hood"
	result = list(/obj/item/clothing/head/roguetown/roguehood/ravox)
	reqs = list(/obj/item/natural/cloth = 2,
				/obj/item/natural/silk = 1)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/nocrobe
	name = "noc robes"
	result = list(/obj/item/clothing/suit/roguetown/shirt/robe/noc)
	reqs = list(/obj/item/natural/cloth = 3,
				/obj/item/natural/silk = 1)
	craftdiff = 4

/datum/crafting_recipe/roguetown/weaving/nochood
	name = "moon hood"
	result = list(/obj/item/clothing/head/roguetown/roguehood/nochood)
	reqs = list(/obj/item/natural/cloth = 2,
				/obj/item/natural/silk = 1)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/eorahood
	name = "eoran hood"
	result = list(/obj/item/clothing/head/roguetown/roguehood/eorahood)
	reqs = list(/obj/item/natural/cloth = 2,
				/obj/item/natural/silk = 1)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/dendorrobe
	name = "dendor robes"
	result = list(/obj/item/clothing/suit/roguetown/shirt/robe/dendor)
	reqs = list(/obj/item/natural/cloth = 3,
				/obj/item/natural/silk = 1)
	craftdiff = 4

/datum/crafting_recipe/roguetown/weaving/necrarobe
	name = "necra robes"
	result = list(/obj/item/clothing/suit/roguetown/shirt/robe/necra)
	reqs = list(/obj/item/natural/cloth = 3,
				/obj/item/natural/silk = 1)
	craftdiff = 4

/datum/crafting_recipe/roguetown/weaving/necrahood
	name = "necra hood"
	result = list(/obj/item/clothing/head/roguetown/necrahood)
	reqs = list(/obj/item/natural/cloth = 2,
				/obj/item/natural/silk = 1)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/innkeeper
	name = "bar dress"
	display_category = ITEM_CAT_GARMENT_FINE
	result = list (/obj/item/clothing/suit/roguetown/shirt/dress)
	reqs = list(/obj/item/natural/cloth = 2,
				/obj/item/natural/silk = 2)
	craftdiff = 5

/datum/crafting_recipe/roguetown/weaving/silkdress
	name = "chemise"
	display_category = ITEM_CAT_GARMENT_FINE
	result = list (/obj/item/clothing/suit/roguetown/shirt/dress/silkdress/random)
	reqs = list(/obj/item/natural/fibers = 2,
				/obj/item/natural/silk = 3)
	craftdiff = 5

/datum/crafting_recipe/roguetown/weaving/silkcoat
	name = "silk coat"
	display_category = ITEM_CAT_GARMENT_FINE
	result = list (/obj/item/clothing/suit/roguetown/armor/silkcoat)
	reqs = list(/obj/item/natural/cloth = 1,
				/obj/item/natural/silk = 3,
				/obj/item/natural/fur = 2)
	craftdiff = 5

//Eora content from Stonekeep
/datum/crafting_recipe/roguetown/weaving/eoramask
	name = "eora mask"
	display_category = ITEM_CAT_ARMOR_MASKS
	result = list(/obj/item/clothing/head/roguetown/eoramask)
	reqs = list(/obj/item/ingot/silver,
				/obj/item/natural/silk = 4)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/eorarobes
	name = "eoran robes"
	result = list(/obj/item/clothing/suit/roguetown/shirt/robe/eora)
	reqs = list(/obj/item/natural/cloth = 2,
				/obj/item/natural/silk = 1)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/openeorarobes
	name = "open eoran robes"
	result = list(/obj/item/clothing/suit/roguetown/shirt/robe/eora/alt)
	reqs = list(/obj/item/natural/cloth = 2,
				/obj/item/natural/silk = 1)
	craftdiff = 3

/datum/crafting_recipe/roguetown/weaving/rosa
	name = "ivory dress"
	display_category = ITEM_CAT_GARMENT_FINE
	result = list(/obj/item/clothing/suit/roguetown/shirt/tunic/rosa)
	reqs = list(/obj/item/natural/silk = 3,
				/obj/item/natural/cloth = 2,
				/obj/item/alch/rosa = 1)
	craftdiff = 4

/datum/crafting_recipe/roguetown/weaving/rosa/two
	name = "scarlet dress"
	result = list(/obj/item/clothing/suit/roguetown/shirt/tunic/rosa/two)

/datum/crafting_recipe/roguetown/weaving/rosa/three
	name = "velvet dress"
	result = list(/obj/item/clothing/suit/roguetown/shirt/tunic/rosa/three)

/datum/crafting_recipe/roguetown/weaving/rosa/four
	name = "obsidian dress"
	result = list(/obj/item/clothing/suit/roguetown/shirt/tunic/rosa/four)

/datum/crafting_recipe/roguetown/weaving/rosa/five
	name = "sable dress"
	result = list(/obj/item/clothing/suit/roguetown/shirt/tunic/rosa/five)

/datum/crafting_recipe/roguetown/weaving/rosa/six
	name = "maroon dress"
	result = list(/obj/item/clothing/suit/roguetown/shirt/tunic/rosa/six)

/datum/crafting_recipe/roguetown/weaving/rosahat
	name = "scarlet hat"
	display_category = ITEM_CAT_GARMENT_FINE
	result = list(/obj/item/clothing/head/roguetown/rosa)
	reqs = list(/obj/item/natural/silk = 2,
				/obj/item/natural/cloth = 1,
				/obj/item/alch/rosa = 1
	)
	craftdiff = 4

/datum/crafting_recipe/roguetown/weaving/rosahat/three
	name = "velvet hat"
	result = list(/obj/item/clothing/head/roguetown/rosa/three)

/datum/crafting_recipe/roguetown/weaving/rosahat/four
	name = "obsidian hat"
	result = list(/obj/item/clothing/head/roguetown/rosa/four)

/datum/crafting_recipe/roguetown/weaving/rosahat/five
	name = "sable hat"
	result = list(/obj/item/clothing/head/roguetown/rosa/five)

/datum/crafting_recipe/roguetown/weaving/rosahat/six
	name = "maroon cap"
	result = list(/obj/item/clothing/head/roguetown/rosa/six)

/datum/crafting_recipe/roguetown/weaving/rosacloak
	name = "regal cloak"
	display_category = ITEM_CAT_GARMENT_FINE
	result = list(/obj/item/clothing/cloak/rosa)
	reqs = list(/obj/item/natural/silk = 2,
				/obj/item/natural/cloth = 1,
				/obj/item/alch/rosa = 1
	)
	craftdiff = 4

/datum/crafting_recipe/roguetown/weaving/rosahat/two
	name = "courtly cloak"
	result = list(/obj/item/clothing/cloak/rosa/two)
