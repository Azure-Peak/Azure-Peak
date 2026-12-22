/datum/economic_event/tertiary

/datum/economic_event/tertiary/salt_caravan
	name = "Salt Caravan Arrives"
	description = "A Naledi caravan has arrived with wagons of salt. Salt is cheap."
	glut_goods = list(TRADE_GOOD_SALT)

/datum/economic_event/tertiary/salt_mine_flooding
	name = "Salt Mine Flooding"
	description = "Groundwater has flooded the Daftsmarch salt mines. Salt is scarce."
	shortage_goods = list(TRADE_GOOD_SALT)

/datum/economic_event/tertiary/blackholt_silk_collapse
	name = "Blackholt Silk Collapse"
	description = "A disease is killing the spiders of Blackholt. Silk is scarce."
	shortage_goods = list(TRADE_GOOD_SILK)

/datum/economic_event/tertiary/glass_furnace_failure
	name = "Glass Furnace Failure"
	description = "The Daftsmarch glass furnace has collapsed and must be rebuilt. Glass batch is scarce."
	shortage_goods = list(TRADE_GOOD_GLASS_BATCH)

/datum/economic_event/tertiary/clay_pit_collapse
	name = "Clay Pit Collapse"
	description = "Groundwater has caved in the Blackholt clay pits. Clay is scarce."
	shortage_goods = list(TRADE_GOOD_CLAY)

/datum/economic_event/tertiary/hive_collapse
	name = "Hive Collapse"
	description = "The hives of Rockhill have emptied. Honey is scarce."
	shortage_goods = list(TRADE_GOOD_HONEY)
