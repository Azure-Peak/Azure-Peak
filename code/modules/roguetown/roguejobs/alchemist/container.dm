
/obj/item/reagent_containers/glass/bottle/rogue/healthpot
	list_reagents = list(/datum/reagent/medicine/healthpot = BOTTLE_CAPACITY)

/obj/item/reagent_containers/glass/bottle/rogue/healthpotnew
	list_reagents = list(/datum/reagent/medicine/stronghealth = BOTTLE_CAPACITY)

/obj/item/reagent_containers/glass/bottle/rogue/restoration
	list_reagents = list(/datum/reagent/medicine/restoration = BOTTLE_CAPACITY)

/obj/item/reagent_containers/glass/bottle/rogue/manapot
	list_reagents = list(/datum/reagent/medicine/manapot = BOTTLE_CAPACITY)

/obj/item/reagent_containers/glass/bottle/rogue/poison
	list_reagents = list(/datum/reagent/toxin/killersice = 1)

/obj/item/reagent_containers/glass/bottle/rogue/sleep
	list_reagents = list(/datum/reagent/sleep_powder = BOTTLE_CAPACITY)

/obj/item/reagent_containers/glass/bottle/rogue/water
	list_reagents = list(/datum/reagent/water = BOTTLE_CAPACITY)

/obj/item/reagent_containers/glass/bottle/mercury
	list_reagents = list(/datum/reagent/mercury = BOTTLE_CAPACITY)

/obj/item/reagent_containers/glass/bottle/rogue/healthpot/zarum
	name = "bottle of medicinal fish vinegar"
	desc = "A bottle with a mudclay cork, tethered to the bottleneck via braided twine. Fermented innard-paste and herbs makes for a \
	disgustingly cheap medicine; an ancient concoction, resurrected for usage within the gladitorial arenas of Lirvas and Raneshen. </br>A \
	particular variant of this, made by fermenting zardines in the Terrorbog, happens to be a very popular condiment back in Rockhill."
	list_reagents = list(/datum/reagent/medicine/healthpot/zarum = 50)

/obj/item/reagent_containers/glass/bottle/rogue/healthpot/zarum/bog
	name = "bottle of medicinal fish honeygar"
	desc = "A bottle with a mudclay cork, tethered to the bottleneck via braided twine. Fermented fish-paste, herbs and honey make for an unexpectedly palatable medicine. Developed by the Levy of Azure Peak from the Terrorbog fish-vinegar recipe, the added honey softens the brew's harsh bite and tempers its fishy aftertaste. It heals no better than ordinary fish vinegar, but goes down with considerably less suffering."
	list_reagents = list(/datum/reagent/medicine/healthpot/zarum/bog = BOTTLE_CAPACITY)

//vanderlin potion stuff//
/obj/item/reagent_containers/glass/bottle/rogue/strongmanapot
	list_reagents = list(/datum/reagent/medicine/strongmana = BOTTLE_CAPACITY)

/obj/item/reagent_containers/glass/bottle/rogue/stampot
	list_reagents = list(/datum/reagent/medicine/stampot = BOTTLE_CAPACITY /2)

/obj/item/reagent_containers/glass/bottle/rogue/strongstampot
	list_reagents = list(/datum/reagent/medicine/strongstam = BOTTLE_CAPACITY /2)

/obj/item/reagent_containers/glass/bottle/rogue/antidote
	list_reagents = list(/datum/reagent/medicine/antidote = BOTTLE_CAPACITY)

/obj/item/reagent_containers/glass/bottle/rogue/strong_antidote
	list_reagents = list(/datum/reagent/medicine/strong_antidote = BOTTLE_CAPACITY)

/obj/item/reagent_containers/glass/bottle/rogue/berrypoison
	list_reagents = list(/datum/reagent/berrypoison = BOTTLE_CAPACITY/4)

/obj/item/reagent_containers/glass/bottle/rogue/strongpoison
	list_reagents = list(/datum/reagent/strongpoison = BOTTLE_CAPACITY/4)

/obj/item/reagent_containers/glass/bottle/rogue/stampoison
	list_reagents = list(/datum/reagent/stampoison = BOTTLE_CAPACITY/4)

/obj/item/reagent_containers/glass/bottle/rogue/strongstampoison
	list_reagents = list(/datum/reagent/strongstampoison = BOTTLE_CAPACITY/4)

/obj/item/reagent_containers/glass/bottle/rogue/sleeppoison
	list_reagents = list(/datum/reagent/sleep_powder = BOTTLE_CAPACITY/4)

