/datum/economic_event/livestock
	kind = ECON_EVENT_KIND_LIVESTOCK

/datum/economic_event/livestock/cattle_murrain
	name = "Cattle Murrain"
	description = "A wasting sickness is killing Aavnic cattle herds. Meat is scarce."
	shortage_goods = ECON_GOODS_BEEF

/datum/economic_event/livestock/cattle_drive
	name = "Cattle Drive"
	description = "A drought had led to an early drive from Aavnr and Heartfelt. Beef is cheap."
	glut_goods = ECON_GOODS_BEEF

/datum/economic_event/livestock/buttered_lord
	name = "Buttered Lord"
	description = "Lord Harold of Ravenstead, of Heartfelt, has declared a massive feast and bought up half of all butter and cheese supplies in Azuria, sending price rocketing."
	shortage_goods = ECON_GOODS_DAIRY

/datum/economic_event/livestock/bog_butter_discovery
	name = "Bog Butter Discovery"
	description = "A pyromancer has accidentally discovered an ancient bog butter cache made by ancient Azurians, flooding the butter market and lowering price massively."
	glut_goods = list(TRADE_GOOD_BUTTER)

/datum/economic_event/livestock/dairy_surplus
	name = "Dairy Surplus"
	description = "A mild season has filled the Kingsfield dairies. Butter and cheese are cheap."
	exclusive = list(ECON_EVENT_EXCLUSIVE_WEATHER)
	glut_goods = ECON_GOODS_DAIRY

/datum/economic_event/livestock/swine_fever
	name = "Swine Fever"
	description = "A fever is spreading through the swine of Rosawood. Pork is scarce."
	shortage_goods = ECON_GOODS_PORK

/datum/economic_event/livestock/fat_hog_season
	name = "Fat Hog Season"
	description = "An unusually abunddant masting season has fattened the hogs of Rosawood so much it is said they can't walk. Pork and fat are cheap."
	glut_goods = list(TRADE_GOOD_PORK, TRADE_GOOD_FAT, TRADE_GOOD_TALLOW, TRADE_GOOD_SAUSAGE, TRADE_GOOD_SALUMOI)

/datum/economic_event/livestock/fowl_sickness
	name = "Fowl Sickness"
	description = "A strange sickness are killing hens and roosters en masse. Poultry and eggs are scarce."
	shortage_goods = ECON_GOODS_FOWL

/datum/economic_event/livestock/clucking_season
	name = "Clucking Season"
	description = "Chickens are raucous across Azuria and laying many more eggs than usual. Eggs are cheap."
	glut_goods = list(TRADE_GOOD_EGG)

/datum/economic_event/livestock/cabbit_season
	name = "Cabbit Season"
	description = "Unseasonal rain and rich grassland has driven cabbits out of their warrens, leading to lower price for fur and cabbits."
	exclusive = list(ECON_EVENT_EXCLUSIVE_WEATHER)
	glut_goods = list(TRADE_GOOD_RABBIT, TRADE_GOOD_FUR)

/datum/economic_event/livestock/venard_season
	name = "Venard Season"
	description = "Venards have multiplied in great numbers due to an abundance of prey, driving fur price low."
	glut_goods = list(TRADE_GOOD_FUR)

/datum/economic_event/livestock/cabbit_shortage
	name = "Cabbit Shortage"
	description = "A strange sickness has spread killing cabbits by the thousands in warrens, sending rabbit meat price high."
	shortage_goods = list(TRADE_GOOD_RABBIT)

/datum/economic_event/livestock/honey_glut
	name = "Honey Glut"
	description = "Unseasonal production by bees across Azuria has dropped honey price to a new low."
	glut_goods = list(TRADE_GOOD_HONEY)

/datum/economic_event/livestock/chandlers_season
	name = "Chandlers Season"
	description = "Religious festivals and the sudden popularity of deep-fried fishes across Azuria have driven up demands for fat and candles, sending fat into a shortage."
	shortage_goods = list(TRADE_GOOD_FAT, TRADE_GOOD_TALLOW)

/datum/economic_event/livestock/rooster_glut
	name = "Rooster Glut"
	description = "Farmers across Azuria has decided to cull their roosters at once, sending poultry price low."
	glut_goods = list(TRADE_GOOD_POULTRY)

/datum/economic_event/livestock/fur_fashion
	name = "Fur Fashion"
	description = "A visit by a Grenzelhoftian dignitary has started a fur craze across Azuria, sending fur price high."
	shortage_goods = list(TRADE_GOOD_FUR)
