/datum/economic_event/primary

/datum/economic_event/primary/daftsmarch_mine_collapse
	name = "Daftsmarch Mine Collapse"
	description = "A shaft has collapsed in Daftsmarch and shut down three major mines. Iron ore and coal are scarce."
	exclusive = list(ECON_EVENT_EXCLUSIVE_METAL)
	shortage_goods = list(TRADE_GOOD_IRON_ORE, TRADE_GOOD_COAL)

/datum/economic_event/primary/azurbon_mine_flood
	name = "Azurbon Mine Flood"
	description = "Unusual rain has flooded the mineshafts of Azurbon, causing a copper and tin shortage."
	exclusive = list(ECON_EVENT_EXCLUSIVE_METAL, ECON_EVENT_EXCLUSIVE_WEATHER)
	shortage_goods = list(TRADE_GOOD_COPPER_ORE, TRADE_GOOD_TIN_ORE)

/datum/economic_event/primary/bullion_call
	name = "Bullion Call"
	description = "The Royal Mint is purchasing gold and silver ore to mint more coins. Prices are up."
	exclusive = list(ECON_EVENT_EXCLUSIVE_METAL)
	shortage_goods = list(TRADE_GOOD_GOLD_ORE, TRADE_GOOD_SILVER_ORE)

/datum/economic_event/primary/shipbuilding_frenzy
	name = "Shipbuilding Frenzy"
	description = "All of Azuria seems to be rebuilding ships at once. Timber prices are up."
	shortage_goods = list(TRADE_GOOD_WOOD, TRADE_GOOD_PLANKS)

/datum/economic_event/primary/trappers_frost
	name = "Trapper's Frost"
	description = "An unseasonal freeze has driven game into hiding. Fur and hide are scarce."
	exclusive = list(ECON_EVENT_EXCLUSIVE_WEATHER)
	shortage_goods = list(TRADE_GOOD_FUR, TRADE_GOOD_HIDE)

/datum/economic_event/primary/essence_scarcity
	name = "Essence Scarcity"
	description = "The essence harvest in Blackholt has failed. Essence of Dendor and viscera are scarce."
	shortage_goods = list(TRADE_GOOD_DENDOR_ESSENCE, TRADE_GOOD_VISCERA)

/datum/economic_event/primary/goblin_capture
	name = "Goblin Capture"
	description = "Crownsmen have rounded up an entire tribe of feral goblins and sent them to the quarry of Daftsmarch. Stone and coal are cheap."
	glut_goods = list(TRADE_GOOD_STONE, TRADE_GOOD_COAL)

/datum/economic_event/primary/rosawood_overcut
	name = "Rosawood Overcut"
	description = "Poor planning led to Rosawood and Eveswood lumber camps cutting far past quotas. Wood and planks are cheap."
	glut_goods = list(TRADE_GOOD_WOOD, TRADE_GOOD_PLANKS)

/datum/economic_event/primary/unseasonal_fur
	name = "Unseasonal Fur"
	description = "Great herds are moving through the plains of Heartfelt. There are more pelts than ever."
	glut_goods = list(TRADE_GOOD_FUR, TRADE_GOOD_HIDE)