/obj/item/reagent_containers/glass/bottle/alchemical/strpot
	list_reagents = list(/datum/reagent/buff/strength = 30)

/obj/item/reagent_containers/glass/bottle/alchemical/perpot
	list_reagents = list(/datum/reagent/buff/perception = 30)

/obj/item/reagent_containers/glass/bottle/alchemical/willpot
	list_reagents = list(/datum/reagent/buff/endurance = 30)

/obj/item/reagent_containers/glass/bottle/alchemical/conpot
	list_reagents = list(/datum/reagent/buff/constitution = 30)

/obj/item/reagent_containers/glass/bottle/alchemical/intpot
	list_reagents = list(/datum/reagent/buff/intelligence = 30)

/obj/item/reagent_containers/glass/bottle/alchemical/spdpot
	list_reagents = list(/datum/reagent/buff/speed = 30)

/obj/item/reagent_containers/glass/bottle/alchemical/lucpot
	list_reagents = list(/datum/reagent/buff/fortune = 30)

/obj/item/reagent_containers/glass/bottle/alchemical/healthpot
	list_reagents = list(/datum/reagent/medicine/healthpot = 30)

/obj/item/reagent_containers/glass/bottle/alchemical/healthpotnew
	list_reagents = list(/datum/reagent/medicine/stronghealth = 30)

/obj/item/reagent_containers/glass/bottle/alchemical/blessedwater
	list_reagents = list(/datum/reagent/water/blessed = 30)

/obj/item/reagent_containers/glass/bottle/alchemical/manapot
	list_reagents = list(/datum/reagent/medicine/manapot = 30)

/obj/item/reagent_containers/glass/bottle/alchemical/strongmanapot
	list_reagents = list(/datum/reagent/medicine/strongmana = 30)

/obj/item/reagent_containers/glass/bottle/alchemical/fermented_crab
	list_reagents = list(/datum/reagent/fermented_crab = 15)

/obj/item/reagent_containers/glass/bottle/alchemical/restoration
	list_reagents = list(/datum/reagent/medicine/restoration = 30)

/obj/item/reagent_containers/glass/bottle/alchemical/water
	list_reagents = list(/datum/reagent/water = 30)

//////////////////////////
/// ALCOHOLIC BOTTLES ///
//////////////////////////

// BEER - Cheap, Plentiful, Saviours of Family Life
/obj/item/reagent_containers/glass/bottle/rogue/beer
	name = "bottle of beer"
	icon = 'icons/obj/alcohol.dmi'
	icon_state = "beer_2"
	list_reagents = list(/datum/reagent/consumable/ethanol/beer = BOTTLE_CAPACITY)
	desc = "A bottle that contains a generic housebrewed small-beer. It has an improvised corkseal made of hardened clay."

/obj/item/reagent_containers/glass/bottle/rogue/spicedwine
	name = "bottle of spiced wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/spicedwine = BOTTLE_CAPACITY)
	desc = "A glass bottle with a waxed Rockhill cork-seal. Keen eyes can spot the dizzying amount of bubbles constantly frothing to the top of its tangerine-hued treasures."

/obj/item/reagent_containers/glass/bottle/rogue/spicedwineaged
	name = "bottle of aged spiced wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/spicedwine/aged = BOTTLE_CAPACITY)
	desc = "A glass bottle with a waxed Rockhill cork-seal, and secured with cloth lacing. Errant light turns its tangerine hues into a golden-amber surprise."

/obj/item/reagent_containers/glass/bottle/rogue/spicedwinedelectable
	name = "bottle of delectable spiced wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/spicedwine/delectable = BOTTLE_CAPACITY)
	desc = "A glass bottle with a waxed Rockhill cork-seal, further laced with silk cordage. Not even its seals can save your nostrils from imbuing a sliver of its impossibly aromatic supply."

/obj/item/reagent_containers/glass/bottle/rogue/beer/zagul
	name = "bottle of Zagul"
	icon_state = "beer_2"
	list_reagents = list(/datum/reagent/consumable/ethanol/zagul = BOTTLE_CAPACITY)
	desc = "A bottle with the coastal zagul cork-seal. An extremely cheap lager hailing from a Saltwick brewery."

/obj/item/reagent_containers/glass/bottle/rogue/beer/blackgoat
	name = "bottle of Blackgoat"
	icon_state = "beer"
	list_reagents = list(/datum/reagent/consumable/ethanol/blackgoat = BOTTLE_CAPACITY)
	desc = "A bottle with the black goat kriek cork-seal. A Grenzelhoftian fruit-sour beer brewed with jackberries for a tangy taste."

