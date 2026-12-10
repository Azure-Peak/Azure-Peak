/datum/economic_event/crops
	kind = ECON_EVENT_KIND_CROPS

/datum/economic_event/crops/grain_blight
	name = "Grain Blight"
	description = "A rot has infested most of the grain in Kingsfield. Grain is short throughout Azuria."
	shortage_goods = ECON_GOODS_GRAINS

/datum/economic_event/crops/bumper_harvest
	name = "Bumper Harvest"
	description = "The grain harvest is unusually rich. Prices are down."
	glut_goods = ECON_GOODS_GRAINS

/datum/economic_event/crops/unseasonal_rain
	name = "Unseasonal Rain"
	description = "Weeks of heavy rain have flooded the fields. Root crops rot in the ground. Rice and mushrooms thrive."
	exclusive = list(ECON_EVENT_EXCLUSIVE_WEATHER)
	shortage_goods = ECON_GOODS_ROOTS
	glut_goods = list(TRADE_GOOD_RICE, TRADE_GOOD_MUSHROOM)

/datum/economic_event/crops/cellar_clearance
	name = "Cellar Clearance"
	description = "Kingsfield farmers are clearing last season's root cellars. Old potatoes and turnips are selling cheap."
	glut_goods = ECON_GOODS_ROOTS

/datum/economic_event/crops/dry_spell
	name = "Dry Spell"
	description = "A dry spell has withered the vegetable gardens."
	exclusive = list(ECON_EVENT_EXCLUSIVE_WEATHER)
	shortage_goods = ECON_GOODS_VEGETABLES

/datum/economic_event/crops/bean_weevils
	name = "Bean Weevils"
	description = "Weevils have gotten into stored beans and lentils."
	shortage_goods = ECON_GOODS_BEANS

/datum/economic_event/crops/caterpillar_plague
	name = "Caterpillar Plague"
	description = "Caterpillars have stripped the Rockhill orchards bare."
	shortage_goods = ECON_GOODS_ORCHARD_FRUIT

/datum/economic_event/crops/cidering_season
	name = "Cidering Season"
	description = "The Rockhill orchards report an unusually rich harvest, with fruit rotting on the ground."
	glut_goods = ECON_GOODS_ORCHARD_FRUIT

/datum/economic_event/crops/late_frost
	name = "Late Frost"
	description = "A late frost has killed the citrus blossoms in North Syons. Lemons, limes and tangerines are scarce."
	exclusive = list(ECON_EVENT_EXCLUSIVE_WEATHER)
	shortage_goods = ECON_GOODS_CITRUS

/datum/economic_event/crops/berry_season
	name = "Berry Season"
	description = "Berries are in utter abundance."
	glut_goods = ECON_GOODS_BERRIES

/datum/economic_event/crops/merchant_fleet
	name = "Merchant Fleet"
	description = "A foreign fleet has docked with sugar, coffee and tea. Prices are down."
	glut_goods = ECON_GOODS_CASH_CROPS
