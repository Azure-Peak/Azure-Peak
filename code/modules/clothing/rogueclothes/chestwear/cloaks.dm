// Cloaks.
	// Intended to be worn over anything in the Armor and Shirt slots.
/obj/item/clothing/cloak
	name = "cloak"
	icon = 'icons/roguetown/clothing/object/cloaks.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	desc = "Protects you from the weather and your identity from everyone else."
	edelay_type = 1
	equip_delay_self = 10
	bloody_icon_state = "bodyblood"
	sewrepair = TRUE //Vrell - AFAIK, all cloaks are cloth ATM. Technically semi-less future-proof, but it removes a line of code from every subtype, which is worth it IMO.
	experimental_inhand = TRUE
	var/overarmor = TRUE
	var/storage = /datum/component/storage/concrete/roguetown/cloak
	grid_width = 64
	grid_height = 64
	salvage_amount = 2
	salvage_result = /obj/item/natural/cloth

/obj/item/clothing/cloak/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Certain cloaks - like jupons, tabards, and surcoats - can be given a unique pattern and coloration by right-clicking them.")
	. += span_info("Middle-clicking a cloak adjusts its layer, allowing it to be either shown above-or-below any worn armorpieces.")

/obj/item/clothing/cloak/ComponentInitialize()
	. = ..()
	if(storage)
		AddComponent(storage)

/obj/item/clothing/cloak/dropped(mob/living/carbon/human/user)
	..()
	if(QDELETED(user)) // Wearer is despawning (far travel etc.), contents go with them.
		return
	var/datum/component/storage/STR = GetComponent(/datum/component/storage)
	if(STR)
		var/list/things = STR.contents()
		for(var/obj/item/I in things)
			STR.remove_from_storage(I, get_turf(src))

/obj/item/clothing/cloak/MiddleClick(mob/user)
	overarmor = !overarmor

	var/restored_layer = initial(alternate_worn_layer) || TABARD_LAYER
	alternate_worn_layer = overarmor ? restored_layer : UNDER_ARMOR_LAYER

	var/where = "under my armor"
	if(overarmor)
		where = (restored_layer == CLOAK_BEHIND_LAYER) ? "behind me" : "over my armor"
	to_chat(user, span_info("I wear [src] [where]."))

	user.update_inv_cloak()
	user.update_inv_armor()
	user.update_inv_back()	//back-worn cloaks are drawn out of update_inv_back, and it keys off the layer we just changed

/obj/item/clothing/cloak/lordcloak
	name = "lordly cloak"
	desc = "Ermine trimmed, handed down."
	color = null
	icon_state = "lord_cloak"
	item_state = "lord_cloak"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	boobed = TRUE
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE
	detail_tag = "_det"
	detail_color = CLOTHING_AZURE

/obj/item/clothing/cloak/lordcloak/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/cloak/lordcloak/lordcolor(primary,secondary)
	detail_color = primary
	update_icon()
	if(ismob(loc))
		var/mob/L = loc
		L.update_inv_cloak()

/obj/item/clothing/cloak/lordcloak/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	GLOB.lordcolor += src

/obj/item/clothing/cloak/lordcloak/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/cloak/darkcloak
	name = "dark cloak"
	desc = "It'll warm up your flesh, but not your cold, dead heart."
	color = null
	icon_state = "dark_cloak"
	item_state = "dark_cloak"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	boobed = TRUE
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE
	allowed_race = NON_DWARVEN_RACE_TYPES
	salvage_result = /obj/item/natural/fur
	cold_protection = 20

/obj/item/clothing/cloak/darkcloak/bear
	name = "direbear cloak"
	desc = "Made from the finest, warmest bear pelt. It might be worth more than your life."
	icon_state = "bear_cloak"
	item_state = "bear_cloak"
	allowed_race = CLOTHED_RACES_TYPES
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 3

/obj/item/clothing/cloak/darkcloak/bear/light
	name = "light direbear cloak"
	icon_state = "bbear_cloak"
	item_state = "bbear_cloak"
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 3

/obj/item/clothing/cloak/darkcloak/minotaur
	name = "minotaur cloak"
	desc = "Minotaur fur and straw roughly sewn into a long mantle."
	icon_state = "mino"
	item_state = "mino"
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 4

/obj/item/clothing/cloak/darkcloak/minotaur/red
	color = CLOTHING_RED


/obj/item/clothing/cloak/raincloak
	name = "rain cloak"
	desc = "This one will help against the rainy weather."
	color = null
	icon_state = "rain_cloak"
	item_state = "rain_cloak"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	boobed = TRUE
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE
	hoodtype = /obj/item/clothing/head/hooded/rainhood
	toggle_icon_state = FALSE
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/cloak/raincloak/red
	color = CLOTHING_RED

/obj/item/clothing/cloak/raincloak/mortus
	desc = "You're always shrouded by death."
	color = CLOTHING_BLACK

/obj/item/clothing/cloak/raincloak/brown
	color = CLOTHING_BROWN

/obj/item/clothing/cloak/raincloak/green
	color = CLOTHING_GREEN

/obj/item/clothing/cloak/raincloak/blue
	color = CLOTHING_BLUE

/obj/item/clothing/cloak/raincloak/mageblue
	color = CLOTHING_MAGE_BLUE

/obj/item/clothing/cloak/raincloak/purple
	color = CLOTHING_PURPLE

/obj/item/clothing/cloak/raincloak/white
	color = CLOTHING_WHITE

/obj/item/clothing/cloak/raincloak/magenta
	color = CLOTHING_MAGENTA

/obj/item/clothing/head/hooded/rainhood
	name = "hood"
	desc = "This one will shelter me from the weather and my identity too."
	icon_state = "rain_hood"
	item_state = "rain_hood"
	slot_flags = ITEM_SLOT_HEAD
	dynamic_hair_suffix = ""
	edelay_type = 1
	body_parts_covered = HEAD
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR|HIDETAIL
	block2add = FOV_BEHIND

/obj/item/clothing/cloak/raincloak/furcloak
	name = "fur cloak"
	desc = "This glorious cloak is made of animal fur. Very soft and warm."
	icon_state = "furgrey"
	inhand_mod = FALSE
	hoodtype = /obj/item/clothing/head/hooded/rainhood/furhood
	salvage_result = /obj/item/natural/fur
	salvage_amount = 1

/obj/item/clothing/cloak/raincloak/furcloak/crafted/Initialize(mapload)
	. = ..()
	if(prob(50))
		color = pick("#685542","#66564d")

/obj/item/clothing/cloak/raincloak/furcloak/brown
	color = "#685542"

/obj/item/clothing/cloak/raincloak/furcloak/black
	color = "#2b292e"

/obj/item/clothing/cloak/raincloak/furcloak/darkgreen
	color = "#264d26"

/obj/item/clothing/cloak/raincloak/furcloak/woad
	name = "Warden's fur cloak"
	desc = "Usually sewn by the very wardens that wear them, this hue of blue is made to alert denizens of the forest to their presence."
	color = "#597fb9"

/obj/item/clothing/head/hooded/rainhood/furhood
	icon_state = "fur_hood"
	block2add = FOV_BEHIND

/obj/item/clothing/cloak/scout
	name = "scout cloak"
	desc = "A weathered cape cut short at the flank."
	icon_state = "scout_cloak"
	item_state = "scout_cloak"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE

/obj/item/clothing/cloak/black_cloak
	name = "fur overcoat"
	desc = "A very thick, baggy set of robes trimmed with fur, meant to be worn over one's clothing."
	icon_state = "black_cloak"
	body_parts_covered = CHEST|GROIN|VITALS|ARMS
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	slot_flags = ITEM_SLOT_CLOAK
	allowed_sex = list(MALE, FEMALE)
	allowed_race = NON_DWARVEN_RACE_TYPES
	nodismemsleeves = TRUE
	salvage_result = /obj/item/natural/fur
	salvage_amount = 1

/obj/item/clothing/cloak/heartfelt
	name = "red cloak"
	desc = "Blessings upon thee."
	icon_state = "heartfelt_cloak"
	body_parts_covered = CHEST|GROIN|VITALS|ARMS
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	slot_flags = ITEM_SLOT_CLOAK
	allowed_sex = list(MALE, FEMALE)
	allowed_race = NON_DWARVEN_RACE_TYPES
	sellprice = 50
	nodismemsleeves = TRUE

/obj/item/clothing/cloak/half
	name = "halfcloak"
	desc = ""
	color = null
	icon_state = "halfcloak"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	boobed = TRUE
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE
	hoodtype = null
	toggle_icon_state = FALSE
	color = CLOTHING_BLACK
	allowed_sex = list(MALE, FEMALE)
	flags_inv = null
	var/flipped = FALSE
	salvage_amount = 1

/obj/item/clothing/cloak/half/attack_right(mob/user)
	if(!flipped)
		icon_state += "_rev"
		flipped = TRUE
	else
		icon_state = initial(icon_state)
		flipped = FALSE
	user.regenerate_icons()

/obj/item/clothing/cloak/half/brown
	color = CLOTHING_BROWN

/obj/item/clothing/cloak/half/red
	color = CLOTHING_RED

/obj/item/clothing/cloak/half/azuria
	color = CLOTHING_AZURE

/obj/item/clothing/cloak/half/azuria/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	GLOB.lordcolor += src