/obj/item/reagent_containers/glass/bottle/rogue/beer/ratkept
	name = "bottle of Ratkept"
	icon_state = "beer"
	list_reagents = list(/datum/reagent/consumable/ethanol/onion = BOTTLE_CAPACITY)
	desc = "A bottle with surprisingly no cork-seal. On the glass is carved the word \"ONI-N\", the 'O' seems to have been scratched out completely. Dubious. On the glass is a paper glued to it showing an illustration of rats guarding a cellar filled with bottles against a hoard of beggars."

/obj/item/reagent_containers/glass/bottle/rogue/beer/hagwoodbitter
	name = "bottle of Hagwood Bitters"
	icon_state = "beer"
	list_reagents = list(/datum/reagent/consumable/ethanol/hagwoodbitter = BOTTLE_CAPACITY)
	desc = "A bottle with the hagwood bitters cork-seal. The least bitter thing to be exported from the Grenzelhoft occupied state of Zorn."

/obj/item/reagent_containers/glass/bottle/rogue/beer/aurorian
	name = "bottle of Aurorian Herbal Beer"
	icon_state = "beer"
	list_reagents = list(/datum/reagent/consumable/ethanol/aurorian = BOTTLE_CAPACITY)
	desc = "A bottle with the Aurorian Brewhouse cork-seal. An Elvish beer from Rosawood, brewed from a herbal gruit."

/obj/item/reagent_containers/glass/bottle/rogue/beer/fireleaf
	name = "bottle of Fireleaf"
	icon_state = "beer"
	list_reagents = list(/datum/reagent/consumable/ethanol/fireleaf= BOTTLE_CAPACITY)
	desc = "A bottle with a generic leaf cork-seal. An Elvish beer from Eveswood, formed by distilling cabbages. You're pretty sure you can make your own with certainly higher quality."

/obj/item/reagent_containers/glass/bottle/rogue/beer/butterhairs
	name = "bottle of Butterhairs"
	icon_state = "ale"
	list_reagents = list(/datum/reagent/consumable/ethanol/butterhairs = BOTTLE_CAPACITY)
	desc = "A bottle with the Dwarven Federation Trade Alliance cork-seal. This beer, known as butterhairs: is widely considered one of the greatest exported by the Dwarves."

/obj/item/reagent_containers/glass/bottle/rogue/beer/stonebeardreserve
	name = "bottle of Stonebeards Reserve"
	icon_state = "ale"
	list_reagents = list(/datum/reagent/consumable/ethanol/stonebeards = BOTTLE_CAPACITY)
	desc = "A bottle with the House Stoutenson cork-seal. Stonebeards Reserve is one of the most legendary beers in existence, with only a few hundred barrels made every year."

/obj/item/reagent_containers/glass/bottle/rogue/beer/sazdistal
	name = "bottle of Stoutenson Sazdistal"
	icon = 'icons/obj/alcohol.dmi'
	icon_state = "plum_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/sazdistal = BOTTLE_CAPACITY)
	desc = "A bottle with the House Stoutenson cork-seal. This strange liquid is considered as the most spicy and alcoholic drink in all the Mountainhomes. Bought by nobles of all ages, mostly those with a deathwish."

/obj/item/reagent_containers/glass/bottle/rogue/beer/voddena
	name = "bottle of Norwandine Voddena"
	list_reagents = list(/datum/reagent/consumable/ethanol/voddena = BOTTLE_CAPACITY)
	desc = "A bottle with the City of Norwandine cork-seal. It contains a respectably pure, clean voddena."

// WINES - Expensive, Nobleblooded
/obj/item/reagent_containers/glass/bottle/rogue/wine
	name = "bottle of Ranesheni wine"
	icon = 'icons/obj/alcohol.dmi'
	icon_state = "red_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/wine = BOTTLE_CAPACITY)
	desc = "A bottle that contains a generic red-wine, likely from Raneshen. It has a red-clay cork-seal."

/obj/item/reagent_containers/glass/bottle/rogue/wine/sourwine
	name = "bottle of Grenzelhoft Sour"
	icon_state = "red_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/sourwine = BOTTLE_CAPACITY)
	desc = "A bottle that contains a Grenzelhoftian classic with a black ink cork-seal.. An extremely sour wine that is watered down with mineral water."

