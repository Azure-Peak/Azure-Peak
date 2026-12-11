/datum/economic_event/secondary

/datum/economic_event/secondary/ironmongers_strike
	name = "Ironmongers' Strike"
	description = "The ironmongers' guild of Hagenwald has walked out after a violent brawl with squires and adventurers. Ingots are scarce."
	exclusive = list(ECON_EVENT_EXCLUSIVE_METAL)
	shortage_goods = list(TRADE_GOOD_IRON_INGOT, TRADE_GOOD_STEEL_INGOT)

/datum/economic_event/secondary/grenzelhoft_metal_glut
	name = "Grenzelhoft Metal Glut"
	description = "Grenzelhoft has dumped its surplus metal on the open market. Iron, copper and tin ingots are cheap."
	exclusive = list(ECON_EVENT_EXCLUSIVE_METAL)
	glut_goods = list(TRADE_GOOD_IRON_INGOT, TRADE_GOOD_COPPER_INGOT, TRADE_GOOD_TIN_INGOT)

/datum/economic_event/secondary/hagenwald_surplus
	name = "Hagenwald Surplus"
	description = "The Hagenwald furnaces have made more steel than was ordered. Steel is cheap."
	exclusive = list(ECON_EVENT_EXCLUSIVE_METAL)
	glut_goods = list(TRADE_GOOD_STEEL_INGOT)

/datum/economic_event/secondary/tanners_plague
	name = "Tanners' Plague"
	description = "A skin rot has spread through the tanneries of Heartfelt. Hides are being burned to stop it. Leather is scarce."
	shortage_goods = list(TRADE_GOOD_CURED_LEATHER)

/datum/economic_event/secondary/tannery_surplus
	name = "Tannery Surplus"
	description = "Last season's hide surplus has been tanned all at once. Leather is cheap."
	glut_goods = list(TRADE_GOOD_CURED_LEATHER)

/datum/economic_event/secondary/flax_pests
	name = "Flax Pests"
	description = "Pests have swarmed and eaten most of the flax in Azurian fields, causing cloth to go scarce."
	shortage_goods = list(TRADE_GOOD_CLOTH)

/datum/economic_event/secondary/cloth_fair
	name = "Cloth Fair"
	description = "The seasonal cloth fair is on. Cloth and fibers are cheap."
	glut_goods = list(TRADE_GOOD_CLOTH, TRADE_GOOD_FIBERS)