/obj/item/clothing/cloak/half/azuria/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/cloak/half/orange
	color = CLOTHING_ORANGE

/obj/item/clothing/cloak/half/naledi
	color = CLOTHING_WOAD_BLUE

/obj/item/clothing/cloak/half/otavan
	color = CLOTHING_OTAVAN_BLUE

/obj/item/clothing/cloak/half/rider
	name = "rider cloak"
	icon_state = "guardcloak"
	color = CLOTHING_AZURE
	allowed_sex = list(MALE, FEMALE)
	allowed_race = NON_DWARVEN_RACE_TYPES
	inhand_mod = FALSE

/obj/item/clothing/cloak/half/rider/red
	color = CLOTHING_RED

/obj/item/clothing/cloak/half/rider/orange
	color = CLOTHING_ORANGE

/obj/item/clothing/cloak/half/vet
	name = "town watch cloak"
	icon_state = "guardcloak"
	color = CLOTHING_AZURE
	allowed_sex = list(MALE, FEMALE)
	allowed_race = NON_DWARVEN_RACE_TYPES
	inhand_mod = FALSE

/obj/item/clothing/cloak/half/vet/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	GLOB.lordcolor += src

/obj/item/clothing/cloak/half/vet/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/cloak/half/shadowcloak
	name = "stalker cloak"
	desc = "A heavy leather cloak held together by a gilded pin, depicting the Grand Duke's house. The sign of a faithful servant."
	icon_state = "shadowcloak"
	color = null

/obj/item/clothing/cloak/half/shadowcloak/spymaster
	name = "hand's cloak"
	desc = "Crafted not for warmth, but to complete an imposing silhouette. It is tailored to shroud both the hilt of a hidden blade and the true intentions of its wearer from prying eyes."
	icon_state = "handcloak"

/obj/item/clothing/cloak/thief_cloak
	name = "rapscallion's shawl"
	desc = "A simple shawl clapsed with an ersatz fastener. Practical and functional, though the fabric is rough and wearing bare."
	icon_state = "thiefcloak"
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	color = CLOTHING_ORANGE

/obj/item/clothing/cloak/thief_cloak/yoruku
	color = CLOTHING_BLACK

/obj/item/clothing/cloak/thief_cloak/mageblue
	color = CLOTHING_MAGE_BLUE

/obj/item/clothing/cloak/thief_cloak/green
	color = CLOTHING_GREEN

/obj/item/clothing/cloak/volfmantle
	name = "volf mantle"
	desc = "A warm cloak made using the hide and head of a slain volf. A status symbol if ever there was one."
	color = null
	icon_state = "volfpelt"
	item_state = "volfpelt"
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = FALSE
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 1

/obj/item/clothing/cloak/wickercloak
	name = "wicker cloak"
	desc = "A makeshift cloak constructed with mud, sticks and fibers."
	icon_state = "wicker_cloak"
	item_state = "wicker_cloak"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE
	salvage_result = /obj/item/natural/fibers
	salvage_amount = 2

/obj/item/clothing/cloak/wickercloak/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/storage/concrete/roguetown/cloak)

/obj/item/clothing/cloak/tribal
	name = "tribal pelt"
	desc = "A haphazardly cured pelt of a creecher, thrown on top of one's body or armor, to serve as additional protection against the cold. Itchy."
	icon_state = "tribal"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	body_parts_covered = CHEST|GROIN|VITALS
	allowed_sex = list(MALE, FEMALE)
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "tribal"
	nodismemsleeves = TRUE
	boobed = FALSE
	sellprice = 10

/obj/item/clothing/cloak/lordcloak/ladycloak
	name = "ladylike shortcloak"
	desc = "Ermine trimmed, handed down."
	color = null
	icon_state = "shortcloak"
	item_state = "shortcloak"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	boobed = TRUE
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	detail_tag = "_detail"
	detail_color = CLOTHING_BLACK

/obj/item/clothing/cloak/matron
	name = "matron cloak"
	desc = "A cloak that only the meanest of old crones bother to wear."
	icon_state = "matroncloak"
	icon = 'icons/roguetown/clothing/object/cloaks.dmi'
	mob_overlay_icon ='icons/roguetown/clothing/onmob/cloaks.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	body_parts_covered = CHEST|GROIN|VITALS|ARMS
	sleevetype = "shirt"
	slot_flags = ITEM_SLOT_CLOAK
	nodismemsleeves = TRUE
	sleevetype = "shirt"
	slot_flags = ITEM_SLOT_CLOAK

/obj/item/clothing/cloak/suspenders
	name = "pouched suspenders"
	desc = "A pair of suspenders which go over the shoulders. Usually used for keeping one's pants in place in an admittedly fashionable style, but this one has a couple of belts for extra storage."
	icon_state = "suspenders"
	item_state = "suspenders"
	icon = 'icons/roguetown/clothing/object/belts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/belts.dmi'
	body_parts_covered = CHEST|GROIN
	alternate_worn_layer = TABARD_LAYER
	slot_flags = ITEM_SLOT_CLOAK | ITEM_SLOT_ARMOR | ITEM_SLOT_SHIRT | ITEM_SLOT_BELT

/obj/item/clothing/cloak/battlenun
	name = "nun vestments"
	desc = "Chaste, righteous, merciless to the wicked."
	color = null
	icon_state = "battlenun"
	allowed_sex = list(FEMALE)
	item_state = "battlenun"
	alternate_worn_layer = TABARD_LAYER
	body_parts_covered = CHEST|GROIN
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK

/obj/item/clothing/cloak/mountaineer
	name = "mountaineer cloak"
	desc = "A traditional cloak favored by those who dwell high in the mountains. Warm, practical, and it brings a little color into an otherwise dreary landscape."
	icon_state = "mountaineer"
	item_state = "mountaineer"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE
	resistance_flags = FIRE_PROOF
	detail_tag = "_detail"
	detail_color = "#772821"
	color = "#747435"

/obj/item/clothing/cloak/tabard/stabard/grenzelmage
	name = "grenzelhoftian magos mantle"
	desc = "A fashionable mantle often worn by Celestial Academy Magos."
	color = CLOTHING_WHITE
	detail_color = CLOTHING_WHITE
	detail_tag = "_spl"
	icon_state = "guard_hood" // The same as the guard hood however to break it from using the lords colors it has been given its own item path
	item_state = "guard_hood"
	body_parts_covered = CHEST

/obj/item/clothing/cloak/wardencloak
	name = "warden's cloak"
	desc = "A cloak of dense, thick wool worn by the Wardens of Azuria's Forests. Incredibly warm, \
	and doubles as a blanket in a pinch."
	icon_state = "wardencloak"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE

/obj/item/clothing/cloak/forrestercloak
	name = "forrester cloak"
	desc = "A cloak worn by the Black Oaks of Azuria."
	icon_state = "forestcloak"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE
	resistance_flags = FIRE_PROOF

/obj/item/clothing/cloak/forrestercloak/snow
	name = "snow cloak"
	desc = "A cloak meant to keep one's body warm in the cold of the mountains as well as the dampness of Azuria."
	icon_state = "snowcloak"
	cold_protection = 15

/obj/item/clothing/cloak/poncho
	name = "cloth poncho"
	desc = "A loose garment that is usually draped across ones upper body. No one's quite sure of its cultural origin."
	icon_state = "poncho"
	item_state = "poncho"
	alternate_worn_layer = TABARD_LAYER
	boobed = FALSE
	flags_inv = HIDECROTCH|HIDEBOOB
	slot_flags = ITEM_SLOT_CLOAK|ITEM_SLOT_ARMOR
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "poncho"
	nodismemsleeves = TRUE
	color = CLOTHING_WHITE
	detail_tag = "_detail"
	detail_color = CLOTHING_WHITE

/obj/item/clothing/cloak/poncho/etruscan
	color = CLOTHING_RED
	detail_color = CLOTHING_YELLOW_OCHRE

/obj/item/clothing/cloak/poncho/fancycoat
	name = "fancy coat"
	desc = "A loose garment that is usually draped across ones upper body. No one's quite sure of its cultural origin but it does look fancy."
	icon_state = "fancycoat"
	item_state = "fancycoat"
	alternate_worn_layer = TABARD_LAYER
	boobed = FALSE
	flags_inv = HIDECROTCH|HIDEBOOB
	slot_flags = ITEM_SLOT_CLOAK|ITEM_SLOT_ARMOR
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	nodismemsleeves = TRUE
	color = CLOTHING_WHITE
	detail_tag = "_detail"
	detail_color = CLOTHING_WHITE

/obj/item/clothing/cloak/poncho/fancycoat/trimmed
	name = "trimmed fancy coat"
	desc = "A loose garment that is usually draped across ones upper body. No one's quite sure of its cultural origin but it does look fancy. This one has been trimmed to show ones legs. How scandalous."
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'
	icon_state = "noblecoattrimmed"
	item_state = "noblecoattrimmed"

/obj/item/clothing/cloak/poncho/mageblue
	color = CLOTHING_MAGE_BLUE
	detail_color = CLOTHING_MAGE_BLUE