/obj/item/reagent_containers/glass/bottle/rogue/redwine
	name = "bottle of Otavan Red"
	icon = 'icons/obj/alcohol.dmi'
	icon_state = "otavan_red"
	list_reagents = list(/datum/reagent/consumable/ethanol/redwine = BOTTLE_CAPACITY)
	desc = "A bottle with the Otavan Merchant Guild cork-seal. This one appears to be labelled as a relatively young red-wine from the coinlord state."

/obj/item/reagent_containers/glass/bottle/rogue/whitewine
	name = "bottle of Otavan White"
	icon = 'icons/obj/alcohol.dmi'
	icon_state = "white_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/whitewine = BOTTLE_CAPACITY)
	desc = "A bottle with the Otavan Merchant Guild cork-seal. This one appears to be labelled as a sweet wine from the colder northern regions."

/obj/item/reagent_containers/glass/bottle/rogue/elfred
	name = "bottle of Elven Red"
	icon = 'icons/obj/alcohol.dmi'
	icon_state = "elven_red"
	list_reagents = list(/datum/reagent/consumable/ethanol/elfred = BOTTLE_CAPACITY)
	desc = "A bottle gilded with a silver cork-seal. It appears to be labelled as an elvish red wine from Bewmarch. Likely worth more than what an entire village makes!"

/obj/item/reagent_containers/glass/bottle/rogue/elfblue
	name = "bottle of Valmora Blue"
	icon = 'icons/obj/alcohol.dmi'
	icon_state = "valmora_blue"
	list_reagents = list(/datum/reagent/consumable/ethanol/elfblue = BOTTLE_CAPACITY)
	desc = "A bottle gilded with a golden cork-seal. This is the legendary Valmora Blue from the Vineyard of Valmora, headed by a sainted Dark-Elf swordsmaster. This bottle would swoon Gods over!"

//AZURE DRINKS
/obj/item/reagent_containers/glass/bottle/rogue/beer/jagdtrunk
	name = "bottle of Jagdtrunk Herbal Schnapps"
	icon_state = "red_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/jagdtrunk = BOTTLE_CAPACITY)
	desc = "A bottle with a Saigabuck cork-seal. This dark liquid is the strongest alcohol coming out of Grenzelhoft available. A herbal schnapps, sure to burn out any disease."

/obj/item/reagent_containers/glass/bottle/rogue/beer/apfelweinheim
	name = "bottle of Apfelweinheim Cider"
	icon_state = "ale"
	list_reagents = list(/datum/reagent/consumable/ethanol/apfelweinheim = BOTTLE_CAPACITY)
	desc = "A bottle with the Apfelweinheim cork-seal. A cider from the Grenzelhoftian town of Apfelweinheim. Well received for its addition of pear, alongside crisp apples."

/obj/item/reagent_containers/glass/bottle/rogue/beer/limoncello
	name = "bottle of Limoncello"
	icon_state = "plum_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/limoncello = BOTTLE_CAPACITY)
	desc = "A bottle with a golden lemon-printed cork-seal. An Etruscan distillate of sun-cured lemons and grain spirit. Sweet on the tongue, devastating to the throat."

/obj/item/reagent_containers/glass/bottle/rogue/beer/rtoper
	name = "bottle of Lirvas Cider"
	icon_state = "ale"
	list_reagents = list(/datum/reagent/consumable/ethanol/rtoper = BOTTLE_CAPACITY)
	desc = "A bottle with the Lirvas-crest cork-seal. An especially tart cider from the petty kingdom of Lirvas. Myths say the brewers let the barrels age in the bog, which results in that especially stong flavour."

/obj/item/reagent_containers/glass/bottle/rogue/beer/nred
	name = "bottle of Norwandine Ale"
	icon_state = "ale"
	list_reagents = list(/datum/reagent/consumable/ethanol/nred = BOTTLE_CAPACITY)
	desc = "A bottle with the City of Norwandine cork-seal. A red ale brewed to perfection in the lands of Hammerhold."

/obj/item/reagent_containers/glass/bottle/rogue/beer/gronnmead
	name = "bottle of Shieldmaiden Mead"
	icon_state = "red_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/gronnmead = BOTTLE_CAPACITY)
	desc = "A bottle with a Shieldmaiden Brewery cork-seal. A deep red honey-wine, refined with the red berries native to Gronns highlands."

/obj/item/reagent_containers/glass/bottle/rogue/beer/aavnrmead
	name = "bottle of Zögiin Bal Mead"
	icon_state = "plum_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/aavnrmead = BOTTLE_CAPACITY)
	desc = "A bottle with a simple cork-seal. A golden honey-wine brewed in the Aavnr Steppes. Manages to keep a proper taste while staying strong."