/obj/item/clothing/cloak/eastcloak1
	name = "cloud-cutter's cloak"
	desc = "A brown cloak with white swirls. Some Kazengites may recognize it as an old militaristic symbol."
	color = null
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	icon_state = "eastcloak1"
	item_state = "eastcloak1"
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = FALSE
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/cloak/eastcloak2
	name = "leather cloak"
	desc = "A brown cloak. There's nothing special on it."
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	color = null
	icon_state = "eastcloak2"
	item_state = "eastcloak2"
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = FALSE
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/cloak/ordinatorcape/lirvas
	name = "lirvan silks"
	desc = "Fine silks. Only the best for me, of course. You need to look good while beating someone to death. </br> </br>...In Lirvan society, this isn't even a well-off fellow's shirt; truth be told, this is the sort a yeoman would wear. How terrible to be the wretched 'mongst wealthy; but how glorious that the wretched look so glorious, here."
	icon_state = "lirvastabard"
	item_state = "lirvastabard"
	sellprice = 100

/obj/item/clothing/cloak/cotehardie
	name = "fitted coat"
	desc = "Also known as a cotehardie: a long-sleeved tunic worn by peasants and nobles alike. It's used by men and women, in both summer and winter. It won't drop any items inside when unequipped."
	color = "#586849"
	icon_state = "cotehardie"
	item_state = "cotehardie"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	alternate_worn_layer = TABARD_LAYER
	body_parts_covered = CHEST|GROIN|ARMS
	boobed = TRUE
	slot_flags = ITEM_SLOT_CLOAK
	flags_inv = HIDECROTCH|HIDEBOOB
	detail_tag = "_detail"
	detail_color = "#36241f"
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_cloaks.dmi'
	sleevetype = "cotehardie"

/obj/item/clothing/cloak/cotehardie/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/cloak/cotehardie/Initialize(mapload)
	..()
	update_icon()

/obj/item/clothing/cloak/cotehardie/mageblue
	color = CLOTHING_MAGE_BLUE

/obj/item/clothing/cloak/cotehardie/otavan
	color = CLOTHING_OTAVAN_BLUE
	detail_color = CLOTHING_OTAVAN_ORANGE

/obj/item/clothing/cloak/forrestercloak/autumn
	name = "autumneer cloak"
	desc = "'A gentle rain falls softly on my weary eyes, as if to hide a lonely tear.. my life will be forever autumn..'"
	icon_state = "aforestcloak"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE

/obj/item/clothing/cloak/kazengun
	name = "jinbaori"
	desc = "A simple kind of Kazengunite surcoat, worn here in the distant battlefields of Azuria to differentiate friend from foe."
	icon_state = "kazenguncoat"
	item_state = "kazenguncoat"
	detail_tag = "_detail"
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	color = "#FFFFFF"
	detail_color = "#FFFFFF"

/obj/item/clothing/cloak/scaledcloak
	name = "scaled cloak"
	desc = "A light cloak covered in shimmering metal scales. Beautiful even if too light to protect it's wearer from more than other travel cloaks."
	icon_state = "scalecloak"
	item_state = "scalecloak"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	boobed = FALSE
	slot_flags = ITEM_SLOT_CLOAK|ITEM_SLOT_BACK_R|ITEM_SLOT_BACK_L
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE
	detail_tag = "_detail"
	detail_color = "#405996"

/obj/item/clothing/cloak/half/duelcape  //sprites from vanderlin
	name = "duelist cape"
	desc = "A flamboyant red duelists cape that is sure to catch the eye."
	icon_state = "duelistcape"
	item_state = "duelistcape"
	color = CLOTHING_SCARLET
	nodismemsleeves = TRUE
	detail_tag = "_detail"
	detail_color = CLOTHING_GOLD_METALLIC
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_cloaks.dmi'
	sleevetype = "shirt"
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	allowed_race = NON_DWARVEN_RACE_TYPES
	inhand_mod = FALSE

/obj/item/clothing/cloak/half/duelcape/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/cloak/half/duelcape/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/cloak/half/duelcape/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/cloak/half/duelcape_alt  //sprites from vanderlin
	name = "duelist cloak"
	desc = "A flamboyant red duelists cape that is sure to catch the eye. This one had it's cape trimmed, leaving only the cloak"
	icon_state = "duelistcape_alt"
	item_state = "duelistcape_alt"
	color = CLOTHING_SCARLET
	nodismemsleeves = TRUE
	detail_tag = "_detail"
	detail_color = CLOTHING_GOLD_METALLIC
	sleeved = null
	sleevetype = "shirt"
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	allowed_race = NON_DWARVEN_RACE_TYPES
	inhand_mod = FALSE

/obj/item/clothing/cloak/half/duelcape_alt/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/cloak/half/duelcape_alt/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/cloak/half/duelcape_alt/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/cloak/half/duelcape/otavan
	desc = "A duelist cape, dyed in the typical color of the Otavan routiers."
	color = CLOTHING_OTAVAN_BLUE
	detail_color = CLOTHING_OTAVAN_ORANGE

// Cloak, Tabards.
	// The most regal - if scandalous! - type of Cloak.
/obj/item/clothing/cloak/tabard
	name = "tabard"
	desc = "A long garment meant for knights."
	color = null
	icon_state = "tabard"
	item_state = "tabard"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/tabards.dmi'
	alternate_worn_layer = TABARD_LAYER
	body_parts_covered = CHEST|GROIN
	boobed = TRUE
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK
	flags_inv = HIDECROTCH|HIDEBOOB
	var/custom_design = FALSE

/obj/item/clothing/cloak/tabard/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)
	if(get_altdetail_tag())
		var/mutable_appearance/pic2 = mutable_appearance(icon, "[get_detail_state(icon_state)][altdetail_tag]")
		pic2.appearance_flags = RESET_COLOR
		if(get_altdetail_color())
			pic2.color = get_altdetail_color()
		add_overlay(pic2)

/obj/item/clothing/cloak/tabard/attack_right(mob/user)
	if(custom_design)
		..()
		return
	var/the_time = world.time
	var/design = tgui_input_list(user, "Select a design.","Tabard Design", null|list("No changes!", "None", "Symbol", "Split", "Quadrants", "Boxes", "Dorpels"))
	if(!design)
		return
	if(world.time > (the_time + 30 SECONDS))
		return
	if(design == "No changes!")
		custom_design = TRUE
		return
	var/symbol_chosen = FALSE
	if(design == "Symbol")
		design = null
		design = tgui_input_list(user, "Select a symbol.","Tabard Design", null|list("chalice","psy","peace","z","imp","skull","widow","arrow"))
		if(!design)
			return
		design = "_[design]"
		symbol_chosen = TRUE
	var/list/colors_to_pick = list()
	if(GLOB.lordprimary)
		colors_to_pick["Primary Keep Color"] = GLOB.lordprimary
	if(GLOB.lordsecondary)
		colors_to_pick["Secondary Keep Color"] = GLOB.lordsecondary
	var/list/color_map_list = COLOR_MAP
	colors_to_pick += color_map_list.Copy()
	var/colorone = tgui_input_list(user, "Select a primary color.","Tabard Design", null|colors_to_pick)
	if(!colorone)
		return
	var/colortwo
	if(design != "None")
		colortwo = tgui_input_list(user, "Select a secondary color.","Tabard Design", null|colors_to_pick)
		if(!colortwo)
			return
	if(world.time > (the_time + 30 SECONDS))
		return
	if(design != "None")
		detail_tag = design
	switch(design)
		if("Split")
			detail_tag = "_spl"
		if("Quadrants")
			detail_tag = "_quad"
		if("Boxes")
			detail_tag = "_box"
		if("Dorpels")
			detail_tag = "_dim"
	boobed_detail = !symbol_chosen
	color = colors_to_pick[colorone]
	if(colortwo)
		detail_color = colors_to_pick[colortwo]
	update_icon()
	if(ismob(loc))
		var/mob/L = loc
		L.update_inv_cloak()
	if(alert(user, "Are you pleased with your heraldry?", "Heraldry", "Yes", "No") != "Yes")
		detail_color = initial(detail_color)
		color = initial(color)
		boobed_detail = initial(boobed_detail)
		detail_tag = initial(detail_tag)
		update_icon()
		if(ismob(loc))
			var/mob/L = loc
			L.update_inv_cloak()
		return
	custom_design = TRUE

/obj/item/clothing/cloak/tabard/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/cloak/sleevedtabard
	name = "sleeved tabard"
	desc = "A tabard with a light sleeve and pauldron sewn on, it lacks the explicit detailing of other tabards in exchange."
	color = null
	boobed = TRUE
	icon_state = "halfsurcoat"
	item_state = "halfsurcoat"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_cloaks.dmi'
	sleevetype = "shirt"

/obj/item/clothing/cloak/tabard/knight
	color = CLOTHING_PURPLE
	custom_design = TRUE

/obj/item/clothing/cloak/tabard/knight/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	GLOB.lordcolor += src

/obj/item/clothing/cloak/tabard/knight/Destroy()
	GLOB.lordcolor -= src
	return ..()


/obj/item/clothing/cloak/tabard/retinue
	desc = "A tabard with the lord's heraldic colors."
	color = CLOTHING_AZURE
	detail_tag = "_quad"
	detail_color = CLOTHING_WHITE

/obj/item/clothing/cloak/tabard/retinue/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	GLOB.lordcolor += src

/obj/item/clothing/cloak/tabard/retinue/lordcolor(primary,secondary)
	color = primary
	detail_color = secondary
	update_icon()
	if(ismob(loc))
		var/mob/L = loc
		L.update_inv_cloak()

/obj/item/clothing/cloak/tabard/retinue/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/cloak/tabard/retinue/banneret //Because of his other snowflake cloak we can't actually use the naming normally.
	name = "knight banneret's tabard"

/obj/item/clothing/cloak/tabard/black
	color = CLOTHING_BLACK

/obj/item/clothing/cloak/tabard/toga/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Right-clicking this cloak allows for it to be dynamically worn traditionally, or with a side pulled down that partially exposes the chest.")

/obj/item/clothing/cloak/tabard/toga/MiddleClick(mob/user)
	..()
	user.update_inv_shirt()

// Tabard, Surcoats.
	// Also named 'Jupons', mystifyingly enough.
/obj/item/clothing/cloak/tabard/stabard
	name = "surcoat"
	desc = "An outer garment commonly worn by soldiers."
	icon_state = "stabard"
	boobed = TRUE
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/tabards.dmi'

/obj/item/clothing/cloak/tabard/stabard/guard
	desc = "An outer garment with the lord's heraldic colors."
	color = CLOTHING_AZURE
	detail_tag = "_quad"
	detail_color = CLOTHING_WHITE

/obj/item/clothing/cloak/tabard/stabard/guard/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	GLOB.lordcolor += src

/obj/item/clothing/cloak/tabard/stabard/guard/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/cloak/tabard/stabard/guard/lordcolor(primary,secondary)
	color = primary
	detail_color = secondary
	update_icon()
	if(ismob(loc))
		var/mob/L = loc
		L.update_inv_cloak()

/obj/item/clothing/cloak/tabard/stabard/guard/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/cloak/tabard/stabard/bog/levy
	name = "levy militia tabard"
	desc = "A tabard colored in a glorious green of the mighty protectors of the BOG. Except you are not a TRAITOR. Yet."
	color = CLOTHING_GREEN
	detail_color = CLOTHING_DARK_GREEN

/obj/item/clothing/cloak/tabard/stabard/bog/levy/hood
	name = "levy militia hood"
	desc = "A hood colored in a glorious green of the mighty protectors of the BOG. Except you are not a TRAITOR. Yet."
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_NECK|ITEM_SLOT_MASK|ITEM_SLOT_CLOAK
	color = CLOTHING_GREEN
	detail_color = CLOTHING_DARK_GREEN
	icon_state = "guard_hood"
	item_state = "guard_hood"
	detail_tag = "_spl"

/obj/item/clothing/cloak/tabard/stabard/bog
	name = "bogman tabard"
	desc = "Once a proud symbol of service to the Bog, now faded, tattered, and rotten. Its owner abandoned their duty long before the cloth began to decay."
	color = "#7a8138" // faded green
	detail_color = "#414d26" // ditto

/obj/item/clothing/cloak/tabard/stabard/grenzelhoft
	name = "grenzelhoft mercenary tabard"
	desc = "A tabard bearing the colors of the Grenzelhoft Imperiate mercenary guild."
	color = CLOTHING_YELLOW
	detail_color = CLOTHING_RED
	detail_tag = "_box"

/obj/item/clothing/cloak/tabard/stabard/dungeon
	color = CLOTHING_BLACK

/obj/item/clothing/cloak/tabard/stabard/dungeon/attack_right(mob/user)
	..()
	return

/obj/item/clothing/cloak/tabard/stabard/mercenary
	detail_tag = "_quad"

/obj/item/clothing/cloak/tabard/stabard/mercenary/Initialize(mapload)
	. = ..()
	detail_tag = pick("_quad", "_spl", "_box", "_dim")
	color = pick(CLOTHING_COLOR_MAP)
	detail_color = pick(CLOTHING_COLOR_MAP)
	update_icon()
	if(ismob(loc))
		var/mob/L = loc
		L.update_inv_cloak()

/obj/item/clothing/cloak/tabard/stabard/otavan
	color = CLOTHING_OTAVAN_BLUE
	detail_color = CLOTHING_OTAVAN_ORANGE
	detail_tag = "_quad"

/obj/item/clothing/cloak/tabard/stabard/surcoat
	name = "jupon"
	icon_state = "surcoat"
	sleeved = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE

/obj/item/clothing/cloak/tabard/stabard/surcoat/bailiff
	color = "#641E16"

/obj/item/clothing/cloak/tabard/stabard/surcoat/councillor
	color = "#2d2d2d"

/obj/item/clothing/cloak/tabard/stabard/surcoat/short
	name = "short jupon"
	icon_state = "surcoat_short"
	body_parts_covered = CHEST

/obj/item/clothing/cloak/tabard/stabard/surcoat/short/etruscan
	color = CLOTHING_GREEN
	detail_color = CLOTHING_RED
	detail_tag = "_spl"

/obj/item/clothing/cloak/tabard/stabard/surcoat/otavan
	color = CLOTHING_OTAVAN_BLUE
	detail_color = CLOTHING_OTAVAN_ORANGE
	detail_tag = "_quad"

/obj/item/clothing/cloak/tabard/stabard/surcoat/guard
	desc = "A jupon with the lord's heraldic colors."
	color = CLOTHING_AZURE
	detail_tag = "_quad"
	detail_color = CLOTHING_WHITE

/obj/item/clothing/cloak/tabard/stabard/surcoat/guard/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	GLOB.lordcolor += src

/obj/item/clothing/cloak/tabard/stabard/surcoat/guard/lordcolor(primary,secondary)
	color = primary
	detail_color = secondary
	update_icon()
	if(ismob(loc))
		var/mob/L = loc
		L.update_inv_cloak()

/obj/item/clothing/cloak/tabard/stabard/surcoat/guard/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/cloak/tabard/stabard/black
	color = CLOTHING_BLACK

/obj/item/clothing/cloak/tabard/stabard/hedgeknight
	color = CLOTHING_WHITE
	detail_tag = "_dim"
	detail_color = CLOTHING_BLACK

/obj/item/clothing/cloak/tabard/stabard/guardhood
	name = "hood"
	desc = "A hood with the lord's heraldic colors."
	color = CLOTHING_AZURE
	detail_tag = "_spl"
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_NECK|ITEM_SLOT_MASK|ITEM_SLOT_CLOAK
	detail_color = CLOTHING_WHITE
	icon_state = "guard_hood"
	item_state = "guard_hood"
	body_parts_covered = CHEST

/obj/item/clothing/cloak/tabard/stabard/guardhood/attack_right(mob/user)
	if(custom_design)
		..()
		return
	var/the_time = world.time
	var/chosen = tgui_input_list(user, "Select a design.","Tabard Design", null|list("Split"))
	if(world.time > (the_time + 10 SECONDS))
		return
	if(!chosen)
		return
	switch(chosen)
		if("Split")
			detail_tag = "_spl"
	update_icon()
	if(ismob(loc))
		var/mob/L = loc
		L.update_inv_cloak()
	if(alert(user, "Are you pleased with your heraldry?", "Heraldry", "Yes", "No") != "Yes")
		detail_tag = initial(detail_tag)
		update_icon()
		if(ismob(loc))
			var/mob/L = loc
			L.update_inv_cloak()
		return
	custom_design = TRUE

/obj/item/clothing/cloak/tabard/stabard/guardhood/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	GLOB.lordcolor += src

/obj/item/clothing/cloak/tabard/stabard/guardhood/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/cloak/tabard/stabard/guardhood/lordcolor(primary,secondary)
	color = primary
	detail_color = secondary
	update_icon()
	if(ismob(loc))
		var/mob/L = loc
		L.update_inv_cloak()

/obj/item/clothing/cloak/tabard/stabard/guardhood/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/cloak/tabard/stabard/guardhood/elder
	name = "elder's hood"

// Sashes.
	// Over the shoulder..
/obj/item/clothing/cloak/sash
	name = "sash"
	desc = "A large sash that can be draped across one's torso."
	icon_state = "sash"
	item_state = "sash"
	boobed = FALSE
	slot_flags = ITEM_SLOT_CLOAK|ITEM_SLOT_BACK_R|ITEM_SLOT_BACK_L|ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE

/obj/item/clothing/cloak/bandolier
	name = "bandolier"
	desc = "A sash that's pelted with pouches, perfect for carrying plenty of pint-sized pieces. </br>'Hail to the King, baby.'"
	color = null
	icon_state = "bandolier"
	item_state = "bandolier"
	resistance_flags = FIRE_PROOF
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK //Same slots as the regular tabard, with the added bonus of being slingable on the rightmost backslot.
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/cloak/hierophant
	name = "hierophant's sash"
	icon_state = "naledisash"
	item_state = "naledisash"
	color = null
	detail_color = null
	detail_tag = "_detail"
	naledicolor = TRUE
	desc = "A limp piece of fabric traditionally used to fasten bags that are too baggy, but in modern days has become more of a fashion statement than anything."

/obj/item/clothing/cloak/hierophant/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/cloak/hierophant/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/cloak/sash/dupatta
	name = "dupatta"
	desc = "A regional variant of the humble sash, loosely fit to fight against the Ranesheni heat."
	icon_state = "dupatta"
	item_state = "dupatta"
	detail_tag = "_detail"
	detail_color = CLOTHING_WHITE
	altdetail_tag = "_detailalt"
	altdetail_color = CLOTHING_WHITE
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_cloaks.dmi'
	sleevetype = "shirt"