/obj/item/reagent_containers/glass/bottle/rogue/beer/aavnrrice
	name = "bottle of Makkolir"
	icon_state = "white_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/aavnrrice = BOTTLE_CAPACITY)
	desc = "A bottle with a simple cork-seal. A murky, white wine made from rice grown in the steppes of Aavnr."

/obj/item/reagent_containers/glass/bottle/rogue/beer/saigamilk
	name = "bottle of brewed Saiga Milk"
	icon_state = "plum_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/saigamilk = BOTTLE_CAPACITY)
	desc = "A bottle with a Running Saiga cork-seal. A form of alcohol brewed from the milk of a saiga and salt. Common drink of the nomads living in the steppe."

/obj/item/reagent_containers/glass/bottle/rogue/beer/kgunlager
	name = "bottle of Yamaguchi Tea Lager"
	icon_state = "beer"
	list_reagents = list(/datum/reagent/consumable/ethanol/kgunlager = BOTTLE_CAPACITY)
	desc = "A bottle with a Yamaguchi Brewery cork-seal. A pale lager brewed in the far-away lands of Kazengun, refined with green tea for an unique flavour-profile. Even lighter than elven-brew!"

/obj/item/reagent_containers/glass/bottle/rogue/beer/kgunsake
	name = "bottle of Junmai-Ginjo"
	icon_state = "white_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/kgunsake = BOTTLE_CAPACITY)
	desc = "A bottle with a Golden Swan cork-seal. A translucent, pale-blue liquid made from rice. A favourite drink of the warlords and nobles of Kazengun."

/obj/item/reagent_containers/glass/bottle/rogue/beer/kgunplum
	name = "bottle of Umeshu"
	icon_state = "plum_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/kgunplum = BOTTLE_CAPACITY)
	desc = "A bottle with a Golden Swan cork-seal. A reddish-golden alcohol made from a fruit commonly found on the Kazengun-isles. A favourite of the commoners."

/obj/item/reagent_containers/glass/bottle/rogue/beer/kgunshochu
	name = "bottle of Kazengun Shochu"
	icon_state = "rice_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/kgunshochu = BOTTLE_CAPACITY)
	desc = "A bottle with a Golden Swan cork-seal. A clean alcohol made by distilling rice. With a dry and clean finish. Popular amongst the warrior caste of Kazengun."

// Lingyuese Drinks
/obj/item/reagent_containers/glass/bottle/rogue/beer/huangjiu
	name = "bottle of Huangjiu Rice Wine"
	icon_state = "rice_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/huangjiu = BOTTLE_CAPACITY)
	desc = "A bottle with a red seal. A strong, sweet yellow rice wine that is often used in cooking."

/obj/item/reagent_containers/glass/bottle/rogue/beer/baijiu
	name = "bottle of Baijiu Rice Wine"
	icon_state = "rice_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/baijiu = BOTTLE_CAPACITY)
	desc = "A bottle with a red seal. A strong, clear liquor made from fermented sorghum or rice. The favored drink of wandering warriors."

/obj/item/reagent_containers/glass/bottle/rogue/beer/yaojiu
	name = "bottle of Yaojiu Rice Wine"
	icon_state = "rice_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/yaojiu = BOTTLE_CAPACITY)
	desc = "A bottle with a red seal. A strong, sweet rice wine infused with medicinal herbs, including Ginseng. Often prescribed as a medicine on the Lingyuese mainland."

/obj/item/reagent_containers/glass/bottle/rogue/beer/shejiu
	name = "bottle of Shejiu Rice Wine"
	icon_state = "rice_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/shejiu = BOTTLE_CAPACITY)
	desc = "A bottle with a red seal. A strong rice wine with a dead snake inside. In the land of Lingyue, it is believed that drinking this will improve one's virility and blood circulation."

/obj/item/reagent_containers/glass/bottle/rogue/beer/murkwine
	name = "bottle of Possumtail Swampweed Wine"
	icon_state = "plum_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/murkwine = BOTTLE_CAPACITY)
	desc = "A bottle with a Possumtail Brewery mark. A special brew made from murky water and swampweed. A Blackholt special."

/obj/item/reagent_containers/glass/bottle/rogue/beer/nocshine
	name = "bottle of Nocshine"
	icon_state = "valmora_blue"
	list_reagents = list(/datum/reagent/consumable/ethanol/nocshine = BOTTLE_CAPACITY)
	desc = "A bottle with a blue, Crescent moon mark. A special Blackholt brew that is extremely potent and toxic, but strengthens the body. If you dare."