/obj/item/clothing/cloak/sash/dupatta/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/cloak/sash/dupatta/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)
	if(get_altdetail_tag())
		var/mutable_appearance/pic2 = mutable_appearance(icon, "[icon_state][altdetail_tag]")
		pic2.appearance_flags = RESET_COLOR
		if(get_altdetail_color())
			pic2.color = get_altdetail_color()
		add_overlay(pic2)

/obj/item/clothing/cloak/tabard/blkknight
	name = "blood sash"
	icon_state = "bksash"

// Aprons.
	// Too many cooks'll spoil the broth, you know.
/obj/item/clothing/cloak/apron
	name = "apron"
	desc = "An apron used by many workshop workers."
	color = null
	icon_state = "apron"
	item_state = "apron"
	alternate_worn_layer = TABARD_LAYER
	body_parts_covered = CHEST|GROIN
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK|ITEM_SLOT_BELT
	boobed = TRUE
	allowed_race = CLOTHED_RACES_TYPES
	flags_inv = HIDECROTCH|HIDEBOOB

/obj/item/clothing/cloak/apron/blacksmith
	name = "leather apron"
	desc = "A leather apron used by those who temper metals and work forges."
	color = null
	icon_state = "leather_apron"
	item_state = "leather_apron"
	body_parts_covered = CHEST|GROIN
	armor = ARMOR_CLOTHING
	boobed = TRUE
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 1

/obj/item/clothing/cloak/apron/brown
	color = CLOTHING_BROWN

/obj/item/clothing/cloak/apron/waist
	name = "apron"
	desc = "An apron used by many workshop workers."
	color = null
	icon_state = "waistpron"
	item_state = "waistpron"
	body_parts_covered = GROIN
	boobed = FALSE
	flags_inv = HIDECROTCH

/obj/item/clothing/cloak/apron/waist/brown
	color = CLOTHING_BROWN

/obj/item/clothing/cloak/apron/waist/bar
	color = "#251f1d"

/obj/item/clothing/cloak/apron/cook
	name = "cook apron"
	desc = "An apron meant to show how clean the cook is."
	color = null
	icon_state = "aproncook"
	item_state = "aproncook"
	body_parts_covered = GROIN
	boobed = FALSE

/obj/item/clothing/cloak/apron/waist/maid
	name = "maid apron"
	desc = "A fancy, somewhat short apron usually worn by servants."
	body_parts_covered = null
	icon_state = "maidapron"
	item_state = "maidapron"

/obj/item/clothing/cloak/apron/waist/fancymaid
	name = "maid apron"
	desc = "The frilly apron of a housemaster. It has pockets to store small things."
	detail_color = "_detail"
	detail_color = CLOTHING_DARK_GREY
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	icon_state = "maidapronfancy"
	item_state = "maidapronfancy"
	boobed = FALSE
	grid_width = 64
	grid_height = 64
	salvage_amount = 1

// Capes.
	// For a true hero.
/obj/item/clothing/cloak/cape
	name = "cape"
	desc = "A beautiful, flowing cape. Too bad it tangles too much on the vegetation."
	color = null
	icon_state = "cape"
	item_state = "cape"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	boobed = TRUE
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = FALSE
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK

/obj/item/clothing/cloak/cape/purple
	color = CLOTHING_PURPLE

/obj/item/clothing/cloak/cape/knight
	color = CLOTHING_WHITE

/obj/item/clothing/cloak/cape/guard
	color = CLOTHING_AZURE

/obj/item/clothing/cloak/cape/red
	color = CLOTHING_RED

/obj/item/clothing/cloak/cape/magenta
	color = CLOTHING_MAGENTA

/obj/item/clothing/cloak/cape/guard/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	GLOB.lordcolor += src

/obj/item/clothing/cloak/cape/guard/lordcolor(primary,secondary)
	color = secondary
	update_icon()
	if(ismob(loc))
		var/mob/L = loc
		L.update_inv_cloak()

/obj/item/clothing/cloak/cape/guard/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/cloak/cape/archivist
	icon_state = "puritan_cape"
	color = CLOTHING_BLACK
	allowed_race = CLOTHED_RACES_TYPES

/obj/item/clothing/cloak/cape/puritan
	icon_state = "puritan_cape"
	allowed_race = CLOTHED_RACES_TYPES
	salvage_result = /obj/item/natural/silk
	salvage_amount = 1

/obj/item/clothing/cloak/cape/puritan/gold
	name = "golden order cloak"
	desc = "A time-honored cloak inlaid with golden threading, worn by those who ward Psydonia from heathens, cultists, and calamities-yet-foreseen."
	icon_state = "inquisitor_cloak"

/obj/item/clothing/cloak/cape/puritan/silver
	name = "silver order cloak"
	desc = "A time-honored cloak inlaid with silver threading, worn by those who ward Psydonia from monsters, creechers, and archdevils-yet-revived."
	icon_state = "sinquisitor_cloak"

/obj/item/clothing/cloak/cape/rogue
	name = "cape"
	icon_state = "roguecape"
	item_state = "roguecape"

/obj/item/clothing/cloak/cape/hood
	name = "hooded cape"
	icon_state = "hoodcape"
	item_state = "hoodcape"

/obj/item/clothing/cloak/cape/fur
	name = "fur cape"
	icon_state = "furcape"
	item_state = "furcape"
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	inhand_mod = TRUE
	salvage_result = /obj/item/natural/fur

/obj/item/clothing/cloak/cape/blkknight
	name = "blood cape"
	icon_state = "bkcape"

/obj/item/clothing/cloak/cape/crusader
	name = "desert cape"
	desc = "Were we to've met in another lyfetime, do you suppose we would've been fonder friends?"
	color = CLOTHING_ORANGE
	icon_state = "crusader_cloak"

/obj/item/clothing/cloak/cape/crusader/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/storage/concrete/roguetown/cloak)

/obj/item/clothing/cloak/cape/crusader/attack_right(mob/user)
	var/datum/component/storage/CP = GetComponent(/datum/component/storage)
	if(CP)
		CP.rmb_show(user)
		return TRUE
	..()

/obj/item/clothing/cloak/cape/crusader/dropped(mob/living/carbon/human/user)
	..()
	var/datum/component/storage/STR = GetComponent(/datum/component/storage)
	if(STR)
		var/list/things = STR.contents()
		for(var/obj/item/I in things)
			STR.remove_from_storage(I, get_turf(src))

/obj/item/clothing/cloak/banneret
	name = "knight banneret's cape"
	desc = "A cape with a gold embroidered heraldry of Azure."
	sleevetype = "shirt"
	icon_state = "capcloak"
	detail_tag = "_detail"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	detail_color = "#39404d"

/obj/item/clothing/cloak/banneret/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary, GLOB.lordsecondary)
	GLOB.lordcolor += src

/obj/item/clothing/cloak/tabard/knight/guard/lordcolor(primary,secondary)
	detail_color = primary
	update_icon()
	if(ismob(loc))
		var/mob/L = loc
		L.update_inv_cloak()

/obj/item/clothing/cloak/banneret/Destroy()
	GLOB.lordcolor -= src
	return ..()

// Cloaks, Church.
	// Praise be, in their name!
/obj/item/clothing/cloak/chasuble
	name = "chasuble"
	desc = "Gilded promises, golden works."
	icon_state = "chasuble"
	body_parts_covered = CHEST|GROIN|ARMS
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	slot_flags = ITEM_SLOT_CLOAK
	allowed_sex = list(MALE, FEMALE)
	allowed_race = NON_DWARVEN_RACE_TYPES
	nodismemsleeves = TRUE

/obj/item/clothing/cloak/stole
	name = "stole"
	desc = "Thine authority, divine; thine faith, unfettered."
	icon_state = "stole_gold"
	item_state = "stole_gold"
	sleeved = null
	sleevetype = null
	body_parts_covered = null
	flags_inv = null

/obj/item/clothing/cloak/stole/red
	icon_state = "stole_red"
	item_state = "stole_red"

/obj/item/clothing/cloak/stole/purple
	icon_state = "stole_purple"

/obj/item/clothing/cloak/stole/bishop
	name = "bishop's stole"
	desc = "Thine authority, divine; thine faith, unfettered."
	icon_state = "stole_bishop"

/obj/item/clothing/cloak/undivided
	name = "undivided cloak"
	desc = "The refuge of the TEN upon my back. A Undivided House, standing eternal against the encroaching darkness."
	icon_state = "seecloak"
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK

/obj/item/clothing/cloak/undividedcleric
	name = "undivided devotee cloak"
	desc = "The refuge of the TEN upon my back. A Undivided Pantheon, to carry the light amongst the ever-present darkness that looms ahead."
	icon_state = "tenclericcloak"
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK

/obj/item/clothing/cloak/tabard/stabard/overvestments
	name = "overvestments"
	desc = "A heavy surcoat that offers complete modesty and protection against the weather, but leaves the thinner-framed with sorer shoulders. Commonly seen upon \
	the bods of paladin-errants, priests, and pilgrims across Psydonia's more intemperate climates."
	icon_state = "priest_surcoat"
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	custom_design = TRUE