/obj/item/reagent_containers/glass/bottle/rogue/beer/whipwine
	name = "bottle of Whipwine"
	icon_state = "beer_2"
	list_reagents = list(/datum/reagent/consumable/ethanol/whipwine = BOTTLE_CAPACITY)
	desc = "A strange bottle with a concerningly brown color. It bears the seal of a snake's head over a leaf. Markings indicate the contents are supposed to be good for health..."

/obj/item/reagent_containers/glass/bottle/rogue/beer/truewhipwine
	name = "bottle of Divine Snake Wine"
	icon_state = "rice_wine"
	list_reagents = list(/datum/reagent/consumable/ethanol/truewhipwine = BOTTLE_CAPACITY)
	desc = "A weighty, lacquered bottle stamped with the coiled-serpent seal of an old Lingyuese apothecary house. Through the dark glass one can dimly see the silhouette of a long-dead snake suspended in the wine, surrounded by herbs. The True Form of the Whipwine - the recipe that the common Magickal Whip-Wine is a poor imitation of."

		//////////////////////////
		/// CLAY BOTTLES ///
		//////////////////////////

/obj/item/reagent_containers/glass/bottle/claybottle/wine
	list_reagents = list(/datum/reagent/consumable/ethanol/wine = 75)
	desc = "A clay bottle that contains a generic red-wine, likely from Raneshen. It has a red-clay cork-seal."

/obj/item/reagent_containers/glass/bottle/claybottle/water
	list_reagents = list(/datum/reagent/water = 75)
	desc = "A clay bottle with no markings."

/obj/item/reagent_containers/glass/bottle/claybottle/beer
	list_reagents = list(/datum/reagent/consumable/ethanol = 75)
	desc = "A clay bottle that contains a generic housebrewed small-beer. It has an improvised corkseal made of hardened clay."

/obj/item/reagent_containers/glass/bottle/claybottle/nred
	list_reagents = list(/datum/reagent/consumable/ethanol/nred = 75)
	desc = "A clay bottle with the City of Norwandine cork-seal. A red ale brewed to perfection in the lands of Hammerhold."

/obj/item/reagent_containers/glass/bottle/claybottle/gronnmead
	list_reagents = list(/datum/reagent/consumable/ethanol/gronnmead = 75)
	desc = "A clay bottle with a Shieldmaiden Brewery cork-seal. A deep red honey-wine, refined with the red berries native to Gronns highlands."

/obj/item/reagent_containers/glass/bottle/claybottle/whitewine
	list_reagents = list(/datum/reagent/consumable/ethanol/whitewine = 75)
	desc = "A bottle with the Otavan Merchant Guild cork-seal. This one appears to be labelled as a sweet wine from the colder northern regions."

/obj/item/reagent_containers/glass/bottle/claybottleclassic/water
	list_reagents = list(/datum/reagent/water = 75)
	desc = "A clay bottle bearing the cork-seal of Kingsfield Abbey, an institution known to \
	bottle and sell water drawn from natural springs under its ownership. While the water inside \
	these is said to carry particular health benefits, most agree that all water is quite alike."

/obj/item/reagent_containers/glass/bottle/clayvaseclassic/water
	list_reagents = list(/datum/reagent/water = 65)
	desc = "A finely crafted ceramic vase designed to carry water; you wonder if it's \
	good to drink, or if it has been sitting there for weeks."

/obj/item/reagent_containers/glass/bottle/clayvaseclassic/holy_water
	list_reagents = list(/datum/reagent/water/holywater = 65)
	desc = "A richly ornamented ceramic vase. The circular cross of the Ten Undivided \
	adorns its side; whatever is inside must be sacred."

/obj/item/reagent_containers/glass/bottle/clayfancyvaseclassic/water
	list_reagents = list(/datum/reagent/water = 65)
	desc = "A broad, large ceramic vase intended to carry water. A classic piece of \
	ornamentation for any household that wishes to call back to the old Imperial era."

/obj/item/reagent_containers/glass/bottle/clayfancyvaseclassic/sanctified_oil
	list_reagents = list(/datum/reagent/sanctified_oil = 65)
	desc = "A fancy ceramic vase. Going off the smell, and the thin film of oil which \
	seems to cling to its surface, this probably contains oil sanctified for liturgical \
	- or magical - purposes."