/obj/item/clothing/cloak/templar/astratan
	name = "astratan tabard"
	desc = "The washed out golds of an Astratan crusader adorn these fine robes."
	icon_state = "astratatabard"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	alternate_worn_layer = TABARD_LAYER
	boobed = FALSE
	resistance_flags = FIRE_PROOF

/obj/item/clothing/cloak/templar/astratancleric
	name = "astratan cloak"
	desc = "A golden-colored cloak with frayed edges, bearing the radiant hues of Astrata. It marks the wearer as a beacon of light amidst the chaos of battle."
	icon_state = "astrataclerictabard"
	sleevetype = "shirt"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	boobed = FALSE
	resistance_flags = FIRE_PROOF

/obj/item/clothing/cloak/templar/astratancleric/grey
	name = "frayed cloak"
	desc = "A flowing cloak with frayed edges, cut in the style of Astratan clergy. Its plain cloth takes dye readily."
	icon_state = "greyastrataclerictabard"
	resistance_flags = FLAMMABLE

/obj/item/clothing/cloak/tabard/abyssorite
	name = "abyssorite tabard"
	desc = "A tabard worn by Abyssorite devotees. It reeks of brine."
	color = null
	icon_state = "abyssortabard"
	item_state = "abyssortabard"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	custom_design = TRUE

/obj/item/clothing/cloak/templar/malumite
	name = "tabard of malum"
	desc = "Light blacks and greys, with a tinge of red, the everlasting fire of Malum's iron hammer as it strikes."
	icon_state = "malumtabard"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	alternate_worn_layer = TABARD_LAYER
	boobed = FALSE

/obj/item/clothing/cloak/templar/necran
	name = "necran tabard"
	desc = "Deep dark blacks, swallowing all light as if the night itself."
	icon_state = "necratabard"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	alternate_worn_layer = TABARD_LAYER
	boobed = FALSE

/obj/item/clothing/cloak/templar/necrancleric
	name = "necran cloak"
	desc = "A dark, battle-worn cloak secured with a silver buckle. Marked with the somber symbols of Necra, its frayed hem bears testament to endless skirmishes with death."
	icon_state = "necraclerictabard"
	boobed = FALSE
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"

/obj/item/clothing/cloak/templar/pestran
	name = "pestran tabard"
	desc = "A simple covering of green cloth, meant to keep rot and blood alike off its wearer."
	icon_state = "pestratabard"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	alternate_worn_layer = TABARD_LAYER
	boobed = TRUE

/obj/item/clothing/cloak/templar/eoran
	name = "eoran tabard"
	desc = "A complex covering of translucent pink and beige clothes. They carry the scent of flowers in them."
	icon_state = "eoratabard"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	alternate_worn_layer = TABARD_LAYER
	boobed = TRUE

/obj/item/clothing/cloak/templar/xylixian
	name = "xylixian cloak"
	desc = "Swirling cloth, jingling bells! Oh, how I love the path to hell!"
	icon_state = "xylixcloak"
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_cloaks.dmi'
	sleevetype = "shirt"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	alternate_worn_layer = TABARD_LAYER
	boobed = TRUE

/obj/item/clothing/cloak/templar/ravox
	name = "justice tabard"
	desc = "An underarmor vestment with a neck cover, worn by templars of Ravox."
	icon_state = "justicetabard"
	body_parts_covered = CHEST|GROIN
	boobed = TRUE
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK|ITEM_SLOT_MASK
	flags_inv = HIDECROTCH|HIDEBOOB

/obj/item/clothing/cloak/templar/ravoxcleric
	name = "justice cloak"
	desc = "A tattered red tabard dyed in the bold colors of Ravox. Its striking crimson fabric stands out on the front lines, signaling unyielding judgment."
	icon_state = "justiceclerictabard"
	boobed = FALSE
	body_parts_covered = CHEST|GROIN
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK|ITEM_SLOT_MASK
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"

/obj/item/clothing/cloak/templar/undivided
	name = "undivided tabard"
	desc = "The refuge of the TEN upon my back. A Undivided House, standing eternal against the encroaching darkness."
	icon_state = "seetabard"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	alternate_worn_layer = TABARD_LAYER
	boobed = TRUE

/obj/item/clothing/cloak/templar/undividedcleric
	name = "undivided devotee tabard"
	desc = "The refuge of the TEN upon my back. A Undivided Pantheon, to carry the light amongst the ever-present darkness that looms ahead."
	icon_state = "tenclerictabard"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	alternate_worn_layer = TABARD_LAYER
	boobed = TRUE

/obj/item/clothing/cloak/templar/undivided_alt
	name = "undivided templar tabard"
	desc = "The refuge of the TEN upon my back. A Undivided House, standing eternal against the encroaching darkness."
	icon_state = "seetabardalt"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	alternate_worn_layer = TABARD_LAYER
	boobed = TRUE

/obj/item/clothing/cloak/tabard/devotee
	nodismemsleeves = TRUE
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK
	flags_inv = HIDECROTCH|HIDEBOOB
	custom_design = TRUE

/obj/item/clothing/cloak/tabard/devotee/astrata
	name = "astratan tabard"
	desc = "An outer garment commonly worn by soldiers. This one has the symbol of Astrata on it."
	icon_state = "tabard_astrata_alt"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleevetype = "shirt"

/obj/item/clothing/cloak/tabard/devotee/noc
	name = "noc tabard"
	desc = "An outer garment commonly worn by soldiers. This one has the symbol of Noc on it."
	icon_state = "tabard_noc"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleevetype = "shirt"

/obj/item/clothing/cloak/tabard/devotee/dendor
	name = "dendor tabard"
	desc = "An outer garment commonly worn by soldiers. This one has the symbol of Dendor on it."
	icon_state = "tabard_dendor"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleevetype = "shirt"

/obj/item/clothing/cloak/tabard/devotee/necra
	name = "necra tabard"
	desc = "An outer garment commonly worn by soldiers. This one has the symbol of Necra on it."
	icon_state = "tabard_necra"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleevetype = "shirt"

/obj/item/clothing/cloak/tabard/devotee/pestra
	name = "pestra tabard"
	desc = "An outer garment commonly worn by soldiers. This one has the symbol of Pestra on it."
	icon_state = "tabard_pestra"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleevetype = "shirt"

/obj/item/clothing/cloak/tabard/devotee/abyssor
	name = "abyssor tabard"
	desc = "An outer garment commonly worn by soldiers. This one has the symbol of Abyssor on it."
	icon_state = "tabard_abyssor"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleevetype = "shirt"

/obj/item/clothing/cloak/tabard/devotee/malum
	name = "malum tabard"
	desc = "An outer garment commonly worn by soldiers. This one has the symbol of Malum on it."
	icon_state = "tabard_malum"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleevetype = "shirt"

/obj/item/clothing/cloak/tabard/devotee/ravox
	name = "ravox tabard"
	desc = "An outer garment commonly worn by soldiers. This one has the symbol of Ravox on it."
	icon_state = "tabard_ravox"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleevetype = "shirt"

/obj/item/clothing/cloak/tabard/devotee/xylix
	name = "xylix tabard"
	desc = "An outer garment commonly worn by soldiers. This one has the symbol of Xylix on it."
	icon_state = "tabard_xylix"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleevetype = "shirt"

/obj/item/clothing/cloak/tabard/devotee/eora
	name = "eora tabard"
	desc = "An outer garment commonly worn by soldiers. This one has the symbol of Eora on it."
	icon_state = "tabard_eora"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleevetype = "shirt"

/obj/item/clothing/cloak/tabard/crusader
	detail_tag = "_psy"
	detail_color = CLOTHING_RED
	boobed_detail = FALSE

/obj/item/clothing/cloak/tabard/crusader/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/cloak/tabard/crusader/attack_right(mob/user)
	if(custom_design)
		..()
		return
	var/the_time = world.time
	var/design = tgui_input_list(user, "Select a design.","Tabard Design", null|list("Default", "Gold Cross", "Jeruah", "BlackGold", "BlackWhite"))
	if(!design)
		return
	if(world.time > (the_time + 30 SECONDS))
		return
	if(design == "Gold Cross")
		detail_color = "#b5b004"
	if(design == "Jeruah")
		detail_color = "#b5b004"
		color = "#249589"
	if(design == "BlackGold")
		detail_color = CLOTHING_YELLOW
		color = CLOTHING_BLACK
	if(design == "BlackWhite")
		detail_color = CLOTHING_WHITE
		color = CLOTHING_BLACK
	update_icon()
	if(ismob(loc))
		var/mob/L = loc
		L.update_inv_cloak()
	if(alert(user, "Are you pleased with your heraldry?", "Heraldry", "Yes", "No") != "Yes")
		detail_color = initial(detail_color)
		color = initial(color)
		update_icon()
		if(ismob(loc))
			var/mob/L = loc
			L.update_inv_cloak()
		return
	custom_design = TRUE

/obj/item/clothing/cloak/tabard/crusader/tief
	color = CLOTHING_RED
	detail_color = CLOTHING_WHITE

/obj/item/clothing/cloak/tabard/crusader/tief/attack_right(mob/user)
	if(custom_design)
		..()
		return
	var/the_time = world.time
	var/design = tgui_input_list(user, "Select a design.","Tabard Design", null|list("Default", "RedBlack", "BlackRed"))
	if(!design)
		return
	if(world.time > (the_time + 30 SECONDS))
		return
	if(design == "RedBlack")
		detail_color = CLOTHING_BLACK
		color = CLOTHING_RED
	if(design == "BlackRed")
		detail_color = CLOTHING_RED
		color = CLOTHING_BLACK
	update_icon()
	if(ismob(loc))
		var/mob/L = loc
		L.update_inv_cloak()
	if(alert(user, "Are you pleased with your heraldry?", "Heraldry", "Yes", "No") != "Yes")
		detail_color = initial(detail_color)
		color = initial(color)
		update_icon()
		if(ismob(loc))
			var/mob/L = loc
			L.update_inv_cloak()
		return
	custom_design = TRUE

/obj/item/clothing/cloak/tabard/crusader/astrata
	color = "#9B7538"
	detail_color = CLOTHING_WHITE

/obj/item/clothing/cloak/tabard/crusader/ravox
	color = CLOTHING_RED
	detail_color = CLOTHING_BLACK

/obj/item/clothing/cloak/tabard/crusader/malum
	color = CLOTHING_RED
	detail_color = CLOTHING_YELLOW

/obj/item/clothing/cloak/tabard/crusader/abyssor
	color = "#373f69"
	detail_color = "#974305"

/obj/item/clothing/cloak/tabard/crusader/dendor
	color = "#4B5637"
	detail_color = "#3D1D1C"

/obj/item/clothing/cloak/tabard/crusader/necra
	color = "#222223"
	detail_color = "#CACBC5"

/obj/item/clothing/cloak/tabard/crusader/pestra
	color = CLOTHING_WHITE
	detail_color = CLOTHING_GREEN

/obj/item/clothing/cloak/tabard/crusader/noc
	color = "#2C2231"
	detail_color = "#9AB0B0"

/obj/item/clothing/cloak/tabard/crusader/psydon
	color = CLOTHING_BLACK
	detail_color = CLOTHING_WHITE

/obj/item/clothing/cloak/tabard/crusader/eora
	color = "#4D1E49"
	detail_color = "#A95650"

/obj/item/clothing/cloak/tabard/stabard/crusader
	name = "surcoat of the golden order"
	desc = "A regal surcoat; inlaid with golden threading, worn by those who ward Psydonia from heathens, cultists, and calamities-yet-foreseen."
	icon_state = "crusader_surcoat"
	custom_design = TRUE
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/tabards.dmi'

/obj/item/clothing/cloak/tabard/stabard/crusader/t
	name = "surcoat of the silver order"
	desc = "A noble surcoat; inlaid with silver threading, worn by those who ward Psydonia from monsters, creechers, and archdevils-yet-revived."
	icon_state = "crusader_surcoatt2"

/obj/item/clothing/cloak/tabard/stabard/crusader/astrata
	name = "surcoat of the golden order"
	icon_state = "acrusader_surcoat"

/obj/item/clothing/cloak/tabard/stabard/crusader/t/astrata
	name = "surcoat of the silver order"
	icon_state = "acrusader_surcoatt2"

/obj/item/clothing/cloak/tabard/stabard/crusader/undivided
	name = "surcoat of the golden order"
	icon_state = "ucrusader_surcoat"

/obj/item/clothing/cloak/tabard/stabard/crusader/t/undivided
	name = "surcoat of the silver order"
	icon_state = "ucrusader_surcoatt2"

/obj/item/clothing/cloak/tabard/stabard/crusader/bsteel
	name = "surcoat of the blacksteel order"
	desc = "A venerated surcoat; inlaid with blacksteeled threading, worn by the few who've taken the mantle of clashing against the avantyne-clad \
	lieutenants of Psydonia's undying legions."
	icon_state = "crusader_surcoatb3"

/obj/item/clothing/cloak/tabard/stabard/crusader/legacy
	name = "valorian surcoat of the golden order"
	desc = "A regal surcoat; inlaid with golden threading, worn by those who ward Psydonia from heathens, cultists, and calamities-yet-foreseen. Older in stitchwork, \
	surcoats like these are seldom seen beyond the nostalgic and departed."
	icon_state = "legacy_crusader_surcoat"

/obj/item/clothing/cloak/tabard/stabard/crusader/t/legacy
	name = "valorian surcoat of the silver order"
	desc = "A regal surcoat; inlaid with silver threading, worn by those who ward Psydonia from monsters, creechers, and archdevils-yet-revived. Older in stitchwork, \
	surcoats like these are seldom seen beyond the nostalgic and departed."
	icon_state = "legacy_crusader_surcoatt2"

// Cloaks, Psydonic.
	// Shrouded in sin..
/obj/item/clothing/cloak/tabard/devotee/psydon
	name = "psydonic tabard"
	desc = "An outer garment commonly worn by soldiers. This one has the symbol of Psydon on it."
	icon_state = "tabard_weeping"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/tabards.dmi'
	sleevetype = "shirt"

/obj/item/clothing/cloak/tabard/psydontabard
	name = "psydonian tabard"
	desc = "A tabard worn by the adherents of the Holy Psydonic Inquisition. Delicate stitchwork professes the psycross with pride."
	color = null
	icon_state = "psydontabard"
	item_state = "psydontabard"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK
	custom_design = TRUE
	var/open_wear = FALSE

/obj/item/clothing/cloak/tabard/psydontabard/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Right-clicking this cloak allows for it to be dynamically worn as a traditional tabard, or as a sleeveless robe that partially exposes the chest.")

/obj/item/clothing/cloak/tabard/psydontabard/alt
	name = "opened psydonian tabard"
	desc = "A tabard worn by the adherents of the Holy Psydonic Inquisition, peeled back to reveal its enduring innards."
	body_parts_covered = GROIN
	icon_state = "psydontabardalt"
	item_state = "psydontabardalt"
	flags_inv = HIDECROTCH
	open_wear = TRUE

/obj/item/clothing/cloak/tabard/psydontabard/MiddleClick(mob/user)
	..()
	user.update_inv_shirt()

/obj/item/clothing/cloak/tabard/psydontabard/attack_right(mob/user)
	switch(open_wear)
		if(FALSE)
			name = "opened psydonian tabard"
			desc = "A tabard worn by the adherents of the Holy Psydonic Inquisition, peeled back to reveal its enduring innards."
			body_parts_covered = GROIN
			icon_state = "psydontabardalt"
			item_state = "psydontabardalt"
			open_wear = TRUE
			flags_inv = HIDECROTCH // BARE YOUR CHEST, NOT YOUR WEEN!
			to_chat(usr, span_warning("ENDURING, like the MARTYRS who'll guide the faithful-and-pious to PARADISE."))
		if(TRUE)
			name = "psydonian tabard"
			desc = "A tabard worn by the adherents of the Holy Psydonic Inquisition. Delicate stitchwork professes the psycross with pride."
			body_parts_covered = CHEST|GROIN
			icon_state = "psydontabard"
			item_state = "psydontabard"
			flags_inv = HIDECROTCH|HIDEBOOB
			open_wear = FALSE
			to_chat(usr, span_warning("VEILED, like the CORPSES who've been shepherded by your steel to the AFTERLYFE."))
	update_icon()
	if(user)
		if(ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_cloak()
			H.update_inv_armor()

/obj/item/clothing/cloak/tabard/psydontabard/black
	name = "blessed tabard"
	desc = "A tabard worn by the worshippers of Psydon. A funeral shroud for the paradise that could've been, and a solemn vow to continue the struggle towards salvation."
	icon_state = "blackpsydontabard"
	item_state = "blackpsydontabard"

/obj/item/clothing/cloak/tabard/psydontabard/black/alt
	name = "opened blessed tabard"
	desc = "A tabard worn by the worshippers of Psydon, peeled back to reveal its mourning innards."
	body_parts_covered = GROIN

/obj/item/clothing/cloak/tabard/psydontabard/black/MiddleClick(mob/user)
	..()
	user.update_inv_shirt()

/obj/item/clothing/cloak/tabard/psydontabard/black/attack_right(mob/user)
	switch(open_wear)
		if(FALSE)
			name = "opened blessed tabard"
			desc = "A tabard worn by the worshippers of Psydon, peeled back to reveal its mourning innards."
			body_parts_covered = GROIN
			icon_state = "blackpsydontabardalt"
			item_state = "blackpsydontabardalt"
			open_wear = TRUE
			flags_inv = HIDECROTCH // BARE YOUR CHEST, NOT YOUR WEEN!
			to_chat(usr, span_warning("You pull back the threaded burlap, baring your heart to Psydonia's eyes."))
		if(TRUE)
			name = "blessed tabard"
			desc = "A tabard worn by the worshippers of Psydon. A funeral shroud for the paradise that could've been, and a solemn vow to continue the struggle towards salvation."
			body_parts_covered = CHEST|GROIN
			icon_state = "blackpsydontabard"
			item_state = "blackpsydontabard"
			flags_inv = HIDECROTCH|HIDEBOOB
			open_wear = FALSE
			to_chat(usr, span_warning("You cloak yourself in the threaded burlap, veiling your heart from Psydonia's eyes."))
	update_icon()
	if(user)
		if(ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_cloak()
			H.update_inv_armor()

/obj/item/clothing/cloak/tabard/psydontabard/white
	name = "traditional tabard"
	desc = "A traditional tabard worn by the worshippers of Psydon, fashioned into a sleeveless garment that harks back to the ancient yils of the Holy Inquisition."
	icon_state = "whitepsydontabard"
	item_state = "whitepsydontabard"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK
	custom_design = TRUE

/obj/item/clothing/cloak/tabard/psydontabard/white/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Right-clicking this cloak allows for it to be dynamically worn as a traditional tabard, or as a sleeveless robe that partially exposes the chest.")

/obj/item/clothing/cloak/tabard/psydontabard/white/alt
	name = "opened traditional tabard"
	desc = "A traditional tabard worn by the worshippers of Psydon, fashioned into a bared sleeveless garment that harks back to the ancient yils of the Holy Inquisition."
	body_parts_covered = GROIN
	icon_state = "whitepsydontabardalt"
	item_state = "whitepsydontabardalt"
	flags_inv = HIDECROTCH
	open_wear = TRUE

/obj/item/clothing/cloak/tabard/psydontabard/white/MiddleClick(mob/user)
	..()
	user.update_inv_shirt()

/obj/item/clothing/cloak/tabard/psydontabard/white/attack_right(mob/user)
	switch(open_wear)
		if(FALSE)
			name = "opened traditional tabard"
			desc = "A traditional tabard worn by the worshippers of Psydon, fashioned into a bared sleeveless garment that harks back to the ancient yils of the Holy Inquisition."
			body_parts_covered = GROIN
			icon_state = "whitepsydontabardalt"
			item_state = "whitepsydontabardalt"
			open_wear = TRUE
			flags_inv = HIDECROTCH // BARE YOUR CHEST, NOT YOUR WEEN!
			to_chat(usr, span_warning("You pull back the threaded cloth, baring your heart to Psydonia's eyes."))
		if(TRUE)
			name = "traditional tabard"
			desc = "A traditional tabard worn by the worshippers of Psydon, fashioned into a sleeveless garment that harks back to the ancient yils of the Holy Inquisition."
			body_parts_covered = CHEST|GROIN
			icon_state = "whitepsydontabard"
			item_state = "whitepsydontabard"
			flags_inv = HIDECROTCH|HIDEBOOB
			open_wear = FALSE
			to_chat(usr, span_warning("You cloak yourself in the threaded cloth, veiling your heart from Psydonia's eyes."))
	update_icon()
	if(user)
		if(ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_cloak()
			H.update_inv_armor()

/obj/item/clothing/cloak/tabard/toga
	name = "toga"
	desc = "The ancestral predecessor to Psydonia's many tabards, worn by the townsfolk, heroes, and villains of antiquity."
	icon_state = "toga"
	item_state = "toga"
	icon = 'icons/roguetown/clothing/object/cloaks.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	boobed = FALSE
	custom_design = FALSE
	color = "#FFFFFF"
	detail_tag = "_detail"
	detail_color = "#FAC55C"
	var/open_wear = FALSE

/obj/item/clothing/cloak/tabard/toga/alt
	name = "bared toga"
	desc = "The ancestral predecessor to Psydonia's many tabards, worn by the townsfolk, heroes, and villains of antiquity, bared open to reveal what's beneath."
	icon_state = "togaalt"
	item_state = "togaalt"
	flags_inv = HIDECROTCH
	body_parts_covered = GROIN
	open_wear = TRUE

/obj/item/clothing/cloak/tabard/toga/attack_right(mob/user)
	switch(open_wear)
		if(FALSE)
			name = "bared toga"
			desc = "The ancestral predecessor to Psydonia's many tabards, worn by the townsfolk, heroes, and villains of antiquity, bared open to reveal what's beneath."
			body_parts_covered = GROIN
			icon_state = "togaalt"
			item_state = "togaalt"
			open_wear = TRUE
			flags_inv = HIDECROTCH
			to_chat(usr, span_warning("You pull back a sleeve, baring what lies beneath to Psydonia's eyes."))
		if(TRUE)
			name = "toga"
			desc = "The ancestral predecessor to Psydonia's many tabards, worn by the townsfolk, heroes, and villains of antiquity."
			body_parts_covered = CHEST|GROIN
			icon_state = "toga"
			item_state = "toga"
			flags_inv = HIDECROTCH|HIDEBOOB
			open_wear = FALSE
			to_chat(usr, span_warning("You pull up your sleeve, veiling what lies beneath from Psydonia's eyes."))
	update_icon()
	if(user)
		if(ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_cloak()
			H.update_inv_armor()

/obj/item/clothing/cloak/tabard/toga/dress
	name = "toga"
	desc = "The ancestral predecessor to Psydonia's many tabards, worn by the townsfolk, heroes, and villains of antiquity."
	icon_state = "togadress"
	item_state = "togadress"
	boobed = TRUE
	open_wear = FALSE

/obj/item/clothing/cloak/tabard/toga/dress/alt
	name = "bared toga"
	desc = "The ancestral predecessor to Psydonia's many tabards, worn by the townsfolk, heroes, and villains of antiquity, bared open to reveal what's beneath."
	icon_state = "togadressalt"
	item_state = "togadressalt"
	flags_inv = HIDECROTCH
	body_parts_covered = GROIN
	open_wear = TRUE

/obj/item/clothing/cloak/tabard/toga/dress/attack_right(mob/user)
	switch(open_wear)
		if(FALSE)
			name = "bared toga"
			desc = "The ancestral predecessor to Psydonia's many tabards, worn by the townsfolk, heroes, and villains of antiquity, bared open to reveal what's beneath."
			body_parts_covered = GROIN
			icon_state = "togadressalt"
			item_state = "togadressalt"
			open_wear = TRUE
			flags_inv = HIDECROTCH
			to_chat(usr, span_warning("You pull back a strap, baring what lies beneath to Psydonia's eyes."))
		if(TRUE)
			name = "toga"
			desc = "The ancestral predecessor to Psydonia's many tabards, worn by the townsfolk, heroes, and villains of antiquity."
			body_parts_covered = CHEST|GROIN
			icon_state = "togadress"
			item_state = "togadress"
			flags_inv = HIDECROTCH|HIDEBOOB
			open_wear = FALSE
			to_chat(usr, span_warning("You pull up your strap, veiling what lies beneath from Psydonia's eyes."))
	update_icon()
	if(user)
		if(ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_cloak()
			H.update_inv_armor()

/obj/item/clothing/cloak/psyaltrist
	name = "psyalter's stole"
	desc = "A silk stole embroidered with silver filagree and with concealed pockets in its back worn over a hymnal-scroll. It is worn as the traditional garb of a graduate of the choir leaders of the cathedrals of Otava and is a symbol of their station."
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	icon_state = "psaltertabard"
	item_state = "psaltertabard"
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE

/obj/item/clothing/cloak/ordinatorcape
	name = "ordinator cape"
	desc = "A flowing red cape complete with an ornately patterned steel shoulderguard. Made to last. Made to ENDURE. Made to LYVE."
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	icon_state = "ordinatorcape"
	item_state = "ordinatorcape"
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE

/obj/item/clothing/cloak/absolutionistrobe
	name = "absolver's robe"
	desc = "Absolve them of their pain. Absolve them of their longing. Lyve, as He lyves."
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	icon_state = "absolutionistrobe"
	item_state = "absolutionistrobe"
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE

/obj/item/clothing/cloak/absolutionistrobe/black
	name = "blessed robe"
	desc = "Weep for what was lost. Pray for those who may yet be saved. Endure, in His name."
	icon_state = "blackabsolutionistrobe"
	item_state = "blackabsolutionistrobe"

// Cloaks, Ascendant.
	// ..and bathed in blood.
/obj/item/clothing/cloak/graggar
	name = "vicious cloak"
	desc = "The only motive force in this rotten world is violence. Be its wielder, not its victim."
	icon_state = "graggarcloak"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE
	no_loot_taint = TRUE //heretic stuff, in case it somehow ends up on a skele/NPC or w/e

/obj/item/clothing/cloak/graggar/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_HORDE, "CLOAK", "RENDERED ASUNDER")

/obj/item/clothing/cloak/graggar/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_GRAGGAR_MISC))

/obj/item/clothing/cloak/graggar/heavy
	name = "vicious halfcloak"
	desc = "Sorrow begets spite; and when one has nothing else to lose, spite is all that's needed for Man to defy God."
	icon_state = "graggarcloak_heavy"

/obj/item/clothing/cloak/graggar/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_HORDE, "CLOAK", "RENDERED ASUNDER")

// Cloaks, Special.
	// Pretty much anything else that doesn't fit in the preceding categories (or just hasn't been sorted yet. No shame there.)
/obj/item/clothing/cloak/rosa
	name = "regal cloak"
	desc = "A finely crafted cloak of silk adorned with rosas."
	icon_state = "rosacloak7"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	icon = 'icons/roguetown/clothing/special/special.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/special_onmob.dmi'
	sleeved = 'icons/roguetown/clothing/special/special_onmob.dmi'
	salvage_result = /obj/item/natural/silk

/obj/item/clothing/cloak/rosa/two
	name = "courtly cloak"
	icon_state = "rosacloak8"
